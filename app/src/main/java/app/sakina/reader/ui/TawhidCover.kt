package app.sakina.reader.ui

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.runtime.CompositionLocalProvider
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin

private val Gold1 = Color(0xFFF6E3A1)
private val Gold2 = Color(0xFFD7B35E)
private val Gold3 = Color(0xFF9C7627)
private val Wine1 = Color(0xFF9B1C2A)
private val Wine2 = Color(0xFF5E0F19)

/**
 * Cover of the printed «Книга о Таухиде»: black cloth, gold double frame with an arabesque band, fan-shaped corners,
 * a red medallion with the shahada and a red lower band with flowers. Drawn entirely in code.
 */
@Composable
fun TawhidCover(modifier: Modifier = Modifier) {
    BoxWithConstraints(modifier.clip(RoundedCornerShape(6.dp)).background(Brush.verticalGradient(listOf(Color(0xFF111114), Color(0xFF050506), Color(0xFF0F0F12))))) {
        val w = maxWidth.value
        if (maxHeight.value < w * 1.2f) {
            // Round / square thumbnails: only the medallion with the shahada.
            val f = Brush.linearGradient(listOf(Gold3, Gold1, Gold2, Gold1, Gold3))
            Canvas(Modifier.matchParentSize()) { drawMedallion(f, Offset(size.width / 2f, size.height / 2f), size.minDimension * 0.42f) }
            CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
                Text("التوحيد", Modifier.align(Alignment.Center), color = Gold1, fontFamily = ArabicFont, fontSize = (w * 0.26f).sp)
            }
            return@BoxWithConstraints
        }
        val foil = Brush.linearGradient(listOf(Gold3, Gold1, Gold2, Gold1, Gold3))
        Canvas(Modifier.matchParentSize()) {
            val s = size
            // soft light on the cloth
            drawRect(Brush.radialGradient(listOf(Color.White.copy(alpha = 0.06f), Color.Transparent), Offset(s.width * 0.3f, s.height * 0.2f), s.width), size = s)
            val o1 = s.width * 0.035f; val o2 = s.width * 0.075f
            drawFrame(foil, o1, o2, s)
            val band = s.width * 0.14f
            drawBottomBand(foil, o2, band, s)
            drawCorners(foil, o2, s.width * 0.16f, s, band)
            drawMedallion(foil, Offset(s.width / 2f, s.height * 0.40f), s.width * 0.215f)
        }
        // Arabic title at the top, Russian title and author under the medallion, author in Arabic in the red band.
        CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
            Text("كتاب التوحيد", Modifier.align(Alignment.TopCenter).padding(top = (w * 0.15f).dp), color = Gold1, fontFamily = ArabicFont, fontSize = (w * 0.145f).sp, textAlign = TextAlign.Center)
        }
        Column(Modifier.align(Alignment.TopCenter).padding(top = (w * 0.86f).dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Text("КНИГА О TAWHIDe", color = Gold1, fontFamily = FontFamily.Serif, fontWeight = FontWeight.Bold, fontSize = (w * 0.075f).sp, textAlign = TextAlign.Center, letterSpacing = (w * 0.004f).sp)
            Spacer(Modifier.height((w * 0.03f).dp))
            Text("Мухаммад ибн Сулейман", color = Gold2, fontFamily = FontFamily.Serif, fontSize = (w * 0.052f).sp, textAlign = TextAlign.Center)
        }
        CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
            Text("محمد بن سليمان التميمي", Modifier.align(Alignment.BottomCenter).padding(bottom = (w * 0.105f).dp), color = Gold1, fontFamily = ArabicFont, fontSize = (w * 0.085f).sp, textAlign = TextAlign.Center)
        }
        CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
            Text("لا إله إلا الله", Modifier.align(Alignment.TopCenter).padding(top = (w * 0.39f).dp), color = Gold1, fontFamily = ArabicFont, fontSize = (w * 0.085f).sp, textAlign = TextAlign.Center)
            Text("محمد رسول الله", Modifier.align(Alignment.TopCenter).padding(top = (w * 0.52f).dp), color = Gold1, fontFamily = ArabicFont, fontSize = (w * 0.085f).sp, textAlign = TextAlign.Center)
        }
    }
}

private fun DrawScope.drawFrame(foil: Brush, o1: Float, o2: Float, s: Size) {
    val sw = s.width * 0.006f
    drawRect(foil, Offset(o1, o1), Size(s.width - 2 * o1, s.height - 2 * o1), style = Stroke(sw * 1.6f))
    drawRect(foil, Offset(o2, o2), Size(s.width - 2 * o2, s.height - 2 * o2), style = Stroke(sw))
    // arabesque band between the two lines: small scrolls along every side
    val mid = (o1 + o2) / 2f; val r = (o2 - o1) * 0.34f
    val step = r * 2.2f
    var x = o2 + step
    while (x < s.width - o2 - step) { scroll(foil, Offset(x, mid), r, true); scroll(foil, Offset(x, s.height - mid), r, true); x += step }
    var y = o2 + step
    while (y < s.height - o2 - step) { scroll(foil, Offset(mid, y), r, false); scroll(foil, Offset(s.width - mid, y), r, false); y += step }
}

