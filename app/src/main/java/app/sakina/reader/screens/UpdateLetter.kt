package app.sakina.reader.screens

import android.content.Context
import androidx.compose.animation.core.*
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.Dialog
import androidx.compose.ui.window.DialogProperties
import app.sakina.reader.ui.*

/** Письмо-поздравление с обновлением: один раз на версию, обращение по имени. */
@Composable
fun UpdateLetter(version: String, inline: Boolean = false) {
    val ctx = LocalContext.current
    val sp = remember { ctx.getSharedPreferences("sakina_letter", Context.MODE_PRIVATE) }
    var show by remember { mutableStateOf(sp.getString("seen", "") != version) }
    var name by remember { mutableStateOf(sp.getString("name", "") ?: "") }
    var typed by remember { mutableStateOf(name) }
    if (!show) return
    fun close() { sp.edit().putString("seen", version).apply(); show = false }
    val wrap: @Composable (@Composable () -> Unit) -> Unit = { c -> if (inline) c() else Dialog(onDismissRequest = { close() }, properties = DialogProperties(usePlatformDefaultWidth = false, dismissOnClickOutside = false)) { c() } }
    wrap {
        val a = remember { Animatable(0f) }
        LaunchedEffect(Unit) { a.animateTo(1f, spring(0.75f, 160f)) }
        val paper = Color(0xFFFBF5E6)
        val ink = Color(0xFF2E2A1F)
        val green = Color(0xFF3B3326)
        Column(
            Modifier.padding(14.dp).graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationY = (1 - a.value) * 120f; rotationZ = (1 - a.value) * -3f }
                .clip(RoundedCornerShape(24.dp)).background(paper).calligraphyBackdrop("سَكِينَة", 0.07f, 150.sp, tint = Color(0xFF3B3326)).border(1.dp, GoldDeep.copy(alpha = 0.5f), RoundedCornerShape(24.dp)),
        ) {
            Box(Modifier.fillMaxWidth().padding(top = 22.dp, bottom = 6.dp), contentAlignment = Alignment.Center) {
                androidx.compose.material3.Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", style = TextStyle(fontFamily = RuqaaFont, fontWeight = FontWeight.Bold, fontSize = 32.sp, color = ink, textAlign = TextAlign.Center, lineHeight = 54.sp))
            }
            Column(Modifier.weight(1f, fill = false).verticalScroll(rememberScrollState()).padding(horizontal = 22.dp, vertical = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                if (name.isBlank()) {
                    androidx.compose.material3.Text(tr("Как вас зовут?"), color = ink, fontWeight = FontWeight.Bold, fontSize = 18.sp)
                    androidx.compose.material3.Text(tr("Чтобы письмо было лично для вас."), color = ink.copy(alpha = 0.75f), fontSize = 14.sp)
                    OutlinedTextField(typed, { typed = it.take(30) }, Modifier.fillMaxWidth(), singleLine = true, label = { androidx.compose.material3.Text(tr("Имя")) })
                    Button({ name = typed.trim(); sp.edit().putString("name", name).apply() }, Modifier.fillMaxWidth(), enabled = typed.isNotBlank(), colors = ButtonDefaults.buttonColors(containerColor = green)) { androidx.compose.material3.Text(tr("Открыть письмо")) }
                    TextButton({ name = tr("друг"); }, Modifier.fillMaxWidth()) { androidx.compose.material3.Text(tr("Без имени"), color = green) }
                } else {
                    val hand = TextStyle(fontFamily = FontFamily.Serif, color = ink, fontSize = 16.sp, lineHeight = 25.sp, fontWeight = FontWeight.Medium)
                    androidx.compose.material3.Text(if (name == tr("друг")) tr("Ас-саляму ‘алейкум!") else "$name, " + tr("ас-саляму ‘алейкум!"), style = hand.copy(fontSize = 21.sp, fontWeight = FontWeight.Bold, color = green))
                    OrnamentDivider(Modifier.padding(vertical = 2.dp), GoldDeep)
                    listOf(
                        "Мы обновили «Сакину» и хотим, чтобы вам было в ней спокойно и красиво.",
                        "Теперь шрифт плотнее и читается легко. В тафсире важное выделено жирным, а ссылки на аяты окрашены. Появились арабская каллиграфия, новые цветовые темы и чётки со счётчиком.",
                        "Выбирайте язык и учитесь в своём ритме: арабский, Коран, акида и фикх по шагам.",
                        "Пусть это приложение помогает вам читать, понимать и помнить. Тексты в приложении написаны без проверки знающим человеком, поэтому сверяйтесь со своим учителем.",
                    ).forEach { androidx.compose.material3.Text(tr(it), style = hand) }
                    Spacer(Modifier.height(4.dp))
                    androidx.compose.material3.Text("جَزَاكُمُ اللَّهُ خَيْرًا", style = TextStyle(fontFamily = RuqaaFont, fontWeight = FontWeight.Bold, fontSize = 26.sp, color = GoldDeep, textAlign = TextAlign.Center, lineHeight = 44.sp), modifier = Modifier.fillMaxWidth())
                    androidx.compose.material3.Text(tr("С уважением, команда «Сакины»"), style = hand.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic), modifier = Modifier.fillMaxWidth(), textAlign = TextAlign.End)
                    Button({ close() }, Modifier.fillMaxWidth().padding(top = 6.dp), colors = ButtonDefaults.buttonColors(containerColor = green)) { androidx.compose.material3.Text(tr("Спасибо, начнём")) }
                }
            }
        }
    }
}
