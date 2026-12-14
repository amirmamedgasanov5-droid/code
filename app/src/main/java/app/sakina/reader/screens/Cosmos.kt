@file:OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)

package app.sakina.reader.screens

import android.graphics.BitmapFactory
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.calculatePan
import androidx.compose.foundation.gestures.calculateZoom
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.Remove
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.PointMode
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.rotate
import androidx.compose.ui.text.drawText
import androidx.compose.ui.graphics.drawscope.scale
import androidx.compose.ui.graphics.drawscope.translate
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.Quran
import app.sakina.reader.data.RichText
import app.sakina.reader.data.Script
import app.sakina.reader.data.Translation
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.pow
import kotlin.math.sin
import kotlin.math.sqrt
import kotlin.random.Random

private class Level(val title: String, val scale: String, val fact: String, val image: String?, val credit: String, val verses: List<Pair<Int, Int>>)

private val levels = listOf(
    Level(
        "Земля", "Размер кадра: 1,3·10⁷ м (диаметр Земли 12 742 км)",
        "Наш дом, единственная известная нам планета с жизнью. Снимок сделан экипажем «Аполлона-17» 7 декабря 1972 года, когда корабль был примерно в 29 000 км от Земли. Видны Средиземное море, Африка и Антарктида.",
        "earth.jpg", "Фото: NASA, экипаж «Аполлона-17», AS17-148-22727", listOf(3 to 190),
    ),
    Level(
        "Солнечная система", "Размер кадра: около 9·10¹² м (60 а. е.)",
        "Восемь планет, пояс астероидов и пояс Койпера. Порядок орбит и периоды обращения верны (Земля делает оборот за 20 секунд, Нептуну нужно около часа), размеры тел и расстояния на схеме не в масштабе. Свет идёт от Солнца до Земли около 8 минут 20 секунд, до Нептуна около 4 часов. В 1990 году «Вояджер-1» с расстояния около 6 млрд км снял Землю: она заняла меньше одного пикселя.",
        null, "Схема нарисована приложением по данным о периодах и расстояниях", listOf(21 to 33),
    ),
    Level(
        "Млечный Путь", "Размер кадра: около 10²¹ м (100 000 световых лет)",
        "Наша галактика: диск шириной около 100 000 световых лет и сотни миллиардов звёзд (оценки от 100 до 400 млрд). Солнце лежит примерно в 26 000 световых лет от центра и делает полный оборот за 230 миллионов лет. Изнутри галактику нельзя снять целиком, поэтому это схема: число рукавов и расположение звёзд условны.",
        null, "Схема нарисована приложением", listOf(41 to 53),
    ),
    Level(
        "Галактика Андромеды", "Размер кадра: около 3·10²² м (3 млн световых лет)",
        "Ближайшая к нам большая галактика, около 2,5 млн световых лет, порядка триллиона звёзд. Вместе с Млечным Путём и примерно восьмьюдесятью другими галактиками она входит в Местную группу. Снимок в ультрафиолете, спутник GALEX.",
        "andromeda.jpg", "Изображение: NASA/JPL-Caltech, GALEX", listOf(67 to 3),
    ),
    Level(
        "Сверхглубокое поле Хаббла", "Глубина кадра: до 10²⁶ м (13 млрд световых лет)",
        "Телескоп «Хаббл» 23 дня смотрел в одну крошечную точку неба, около 1/32 000 000 всей небесной сферы, и на кадре около 5500 галактик. Свет самых далёких из них шёл к нам свыше 13 миллиардов лет.",
        "xdf.jpg", "Изображение: NASA, ESA, G. Illingworth, D. Magee, P. Oesch, R. Bouwens и команда HUDF09", listOf(51 to 47),
    ),
    Level(
        "Граница наблюдаемого", "Размер кадра: около 9·10²⁶ м (радиус примерно 46 млрд световых лет)",
        "Карта древнейшего света по данным обсерватории «Планк»: так выглядело небо, когда Вселенной было около 370 000 лет. Оттенки показывают разницу температур в доли градуса при средней 2,725 К. Дальше телескопы заглянуть не могут. Что за этой границей, наука не знает: «мультивселенная» остаётся гипотезой, её нельзя ни проверить, ни наблюдать, и приложение её не утверждает.",
        "cmb.jpg", "Карта: ESA и коллаборация «Планк», NASA/JPL-Caltech", listOf(65 to 12),
    ),
    Level(
        "За пределами видимого", "Здесь заканчиваются данные науки",
        "Дальше наблюдать нельзя, и мы не берёмся рисовать то, чего не знаем. Коран говорит о семи небесах (65:12, 67:3), о Курси, который объемлет небеса и землю, и об Арше. Как они устроены и как соотносятся с научными моделями, нам не сообщено: знание об этом у Аллаха. Приложение не отождествляет их ни с мультивселенной, ни с какими-либо слоями космоса.",
        null, "", listOf(2 to 255),
    ),
)

