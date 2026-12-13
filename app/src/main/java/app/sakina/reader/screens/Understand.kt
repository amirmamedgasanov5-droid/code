@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class, androidx.compose.material3.ExperimentalMaterial3Api::class)

package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.Quran
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text

private val GOLD = Color(0xFFB88A1E)
private val SHAF = Color(0xFFB88A1E)
private val HAN = Color(0xFF0E4A3A)

@Composable
private fun SchoolTag(s: String) {
    if (s.isEmpty()) return
    Box(Modifier.size(22.dp).clip(RoundedCornerShape(6.dp)).background(if (s == "Ш") SHAF else HAN), contentAlignment = Alignment.Center) { Text(s, color = Color.White, fontWeight = FontWeight.Bold, style = MaterialTheme.typography.labelMedium) }
}

@Composable
private fun Rtl(content: @Composable () -> Unit) = CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl, content = content)

@Composable
private fun ArabicBig(t: String, size: Int = 28) = Rtl { Text(t, Modifier.fillMaxWidth(), style = TextStyle(fontFamily = ArabicFont, fontSize = size.sp, lineHeight = (size * 1.8f).sp, color = MaterialTheme.colorScheme.onSurface)) }

@Composable
fun UnderstandListScreen(c: AppContainer, nav: NavController) {
    val done = LearnStore.done
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Понимай свой намаз", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            SCard {
                Text("Пословный разбор всего, что звучит в намазе — от первого такбира до зикров после салама", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                Spacer(Modifier.height(6.dp))
                Text("13 уроков · шафиитский и ханафитский варианты · упражнения с ответами · трекер на 30 дней. Один урок — 15–20 минут: прочитайте вслух, пройдите таблицу «Пословно», разберите языковую заметку и сделайте упражнения.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(8.dp))
                Row(horizontalArrangement = Arrangement.spacedBy(12.dp), verticalAlignment = Alignment.CenterVertically) { SchoolTag("Ш"); Text("шафиитский", style = MaterialTheme.typography.labelMedium); SchoolTag("Х"); Text("ханафитский", style = MaterialTheme.typography.labelMedium) }
                Spacer(Modifier.height(6.dp))
                Text("Тексты Корана — по мусхафу Медины; формулы намаза — по сборникам хадисов, источник указан в каждом блоке. Различия мазхабов в кратких заметках не заменяют уроков фикха: детали уточняйте у своего учителя.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            val ok = understandLessons.count { "u:${it.n}" in done }
            LinearProgressIndicator(progress = { ok / understandLessons.size.toFloat() }, Modifier.fillMaxWidth())
            Text("Пройдено $ok из ${understandLessons.size}", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            var stage = ""
            understandLessons.forEach { l ->
                if (l.stage != stage) { stage = l.stage; SectionLabel(stage) }
                SCard(onClick = { nav.navigate("understand/${l.n}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("%02d".format(l.n), style = MaterialTheme.typography.headlineSmall, color = GOLD, fontWeight = FontWeight.Bold, modifier = Modifier.width(44.dp))
                        Column(Modifier.weight(1f)) { Text(l.title, fontWeight = FontWeight.SemiBold); Text(l.stage, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                        if ("u:${l.n}" in done) Icon(Icons.Rounded.CheckCircle, null, tint = MaterialTheme.colorScheme.primary) else Icon(Icons.Rounded.ChevronRight, null)
                    }
                }
            }
            SectionLabel("Приложения")
            SCard(onClick = { nav.navigate("understand/roots") }) { Row(verticalAlignment = Alignment.CenterVertically) { Icon(Icons.Rounded.Spa, null, tint = GOLD); Column(Modifier.padding(start = 12.dp).weight(1f)) { Text("Корни намаза — шпаргалка", fontWeight = FontWeight.SemiBold); Text("16 корней — почти весь словарь намаза", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }; Icon(Icons.Rounded.ChevronRight, null) } }
            SCard(onClick = { nav.navigate("understand/tracker") }) { Row(verticalAlignment = Alignment.CenterVertically) { Icon(Icons.Rounded.EventAvailable, null, tint = GOLD); Column(Modifier.padding(start = 12.dp).weight(1f)) { Text("Трекер: 30 дней с пониманием", fontWeight = FontWeight.SemiBold); Text("Отмечайте намаз, в котором осознанно поняли хотя бы одну фразу", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }; Icon(Icons.Rounded.ChevronRight, null) } }
            Text("Структура курса и учебный материал основаны на присланной автором приложения тетради; пояснения и упражнения изложены заново. Нужна проверка знающим.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}

@Composable
private fun WordTable(rows: List<Pair<String, String>>) {
    Column(Modifier.fillMaxWidth()) {
        Text("ПОСЛОВНО", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold)
        HorizontalDivider(Modifier.padding(vertical = 4.dp), color = MaterialTheme.colorScheme.primary)
        rows.forEach { (a, b) ->
            Row(Modifier.fillMaxWidth().padding(vertical = 5.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(b, Modifier.weight(1f).padding(end = 12.dp), style = MaterialTheme.typography.bodyMedium)
                Rtl { Text(a, Modifier.weight(1f), style = TextStyle(fontFamily = ArabicFont, fontSize = 24.sp, lineHeight = 40.sp, color = MaterialTheme.colorScheme.onSurface)) }
            }
            HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant.copy(alpha = 0.5f))
        }
    }
}

@Composable
private fun BlockView(b: UBlock) {
    SCard {
        Row(verticalAlignment = Alignment.CenterVertically) { SchoolTag(b.school); if (b.school.isNotEmpty()) Spacer(Modifier.width(8.dp)); Text(b.label.uppercase(), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant, fontWeight = FontWeight.Bold) }
        Spacer(Modifier.height(8.dp))
        val q = b.quran
        val rows: List<Pair<String, String>>
        if (q != null) {
            val rr = ArrayList<Pair<String, String>>()
            for ((k, aya) in (q.from..q.to).withIndex()) {
                val w = Quran.words(q.sura, aya, false)
                val g = q.glosses.getOrNull(k).orEmpty()
                val m = if (g.size == w.size) g else Quran.wordMeanings(q.sura, aya)
                ArabicBig(w.joinToString(" ") + "", 30)
                w.forEachIndexed { i, x -> rr += x to m.getOrElse(i) { "" } }
            }
            rows = rr
        } else {
            if (b.ar.isNotEmpty()) ArabicBig(b.ar, 28)
            rows = b.rows
        }
        if (rows.isNotEmpty()) { Spacer(Modifier.height(10.dp)); WordTable(rows) }
        Spacer(Modifier.height(10.dp))
        Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(8.dp)).background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.45f)).padding(12.dp)) {
            Column { Text("СМЫСЛ", style = MaterialTheme.typography.labelSmall, color = GOLD, fontWeight = FontWeight.Bold); Text(b.meaning, fontWeight = FontWeight.Medium) }
        }
        if (b.source.isNotEmpty()) { Spacer(Modifier.height(6.dp)); Text("Источник: ${b.source}", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant) }
    }
}

@Composable
fun UnderstandLessonScreen(c: AppContainer, nav: NavController, n: Int) {
    val l = understandLessons.firstOrNull { it.n == n } ?: return
    val done = "u:$n" in LearnStore.done
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Урок %02d".format(n), onBack = { nav.popBackStack() }) }) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth > 900.dp
            Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp).widthIn(max = 860.dp).align(if (wide) Alignment.TopCenter else Alignment.TopStart), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Text(l.stage.uppercase(), style = MaterialTheme.typography.labelMedium, color = GOLD, fontWeight = FontWeight.Bold)
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text(l.title, Modifier.weight(1f), style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold)
                    Text(l.ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 24.sp, color = GOLD))
                }
                Text(l.intro, style = MaterialTheme.typography.bodyLarge)
                l.blocks.forEach { BlockView(it) }
                l.hadith?.let { h ->
                    SCard { ArabicBig(h.ar, 24); Spacer(Modifier.height(6.dp)); Text(h.ru, style = MaterialTheme.typography.bodyMedium.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic)); Text(h.src.uppercase(), style = MaterialTheme.typography.labelSmall, color = GOLD, fontWeight = FontWeight.Bold) }
                }
                if (l.lang.isNotEmpty()) SCard { Text("ЯЗЫКОВАЯ ЗАМЕТКА", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold); Spacer(Modifier.height(4.dp)); Text(l.lang) }
                if (l.schools.isNotEmpty()) SCard { Row(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalAlignment = Alignment.CenterVertically) { SchoolTag("Ш"); SchoolTag("Х"); Text("РАЗЛИЧИЯ МАЗХАБОВ", style = MaterialTheme.typography.labelMedium, color = GOLD, fontWeight = FontWeight.Bold) }; Spacer(Modifier.height(4.dp)); Text(l.schools) }
                Text("Упражнения", style = MaterialTheme.typography.titleLarge, fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 8.dp))
                l.exercises.forEachIndexed { i, (q, a) ->
                    var show by rememberSaveable(n, i) { mutableStateOf(false) }
                    SCard {
                        Row { Box(Modifier.size(26.dp).border(1.dp, GOLD, CircleShape), contentAlignment = Alignment.Center) { Text("${i + 1}", color = GOLD, style = MaterialTheme.typography.labelMedium) }; Spacer(Modifier.width(10.dp)); Text(q, Modifier.weight(1f)) }
                        TextButton({ show = !show }, contentPadding = PaddingValues(0.dp)) { Text(if (show) "Скрыть ответ" else "Показать ответ") }
                        if (show) Text(a, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Medium)
                    }
                }
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    if (n > 1) FilledTonalButton({ nav.navigate("understand/${n - 1}") { popUpTo("understand") } }, Modifier.weight(1f)) { Text("Назад") }
                    Button({ LearnStore.set("u:$n", true); if (n < understandLessons.size) nav.navigate("understand/${n + 1}") { popUpTo("understand") } else nav.popBackStack() }, Modifier.weight(1.5f)) { Text(if (done) "Дальше" else if (n < understandLessons.size) "Пройдено · дальше" else "Завершить курс") }
                }
                Spacer(Modifier.height(16.dp))
            }
        }
    }
}

