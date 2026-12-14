package app.sakina.reader.screens

import android.graphics.Bitmap
import android.graphics.BitmapFactory
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.awaitEachGesture
import androidx.compose.foundation.gestures.awaitFirstDown
import androidx.compose.foundation.gestures.calculatePan
import androidx.compose.foundation.gestures.calculateZoom
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.*
import androidx.compose.ui.graphics.drawscope.clipPath
import androidx.compose.ui.graphics.drawscope.rotate
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.input.pointer.positionChange
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.IntSize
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
import kotlinx.coroutines.withContext
import kotlin.math.*
import kotlin.random.Random

// ===== Единая сцена: всё в настоящем масштабе, единица — астрономическая единица (а.е.) =====
private const val LY = 63241.0          // а.е. в световом году
private const val KM_PER_AU = 1.496e8

private class Obj(
    val name: String, val tex: String, val rAU: Double, val chipDist: Double,
    val stats: String, val info: String, val pos: (Double) -> DoubleArray,
)

private fun orbit(a: Double, period: Double, phase: Double): (Double) -> DoubleArray = { d ->
    val t = phase + 2 * PI * d / period
    doubleArrayOf(a * cos(t), 0.0, a * sin(t))
}

private val earthPos = orbit(1.0, 365.25, 4.0)
private fun moonPos(d: Double): DoubleArray { val e = earthPos(d); val t = 2 * PI * d / 27.32; val m = 0.002570; return doubleArrayOf(e[0] + m * cos(t), e[1], e[2] + m * sin(t)) }

private val GAL_SUN = doubleArrayOf(26.0 * 1000 * LY * cos(2.7), 0.0, 26.0 * 1000 * LY * sin(2.7))
private val ANDROMEDA = run { val v = doubleArrayOf(0.5, 0.3, -0.8); val l = sqrt(v.sumOf { it * it }); DoubleArray(3) { v[it] / l * 2.5e6 * LY } }

private val objs = listOf(
    Obj("Земля", "earth", 4.26e-5, 1.2e-4, "Диаметр 12 742 км · от Солнца 149,6 млн км · год 365,25 суток", "Наш дом, единственная известная нам планета с жизнью. Снимок — «Аполлон-17», NASA (общественное достояние).", earthPos),
    Obj("Луна", "moon", 1.16e-5, 3.5e-5, "Диаметр 3 474 км · до Земли около 384 400 км · оборот 27,3 суток", "Свет идёт от Луны до Земли около 1,3 секунды. Отдалите камеру: Земля и Луна здесь в настоящем масштабе, между ними помещается около 30 Земель.", ::moonPos),
    Obj("Солнце", "sun", 4.65e-3, 1.4e-2, "Диаметр около 1 391 400 км", "Звезда: около 99,86% массы Солнечной системы. Свет доходит до Земли за 8 минут 20 секунд.") { doubleArrayOf(0.0, 0.0, 0.0) },
    Obj("Меркурий", "mercury", 1.63e-5, 5e-5, "Диаметр 4 879 км · от Солнца 57,9 млн км · год 88 суток", "Ближайшая к Солнцу и самая маленькая планета, почти без атмосферы.", orbit(0.387, 88.0, 0.5)),
    Obj("Венера", "venus", 4.05e-5, 1.2e-4, "Диаметр 12 104 км · от Солнца 108,2 млн км · год 224,7 суток", "Самая горячая планета (около 465 °C) из-за плотной атмосферы из углекислого газа. Вращается в обратную сторону.", orbit(0.723, 224.7, 2.1)),
    Obj("Марс", "mars", 2.27e-5, 7e-5, "Диаметр 6 779 км · от Солнца 227,9 млн км · год 687 суток", "Красная планета: гора Олимп высотой около 22 км, два маленьких спутника.", orbit(1.524, 687.0, 5.3)),
    Obj("Юпитер", "jupiter", 4.78e-4, 1.4e-3, "Диаметр 139 820 км · от Солнца 778,5 млн км · год 11,86 лет", "Крупнейшая планета: по диаметру больше 11 Земель. Большое красное пятно — шторм, который наблюдают столетиями.", orbit(5.203, 4332.6, 1.0)),
    Obj("Сатурн", "saturn", 4.0e-4, 1.4e-3, "Диаметр 116 460 км · от Солнца 1 434 млн км · год 29,4 лет", "Знаменит кольцами из льда и камней. Средняя плотность планеты меньше плотности воды.", orbit(9.537, 10759.0, 3.3)),
    Obj("Уран", "uranus", 1.7e-4, 5e-4, "Диаметр 50 724 км · от Солнца 2 871 млн км · год 84 года", "Ледяной гигант, вращающийся «лёжа на боку»: наклон оси около 98°.", orbit(19.19, 30687.0, 0.2)),
    Obj("Нептун", "neptune", 1.65e-4, 5e-4, "Диаметр 49 244 км · от Солнца 4 495 млн км · год 164,8 лет", "Самая далёкая планета. Ветры достигают примерно 2000 км/ч.", orbit(30.07, 60190.0, 2.6)),
    Obj("Вояджер-1", "probe", 1e-8, 2e-3, "Около 170 а.е. от Солнца (≈ 25 млрд км) · ≈ 17 км/с", "Запущен 5 сентября 1977 года, самый далёкий рукотворный объект, с 2012 года в межзвёздном пространстве. Цифры приблизительные, точные — на сайте NASA (science.nasa.gov/mission/voyager). Направление условное.") { doubleArrayOf(170 * cos(0.61) * cos(2.2), 170 * sin(0.61), 170 * cos(0.61) * sin(2.2)) },
    Obj("Центр Млечного Пути", "gc", 1e7, 5e9, "Около 26 000 световых лет от нас", "В центре галактики — сверхмассивная чёрная дыра Стрелец A*, около 4 млн масс Солнца.") { doubleArrayOf(-GAL_SUN[0], 0.0, -GAL_SUN[2]) },
    Obj("Андромеда", "andromeda", 7.0e9, 3.0e10, "Около 2,5 млн световых лет · около триллиона звёзд", "Ближайшая к нам большая галактика. Вместе с Млечным Путём она входит в Местную группу. Снимок в ультрафиолете, спутник GALEX (NASA/JPL-Caltech).") { ANDROMEDA.copyOf() },
    Obj("Скопление", "cluster", 3.0e11, 8.0e12, "Сотни миллионов световых лет", "Далёкая область космической паутины: нити и скопления галактик. Положение и вид — схема по идее из наблюдений, не карта реальных объектов.") { doubleArrayOf(2.4e13, 4.0e12, -1.5e13) },
)
private const val IDX_EARTH = 0
private const val IDX_SUN = 2
private const val IDX_VOYAGER = 10

