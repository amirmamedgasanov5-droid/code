package app.sakina.reader

import androidx.compose.animation.*
import androidx.compose.animation.core.*
import androidx.compose.foundation.Image
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Surface
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import app.sakina.reader.data.Prefs
import app.sakina.reader.ui.Text
import app.sakina.reader.ui.rememberReducedMotion
import kotlinx.coroutines.delay
import kotlin.random.Random

/** Сакин иногда выходит поговорить: раз в несколько минут, не чаще нескольких раз в день. Можно выключить в настройках. */
@Composable
fun SakinOverlay(prefs: Prefs, modifier: Modifier = Modifier) {
    var moment by remember { mutableStateOf<Moment?>(null) }
    var visible by remember { mutableStateOf(false) }
    val reduced = rememberReducedMotion()
    LaunchedEffect(Unit) {
        delay(40_000)                       // не сразу после запуска
        var last: Moment? = null
        while (true) {
            val day = java.util.Calendar.getInstance().get(java.util.Calendar.DAY_OF_YEAR)
            val shown = if (prefs.intOf("sakin_pop_day", -1) == day) prefs.intOf("sakin_pop_cnt", 0) else 0
            if (prefs.intOf("sakin_pop", 1) == 1 && shown < 6) {
                val m = SakinMoments.pick(prefs, Random(System.nanoTime()), last)
                last = m; moment = m; visible = true
                prefs.putInt("sakin_pop_day", day); prefs.putInt("sakin_pop_cnt", shown + 1)
                delay(9_000)
                visible = false
            }
            delay(Random.nextLong(150_000, 420_000))
        }
    }
    Box(modifier.fillMaxSize().padding(start = 12.dp, end = 12.dp, bottom = 96.dp), contentAlignment = Alignment.BottomStart) {
        AnimatedVisibility(visible && moment != null, enter = slideInVertically(tween(320)) { it / 2 } + fadeIn(tween(250)), exit = slideOutVertically(tween(250)) { it / 2 } + fadeOut(tween(200))) {
            val m = moment ?: return@AnimatedVisibility
            val inf = rememberInfiniteTransition(label = "sakin")
            val t by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(1100, easing = LinearEasing), RepeatMode.Reverse), label = "t")
            val bob = if (reduced) 0f else when (m.anim) { 'B', 'H' -> -t * 12f; 'F' -> -t * 6f; else -> 0f }
            val rot = if (reduced) 0f else when (m.anim) { 'W' -> (t - 0.5f) * 14f; 'H' -> (t - 0.5f) * 6f; else -> 0f }
            val sc = if (reduced) 1f else if (m.anim == 'P') 1f + t * 0.08f else 1f
            Row(verticalAlignment = Alignment.Bottom) {
                Box(Modifier.size(84.dp)) {
                    Image(painterResource(SakinArt.faceRes(m)), null, Modifier.size(68.dp).align(Alignment.BottomStart).graphicsLayer { translationY = bob.dp.toPx(); scaleX = sc; scaleY = sc; rotationZ = rot })
                    Image(painterResource(SakinArt.propRes(m)), null, Modifier.size(34.dp).align(Alignment.TopEnd).graphicsLayer { translationY = -bob.dp.toPx() / 2; rotationZ = -rot })
                }
                Surface(Modifier.padding(start = 4.dp, bottom = 10.dp).clickable { visible = false }, shape = RoundedCornerShape(topStart = 20.dp, topEnd = 20.dp, bottomEnd = 20.dp, bottomStart = 4.dp), color = MaterialTheme.colorScheme.surface, shadowElevation = 8.dp) {
                    Text(SakinMoments.text(m, prefs), Modifier.padding(horizontal = 14.dp, vertical = 10.dp).widthIn(max = 240.dp), style = MaterialTheme.typography.bodyMedium)
                }
            }
        }
    }
}
