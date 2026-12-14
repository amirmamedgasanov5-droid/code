package app.sakina.reader.screens

import android.graphics.BitmapFactory
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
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
import androidx.compose.ui.graphics.ImageBitmap
import androidx.compose.ui.graphics.PointMode
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import kotlin.math.*
import kotlin.random.Random

private class Poi(val name: String, val x: Float, val y: Float, val z: Float, val dist: Float, val info: String)

private class Scene3(
    val title: String, val intro: String, val pois: List<Poi>,
    val xs: FloatArray, val ys: FloatArray, val zs: FloatArray, val col: IntArray,
    val maxDist: Float, val startDist: Float,
)

private fun galaxy(): Scene3 {
    val r = Random(7)
    val n = 9000
    val xs = FloatArray(n); val ys = FloatArray(n); val zs = FloatArray(n); val col = IntArray(n)
    for (i in 0 until n) {
        if (i < 1800) { // балдж
            val rr = abs(gauss(r)) * 5f; val th = r.nextFloat() * 6.283f; val ph = acos(1 - 2 * r.nextFloat())
            xs[i] = rr * sin(ph) * cos(th); zs[i] = rr * sin(ph) * sin(th); ys[i] = rr * cos(ph) * 0.6f; col[i] = 0
        } else if (i < 7800) { // 4 рукава
            val arm = i % 4
            val t = r.nextFloat().pow(0.8f) * 3.6f
            val rad = 6f + t * 12.5f
            val ang = arm * 1.5708f + t * 1.9f + gauss(r) * 0.16f
            xs[i] = rad * cos(ang); zs[i] = rad * sin(ang); ys[i] = gauss(r) * (0.9f + 0.015f * rad); col[i] = if (r.nextFloat() < 0.18f) 2 else 1
        } else { // диск
            val rad = r.nextFloat().pow(0.6f) * 50f; val a = r.nextFloat() * 6.283f
            xs[i] = rad * cos(a); zs[i] = rad * sin(a); ys[i] = gauss(r) * 1.2f; col[i] = 1
        }
    }
    val sa = 2.7f; val sr = 26f
    return Scene3(
        "Млечный Путь", "Схема: у нашей галактики сотни миллиардов звёзд, здесь показаны тысячи. Число рукавов и положение звёзд условны: изнутри снять галактику целиком нельзя. Единица масштаба — около 1000 световых лет.",
        listOf(
            Poi("Центр галактики", 0f, 0f, 0f, 14f, "В центре находится сверхмассивная чёрная дыра Стрелец A*, около 4 млн масс Солнца. До неё примерно 26 000 световых лет."),
            Poi("Солнце", sr * cos(sa), 0f, sr * sin(sa), 5f, "Солнце лежит примерно в 26 000 световых лет от центра и делает полный оборот вокруг него за 230 миллионов лет. Вся Солнечная система на этом масштабе — меньше точки."),
            Poi("Вся галактика", 0f, 0f, 0f, 120f, "Диск шириной около 100 000 световых лет. Мы смотрим сверху, а изнутри видим её как полосу на небе."),
        ), xs, ys, zs, col, 220f, 120f,
    )
}