private class Gal(val x: Double, val y: Double, val z: Double, val r: Double, val type: Int, val roll: Float, val tilt: Float)

private fun gauss(r: Random): Float { var s = 0f; repeat(4) { s += r.nextFloat() }; return (s - 2f) * 1.7f }

private class Sky(
    val mwX: FloatArray, val mwY: FloatArray, val mwZ: FloatArray, val mwC: IntArray,
    val webX: DoubleArray, val webY: DoubleArray, val webZ: DoubleArray,
    val gals: List<Gal>,
)

private fun buildSky(): Sky {
    val r = Random(7)
    val n = 9000
    val xs = FloatArray(n); val ys = FloatArray(n); val zs = FloatArray(n); val col = IntArray(n)
    for (i in 0 until n) {
        if (i < 1800) {
            val rr = abs(gauss(r)) * 5f; val th = r.nextFloat() * 6.283f; val ph = acos(1 - 2 * r.nextFloat())
            xs[i] = rr * sin(ph) * cos(th); zs[i] = rr * sin(ph) * sin(th); ys[i] = rr * cos(ph) * 0.6f; col[i] = 0
        } else if (i < 7800) {
            val arm = i % 4; val t = r.nextFloat().pow(0.8f) * 3.6f; val rad = 6f + t * 12.5f
            val ang = arm * 1.5708f + t * 1.9f + gauss(r) * 0.16f
            xs[i] = rad * cos(ang); zs[i] = rad * sin(ang); ys[i] = gauss(r) * (0.9f + 0.015f * rad); col[i] = if (r.nextFloat() < 0.18f) 2 else 1
        } else {
            val rad = r.nextFloat().pow(0.6f) * 50f; val a = r.nextFloat() * 6.283f
            xs[i] = rad * cos(a); zs[i] = rad * sin(a); ys[i] = gauss(r) * 1.2f; col[i] = 1
        }
    }
    // космическая паутина: узлы и нити, единицы — млн световых лет
    val rr = Random(11)
    val nodes = List(46) { doubleArrayOf((rr.nextFloat() * 700 - 350).toDouble(), (rr.nextFloat() * 700 - 350).toDouble(), (rr.nextFloat() * 700 - 350).toDouble()) }
    val edges = ArrayList<Pair<Int, Int>>()
    for (i in nodes.indices) nodes.indices.filter { it != i }.sortedBy { j -> (0..2).sumOf { (nodes[i][it] - nodes[j][it]).pow(2) } }.take(2).forEach { edges.add(i to it) }
    val m = edges.size * 80
    val wx = DoubleArray(m); val wy = DoubleArray(m); val wz = DoubleArray(m)
    var k = 0
    val gals = ArrayList<Gal>()
    val U = 1e6 * LY
    for ((a, b) in edges) for (s in 0 until 80) {
        val t = rr.nextFloat()
        wx[k] = (nodes[a][0] + (nodes[b][0] - nodes[a][0]) * t + gauss(rr) * 4) * U
        wy[k] = (nodes[a][1] + (nodes[b][1] - nodes[a][1]) * t + gauss(rr) * 4) * U
        wz[k] = (nodes[a][2] + (nodes[b][2] - nodes[a][2]) * t + gauss(rr) * 4) * U
        if (s % 3 == 0) gals.add(Gal(wx[k] + gauss(rr) * 0.6 * U, wy[k], wz[k], (3e4 + rr.nextFloat() * 1.2e5) * LY, if (rr.nextFloat() < 0.6f) rr.nextInt(2) else 2, rr.nextFloat() * 360f, 0.15f + rr.nextFloat() * 0.85f))
        k++
    }
    // ближайшие галактики вокруг нас (в пределах ~60 млн световых лет)
    repeat(70) {
        val d = (3e6 + rr.nextFloat().pow(1.4f) * 6e7) * LY
        val th = rr.nextFloat() * 6.283f; val ph = acos(1 - 2 * rr.nextFloat())
        gals.add(Gal(d * sin(ph) * cos(th), d * cos(ph), d * sin(ph) * sin(th), (2e4 + rr.nextFloat() * 8e4) * LY, if (rr.nextFloat() < 0.65f) rr.nextInt(2) else 2, rr.nextFloat() * 360f, 0.15f + rr.nextFloat() * 0.85f))
    }
    return Sky(xs, ys, zs, col, wx, wy, wz, gals)
}

