package app.sakina.reader.ui

import kotlinx.coroutines.launch
import androidx.compose.runtime.getValue
import androidx.compose.runtime.setValue
import androidx.compose.ui.draw.clipToBounds
import androidx.compose.ui.draw.drawWithContent
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.composed
import androidx.compose.ui.input.nestedscroll.nestedScroll
import androidx.compose.foundation.gestures.detectDragGestures
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.AutoStories
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.foundation.text.ClickableText
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.unit.LayoutDirection
import app.sakina.reader.data.LINK_TAG

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun TopBar(title: String, onBack: (() -> Unit)? = null, actions: @Composable RowScope.() -> Unit = {}) {
    TopAppBar(
        title = { Text(title, maxLines = 1, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis, fontWeight = FontWeight.Bold, style = MaterialTheme.typography.titleLarge) },
        navigationIcon = {
            if (onBack != null) IconButton(onClick = onBack) { Icon(Icons.AutoMirrored.Rounded.ArrowBack, "Назад") }
        },
        actions = actions,
        colors = TopAppBarDefaults.topAppBarColors(containerColor = MaterialTheme.colorScheme.background, scrolledContainerColor = MaterialTheme.colorScheme.background, titleContentColor = MaterialTheme.colorScheme.onBackground, navigationIconContentColor = MaterialTheme.colorScheme.onBackground, actionIconContentColor = MaterialTheme.colorScheme.onBackground),
    )
}

/** Плавное появление элемента списка: сдвиг снизу и проявление, с задержкой по номеру. */
@Composable
fun Modifier.appear(index: Int = 0): Modifier {
    val a = androidx.compose.runtime.remember { androidx.compose.animation.core.Animatable(0f) }
    androidx.compose.runtime.LaunchedEffect(Unit) { kotlinx.coroutines.delay((index.coerceAtMost(8)) * 55L); a.animateTo(1f, androidx.compose.animation.core.spring(0.8f, 220f)) }
    return this.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationY = (1f - a.value) * 36f }
}

@Composable
fun brandBrush(): androidx.compose.ui.graphics.Brush =
    androidx.compose.ui.graphics.Brush.horizontalGradient(listOf(barColor(), androidx.compose.ui.graphics.lerp(barColor(), Color.Black, 0.28f)))

@Composable
fun SCard(modifier: Modifier = Modifier, onClick: (() -> Unit)? = null, content: @Composable ColumnScope.() -> Unit) {
    val src = androidx.compose.runtime.remember { androidx.compose.foundation.interaction.MutableInteractionSource() }
    val pr by src.collectIsPressedAsState()
    val sc by androidx.compose.animation.core.animateFloatAsState(if (pr && onClick != null) 0.975f else 1f, androidx.compose.animation.core.spring(0.55f, 600f), label = "scard")
    val m = modifier.fillMaxWidth().graphicsLayer { scaleX = sc; scaleY = sc }
    val colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surface.copy(alpha = 0.93f))
    val shape = androidx.compose.foundation.shape.RoundedCornerShape(26.dp)
    val elev = CardDefaults.cardElevation(defaultElevation = 0.dp)
    val border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline)
    if (onClick != null) {
        androidx.compose.material3.Card(onClick, m, shape = shape, colors = colors, elevation = elev, border = border, interactionSource = src) { Column(Modifier.padding(20.dp), content = content) }
    } else {
        androidx.compose.material3.Card(m, shape = shape, colors = colors, elevation = elev, border = border) { Column(Modifier.padding(20.dp), content = content) }
    }
}

@Composable
fun NumberBadge(n: Int, modifier: Modifier = Modifier) {
    Box(
        modifier.size(40.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primaryContainer),
        contentAlignment = Alignment.Center,
    ) { Text("$n", color = MaterialTheme.colorScheme.onPrimaryContainer, fontWeight = FontWeight.Bold, fontSize = 14.sp) }
}

