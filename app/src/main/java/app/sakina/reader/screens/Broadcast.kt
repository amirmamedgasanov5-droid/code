package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import android.content.Context
import android.content.Intent
import android.util.Base64
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import org.json.JSONArray
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin
import kotlin.random.Random

/** A message from the app's admin: a letter plus an optional full-screen effect shown at launch. */
data class Announcement(val id: String, val title: String, val body: String, val effect: String)

object Broadcast {
    /** Where the admin publishes the current message (a JSON file; the last entry is the active one). */
    const val URL = "https://raw.githubusercontent.com/amirmamedgasanov5-droid/code/ccr-650502b1-wbu2cc/announcements.json"
    private const val ADMIN_PASS = "sakina-admin"
    private const val PREFIX = "SAKINA1:"

    var pending by mutableStateOf<Announcement?>(null)

    private fun sp(c: Context) = c.getSharedPreferences("sakina", Context.MODE_PRIVATE)
    fun isAdmin(c: Context) = sp(c).getBoolean("admin", false)
    fun unlock(c: Context, pass: String): Boolean = (pass == ADMIN_PASS).also { if (it) sp(c).edit().putBoolean("admin", true).apply() }
    fun lock(c: Context) = sp(c).edit().putBoolean("admin", false).apply()

    fun toJson(a: Announcement) = JSONObject().put("id", a.id).put("title", a.title).put("body", a.body).put("effect", a.effect)
    private fun fromJson(o: JSONObject) = Announcement(o.optString("id"), o.optString("title"), o.optString("body"), o.optString("effect", "salute"))

    fun encode(a: Announcement) = PREFIX + Base64.encodeToString(toJson(a).toString().toByteArray(), Base64.URL_SAFE or Base64.NO_WRAP)
    fun decode(s: String): Announcement? = try {
        val i = s.indexOf(PREFIX); require(i >= 0)
        val code = s.substring(i + PREFIX.length).takeWhile { !it.isWhitespace() }
        fromJson(JSONObject(String(Base64.decode(code, Base64.URL_SAFE))))
    } catch (_: Exception) { null }

    /** Fetches the active message from the published file; null when nothing is published or there is no network. */
    fun fetch(): Announcement? = try {
        val con = URL(URL).openConnection() as HttpURLConnection
        con.connectTimeout = 6000; con.readTimeout = 6000
        val text = con.inputStream.bufferedReader().use { it.readText() }.trim()
        if (text.startsWith("[")) JSONArray(text).let { a -> if (a.length() == 0) null else fromJson(a.getJSONObject(a.length() - 1)) } else fromJson(JSONObject(text))
    } catch (_: Exception) { null }

    fun seen(c: Context, id: String) = sp(c).getString("seen_announcement", "") == id
    fun markSeen(c: Context, id: String) = sp(c).edit().putString("seen_announcement", id).apply()
}

/** Letter dialog with a fireworks or confetti effect over the whole screen. */
@Composable
fun BroadcastOverlay() {
    val ctx = LocalContext.current
    val a = Broadcast.pending ?: return
    val close = { Broadcast.markSeen(ctx, a.id); Broadcast.pending = null }
    AlertDialog(
        onDismissRequest = close,
        title = { Text(a.title.ifBlank { "Сакина" }) },
        text = { Text(a.body) },
        confirmButton = { TextButton(close) { Text("Закрыть") } },
    )
    if (a.effect != "none") {
        androidx.compose.ui.window.Dialog(onDismissRequest = close, properties = androidx.compose.ui.window.DialogProperties(usePlatformDefaultWidth = false, dismissOnClickOutside = false, dismissOnBackPress = false)) {
            Box(Modifier.fillMaxSize()) { Effects(a.effect) }
        }
    }
}

private class Spark(val x: Float, val y: Float, val start: Float, val hue: Float, val vx: Float, val speed: Float)