// ===== процедурные текстуры =====
private fun h3(x: Int, y: Int, z: Int): Float { var h = x * 374761393 + y * 668265263 + z * 1274126177; h = (h xor (h shr 13)) * 1274126177; h = h xor (h shr 16); return (h and 0xffff) / 65535f }
private fun vnoise(x: Float, y: Float, z: Float): Float {
    val xi = floor(x).toInt(); val yi = floor(y).toInt(); val zi = floor(z).toInt()
    val fx = x - xi; val fy = y - yi; val fz = z - zi
    val sx = fx * fx * (3 - 2 * fx); val sy = fy * fy * (3 - 2 * fy); val sz = fz * fz * (3 - 2 * fz)
    fun l(a: Float, b: Float, t: Float) = a + (b - a) * t
    return l(l(l(h3(xi, yi, zi), h3(xi + 1, yi, zi), sx), l(h3(xi, yi + 1, zi), h3(xi + 1, yi + 1, zi), sx), sy),
        l(l(h3(xi, yi, zi + 1), h3(xi + 1, yi, zi + 1), sx), l(h3(xi, yi + 1, zi + 1), h3(xi + 1, yi + 1, zi + 1), sx), sy), sz)
}
private fun fbm(x: Float, y: Float, z: Float, o: Int = 5): Float { var a = 0.5f; var f = 1f; var s = 0f; repeat(o) { s += a * vnoise(x * f, y * f, z * f); f *= 2.03f; a *= 0.5f }; return s }
private fun mix(a: FloatArray, b: FloatArray, t: Float) = floatArrayOf(a[0] + (b[0] - a[0]) * t, a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t)
private fun c3(r: Int, g: Int, b: Int) = floatArrayOf(r / 255f, g / 255f, b / 255f)

private fun planetBitmap(kind: String, size: Int = 220): Bitmap {
    val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
    val px = IntArray(size * size)
    for (j in 0 until size) for (i in 0 until size) {
        val nx = (i + 0.5f) / size * 2 - 1; val ny = 1 - (j + 0.5f) / size * 2
        val rr = nx * nx + ny * ny
        if (rr > 1f) continue
        val nz = sqrt(1 - rr)
        val ph = ny; val x = nx * 3f; val y = ny * 3f; val z = nz * 3f
        var c: FloatArray = when (kind) {
            "mercury", "moon" -> {
                val n = fbm(x * 2, y * 2, z * 2, 6); val m = fbm(x * 0.8f + 9, y * 0.8f, z * 0.8f, 3)
                val base = if (kind == "moon") 0.62f - (if (m > 0.52f) 0.2f else 0f) else 0.55f
                val crater = abs(vnoise(x * 6, y * 6, z * 6) - 0.5f)
                val v = (base + (n - 0.5f) * 0.5f - (if (crater < 0.03f) 0.12f else 0f)).coerceIn(0.1f, 0.95f)
                floatArrayOf(v, v * 0.97f, v * 0.93f)
            }
            "venus" -> { val s = fbm(x * 1.2f, y * 3.5f, z * 1.2f, 5); mix(c3(235, 210, 150), c3(190, 150, 95), s) }
            "mars" -> {
                val n = fbm(x * 1.4f, y * 1.4f, z * 1.4f, 6)
                var m = mix(c3(205, 110, 70), c3(110, 60, 45), (n - 0.35f).coerceIn(0f, 0.4f) / 0.4f)
                if (abs(ph) > 0.92f) m = mix(m, c3(245, 245, 245), 0.9f)
                m
            }
            "jupiter" -> {
                val warp = fbm(x * 1.1f, y * 0.4f, z * 1.1f, 5) * 2.6f
                val b = (sin(ph * 15f + warp * 2f) + 1f) / 2f
                var m = mix(c3(245, 225, 190), c3(175, 110, 70), b * 0.85f)
                val dx = nx - 0.35f; val dy = ny + 0.33f
                val spot = exp(-(dx * dx / 0.012f + dy * dy / 0.004f))
                m = mix(m, c3(185, 70, 45), spot.coerceIn(0f, 1f) * 0.85f); m
            }
            "saturn" -> { val warp = fbm(x * 0.8f, y * 0.3f, z * 0.8f, 4) * 1.5f; mix(c3(236, 215, 160), c3(200, 170, 110), (sin(ph * 13f + warp * 2f) + 1f) / 2f * 0.7f) }
            "uranus" -> { val b = (sin(ph * 9f) + 1f) / 2f; mix(c3(165, 225, 230), c3(135, 205, 215), b * 0.5f) }
            "neptune" -> { val n = fbm(x * 1.2f, y * 3f, z * 1.2f, 5); var m = mix(c3(60, 100, 220), c3(35, 70, 175), n); if (n > 0.66f) m = mix(m, c3(220, 235, 255), 0.5f); m }
            "sun" -> { val n = fbm(x * 5, y * 5, z * 5, 5); mix(c3(255, 165, 40), c3(255, 235, 150), n) }
            else -> c3(128, 128, 128)
        }
        val limb = if (kind == "sun") 0.8f + 0.2f * nz else 0.55f + 0.45f * nz
        val a = ((1f - rr).coerceIn(0f, 0.04f) / 0.04f * 255).toInt()
        px[j * size + i] = (a shl 24) or ((c[0] * limb * 255).toInt().coerceIn(0, 255) shl 16) or ((c[1] * limb * 255).toInt().coerceIn(0, 255) shl 8) or (c[2] * limb * 255).toInt().coerceIn(0, 255)
    }
    bmp.setPixels(px, 0, size, 0, 0, size, size)
    return bmp
}

