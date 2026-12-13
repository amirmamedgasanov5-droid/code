package app.sakina.reader.ui

import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.runtime.SideEffect
import androidx.compose.ui.graphics.toArgb
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.lerp
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.Font
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.sakina.reader.R
import app.sakina.reader.data.Palette
import app.sakina.reader.data.ThemeMode

val UiFont = FontFamily(Font(R.font.manrope, FontWeight.Normal), Font(R.font.manrope, FontWeight.Medium), Font(R.font.manrope, FontWeight.SemiBold), Font(R.font.manrope, FontWeight.Bold))
val ArabicFont = FontFamily(Font(R.font.kfgqpc_uthmanic_hafs))

private fun scheme(seed: Color, dark: Boolean) =
    if (dark) darkColorScheme(
        primary = lerp(seed, Color.White, 0.45f),
        onPrimary = Color(0xFF06150C),
        primaryContainer = lerp(seed, Color.Black, 0.45f),
        onPrimaryContainer = lerp(seed, Color.White, 0.8f),
        secondary = lerp(seed, Color.White, 0.6f),
        background = Color(0xFF0E1311),
        surfaceContainer = Color(0xFF171E1A), surfaceContainerHigh = Color(0xFF1D2621), surfaceContainerLow = Color(0xFF131A16),
        onBackground = Color(0xFFE4EAE5),
        surface = Color(0xFF151C18),
        onSurface = Color(0xFFE4EAE5),
        surfaceVariant = Color(0xFF1F2823),
        onSurfaceVariant = Color(0xFFB2BDB5),
        outline = Color(0xFF3C4740),
    ) else lightColorScheme(
        primary = seed,
        onPrimary = Color.White,
        primaryContainer = lerp(seed, Color.White, 0.82f),
        onPrimaryContainer = lerp(seed, Color.Black, 0.55f),
        secondary = lerp(seed, Color.Black, 0.25f),
        background = Color(0xFFEEF4F0),
        surfaceContainer = Color(0xFFEDF1EC), surfaceContainerHigh = Color(0xFFE6ECE6), surfaceContainerLow = Color(0xFFF8FAF7),
        onBackground = Color(0xFF16201A),
        surface = Color.White,
        onSurface = Color(0xFF16201A),
        surfaceVariant = Color(0xFFE8EEE9),
        onSurfaceVariant = Color(0xFF58665D),
        outline = Color(0xFFDDE4DE), outlineVariant = Color(0xFFE8EEE9),
    )

private val type = Typography().run {
    fun TextStyle.ui() = copy(fontFamily = UiFont)
    copy(
        displayLarge = displayLarge.ui(), displayMedium = displayMedium.ui(), displaySmall = displaySmall.ui(),
        headlineLarge = headlineLarge.ui(), headlineMedium = headlineMedium.ui().copy(fontWeight = FontWeight.Bold),
        headlineSmall = headlineSmall.ui().copy(fontWeight = FontWeight.Bold),
        titleLarge = titleLarge.ui().copy(fontWeight = FontWeight.Bold), titleMedium = titleMedium.ui().copy(fontWeight = FontWeight.SemiBold),
        titleSmall = titleSmall.ui(), bodyLarge = bodyLarge.ui().copy(fontSize = 16.sp, lineHeight = 26.sp), bodyMedium = bodyMedium.ui().copy(fontSize = 14.sp, lineHeight = 22.sp),
        bodySmall = bodySmall.ui(), labelLarge = labelLarge.ui().copy(fontWeight = FontWeight.SemiBold, letterSpacing = 0.1.sp), labelMedium = labelMedium.ui().copy(fontWeight = FontWeight.Medium), labelSmall = labelSmall.ui().copy(fontWeight = FontWeight.Medium),
    )
}

@OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)
@Composable
fun SakinaTheme(mode: ThemeMode, palette: Palette, content: @Composable () -> Unit) {
    val dark = when (mode) {
        ThemeMode.System -> isSystemInDarkTheme()
        ThemeMode.Light -> false
        ThemeMode.Dark -> true
    }
    val cs = scheme(Color(palette.seed), dark)
    // The window itself is painted in the app background, so no white frame shows between screens.
    val view = androidx.compose.ui.platform.LocalView.current
    SideEffect { (view.context as? android.app.Activity)?.window?.setBackgroundDrawable(android.graphics.drawable.ColorDrawable(cs.background.toArgb())) }
    MaterialTheme(
        colorScheme = cs,
        typography = type,
        shapes = Shapes(
            extraSmall = RoundedCornerShape(10.dp), small = RoundedCornerShape(16.dp), medium = RoundedCornerShape(24.dp), large = RoundedCornerShape(30.dp),
        ),
        content = { androidx.compose.runtime.CompositionLocalProvider(androidx.compose.foundation.LocalIndication provides IosIndication, androidx.compose.foundation.LocalOverscrollConfiguration provides null, content = content) },
    )
}

/** Solid brand colour of top bars and the side rail, readable in light and dark themes. */
@Composable
fun barColor(): Color = if (MaterialTheme.colorScheme.background.red < 0.3f) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.primary

/** iOS-like press feedback: a soft dim that comes quickly and fades out slowly, no ripple. */
object IosIndication : androidx.compose.foundation.Indication {
    private class Inst(private val pressed: androidx.compose.runtime.State<Boolean>, private val a: androidx.compose.animation.core.Animatable<Float, androidx.compose.animation.core.AnimationVector1D>, private val tint: Color) : androidx.compose.foundation.IndicationInstance {
        override fun androidx.compose.ui.graphics.drawscope.ContentDrawScope.drawIndication() {
            drawContent()
            val v = a.value
            if (v > 0.001f) drawRect(tint.copy(alpha = 0.10f * v))
        }
    }
    @Composable
    override fun rememberUpdatedInstance(interactionSource: androidx.compose.foundation.interaction.InteractionSource): androidx.compose.foundation.IndicationInstance {
        val pressed = (interactionSource as androidx.compose.foundation.interaction.InteractionSource).collectIsPressedAsState()
        val a = androidx.compose.runtime.remember { androidx.compose.animation.core.Animatable(0f) }
        androidx.compose.runtime.LaunchedEffect(pressed.value) {
            if (pressed.value) a.animateTo(1f, androidx.compose.animation.core.tween(60)) else a.animateTo(0f, androidx.compose.animation.core.tween(350))
        }
        val tint = MaterialTheme.colorScheme.onSurface
        return androidx.compose.runtime.remember(tint) { Inst(pressed, a, tint) }
    }
}