@Composable
fun UnderstandRootsScreen(c: AppContainer, nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Корни намаза", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Text("Шестнадцать корней — и почти весь словарь намаза. Выучив корень, вы узнаете слово в любой форме.", style = MaterialTheme.typography.bodyMedium)
            understandRoots.forEach { r ->
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(r.root, Modifier.width(110.dp), style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, color = GOLD))
                        Column(Modifier.weight(1f)) { Text(r.meaning, fontWeight = FontWeight.SemiBold); Text("уроки: ${r.lessons}", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                    }
                    Spacer(Modifier.height(4.dp))
                    ArabicBig(r.words, 22)
                }
            }
        }
    }
}

@Composable
fun UnderstandTrackerScreen(c: AppContainer, nav: NavController) {
    val prayers = listOf("Фаджр", "Зухр", "Аср", "Магриб", "Иша")
    var tick by remember { mutableIntStateOf(0) }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("30 дней с пониманием", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            Text("Отмечайте намаз, в котором вы осознанно понимали хотя бы одну фразу. Справа запишите фразу дня.", style = MaterialTheme.typography.bodyMedium)
            val total = remember(tick) { (1..30).sumOf { Integer.bitCount(c.prefs.intOf("utrk_$it", 0)) } }
            Text("Отмечено: $total из 150", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
            LinearProgressIndicator(progress = { total / 150f }, Modifier.fillMaxWidth())
            (1..30).forEach { d ->
                val mask = remember(tick) { c.prefs.intOf("utrk_$d", 0) }
                var phrase by remember(d) { mutableStateOf(c.prefs.strOf("utrkp_$d", "")) }
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("$d", Modifier.width(34.dp), color = GOLD, fontWeight = FontWeight.Bold, style = MaterialTheme.typography.titleMedium)
                        prayers.forEachIndexed { i, p ->
                            val on = mask and (1 shl i) != 0
                            Box(Modifier.padding(end = 6.dp).size(34.dp).clip(CircleShape).background(if (on) MaterialTheme.colorScheme.primary else Color.Transparent).border(1.5.dp, if (on) MaterialTheme.colorScheme.primary else GOLD, CircleShape).clickable { c.prefs.putInt("utrk_$d", mask xor (1 shl i)); tick++ }, contentAlignment = Alignment.Center) { Text(p.take(1), color = if (on) Color.White else GOLD, style = MaterialTheme.typography.labelMedium) }
                        }
                    }
                    OutlinedTextField(phrase, { phrase = it; c.prefs.putStr("utrkp_$d", it) }, Modifier.fillMaxWidth().padding(top = 6.dp), placeholder = { Text("Фраза дня") }, singleLine = true)
                }
            }
            Text("Буквы на кружках: Ф — Фаджр, З — Зухр, А — Аср, М — Магриб, И — Иша.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
