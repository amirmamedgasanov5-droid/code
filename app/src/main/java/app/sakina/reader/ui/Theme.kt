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

/** Manrope is a variable font whose default axis is very thin: every weight needs its own variation setting. */
@OptIn(androidx.compose.ui.text.ExperimentalTextApi::class)
private fun manrope(w: FontWeight, axis: Int) = Font(R.font.manrope, w, variationSettings = androidx.compose.ui.text.font.FontVariation.Settings(androidx.compose.ui.text.font.FontVariation.weight(axis)))
val UiFont = FontFamily(manrope(FontWeight.Light, 400), manrope(FontWeight.Normal, 500), manrope(FontWeight.Medium, 560), manrope(FontWeight.SemiBold, 640), manrope(FontWeight.Bold, 720), manrope(FontWeight.ExtraBold, 800))
val ArabicFont = FontFamily(Font(R.font.kfgqpc_uthmanic_hafs))

private fun scheme(seed: Color, dark: Boolean) =
    if (dark) darkColorScheme(
        primary = lerp(seed, Color.White, 0.45f),
        onPrimary = Color(0xFF06150C),
        primaryContainer = lerp(seed, Color.Black, 0.45f),
        onPrimaryContainer = lerp(seed, Color.White, 0.8f),
        secondary = lerp(seed, Color.White, 0.6f),
        background = lerp(Color(0xFF0E1311), seed, 0.07f),
        surfaceContainer = lerp(Color(0xFF171E1A), seed, 0.08f), surfaceContainerHigh = lerp(Color(0xFF1D2621), seed, 0.09f), surfaceContainerLow = lerp(Color(0xFF131A16), seed, 0.07f),
        onBackground = Color(0xFFE4EAE5),
        surface = lerp(Color(0xFF151C18), seed, 0.07f),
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
        background = lerp(Color(0xFFF4F4EF), seed, 0.09f),
        surfaceContainer = lerp(Color(0xFFF0F0EA), seed, 0.08f), surfaceContainerHigh = lerp(Color(0xFFE9E9E2), seed, 0.10f), surfaceContainerLow = lerp(Color(0xFFFAFAF6), seed, 0.04f),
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
        titleSmall = titleSmall.ui(), bodyLarge = bodyLarge.ui().copy(fontSize = 16.sp, lineHeight = 26.sp, fontWeight = FontWeight.Medium), bodyMedium = bodyMedium.ui().copy(fontSize = 14.sp, lineHeight = 22.sp, fontWeight = FontWeight.Medium),
        bodySmall = bodySmall.ui().copy(fontWeight = FontWeight.Medium), labelLarge = labelLarge.ui().copy(fontWeight = FontWeight.SemiBold, letterSpacing = 0.1.sp), labelMedium = labelMedium.ui().copy(fontWeight = FontWeight.Medium), labelSmall = labelSmall.ui().copy(fontWeight = FontWeight.Medium),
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
    val seed = Color(palette.seed)
    val cs = scheme(seed, dark).let { base ->
        if (!palette.paper) base else {
            val warm = palette == Palette.Paper
            if (dark) base.copy(
                background = if (warm) Color(0xFF17140F) else Color(0xFF12141A), surface = if (warm) Color(0xFF201C16) else Color(0xFF1A1D26),
                surfaceContainer = if (warm) Color(0xFF241F18) else Color(0xFF1E222C), surfaceContainerHigh = if (warm) Color(0xFF2B261E) else Color(0xFF242936), surfaceContainerLow = if (warm) Color(0xFF1B1812) else Color(0xFF161922),
                onBackground = Color(0xFFEDE6D6), onSurface = Color(0xFFEDE6D6), onSurfaceVariant = Color(0xFFB9AF9A), outline = if (warm) Color(0xFF3A342A) else Color(0xFF2E3445),
                primary = if (warm) Color(0xFFD9B77A) else Color(0xFF9FB0E0), surfaceVariant = if (warm) Color(0xFF2B261E) else Color(0xFF242936),
            ) else base.copy(
                background = if (warm) Color(0xFFF4EEDF) else Color(0xFFF1F2F6), surface = if (warm) Color(0xFFFBF7EB) else Color(0xFFFFFFFF),
                surfaceContainer = if (warm) Color(0xFFEFE8D6) else Color(0xFFE9EBF1), surfaceContainerHigh = if (warm) Color(0xFFE8E0CB) else Color(0xFFE1E4EC), surfaceContainerLow = if (warm) Color(0xFFF8F3E6) else Color(0xFFF7F8FB),
                onBackground = if (warm) Color(0xFF2B2418) else Color(0xFF1D2233), onSurface = if (warm) Color(0xFF2B2418) else Color(0xFF1D2233),
                onSurfaceVariant = if (warm) Color(0xFF6B604B) else Color(0xFF59607A), outline = if (warm) Color(0xFFE2D8BF) else Color(0xFFDDE0EA),
                surfaceVariant = if (warm) Color(0xFFEFE8D6) else Color(0xFFE9EBF1), primaryContainer = if (warm) Color(0xFFEADFC4) else Color(0xFFDCE1F2),
                onPrimaryContainer = if (warm) Color(0xFF4A3920) else Color(0xFF2A3350),
            )
        }
    }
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