@Composable
fun SectionLabel(text: String) {
    Row(Modifier.padding(top = 4.dp, bottom = 8.dp), verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.width(4.dp).height(16.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primary))
        Text(text, style = MaterialTheme.typography.titleSmall, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary, modifier = Modifier.padding(start = 8.dp))
    }
}

/** Rich text with tappable links (footnotes, ayah references). */
@Composable
fun RichLinkText(text: AnnotatedString, modifier: Modifier = Modifier, style: TextStyle = MaterialTheme.typography.bodyLarge, onLink: (String) -> Unit) {
    ClickableText(
        text = text,
        modifier = modifier,
        style = style.copy(color = MaterialTheme.colorScheme.onSurface),
        onClick = { off -> text.getStringAnnotations(LINK_TAG, off, off).firstOrNull()?.let { onLink(it.item) } },
    )
}

@Composable
fun Empty(text: String) {
    Box(Modifier.fillMaxSize().padding(32.dp), contentAlignment = Alignment.Center) {
        Column(horizontalAlignment = Alignment.CenterHorizontally) {
            Icon(Icons.Rounded.AutoStories, null, tint = MaterialTheme.colorScheme.outline, modifier = Modifier.size(48.dp))
            Spacer(Modifier.height(12.dp))
            Text(text, color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = TextAlign.Center)
        }
    }
}

@Composable
fun RtlText(text: AnnotatedString, modifier: Modifier = Modifier, style: TextStyle) {
    CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
        Text(text, modifier.fillMaxWidth(), style = style.copy(textDirection = TextDirection.Rtl, textAlign = TextAlign.Start))
    }
}

@Composable
fun RtlText(text: String, modifier: Modifier = Modifier, style: TextStyle) = RtlText(AnnotatedString(text), modifier, style)

@Composable
fun Pill(text: String, selected: Boolean, onClick: () -> Unit) {
    FilterChip(selected = selected, onClick = onClick, label = { Text(text, style = MaterialTheme.typography.labelLarge) }, shape = androidx.compose.foundation.shape.RoundedCornerShape(50), colors = FilterChipDefaults.filterChipColors(selectedContainerColor = MaterialTheme.colorScheme.primaryContainer, selectedLabelColor = MaterialTheme.colorScheme.onPrimaryContainer), border = FilterChipDefaults.filterChipBorder(enabled = true, selected = selected, borderColor = MaterialTheme.colorScheme.outline, selectedBorderColor = MaterialTheme.colorScheme.primary.copy(alpha = 0.4f)))
}

fun Modifier.tappable(onClick: () -> Unit) = clickable(onClick = onClick)


/** A user's note, set apart from the text with a tinted box and an accent bar. */
@Composable
fun NoteBox(note: String, modifier: Modifier = Modifier) {
    Row(
        modifier.fillMaxWidth().clip(MaterialTheme.shapes.small).background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.55f)).height(androidx.compose.foundation.layout.IntrinsicSize.Min),
    ) {
        Box(Modifier.width(4.dp).fillMaxHeight().background(MaterialTheme.colorScheme.primary))
        Column(Modifier.padding(horizontal = 10.dp, vertical = 8.dp)) {
            Text("Заметка", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary)
            Text(note, style = MaterialTheme.typography.bodyMedium)
        }
    }
}


