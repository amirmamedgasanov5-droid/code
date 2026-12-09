package app.nurayat.quran.ui

import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Shapes
import androidx.compose.material3.Typography
import androidx.compose.material3.darkColorScheme
import androidx.compose.material3.lightColorScheme
import androidx.compose.runtime.Composable
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp

private val Light = lightColorScheme(
    primary = Color(0xFF0B6B57), onPrimary = Color.White,
    primaryContainer = Color(0xFFD6EEE5), onPrimaryContainer = Color(0xFF05382D),
    background = Color(0xFFF6F7F5), onBackground = Color(0xFF17201D),
    surface = Color.White, onSurface = Color(0xFF17201D),
    surfaceVariant = Color(0xFFEDF1EE), onSurfaceVariant = Color(0xFF55615C),
    outlineVariant = Color(0xFFDCE3DF), secondaryContainer = Color(0xFFD6EEE5),
    onSecondaryContainer = Color(0xFF05382D), error = Color(0xFFB3261E),
)
private val Dark = darkColorScheme(
    primary = Color(0xFF5FD1B0), onPrimary = Color(0xFF00382B),
    primaryContainer = Color(0xFF12382E), onPrimaryContainer = Color(0xFFBDEBDC),
    background = Color(0xFF0E1311), onBackground = Color(0xFFE3EAE6),
    surface = Color(0xFF151B18), onSurface = Color(0xFFE3EAE6),
    surfaceVariant = Color(0xFF1E2723), onSurfaceVariant = Color(0xFFA7B3AD),
    outlineVariant = Color(0xFF2A3530), secondaryContainer = Color(0xFF12382E),
    onSecondaryContainer = Color(0xFFBDEBDC), error = Color(0xFFF2B8B5),
)

private val Type = Typography(
    headlineMedium = TextStyle(fontFamily = FontFamily.SansSerif, fontWeight = FontWeight.SemiBold, fontSize = 26.sp, lineHeight = 32.sp),
    titleLarge = TextStyle(fontFamily = FontFamily.SansSerif, fontWeight = FontWeight.SemiBold, fontSize = 20.sp),
    titleMedium = TextStyle(fontFamily = FontFamily.SansSerif, fontWeight = FontWeight.Medium, fontSize = 16.sp),
    bodyLarge = TextStyle(fontFamily = FontFamily.SansSerif, fontSize = 16.sp, lineHeight = 24.sp),
    bodyMedium = TextStyle(fontFamily = FontFamily.SansSerif, fontSize = 14.sp, lineHeight = 20.sp),
    labelMedium = TextStyle(fontFamily = FontFamily.SansSerif, fontWeight = FontWeight.Medium, fontSize = 12.sp),
)

private val Round = Shapes(
    small = RoundedCornerShape(10.dp), medium = RoundedCornerShape(16.dp), large = RoundedCornerShape(24.dp),
)

@Composable
fun NurAyatTheme(mode: Int, content: @Composable () -> Unit) {
    val dark = when (mode) { 1 -> false; 2 -> true; else -> isSystemInDarkTheme() }
    MaterialTheme(colorScheme = if (dark) Dark else Light, typography = Type, shapes = Round, content = content)
}