private fun galaxySprite(type: Int, size: Int = 200): Bitmap {
    val bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888)
    val px = FloatArray(size * size * 3)
    val r = Random(type * 31 + 5)
    fun splat(x: Float, y: Float, cr: Float, cg: Float, cb: Float, a: Float) {
        val xi = x.toInt(); val yi = y.toInt()
        for (dy in -1..1) for (dx in -1..1) {
            val xx = xi + dx; val yy = yi + dy
            if (xx in 0 until size && yy in 0 until size) { val w = a * (if (dx == 0 && dy == 0) 1f else 0.35f); val o = (yy * size + xx) * 3; px[o] += cr * w; px[o + 1] += cg * w; px[o + 2] += cb * w }
        }
    }
    val c = size / 2f
    if (type == 2) {
        repeat(9000) { val rad = abs(gauss(r)) * size * 0.16f; val a = r.nextFloat() * 6.283f; splat(c + rad * cos(a), c + rad * sin(a), 1f, 0.82f, 0.55f, 0.07f) }
    } else {
        val arms = if (type == 0) 2 else 4
        repeat(4500) { val rad = abs(gauss(r)) * size * 0.05f; val a = r.nextFloat() * 6.283f; splat(c + rad * cos(a), c + rad * sin(a), 1f, 0.85f, 0.55f, 0.12f) }
        repeat(16000) {
            val arm = it % arms; val t = r.nextFloat().pow(0.8f); val rad = size * (0.06f + 0.4f * t)
            val ang = arm * (6.283f / arms) + t * 4.2f + gauss(r) * 0.18f * (1.3f - t * 0.5f)
            val blue = r.nextFloat() < 0.35f
            splat(c + rad * cos(ang), c + rad * sin(ang), if (blue) 0.6f else 0.95f, if (blue) 0.75f else 0.85f, if (blue) 1f else 0.75f, 0.1f)
        }
    }
    val pix = IntArray(size * size)
    for (i in 0 until size * size) {
        val rr = (1 - exp(-px[i * 3] * 1.3f)); val gg = (1 - exp(-px[i * 3 + 1] * 1.3f)); val bb = (1 - exp(-px[i * 3 + 2] * 1.3f))
        val a = max(rr, max(gg, bb))
        pix[i] = ((a * 255).toInt() shl 24) or ((rr * 255).toInt() shl 16) or ((gg * 255).toInt() shl 8) or (bb * 255).toInt()
    }
    bmp.setPixels(pix, 0, size, 0, 0, size, size)
    return bmp
}

private class Assets(val planets: Map<String, ImageBitmap>, val sprites: List<ImageBitmap>, val earth: ImageBitmap?, val andromeda: ImageBitmap?)

private fun smooth(a: Double, b: Double, x: Double): Double { val t = ((x - a) / (b - a)).coerceIn(0.0, 1.0); return t * t * (3 - 2 * t) }
private val SUP = mapOf('0' to '⁰', '1' to '¹', '2' to '²', '3' to '³', '4' to '⁴', '5' to '⁵', '6' to '⁶', '7' to '⁷', '8' to '⁸', '9' to '⁹', '-' to '⁻')
private fun sci(v: Double): String { val e = floor(log10(v)).toInt(); val m = v / 10.0.pow(e); return "%.1f".format(m).replace('.', ',') + "·10" + e.toString().map { SUP[it] ?: it }.joinToString("") }
private fun scaleText(distAU: Double): String {
    val km = distAU * KM_PER_AU
    return when {
        distAU < 0.05 -> "Расстояние до объекта: ${sci(km)} км"
        distAU < 1e4 -> "Расстояние до объекта: ${sci(distAU)} а.е. (${sci(km)} км)"
        else -> "Расстояние до объекта: ${sci(distAU / LY)} световых лет"
    }
}

private val verseByLevel = listOf(3 to 190, 21 to 33, 41 to 53, 51 to 47, 67 to 3)
private fun levelOf(logD: Double) = when { logD < -1.0 -> 0; logD < 4.5 -> 1; logD < 10.0 -> 2; logD < 12.5 -> 3; else -> 4 }
private val levelNames = listOf("Земля и Луна", "Солнечная система", "Млечный Путь", "Местная группа и Андромеда", "Космическая паутина")

