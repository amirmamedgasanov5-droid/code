package app.sakina.reader.learn

import androidx.compose.animation.core.*
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.rounded.Bolt
import androidx.compose.material.icons.rounded.EmojiEvents
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.delay

@Composable
private fun PopIn(delayMs: Int, modifier: Modifier = Modifier, content: @Composable () -> Unit) {
    val a = remember { Animatable(0f) }
    LaunchedEffect(Unit) { delay(delayMs.toLong()); a.animateTo(1f, spring(dampingRatio = 0.55f, stiffness = 260f)) }
    Box(modifier.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); scaleX = 0.6f + 0.4f * a.value; scaleY = 0.6f + 0.4f * a.value; translationY = (1 - a.value) * 60f }) { content() }
}

@Composable
private fun StatCard(title: String, color: Color, modifier: Modifier = Modifier, body: @Composable () -> Unit) {
    val c = lc()
    Column(modifier.clip(RoundedCornerShape(18.dp)).border(BorderStroke(2.dp, color), RoundedCornerShape(18.dp)).background(c.card)) {
        Box(Modifier.fillMaxWidth().background(color).padding(vertical = 4.dp), contentAlignment = Alignment.Center) { Text(title, color = Color.White, fontWeight = FontWeight.ExtraBold, fontSize = 11.sp, letterSpacing = 1.sp) }
        Box(Modifier.fillMaxWidth().padding(vertical = 14.dp), contentAlignment = Alignment.Center) { body() }
    }
}

@Composable
fun LessonComplete(r: LessonResult, def: LessonDef?, onClose: () -> Unit) {
    val c = lc()
    var boom by remember { mutableIntStateOf(0) }
    var jump by remember { mutableIntStateOf(0) }
    LaunchedEffect(Unit) { delay(250); boom = 1; jump = 1; delay(700); jump = 2 }
    Box(Modifier.fillMaxSize().background(Brush.verticalGradient(listOf(c.bgTop, c.bg))).statusBarsPadding().navigationBarsPadding()) {
        Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 20.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Spacer(Modifier.height(28.dp))
            Sakin(170.dp, jump = jump)
            Spacer(Modifier.height(8.dp))
            PopIn(200) { Text(if (r.perfect) "Урок без ошибок!" else "Урок пройден!", color = c.gold, fontSize = 30.sp, fontWeight = FontWeight.ExtraBold, textAlign = TextAlign.Center) }
            PopIn(320) { Text(def?.title ?: "Повторение завершено", color = c.sub, fontSize = 16.sp, modifier = Modifier.padding(top = 4.dp)) }
            Spacer(Modifier.height(22.dp))
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                PopIn(450, Modifier.weight(1f)) { StatCard("ПОЛУЧЕНО XP", c.gold) { Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) { androidx.compose.material3.Icon(androidx.compose.material.icons.Icons.Rounded.Bolt, null, tint = c.gold, modifier = Modifier.size(24.dp)); CountUp(r.xp, color = c.goldDark, size = 26) } } }
                PopIn(600, Modifier.weight(1f)) { StatCard("ТОЧНОСТЬ", c.green) { CountUp(r.accuracy, color = c.greenDark, size = 26, suffix = "%") } }
                PopIn(750, Modifier.weight(1f)) { StatCard("КРИСТАЛЛЫ", Color(0xFF1FA7C9)) { Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(6.dp)) { Gem(24.dp); CountUp(r.gems, color = Color(0xFF168BA8), size = 26) } } }
            }
            if (r.streakExtended) {
                Spacer(Modifier.height(14.dp))
                PopIn(900, Modifier.fillMaxWidth()) {
                    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(Brush.horizontalGradient(listOf(Color(0xFFFF8A3D), Color(0xFFFFB02E)))).padding(16.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                        Flame(54.dp)
                        Column { Text("Серия: ${r.streak} дн.!", color = Color.White, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold); Text("Приходите завтра, чтобы не прервать серию.", color = Color.White.copy(alpha = 0.92f), fontSize = 13.sp) }
                    }
                }
            }
            if (r.goalReached) {
                Spacer(Modifier.height(12.dp))
                PopIn(1000, Modifier.fillMaxWidth()) {
                    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(c.green.copy(alpha = 0.15f)).border(2.dp, c.green, RoundedCornerShape(20.dp)).padding(16.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        androidx.compose.material3.Icon(androidx.compose.material.icons.Icons.Rounded.EmojiEvents, null, tint = c.gold, modifier = Modifier.size(34.dp))
                        Column { Text("Цель дня выполнена", color = c.greenDark, fontSize = 18.sp, fontWeight = FontWeight.ExtraBold); Text("+10 бонусных кристаллов", color = c.sub, fontSize = 13.sp) }
                    }
                }
            }
            r.badges.forEachIndexed { idx, b ->
                Spacer(Modifier.height(12.dp))
                PopIn(1100 + idx * 150, Modifier.fillMaxWidth()) {
                    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(c.gold.copy(alpha = 0.16f)).border(2.dp, c.gold, RoundedCornerShape(20.dp)).padding(14.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        BadgeDisc(b.glyph, true, 48.dp)
                        Column { Text("Новая награда: ${b.title}", color = c.goldDark, fontSize = 16.sp, fontWeight = FontWeight.ExtraBold); Text(b.desc, color = c.sub, fontSize = 13.sp) }
                    }
                }
            }
            Spacer(Modifier.height(24.dp))
        }
        Box(Modifier.align(Alignment.BottomCenter).fillMaxWidth().padding(20.dp)) { Chunky("ДАЛЬШЕ", onClose, Modifier.fillMaxWidth(), c.green, c.greenDark) }
        Confetti(boom, Modifier.fillMaxSize())
    }
}

@Composable
fun BadgeDisc(glyph: String, on: Boolean, size: Dp) {
    val c = lc()
    Box(
        Modifier.size(size).clip(androidx.compose.foundation.shape.CircleShape).background(if (on) Brush.linearGradient(listOf(Color(0xFFFFD86B), c.gold)) else Brush.linearGradient(listOf(c.locked, c.lockedDark))),
        contentAlignment = Alignment.Center,
    ) { Text(glyph, color = if (on) Color.White else c.sub, fontWeight = FontWeight.ExtraBold, fontSize = (size.value * 0.4f).sp, fontFamily = app.sakina.reader.ui.ArabicFont) }
}