@Composable
fun Effects(kind: String) {
    var t by remember { mutableFloatStateOf(0f) }
    LaunchedEffect(Unit) {
        var last = withFrameNanos { it }
        while (true) { val n = withFrameNanos { it }; t += (n - last) / 1e9f; last = n }
    }
    val bursts = remember { List(10) { Spark(Random.nextFloat() * .7f + .15f, Random.nextFloat() * .4f + .12f, it * .6f, Random.nextFloat() * 360f, 0f, 0f) } }
    val pieces = remember { List(110) { Spark(Random.nextFloat(), -Random.nextFloat() * .6f, Random.nextFloat() * 3f, Random.nextFloat() * 360f, (Random.nextFloat() - .5f) * .15f, .12f + Random.nextFloat() * .18f) } }
    Canvas(Modifier.fillMaxSize()) {
        if (kind == "confetti") {
            pieces.forEach { p ->
                val age = (t + p.start) % 7f
                val y = p.y + age * p.speed * 1.4f
                val x = p.x + p.vx * age + sin(age * 3f + p.hue) * .02f
                drawRect(Color.hsv(p.hue, .75f, 1f), Offset(x * size.width, y * size.height), androidx.compose.ui.geometry.Size(9.dp.toPx(), 14.dp.toPx()))
            }
        } else {
            bursts.forEach { b ->
                val age = (t - b.start).let { if (it < 0) -1f else it % 6f }
                if (age in 0f..2.4f) {
                    val cx = b.x * size.width; val cy = b.y * size.height
                    val alpha = (1f - age / 2.4f).coerceIn(0f, 1f)
                    for (k in 0 until 32) {
                        val ang = 2f * PI.toFloat() * k / 32
                        val r = age * 130.dp.toPx() * (1f - age / 6f)
                        val gy = age * age * 38.dp.toPx()
                        drawCircle(Color.hsv((b.hue + k * 3) % 360, .7f, 1f, alpha), 3.2.dp.toPx(), Offset(cx + cos(ang) * r, cy + sin(ang) * r + gy))
                    }
                }
            }
        }
    }
}

/** Admin panel: compose a letter, preview the effect, share it as a code, or copy JSON to publish for everyone. */
@Composable
fun BroadcastAdminScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    var title by remember { mutableStateOf("") }
    var body by remember { mutableStateOf("") }
    var effect by remember { mutableStateOf("salute") }
    val clip = androidx.compose.ui.platform.LocalClipboardManager.current
    fun make() = Announcement(System.currentTimeMillis().toString(), title.trim(), body.trim(), effect)
    val filled = title.isNotBlank() || body.isNotBlank()
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Панель администратора", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            item {
                SCard {
                    Text("Письмо и эффект при входе", style = MaterialTheme.typography.titleMedium)
                    Spacer(Modifier.height(8.dp))
                    OutlinedTextField(title, { title = it }, Modifier.fillMaxWidth(), label = { Text("Заголовок") }, singleLine = true)
                    Spacer(Modifier.height(8.dp))
                    OutlinedTextField(body, { body = it }, Modifier.fillMaxWidth(), label = { Text("Текст письма") }, minLines = 4)
                    Spacer(Modifier.height(8.dp))
                    Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        listOf("salute" to "Салют", "confetti" to "Конфетти", "none" to "Без эффекта").forEach { (k, n) -> Pill(n, effect == k) { effect = k } }
                    }
                    Spacer(Modifier.height(12.dp))
                    Button({ Broadcast.pending = make() }, Modifier.fillMaxWidth(), enabled = filled) { Text("Предпросмотр") }
                }
            }
            item {
                SCard {
                    Text("Отправить пользователям", style = MaterialTheme.typography.titleMedium)
                    Spacer(Modifier.height(6.dp))
                    Text("Всем сразу: скопируйте JSON и добавьте его в файл announcements.json в репозитории, приложение у всех покажет письмо при следующем запуске. Напрямую: отправьте код через Bluetooth, Nearby Share или мессенджер, получатель вставит его в «Настройки → Мои данные → Ввести код сообщения».", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(10.dp))
                    OutlinedButton({
                        val i = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, Broadcast.encode(make()))
                        ctx.startActivity(Intent.createChooser(i, "Отправить код"))
                    }, Modifier.fillMaxWidth(), enabled = filled) { Text("Поделиться кодом") }
                    Spacer(Modifier.height(8.dp))
                    OutlinedButton({
                        clip.setText(androidx.compose.ui.text.AnnotatedString(Broadcast.toJson(make()).toString(2)))
                        android.widget.Toast.makeText(ctx, "JSON скопирован", android.widget.Toast.LENGTH_SHORT).show()
                    }, Modifier.fillMaxWidth(), enabled = filled) { Text("Скопировать JSON для публикации") }
                }
            }
            item { TextButton({ Broadcast.lock(ctx); nav.popBackStack() }) { Text("Выйти из режима администратора") } }
        }
    }
}

/** Dialog where any user can paste a message code received from the admin. */
@Composable
fun MessageCodeDialog(onDismiss: () -> Unit) {
    var code by remember { mutableStateOf("") }
    var bad by remember { mutableStateOf(false) }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Код сообщения") },
        text = {
            Column {
                OutlinedTextField(code, { code = it; bad = false }, Modifier.fillMaxWidth(), label = { Text("Вставьте код SAKINA1:…") }, minLines = 2, isError = bad)
                if (bad) Text("Код не распознан", color = MaterialTheme.colorScheme.error)
            }
        },
        confirmButton = { TextButton({ val a = Broadcast.decode(code); if (a == null) bad = true else { Broadcast.pending = a; onDismiss() } }) { Text("Показать") } },
        dismissButton = { TextButton(onDismiss) { Text("Отмена") } },
    )
}