private fun smooth(a: Float, b: Float, x: Float): Float { val t = ((x - a) / (b - a)).coerceIn(0f, 1f); return t * t * (3 - 2 * t) }
private fun lerp(a: Float, b: Float, t: Float) = a + (b - a) * t

@Composable
fun CosmosScreen(c: AppContainer, nav: NavController, startLevel: Int = 0) {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    var idx by rememberSaveable(startLevel) { mutableIntStateOf(startLevel) }
    var from by remember { mutableIntStateOf(idx) }
    var out by remember { mutableStateOf(true) }
    var busy by remember { mutableStateOf(false) }
    val prog = remember { Animatable(1f) }
    val images by produceState(emptyMap<String, ImageBitmap>()) {
        value = withContext(Dispatchers.IO) {
            levels.mapNotNull { l -> l.image?.let { n -> runCatching { n to BitmapFactory.decodeStream(ctx.assets.open("cosmos/$n")).asImageBitmap() }.getOrNull() } }.toMap()
        }
    }
    fun go(to: Int) {
        if (busy || to == idx || to !in levels.indices) return
        busy = true; from = idx; out = to > idx; idx = to
        scope.launch {
            prog.snapTo(0f)
            prog.animateTo(1f, tween(1500, easing = CubicBezierEasing(0.45f, 0f, 0.2f, 1f)))
            busy = false
        }
    }
    val stars = remember { List(260) { Triple(Random.nextFloat(), Random.nextFloat(), 0.4f + Random.nextFloat() * 1.4f) } }
    val lv = levels[idx]
    IosScaffold(containerColor = Color.Black, topBar = { TopBar("Чудеса Аллаха", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().background(Color.Black)) {
            Box(
                Modifier.weight(0.5f).fillMaxWidth().clip(RoundedCornerShape(0.dp))
                    .pointerInput(Unit) {
                        awaitEachGesture {
                            awaitFirstDown(requireUnconsumed = false)
                            var z = 1f; var pan = 0f; var fired = false
                            do {
                                val ev = awaitPointerEvent()
                                z *= ev.calculateZoom(); pan += ev.calculatePan().y
                                if (!fired) when {
                                    z < 0.8f || pan > 140f -> { go(idx + 1); fired = true }
                                    z > 1.25f || pan < -140f -> { go(idx - 1); fired = true }
                                }
                            } while (ev.changes.any { it.pressed })
                        }
                    },
            ) {
                val e = prog.value
                Canvas(Modifier.fillMaxSize()) {
                    val k = if (e >= 1f) 1f else if (out) 1f + 0.3f * (1 - e) else 1f + 0.3f * e
                    stars.forEach { (x, y, r) -> drawCircle(Color.White.copy(alpha = 0.35f + 0.5f * (r / 1.8f)), r * k, Offset(x * size.width, y * size.height)) }
                }
                @Composable fun layer(i: Int, s: Float, a: Float) {
                    Box(Modifier.fillMaxSize().graphicsLayer { scaleX = s; scaleY = s; alpha = a }, contentAlignment = Alignment.Center) { Scene(i, images) }
                }
                if (e >= 1f || from == idx) layer(idx, 1f, 1f)
                else {
                    val u = if (out) e else 1f - e
                    val big = if (out) idx else from
                    val small = if (out) from else idx
                    layer(big, lerp(1.7f, 1f, u), smooth(0.05f, 0.6f, u))
                    layer(small, lerp(1f, 0.06f, u), 1f - smooth(0.35f, 0.95f, u))
                }
                Column(Modifier.align(Alignment.CenterEnd).padding(end = 10.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    levels.indices.forEach { i ->
                        Box(Modifier.size(if (i == idx) 12.dp else 8.dp).clip(CircleShape).background(if (i == idx) Color(0xFFF3DE9F) else Color.White.copy(alpha = 0.35f)).clickable { go(i) })
                    }
                }
            }
            Column(
                Modifier.weight(0.5f).fillMaxWidth().background(Brush.verticalGradient(listOf(Color(0xFF0A0F14), Color(0xFF05080B)))).verticalScroll(rememberScrollState()).padding(horizontal = 18.dp, vertical = 14.dp),
                verticalArrangement = Arrangement.spacedBy(10.dp),
            ) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    IconButton({ go(idx - 1) }, enabled = idx > 0) { Icon(Icons.Rounded.Add, "Приблизить", tint = Color.White) }
                    Text(lv.title, Modifier.weight(1f), style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold, color = Color.White)
                    IconButton({ go(idx + 1) }, enabled = idx < levels.lastIndex) { Icon(Icons.Rounded.Remove, "Отдалить", tint = Color.White) }
                }
                Text(lv.scale, style = MaterialTheme.typography.labelLarge, color = Color(0xFFF3DE9F))
                val to3d = when (idx) { 0 -> "cosmos3d/earth" to "Земля и Луна в 3D"; 1 -> "cosmos3d" to "Исследовать в 3D: планеты, Вояджер-1"; 2 -> "cosmos3d/galaxy" to "Млечный Путь в 3D"; 4, 5 -> "cosmos3d/web" to "Крупномасштабная структура в 3D"; else -> null }
                if (to3d != null) Box(Modifier.fillMaxWidth().clip(RoundedCornerShape(50)).background(Color(0xFFF3DE9F)).clickable { nav.navigate(to3d.first) }.padding(vertical = 12.dp), contentAlignment = Alignment.Center) {
                    Text(to3d.second, color = Color.Black, fontWeight = FontWeight.Bold)
                }
                lv.verses.forEach { (s, a) ->
                    val ar = remember(s, a) { RichText.plain(Quran.arabic(Script.Uthmani, s, a)).trim() }
                    val ru = remember(s, a) { RichText.plain(Quran.translated(Translation.Kuliev, s, a)).trim() }
                    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(18.dp)).background(Color.White.copy(alpha = 0.07f)).padding(14.dp)) {
                        RtlText(ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 22.sp, lineHeight = 40.sp, color = Color.White))
                        Spacer(Modifier.height(6.dp))
                        Text(ru, style = MaterialTheme.typography.bodyMedium, color = Color.White.copy(alpha = 0.85f))
                        Text("Коран, ${Quran.suras.getOrNull(s - 1)?.ruMeaning ?: "сура $s"} $s:$a", style = MaterialTheme.typography.labelMedium, color = Color(0xFFF3DE9F))
                    }
                }
                if (lv.credit.isNotEmpty()) Text(lv.credit, style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.5f))
                Text("Свайп или щипок: отдалить и приблизить. Научные данные приведены по NASA и ESA.", style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.4f))
            }
        }
    }
}

