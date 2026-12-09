package app.nurayat.quran.audio

import android.media.AudioAttributes
import android.media.MediaPlayer
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import app.nurayat.quran.data.Quran

/**
 * Проигрывает аяты по одному с everyayah.com и сам переходит к следующему аяту суры.
 * Аудио берётся с открытого сервера по сети; на сервере хранятся записи выбранного чтеца.
 */
class AyahPlayer {
    /** Индекс звучащего аята или -1. */
    var playing by mutableIntStateOf(-1); private set
    var loading by mutableStateOf(false); private set
    var failed by mutableStateOf(false)

    private var mp: MediaPlayer? = null
    private var reciter = ""

    fun toggle(index: Int, reciterId: String) {
        if (playing == index) stop() else play(index, reciterId)
    }

    fun play(index: Int, reciterId: String) {
        release()
        reciter = reciterId
        failed = false
        val sura = Quran.suraOf(index)
        val url = "https://everyayah.com/data/$reciterId/%03d%03d.mp3".format(sura.number, index - sura.offset + 1)
        playing = index
        loading = true
        mp = MediaPlayer().apply {
            setAudioAttributes(
                AudioAttributes.Builder()
                    .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                    .setUsage(AudioAttributes.USAGE_MEDIA).build()
            )
            setOnPreparedListener { loading = false; it.start() }
            setOnCompletionListener {
                val next = index + 1
                if (next < Quran.COUNT && Quran.suraOf(next).number == sura.number) play(next, reciter) else stop()
            }
            setOnErrorListener { _, _, _ -> failed = true; stop(); true }
            try { setDataSource(url); prepareAsync() } catch (e: Exception) { failed = true; stop() }
        }
    }

    fun stop() { release(); playing = -1; loading = false }

    private fun release() { mp?.let { runCatching { it.release() } }; mp = null }
}