@Composable
fun UniverseScreen(c: AppContainer, nav: NavController, startFocus: Int = IDX_EARTH, startLog: Double? = null) {
    val ctx = LocalContext.current
    var assets by remember { mutableStateOf<Assets?>(null) }
    val sky = remember { buildSky() }
    LaunchedEffect(Unit) {
        assets = withContext(Dispatchers.Default) {
            val pl = listOf("mercury", "moon", "venus", "mars", "jupiter", "saturn", "uranus", "neptune", "sun").associateWith { planetBitmap(it).asImageBitmap() }
            val sp = listOf(galaxySprite(0), galaxySprite(1), galaxySprite(2)).map { it.asImageBitmap() }
            val earth = runCatching {
                val b = BitmapFactory.decodeStream(ctx.assets.open("cosmos/earth.jpg"))
                val side = 930; val cx = 701; val cy = 712
                val sq = Bitmap.createBitmap(b, cx - side / 2, cy - side / 2, side, side)
                Bitmap.createScaledBitmap(sq, 420, 420, true).asImageBitmap()
            }.getOrNull()
            val andr = runCatching { BitmapFactory.decodeStream(ctx.assets.open("cosmos/andromeda.jpg")).asImageBitmap() }.getOrNull()
            Assets(pl, sp, earth, andr)
        }
    }
    var yaw by remember { mutableFloatStateOf(0.4f) }
    var pitch by remember { mutableFloatStateOf(0.35f) }
    var logD by remember { mutableDoubleStateOf(startLog ?: log10(objs[startFocus].chipDist)) }
    var logT by remember { mutableDoubleStateOf(startLog ?: log10(objs[startFocus].chipDist)) }
    var focus by remember { mutableIntStateOf(startFocus) }
    var days by remember { mutableDoubleStateOf(0.0) }
    var tgt by remember { mutableStateOf(objs[startFocus].pos(0.0)) }
    var flyTo by remember { mutableIntStateOf(-1) }  // цель перелёта
    var lost by remember { mutableStateOf(false) }
    var panMode by remember { mutableStateOf(false) }
    val stars = remember { List(300) { Triple(Random.nextFloat(), Random.nextFloat(), 0.4f + Random.nextFloat() * 1.3f) } }
    val measurer = rememberTextMeasurer()
    val reduced = rememberReducedMotion()
    var free by remember { mutableStateOf(false) } // свободный полёт: цель не привязана к объекту

    fun fly(i: Int, randomGal: Gal? = null) {
        free = false; lost = false
        val dest = if (randomGal != null) doubleArrayOf(randomGal.x, randomGal.y, randomGal.z) else objs[i].pos(days)
        val dd = sqrt((0..2).sumOf { (dest[it] - tgt[it]).pow(2) })
        focus = if (randomGal != null) -2 else i
        flyTo = i
        gTarget = randomGal
        // сначала отдаляемся так, чтобы увидеть обе точки, потом летим и приближаемся
        pendingLog = if (randomGal != null) log10(randomGal.r * 3) else log10(objs[i].chipDist)
        logT = max(logD, log10(max(dd, 1e-5)) + 0.35)
        stage = 1
    }

    LaunchedEffect(reduced) {
        var last = 0L
        while (true) withFrameNanos { n ->
            val dt = if (last == 0L) 0f else ((n - last) / 1e9f).coerceAtMost(0.1f); last = n
            if (!reduced) days += dt * 3.0
            val fl = 1f - exp(-2.6f * dt)
            logD += (logT - logD) * fl
            val want: DoubleArray? = when {
                free -> null
                stage == 1 -> if (abs(logT - logD) < 0.12) { stage = 2; null } else null
                else -> if (focus == -2) gTarget?.let { doubleArrayOf(it.x, it.y, it.z) } else objs.getOrNull(focus)?.pos?.invoke(days)
            }
            if (stage == 2 && want != null) {
                val ff = 1f - exp(-3.2f * dt)
                tgt = doubleArrayOf(tgt[0] + (want[0] - tgt[0]) * ff, tgt[1] + (want[1] - tgt[1]) * ff, tgt[2] + (want[2] - tgt[2]) * ff)
                val dd = sqrt((0..2).sumOf { (want[it] - tgt[it]).pow(2) })
                if (dd < 10.0.pow(logD) * 0.05) { stage = 3; logT = pendingLog }
            } else if (stage == 3 && want != null) {
                tgt = want
                if (abs(logT - logD) < 0.02) stage = 0
            } else if (stage == 0 && want != null && !free) tgt = want
        }
    }

    Column(Modifier.fillMaxSize().background(Color.Black)) {
        TopBar("Чудеса Аллаха", onBack = { nav.popBackStack() })
        Box(Modifier.weight(0.56f).fillMaxWidth()) {
            Canvas(
                Modifier.fillMaxSize().pointerInput(Unit) {
                    awaitEachGesture {
                        awaitFirstDown(requireUnconsumed = false)
                        do {
                            val ev = awaitPointerEvent()
                            val n = ev.changes.count { it.pressed }
                            val pan = ev.calculatePan(); val zoom = ev.calculateZoom()
                            if (n >= 2 && zoom != 1f) { val lz = -log10(zoom.toDouble()) * 3.0; logD += lz; logT = logD; if (stage != 0) stage = 0 }
                            if (panMode && pan != Offset.Zero) {
                                // режим «Сдвиг»: палец двигает центр, можно улететь и потеряться
                                free = true; lost = true
                                val d = 10.0.pow(logD); val f = min(size.width, size.height) * 1.05
                                val cy = cos(yaw); val sy = sin(yaw); val cp = cos(pitch); val sp2 = sin(pitch)
                                val sx = -pan.x / f * d; val sy2 = pan.y / f * d
                                val rx = doubleArrayOf(cy.toDouble(), 0.0, sy.toDouble())
                                val ux = doubleArrayOf((sy * sp2).toDouble(), cp.toDouble(), (-cy * sp2).toDouble())
                                tgt = doubleArrayOf(tgt[0] + rx[0] * sx + ux[0] * sy2, tgt[1] + rx[1] * sx + ux[1] * sy2, tgt[2] + rx[2] * sx + ux[2] * sy2)
                            } else if (!panMode && n == 1 && pan != Offset.Zero) { yaw -= pan.x * 0.008f; pitch = (pitch + pan.y * 0.008f).coerceIn(-1.45f, 1.45f) }
                            logD = logD.coerceIn(-5.5, 16.0); logT = logT.coerceIn(-5.5, 16.0)
                            ev.changes.forEach { if (it.positionChange() != Offset.Zero) it.consume() }
                        } while (ev.changes.any { it.pressed })
                    }
                },
            ) {
                val w = size.width; val h = size.height; val f = (min(w, h) * 1.05f).toDouble()
                val dist = 10.0.pow(logD)
                val cy = cos(yaw).toDouble(); val sy = sin(yaw).toDouble(); val cp = cos(pitch).toDouble(); val sp2 = sin(pitch).toDouble()
                val o = DoubleArray(3)
                fun pr(x: Double, y: Double, z: Double) {
                    val a = x - tgt[0]; val b = y - tgt[1]; val cc = z - tgt[2]
                    val x1 = a * cy - cc * sy; val z1 = a * sy + cc * cy
                    val y2 = b * cp - z1 * sp2; val z2 = b * sp2 + z1 * cp
                    val d = dist + z2
                    o[0] = w / 2.0 + f * x1 / d; o[1] = h / 2.0 - f * y2 / d; o[2] = d
                }
                stars.forEach { (x, y, r) -> drawCircle(Color.White.copy(alpha = 0.3f + 0.5f * (r / 1.7f)), r, Offset(((x + yaw * 0.02f) % 1f + 1f) % 1f * w, y * h)) }
                val near = dist * 1e-3
                // Космическая паутина (точки)
                val aWeb = smooth(10.5, 12.5, logD)
                if (aWeb > 0.02) {
                    val pts = ArrayList<Offset>(sky.webX.size)
                    for (i in sky.webX.indices) { pr(sky.webX[i], sky.webY[i], sky.webZ[i]); if (o[2] > near && o[0] in -10.0..(w + 10.0) && o[1] in -10.0..(h + 10.0)) pts.add(Offset(o[0].toFloat(), o[1].toFloat())) }
                    drawPoints(pts, PointMode.Points, Color(0xFFBFD0FF).copy(alpha = (0.7 * aWeb).toFloat()), 2.2f)
                }
                // Млечный Путь (частицы)
                val aMw = smooth(6.0, 8.0, logD) * (1.0 - smooth(9.3, 10.8, logD))
                if (aMw > 0.02) {
                    val U = 1000 * LY
                    val b0 = ArrayList<Offset>(); val b1 = ArrayList<Offset>(); val b2 = ArrayList<Offset>()
                    for (i in sky.mwX.indices) {
                        val gx = sky.mwX[i] * U + (-GAL_SUN[0]) ; val gy = sky.mwY[i] * U; val gz = sky.mwZ[i] * U + (-GAL_SUN[2])
                        pr(gx, gy, gz)
                        if (o[2] > near && o[0] in -10.0..(w + 10.0) && o[1] in -10.0..(h + 10.0)) {
                            val p = Offset(o[0].toFloat(), o[1].toFloat())
                            when (sky.mwC[i]) { 0 -> b0.add(p); 1 -> b1.add(p); else -> b2.add(p) }
                        }
                    }
                    val sz = (f / max(dist, 1.0) * 3e6).toFloat().coerceIn(1.6f, 5f)
                    drawPoints(b1, PointMode.Points, Color(0xFF9DB8FF).copy(alpha = (0.6 * aMw).toFloat()), sz)
                    drawPoints(b2, PointMode.Points, Color(0xFFFFFFFF).copy(alpha = (0.9 * aMw).toFloat()), sz * 1.3f)
                    drawPoints(b0, PointMode.Points, Color(0xFFFFD98A).copy(alpha = (0.75 * aMw).toFloat()), sz * 1.1f)
                    pr(-GAL_SUN[0], 0.0, -GAL_SUN[2])
                    if (o[2] > near) { val rg = (f * 4e8 / o[2]).toFloat().coerceAtMost(w * 0.9f); drawCircle(Brush.radialGradient(listOf(Color(0x99FFC96B).copy(alpha = (0.6 * aMw).toFloat()), Color.Transparent), Offset(o[0].toFloat(), o[1].toFloat()), rg), rg, Offset(o[0].toFloat(), o[1].toFloat())) }
                }
                // орбиты (настоящие радиусы)
                for (k in listOf(3, 4, 0, 5, 6, 7, 8, 9)) {
                    val a = when (objs[k].name) { "Меркурий" -> 0.387; "Венера" -> 0.723; "Земля" -> 1.0; "Марс" -> 1.524; "Юпитер" -> 5.203; "Сатурн" -> 9.537; "Уран" -> 19.19; else -> 30.07 }
                    var px0 = 0.0; var py0 = 0.0; var ok = false
                    for (s in 0..140) {
                        val t = 2 * PI * s / 140
                        pr(a * cos(t), 0.0, a * sin(t))
                        if (ok && o[2] > near) drawLine(Color.White.copy(alpha = 0.22f), Offset(px0.toFloat(), py0.toFloat()), Offset(o[0].toFloat(), o[1].toFloat()), 1.1f)
                        px0 = o[0]; py0 = o[1]; ok = o[2] > near
                    }
                }
                // орбита Луны вокруг Земли
                run {
                    val e = earthPos(days); var px0 = 0.0; var py0 = 0.0; var ok = false
                    for (s in 0..90) { val t = 2 * PI * s / 90; pr(e[0] + 0.00257 * cos(t), e[1], e[2] + 0.00257 * sin(t)); if (ok && o[2] > near) drawLine(Color.White.copy(alpha = 0.3f), Offset(px0.toFloat(), py0.toFloat()), Offset(o[0].toFloat(), o[1].toFloat()), 1f); px0 = o[0]; py0 = o[1]; ok = o[2] > near }
                }
                val A = assets
                // линия к Вояджеру
                run { val v = objs[IDX_VOYAGER].pos(days); pr(0.0, 0.0, 0.0); val ax = o[0]; val ay = o[1]; val ad = o[2]; pr(v[0], v[1], v[2]); if (ad > near && o[2] > near) drawLine(Color.White.copy(alpha = 0.18f), Offset(ax.toFloat(), ay.toFloat()), Offset(o[0].toFloat(), o[1].toFloat()), 1f) }
                // всё остальное по глубине
                class Item(val depth: Double, val draw: () -> Unit)
                val items = ArrayList<Item>()
                val sunScr = run { pr(0.0, 0.0, 0.0); Offset(o[0].toFloat(), o[1].toFloat()) }
                // далёкие галактики
                for (g in sky.gals) {
                    pr(g.x, g.y, g.z)
                    val d = o[2]; if (d < near) continue
                    val rp = (f * g.r / d).toFloat()
                    if (rp < 1.2f) continue
                    val cx = o[0].toFloat(); val cyy = o[1].toFloat()
                    if (cx < -rp * 2 || cx > w + rp * 2 || cyy < -rp * 2 || cyy > h + rp * 2) continue
                    val sprite = A?.sprites?.getOrNull(g.type)
                    items.add(Item(d) {
                        if (sprite != null && rp > 2.5f) {
                            withTransform({ translate(cx, cyy); rotate(g.roll, Offset.Zero); scale(1f, if (g.type == 2) 1f else g.tilt, Offset.Zero) }) {
                                drawImage(sprite, dstOffset = IntOffset((-rp).toInt(), (-rp).toInt()), dstSize = IntSize((2 * rp).toInt().coerceAtLeast(2), (2 * rp).toInt().coerceAtLeast(2)), alpha = 0.95f)
                            }
                        } else drawCircle(Color(0xFFDDE6FF).copy(alpha = 0.8f), 1.4f, Offset(cx, cyy))
                    })
                }
                // Млечный Путь как «значок» издалека
                run {
                    val aFar = smooth(9.3, 10.8, logD)
                    if (aFar > 0.02 && A != null) {
                        pr(-GAL_SUN[0], 0.0, -GAL_SUN[2]); val d = o[2]; val rp = (f * 50e3 * LY / d).toFloat()
                        if (d > near && rp > 1f) { val cx = o[0].toFloat(); val cyy = o[1].toFloat()
                            items.add(Item(d) { withTransform({ translate(cx, cyy); rotate(20f, Offset.Zero); scale(1f, 0.45f, Offset.Zero) }) { drawImage(A.sprites[1], dstOffset = IntOffset((-rp).toInt(), (-rp).toInt()), dstSize = IntSize((2 * rp).toInt().coerceAtLeast(2), (2 * rp).toInt().coerceAtLeast(2)), alpha = aFar.toFloat()) } }) }
                    }
                }
                // объекты
                objs.forEachIndexed { i, ob ->
                    val p = ob.pos(days); pr(p[0], p[1], p[2])
                    val d = o[2]; if (d < near) return@forEachIndexed
                    val rp = (f * ob.rAU / d).toFloat()
                    val cx = o[0].toFloat(); val cyy = o[1].toFloat()
                    if (cx < -rp - 80 || cx > w + rp + 80 || cyy < -rp - 40 || cyy > h + rp + 40) return@forEachIndexed
                    val cluster = ob.tex == "cluster"
                    items.add(Item(d) {
                        val big = rp > 3f
                        when {
                            ob.tex == "probe" || ob.tex == "gc" || cluster -> {
                                drawCircle(Color(0xFFF3DE9F), 4f, Offset(cx, cyy))
                                drawCircle(Color(0xFFF3DE9F), 10f, Offset(cx, cyy), style = androidx.compose.ui.graphics.drawscope.Stroke(1.5f))
                            }
                            ob.tex == "andromeda" -> {
                                val img = A?.andromeda
                                if (img != null && rp > 3f) {
                                    val side = (rp * 2).toInt().coerceAtLeast(2)
                                    drawImage(img, dstOffset = IntOffset((cx - rp).toInt(), (cyy - rp).toInt()), dstSize = IntSize(side, side))
                                } else drawCircle(Color(0xFFBFD0FF), 3f, Offset(cx, cyy))
                            }
                            ob.tex == "sun" -> {
                                val gr = max(rp * 3.4f, 6f)
                                drawCircle(Brush.radialGradient(listOf(Color(0x88FFB347), Color(0x22FF8A00), Color.Transparent), Offset(cx, cyy), gr), gr, Offset(cx, cyy))
                                val img = A?.planets?.get("sun")
                                if (img != null && big) drawImage(img, dstOffset = IntOffset((cx - rp).toInt(), (cyy - rp).toInt()), dstSize = IntSize((2 * rp).toInt(), (2 * rp).toInt()))
                                else drawCircle(Color(0xFFFFE08A), max(rp, 2.2f), Offset(cx, cyy))
                            }
                            else -> {
                                val img = if (ob.tex == "earth") A?.earth else A?.planets?.get(ob.tex)
                                if (img != null && big) {
                                    val side = (rp * 2).toInt()
                                    // кольца Сатурна: задняя часть
                                    fun ring(back: Boolean) {
                                        if (ob.tex != "saturn") return
                                        val tilt = 0.47
                                        for (rr in listOf(1.3, 1.55, 1.8, 2.05, 2.25)) {
                                            var prevX = 0f; var prevY = 0f; var prevOk = false
                                            for (s in 0..90) {
                                                val a = 2 * PI * s / 90
                                                val lx = rr * ob.rAU * cos(a); val lz = rr * ob.rAU * sin(a)
                                                pr(p[0] + lx, p[1] + lz * sin(tilt), p[2] + lz * cos(tilt))
                                                val isBack = o[2] > d
                                                if (prevOk && isBack == back && o[2] > near) drawLine(Color(0xFFE3CE97).copy(alpha = 0.55f), Offset(prevX, prevY), Offset(o[0].toFloat(), o[1].toFloat()), max(1f, rp * 0.07f))
                                                prevX = o[0].toFloat(); prevY = o[1].toFloat(); prevOk = o[2] > near
                                            }
                                        }
                                    }
                                    ring(true)
                                    drawImage(img, dstOffset = IntOffset((cx - rp).toInt(), (cyy - rp).toInt()), dstSize = IntSize(side, side))
                                    // тень: терминатор от Солнца
                                    val dx = sunScr.x - cx; val dy = sunScr.y - cyy; val len = max(hypot(dx, dy), 1f)
                                    val sx = dx / len; val sy2 = dy / len
                                    val clipP = Path().apply { addOval(Rect(cx - rp, cyy - rp, cx + rp, cyy + rp)) }
                                    clipPath(clipP) {
                                        drawCircle(Brush.radialGradient(0.0f to Color.Transparent, 0.55f to Color.Transparent, 1f to Color(0xEE000000), center = Offset(cx + sx * rp * 0.55f, cyy + sy2 * rp * 0.55f), radius = rp * 1.75f), rp * 2f, Offset(cx, cyy))
                                    }
                                    if (ob.tex == "earth") drawCircle(Brush.radialGradient(0.86f to Color.Transparent, 0.97f to Color(0x554A90E2), 1f to Color.Transparent, center = Offset(cx, cyy), radius = rp * 1.12f), rp * 1.12f, Offset(cx, cyy))
                                    ring(false)
                                } else drawCircle(Color(ob.dot()), max(rp, 1.8f), Offset(cx, cyy))
                            }
                        }
                        if (rp > 2f || i == focus || ob.tex in listOf("probe", "gc", "andromeda", "cluster") || (ob.tex == "sun" && logD > 0)) {
                            val tl = measurer.measure(ob.name, TextStyle(color = Color.White.copy(alpha = if (i == focus) 1f else 0.7f), fontSize = 12.sp, fontWeight = if (i == focus) FontWeight.Bold else FontWeight.Normal))
                            drawText(tl, topLeft = Offset(cx - tl.size.width / 2f, cyy + max(rp, 6f) + 6f))
                        }
                    })
                }
                items.sortByDescending { it.depth }
                items.forEach { it.draw() }
            }
            Text(
                if (lost) "Вы в свободном полёте. Нажмите «Домой», чтобы вернуться к Земле." else "Палец — вращать, щипок или +/− — масштаб. Кнопка ✥ — режим сдвига (можно улететь)",
                Modifier.align(Alignment.TopCenter).padding(10.dp), style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.55f),
            )
            Row(Modifier.align(Alignment.CenterEnd).padding(end = 8.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    Box(Modifier.size(44.dp).clip(androidx.compose.foundation.shape.CircleShape).background(if (panMode) Color(0xFFF3DE9F) else Color.White.copy(alpha = 0.14f)).clickable { panMode = !panMode; if (!panMode) lost = free }, contentAlignment = Alignment.Center) { Text("✥", color = if (panMode) Color.Black else Color.White, style = MaterialTheme.typography.titleMedium) }
                    Box(Modifier.size(44.dp).clip(androidx.compose.foundation.shape.CircleShape).background(Color.White.copy(alpha = 0.14f)).clickable { stage = 0; logT = (logD - 0.8).coerceIn(-5.5, 16.0) }, contentAlignment = Alignment.Center) { Text("+", color = Color.White, style = MaterialTheme.typography.titleLarge) }
                    Box(Modifier.size(44.dp).clip(androidx.compose.foundation.shape.CircleShape).background(Color.White.copy(alpha = 0.14f)).clickable { stage = 0; logT = (logD + 0.8).coerceIn(-5.5, 16.0) }, contentAlignment = Alignment.Center) { Text("−", color = Color.White, style = MaterialTheme.typography.titleLarge) }
                }
            }
            Text("Приближено/отдалено: " + "10^" + "%.1f".format(logD).replace('.', ','), Modifier.align(Alignment.BottomStart).padding(10.dp), style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.35f))
        }
        val lvl = levelOf(logD)
        val ob = objs.getOrNull(focus)
        Column(
            Modifier.weight(0.44f).fillMaxWidth().background(Brush.verticalGradient(listOf(Color(0xFF0A0F14), Color(0xFF05080B)))).verticalScroll(rememberScrollState()).padding(horizontal = 16.dp, vertical = 10.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
        ) {
            Text(if (focus == -2) "Галактика" else (ob?.name ?: "Вне объектов"), style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold, color = Color.White)
            Text(levelNames[lvl] + " · " + scaleText(dist(logD)), style = MaterialTheme.typography.labelMedium, color = Color(0xFFF3DE9F))
            Text(if (focus == -2) "Случайная галактика космической паутины. Вид схематичный: у реальных далёких галактик такой детализации в данных нет." else (ob?.stats ?: "") , style = MaterialTheme.typography.labelMedium, color = Color(0xFFF3DE9F).copy(alpha = 0.85f))
            Text(if (focus == -2) "Размер, тип и ориентация сгенерированы приложением, это не конкретная известная галактика." else (ob?.info ?: ""), style = MaterialTheme.typography.bodyMedium, color = Color.White.copy(alpha = 0.9f))
            val (s, a) = verseByLevel[lvl]
            val ar = remember(s, a) { RichText.plain(Quran.arabic(Script.Uthmani, s, a)).trim() }
            val ru = remember(s, a) { RichText.plain(Quran.translated(Translation.Kuliev, s, a)).trim() }
            Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(18.dp)).background(Color.White.copy(alpha = 0.07f)).padding(12.dp)) {
                RtlText(ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 20.sp, lineHeight = 36.sp, color = Color.White))
                Spacer(Modifier.height(4.dp))
                Text(ru, style = MaterialTheme.typography.bodySmall, color = Color.White.copy(alpha = 0.85f))
                Text("Коран, ${Quran.suras.getOrNull(s - 1)?.ruMeaning ?: "сура $s"} $s:$a", style = MaterialTheme.typography.labelSmall, color = Color(0xFFF3DE9F))
            }
            Text("Научные данные по NASA и ESA; планеты и далёкие галактики нарисованы приложением, а не сфотографированы. Расстояния и размеры в настоящем масштабе. Мультивселенная — гипотеза, приложение её не показывает.", style = MaterialTheme.typography.labelSmall, color = Color.White.copy(alpha = 0.45f))
        }
        Row(Modifier.fillMaxWidth().background(Color(0xFF05080B)).padding(vertical = 8.dp)) {
            LazyRow(contentPadding = PaddingValues(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                item { Chip2("Домой", false) { fly(IDX_EARTH) } }
                item { Chip2("Случайная галактика", focus == -2) { val gs = sky.gals; fly(0, gs[Random.nextInt(gs.size)]) } }
                itemsIndexed(objs) { i, o2 -> Chip2(o2.name, focus == i) { fly(i) } }
            }
        }
    }
}

private var stage = 0
private var pendingLog = 0.0
private var gTarget: Gal? = null
private fun dist(l: Double) = 10.0.pow(l)
private fun Obj.dot(): Int = when (tex) { "earth" -> 0xFF4A8BE0.toInt(); "moon", "mercury" -> 0xFFB0ADA6.toInt(); "venus" -> 0xFFE8D29A.toInt(); "mars" -> 0xFFD9714B.toInt(); "jupiter" -> 0xFFD7B48F.toInt(); "saturn" -> 0xFFE3CE97.toInt(); "uranus" -> 0xFF9AD6DC.toInt(); "neptune" -> 0xFF4A6FE0.toInt(); else -> 0xFFFFFFFF.toInt() }

@Composable
private fun Chip2(text: String, on: Boolean, onClick: () -> Unit) {
    Box(Modifier.clip(RoundedCornerShape(50)).background(if (on) Color(0xFFF3DE9F) else Color.White.copy(alpha = 0.1f)).clickable(onClick = onClick).padding(horizontal = 14.dp, vertical = 8.dp)) {
        Text(text, style = MaterialTheme.typography.labelLarge, color = if (on) Color.Black else Color.White)
    }
}
