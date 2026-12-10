package app.sakina.reader.screens

import android.app.DatePickerDialog
import android.app.TimePickerDialog
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color as AColor
import android.graphics.Paint
import android.graphics.Typeface
import android.speech.tts.TextToSpeech
import android.text.Layout
import android.text.StaticLayout
import android.text.TextPaint
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import java.io.File
import java.text.SimpleDateFormat
import java.util.*

// ---------------------------------------------------------------------------------------------
// Own reminders
// ---------------------------------------------------------------------------------------------

@Composable
fun TasksScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    var adding by remember { mutableStateOf(false) }
    val fmt = remember { SimpleDateFormat("d MMMM, HH:mm", Locale("ru")) }
    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = { TopBar("Мои напоминания", onBack = { nav.popBackStack() }) },
        floatingActionButton = { FloatingActionButton({ adding = true }) { Icon(Icons.Rounded.Add, "Добавить") } },
    ) { pad ->
        if (c.tasks.list.isEmpty()) Box(Modifier.padding(pad)) { Empty("Напоминаний пока нет. Нажмите «+», чтобы добавить.") }
        else LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(c.tasks.list.toList(), key = { it.id }) { t ->
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Checkbox(t.done, { c.tasks.toggle(t) })
                        Column(Modifier.weight(1f)) {
                            Text(t.title, textDecoration = if (t.done) TextDecoration.LineThrough else null)
                            Text(fmt.format(Date(t.time)), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        IconButton({ c.tasks.remove(t) }) { Icon(Icons.Rounded.Delete, "Удалить") }
                    }
                }
            }
        }
    }
    if (adding) {
        var title by remember { mutableStateOf("") }
        val cal = remember { Calendar.getInstance().apply { add(Calendar.HOUR_OF_DAY, 1); set(Calendar.MINUTE, 0) } }
        var stamp by remember { mutableLongStateOf(cal.timeInMillis) }
        AlertDialog(
            onDismissRequest = { adding = false },
            title = { Text("Новое напоминание") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedTextField(title, { title = it }, label = { Text("О чём напомнить") })
                    OutlinedButton({
                        val k = Calendar.getInstance().apply { timeInMillis = stamp }
                        DatePickerDialog(ctx, { _, y, m, d ->
                            k.set(y, m, d)
                            TimePickerDialog(ctx, { _, h, mi -> k.set(Calendar.HOUR_OF_DAY, h); k.set(Calendar.MINUTE, mi); k.set(Calendar.SECOND, 0); stamp = k.timeInMillis }, k.get(Calendar.HOUR_OF_DAY), k.get(Calendar.MINUTE), true).show()
                        }, k.get(Calendar.YEAR), k.get(Calendar.MONTH), k.get(Calendar.DAY_OF_MONTH)).show()
                    }) { Text(fmt.format(Date(stamp))) }
                }
            },
            confirmButton = { TextButton({ if (title.isNotBlank()) { c.tasks.add(title, stamp); adding = false } }) { Text("Сохранить") } },
            dismissButton = { TextButton({ adding = false }) { Text("Отмена") } },
        )
    }
}

// ---------------------------------------------------------------------------------------------
// Go to …
// ---------------------------------------------------------------------------------------------

