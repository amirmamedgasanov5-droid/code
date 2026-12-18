package app.sakina.reader.screens

import android.view.HapticFeedbackConstants
import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.Spring
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.animation.core.spring
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalView
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import androidx.compose.runtime.saveable.rememberSaveable
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text

private class Dhikr(val id: String, val ru: String, val ar: String, val target: Int)

private val dhikrs = listOf(
    Dhikr("sub", "Субханаллах", "سُبْحَانَ اللَّهِ", 33),
    Dhikr("ham", "Альхамдулиллах", "الْحَمْدُ لِلَّهِ", 33),
    Dhikr("akb", "Аллаху акбар", "اللَّهُ أَكْبَرُ", 34),
    Dhikr("tah", "Ля иляха илля-Ллах", "لَا إِلَهَ إِلَّا اللَّهُ", 100),
    Dhikr("ast", "Астагфируллах", "أَسْتَغْفِرُ اللَّهَ", 100),
    Dhikr("sal", "Салават", "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ", 100),
)

@OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)
/** Электронные чётки: золотое кольцо, нажатие по кругу, виброотклик, счёт запоминается по каждому зикру. */
@Composable
fun TasbihScreen(nav: NavController) {
    val ctx = LocalContext.current
    val view = LocalView.current
    val sp = remember { ctx.getSharedPreferences("sakina_tasbih", 0) }
    var cur by rememberSaveable { mutableStateOf(sp.getString("cur", "sub") ?: "sub") }
    val d = dhikrs.first { it.id == cur }
    var count by remember(cur) { mutableIntStateOf(sp.getInt("c_$cur", 0)) }
    var rounds by remember(cur) { mutableIntStateOf(sp.getInt("r_$cur", 0)) }
    var target by remember(cur) { mutableIntStateOf(sp.getInt("t_$cur", d.target)) }
    val gold = MaterialTheme.colorScheme.primary
    val progress by animateFloatAsState(count.toFloat() / target, spring(stiffness = Spring.StiffnessMediumLow), label = "tasbihRing")
    val pulse = remember { Animatable(1f) }
    var tick by remember { mutableIntStateOf(0) }
    LaunchedEffect(tick) { if (tick > 0) { pulse.snapTo(0.955f); pulse.animateTo(1f, spring(dampingRatio = 0.45f, stiffness = 520f)) } }
    fun save() { sp.edit().putString("cur", cur).putInt("c_$cur", count).putInt("r_$cur", rounds).putInt("t_$cur", target).apply() }
    fun hit() {
        count++; tick++
        if (count >= target) { count = 0; rounds++; view.performHapticFeedback(HapticFeedbackConstants.LONG_PRESS) } else view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
        save()
    }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Чётки", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(16.dp)) {
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                dhikrs.forEach { x -> Pill(x.ru, x.id == cur) { save(); cur = x.id; sp.edit().putString("cur", x.id).apply() } }
            }
            Text(d.ar, style = MaterialTheme.typography.displaySmall.copy(fontFamily = CalligraphyFont, fontWeight = FontWeight.Bold, lineHeight = 56.sp), color = gold, textAlign = TextAlign.Center)
            Box(Modifier.size(280.dp).scale(pulse.value).clip(CircleShape).clickable(remember { MutableInteractionSource() }, null) { hit() }, contentAlignment = Alignment.Center) {
                val track = MaterialTheme.colorScheme.outline
                val goldHi = androidx.compose.ui.graphics.lerp(gold, Color.White, 0.35f)
                Canvas(Modifier.fillMaxSize()) {
                    val w = 16.dp.toPx(); val r = size.minDimension / 2 - w
                    drawCircle(track, r, style = Stroke(w))
                    drawArc(Brush.sweepGradient(listOf(gold, goldHi, gold)), -90f, 360f * progress.coerceIn(0f, 1f), false, topLeft = Offset(w, w), size = Size(size.width - 2 * w, size.height - 2 * w), style = Stroke(w, cap = StrokeCap.Round))
                    // бусины по кругу: пройденные — золотые
                    val n = minOf(target, 33); val filled = (count.toFloat() / target * n).toInt()
                    for (i in 0 until n) {
                        val a = Math.toRadians(-90.0 + 360.0 * i / n)
                        val c = Offset(center.x + (r - w - 10.dp.toPx()) * Math.cos(a).toFloat(), center.y + (r - w - 10.dp.toPx()) * Math.sin(a).toFloat())
                        drawCircle(if (i < filled) gold else track, 3.5.dp.toPx(), c)
                    }
                }
                Column(horizontalAlignment = Alignment.CenterHorizontally) {
                    Text("$count", style = MaterialTheme.typography.displayLarge.copy(fontWeight = FontWeight.ExtraBold, fontSize = 76.sp), color = MaterialTheme.colorScheme.onSurface)
                    Text("/ $target", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.titleMedium)
                }
            }
            Text("Нажимайте на круг", color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                SCard(Modifier.weight(1f)) { Text("Кругов", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelMedium); Text("$rounds", style = MaterialTheme.typography.headlineSmall, color = gold) }
                SCard(Modifier.weight(1f)) { Text("Всего", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelMedium); Text("${rounds * target + count}", style = MaterialTheme.typography.headlineSmall, color = gold) }
            }
            Text("Цель круга", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelMedium)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf(33, 34, 99, 100, 1000).forEach { t -> Pill("$t", t == target) { target = t; if (count >= t) count = 0; save() } }
            }
            OutlinedButton({ count = 0; rounds = 0; save() }) { Icon(Icons.Rounded.Refresh, null); Spacer(Modifier.width(8.dp)); Text("Сбросить") }
            Spacer(Modifier.height(24.dp))
        }
    }
}