private fun web(): Scene3 {
    val r = Random(11)
    val nodes = List(46) { Triple(r.nextFloat() * 160 - 80, r.nextFloat() * 160 - 80, r.nextFloat() * 160 - 80) }
    val edges = ArrayList<Pair<Int, Int>>()
    for (i in nodes.indices) {
        val near = nodes.indices.filter { it != i }.sortedBy { j -> d2(nodes[i], nodes[j]) }.take(2)
        near.forEach { edges.add(i to it) }
    }
    val per = 90
    val total = edges.size * per + nodes.size * 70
    val xs = FloatArray(total); val ys = FloatArray(total); val zs = FloatArray(total); val col = IntArray(total)
    var k = 0
    for ((a, b) in edges) for (s in 0 until per) {
        val t = r.nextFloat(); val na = nodes[a]; val nb = nodes[b]
        xs[k] = na.first + (nb.first - na.first) * t + gauss(r) * 1.6f
        ys[k] = na.second + (nb.second - na.second) * t + gauss(r) * 1.6f
        zs[k] = na.third + (nb.third - na.third) * t + gauss(r) * 1.6f
        col[k] = if (r.nextFloat() < 0.2f) 2 else 1; k++
    }
    for (nd in nodes) for (s in 0 until 70) {
        xs[k] = nd.first + gauss(r) * 3.2f; ys[k] = nd.second + gauss(r) * 3.2f; zs[k] = nd.third + gauss(r) * 3.2f; col[k] = 0; k++
    }
    return Scene3(
        "Крупномасштабная структура", "Схема того, как галактики распределены во Вселенной: нити, скопления и пустоты между ними (космическая паутина). Это не карта реальных объектов, а иллюстрация по идее из наблюдений. Единица — порядка десятков миллионов световых лет. Что находится за границей наблюдаемого, неизвестно.",
        listOf(
            Poi("Вся структура", 0f, 0f, 0f, 260f, "Светлые узлы — скопления галактик, нити между ними — цепочки галактик, тёмные области — огромные пустоты."),
            Poi("Скопление", nodes[0].first, nodes[0].second, nodes[0].third, 40f, "Скопление содержит сотни и тысячи галактик, связанных тяготением."),
        ), xs, ys, zs, col, 420f, 260f,
    )
}

private fun d2(a: Triple<Float, Float, Float>, b: Triple<Float, Float, Float>) = (a.first - b.first).pow(2) + (a.second - b.second).pow(2) + (a.third - b.third).pow(2)
private fun gauss(r: Random): Float { var s = 0f; repeat(4) { s += r.nextFloat() }; return (s - 2f) * 1.7f }

