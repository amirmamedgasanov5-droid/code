package app.sakina.reader.screens

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import app.sakina.reader.ui.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.sakina.reader.data.Prefs

/** Окно «Что нового» — один раз после установки или обновления. */
private val news = listOf(
    "Версия 1.0.0 — первый полный выпуск «Сакины»",
    "Новый дизайн: плоские карточки с тонкой обводкой, спокойные цвета, боковое меню со всеми разделами; справа на планшете и внизу на телефоне: Главная, Коран, Поминание, Вместе; поиск, тема и уведомления всегда под рукой",
    "Анимации: стрелки раскрытия переворачиваются, группы и тексты плавно раскрываются, карточки пружинят при нажатии, плавная смена темы",
    "Озвучка всех 99 имён Аллаха: запись для приложения, работает без интернета",
    "Озвучка азкаров внутри приложения (209 из 267 дуа, без интернета)",
    "Азкары: утро и вечер раздельно, режим «Картинки» с цветными иконками и арабской каллиграфией, разъяснения с источниками, счётчики и напоминания",
    "Аккаунт: регистрация и вход по почте. Закладки, прогресс, задачи, азкары и настройки сохраняются в облаке и переносятся на другое устройство",
    "Чтение Корана: мусхаф постранично, таджвид цветом, красивое чтение с видео, чтецы 1 и 2, закладки и избранное",
    "Хадисы: шарх к 40 хадисам ан-Навави, подборка мудрых изречений и слова учёных, карточки, копирование и «Поделиться»",
    "Календарь, алфавит и Учитель Корана, арабская грамматика (82 урока), чтение с наставником",
    "Намаз: пошаговый гид с фигурками и курс «Пойми свой намаз» — 13 уроков, корни слов, трекер на 30 дней",
    "Чудеса Аллаха: трёхмерная вселенная в реальном масштабе. Личности ислама: граф связей",
    "Библиотека проверенных книг, чтение вслух нейроголосами, квиз, Сакин: 120 анимированных моментов в виджете и в приложении",
    "Поддержка: «Написать в поддержку» в меню и настройках. Лицензия и благодарности — в настройках",
)

private val letterNews = listOf(
    "Золотая тема и новый значок: чёрный фон и золотая каллиграфия",
    "Арабская каллиграфия на главной и в заголовках",
    "Чётки (тасбих): золотое кольцо, счёт кругов, вибрация",
    "Тафсир читать легче: плотный шрифт, главное выделено жирным",
    "Больше тем оформления: Золото, Изумруд, Роза, Графит, Хвоя, Океан",
    "Азербайджанский язык: интерфейс и азкары на русском и азербайджанском",
)

/** Письмо-поздравление с обновлением: обращение по имени, золотая каллиграфия, короткий список нового. */
@Composable
fun WhatsNewDialog(version: String) {
    val ctx = LocalContext.current
    val sp = remember { ctx.getSharedPreferences("sakina_whatsnew", 0) }
    val key = remember { version + "#" + runCatching { @Suppress("DEPRECATION") ctx.packageManager.getPackageInfo(ctx.packageName, 0).versionCode }.getOrDefault(0) }
    var show by remember { mutableStateOf(sp.getString("seen", "") != key) }
    var salute by remember { mutableStateOf(false) }
    if (salute) { Fireworks { salute = false }; return }
    if (!show) return
    val fromAccount = app.sakina.reader.data.Cloud.email?.substringBefore('@')?.replaceFirstChar { it.uppercase() }
    var typed by remember { mutableStateOf(sp.getString("name", "") ?: "") }
    val name = (fromAccount ?: typed).trim()
    fun close() { if (typed.isNotBlank()) sp.edit().putString("name", typed.trim()).apply(); sp.edit().putString("seen", key).apply(); show = false; salute = true }
    androidx.compose.ui.window.Dialog(onDismissRequest = { close() }, properties = androidx.compose.ui.window.DialogProperties(usePlatformDefaultWidth = false)) {
        LetterCard(fromAccount, typed, { typed = it }, ::close)
    }
}

