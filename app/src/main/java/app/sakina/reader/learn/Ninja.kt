package app.sakina.reader.learn

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Rect
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.clipRect
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.IntOffset
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.delay
import kotlin.math.hypot
import kotlin.math.max
import kotlin.math.min
import kotlin.math.roundToInt
import kotlin.math.sqrt
import kotlin.random.Random

private class Flyer(val id: Int, val item: Item, val target: Boolean, val x0: Float, val y0: Float, val vx: Float, val vy: Float, val spin: Float, val t0: Float) {
    var cut = false; var cutT = 0f; var cx = 0f; var cy = 0f; var cAng = 0f
}

/** Режим «Разрежь»: летящие арабские плитки, нужно провести пальцем по тем, что названы в задании. */
@Composable
fun NinjaStep(s: Step.Ninja, onMistake: () -> Unit, onDone: () -> Unit) {
    val c = lc()
    val dens = LocalDensity.current
    val chipW = with(dens) { 84.dp.toPx() }; val chipH = with(dens) { 64.dp.toPx() }
    val hit = with(dens) { 46.dp.toPx() }
    var size by remember { mutableStateOf(androidx.compose.ui.unit.IntSize.Zero) }
    var now by remember { mutableFloatStateOf(0f) }
    val flyers = remember(s) { mutableStateListOf<Flyer>() }
    val sliced = remember(s) { mutableStateOf(setOf<String>()) }
    val trail = remember(s) { mutableStateListOf<Pair<Offset, Float>>() }
    var flash by remember { mutableFloatStateOf(0f) }
    var finished by remember { mutableStateOf(false) }
    val rnd = remember(s) { Random(System.nanoTime()) }
    val all = remember(s) { s.targets + s.decoys }

    // игровой цикл: время и появление плиток
    LaunchedEffect(s) {
        var last = 0L; var nextSpawn = 0.3f; var id = 0
        while (true) {
            androidx.compose.runtime.withFrameNanos { ns ->
                if (last == 0L) last = ns
                val dt = ((ns - last) / 1e9f).coerceAtMost(0.05f); last = ns
                now += dt; flash = max(0f, flash - dt * 2f)
                if (size.width > 0 && !finished) {
                    val W = size.width.toFloat(); val H = size.height.toFloat()
                    flyers.removeAll { (it.cut && now - it.cutT > 0.7f) || (!it.cut && now - it.t0 > 3.4f) }
                    if (now >= nextSpawn) {
                        nextSpawn = now + 0.85f + rnd.nextFloat() * 0.5f
                        val left = s.targets.filter { it.ar !in sliced.value }
                        val onScreen = flyers.filter { !it.cut && it.target }.map { it.item.ar }.toSet()
                        val pickT = left.filter { it.ar !in onScreen }
                        val useTarget = pickT.isNotEmpty() && rnd.nextFloat() < 0.55f
                        val item = if (useTarget) pickT.random(rnd) else s.decoys.random(rnd)
                        val g = H * 1.5f
                        val apex = H * (0.55f + rnd.nextFloat() * 0.3f)
                        val vy = -sqrt(2f * g * apex)
                        val tt = -2f * vy / g
                        val x0 = W * (0.15f + rnd.nextFloat() * 0.7f)
                        val x1 = W * (0.15f + rnd.nextFloat() * 0.7f)
                        flyers += Flyer(id++, item, useTarget, x0, H + chipH, (x1 - x0) / tt, vy, (rnd.nextFloat() - 0.5f) * 70f, now)
                    }
                    trail.removeAll { now - it.second > 0.25f }
                }
            }
        }
    }
    fun pos(f: Flyer): Offset {
        val g = size.height * 1.5f; val t = now - f.t0
        return Offset(f.x0 + f.vx * t, f.y0 + f.vy * t + 0.5f * g * t * t)
    }
    fun segHit(a: Offset, b: Offset, p: Offset): Boolean {
        val abx = b.x - a.x; val aby = b.y - a.y
        val l2 = abx * abx + aby * aby
        val t = if (l2 < 1f) 0f else (((p.x - a.x) * abx + (p.y - a.y) * aby) / l2).coerceIn(0f, 1f)
        return hypot(p.x - (a.x + abx * t), p.y - (a.y + aby * t)) < hit
    }
    fun slice(a: Offset, b: Offset) {
        if (finished) return
        flyers.toList().forEach { f ->
            if (f.cut) return@forEach
            val p = pos(f)
            if (p.y > size.height + chipH * 0.2f) return@forEach
            if (segHit(a, b, p)) {
                f.cut = true; f.cutT = now; f.cx = p.x; f.cy = p.y; f.cAng = (now - f.t0) * f.spin
                if (f.target) {
                    sliced.value = sliced.value + f.item.ar; Beep.ok()
                    if (sliced.value.size == s.targets.size) finished = true
                } else { flash = 1f; onMistake() }
            }
        }
    }
    LaunchedEffect(finished) { if (finished) { delay(700); onDone() } }

    Column(Modifier.fillMaxSize()) {
        PromptHeader("Разрежьте нужные")
        Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(10.dp, Alignment.CenterHorizontally)) {
            s.targets.forEach { t ->
                val ok = t.ar in sliced.value
                Box(Modifier.clip(RoundedCornerShape(14.dp)).background(if (ok) c.green.copy(alpha = 0.2f) else c.card).border(2.dp, if (ok) c.green else c.cardEdge, RoundedCornerShape(14.dp)).padding(horizontal = 14.dp, vertical = 8.dp)) {
                    Text(s.labels[t.ar] ?: t.en, color = if (ok) c.green else c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 17.sp, textAlign = TextAlign.Center)
                }
            }
        }
        Spacer(Modifier.height(6.dp))
        Box(
            Modifier.weight(1f).fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(Color(0xFF0B3B30).copy(alpha = 0.10f))
                .onSizeChanged { size = it }
                .pointerInput(s) {
                    var prev: Offset? = null
                    detectDragGestures(
                        onDragStart = { prev = it; trail += it to now },
                        onDragEnd = { prev = null }, onDragCancel = { prev = null },
                    ) { ch, _ ->
                        val p = ch.position; val q = prev
                        if (q != null) slice(q, p)
                        prev = p; trail += p to now
                    }
                },
        ) {
            flyers.toList().forEach { f ->
                val label = f.item.ar
                if (!f.cut) {
                    val p = pos(f)
                    Chip(label, c, Modifier.offset { IntOffset((p.x - chipW / 2).roundToInt(), (p.y - chipH / 2).roundToInt()) }.graphicsLayer { rotationZ = (now - f.t0) * f.spin })
                } else {
                    val dtc = now - f.cutT
                    for (half in 0..1) {
                        val dir = if (half == 0) -1f else 1f
                        val x = f.cx + dir * dtc * 170f
                        val y = f.cy + dtc * 120f + 0.5f * size.height * 1.5f * dtc * dtc
                        Chip(label, c, Modifier.offset { IntOffset((x - chipW / 2).roundToInt(), (y - chipH / 2).roundToInt()) }
                            .graphicsLayer { rotationZ = f.cAng + dir * dtc * 120f; alpha = (1f - dtc / 0.7f).coerceIn(0f, 1f) }
                            .drawWithContent { clipRect(left = if (half == 0) 0f else this.size.width / 2f, right = if (half == 0) this.size.width / 2f else this.size.width) { this@drawWithContent.drawContent() } },
                            good = f.target)
                    }
                }
            }
            Canvas(Modifier.fillMaxSize()) {
                if (trail.size >= 2) for (i in 1 until trail.size) {
                    val age = (now - trail[i].second) / 0.25f
                    if (age in 0f..1f) drawLine(Color.White.copy(alpha = 1f - age), trail[i - 1].first, trail[i].first, strokeWidth = 10f * (1f - age) + 2f, cap = StrokeCap.Round)
                }
                if (flash > 0f) drawRect(Color(0xFFE5484D).copy(alpha = flash * 0.25f))
            }
        }
        Spacer(Modifier.height(8.dp))
        Text("Проведите пальцем по плиткам. Лишние не трогайте.", color = c.sub, fontSize = 13.sp, modifier = Modifier.padding(start = 16.dp, bottom = 10.dp))
    }
}

@Composable
private fun Chip(text: String, c: LC, mod: Modifier, good: Boolean = false) {
    Box(mod.size(84.dp, 64.dp).clip(RoundedCornerShape(18.dp)).background(if (good) c.green.copy(alpha = 0.25f) else c.card).border(2.dp, if (good) c.green else c.cardEdge, RoundedCornerShape(18.dp)), contentAlignment = Alignment.Center) {
        ArabicText(text, if (text.length > 6) 20 else 30, if (c.dark) Color(0xFFBFE8D2) else c.deep)
    }
}
