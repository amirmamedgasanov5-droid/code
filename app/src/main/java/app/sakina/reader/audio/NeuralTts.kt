package app.sakina.reader.audio

import android.content.Context
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.k2fsa.sherpa.onnx.OfflineTts
import com.k2fsa.sherpa.onnx.OfflineTtsConfig
import com.k2fsa.sherpa.onnx.OfflineTtsModelConfig
import com.k2fsa.sherpa.onnx.OfflineTtsVitsModelConfig
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.LinkedBlockingQueue
import java.util.concurrent.TimeUnit

/** Offline neural Russian voices (Piper VITS models run through sherpa-onnx). Voices are downloaded once. */
object NeuralTts {
    class Voice(val id: String, val title: String)
    val voices = listOf(
        Voice("ruslan", "Руслан — мужской, чёткий"),
        Voice("denis", "Денис — мужской, мягкий"),
        Voice("dmitri", "Дмитрий — мужской"),
        Voice("irina", "Ирина — женский"),
    )

    var progress by mutableStateOf<Float?>(null); private set
    var error by mutableStateOf(false); private set
    var loading by mutableStateOf(false); private set
    var version by mutableStateOf(0); private set

    private var engine: OfflineTts? = null
    private var engineVoice = ""
    private var track: AudioTrack? = null
    @Volatile private var gen = 0

    private fun dir(ctx: Context, v: String) = File(ctx.filesDir, "tts/$v").also { it.mkdirs() }
    fun ready(ctx: Context, v: String) = File(dir(ctx, v), "model.onnx").length() > 1_000_000 && File(dir(ctx, v), "tokens.txt").exists()
    fun anyReady(ctx: Context) = voices.firstOrNull { ready(ctx, it.id) }?.id

    /** Downloads model + tokens. Runs on the caller's thread. */
    fun download(ctx: Context, v: String): Boolean {
        error = false; progress = 0f
        return try {
            val base = "https://huggingface.co/csukuangfj/vits-piper-ru_RU-$v-medium/resolve/main/"
            fetch(base + "tokens.txt", File(dir(ctx, v), "tokens.txt")) { }
            fetch(base + "ru_RU-$v-medium.onnx", File(dir(ctx, v), "model.onnx")) { progress = it }
            true
        } catch (e: Exception) { File(dir(ctx, v), "model.onnx").delete(); error = true; false } finally { progress = null; version++ }
    }

    private fun fetch(url: String, to: File, on: (Float) -> Unit) {
        val tmp = File(to.path + ".part")
        val c = URL(url).openConnection() as HttpURLConnection
        c.connectTimeout = 20000; c.readTimeout = 30000; c.instanceFollowRedirects = true
        val total = c.contentLengthLong
        c.inputStream.use { i -> tmp.outputStream().use { o ->
            val buf = ByteArray(64 * 1024); var done = 0L; var n: Int
            while (i.read(buf).also { n = it } > 0) { o.write(buf, 0, n); done += n; if (total > 0) on(done.toFloat() / total) }
        } }
        tmp.renameTo(to)
    }

    fun delete(ctx: Context, v: String) { if (engineVoice == v) { stop(); engine?.release(); engine = null; engineVoice = "" }; dir(ctx, v).deleteRecursively(); version++ }

    private fun espeak(ctx: Context): String {
        val d = File(ctx.filesDir, "tts/espeak-ng-data")
        val mark = File(ctx.filesDir, "tts/espeak.ok")
        if (!mark.exists()) {
            d.deleteRecursively()
            fun copy(path: String, to: File) {
                val l = ctx.assets.list(path)
                if (l.isNullOrEmpty()) { to.parentFile?.mkdirs(); ctx.assets.open(path).use { i -> to.outputStream().use { i.copyTo(it) } } }
                else { to.mkdirs(); l.forEach { copy("$path/$it", File(to, it)) } }
            }
            copy("espeak-ng-data", d)
            mark.writeText("1")
        }
        return d.path
    }

