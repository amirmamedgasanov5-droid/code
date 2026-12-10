package app.sakina.reader.audio

import android.content.ComponentName
import android.content.Context
import android.net.Uri
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.core.content.ContextCompat
import androidx.media3.common.MediaItem
import androidx.media3.common.MediaMetadata
import androidx.media3.common.Player
import androidx.media3.session.MediaController
import androidx.media3.session.SessionToken
import app.sakina.reader.data.AyahRef
import app.sakina.reader.data.Quran
import com.google.common.util.concurrent.MoreExecutors

/** UI-facing facade over the background player: queue building, state, and controls. */
class Recitation(private val context: Context) {
    private var controller: MediaController? = null
    private var pending: (() -> Unit)? = null

    var isPlaying by mutableStateOf(false)
        private set
    var current by mutableStateOf<AyahRef?>(null)
        private set
    /** "перевод" / "тафсир" while a recorded voice track plays, otherwise empty. */
    var nowPart by mutableStateOf("")
        private set
    var isBuffering by mutableStateOf(false)
        private set

    private val listener = object : Player.Listener {
        override fun onIsPlayingChanged(playing: Boolean) { isPlaying = playing }
        override fun onPlaybackStateChanged(state: Int) {
            isBuffering = state == Player.STATE_BUFFERING
            if (state == Player.STATE_ENDED) {
                val cb = onEnded; onEnded = null
                if (cb != null) cb() else { current = null; isPlaying = false }
            }
        }
        override fun onMediaItemTransition(item: MediaItem?, reason: Int) {
            current = item?.mediaId?.toRef()
            val t = item?.mediaMetadata?.title?.toString() ?: ""
            nowPart = when { t.contains("тафсир") -> "тафсир"; t.contains("перевод") -> "перевод"; else -> "" }
        }
    }

    /** One-shot callback when the queued audio finishes (used by the listening sequencer). */
    var onEnded: (() -> Unit)? = null
    fun mark(ref: AyahRef?) { current = ref }

    private fun String.toRef(): AyahRef? {
        val p = split(':')
        return if (p.size >= 2) AyahRef(p[0].toInt(), p[1].toInt()) else null
    }

    private fun ensure(block: () -> Unit) {
        val c = controller
        if (c != null) { block(); return }
        pending = block
        if (connecting) return
        connecting = true
        val token = SessionToken(context, ComponentName(context, PlaybackService::class.java))
        val future = MediaController.Builder(context, token).buildAsync()
        future.addListener({
            controller = future.get().also { it.addListener(listener) }
            connecting = false
            pending?.invoke()
            pending = null
        }, MoreExecutors.directExecutor())
    }

    private var connecting = false

    private fun file(reciter: String, sura: Int, aya: Int) =
        java.io.File(context.filesDir, "audio/$reciter/%03d%03d.mp3".format(sura, aya))

    private fun url(reciter: String, sura: Int, aya: Int): String {
        val f = file(reciter, sura, aya)
        return if (f.length() > 0) Uri.fromFile(f).toString() else "https://everyayah.com/data/$reciter/%03d%03d.mp3".format(sura, aya)
    }

    /** True when every ayah of the sura is stored on the device for this reciter. */
    fun isDownloaded(reciter: String, sura: Int) = (1..Quran.sura(sura).ayahCount).all { file(reciter, sura, it).length() > 0 }

    /** Download progress 0..100 of the sura being saved, or -1 when idle. */
    var downloadProgress by mutableStateOf(-1)
        private set

    fun download(reciter: String, sura: Int, onDone: (Boolean) -> Unit) {
        if (downloadProgress >= 0) return
        downloadProgress = 0
        val handler = android.os.Handler(android.os.Looper.getMainLooper())
        Thread {
            var ok = true
            val n = Quran.sura(sura).ayahCount
            try {
                for (a in 1..n) {
                    val f = file(reciter, sura, a)
                    if (f.length() == 0L) {
                        f.parentFile?.mkdirs()
                        val tmp = java.io.File(f.path + ".part")
                        java.net.URL("https://everyayah.com/data/$reciter/%03d%03d.mp3".format(sura, a)).openStream().use { i -> tmp.outputStream().use { i.copyTo(it) } }
                        tmp.renameTo(f)
                    }
                    handler.post { downloadProgress = a * 100 / n }
                }
            } catch (_: Exception) { ok = false }
            handler.post { downloadProgress = -1; onDone(ok) }
        }.start()
    }

