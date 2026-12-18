package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.border
import android.content.Intent
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.Reminders
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun SettingsScreen(c: AppContainer, nav: NavController) {
    val p = c.prefs
    val ctx = LocalContext.current
    var reciters by remember { mutableStateOf(false) }
    var codeDialog by remember { mutableStateOf(false) }
    var passDialog by remember { mutableStateOf(false) }
    var taps by remember { mutableIntStateOf(0) }
    val restore = rememberLauncherForActivityResult(androidx.activity.result.contract.ActivityResultContracts.OpenDocument()) { uri ->
        if (uri != null) {
            val text = try { ctx.contentResolver.openInputStream(uri)?.bufferedReader()?.readText() } catch (_: Exception) { null }
            android.widget.Toast.makeText(ctx, if (text != null && c.user.import(text)) "Данные восстановлены" else "Файл не подходит", android.widget.Toast.LENGTH_SHORT).show()
        }
    }
    fun reschedule() = Reminders.scheduleAll(ctx, p)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Настройки", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            AccountCard()
            SCard {
                SectionLabel("Язык / Language")
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { Languages.all.forEach { l -> Pill(l.native, p.language == l.code) { p.setLanguage(l.code) } } }
                if (p.language == "az") Text("Azərbaycan dili: duaların və izahların bir hissəsi əl ilə, qalanı avtomatik tərcümə olunub və bilən şəxs tərəfindən yoxlanılmalıdır. Tərcümə olunmamış mətnlər rusca qalır.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text(if (UiLang.isRu) "Выбор языка меняет интерфейс и перевод Корана по умолчанию." else "The language sets the interface and the default Quran translation.", Modifier.padding(top = 8.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            SCard {
                SectionLabel("Карточки")
                val pickLogo = rememberLauncherForActivityResult(androidx.activity.result.contract.ActivityResultContracts.GetContent()) { uri ->
                    if (uri != null && Cards.importImage(ctx, uri, Cards.logoFile(ctx), 512, true)) { p.putInt("card_logo", 2); android.widget.Toast.makeText(ctx, "Логотип добавлен на карточки", android.widget.Toast.LENGTH_SHORT).show() }
                }
                var logoMode by remember { mutableIntStateOf(p.intOf("card_logo", 1)) }
                Text("Логотип на карточках", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Pill("Нет", logoMode == 0) { logoMode = 0; p.putInt("card_logo", 0) }
                    Pill("Сакина", logoMode == 1) { logoMode = 1; p.putInt("card_logo", 1) }
                    if (Cards.logoFile(ctx).exists()) Pill("Мой", logoMode == 2) { logoMode = 2; p.putInt("card_logo", 2) }
                }
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedButton({ pickLogo.launch("image/*") }) { Text("Загрузить свой логотип") }
                    if (Cards.logoFile(ctx).exists()) TextButton({ Cards.logoFile(ctx).delete(); logoMode = 1; p.putInt("card_logo", 1) }) { Text("Удалить") }
                }
                Text("Лучше всего подходит PNG с прозрачным фоном.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            SCard {
                SectionLabel("Оформление")
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { ThemeMode.entries.forEach { Pill(it.title, p.themeMode == it) { p.setThemeMode(it) } } }
                Spacer(Modifier.height(12.dp))
                Text("Цветовая схема", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                    Palette.entries.forEach { pal ->
                        Box(
                            Modifier.size(44.dp).clip(CircleShape).background(Color(pal.seed))
                                .border(if (p.palette == pal) 3.dp else 0.dp, MaterialTheme.colorScheme.onSurface, CircleShape)
                                .clickable { p.setPalette(pal) },
                        )
                    }
                }
            }
            SCard {
                SectionLabel("Чтение")
                Text("Арабский текст", color = MaterialTheme.colorScheme.onSurfaceVariant)
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { Script.entries.forEach { Pill(it.title, p.script == it) { p.setScript(it) } } }
                Spacer(Modifier.height(10.dp))
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Показывать перевод", Modifier.weight(1f)); Switch(p.showTranslation, p::setShowTranslation) }
                TranslationPicker(p)
                Spacer(Modifier.height(8.dp))
                Text("Размер арабского: ${p.arabicSize}")
                Slider(p.arabicSize.toFloat(), { p.setArabicSize(it.toInt()) }, valueRange = 20f..52f)
                Text("Размер перевода: ${p.textSize}")
                Slider(p.textSize.toFloat(), { p.setTextSize(it.toInt()) }, valueRange = 12f..28f)
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Не гасить экран", Modifier.weight(1f)); Switch(p.keepScreenOn, p::setKeepScreenOn) }
                var sakinPop by remember { mutableStateOf(p.intOf("sakin_pop", 1) == 1) }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Сакин иногда появляется и говорит", Modifier.weight(1f)); Switch(sakinPop, { sakinPop = it; p.putInt("sakin_pop", if (it) 1 else 0) }) }
            }
            SCard {
                SectionLabel("Аудио")
                Row(Modifier.fillMaxWidth().clickable { reciters = true }.padding(vertical = 8.dp), verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.weight(1f)) {
                        Text("Чтец", fontWeight = FontWeight.SemiBold)
                        Text(Content.reciters.firstOrNull { it.folder == p.reciter }?.title ?: p.reciter, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
                Text("Скорость чтения", Modifier.padding(top = 8.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                var speed by remember { mutableStateOf(1f) }
                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { listOf(0.75f, 1f, 1.25f, 1.5f).forEach { v -> Pill("${v}×", speed == v) { speed = v; c.recitation.setSpeed(v) } } }
                Text("Что озвучивать", Modifier.padding(top = 12.dp), fontWeight = FontWeight.SemiBold)
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Арабский (чтец)", Modifier.weight(1f)); Switch(p.listenArabic, p::setListenArabic) }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Перевод (голос)", Modifier.weight(1f)); Switch(p.listenTranslation, p::setListenTranslation) }
                if (p.tafsirAvailable) Row(verticalAlignment = Alignment.CenterVertically) { Text("Тафсир (голос)", Modifier.weight(1f)); Switch(p.listenTafsir, p::setListenTafsir) }
                Text("Удерживайте аят при чтении, чтобы начать слушать с него. Быстрые переключатели — в плеере внизу.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text("Голос для перевода и тафсира", Modifier.padding(top = 10.dp), fontWeight = FontWeight.SemiBold)
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Голос диктора, как в «Коран и Сунна» (русский, нужен интернет)", Modifier.weight(1f)); Switch(p.recordedVoice, p::setRecordedVoice) }
                Text("Живая запись перевода Кулиева и тафсира ас-Саади. Каждый аят читается по порядку: арабский → перевод → тафсир. Нужен интернет.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Хороший голос (Яндекс и т.п.): читать текст как есть", Modifier.weight(1f)); Switch(p.goodVoice, p::setGoodVoice) }
                var engines by remember { mutableStateOf<List<Pair<String, String>>>(emptyList()) }
                LaunchedEffect(Unit) { c.listen.engines { engines = it } }
                if (engines.isNotEmpty()) FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Pill("По умолчанию", p.ttsEngine.isEmpty()) { p.setTtsEngine("") }
                    engines.forEach { (label, pkg) -> Pill(label, p.ttsEngine == pkg) { p.setTtsEngine(pkg) } }
                }
                Text("Скорость голоса: ${"%.2f".format(p.ttsRate)}", Modifier.padding(top = 6.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                Slider(p.ttsRate, { p.setTtsRate(it) }, valueRange = 0.5f..1.5f)
                OutlinedButton({ try { ctx.startActivity(Intent("com.android.settings.TTS_SETTINGS").addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)) } catch (_: Exception) { } }, Modifier.fillMaxWidth()) { Text("Настройки синтеза речи Android") }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Прокручивать за чтецом", Modifier.weight(1f)); Switch(p.followAudio, p::setFollowAudio) }
            }
            SCard {
                SectionLabel("Напоминания")
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Время для чтения", Modifier.weight(1f)); Switch(p.remindReading, { p.setRemindReading(it); reschedule() }) }
                if (p.remindReading) {
                    Text("Час напоминания: ${p.readingHour}:00")
                    Slider(p.readingHour.toFloat(), { p.setReadingHour(it.toInt()); reschedule() }, valueRange = 0f..23f, steps = 22)
                }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Утренние азкары (6:00)", Modifier.weight(1f)); Switch(p.remindMorning, { p.setRemindMorning(it); reschedule() }) }
                Row(verticalAlignment = Alignment.CenterVertically) { Text("Вечерние азкары (17:00)", Modifier.weight(1f)); Switch(p.remindEvening, { p.setRemindEvening(it); reschedule() }) }
            }
            SCard {
                SectionLabel("Мои данные")
                OutlinedButton({ nav.navigate("tasks") }, Modifier.fillMaxWidth()) { Text("Мои напоминания") }
                Spacer(Modifier.height(8.dp))
                OutlinedButton({
                    val i = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, c.user.export())
                    ctx.startActivity(Intent.createChooser(i, "Сохранить копию"))
                }, Modifier.fillMaxWidth()) { Text("Резервная копия: закладки и мои азкары") }
                Spacer(Modifier.height(8.dp))
                OutlinedButton({
                    val m = android.appwidget.AppWidgetManager.getInstance(ctx)
                    val ok = m.isRequestPinAppWidgetSupported && m.requestPinAppWidget(android.content.ComponentName(ctx, app.sakina.reader.TickerWidget::class.java), null, null)
                    if (!ok) android.widget.Toast.makeText(ctx, "Задержите палец на рабочем столе → Виджеты → Сакина", android.widget.Toast.LENGTH_LONG).show()
                }, Modifier.fillMaxWidth()) { Text("Добавить виджет «Аят дня» на экран") }
                Spacer(Modifier.height(8.dp))
                OutlinedButton({ nav.navigate("import") }, Modifier.fillMaxWidth()) { Text("Перенести из другого приложения") }
                Spacer(Modifier.height(8.dp))
                OutlinedButton({ restore.launch(arrayOf("*/*")) }, Modifier.fillMaxWidth()) { Text("Восстановить из файла") }
                Spacer(Modifier.height(8.dp))
                OutlinedButton({ codeDialog = true }, Modifier.fillMaxWidth()) { Text("Ввести код сообщения") }
            }
            SCard {
                SectionLabel("О приложении")
                if (Broadcast.isAdmin(ctx) || app.sakina.reader.data.Cloud.isAdmin) OutlinedButton({ nav.navigate("admin") }, Modifier.fillMaxWidth()) { Text("Панель администратора") }
                Text("Сакина 2.0 — чтение Корана, азкары, имена Аллаха, хадисы и книги. Аудио потоком с everyayah.com; тексты хранятся в приложении.", color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.clickable {
                    taps++
                    if (taps >= 7) { taps = 0; if (Broadcast.isAdmin(ctx) || app.sakina.reader.data.Cloud.isAdmin) nav.navigate("admin") else passDialog = true }
                })
            }
            SCard {
                SectionLabel("Поддержка")
                Text("Нашли ошибку или есть вопрос? Напишите нам, письмо откроется в вашей почте.", style = MaterialTheme.typography.bodyMedium)
                Spacer(Modifier.height(10.dp))
                OutlinedButton({ app.sakina.reader.Support.write(ctx) }, Modifier.fillMaxWidth()) { Text("Написать в поддержку") }
            }
            SCard {
                var credits by remember { mutableStateOf(false) }
                SectionLabel("Лицензия")
                Text("© 2026 Авторы приложения «Сакина». Все права защищены.", style = MaterialTheme.typography.bodyMedium)
                Spacer(Modifier.height(6.dp))
                Text("Код, дизайн, анимации, иконки, фон и озвучка имён Аллаха принадлежат авторам. Копирование, распространение, изменение и использование в других приложениях без письменного разрешения авторов запрещены.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(10.dp))
                OutlinedButton({ credits = true }, Modifier.fillMaxWidth()) { Text("Сторонние материалы и благодарности") }
                if (credits) AlertDialog(onDismissRequest = { credits = false }, confirmButton = { TextButton({ credits = false }) { Text("Закрыть") } }, title = { Text("Благодарности") }, text = {
                    Column(Modifier.verticalScroll(rememberScrollState())) {
                        Text("Иконки эмодзи: Twemoji (CC BY 4.0), Noto Emoji (Apache 2.0).\nЗначки: Phosphor Icons (MIT).\nШрифты: Aref Ruqaa, Amiri (SIL OFL 1.1), Manrope (SIL OFL 1.1), KFGQPC Uthmanic Hafs.\nБиблиотеки: Android Jetpack, Compose, Media3, Firebase.\n\nСвященные тексты, переводы и пояснения принадлежат их переводчикам и издателям. Подробный перечень источников и условий — в файлах CREDITS.md и LICENSES_AUDIT.md в репозитории проекта.", style = MaterialTheme.typography.bodySmall)
                    }
                })
            }
        }
    }
    if (codeDialog) MessageCodeDialog { codeDialog = false }
    if (passDialog) {
        var pass by remember { mutableStateOf("") }
        AlertDialog(onDismissRequest = { passDialog = false }, title = { Text("Режим администратора") },
            text = { OutlinedTextField(pass, { pass = it }, label = { Text("Пароль") }, singleLine = true, visualTransformation = androidx.compose.ui.text.input.PasswordVisualTransformation()) },
            confirmButton = { TextButton({ if (Broadcast.unlock(ctx, pass)) { passDialog = false; nav.navigate("admin") } else pass = "" }) { Text("Войти") } },
            dismissButton = { TextButton({ passDialog = false }) { Text("Отмена") } })
    }
    if (reciters) ReciterDialog(p) { reciters = false }
}
