package app.sakina.reader.ui

import android.provider.Settings
import androidx.compose.animation.animateColorAsState
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.FastOutSlowInEasing
import androidx.compose.animation.core.LinearEasing
import androidx.compose.animation.core.LinearOutSlowInEasing
import androidx.compose.animation.core.RepeatMode
import androidx.compose.animation.core.Spring
import androidx.compose.animation.core.animateFloat
import androidx.compose.animation.core.infiniteRepeatable
import androidx.compose.animation.core.rememberInfiniteTransition
import androidx.compose.animation.core.spring
import androidx.compose.animation.core.tween
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Favorite
import androidx.compose.material.icons.rounded.FavoriteBorder
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.composed
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.scale
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Shape
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.delay
import kotlinx.coroutines.withContext

/** True when the system has animations turned off ("Remove animations" / reduced motion). */
@Composable
fun rememberReducedMotion(): Boolean {
    val ctx = LocalContext.current
    return remember { Settings.Global.getFloat(ctx.contentResolver, Settings.Global.ANIMATOR_DURATION_SCALE, 1f) == 0f }
}

/** Soft grey block with a highlight sweeping left to right. Static when motion is reduced. */
fun Modifier.shimmer(reduced: Boolean = false, base: Color, light: Color): Modifier = composed {
    val t = if (reduced) 0.5f else rememberInfiniteTransition(label = "shimmer").animateFloat(
        0f, 1f, infiniteRepeatable(tween(1300, easing = LinearEasing), RepeatMode.Restart), label = "t",
    ).value
    drawBehind {
        drawRect(base)
        if (!reduced) {
            val w = size.width.coerceAtLeast(1f)
            val start = -w + t * 3f * w
            drawRect(Brush.linearGradient(listOf(Color.Transparent, light, Color.Transparent), Offset(start, 0f), Offset(start + w, 0f)))
        }
    }
}

@Composable
fun SkeletonBox(modifier: Modifier = Modifier, shape: Shape = RoundedCornerShape(8.dp)) {
    val on = MaterialTheme.colorScheme.onSurface
    Box(modifier.clip(shape).shimmer(rememberReducedMotion(), on.copy(alpha = 0.07f), on.copy(alpha = 0.10f)))
}

/** Skeleton of a list row: round badge, title line, shorter text line. */
@Composable
fun SkeletonRow(modifier: Modifier = Modifier, lines: Int = 2) {
    Row(modifier.fillMaxWidth().padding(vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
        SkeletonBox(Modifier.size(40.dp), CircleShape)
        Spacer(Modifier.width(14.dp))
        Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            SkeletonBox(Modifier.fillMaxWidth(0.62f).height(16.dp))
            if (lines > 1) SkeletonBox(Modifier.fillMaxWidth(0.9f).height(12.dp))
        }
    }
}

@Composable
fun SkeletonList(rows: Int = 8, modifier: Modifier = Modifier) {
    Column(modifier.fillMaxWidth().padding(horizontal = 16.dp)) { repeat(rows) { SkeletonRow() } }
}

/** Skeleton of a text card: a title line and a paragraph. */
@Composable
fun SkeletonText(modifier: Modifier = Modifier, lines: Int = 6) {
    Column(modifier.fillMaxWidth().padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        SkeletonBox(Modifier.fillMaxWidth(0.45f).height(20.dp))
        repeat(lines) { i -> SkeletonBox(Modifier.fillMaxWidth(if (i == lines - 1) 0.6f else 1f).height(14.dp)) }
    }
}

/** Runs [block] off the main thread; null while loading. */
@Composable
fun <T> rememberLoad(key: Any?, block: () -> T): State<T?> = produceState<T?>(null, key) { value = withContext(Dispatchers.IO) { block() } }

/**
 * Thin bar at the top: races to ~70%, then crawls while waiting; when [active] turns false it jumps
 * to 100% and fades away.
 */
@Composable
fun LoadBar(active: Boolean, modifier: Modifier = Modifier) {
    val reduced = rememberReducedMotion()
    val prog = remember { Animatable(0f) }
    var shown by remember { mutableStateOf(false) }
    LaunchedEffect(active) {
        if (active) {
            shown = true
            prog.snapTo(0f)
            if (reduced) prog.snapTo(0.7f) else { prog.animateTo(0.7f, tween(300, easing = FastOutSlowInEasing)); prog.animateTo(0.94f, tween(20000, easing = LinearOutSlowInEasing)) }
        } else if (shown) {
            if (reduced) prog.snapTo(1f) else prog.animateTo(1f, tween(160))
            delay(if (reduced) 0 else 140)
            shown = false
        }
    }
    val a by androidx.compose.animation.core.animateFloatAsState(if (shown) 1f else 0f, tween(if (reduced) 0 else 200), label = "loadbar")
    if (a > 0.01f) LinearProgressIndicator({ prog.value }, modifier.fillMaxWidth().height(3.dp).alpha(a), trackColor = Color.Transparent)
}

/** Stays in place; label changes to [loadingText] with a small spinner; ignores taps while loading. */
@Composable
fun LoadingButton(text: String, loadingText: String, loading: Boolean, onClick: () -> Unit, modifier: Modifier = Modifier, enabled: Boolean = true, icon: (@Composable () -> Unit)? = null) {
    Button({ if (!loading) onClick() }, modifier, enabled = enabled && !loading,
        colors = ButtonDefaults.buttonColors(disabledContainerColor = MaterialTheme.colorScheme.primary.copy(alpha = if (loading) 0.75f else 0.12f), disabledContentColor = if (loading) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface.copy(alpha = 0.38f))) {
        if (loading) CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp, color = MaterialTheme.colorScheme.onPrimary) else icon?.invoke()
        Spacer(Modifier.width(8.dp))
        Text(if (loading) loadingText else text)
    }
}

/** Heart that fills at once with a short bounce and colour fade. */
@Composable
fun HeartIcon(on: Boolean, modifier: Modifier = Modifier, size: Dp = 24.dp, onColor: Color = Color(0xFFE5484D), offColor: Color = MaterialTheme.colorScheme.onSurfaceVariant) {
    val reduced = rememberReducedMotion()
    val s = remember { Animatable(1f) }
    var first by remember { mutableStateOf(true) }
    LaunchedEffect(on) {
        if (first) { first = false; return@LaunchedEffect }
        if (on && !reduced) { s.snapTo(0.7f); s.animateTo(1f, spring(Spring.DampingRatioMediumBouncy, Spring.StiffnessMedium)) } else s.snapTo(1f)
    }
    val c by animateColorAsState(if (on) onColor else offColor, tween(if (reduced) 0 else 180), label = "heart")
    Icon(if (on) Icons.Rounded.Favorite else Icons.Rounded.FavoriteBorder, null, modifier.size(size).scale(s.value), tint = c)
}
