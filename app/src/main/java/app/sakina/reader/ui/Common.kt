package app.sakina.reader.ui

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
        modifier = Modifier.background(brandBrush()),
        colors = TopAppBarDefaults.topAppBarColors(containerColor = Color.Transparent, scrolledContainerColor = Color.Transparent, titleContentColor = Color.White, navigationIconContentColor = Color.White, actionIconContentColor = Color.White),
    )
}

@Composable
fun brandBrush(): androidx.compose.ui.graphics.Brush =
    androidx.compose.ui.graphics.Brush.horizontalGradient(listOf(barColor(), androidx.compose.ui.graphics.lerp(barColor(), Color.Black, 0.28f)))

@Composable
fun SCard(modifier: Modifier = Modifier, onClick: (() -> Unit)? = null, content: @Composable ColumnScope.() -> Unit) {
    val m = modifier.fillMaxWidth()
    val colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surface)
    val shape = androidx.compose.foundation.shape.RoundedCornerShape(24.dp)
    val elev = CardDefaults.cardElevation(defaultElevation = 2.dp)
    if (onClick != null) {
        androidx.compose.material3.Card(onClick, m, shape = shape, colors = colors, elevation = elev) { Column(Modifier.padding(18.dp), content = content) }
    } else {
        androidx.compose.material3.Card(m, shape = shape, colors = colors, elevation = elev) { Column(Modifier.padding(18.dp), content = content) }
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


/** Swipe left/right on a screen; vertical scrolling and horizontal scrollers in children keep working. */
fun androidx.compose.ui.Modifier.swipeNav(onLeft: () -> Unit, onRight: () -> Unit): androidx.compose.ui.Modifier =
    this.then(androidx.compose.ui.Modifier.pointerInput(onLeft, onRight) {
        var dx = 0f; var dy = 0f
        detectDragGestures(
            onDragStart = { dx = 0f; dy = 0f },
            onDragEnd = { if (kotlin.math.abs(dx) > 120f && kotlin.math.abs(dx) > kotlin.math.abs(dy) * 1.6f) { if (dx < 0) onLeft() else onRight() } },
            onDragCancel = { dx = 0f; dy = 0f },
            onDrag = { _, d -> dx += d.x; dy += d.y },
        )
    })
