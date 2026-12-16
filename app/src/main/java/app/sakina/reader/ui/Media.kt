package app.sakina.reader.ui

import android.content.Context
import android.media.MediaPlayer
import android.widget.ImageView
import android.widget.VideoView
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.viewinterop.AndroidView

/** Chapter number of the remembrance book → picture drawable name (as in the original app). */
val AzkarPictures: Map<Int, String> = mapOf(
    27 to "day_night", 1 to "wakeup", 8 to "omovonie2", 69 to "eda2", 10 to "exit_home", 95 to "verhom3", 13 to "mosque",
    15 to "speaker", 16 to "namaz_start", 25 to "namaz_out", 131 to "tasbih", 14 to "mosque2", 98 to "market_in", 11 to "home_in",
    28 to "sleep2", 129 to "basmalla", 48 to "childs", 49 to "seek2", 80 to "wedding", 61 to "wind", 63 to "rain",
    26 to "istihara", 115 to "kaaba", 68 to "ramadan", 67 to "moon2", 35 to "pechal", 91 to "dolg", 96 to "safar2", 36 to "vrag2",
)

@Composable
fun DrawableImage(name: String, modifier: Modifier) {
    AndroidView(modifier = modifier, factory = { ctx ->
        ImageView(ctx).apply {
            scaleType = ImageView.ScaleType.FIT_CENTER
            val id = ctx.resources.getIdentifier(name, "drawable", ctx.packageName)
            if (id != 0) setImageResource(id)
        }
    })
}

/** Silent looping video used as a calm backdrop for the one-ayah reading mode. */
@Composable
fun VideoBackdrop(modifier: Modifier) {
    AndroidView(modifier = modifier, factory = { ctx ->
        VideoView(ctx).apply {
            val id = ctx.resources.getIdentifier("backdrop", "raw", ctx.packageName)
            setVideoPath("android.resource://${ctx.packageName}/$id")
            setOnPreparedListener { it.isLooping = true; it.setVolume(0f, 0f) }
            start()
        }
    })
}

/** Plays the recorded pronunciation of one of the 99 names. */
object NameAudio {
    private var player: MediaPlayer? = null

    fun play(ctx: Context, index: Int) {
        stop()
        val id = ctx.resources.getIdentifier("n_$index", "raw", ctx.packageName)
        if (id == 0) return
        player = MediaPlayer.create(ctx.applicationContext, id)?.also { p ->
            p.setOnCompletionListener { it.release(); if (player === it) player = null }
            p.start()
        }
    }

    fun has(ctx: Context, index: Int) = ctx.resources.getIdentifier("n_$index", "raw", ctx.packageName) != 0

    fun stop() { player?.release(); player = null }
}

/** Recorded pronunciation of single words (streamed from the Quran.com audio CDN). */
object WordAudio {
    private var player: MediaPlayer? = null
    private var queue: List<String> = emptyList()

    private fun url(sura: Int, aya: Int, pos: Int) = "https://audio.qurancdn.com/wbw/%03d_%03d_%03d.mp3".format(sura, aya, pos)

    private fun start(urls: List<String>) {
        stop()
        queue = urls
        next()
    }

    private fun next() {
        val u = queue.firstOrNull() ?: return
        queue = queue.drop(1)
        val p = MediaPlayer()
        player = p
        try {
            p.setDataSource(u)
            p.setOnPreparedListener { it.start() }
            p.setOnCompletionListener { it.release(); if (player === it) { player = null; next() } }
            p.setOnErrorListener { m, _, _ -> m.release(); if (player === m) player = null; true }
            p.prepareAsync()
        } catch (_: Exception) { p.release(); player = null }
    }

    fun play(sura: Int, aya: Int, pos: Int) = start(listOf(url(sura, aya, pos)))
    fun playAll(sura: Int, aya: Int, count: Int) = start((1..count).map { url(sura, aya, it) })
    fun stop() { queue = emptyList(); player?.release(); player = null }
}