/** Swipe left/right: the screen follows the finger, then the next one dissolves in from the side. */
fun androidx.compose.ui.Modifier.swipeNav(onLeft: () -> Unit, onRight: () -> Unit): androidx.compose.ui.Modifier = composed {
    var offX by androidx.compose.runtime.remember { androidx.compose.runtime.mutableFloatStateOf(0f) }
    var alphaV by androidx.compose.runtime.remember { androidx.compose.runtime.mutableFloatStateOf(1f) }
    val scope = androidx.compose.runtime.rememberCoroutineScope()
    val ease = androidx.compose.animation.core.CubicBezierEasing(0.32f, 0.72f, 0f, 1f)
    this.pointerInput(onLeft, onRight) {
        var dx = 0f; var dy = 0f
        val w = this.size.width.toFloat()
        detectDragGestures(
            onDragStart = { dx = 0f; dy = 0f },
            onDragEnd = {
                val commit = kotlin.math.abs(dx) > 80f && kotlin.math.abs(dx) > kotlin.math.abs(dy) * 1.4f
                if (commit) {
                    val toLeft = dx < 0
                    if (toLeft) onLeft() else onRight()
                    offX = if (toLeft) w * 0.22f else -w * 0.22f; alphaV = 0f
                    scope.launch { androidx.compose.animation.core.Animatable(0f).animateTo(1f, androidx.compose.animation.core.tween(280)) { alphaV = value } }
                    val from = offX
                    scope.launch { androidx.compose.animation.core.Animatable(from).animateTo(0f, androidx.compose.animation.core.tween(320, easing = ease)) { offX = value } }
                } else {
                    val from = offX
                    scope.launch { androidx.compose.animation.core.Animatable(from).animateTo(0f, androidx.compose.animation.core.spring(dampingRatio = 0.8f, stiffness = 400f)) { offX = value } }
                }
            },
            onDragCancel = { val from = offX; scope.launch { androidx.compose.animation.core.Animatable(from).animateTo(0f) { offX = value } } },
            onDrag = { _, d -> dx += d.x; dy += d.y; if (kotlin.math.abs(dx) > kotlin.math.abs(dy) * 1.4f) offX = dx * 0.35f },
        )
    }.graphicsLayer { translationX = offX; alpha = alphaV }
}

/** Scaffold with iOS-like rubber-band overscroll and a soft dissolve on first appearance. */
@OptIn(androidx.compose.material3.ExperimentalMaterial3Api::class)
@androidx.compose.runtime.Composable
fun IosScaffold(
    modifier: androidx.compose.ui.Modifier = androidx.compose.ui.Modifier,
    topBar: @androidx.compose.runtime.Composable () -> Unit = {},
    bottomBar: @androidx.compose.runtime.Composable () -> Unit = {},
    snackbarHost: @androidx.compose.runtime.Composable () -> Unit = {},
    floatingActionButton: @androidx.compose.runtime.Composable () -> Unit = {},
    floatingActionButtonPosition: androidx.compose.material3.FabPosition = androidx.compose.material3.FabPosition.End,
    containerColor: androidx.compose.ui.graphics.Color = androidx.compose.material3.MaterialTheme.colorScheme.background,
    contentColor: androidx.compose.ui.graphics.Color = androidx.compose.material3.contentColorFor(containerColor),
    contentWindowInsets: androidx.compose.foundation.layout.WindowInsets = androidx.compose.material3.ScaffoldDefaults.contentWindowInsets,
    content: @androidx.compose.runtime.Composable (androidx.compose.foundation.layout.PaddingValues) -> Unit,
) {
    androidx.compose.material3.Scaffold(modifier, topBar, bottomBar, snackbarHost, floatingActionButton, floatingActionButtonPosition, containerColor, contentColor, contentWindowInsets) { pad ->
        val ld = androidx.compose.ui.platform.LocalLayoutDirection.current
        val inner = androidx.compose.foundation.layout.PaddingValues(start = pad.calculateStartPadding(ld), end = pad.calculateEndPadding(ld), top = 0.dp, bottom = pad.calculateBottomPadding())
        val reduced = app.sakina.reader.ui.rememberReducedMotion()
        val fade = androidx.compose.runtime.remember { androidx.compose.animation.core.Animatable(if (reduced) 1f else 0f) }
        androidx.compose.runtime.LaunchedEffect(Unit) { fade.animateTo(1f, androidx.compose.animation.core.tween(320)) }
        val edge = androidx.compose.runtime.remember { EdgeState() }
        androidx.compose.foundation.layout.Box(
            androidx.compose.ui.Modifier.fillMaxSize().padding(top = pad.calculateTopPadding()).clipToBounds()
                .graphicsLayer { compositingStrategy = androidx.compose.ui.graphics.CompositingStrategy.Offscreen }
                .drawWithContent {
                    drawContent()
                    val h = 26.dp.toPx(); val a = (edge.pos / (h * 2)).coerceIn(0f, 1f)
                    if (a > 0f) {
                        drawRect(androidx.compose.ui.graphics.Brush.verticalGradient(listOf(Color.Black.copy(alpha = 1f - a), Color.Black), startY = 0f, endY = h), size = androidx.compose.ui.geometry.Size(size.width, h), blendMode = androidx.compose.ui.graphics.BlendMode.DstIn)
                        drawRect(androidx.compose.ui.graphics.Brush.verticalGradient(listOf(Color.Black, Color.Black.copy(alpha = 1f - a)), startY = size.height - h, endY = size.height), topLeft = androidx.compose.ui.geometry.Offset(0f, size.height - h), size = androidx.compose.ui.geometry.Size(size.width, h), blendMode = androidx.compose.ui.graphics.BlendMode.DstIn)
                    }
                }
                .then(if (reduced) androidx.compose.ui.Modifier else androidx.compose.ui.Modifier.iosBounce(edge))
                .graphicsLayer { alpha = fade.value },
        ) { content(inner) }
    }
}

