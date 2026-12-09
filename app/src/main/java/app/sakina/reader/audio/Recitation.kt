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
    var isBuffering by mutableStateOf(false)
        private set
    var repeatLeft by mutableStateOf(0)
        private set

    private val listener = object : Player.Listener {
        override fun onIsPlayingChanged(playing: Boolean) { isPlaying = playing }
        override fun onPlaybackStateChanged(state: Int) {
            isBuffering = state == Player.STATE_BUFFERING
            if (state == Player.STATE_ENDED) { current = null; isPlaying = false }
        }
        override fun onMediaItemTransition(item: MediaItem?, reason: Int) { current = item?.mediaId?.toRef() }
    }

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

    private fun url(reciter: String, sura: Int, aya: Int) =
        "https://everyayah.com/data/$reciter/%03d%03d.mp3".format(sura, aya)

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

    fun toggle() { controller?.let { if (it.isPlaying) it.pause() else it.play() } }
    fun next() { controller?.seekToNextMediaItem() }
    fun previous() { controller?.seekToPreviousMediaItem() }
    fun stop() { controller?.run { stop(); clearMediaItems() }; current = null; isPlaying = false }
    fun setSpeed(speed: Float) { controller?.setPlaybackSpeed(speed) }
}
