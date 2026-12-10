package app.sakina.reader.ui

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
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
val ArabicFont = FontFamily(Font(R.font.amiri_quran))

private fun scheme(seed: Color, dark: Boolean) =
    if (dark) darkColorScheme(
        primary = lerp(seed, Color.White, 0.45f),
        onPrimary = Color(0xFF06150C),
        primaryContainer = lerp(seed, Color.Black, 0.45f),
        onPrimaryContainer = lerp(seed, Color.White, 0.8f),
        secondary = lerp(seed, Color.White, 0.6f),
        background = Color(0xFF0F1512),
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
        background = Color(0xFFF7F9F7),
        onBackground = Color(0xFF16201A),
        surface = Color.White,
        onSurface = Color(0xFF16201A),
        surfaceVariant = Color(0xFFE8EEE9),
        onSurfaceVariant = Color(0xFF58665D),
        outline = Color(0xFFE3E9E4),
    )

private val type = Typography().run {
    fun TextStyle.ui() = copy(fontFamily = UiFont)
    copy(
        displayLarge = displayLarge.ui(), displayMedium = displayMedium.ui(), displaySmall = displaySmall.ui(),
        headlineLarge = headlineLarge.ui(), headlineMedium = headlineMedium.ui().copy(fontWeight = FontWeight.Bold),
        headlineSmall = headlineSmall.ui().copy(fontWeight = FontWeight.Bold),
        titleLarge = titleLarge.ui().copy(fontWeight = FontWeight.Bold), titleMedium = titleMedium.ui().copy(fontWeight = FontWeight.SemiBold),
        titleSmall = titleSmall.ui(), bodyLarge = bodyLarge.ui().copy(lineHeight = 26.sp), bodyMedium = bodyMedium.ui().copy(lineHeight = 22.sp),
        bodySmall = bodySmall.ui(), labelLarge = labelLarge.ui(), labelMedium = labelMedium.ui(), labelSmall = labelSmall.ui(),
    )
}

@Composable
fun SakinaTheme(mode: ThemeMode, palette: Palette, content: @Composable () -> Unit) {
    val dark = when (mode) {
        ThemeMode.System -> isSystemInDarkTheme()
        ThemeMode.Light -> false
        ThemeMode.Dark -> true
    }
    MaterialTheme(
        colorScheme = scheme(Color(palette.seed), dark),
        typography = type,
        shapes = Shapes(
            small = RoundedCornerShape(10.dp), medium = RoundedCornerShape(16.dp), large = RoundedCornerShape(24.dp),
        ),
        content = content,
    )
}

/** Solid brand colour of top bars and the side rail, readable in light and dark themes. */
@Composable
fun barColor(): Color = if (MaterialTheme.colorScheme.background.red < 0.3f) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.primary