/** One tiny curl with a dot, repeated along the border. */
private fun DrawScope.scroll(foil: Brush, c: Offset, r: Float, horizontal: Boolean) {
    val p = Path()
    val a = if (horizontal) Offset(c.x - r, c.y) else Offset(c.x, c.y - r)
    val b = if (horizontal) Offset(c.x + r, c.y) else Offset(c.x, c.y + r)
    p.moveTo(a.x, a.y)
    p.cubicTo(if (horizontal) c.x - r * 0.3f else c.x + r * 0.9f, if (horizontal) c.y - r * 0.9f else c.y - r * 0.3f, if (horizontal) c.x + r * 0.3f else c.x - r * 0.9f, if (horizontal) c.y + r * 0.9f else c.y + r * 0.3f, b.x, b.y)
    drawPath(p, foil, style = Stroke(r * 0.22f))
    drawCircle(foil, r * 0.2f, c)
}

private fun DrawScope.drawBottomBand(foil: Brush, o2: Float, h: Float, s: Size) {
    val top = s.height - o2 - h
    drawRect(Brush.verticalGradient(listOf(Wine1, Wine2), top, top + h), Offset(o2, top), Size(s.width - 2 * o2, h))
    drawRect(foil, Offset(o2, top), Size(s.width - 2 * o2, h), style = Stroke(s.width * 0.004f))
    // lotus flowers at both ends and tiny leaves along the band
    val cy = top + h / 2f
    for (cx in listOf(o2 + h * 0.62f, s.width - o2 - h * 0.62f)) lotus(foil, Offset(cx, cy), h * 0.36f)
    var x = o2 + h * 1.35f
    while (x < s.width - o2 - h * 1.35f) { if ((x - o2) % (h * 0.5f) < h * 0.25f) drawCircle(foil, h * 0.018f, Offset(x, top + h * 0.12f)); drawCircle(foil, h * 0.018f, Offset(x, top + h * 0.88f)); x += h * 0.25f }
}

private fun DrawScope.lotus(foil: Brush, c: Offset, r: Float) {
    for (a in listOf(-70f, -35f, 0f, 35f, 70f)) {
        val ang = (a - 90f) * (PI / 180.0).toFloat()
        val tip = Offset(c.x + cos(ang) * r, c.y + sin(ang) * r)
        val p = Path()
        p.moveTo(c.x, c.y)
        val nx = -sin(ang); val ny = cos(ang)
        p.quadraticBezierTo(c.x + cos(ang) * r * 0.5f + nx * r * 0.32f, c.y + sin(ang) * r * 0.5f + ny * r * 0.32f, tip.x, tip.y)
        p.quadraticBezierTo(c.x + cos(ang) * r * 0.5f - nx * r * 0.32f, c.y + sin(ang) * r * 0.5f - ny * r * 0.32f, c.x, c.y)
        drawPath(p, foil, style = Stroke(r * 0.07f))
    }
    drawCircle(foil, r * 0.1f, c)
}

private fun DrawScope.drawCorners(foil: Brush, o: Float, r: Float, s: Size, band: Float) {
    fun fan(cx: Float, cy: Float, sx: Float, sy: Float) {
        for (i in 1..4) {
            val rr = r * i / 4f
            val p = Path()
            val start = if (sx > 0 && sy > 0) 0f else if (sx < 0 && sy > 0) 90f else if (sx < 0 && sy < 0) 180f else 270f
            p.arcTo(androidx.compose.ui.geometry.Rect(cx - rr, cy - rr, cx + rr, cy + rr), start, 90f, true)
            drawPath(p, foil, style = Stroke(s.width * 0.0045f))
        }
        // petals radiating from the corner
        for (k in 0..6) {
            val deg = (if (sx > 0 && sy > 0) 0f else if (sx < 0 && sy > 0) 90f else if (sx < 0 && sy < 0) 180f else 270f) + 7f + k * 12.7f
            val a = deg * (PI / 180.0).toFloat()
            drawLine(foil, Offset(cx + cos(a) * r * 0.25f, cy + sin(a) * r * 0.25f), Offset(cx + cos(a) * r * 0.97f, cy + sin(a) * r * 0.97f), s.width * 0.0032f)
            drawCircle(foil, s.width * 0.0042f, Offset(cx + cos(a) * r * 1.04f, cy + sin(a) * r * 1.04f))
        }
        drawCircle(foil, r * 0.1f, Offset(cx + sx * r * 0.24f, cy + sy * r * 0.24f))
    }
    fan(o, o, 1f, 1f); fan(s.width - o, o, -1f, 1f)
    fan(o, s.height - o - band, 1f, -1f); fan(s.width - o, s.height - o - band, -1f, -1f)
}

private fun DrawScope.drawMedallion(foil: Brush, c: Offset, r: Float) {
    drawCircle(Color.Black.copy(alpha = 0.55f), r * 1.12f, c + Offset(0f, r * 0.05f))
    drawCircle(foil, r * 1.1f, c, style = Stroke(r * 0.045f))
    drawCircle(foil, r * 1.02f, c, style = Stroke(r * 0.02f))
    drawCircle(Brush.radialGradient(listOf(Color(0xFFB02636), Wine1, Wine2), c, r), r * 0.96f, c)
    // dotted ring
    for (i in 0 until 72) { val a = i * 5f * (PI / 180.0).toFloat(); drawCircle(foil, r * 0.012f, Offset(c.x + cos(a) * r * 0.9f, c.y + sin(a) * r * 0.9f)) }
    drawCircle(foil, r * 0.84f, c, style = Stroke(r * 0.012f))
    // gloss
    drawCircle(Brush.radialGradient(listOf(Color.White.copy(alpha = 0.18f), Color.Transparent), c - Offset(r * 0.3f, r * 0.4f), r * 0.8f), r * 0.96f, c)
}
