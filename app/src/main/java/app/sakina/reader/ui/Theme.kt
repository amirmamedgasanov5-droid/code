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

/** Manrope — вариативный шрифт с осью веса 200–800: без явной оси он всегда рисуется самым тонким, поэтому вес задаём здесь. */
@OptIn(androidx.compose.ui.text.ExperimentalTextApi::class)
private fun ui(w: Int, fw: FontWeight) = Font(R.font.manrope, fw, variationSettings = androidx.compose.ui.text.font.FontVariation.Settings(androidx.compose.ui.text.font.FontVariation.weight(w)))
val UiFont = FontFamily(ui(400, FontWeight.Normal), ui(500, FontWeight.Medium), ui(600, FontWeight.SemiBold), ui(700, FontWeight.Bold), ui(800, FontWeight.ExtraBold))
/** Арабская каллиграфия (Ruqʿa) для заголовков и украшения. */
val CalligraphyFont = FontFamily(Font(R.font.aref_ruqaa_bold, FontWeight.Bold))
val ArabicFont = FontFamily(Font(R.font.kfgqpc_uthmanic_hafs))

private fun scheme(seed: Color, dark: Boolean) =
    if (dark) darkColorScheme(
        primary = lerp(seed, Color.White, 0.40f),
        onPrimary = Color(0xFF06150C),
        primaryContainer = lerp(seed, Color(0xFF111312), 0.72f),
        onPrimaryContainer = lerp(seed, Color.White, 0.8f),
        secondary = lerp(seed, Color.White, 0.55f),
        secondaryContainer = lerp(seed, Color(0xFF111312), 0.72f), onSecondaryContainer = lerp(seed, Color.White, 0.8f),
        background = Color(0xFF111312),
        surfaceContainer = Color(0xFF1A1C1B), surfaceContainerHigh = Color(0xFF212423), surfaceContainerLow = Color(0xFF151716),
        onBackground = Color(0xFFE6E8E6),
        surface = Color(0xFF181A19),
        onSurface = Color(0xFFE6E8E6),
        surfaceVariant = Color(0xFF232625),
        onSurfaceVariant = Color(0xFFA9AEAB),
        outline = Color(0xFF343837), outlineVariant = Color(0xFF2A2D2C),
    ) else lightColorScheme(
        primary = seed,
        onPrimary = Color.White,
        primaryContainer = lerp(seed, Color.White, 0.88f),
        onPrimaryContainer = lerp(seed, Color.Black, 0.5f),
        secondary = lerp(seed, Color.Black, 0.25f),
        secondaryContainer = lerp(seed, Color.White, 0.88f), onSecondaryContainer = lerp(seed, Color.Black, 0.5f),
        background = Color(0xFFF6F5F1),
        surfaceContainer = Color(0xFFEFEEE9), surfaceContainerHigh = Color(0xFFE9E8E3), surfaceContainerLow = Color(0xFFFAFAF7),
        onBackground = Color(0xFF1B1D1C),
        surface = Color(0xFFFDFDFB),
        onSurface = Color(0xFF1B1D1C),
        surfaceVariant = Color(0xFFEFEEE9),
        onSurfaceVariant = Color(0xFF6A6D6A),
        outline = Color(0xFFE2E0D8), outlineVariant = Color(0xFFEBE9E2),
    )

private val type = Typography().run {
    fun TextStyle.ui() = copy(fontFamily = UiFont)
    copy(
        displayLarge = displayLarge.ui(), displayMedium = displayMedium.ui(), displaySmall = displaySmall.ui(),
        headlineLarge = headlineLarge.ui(), headlineMedium = headlineMedium.ui().copy(fontWeight = FontWeight.Bold),
        headlineSmall = headlineSmall.ui().copy(fontWeight = FontWeight.Bold),
        titleLarge = titleLarge.ui().copy(fontWeight = FontWeight.Bold), titleMedium = titleMedium.ui().copy(fontWeight = FontWeight.Normal),
        titleSmall = titleSmall.ui(), bodyLarge = bodyLarge.ui().copy(fontSize = 16.sp, lineHeight = 26.sp), bodyMedium = bodyMedium.ui().copy(fontSize = 14.sp, lineHeight = 22.sp),
        bodySmall = bodySmall.ui(), labelLarge = labelLarge.ui().copy(fontWeight = FontWeight.SemiBold, letterSpacing = 0.1.sp), labelMedium = labelMedium.ui().copy(fontWeight = FontWeight.Normal), labelSmall = labelSmall.ui().copy(fontWeight = FontWeight.Normal),
    )
}

/** Смена темы или палитры — не рывок, а плавное перетекание цветов. */
@Composable
private fun animatedScheme(t: androidx.compose.material3.ColorScheme): androidx.compose.material3.ColorScheme {
    val spec = androidx.compose.animation.core.tween<Color>(420)
    @Composable fun a(c: Color) = androidx.compose.animation.animateColorAsState(c, spec, label = "scheme").value
    return t.copy(
        primary = a(t.primary), onPrimary = a(t.onPrimary), primaryContainer = a(t.primaryContainer), onPrimaryContainer = a(t.onPrimaryContainer),
        secondary = a(t.secondary), secondaryContainer = a(t.secondaryContainer), onSecondaryContainer = a(t.onSecondaryContainer),
        background = a(t.background), onBackground = a(t.onBackground), surface = a(t.surface), onSurface = a(t.onSurface),
        surfaceVariant = a(t.surfaceVariant), onSurfaceVariant = a(t.onSurfaceVariant), outline = a(t.outline), outlineVariant = a(t.outlineVariant),
        surfaceContainer = a(t.surfaceContainer), surfaceContainerHigh = a(t.surfaceContainerHigh), surfaceContainerLow = a(t.surfaceContainerLow),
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
    val target = scheme(Color(palette.seed), dark)
    val cs = animatedScheme(target)
    // The window itself is painted in the app background, so no white frame shows between screens.
    val view = androidx.compose.ui.platform.LocalView.current
    SideEffect { (view.context as? android.app.Activity)?.window?.setBackgroundDrawable(android.graphics.drawable.ColorDrawable(target.background.toArgb())) }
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
