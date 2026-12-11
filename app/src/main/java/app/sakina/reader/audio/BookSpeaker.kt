package app.sakina.reader.audio

import android.content.Context
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import android.speech.tts.Voice
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import java.util.Locale
import java.util.zip.GZIPInputStream

/**
 * Reads a library book aloud with the system neural voice. The text is bundled (assets/books/ID.txt.gz) and
 * passes through a pronunciation filter so that Islamic phrases and apostrophe marks are read properly.
 */
object BookSpeaker {
    var bookId by mutableStateOf<String?>(null); private set
    var playing by mutableStateOf(false); private set
    var index by mutableIntStateOf(0); private set
    var total by mutableIntStateOf(0); private set
    var ready by mutableStateOf(false); private set
    var voiceName by mutableStateOf(""); private set
    var voices by mutableStateOf<List<Pair<String, String>>>(emptyList()); private set
    var speed by mutableStateOf(1f)
    /** Neural voice id ("" = phone voice). */
    var neural by mutableStateOf("")

    private var tts: TextToSpeech? = null
    private var paras: List<String> = emptyList()
    private var gen = 0
    private lateinit var app: Context
    private val main = android.os.Handler(android.os.Looper.getMainLooper())

    fun hasText(ctx: Context, id: String) = try { ctx.assets.open("books/$id.txt.gz").close(); true } catch (e: Exception) { false }

    private fun load(ctx: Context, id: String): List<String> = try {
        GZIPInputStream(ctx.assets.open("books/$id.txt.gz")).bufferedReader().readLines().flatMap { split(it) }
    } catch (e: Exception) { emptyList() }

    /** Keep every utterance well under the engine limit, cutting at sentence ends. */
    private fun split(p: String): List<String> {
        if (p.length <= 1200) return listOf(p)
        val out = ArrayList<String>(); val sb = StringBuilder()
        for (s in p.split(Regex("(?<=[.!?…»])\\s+"))) {
            if (sb.length + s.length > 1200 && sb.isNotEmpty()) { out += sb.toString(); sb.clear() }
            if (s.length > 1200) { s.chunked(1000).forEach { out += it } } else { if (sb.isNotEmpty()) sb.append(' '); sb.append(s) }
        }
        if (sb.isNotEmpty()) out += sb.toString()
        return out
    }

    private val rules: List<Pair<Regex, String>> = listOf(
        "ﷺ" to " мир ему и благословение Аллаха ",
        "ﷻ" to " Всевышний ",
        "ﷲ" to " Аллах ",
        "[‘’ʿʻʼ´`ʾ]" to "",
        "\\bсвт\\.?" to "свято",
        "\\(\\s*\\d{1,3}\\s*\\)" to " ",
        "\\[\\s*\\d{1,3}\\s*\\]" to " ",
        "\\bт\\.е\\." to "то есть",
        "\\bи т\\.д\\." to "и так далее",
        "\\bи т\\.п\\." to "и тому подобное",
        "\\bсм\\. " to "смотри ",
        "\\bстр\\. " to "страница ",
        "\\bок\\. " to "около ",
        "ал-" to "аль-",
        "\\bпр\\. " to "пророк ",
        "\\bр\\.а\\." to "да будет доволен им Аллах",
        "\\bрады?аллаху анх(у|а|ум)\\b" to "да будет доволен им Аллах",
        "https?://\\S+" to " ",
        "[*_#•▪■□●◆►]" to " ",
    ).map { Regex(it.first, RegexOption.IGNORE_CASE) to it.second }

    fun clean(s: String): String { var t = s; for ((r, to) in rules) t = r.replace(t, to); return t.replace(Regex("\\s+"), " ").trim() }

    fun init(ctx: Context) {
        if (tts != null) return
        app = ctx.applicationContext
        tts = TextToSpeech(app) { st ->
            val t = tts ?: return@TextToSpeech
            if (st != TextToSpeech.SUCCESS) return@TextToSpeech
            t.language = Locale("ru", "RU")
            t.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                override fun onStart(id: String?) {}
                override fun onError(id: String?) { main.post { if (id == "b$gen") advance() } }
                override fun onDone(id: String?) { main.post { if (id == "b$gen") advance() } }
            })
            val ru = try { t.voices?.filter { it.locale.language == "ru" }.orEmpty() } catch (e: Exception) { emptyList() }
            // Best first: higher quality, then network (neural) voices.
            val sorted = ru.sortedWith(compareByDescending<Voice> { it.quality }.thenByDescending { it.isNetworkConnectionRequired })
            voices = sorted.map { it.name to label(it) }
            sorted.firstOrNull()?.let { t.voice = it; voiceName = it.name }
            ready = true
        }
    }

    private fun label(v: Voice): String {
        val q = when { v.quality >= Voice.QUALITY_VERY_HIGH -> "высокое"; v.quality >= Voice.QUALITY_HIGH -> "хорошее"; else -> "обычное" }
        val net = if (v.isNetworkConnectionRequired) ", нейросеть" else ""
        return "${v.name.substringAfterLast('-').ifBlank { v.name }} ($q$net)"
    }

    fun setVoice(name: String) {
        val t = tts ?: return
        t.voices?.firstOrNull { it.name == name }?.let { t.voice = it; voiceName = name }
        if (playing) speakCurrent()
    }

    fun open(ctx: Context, id: String, startAt: Int) {
        init(ctx)
        if (bookId != id) { stop(); paras = load(ctx, id); bookId = id; total = paras.size; index = startAt.coerceIn(0, (paras.size - 1).coerceAtLeast(0)) }
    }

    fun toggle() { if (playing) pause() else play() }

    fun play() {
        if (paras.isEmpty() || (!ready && neural.isEmpty())) return
        playing = true; speakCurrent()
    }

    fun pause() { playing = false; gen++; tts?.stop(); NeuralTts.stop() }
    fun stop() { playing = false; gen++; tts?.stop(); NeuralTts.stop() }

    fun seek(delta: Int) { index = (index + delta).coerceIn(0, (paras.size - 1).coerceAtLeast(0)); if (playing) speakCurrent() }
    fun seekTo(i: Int) { index = i.coerceIn(0, (paras.size - 1).coerceAtLeast(0)); if (playing) speakCurrent() }
    fun applySpeed() { tts?.setSpeechRate(speed); if (playing) speakCurrent() }
    fun useNeural(id: String) { neural = id; if (playing) speakCurrent() }
    fun current(): String = paras.getOrNull(index).orEmpty()

    private fun advance() {
        if (!playing) return
        if (index + 1 >= paras.size) { playing = false; return }
        index++; speakCurrent()
    }

    private fun speakCurrent() {
        if (neural.isNotEmpty() && NeuralTts.ready(app, neural)) {
            gen++; tts?.stop()
            NeuralTts.play(app, neural, paras, index, speed, ::clean,
                onIndex = { i -> main.post { index = i } },
                onEnd = { main.post { playing = false } })
            return
        }
        val t = tts ?: return
        gen++
        val text = clean(paras.getOrNull(index).orEmpty())
        t.setSpeechRate(speed)
        if (text.isBlank()) { advance(); return }
        t.speak(text, TextToSpeech.QUEUE_FLUSH, null, "b$gen")
    }
}