/** Rubber-band: leftover vertical drag/fling is shown as a damped offset that springs back on release. */
class EdgeState { var pos by androidx.compose.runtime.mutableFloatStateOf(0f) }

fun androidx.compose.ui.Modifier.iosBounce(edge: EdgeState? = null): androidx.compose.ui.Modifier = composed {
    var disp by androidx.compose.runtime.remember { androidx.compose.runtime.mutableFloatStateOf(0f) }
    val scope = androidx.compose.runtime.rememberCoroutineScope()
    val jobRef = androidx.compose.runtime.remember { arrayOfNulls<kotlinx.coroutines.Job>(1) }
    val limit = with(androidx.compose.ui.platform.LocalDensity.current) { 160.dp.toPx() }
    val conn = androidx.compose.runtime.remember {
        object : androidx.compose.ui.input.nestedscroll.NestedScrollConnection {
            override fun onPreScroll(available: androidx.compose.ui.geometry.Offset, source: androidx.compose.ui.input.nestedscroll.NestedScrollSource): androidx.compose.ui.geometry.Offset {
                if (disp != 0f && available.y != 0f && (available.y > 0f) != (disp > 0f)) {
                    jobRef[0]?.cancel()
                    val take = if (kotlin.math.abs(available.y) >= kotlin.math.abs(disp)) -disp else available.y
                    disp += take
                    return androidx.compose.ui.geometry.Offset(0f, take)
                }
                return androidx.compose.ui.geometry.Offset.Zero
            }
            override fun onPostScroll(consumed: androidx.compose.ui.geometry.Offset, available: androidx.compose.ui.geometry.Offset, source: androidx.compose.ui.input.nestedscroll.NestedScrollSource): androidx.compose.ui.geometry.Offset {
                edge?.let { it.pos = (it.pos - consumed.y).coerceAtLeast(0f) }
                if (available.y == 0f) return androidx.compose.ui.geometry.Offset.Zero
                jobRef[0]?.cancel()
                val k = 0.5f * (1f - (kotlin.math.abs(disp) / limit).coerceAtMost(0.92f))
                val add = if (source == androidx.compose.ui.input.nestedscroll.NestedScrollSource.Fling) (available.y * 0.12f).coerceIn(-40f, 40f) else available.y * k
                disp = (disp + add).coerceIn(-limit, limit)
                return androidx.compose.ui.geometry.Offset(0f, available.y)
            }
            override suspend fun onPostFling(consumed: androidx.compose.ui.unit.Velocity, available: androidx.compose.ui.unit.Velocity): androidx.compose.ui.unit.Velocity {
                if (disp != 0f) {
                    val start = disp
                    androidx.compose.animation.core.Animatable(start).animateTo(0f, androidx.compose.animation.core.spring(dampingRatio = 0.62f, stiffness = 170f)) { disp = value }
                    disp = 0f
                }
                return androidx.compose.ui.unit.Velocity.Zero
            }
        }
    }
    this.nestedScroll(conn).graphicsLayer { translationY = disp }
}