    @Synchronized private fun load(ctx: Context, v: String): OfflineTts {
        if (engine != null && engineVoice == v) return engine!!
        engine?.release()
        val dd = dir(ctx, v)
        val vits = OfflineTtsVitsModelConfig(model = File(dd, "model.onnx").path, tokens = File(dd, "tokens.txt").path, dataDir = espeak(ctx))
        val cfg = OfflineTtsConfig(model = OfflineTtsModelConfig(vits = vits, numThreads = 3, debug = false, provider = "cpu"))
        return OfflineTts(null, cfg).also { engine = it; engineVoice = v }
    }

    fun stop() {
        gen++
        try { track?.pause(); track?.flush() } catch (e: Exception) { }
    }

    private fun sentences(p: String): List<String> {
        val out = ArrayList<String>(); val sb = StringBuilder()
        for (s in p.split(Regex("(?<=[.!?…;:])\\s+"))) {
            if (sb.length + s.length > 260 && sb.isNotEmpty()) { out += sb.toString(); sb.clear() }
            if (sb.isNotEmpty()) sb.append(' ')
            sb.append(s)
        }
        if (sb.isNotEmpty()) out += sb.toString()
        return out.flatMap { if (it.length > 400) it.chunked(350) else listOf(it) }
    }

    /**
     * Speaks paragraphs [from] .. end. [onIndex] is called (from a worker thread) when a paragraph starts playing,
     * [onEnd] when the last one finished. Generation runs one paragraph ahead of playback.
     */
    fun play(ctx: Context, voice: String, paras: List<String>, from: Int, speed: Float, clean: (String) -> String, onIndex: (Int) -> Unit, onEnd: () -> Unit) {
        val my = ++gen
        Thread {
            try {
                loading = true
                val tts = load(ctx, voice)
                loading = false
                if (my != gen) return@Thread
                val sr = tts.sampleRate()
                val minBuf = AudioTrack.getMinBufferSize(sr, AudioFormat.CHANNEL_OUT_MONO, AudioFormat.ENCODING_PCM_FLOAT)
                val at = AudioTrack.Builder()
                    .setAudioAttributes(AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
                    .setAudioFormat(AudioFormat.Builder().setSampleRate(sr).setEncoding(AudioFormat.ENCODING_PCM_FLOAT).setChannelMask(AudioFormat.CHANNEL_OUT_MONO).build())
                    .setBufferSizeInBytes(maxOf(minBuf, sr * 4)).setTransferMode(AudioTrack.MODE_STREAM).build()
                track?.release(); track = at
                at.play()
                val q = LinkedBlockingQueue<Pair<Int, FloatArray?>>(4)
                val producer = Thread {
                    try {
                        for (i in from until paras.size) {
                            if (my != gen) return@Thread
                            val text = clean(paras[i])
                            val parts = if (text.isBlank()) emptyList() else sentences(text)
                            if (parts.isEmpty()) { q.put(i to FloatArray(0)); continue }
                            for (s in parts) {
                                if (my != gen) return@Thread
                                val a = try { tts.generate(s, 0, speed).samples } catch (e: Exception) { FloatArray(0) }
                                while (my == gen && !q.offer(i to a, 200, TimeUnit.MILLISECONDS)) { }
                            }
                        }
                        while (my == gen && !q.offer(-1 to null, 200, TimeUnit.MILLISECONDS)) { }
                    } catch (e: Exception) { }
                }
                producer.start()
                var cur = -2
                while (my == gen) {
                    val item = q.poll(300, TimeUnit.MILLISECONDS) ?: continue
                    if (item.first == -1) { at.stop(); if (my == gen) onEnd(); break }
                    if (item.first != cur) { cur = item.first; onIndex(cur) }
                    val a = item.second ?: continue
                    var off = 0
                    while (off < a.size && my == gen) { val n = at.write(a, off, minOf(4096, a.size - off), AudioTrack.WRITE_BLOCKING); if (n <= 0) break; off += n }
                }
            } catch (e: Throwable) { loading = false; error = true; if (my == gen) onEnd() }
        }.start()
    }
}
