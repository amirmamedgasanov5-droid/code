package app.sakina.reader.ui

import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.CubicBezierEasing
import androidx.compose.animation.core.Spring
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.animation.expandVertically
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.shrinkVertically
import androidx.compose.foundation.interaction.InteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.ColumnScope
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.ExpandMore
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.Icon
import androidx.compose.material3.LinearProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.composed
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.delay

/** Общий язык движения: мягкие пружины для касаний, «выразительная» кривая для появления и раскрытия. */
object Motion {
    val ease = CubicBezierEasing(0.32f, 0.72f, 0f, 1f)
    val press = spring<Float>(dampingRatio = 0.62f, stiffness = 520f)
    val pop = spring<Float>(dampingRatio = 0.5f, stiffness = 420f)
    val flip = spring<Float>(dampingRatio = 0.72f, stiffness = 300f)
}

/** Стрелка раскрытия: при открытии плавно переворачивается на 180° с лёгкой «отдачей». */
@Composable
fun ExpandChevron(expanded: Boolean, modifier: Modifier = Modifier, tint: Color = MaterialTheme.colorScheme.onSurfaceVariant) {
    val rot by animateFloatAsState(if (expanded) 180f else 0f, Motion.flip, label = "chevron")
    Icon(Icons.Rounded.ExpandMore, null, modifier.rotate(rot), tint = tint)
}

/** Раскрытие блока: высота растёт по кривой, содержимое проявляется чуть позже; закрытие быстрее. */
@Composable
fun ColumnScope.Reveal(visible: Boolean, content: @Composable () -> Unit) {
    AnimatedVisibility(
        visible,
        enter = expandVertically(tween(420, easing = Motion.ease)) + fadeIn(tween(320, delayMillis = 70)),
        exit = shrinkVertically(tween(300, easing = Motion.ease)) + fadeOut(tween(160)),
    ) { content() }
}

/** Нажатие: элемент слегка «проседает» и пружинит обратно. */
fun Modifier.pressScale(source: InteractionSource, amount: Float = 0.965f): Modifier = composed {
    val pressed by source.collectIsPressedAsState()
    val s by animateFloatAsState(if (pressed) amount else 1f, Motion.press, label = "press")
    graphicsLayer { scaleX = s; scaleY = s }
}

/** Появление: растворяется и поднимается на несколько dp. Каскад задаётся задержкой по номеру. */
fun Modifier.appear(index: Int = 0, rise: Dp = 14.dp): Modifier = composed {
    val a = remember { Animatable(0f) }
    val reduced = rememberReducedMotion()
    LaunchedEffect(Unit) {
        if (reduced) a.snapTo(1f) else {
            delay(index.coerceIn(0, 8) * 40L)
            a.animateTo(1f, tween(420, easing = Motion.ease))
        }
    }
    graphicsLayer { alpha = a.value; translationY = (1f - a.value) * rise.toPx() }
}

/** Полоса прогресса, которая плавно доезжает до нового значения. */
@Composable
fun SmoothBar(progress: () -> Float, modifier: Modifier = Modifier, trackColor: Color = MaterialTheme.colorScheme.surfaceVariant, strokeCap: StrokeCap = StrokeCap.Round) {
    val p by animateFloatAsState(progress().coerceIn(0f, 1f), tween(700, easing = Motion.ease), label = "bar")
    LinearProgressIndicator({ p }, modifier, trackColor = trackColor, strokeCap = strokeCap)
}

@Composable
fun SmoothRing(progress: () -> Float, modifier: Modifier = Modifier, strokeWidth: Dp = 8.dp, trackColor: Color = MaterialTheme.colorScheme.surfaceVariant) {
    val p by animateFloatAsState(progress().coerceIn(0f, 1f), tween(900, easing = Motion.ease), label = "ring")
    CircularProgressIndicator({ p }, modifier, strokeWidth = strokeWidth, trackColor = trackColor, strokeCap = StrokeCap.Round)
}