@Composable
fun Space3DScreen(nav: NavController, kind: String) {
    val isEarth = kind == "earth"
    val sc = remember(kind) { when (kind) { "galaxy" -> galaxy(); "web" -> web(); else -> null } }
    val ctx = LocalContext.current
    val earthImg = remember { if (isEarth) runCatching { BitmapFactory.decodeStream(ctx.assets.open("cosmos/earth.jpg")).asImageBitmap() }.getOrNull() else null }
    var yaw by remember { mutableFloatStateOf(0.5f) }
    var pitch by remember { mutableFloatStateOf(0.55f) }
    var dist by remember { mutableFloatStateOf(if (isEarth) 140f else (sc!!.startDist * 1.2f)) }
    var distT by remember { mutableFloatStateOf(if (isEarth) 130f else sc!!.startDist) }
    var focus by remember { mutableIntStateOf(if (isEarth) -1 else if (kind == "web") 0 else sc!!.pois.lastIndex) }
    var days by remember { mutableFloatStateOf(0f) }
    var tgt by remember { mutableStateOf(floatArrayOf(0f, 0f, 0f)) }
    val measurer = rememberTextMeasurer()
    val reduced = rememberReducedMotion()
    val maxD = if (isEarth) 300f else sc!!.maxDist
    val minD = if (isEarth) 1.8f else 3f
    val moonR = 60.3f
    fun moonPos(d: Float): FloatArray { val a = 2 * PI.toFloat() * d / 27.32f; return floatArrayOf(moonR * cos(a), 0f, moonR * sin(a)) }
    val earthNames = listOf("Земля", "Луна", "Вся система")
    fun poiPos(i: Int): FloatArray = if (isEarth) when (i) { 0 -> floatArrayOf(0f, 0f, 0f); 1 -> moonPos(days); else -> floatArrayOf(0f, 0f, 0f) } else sc!!.pois[i].let { floatArrayOf(it.x, it.y, it.z) }
    fun poiDist(i: Int) = if (isEarth) when (i) { 0 -> 3.2f; 1 -> 1.6f * 2.6f; else -> 130f } else sc!!.pois[i].dist
    LaunchedEffect(reduced) {
        var last = 0L
        while (true) withFrameNanos { n ->
            val dt = if (last == 0L) 0f else (n - last) / 1e9f; last = n
            if (!reduced) days += dt * 1.2f
            val f = 1f - exp(-4f * dt)
            dist += (distT - dist) * f
            val want = if (focus < 0) floatArrayOf(0f, 0f, 0f) else poiPos(focus)
            tgt = floatArrayOf(tgt[0] + (want[0] - tgt[0]) * f, tgt[1] + (want[1] - tgt[1]) * f, tgt[2] + (want[2] - tgt[2]) * f)
        }
    }
    fun go(i: Int) { focus = i; distT = poiDist(i).coerceIn(minD, maxD) }
    val earthBodyIdx = 0
    Column(Modifier.fillMaxSize().background(Color.Black)) {
        TopBar(if (isEarth) "Земля и Луна 3D" else sc!!.title + " 3D", onBack = { nav.popBackStack() })
        Box(Modifier.weight(1f).fillMaxWidth()) {
            Canvas(
                Modifier.fillMaxSize().pointerInput(Unit) {
                    detectTransformGestures { _, pan, zoom, _ ->
                        yaw -= pan.x * 0.008f; pitch = (pitch + pan.y * 0.008f).coerceIn(-1.45f, 1.45f)
                        distT = (distT / zoom).coerceIn(minD, maxD); dist = (dist / zoom).coerceIn(minD, maxD)
                    }
                },
            ) {
                val w = size.width; val h = size.height; val f = min(w, h) * 1.05f
                val cy = cos(yaw); val sy = sin(yaw); val cp = cos(pitch); val sp2 = sin(pitch)
                fun px(x: Float, y: Float, z: Float, out: FloatArray) {
                    val a = x - tgt[0]; val b = y - tgt[1]; val c = z - tgt[2]
                    val x1 = a * cy - c * sy; val z1 = a * sy + c * cy
                    val y2 = b * cp - z1 * sp2; val z2 = b * sp2 + z1 * cp
                    val d = dist + z2
                    out[0] = w / 2f + f * x1 / d; out[1] = h / 2f - f * y2 / d; out[2] = d
                }
                val o = FloatArray(3)
                if (sc != null) {
                    val buckets = Array(3) { ArrayList<Offset>() }
                    for (i in sc.xs.indices) {
                        px(sc.xs[i], sc.ys[i], sc.zs[i], o)
                        if (o[2] > 0.3f && o[0] > -20 && o[0] < w + 20 && o[1] > -20 && o[1] < h + 20) buckets[sc.col[i]].add(Offset(o[0], o[1]))
                    }
                    val sz = (f / dist * 0.35f).coerceIn(1.5f, 6f)
                    drawPoints(buckets[1], PointMode.Points, Color(0xFF9DB8FF).copy(alpha = 0.55f), sz)
                    drawPoints(buckets[2], PointMode.Points, Color(0xFFFFFFFF).copy(alpha = 0.9f), sz * 1.3f)
                    drawPoints(buckets[0], PointMode.Points, Color(0xFFFFD98A).copy(alpha = 0.7f), sz * 1.1f)
                    if (kind == "galaxy") {
                        px(0f, 0f, 0f, o)
                        if (o[2] > 0.3f) drawCircle(Brush.radialGradient(listOf(Color(0x99FFC96B), Color.Transparent), Offset(o[0], o[1]), f * 9f / o[2]), f * 9f / o[2], Offset(o[0], o[1]))
                    }
                    sc.pois.forEachIndexed { i, p ->
                        if (p.name.startsWith("Вся")) return@forEachIndexed
                        px(p.x, p.y, p.z, o)
                        if (o[2] > 0.3f) {
                            drawCircle(Color(0xFFF3DE9F), 5f, Offset(o[0], o[1]))
                            drawCircle(Color(0xFFF3DE9F), 12f, Offset(o[0], o[1]), style = androidx.compose.ui.graphics.drawscope.Stroke(2f))
                            val tl = measurer.measure(if (kind == "galaxy" && i == 1) "Солнце: мы здесь" else p.name, TextStyle(color = Color.White, fontSize = 12.sp, fontWeight = FontWeight.Bold))
                            drawText(tl, topLeft = Offset(o[0] + 16f, o[1] - tl.size.height / 2f))
                        }
                    }
                } else {
                    // Земля и Луна в одном масштабе: радиус Земли = 1, Луна 0,273 на расстоянии 60,3
                    val mp = moonPos(days)
                    // орбита Луны
                    var prevX = 0f; var prevY = 0f; var prevOk = false
                    for (s in 0..120) {
                        val a = 2 * PI.toFloat() * s / 120
                        px(moonR * cos(a), 0f, moonR * sin(a), o)
                        if (prevOk && o[2] > 0.2f) drawLine(Color.White.copy(alpha = 0.25f), Offset(prevX, prevY), Offset(o[0], o[1]), 1.2f)
                        prevX = o[0]; prevY = o[1]; prevOk = o[2] > 0.2f
                    }
                    val bodiesDraw = listOf(0, 1).sortedByDescending { i -> val p = poiPos(i); px(p[0], p[1], p[2], o); o[2] }
                    for (i in bodiesDraw) {
                        val p = poiPos(i); px(p[0], p[1], p[2], o)
                        if (o[2] < 0.2f) continue
                        val rr = f * (if (i == 0) 1f else 0.273f) / o[2]
                        val c = Offset(o[0], o[1])
                        if (i == 0) {
                            drawCircle(Brush.radialGradient(listOf(Color(0x884A90E2), Color.Transparent), c, rr * 1.25f), rr * 1.25f, c)
                            val img = earthImg
                            if (img != null) {
                                val side = rr * 2f / 0.62f
                                val clipP = androidx.compose.ui.graphics.Path().apply { addOval(androidx.compose.ui.geometry.Rect(c.x - rr, c.y - rr, c.x + rr, c.y + rr)) }
                                clipPath(clipP) {
                                    drawImage(img, dstOffset = IntOffset((c.x - side / 2).toInt(), (c.y - side / 2).toInt()), dstSize = IntSize(side.toInt(), side.toInt()))
                                }
                            } else drawCircle(Color(0xFF3E7FD6), rr, c)
                        } else {
                            drawCircle(Brush.radialGradient(listOf(Color(0xFFD9D6D0), Color(0xFF9A978F), Color(0xFF2A2927)), Offset(c.x - rr * 0.35f, c.y - rr * 0.35f), rr * 1.7f), rr, c)
                        }
                        val tl = measurer.measure(earthNames[i], TextStyle(color = Color.White, fontSize = 12.sp, fontWeight = FontWeight.Bold))
                        drawText(tl, topLeft = Offset(c.x - tl.size.width / 2f, c.y + rr + 6f))
                    }
                }
            }
            Text("Палец — вращать, щипок — приближать, кнопки внизу — лететь к объекту", Modifier.align(Alignment.TopCenter).padding(10.dp),
                style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.5f))
        }
        Column(Modifier.fillMaxWidth().background(Color(0xFF0A0F14)).padding(vertical = 10.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            val (title, info) = if (isEarth) when (focus) {
                0 -> "Земля" to "Диаметр 12 742 км. Снимок — «Аполлон-17», NASA (общественное достояние)."
                1 -> "Луна" to "Диаметр 3 474 км, расстояние до Земли около 384 400 км (свет идёт около 1,3 секунды), оборот за 27,3 суток. Земля и Луна здесь в одном масштабе: между ними помещается около 30 Земель."
                else -> "Земля и Луна" to "Всё показано в реальном масштабе, поэтому Луна так далеко и мала. Орбита Луны слегка вытянута, здесь она нарисована кругом."
            } else if (focus >= 0) sc!!.pois[focus].name to sc.pois[focus].info else sc!!.title to sc.intro
            Column(Modifier.padding(horizontal = 16.dp).heightIn(min = 120.dp), verticalArrangement = Arrangement.spacedBy(4.dp)) {
                Text(title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, color = Color.White)
                Text(info, style = MaterialTheme.typography.bodyMedium, color = Color.White.copy(alpha = 0.88f))
            }
            LazyRow(contentPadding = PaddingValues(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                val names = if (isEarth) earthNames else sc!!.pois.map { it.name }
                itemsIndexed(names) { i, nm ->
                    val idx = if (isEarth && i == 2) -1 else i
                    val on = if (isEarth) (focus == idx) else focus == i
                    Box(Modifier.clip(RoundedCornerShape(50)).background(if (on) Color(0xFFF3DE9F) else Color.White.copy(alpha = 0.1f)).clickable { if (isEarth) go(idx) else go(i) }.padding(horizontal = 14.dp, vertical = 8.dp)) {
                        Text(nm, style = MaterialTheme.typography.labelLarge, color = if (on) Color.Black else Color.White)
                    }
                }
            }
        }
    }
}
