package app.sakina.reader.screens

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectTransformGestures
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.lerp as lerpColor
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import kotlin.math.*
import kotlin.random.Random

private class Body(
    val name: String, val au: Float, val periodDays: Float, val phase: Float, val size: Float,
    val color: Color, val info: String, val stats: String, val rings: Boolean = false,
)

// Размеры и расстояния сжаты (иначе планеты не разглядеть). Орбиты и периоды: реальные данные.
private fun orbitR(au: Float) = 4f + 5.5f * sqrt(au)

private val bodies = listOf(
    Body("Солнце", 0f, 1f, 0f, 2.0f, Color(0xFFFFD27A), "Звезда в центре системы: содержит около 99,86% её массы. Свет идёт отсюда до Земли около 8 минут 20 секунд.", "Диаметр около 1 391 400 км"),
    Body("Меркурий", 0.387f, 88f, 0.5f, 0.26f, Color(0xFF9C9288), "Ближайшая к Солнцу и самая маленькая планета. Почти нет атмосферы, перепады температур огромные.", "Диаметр 4 879 км · от Солнца 57,9 млн км · год 88 суток"),
    Body("Венера", 0.723f, 224.7f, 2.1f, 0.46f, Color(0xFFE2C48A), "Самая горячая планета (около 465 °C) из-за плотной атмосферы из углекислого газа. Вращается в обратную сторону.", "Диаметр 12 104 км · от Солнца 108,2 млн км · год 224,7 суток"),
    Body("Земля", 1f, 365.25f, 4.0f, 0.5f, Color(0xFF3E7FD6), "Наш дом, единственная известная нам планета с жизнью. Один естественный спутник — Луна.", "Диаметр 12 742 км · от Солнца 149,6 млн км · год 365,25 суток"),
    Body("Марс", 1.524f, 687f, 5.3f, 0.32f, Color(0xFFC1623F), "Красная планета: на ней гора Олимп высотой около 22 км, два маленьких спутника.", "Диаметр 6 779 км · от Солнца 227,9 млн км · год 687 суток"),
    Body("Юпитер", 5.203f, 4332.6f, 1.0f, 1.25f, Color(0xFFD7B48F), "Крупнейшая планета: по диаметру больше 11 Земель. Большое красное пятно — шторм, который наблюдают столетиями.", "Диаметр 139 820 км · от Солнца 778,5 млн км · год 11,86 лет"),
    Body("Сатурн", 9.537f, 10759f, 3.3f, 1.05f, Color(0xFFE3CE97), "Знаменит кольцами из льда и камней. Средняя плотность планеты меньше плотности воды.", "Диаметр 116 460 км · от Солнца 1 434 млн км · год 29,4 лет", true),
    Body("Уран", 19.19f, 30687f, 0.2f, 0.72f, Color(0xFF9AD6DC), "Ледяной гигант, вращающийся «лёжа на боку»: наклон оси около 98°.", "Диаметр 50 724 км · от Солнца 2 871 млн км · год 84 года"),
    Body("Нептун", 30.07f, 60190f, 2.6f, 0.7f, Color(0xFF4A6FE0), "Самая далёкая планета. Ветры достигают примерно 2000 км/ч.", "Диаметр 49 244 км · от Солнца 4 495 млн км · год 164,8 лет"),
    Body("Вояджер-1", 170f, 0f, 0f, 0.35f, Color(0xFFFFFFFF), "Запущен 5 сентября 1977 года. Самый далёкий рукотворный объект: примерно в 170 а.е. от Солнца (около 25 млрд км, свет идёт порядка 23–24 часов), летит со скоростью около 17 км/с и с 2012 года находится в межзвёздном пространстве. Направление условное: в сторону созвездия Змееносца, севернее плоскости планет.", "Цифры приблизительные; точные и свежие — на сайте NASA (science.nasa.gov/mission/voyager)"),
)
private const val VOYAGER = 9

private class V3(val x: Float, val y: Float, val z: Float)

