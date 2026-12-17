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
import app.sakina.reader.data.Prefs

/** Окно «Что нового» — один раз после установки или обновления. */
private val news = listOf(
    "Версия 1.0.7: исправлен переход в «Имена» и «Хадисы» с главной (вёл не туда); добавлена кнопка «Написать в поддержку» в меню и настройках",
    "Версия 1.0.6: озвучка всех 99 имён Аллаха (запись Аюба); анимации: стрелки раскрытия переворачиваются, группы и текст плавно раскрываются, карточки пружинят при нажатии и мягко появляются, плавная смена темы, полосы прогресса доезжают плавно; лицензия приложения в настройках",
    "Версия 1.0.5: новый дизайн: плоские карточки с тонкой обводкой без теней, меньше зелёного; разделы справа (Главная, Коран, Поминание, Вместе), поиск, тема и уведомления сверху, всё остальное в боковом меню; убрали лишние кнопки Утро/Вечер/Дуа из Корана в азкарах",
    "Версия 1.0.4: новые цветные иконки во всех разделах; озвучка азкаров теперь у 209 из 267 дуа (файлы сверены с текстом по распознаванию речи)",
    "Версия 1.0.3: новая озвучка имён Аллаха (75 из 99, внутри приложения, без интернета)",
    "Версия 1.0.2: новые цветные иконки азкаров с арабской каллиграфией, новый фон, озвучка азкаров Hisnul Muslim лежит внутри приложения (работает без интернета)",
    "Версия 1.0.0 — первый полный выпуск «Сакины»",
    "Аккаунт: регистрация и вход по почте в окошке. Закладки, прогресс, задачи, азкары и настройки сохраняются в облаке и переносятся на другое устройство; данные, что уже были на телефоне, не теряются",
    "Чудеса Аллаха: единая трёхмерная вселенная в реальном масштабе — от Земли и Луны через Солнечную систему (с Вояджером-1), Млечный путь и галактики до космической паутины. Щепотка двумя пальцами и кнопки «+» и «−» для масштаба, режим ✥ для сдвига",
    "Дуа в конце Корана (после суры 114 и на последней странице мусхафа): просьба о прощении для создателя приложения, его семьи и всех верующих, с переводом",
    "Чтение Корана: мусхаф постранично, таджвид цветом, красивое чтение с видео, чтецы 1 и 2 (выбор запоминается), закладки и избранное",
    "Азкары: утро и вечер раздельно, озвучка, разъяснения с источниками, аяты Корана звучат как в Коране, счётчики и напоминания",
    "Хадисы: шарх к 40 хадисам ан-Навави, большая подборка мудрых изречений и слова учёных, карточки, копирование и «Поделиться»",
    "Имена Аллаха, календарь, алфавит и Учитель Корана, арабская грамматика (82 урока), чтение с наставником",
    "Намаз: пошаговый гид с фигурками и курс «Пойми свой намаз» — 13 уроков, корни слов, трекер на 30 дней",
    "Личности ислама: граф связей с режимами просмотра",
    "Библиотека проверенных книг, чтение вслух нейроголосами, квиз",
    "Сакин: 120 анимированных моментов в виджете и в приложении (выключается в настройках)",
    "Планшеты: постоянная боковая панель на широком экране",
    "Азкары в режиме «Картинки»: набор и порядок как в старом приложении, свои иконки одним стилем; шрифт и начертание везде одинаковые",
    "Иконки: плоские цветные, без лиц и животных (Twemoji и Noto)",
    "Плавные переходы, скелетоны загрузки, быстрый запуск, исправлены знаки-кружки в арабском тексте",
)

@Composable
fun WhatsNewDialog(version: String) {
    val ctx = LocalContext.current
    val sp = remember { ctx.getSharedPreferences("sakina_whatsnew", 0) }
    var show by remember { mutableStateOf(sp.getString("seen", "") != version) }
    var salute by remember { mutableStateOf(false) }
    if (salute) { Fireworks { salute = false }; return }
    if (!show) return
    fun close() { sp.edit().putString("seen", version).apply(); show = false; salute = true }
    AlertDialog(
        onDismissRequest = { close() },
        title = { Text("Что нового · $version") },
        text = { Column(Modifier.verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(8.dp)) { news.forEach { Text("•  $it") } } },
        confirmButton = { TextButton({ close() }) { Text("Понятно") } },
    )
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