@Composable
internal fun LetterCard(fromAccount: String?, typed: String, onTyped: (String) -> Unit, close: () -> Unit) {
    val name = (fromAccount ?: typed).trim()
    run {
        val gold = MaterialTheme.colorScheme.primary
        Surface(Modifier.padding(16.dp).widthIn(max = 560.dp).fillMaxWidth(), shape = androidx.compose.foundation.shape.RoundedCornerShape(28.dp), color = MaterialTheme.colorScheme.surface, border = androidx.compose.foundation.BorderStroke(1.5.dp, gold)) {
            Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 24.dp, vertical = 26.dp), verticalArrangement = Arrangement.spacedBy(12.dp), horizontalAlignment = androidx.compose.ui.Alignment.CenterHorizontally) {
                androidx.compose.material3.Text("السلام عليكم ورحمة الله وبركاته", style = MaterialTheme.typography.headlineSmall.copy(fontFamily = app.sakina.reader.ui.CalligraphyFont, lineHeight = 44.sp), color = gold, textAlign = androidx.compose.ui.text.style.TextAlign.Center)
                HorizontalDivider(Modifier.width(72.dp), color = gold, thickness = 2.dp)
                if (name.isNotBlank() || fromAccount == null) {
                    Text(if (name.isNotBlank()) "$name, добро пожаловать в обновлённую «Сакину»!" else "Добро пожаловать в обновлённую «Сакину»!", style = MaterialTheme.typography.titleLarge, textAlign = androidx.compose.ui.text.style.TextAlign.Center)
                }
                if (fromAccount == null) OutlinedTextField(typed, onTyped, singleLine = true, label = { Text("Как вас зовут?") }, modifier = Modifier.fillMaxWidth())
                Text("Мы обновили приложение: стало больше золота и света, а читать — удобнее. Вот что вас ждёт:", textAlign = androidx.compose.ui.text.style.TextAlign.Start, modifier = Modifier.fillMaxWidth())
                Column(Modifier.fillMaxWidth(), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    letterNews.forEach { Row { androidx.compose.material3.Text("◆", color = gold, modifier = Modifier.padding(end = 10.dp, top = 2.dp), style = MaterialTheme.typography.labelSmall); Text(it) } }
                }
                Text("Пусть Аллах примет ваши дела и сделает это приложение причиной пользы. Не забывайте нас в своих дуа.", modifier = Modifier.fillMaxWidth(), style = MaterialTheme.typography.bodyMedium.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic))
                Text("С уважением, команда «Сакины»", modifier = Modifier.fillMaxWidth(), style = MaterialTheme.typography.titleMedium, color = gold, textAlign = androidx.compose.ui.text.style.TextAlign.End)
                Button({ close() }, Modifier.fillMaxWidth(), colors = ButtonDefaults.buttonColors(containerColor = gold)) { Text("Спасибо, начать") }
            }
        }
    }
}

private class FwSpark(val x: Float, val y: Float, val vx: Float, val vy: Float, val color: Color, val delay: Float)

/** Салют: несколько залпов искр на весь экран, ~3,5 с; нажатие пропускает. Без анимации при отключённых анимациях системы. */
@Composable
private fun Fireworks(onDone: () -> Unit) {
    val reduced = app.sakina.reader.ui.rememberReducedMotion()
    if (reduced) { LaunchedEffect(Unit) { onDone() }; return }
    val palette = listOf(Color(0xFFE8D28A), Color(0xFF4FB286), Color(0xFFFF7A7A), Color(0xFF7AB8FF), Color(0xFFFFFFFF), Color(0xFFF2A65A))
    val sparks = remember {
        val r = kotlin.random.Random(System.nanoTime())
        buildList {
            repeat(6) { b ->
                val cx = 0.15f + r.nextFloat() * 0.7f; val cy = 0.12f + r.nextFloat() * 0.35f
                val col = palette[r.nextInt(palette.size)]; val d = b * 0.14f
                repeat(46) {
                    val a = r.nextFloat() * 6.2832f; val v = 0.12f + r.nextFloat() * 0.26f
                    add(FwSpark(cx, cy, kotlin.math.cos(a) * v, kotlin.math.sin(a) * v, if (r.nextInt(5) == 0) palette[r.nextInt(palette.size)] else col, d))
                }
            }
        }
    }
    val t = remember { androidx.compose.animation.core.Animatable(0f) }
    LaunchedEffect(Unit) { t.animateTo(1f, androidx.compose.animation.core.tween(3500, easing = androidx.compose.animation.core.LinearEasing)); onDone() }
    androidx.compose.foundation.Canvas(Modifier.fillMaxSize().pointerInput(Unit) { detectTapGestures { onDone() } }) {
        val life = 0.5f
        sparks.forEach { s ->
            val p = ((t.value - s.delay) / life).coerceIn(0f, 1f)
            if (p > 0f && p < 1f) {
                val e = 1f - (1f - p) * (1f - p)
                val x = (s.x + s.vx * e) * size.width
                val y = (s.y + s.vy * e + 0.12f * p * p) * size.height
                drawCircle(s.color.copy(alpha = 1f - p), radius = (5f - 3f * p) * density, center = androidx.compose.ui.geometry.Offset(x, y))
            }
        }
    }
}