@Composable
private fun Scene(i: Int, images: Map<String, ImageBitmap>) {
    val l = levels[i]
    val bmp = l.image?.let { images[it] }
    when {
        bmp != null -> Image(bmp, l.title, Modifier.fillMaxSize().padding(horizontal = 12.dp, vertical = 8.dp), contentScale = ContentScale.Fit)
        i == 1 -> SolarSystemCanvas()
        i == 2 -> GalaxyCanvas()
        else -> Box(Modifier.fillMaxSize())
    }
}

@Composable
private fun rememberClock(speed: Float = 1f): State<Float> {
    val reduced = rememberReducedMotion()
    val t = remember { mutableFloatStateOf(0f) }
    LaunchedEffect(reduced) {
        if (reduced) return@LaunchedEffect
        var last = 0L
        while (true) {
            withFrameNanosCompat { n -> if (last != 0L) t.floatValue += (n - last) / 1e9f * speed; last = n }
        }
    }
    return t
}

private suspend fun withFrameNanosCompat(block: (Long) -> Unit) { androidx.compose.runtime.withFrameNanos(block) }

private val planets = listOf( // name, a (AU), period (years), colour
    Triple("Меркурий", 0.39f, 0.24f) to Color(0xFFB5A8A0), Triple("Венера", 0.72f, 0.62f) to Color(0xFFE8C98A), Triple("Земля", 1.0f, 1.0f) to Color(0xFF4FA3FF),
    Triple("Марс", 1.52f, 1.88f) to Color(0xFFD9694A), Triple("Юпитер", 5.2f, 11.86f) to Color(0xFFD9B38C), Triple("Сатурн", 9.58f, 29.46f) to Color(0xFFE6D3A3),
    Triple("Уран", 19.2f, 84f) to Color(0xFF9AE0E8), Triple("Нептун", 30.1f, 164.8f) to Color(0xFF4F72E8),
)