@Composable
fun Solar3DScreen(nav: NavController) {
    var yaw by remember { mutableFloatStateOf(0.6f) }
    var pitch by remember { mutableFloatStateOf(0.45f) }
    var dist by remember { mutableFloatStateOf(120f) }
    var distT by remember { mutableFloatStateOf(100f) }
    var focus by remember { mutableIntStateOf(-1) } // -1 = обзор
    var days by remember { mutableFloatStateOf(0f) }
    var tgt by remember { mutableStateOf(V3(0f, 0f, 0f)) }
    val stars = remember { List(320) { Triple(Random.nextFloat(), Random.nextFloat(), 0.4f + Random.nextFloat() * 1.3f) } }
    val measurer = rememberTextMeasurer()
    val reduced = rememberReducedMotion()

    fun pos(b: Body, d: Float): V3 {
        if (b.name == "Солнце") return V3(0f, 0f, 0f)
        val r = orbitR(b.au)
        if (b.periodDays == 0f) { val el = 0.61f; val a = 2.2f; return V3(r * cos(el) * cos(a), r * sin(el), r * cos(el) * sin(a)) }
        val a = b.phase + (2 * PI.toFloat()) * d / b.periodDays
        return V3(r * cos(a), 0f, r * sin(a))
    }

    LaunchedEffect(reduced) {
        var last = 0L
        while (true) {
            androidx.compose.runtime.withFrameNanos { n ->
                val dt = if (last == 0L) 0f else (n - last) / 1e9f
                last = n
                if (!reduced) days += dt * 8f
                val f = (1f - exp(-4f * dt))
                dist += (distT - dist) * f
                val want = if (focus < 0) V3(0f, 0f, 0f) else pos(bodies[focus], days)
                tgt = V3(tgt.x + (want.x - tgt.x) * f, tgt.y + (want.y - tgt.y) * f, tgt.z + (want.z - tgt.z) * f)
            }
        }
    }

    fun focusOn(i: Int) {
        focus = i
        distT = if (i < 0) 100f else if (i == VOYAGER) 5f else max(bodies[i].size * 5.5f, 3f)
    }

    Column(Modifier.fillMaxSize().background(Color.Black)) {
        TopBar("Солнечная система 3D", onBack = { nav.popBackStack() })
        Box(Modifier.weight(1f).fillMaxWidth()) {
            Canvas(
                Modifier.fillMaxSize()
                    .pointerInput(Unit) {
                        detectTapGestures { tap ->
                            val f = min(size.width, size.height).toFloat() * 1.05f
                            val cy = cos(yaw); val sy = sin(yaw); val cp = cos(pitch); val sp2 = sin(pitch)
                            var best = -2; var bd = 70f
                            bodies.forEachIndexed { i, b ->
                                val p = pos(b, days)
                                val x = p.x - tgt.x; val y = p.y - tgt.y; val z = p.z - tgt.z
                                val x1 = x * cy - z * sy; val z1 = x * sy + z * cy
                                val y2 = y * cp - z1 * sp2; val z2 = y * sp2 + z1 * cp
                                val d = dist + z2
                                if (d > 0.1f) {
                                    val px = size.width / 2f + f * x1 / d; val py = size.height / 2f - f * y2 / d
                                    val dd = hypot(px - tap.x, py - tap.y) - f * b.size / d
                                    if (dd < bd) { bd = dd; best = i }
                                }
                            }
                            if (best >= 0) focusOn(best)
                        }
                    }
                    .pointerInput(Unit) {
                        detectTransformGestures { _, pan, zoom, _ ->
                            yaw -= pan.x * 0.008f
                            pitch = (pitch + pan.y * 0.008f).coerceIn(-1.45f, 1.45f)
                            distT = (distT / zoom).coerceIn(1.6f, 150f)
                            dist = (dist / zoom).coerceIn(1.6f, 150f)
                        }
                    },
            ) {
                val w = size.width; val h = size.height
                val f = min(w, h) * 1.05f
                val cy = cos(yaw); val sy = sin(yaw); val cp = cos(pitch); val sp2 = sin(pitch)
                class P(val x: Float, val y: Float, val d: Float)
                fun proj(px: Float, py: Float, pz: Float): P {
                    val x = px - tgt.x; val y = py - tgt.y; val z = pz - tgt.z
                    val x1 = x * cy - z * sy; val z1 = x * sy + z * cy
                    val y2 = y * cp - z1 * sp2; val z2 = y * sp2 + z1 * cp
                    val d = dist + z2
                    return P(w / 2f + f * x1 / d, h / 2f - f * y2 / d, d)
                }
                stars.forEach { (x, y, r) -> drawCircle(Color.White.copy(alpha = 0.3f + 0.5f * (r / 1.7f)), r, Offset(((x + yaw * 0.02f) % 1f + 1f) % 1f * w, y * h)) }
                // орбиты
                for (k in 1..8) {
                    val r = orbitR(bodies[k].au)
                    var prev: P? = null
                    val n = 120
                    for (s in 0..n) {
                        val a = 2 * PI.toFloat() * s / n
                        val p = proj(r * cos(a), 0f, r * sin(a))
                        val pr = prev
                        if (pr != null && p.d > 0.2f && pr.d > 0.2f) drawLine(Color.White.copy(alpha = if (k == focus) 0.55f else 0.2f), Offset(pr.x, pr.y), Offset(p.x, p.y), 1.2f)
                        prev = p
                    }
                }
                // линия до Вояджера
                run {
                    val v = pos(bodies[VOYAGER], days)
                    val a = proj(0f, 0f, 0f); val b = proj(v.x, v.y, v.z)
                    if (a.d > 0.2f && b.d > 0.2f) drawLine(Color.White.copy(alpha = 0.18f), Offset(a.x, a.y), Offset(b.x, b.y), 1f)
                }
                val sun = proj(0f, 0f, 0f)
                val order = bodies.indices.sortedByDescending { val p = pos(bodies[it], days); proj(p.x, p.y, p.z).d }
                for (i in order) {
                    val b = bodies[i]
                    val wp = pos(b, days)
                    val p = proj(wp.x, wp.y, wp.z)
                    if (p.d < 0.15f) continue
                    val rp = (f * b.size / p.d).coerceAtLeast(if (i == VOYAGER) 2.5f else 1.6f)
                    val c = Offset(p.x, p.y)
                    if (i == 0) {
                        drawCircle(Brush.radialGradient(listOf(Color(0x66FFB347), Color(0x22FF8A00), Color.Transparent), c, rp * 3.4f), rp * 3.4f, c)
                        drawCircle(Brush.radialGradient(listOf(Color.White, Color(0xFFFFE08A), Color(0xFFFFA726)), c, rp), rp, c)
                    } else if (i == VOYAGER) {
                        drawCircle(Color.White, rp, c)
                        drawCircle(Color(0x55FFFFFF), rp * 3f, c)
                    } else {
                        // свет: от Солнца
                        val dx = sun.x - p.x; val dy = sun.y - p.y
                        val len = max(hypot(dx, dy), 1f)
                        val hl = Offset(c.x + dx / len * rp * 0.45f, c.y + dy / len * rp * 0.45f)
                        val light = lerpColor(b.color, Color.White, 0.45f)
                        val dark = lerpColor(b.color, Color.Black, 0.82f)
                        fun ring(back: Boolean) {
                            if (!b.rings) return
                            val tilt = 0.47f
                            var prev: P? = null
                            val n = 90
                            for (rr in listOf(1.5f, 1.75f, 2.0f, 2.2f)) {
                                prev = null
                                for (s in 0..n) {
                                    val a = 2 * PI.toFloat() * s / n
                                    val lx = rr * b.size * cos(a); val lz = rr * b.size * sin(a)
                                    val ly = lz * sin(tilt); val lz2 = lz * cos(tilt)
                                    val q = proj(wp.x + lx, wp.y + ly, wp.z + lz2)
                                    val pr = prev
                                    val isBack = q.d > p.d
                                    if (pr != null && isBack == back && q.d > 0.2f && pr.d > 0.2f)
                                        drawLine(lerpColor(b.color, Color.White, 0.2f).copy(alpha = 0.5f), Offset(pr.x, pr.y), Offset(q.x, q.y), max(1f, rp * 0.09f))
                                    prev = q
                                }
                            }
                        }
                        ring(true)
                        drawCircle(Brush.radialGradient(listOf(light, b.color, dark), hl, rp * 1.6f), rp, c)
                        ring(false)
                    }
                    if (i == 0 || p.d < 140f) {
                        val tl = measurer.measure(b.name, TextStyle(color = Color.White.copy(alpha = if (i == focus) 1f else 0.75f), fontSize = 12.sp, fontWeight = if (i == focus) FontWeight.Bold else FontWeight.Normal))
                        drawText(tl, topLeft = Offset(c.x - tl.size.width / 2f, c.y + rp + 6f))
                    }
                }
            }
            Text("Двигайте пальцем — вращать, щипок — приблизить, нажмите на планету — лететь к ней", Modifier.align(Alignment.TopCenter).padding(10.dp),
                style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.5f))
        }
        Column(Modifier.fillMaxWidth().background(Color(0xFF0A0F14)).padding(vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            val b = bodies.getOrNull(focus)
            Column(Modifier.padding(horizontal = 16.dp).heightIn(min = 130.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(b?.name ?: "Обзор системы", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, color = Color.White)
                Text(b?.stats ?: "Орбиты и периоды обращения — по реальным данным (1 секунда = 8 суток). Размеры планет и расстояния сжаты, иначе их не разглядеть.", style = MaterialTheme.typography.labelMedium, color = Color(0xFFF3DE9F))
                Text(b?.info ?: "Выберите тело ниже или нажмите на него на экране.", style = MaterialTheme.typography.bodyMedium, color = Color.White.copy(alpha = 0.88f))
            }
            LazyRow(contentPadding = PaddingValues(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                item { Chip("Обзор", focus < 0) { focusOn(-1) } }
                itemsIndexed(bodies) { i, bd -> Chip(bd.name, focus == i) { focusOn(i) } }
            }
        }
    }
}

@Composable
private fun Chip(text: String, on: Boolean, onClick: () -> Unit) {
    Box(
        Modifier.clip(RoundedCornerShape(50)).background(if (on) Color(0xFFF3DE9F) else Color.White.copy(alpha = 0.1f)).clickable(onClick = onClick).padding(horizontal = 14.dp, vertical = 8.dp),
    ) { Text(text, style = MaterialTheme.typography.labelLarge, color = if (on) Color.Black else Color.White) }
}
