package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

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
import androidx.compose.ui.text.font.FontWeight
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
    IosScaffold(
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
        typeface = androidx.core.content.res.ResourcesCompat.getFont(ctx, app.sakina.reader.R.font.kfgqpc_uthmanic_hafs) ?: Typeface.SERIF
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

// ---------------------------------------------------------------------------------------------
// Moving data from other apps
// ---------------------------------------------------------------------------------------------

private data class KnownApp(val pkg: String, val title: String, val how: String)

private val knownApps = listOf(
    KnownApp("ing.galgaev.quran", "Коран и Сунна", "Откройте его → Закладки/Настройки → «Резервная копия». Файл появится в папке vaiQuran (файл GBookmarks.vai)."),
    KnownApp("com.quran.labs.androidquran", "Quran Android", "Закладки → меню → «Экспорт» (файл с закладками)."),
    KnownApp("com.greentech.quran", "Al Quran (Greentech)", "Закладки → меню → «Резервная копия»."),
    KnownApp("com.bitsmedia.android.muslimpro", "Muslim Pro", "Профиль → «Резервное копирование»."),
    KnownApp("com.quran.quranaudio.online", "Quran Majeed", "Настройки → «Резервная копия»."),
)

@Composable
fun ImportScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    var message by remember { mutableStateOf<String?>(null) }
    val pick = androidx.activity.compose.rememberLauncherForActivityResult(androidx.activity.result.contract.ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) {
            val r = try { Importer.import(ctx, uri, c.user) } catch (_: Exception) { null }
            message = when {
                r == null -> "Не удалось прочитать файл."
                r.bookmarks == 0 -> "Закладок в файле не найдено (${r.kind}). Новых данных нет."
                else -> "Перенесено закладок: ${r.bookmarks}" + (if (r.groups > 0) ", новых групп: ${r.groups}" else "") + " (${r.kind})."
            }
        }
    }
    var scanning by remember { mutableStateOf(false) }
    fun autoScan() {
        scanning = true
        var found = 0; var groups = 0; var files = 0
        for (f in Importer.scan()) {
            val r = try { Importer.import(ctx, android.net.Uri.fromFile(f), c.user) } catch (_: Exception) { null } ?: continue
            if (r.bookmarks > 0) { found += r.bookmarks; groups += r.groups; files++ }
        }
        scanning = false
        message = if (files == 0) "Файлов с закладками на устройстве не найдено. Сначала сделайте резервную копию в другом приложении или выберите файл вручную."
        else "Найдено файлов: $files. Перенесено закладок: $found" + (if (groups > 0) ", новых групп: $groups" else "") + "."
    }
    fun askAccess() {
        if (android.os.Build.VERSION.SDK_INT >= 30) {
            val i = android.content.Intent(android.provider.Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION, android.net.Uri.parse("package:" + ctx.packageName))
            try { ctx.startActivity(i) } catch (_: Exception) { ctx.startActivity(android.content.Intent(android.provider.Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION)) }
        }
    }
    val legacyPerm = androidx.activity.compose.rememberLauncherForActivityResult(androidx.activity.result.contract.ActivityResultContracts.RequestPermission()) { ok -> if (ok) autoScan() }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Перенос данных", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            item {
                SCard {
                    Text("Автоматический поиск", style = MaterialTheme.typography.titleMedium)
                    Spacer(Modifier.height(6.dp))
                    Text("С вашего разрешения Сакина просмотрит память телефона и найдёт резервные копии и экспорты закладок других приложений, в том числе «Коран и Сунна» (папка vaiQuran), и перенесёт их. Файлы только читаются, ничего не удаляется и не отправляется в интернет.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(12.dp))
                    app.sakina.reader.ui.LoadingButton("Найти закладки автоматически", "Ищем…", scanning, {
                        if (Importer.hasStorageAccess(ctx)) autoScan()
                        else if (android.os.Build.VERSION.SDK_INT >= 30) { message = "Разрешите доступ ко всем файлам, вернитесь и нажмите кнопку ещё раз."; askAccess() }
                        else legacyPerm.launch(android.Manifest.permission.READ_EXTERNAL_STORAGE)
                    }, Modifier.fillMaxWidth())
                }
            }
            item {
                SCard {
                    Text("Как это работает", style = MaterialTheme.typography.titleMedium)
                    Spacer(Modifier.height(6.dp))
                    Text("Android не позволяет одному приложению читать данные другого, поэтому перенос идёт через файл: сначала сохраните копию в старом приложении, затем выберите этот файл здесь. Понимаются базы SQLite (в том числе из «Коран и Сунна»), JSON-экспорты и текстовые списки вида 2:255.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(12.dp))
                    Button({ pick.launch(arrayOf("*/*")) }, Modifier.fillMaxWidth()) { Text("Выбрать файл с закладками") }
                    message?.let { Spacer(Modifier.height(10.dp)); Text(it, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold) }
                }
            }
            item { SectionLabel("Приложения на этом устройстве") }
            items(knownApps) { a ->
                val intent = remember(a.pkg) { ctx.packageManager.getLaunchIntentForPackage(a.pkg) }
                SCard {
                    Text(a.title, style = MaterialTheme.typography.titleMedium)
                    Text(if (intent != null) "Установлено" else "Не найдено на устройстве", style = MaterialTheme.typography.labelMedium, color = if (intent != null) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(4.dp))
                    Text(a.how, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    if (intent != null) { Spacer(Modifier.height(8.dp)); OutlinedButton({ ctx.startActivity(intent) }) { Text("Открыть приложение") } }
                }
            }
            item { Text("Своя резервная копия (закладки, группы, свои азкары) делается и восстанавливается в «Настройки → Мои данные».", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
        }
    }
}


// ---------------------------------------------------------------------------------------------
// Languages and translations
// ---------------------------------------------------------------------------------------------

private val langTitles = mapOf(
    "ru" to "Русский", "en" to "English", "tr" to "Türkçe", "uz" to "Oʻzbekcha", "id" to "Indonesia", "fr" to "Français", "de" to "Deutsch",
    "es" to "Español", "ur" to "اردو", "fa" to "فارسی", "tt" to "Татарча", "kk" to "Қазақша", "az" to "Azərbaycanca", "tg" to "Тоҷикӣ",
    "bn" to "বাংলা", "hi" to "हिन्दी", "zh" to "中文", "ms" to "Melayu",
)

/** All bundled translations, grouped by language; the chosen language comes first. */
@OptIn(ExperimentalLayoutApi::class)
@Composable
fun TranslationPicker(prefs: Prefs) {
    var all by remember { mutableStateOf(false) }
    val mine = prefs.language.ifEmpty { "ru" }
    val groups = Translation.entries.groupBy { it.lang }
    val order = listOf(mine) + groups.keys.filter { it != mine }
    order.forEach { lang ->
        val items = groups[lang] ?: return@forEach
        if (lang == mine || all) {
            Text(langTitles[lang] ?: lang, Modifier.padding(top = 6.dp), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { items.forEach { t -> FilterChip(t in prefs.translations, { prefs.toggleTranslation(t) }, { Text(t.title) }) } }
        }
    }
    TextButton({ all = !all }) { Text(if (all) "Свернуть" else "Переводы на других языках") }
}

/** Shown once on first launch. */
@Composable
fun LanguageScreen(prefs: Prefs, onDone: () -> Unit) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background) { pad ->
        LazyColumn(Modifier.padding(pad).fillMaxSize(), contentPadding = PaddingValues(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            item {
                Column(Modifier.padding(vertical = 16.dp)) {
                    Text("Сакина", style = MaterialTheme.typography.headlineMedium, color = MaterialTheme.colorScheme.primary)
                    androidx.compose.material3.Text("Выберите язык  ·  Dil seçin  ·  Choose your language", style = MaterialTheme.typography.titleMedium)
                    androidx.compose.material3.Text("Язык можно изменить позже: Ещё, Настройки.\nDil sonra dəyişdirilə bilər: Daha çox, Ayarlar.\nYou can change it later in Settings.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            items(Languages.all.sortedBy { when (it.code) { "ru" -> 0; "az" -> 1; "en" -> 2; else -> 3 } }) { l ->
                SCard(onClick = { prefs.setLanguage(l.code); onDone() }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(l.native, Modifier.weight(1f), style = MaterialTheme.typography.titleMedium)
                        androidx.compose.material3.Text(l.translation.title, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}