@Composable
fun GoToDialog(nav: NavController, onDismiss: () -> Unit) {
    var sura by remember { mutableStateOf("") }
    var aya by remember { mutableStateOf("1") }
    var page by remember { mutableStateOf("") }
    var juz by remember { mutableStateOf("") }
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Перейти к…") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(sura, { sura = it.filter(Char::isDigit).take(3) }, Modifier.weight(1f), label = { Text("Сура (1–114)") }, singleLine = true)
                    OutlinedTextField(aya, { aya = it.filter(Char::isDigit).take(3) }, Modifier.weight(1f), label = { Text("Аят") }, singleLine = true)
                }
                OutlinedTextField(page, { page = it.filter(Char::isDigit).take(3) }, Modifier.fillMaxWidth(), label = { Text("или страница (1–604)") }, singleLine = true)
                OutlinedTextField(juz, { juz = it.filter(Char::isDigit).take(2) }, Modifier.fillMaxWidth(), label = { Text("или джуз (1–30)") }, singleLine = true)
            }
        },
        confirmButton = {
            TextButton({
                val s = sura.toIntOrNull(); val p = page.toIntOrNull(); val j = juz.toIntOrNull()
                when {
                    s != null && s in 1..114 -> { nav.navigate("reader/$s/${(aya.toIntOrNull() ?: 1).coerceIn(1, Quran.sura(s).ayahCount)}"); onDismiss() }
                    p != null && p in 1..604 -> { nav.navigate("mushaf/$p"); onDismiss() }
                    j != null && j in 1..30 -> { val st = Quran.juz[j - 1].start; nav.navigate("reader/${st.sura}/${st.aya}"); onDismiss() }
                }
            }) { Text("Открыть") }
        },
        dismissButton = { TextButton(onDismiss) { Text("Отмена") } },
    )
}

// ---------------------------------------------------------------------------------------------
// Share as picture, read aloud
// ---------------------------------------------------------------------------------------------

fun shareAyahImage(ctx: Context, prefs: Prefs, sura: Int, aya: Int) {
    val w = 1080
    val pad = 80f
    val ar = TextPaint(Paint.ANTI_ALIAS_FLAG).apply {
        color = AColor.parseColor("#1B1B1B"); textSize = 62f
        typeface = androidx.core.content.res.ResourcesCompat.getFont(ctx, app.sakina.reader.R.font.amiri_quran) ?: Typeface.SERIF
    }
    val tr = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { color = AColor.parseColor("#37474F"); textSize = 40f }
    val cap = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { color = AColor.parseColor("#2E7D32"); textSize = 36f; typeface = Typeface.DEFAULT_BOLD }
    val inner = (w - pad * 2).toInt()
    val arabic = RichText.plain(Quran.arabic(Script.Uthmani, sura, aya))
    val trans = RichText.plain(Quran.translated(prefs.translations.minByOrNull { it.ordinal } ?: Translation.Kuliev, sura, aya))
    val l1 = StaticLayout.Builder.obtain(arabic, 0, arabic.length, ar, inner).setAlignment(Layout.Alignment.ALIGN_OPPOSITE).setLineSpacing(0f, 1.5f).build()
    val l2 = StaticLayout.Builder.obtain(trans, 0, trans.length, tr, inner).setLineSpacing(0f, 1.25f).build()
    val label = "${Quran.sura(sura).transcription}, $sura:$aya"
    val h = (pad * 2 + l1.height + 50 + l2.height + 70 + 40).toInt()
    val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
    val cv = Canvas(bmp)
    cv.drawColor(AColor.parseColor("#F1F8E9"))
    cv.save(); cv.translate(pad, pad); l1.draw(cv); cv.translate(0f, l1.height + 50f); l2.draw(cv); cv.restore()
    cv.drawText(label, pad, h - pad + 10f, cap)
    val dir = File(ctx.cacheDir, "share").apply { mkdirs() }
    val f = File(dir, "ayah_${sura}_$aya.png")
    f.outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
    val uri = FileProvider.getUriForFile(ctx, "${ctx.packageName}.files", f)
    val i = Intent(Intent.ACTION_SEND).setType("image/png").putExtra(Intent.EXTRA_STREAM, uri).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
    ctx.startActivity(Intent.createChooser(i, "Поделиться картинкой"))
}

/** Reads text aloud with the system Russian voice. */
object Speaker {
    private var tts: TextToSpeech? = null
    private var ready = false

    fun speak(ctx: Context, text: String) {
        val go = { tts?.speak(text, TextToSpeech.QUEUE_FLUSH, null, "sakina") }
        if (tts != null && ready) { go(); return }
        tts = TextToSpeech(ctx.applicationContext) { st ->
            if (st == TextToSpeech.SUCCESS) { tts?.language = Locale("ru"); ready = true; go() }
        }
    }

    fun stop() { tts?.stop() }
}
