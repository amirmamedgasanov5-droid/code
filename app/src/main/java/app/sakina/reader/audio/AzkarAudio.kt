package app.sakina.reader.audio

import android.content.Context
import android.media.AudioAttributes
import android.media.MediaPlayer
import androidx.compose.foundation.layout.size
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import app.sakina.reader.data.Content
import org.json.JSONArray

/** Озвучка азкаров: те же файлы, что в старом приложении (quran.ink/mp3/krepost). Потоковое воспроизведение. */
object AzkarAudio {
    private var files: Set<String>? = null
    private var mp: MediaPlayer? = null
    var current by mutableStateOf<String?>(null); private set
    var loading by mutableStateOf(false); private set
    var failed by mutableStateOf(false); private set
    var pack by mutableIntStateOf(1); private set

    fun init(ctx: Context) {
        if (files == null) {
            files = runCatching {
                val a = JSONArray(ctx.assets.open("azkar_audio.json").bufferedReader().use { it.readText() })
                (0 until a.length()).map { a.getString(it) }.toSet()
            }.getOrDefault(emptySet())
            pack = ctx.getSharedPreferences("sakina_azkar", 0).getInt("pack", 1)
        }
    }

    fun setPack(ctx: Context, p: Int) { pack = p; ctx.getSharedPreferences("sakina_azkar", 0).edit().putInt("pack", p).apply(); stop() }

    /** Имя файла для записи главы [chapter] № [k]; [n] — номер арабского блока (1, 2, 3). */
    fun file(chapter: Int, k: Int, n: Int = 1): String? {
        val g = Content.duaGlobal(chapter, k)
        if (g <= 0) return null
        val name = if (n <= 1) "k_$g" else "k_${g}_$n"
        return name.takeIf { files?.contains(it) == true }
    }

    fun stop() { runCatching { mp?.release() }; mp = null; current = null; loading = false }

    fun toggle(name: String) {
        if (current == name) { stop(); return }
        stop()
        current = name; loading = true; failed = false
        val p = MediaPlayer()
        mp = p
        runCatching {
            p.setAudioAttributes(AudioAttributes.Builder().setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).setUsage(AudioAttributes.USAGE_MEDIA).build())
            p.setDataSource("https://www.quran.ink/mp3/krepost/$pack/$name.mp3")
            p.setOnPreparedListener { if (mp === it) { loading = false; it.start() } }
            p.setOnCompletionListener { if (mp === it) stop() }
            p.setOnErrorListener { it2, _, _ -> if (mp === it2) { stop(); failed = true }; true }
            p.prepareAsync()
        }.onFailure { stop(); failed = true }
    }
}

/** Кнопка «Слушать» для арабского блока; ничего не рисует, если для записи нет озвучки. */
@Composable
fun AzkarPlayButton(name: String?, modifier: Modifier = Modifier) {
    if (name == null) return
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { AzkarAudio.init(ctx) }
    val on = AzkarAudio.current == name
    DisposableEffect(name) { onDispose { if (AzkarAudio.current == name) AzkarAudio.stop() } }
    FilledTonalIconButton({ AzkarAudio.toggle(name) }, modifier) {
        when {
            on && AzkarAudio.loading -> CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp)
            on -> androidx.compose.material3.Icon(Icons.Rounded.Pause, "Пауза")
            else -> androidx.compose.material3.Icon(Icons.Rounded.PlayArrow, "Слушать")
        }
    }
}

/** Кнопка слушать + выбор чтеца (1 — быстрый, 2 — медленный, лучшее качество). */
@Composable
fun AzkarListenRow(name: String?) {
    if (name == null) return
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { AzkarAudio.init(ctx) }
    androidx.compose.foundation.layout.Row(verticalAlignment = androidx.compose.ui.Alignment.CenterVertically) {
        AzkarPlayButton(name)
        TextButton({ AzkarAudio.setPack(ctx, if (AzkarAudio.pack == 1) 2 else 1) }) {
            androidx.compose.material3.Text(if (AzkarAudio.pack == 1) "Чтец 1 · быстро" else "Чтец 2 · медленно")
        }
        if (AzkarAudio.failed) androidx.compose.material3.Text("Нет сети", color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.labelMedium)
    }
}
