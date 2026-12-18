package app.sakina.reader.screens

import android.content.Context
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.MaterialTheme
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
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.ui.*

private class Dhikr(val id: String, val ar: String, val name: String, val meaning: String)

private val dhikrs = listOf(
    Dhikr("sub", "سُبْحَانَ اللَّهِ", "Субханаллах", "Пречист Аллах"),
    Dhikr("ham", "الْحَمْدُ لِلَّهِ", "Альхамдулиллях", "Хвала Аллаху"),
    Dhikr("akb", "اللَّهُ أَكْبَرُ", "Аллаху акбар", "Аллах велик"),
    Dhikr("tah", "لَا إِلَهَ إِلَّا اللَّهُ", "Ля иляха илляЛлах", "Нет божества, кроме Аллаха"),
    Dhikr("ist", "أَسْتَغْفِرُ اللَّهَ", "Астагфируллах", "Прошу прощения у Аллаха"),
    Dhikr("sal", "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ", "Салават", "Аллах, благослови Мухаммада"),
)

/** Электронные чётки: счёт зикров, цель, вибрация, сохранение между запусками. */
@OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)
@Composable
fun TasbihScreen(nav: NavController) {
    val ctx = LocalContext.current
    val sp = remember { ctx.getSharedPreferences("tasbih", Context.MODE_PRIVATE) }
    var sel by remember { mutableIntStateOf(sp.getInt("sel", 0).coerceIn(0, dhikrs.size - 1)) }
    var target by remember { mutableIntStateOf(sp.getInt("target", 33)) }
    var vibrate by remember { mutableStateOf(sp.getBoolean("vib", true)) }
    val counts = remember { mutableStateMapOf<String, Int>().also { m -> dhikrs.forEach { m[it.id] = sp.getInt("n_${it.id}", 0) } } }
    var total by remember { mutableIntStateOf(sp.getInt("total", 0)) }
    val d = dhikrs[sel]
    val n = counts[d.id] ?: 0
    val haptic = LocalHapticFeedback.current
    val primary = MaterialTheme.colorScheme.primary
    val dark = androidx.compose.ui.graphics.lerp(primary, Color.Black, 0.5f)
    var pressed by remember { mutableStateOf(false) }
    val sc by androidx.compose.animation.core.animateFloatAsState(if (pressed) 0.95f else 1f, androidx.compose.animation.core.spring(0.5f, 700f), label = "tp")
    fun save() { sp.edit().putInt("sel", sel).putInt("target", target).putBoolean("vib", vibrate).putInt("total", total).also { e -> counts.forEach { (k, v) -> e.putInt("n_$k", v) } }.apply() }
    fun tap() {
        val v = n + 1
        counts[d.id] = v; total++
        if (vibrate) haptic.performHapticFeedback(if (target > 0 && v % target == 0) HapticFeedbackType.LongPress else HapticFeedbackType.TextHandleMove)
        save()
    }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Чётки", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(14.dp)) {
            CalligraphyBanner(d.ar, d.name + "  ·  " + d.meaning)
            androidx.compose.foundation.layout.FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                dhikrs.forEachIndexed { i, x ->
                    val on = i == sel
                    androidx.compose.material3.FilterChip(on, { sel = i; save() }, { Text(x.name, fontWeight = FontWeight.SemiBold) })
                }
            }
            Box(Modifier.size(280.dp).scale(sc), contentAlignment = Alignment.Center) {
                val ringBg = MaterialTheme.colorScheme.outline
                Canvas(Modifier.matchParentSize()) {
                    val w = 12.dp.toPx(); val inset = w / 2
                    drawArc(ringBg, 0f, 360f, false, Offset(inset, inset), Size(size.width - w, size.height - w), style = Stroke(w))
                    val frac = if (target > 0) (n % target).toFloat() / target else 0f
                    val shown = if (target > 0 && n > 0 && n % target == 0) 1f else frac
                    drawArc(GoldDeep, -90f, 360f * shown, false, Offset(inset, inset), Size(size.width - w, size.height - w), style = Stroke(w, cap = StrokeCap.Round))
                }
                Box(
                    Modifier.size(236.dp).clip(CircleShape).background(MaterialTheme.colorScheme.surface)
                        .calligraphyBackdrop(d.ar, 0.10f, 70.sp)
                        .border(1.dp, MaterialTheme.colorScheme.outline, CircleShape)
                        .clickable(remember { MutableInteractionSource() }, null) { tap() },
                    contentAlignment = Alignment.Center,
                ) {
                    LaunchedEffect(n) { pressed = true; kotlinx.coroutines.delay(70); pressed = false }
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        androidx.compose.material3.Text("$n", style = TextStyle(fontSize = 76.sp, fontWeight = FontWeight.ExtraBold, color = MaterialTheme.colorScheme.onSurface, fontFamily = UiFont))
                        if (target > 0) androidx.compose.material3.Text("${n % target} / $target", color = GoldDeep, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                        else androidx.compose.material3.Text("без цели", color = GoldDeep, fontWeight = FontWeight.Bold, fontSize = 14.sp)
                    }
                }
            }
            androidx.compose.material3.Text(
                (if (target > 0 && n > 0 && n % target == 0) "Круг завершён" else "Нажмите на круг"),
                color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.SemiBold, textAlign = TextAlign.Center,
            )
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf(33, 99, 100, 0).forEach { t ->
                    androidx.compose.material3.FilterChip(target == t, { target = t; save() }, { Text(if (t == 0) "Без цели" else "$t") })
                }
            }
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                androidx.compose.material3.OutlinedButton({ if (n > 0) { counts[d.id] = n - 1; total = (total - 1).coerceAtLeast(0); save() } }) { Text("Отменить") }
                androidx.compose.material3.OutlinedButton({ total = (total - n).coerceAtLeast(0); counts[d.id] = 0; save() }) { Text("Сбросить") }
                androidx.compose.material3.FilterChip(vibrate, { vibrate = !vibrate; save() }, { Text("Вибрация") })
            }
            OrnamentDivider(Modifier.padding(horizontal = 30.dp), GoldDeep)
            androidx.compose.material3.Text("Всего за всё время: $total", color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.SemiBold)
        }
    }
}
