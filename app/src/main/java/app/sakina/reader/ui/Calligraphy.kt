package app.sakina.reader.ui

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.text.drawText
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.sakina.reader.R
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.unit.TextUnit

/** Каллиграфические шрифты (SIL OFL): рика‘ (Aref Ruqaa), куфи (Reem Kufi), насх (Amiri). */
val RuqaaFont = FontFamily(Font(R.font.calli_ruqaa, FontWeight.Bold))
val KufiFont = FontFamily(Font(R.font.calli_kufi, FontWeight.Bold))
val NaskhFont = FontFamily(Font(R.font.calli_naskh, FontWeight.Bold))

val Gold = Color(0xFFE6C972)
val GoldDeep = Color(0xFFB58A2E)

/** Крупная бледная каллиграфия на заднем плане (вместо узоров). Рисуется под содержимым. */
@Composable
fun Modifier.calligraphyBackdrop(text: String, alpha: Float = 0.07f, fontSize: TextUnit = 150.sp, font: FontFamily = RuqaaFont, tint: Color? = null): Modifier {
    val measurer = androidx.compose.ui.text.rememberTextMeasurer()
    val color = (tint ?: MaterialTheme.colorScheme.onSurface).copy(alpha = alpha)
    val style = TextStyle(fontFamily = font, fontWeight = FontWeight.Bold, fontSize = fontSize, color = color, textAlign = TextAlign.Center, lineHeight = fontSize * 1.5f)
    return this.drawBehind {
        val r = measurer.measure(text, style, constraints = androidx.compose.ui.unit.Constraints(maxWidth = (size.width * 1.1f).toInt().coerceAtLeast(1)))
        withTransform({ rotate(-8f, Offset(size.width / 2, size.height / 2)) }) {
            drawText(r, topLeft = Offset((size.width - r.size.width) / 2, (size.height - r.size.height) / 2))
        }
    }
}

/** Разделитель-орнамент: линии и ромб по центру. */
@Composable
fun OrnamentDivider(modifier: Modifier = Modifier, color: Color = Gold) {
    Canvas(modifier.fillMaxWidth().height(14.dp)) {
        val cy = size.height / 2; val cx = size.width / 2; val d = 6.dp.toPx()
        drawLine(Brush.horizontalGradient(listOf(Color.Transparent, color), 0f, cx - d * 2), Offset(0f, cy), Offset(cx - d * 2, cy), 2f)
        drawLine(Brush.horizontalGradient(listOf(color, Color.Transparent), cx + d * 2, size.width), Offset(cx + d * 2, cy), Offset(size.width, cy), 2f)
        val p = Path().apply { moveTo(cx, cy - d); lineTo(cx + d, cy); lineTo(cx, cy + d); lineTo(cx - d, cy); close() }
        drawPath(p, color)
        drawCircle(color, 2.dp.toPx(), Offset(cx - d * 1.6f, cy)); drawCircle(color, 2.dp.toPx(), Offset(cx + d * 1.6f, cy))
    }
}

/** Заголовок-каллиграфия: крупная арабская надпись тёмными чернилами на бумажной карточке, без узоров и цветных плашек. */
@Composable
fun CalligraphyBanner(arabic: String, caption: String? = null, modifier: Modifier = Modifier, font: FontFamily = RuqaaFont, size: TextUnit = 40.sp) {
    val a = androidx.compose.runtime.remember { androidx.compose.animation.core.Animatable(0f) }
    androidx.compose.runtime.LaunchedEffect(arabic) { a.snapTo(0f); a.animateTo(1f, androidx.compose.animation.core.tween(700, easing = androidx.compose.animation.core.FastOutSlowInEasing)) }
    Box(
        modifier.fillMaxWidth().clip(RoundedCornerShape(28.dp)).background(MaterialTheme.colorScheme.surface)
            .border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(28.dp))
            .padding(vertical = 26.dp, horizontal = 18.dp),
        contentAlignment = Alignment.Center,
    ) {
        Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.graphicsLayer { alpha = a.value; translationY = (1 - a.value) * 18f; scaleX = 0.96f + 0.04f * a.value; scaleY = 0.96f + 0.04f * a.value }) {
            androidx.compose.material3.Text(arabic, style = TextStyle(fontFamily = font, fontWeight = FontWeight.Bold, fontSize = size, lineHeight = size * 1.7f, color = MaterialTheme.colorScheme.onSurface, textAlign = TextAlign.Center))
            if (caption != null) {
                Box(Modifier.padding(vertical = 8.dp).width(36.dp).height(2.dp).background(GoldDeep))
                androidx.compose.material3.Text(caption, color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.SemiBold, fontSize = 14.sp, textAlign = TextAlign.Center)
            }
        }
    }
}