    fun deleteDownloaded(reciter: String, sura: Int) { (1..Quran.sura(sura).ayahCount).forEach { file(reciter, sura, it).delete() } }

    /** Minutes left on the sleep timer, 0 when off. */
    var sleepMinutes by mutableStateOf(0)
        private set
    private val sleepHandler = android.os.Handler(android.os.Looper.getMainLooper())
    private val tick = object : Runnable {
        override fun run() {
            if (sleepMinutes <= 0) return
            sleepMinutes -= 1
            if (sleepMinutes == 0) stop() else sleepHandler.postDelayed(this, 60_000)
        }
    }

    fun setSleepTimer(minutes: Int) {
        sleepHandler.removeCallbacks(tick)
        sleepMinutes = minutes
        if (minutes > 0) sleepHandler.postDelayed(tick, 60_000)
    }

    private fun item(reciter: String, sura: Int, aya: Int): MediaItem =
        MediaItem.Builder()
            .setMediaId("$sura:$aya")
            .setUri(Uri.parse(url(reciter, sura, aya)))
            .setMediaMetadata(
                MediaMetadata.Builder()
                    .setTitle("${Quran.sura(sura).transcription}, аят $aya")
                    .setArtist("Сакина")
                    .build(),
            )
            .build()

    /**
     * Plays [from]..[to] of [sura]; each ayah is repeated [repeatEach] times and the
     * whole passage [loops] times (use for memorisation).
     */
    fun play(reciter: String, sura: Int, from: Int, to: Int = Quran.sura(sura).ayahCount, repeatEach: Int = 1, loops: Int = 1) {
        ensure {
            val items = ArrayList<MediaItem>()
            repeat(loops.coerceAtLeast(1)) {
                for (a in from..to) repeat(repeatEach.coerceAtLeast(1)) { items.add(item(reciter, sura, a)) }
            }
            ContextCompat.startForegroundService(context, android.content.Intent(context, PlaybackService::class.java))
            controller?.run {
                setMediaItems(items)
                prepare()
                play()
            }
            current = AyahRef(sura, from)
        }
    }

    private fun voiceItem(id: String, url: String, title: String): MediaItem =
        MediaItem.Builder().setMediaId(id).setUri(Uri.parse(url))
            .setMediaMetadata(MediaMetadata.Builder().setTitle(title).setArtist("Сакина").build()).build()

    /** Recitation per ayah, then the recorded translation of the sura, then the recorded tafsir covering the passage. */
    fun playMixed(reciter: String, sura: Int, from: Int, arabic: Boolean, translation: Boolean, tafsir: Boolean) {
        ensure {
            val items = ArrayList<MediaItem>()
            val name = Quran.sura(sura).transcription
            val count = Quran.sura(sura).ayahCount
            val trItem = voiceItem("$sura:1", VoiceAudio.translationUrl(sura), "$name — перевод")
            val segs = if (tafsir) VoiceAudio.tafsir(context, sura).filter { it.to >= from } else emptyList()
            if (segs.isEmpty()) {
                if (arabic) for (a in from..count) items.add(item(reciter, sura, a))
                if (translation) items.add(trItem)
            } else {
                // the recorded tafsir covers groups of ayahs: recite a group, then play its tafsir
                if (translation) items.add(trItem)
                segs.forEach { seg ->
                    val f = maxOf(seg.from, from)
                    if (arabic) for (a in f..minOf(seg.to, count)) items.add(item(reciter, sura, a))
                    items.add(voiceItem("$sura:$f", seg.url, "$name — тафсир ас-Саади"))
                }
            }
            if (items.isEmpty()) return@ensure
            ContextCompat.startForegroundService(context, android.content.Intent(context, PlaybackService::class.java))
            controller?.run { setMediaItems(items); prepare(); play() }
            current = AyahRef(sura, from)
        }
    }

    fun toggle() { controller?.let { if (it.isPlaying) it.pause() else it.play() } }
    fun next() { controller?.seekToNextMediaItem() }
    fun previous() { controller?.seekToPreviousMediaItem() }
    fun stop() { onEnded = null; controller?.run { stop(); clearMediaItems() }; current = null; isPlaying = false }
    fun setSpeed(speed: Float) { controller?.setPlaybackSpeed(speed) }
}
