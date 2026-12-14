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

    fun stop() { gen++; runCatching { mp?.release() }; mp = null; current = null; loading = false }

    private val main = android.os.Handler(android.os.Looper.getMainLooper())
    private var gen = 0
    private lateinit var dir: java.io.File

    /** Файл скачивается один раз и дальше играет с устройства: без интернета и без зависимости от сервера. */
    fun toggle(ctx: Context, name: String, url: String? = null) {
        if (current == name) { stop(); return }
        stop()
        dir = java.io.File(ctx.filesDir, if (url != null) "azkar/direct" else "azkar/$pack").also { it.mkdirs() }
        current = name; loading = true; failed = false
        val g = ++gen
        val f = java.io.File(dir, "$name.mp3")
        val packNow = pack
        Thread {
            val ok = f.length() > 1000 || runCatching {
                val tmp = java.io.File(f.path + ".part")
                val con = java.net.URL(url ?: "https://www.quran.ink/mp3/krepost/$packNow/$name.mp3").openConnection() as java.net.HttpURLConnection
                con.connectTimeout = 10_000; con.readTimeout = 15_000
                con.inputStream.use { i -> tmp.outputStream().use { i.copyTo(it) } }
                if (tmp.length() > 1000) tmp.renameTo(f) else { tmp.delete(); false }
            }.getOrDefault(false)
            main.post {
                if (g != gen) return@post
                if (!ok) { stop(); failed = true; return@post }
                val p = MediaPlayer()
                mp = p
                runCatching {
                    p.setAudioAttributes(AudioAttributes.Builder().setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).setUsage(AudioAttributes.USAGE_MEDIA).build())
                    p.setDataSource(f.path)
                    p.setOnPreparedListener { if (mp === it) { loading = false; it.start() } }
                    p.setOnCompletionListener { if (mp === it) stop() }
                    p.setOnErrorListener { it2, _, _ -> if (mp === it2) { stop(); failed = true; f.delete() }; true }
                    p.prepareAsync()
                }.onFailure { stop(); failed = true }
            }
        }.start()
    }
}

/** Кнопка «Слушать» для арабского блока; ничего не рисует, если для записи нет озвучки. [url] — прямая ссылка (аят чтеца). */
@Composable
fun AzkarPlayButton(name: String?, modifier: Modifier = Modifier, url: String? = null) {
    if (name == null) return
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { AzkarAudio.init(ctx) }
    val on = AzkarAudio.current == name
    DisposableEffect(name) { onDispose { if (AzkarAudio.current == name) AzkarAudio.stop() } }
    FilledTonalIconButton({ AzkarAudio.toggle(ctx, name, url) }, modifier) {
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