@Composable
private fun SolarSystemCanvas() {
    val time by rememberClock()
    val measurer = rememberTextMeasurer()
    val belt = remember { List(420) { val a = 2.2f + Random.nextFloat() * 1.1f; Pair(a, Random.nextFloat() * 2 * PI.toFloat()) } }
    val kuiper = remember { List(520) { val a = 31f + Random.nextFloat() * 17f; Pair(a, Random.nextFloat() * 2 * PI.toFloat()) } }
    Canvas(Modifier.fillMaxSize()) {
        val cx = size.width / 2; val cy = size.height / 2
        val R = minOf(size.width, size.height) / 2 * 0.92f
        fun rad(a: Float) = R * sqrt(a) / sqrt(50f)
        drawCircle(Brush.radialGradient(listOf(Color(0xFFFFE9A8), Color(0x66FFB347), Color.Transparent), Offset(cx, cy), R * 0.16f), R * 0.16f, Offset(cx, cy))
        drawCircle(Color(0xFFFFF1C2), R * 0.05f, Offset(cx, cy))
        belt.forEach { (a, th) -> val ang = th + time / (20f * a.pow(1.5f)) * 2 * PI.toFloat(); drawCircle(Color(0xFF9B9488).copy(alpha = 0.7f), 1.1f, Offset(cx + rad(a) * cos(ang), cy + rad(a) * sin(ang) * 0.62f)) }
        kuiper.forEach { (a, th) -> drawCircle(Color(0xFF7F8CA6).copy(alpha = 0.5f), 1f, Offset(cx + rad(a) * cos(th), cy + rad(a) * sin(th) * 0.62f)) }
        planets.forEachIndexed { i, (p, col) ->
            val (name, a, period) = p
            val r = rad(a)
            drawOval(Color.White.copy(alpha = 0.14f), Offset(cx - r, cy - r * 0.62f), androidx.compose.ui.geometry.Size(2 * r, 2 * r * 0.62f), style = androidx.compose.ui.graphics.drawscope.Stroke(1f))
            val ang = i * 0.9f + time / (20f * period) * 2 * PI.toFloat()
            val px = cx + r * cos(ang); val py = cy + r * sin(ang) * 0.62f
            val pr = if (a > 5f) 6f else 4f
            drawCircle(col, pr, Offset(px, py))
            if (name == "Земля" || a > 5f) {
                val t = measurer.measure(name, TextStyle(fontSize = 10.sp, color = Color.White.copy(alpha = 0.8f)))
                drawText(t, topLeft = Offset(px + pr + 3f, py - t.size.height / 2f))
            }
        }
    }
}

@Composable
private fun GalaxyCanvas() {
    val time by rememberClock()
    val measurer = rememberTextMeasurer()
    val buckets = remember {
        val rnd = Random(11)
        val b = List(4) { ArrayList<Offset>() }
        repeat(7600) {
            val arm = rnd.nextInt(4)
            val r = rnd.nextFloat().pow(0.62f)
            val g = (rnd.nextFloat() + rnd.nextFloat() + rnd.nextFloat() - 1.5f) * 0.55f * (1.25f - r)
            val th = arm * (PI.toFloat() / 2) + r * 4.4f + g
            val rr = r * 0.95f
            val bi = when { r < 0.28f -> 0; r < 0.55f -> 1; r < 0.8f -> 2; else -> 3 }
            b[bi].add(Offset(rr * cos(th), rr * sin(th)))
        }
        repeat(1800) { val a = rnd.nextFloat() * 2 * PI.toFloat(); val rr = (rnd.nextFloat() + rnd.nextFloat()) * 0.11f; b[0].add(Offset(rr * cos(a), rr * sin(a))) }
        b
    }
    val colors = listOf(Color(0xFFFFE2A8), Color(0xFFF2E3C4), Color(0xFFBCD2FF), Color(0xFF8FB4FF))
    val sunR = 0.56f; val sunTh = 1.1f
    Canvas(Modifier.fillMaxSize()) {
        val cx = size.width / 2; val cy = size.height / 2
        val R = minOf(size.width, size.height) / 2 * 0.95f
        val tilt = 0.62f
        val rot = time * 0.04f
        drawCircle(Brush.radialGradient(listOf(Color(0x99FFD58A), Color(0x33FFB060), Color.Transparent), Offset(cx, cy), R * 0.7f), R * 0.7f, Offset(cx, cy))
        translate(cx, cy) {
            scale(R, R * tilt, Offset.Zero) { rotate(Math.toDegrees(rot.toDouble()).toFloat(), Offset.Zero) {
                buckets.forEachIndexed { i, pts -> drawPoints(pts, PointMode.Points, colors[i].copy(alpha = 0.85f), strokeWidth = (if (i == 0) 1.9f else 1.5f) / R) }
            } }
        }
        val a = rot + sunTh
        val sx = cx + R * sunR * cos(a); val sy = cy + R * tilt * sunR * sin(a)
        drawCircle(Color(0xFFFFF1C2), 5f, Offset(sx, sy)); drawCircle(Color(0xFFF3DE9F), 11f, Offset(sx, sy), style = androidx.compose.ui.graphics.drawscope.Stroke(1.5f))
        val t = measurer.measure("Солнце: мы здесь", TextStyle(fontSize = 11.sp, color = Color.White))
        drawText(t, topLeft = Offset(sx + 14f, sy - t.size.height / 2f))
    }
}
