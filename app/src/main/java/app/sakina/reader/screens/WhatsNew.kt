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
    "Сакин ожил: 120 моментов с анимацией в виджете (нажмите на него — скажет другое) и в приложении — он иногда выходит и говорит. Выключается в настройках",
    "Иконки заменены на плоские цветные (лучшие из наборов), без лиц и животных",
    "Новый дизайн: главная по разделам (Азкары, Читать, Учиться, Ещё) с объёмными 3D-иконками, мягкие скруглённые карточки везде",
    "Озвучка азкаров — кнопка ▶ над арабским текстом, два чтеца; аяты Корана в азкарах звучат как в Коране",
    "Разъяснения к утренним и вечерним азкарам с источниками",
    "Шарх к 40 хадисам ан-Навави, копирование, карточки и «Поделиться»",
    "Карточки для длинного текста растут вниз — ничего не обрезается",
    "Утро и вечер азкаров раздельно, без белой вспышки",
    "Библиотека проверенных книг, чтение вслух нейроголосами",
    "Быстрая загрузка: скелетоны, мгновенное «сердце», плавные переходы",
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
