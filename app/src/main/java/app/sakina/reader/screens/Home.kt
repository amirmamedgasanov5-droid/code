package app.sakina.reader.screens

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.geometry.CornerRadius
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.platform.LocalContext
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import java.util.Calendar

private data class Tab(val title: String, val icon: ImageVector)

private val tabs = listOf(
    Tab("Сегодня", Icons.Rounded.Today),
    Tab("Коран", Icons.Rounded.MenuBook),
    Tab("Азкары", Icons.Rounded.WbSunny),
    Tab("Знания", Icons.Rounded.AutoStories),
)

@Composable
fun HomeScreen(c: AppContainer, nav: NavController) {
    var tab by rememberSaveable { mutableIntStateOf(0) }
    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar(
                title = tabs[tab].title,
                actions = {
                    IconButton({ nav.navigate("search") }) { Icon(Icons.Rounded.Search, "Поиск") }
                    IconButton({ nav.navigate("bookmarks") }) { Icon(Icons.Rounded.BookmarkBorder, "Закладки") }
                    IconButton({ nav.navigate("settings") }) { Icon(Icons.Rounded.Tune, "Настройки") }
                },
            )
        },
        bottomBar = {
            NavigationBar(containerColor = MaterialTheme.colorScheme.surface) {
                tabs.forEachIndexed { i, t ->
                    NavigationBarItem(selected = tab == i, onClick = { tab = i }, icon = { Icon(t.icon, t.title) }, label = { Text(t.title) })
                }
            }
        },
    ) { pad ->
        Box(Modifier.padding(pad)) {
            when (tab) {
                0 -> TodayTab(c, nav)
                1 -> QuranTab(c, nav)
                2 -> AzkarTab(nav)
                else -> KnowledgeTab(nav)
            }
        }
    }
}

// ---------------------------------------------------------------------------------------------
// Today
// ---------------------------------------------------------------------------------------------

@Composable
private fun TodayTab(c: AppContainer, nav: NavController) {
    val prefs = c.prefs
    val ctx = LocalContext.current
    val day = remember { Calendar.getInstance().get(Calendar.DAY_OF_YEAR) + Calendar.getInstance().get(Calendar.YEAR) * 400 }
    val verse = remember { Quran.byGlobalIndex(day * 37) }
    val link = MaterialTheme.colorScheme.primary
    val minutes = (prefs.secondsOn(0) / 60).toInt()
    LazyColumn(Modifier.fillMaxSize().padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(14.dp), contentPadding = PaddingValues(bottom = 24.dp)) {
        item {
            Card {
                Text("Чтение сегодня", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Row(verticalAlignment = Alignment.Bottom) {
                    Text("$minutes", fontSize = 52.sp, fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.primary)
                    Text(" мин из ${prefs.goalMinutes}", Modifier.padding(bottom = 10.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
                LinearProgressIndicator(
                    progress = { (prefs.secondsOn(0) / (prefs.goalMinutes * 60f)).coerceIn(0f, 1f) },
                    Modifier.fillMaxWidth().height(8.dp), trackColor = MaterialTheme.colorScheme.surfaceVariant, strokeCap = androidx.compose.ui.graphics.StrokeCap.Round,
                )
                Spacer(Modifier.height(10.dp))
                val s = prefs.streak()
                Text("Серия: $s ${days(s)}", fontWeight = FontWeight.SemiBold)
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text("Цель на день", Modifier.weight(1f), color = MaterialTheme.colorScheme.onSurfaceVariant)
                    IconButton({ prefs.setGoal(prefs.goalMinutes - 1) }) { Icon(Icons.Rounded.Remove, "Меньше") }
                    Text("${prefs.goalMinutes} мин", fontWeight = FontWeight.Bold)
                    IconButton({ prefs.setGoal(prefs.goalMinutes + 1) }) { Icon(Icons.Rounded.Add, "Больше") }
                }
            }
        }
        item {
            Card {
                Text("Эта неделя", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                WeekChart(prefs)
            }
        }
        item {
            Card(onClick = { nav.navigate("reader/${prefs.lastSura}/${prefs.lastAya}") }) {
                Text("Продолжить чтение", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Text("${Quran.sura(prefs.lastSura).transcription}, аят ${prefs.lastAya}", style = MaterialTheme.typography.titleLarge)
                Text(Quran.sura(prefs.lastSura).meaning, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        item {
            Card(onClick = { nav.navigate("reader/${verse.sura}/${verse.aya}") }) {
                Text("Аят дня · ${verse.sura}:${verse.aya}", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Spacer(Modifier.height(8.dp))
                RtlText(RichText.parse(Quran.arabic(Script.Tajweed, verse.sura, verse.aya), link), style = MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                Spacer(Modifier.height(8.dp))
                Text(RichText.plain(Quran.translated(Translation.Kuliev, verse.sura, verse.aya)))
            }
        }
        item {
            val ch = remember { (day % Content.duaChapterTitles.size) + 1 }
            val dua = remember(ch) { Content.duas(ch).firstOrNull() }
            if (dua != null) Card(onClick = { nav.navigate("azkar/$ch") }) {
                Text("Мольба дня", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Text(Content.duaChapterTitles.getOrElse(ch - 1) { "" }, fontWeight = FontWeight.SemiBold)
                Spacer(Modifier.height(6.dp))
                RtlText(RichText.parse(dua.arabic, link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 22.sp, lineHeight = 38.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
            }
        }
    }
}

private fun days(n: Int): String {
    val m = n % 100
    if (m in 11..14) return "дней"
    return when (n % 10) { 1 -> "день"; 2, 3, 4 -> "дня"; else -> "дней" }
}

@Composable
private fun WeekChart(prefs: Prefs) {
    val goal = (prefs.goalMinutes * 60).coerceAtLeast(60)
    val labels = remember {
        val all = listOf("Вс", "Пн", "Вт", "Ср", "Чт", "Пт", "Сб")
        val c = Calendar.getInstance(); c.add(Calendar.DAY_OF_YEAR, -6)
        List(7) { val l = all[c.get(Calendar.DAY_OF_WEEK) - 1]; c.add(Calendar.DAY_OF_YEAR, 1); l }
    }
    val primary = MaterialTheme.colorScheme.primary
    val track = MaterialTheme.colorScheme.surfaceVariant
    Column {
        Canvas(Modifier.fillMaxWidth().height(100.dp)) {
            val slot = size.width / 7
            val bar = 16.dp.toPx()
            for (i in 0 until 7) {
                val x = slot * i + (slot - bar) / 2
                drawRoundRect(track, Offset(x, 0f), Size(bar, size.height), CornerRadius(bar / 2))
                val frac = (prefs.secondsOn(6 - i).toFloat() / goal).coerceIn(0f, 1f)
                if (frac > 0f) {
                    val h = maxOf(bar, size.height * frac)
                    drawRoundRect(if (i == 6) primary else primary.copy(alpha = 0.5f), Offset(x, size.height - h), Size(bar, h), CornerRadius(bar / 2))
                }
            }
        }
        Row(Modifier.fillMaxWidth()) { labels.forEach { Text(it, Modifier.weight(1f), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = androidx.compose.ui.text.style.TextAlign.Center) } }
    }
}

// ---------------------------------------------------------------------------------------------
// Quran
// ---------------------------------------------------------------------------------------------

@Composable
private fun QuranTab(c: AppContainer, nav: NavController) {
    var mode by rememberSaveable { mutableIntStateOf(0) }
    var goTo by remember { mutableStateOf(false) }
    val chrono = remember { Db.ints("poryadok_snisposlaniya").mapNotNull { n -> Quran.suras.getOrNull(n - 1) } }
    Column(Modifier.fillMaxSize()) {
        Row(Modifier.padding(horizontal = 16.dp).horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Pill("Перейти…", false) { goTo = true }
            listOf("Суры", "Джузы", "Хизбы", "Страницы", "По нисхождению").forEachIndexed { i, t -> Pill(t, mode == i) { mode = i } }
        }
        if (goTo) GoToDialog(nav) { goTo = false }
        when (mode) {
            0, 4 -> LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                items(if (mode == 4) chrono else Quran.suras) { s ->
                    Card(onClick = { nav.navigate("reader/${s.number}/1") }) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            NumberBadge(s.number)
                            Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                                Text(s.transcription, style = MaterialTheme.typography.titleMedium)
                                Text("${s.meaning} · ${s.ayahCount} ${ayahWord(s.ayahCount)} · ${if (s.meccan) "Мекка" else "Медина"}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text(s.arabic, fontFamily = ArabicFont, fontSize = 22.sp, color = MaterialTheme.colorScheme.primary)
                        }
                    }
                }
            }
            1 -> DivisionList(Quran.juz, nav)
            2 -> DivisionList(Quran.hizb, nav)
            else -> LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                items(Quran.pageStarts.size) { p ->
                    val st = Quran.pageStarts[p]
                    Card(onClick = { nav.navigate("mushaf/${p + 1}") }) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            NumberBadge(p + 1)
                            Text("${Quran.sura(st.sura).transcription}, аят ${st.aya}", Modifier.padding(start = 14.dp))
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun DivisionList(list: List<Quran.Division>, nav: NavController) {
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
        items(list.size) { i ->
            val d = list[i]
            Card(onClick = { nav.navigate("reader/${d.start.sura}/${d.start.aya}") }) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    NumberBadge(i + 1)
                    Column(Modifier.padding(start = 14.dp)) {
                        Text(d.title, fontWeight = FontWeight.SemiBold)
                        Text("${Quran.sura(d.start.sura).transcription}, аят ${d.start.aya}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}

fun ayahWord(n: Int): String {
    val m = n % 100
    if (m in 11..14) return "аятов"
    return when (n % 10) { 1 -> "аят"; 2, 3, 4 -> "аята"; else -> "аятов" }
}

// ---------------------------------------------------------------------------------------------
// Invocations & knowledge
// ---------------------------------------------------------------------------------------------

@Composable
private fun AzkarTab(nav: NavController) {
    val open = remember { mutableStateMapOf<Int, Boolean>() }
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        item {
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                Card(Modifier.weight(1f), onClick = { nav.navigate("azkarMine") }) { Icon(Icons.Rounded.EditNote, null, tint = MaterialTheme.colorScheme.primary); Text("Мои азкары", fontWeight = FontWeight.SemiBold) }
                Card(Modifier.weight(1f), onClick = { nav.navigate("azkarMore") }) { Icon(Icons.Rounded.Stars, null, tint = MaterialTheme.colorScheme.primary); Text("Мольбы пророков", fontWeight = FontWeight.SemiBold) }
            }
        }
        Content.duaGroups.forEachIndexed { gi, g ->
            item {
                Card(onClick = { open[gi] = !(open[gi] ?: false) }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(g.title, Modifier.weight(1f), style = MaterialTheme.typography.titleMedium)
                        Text("${g.chapters.size}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Icon(if (open[gi] == true) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, null)
                    }
                    if (open[gi] == true) {
                        Spacer(Modifier.height(8.dp))
                        g.chapters.forEach { ch ->
                            Text(
                                Content.duaChapterShort.getOrElse(ch - 1) { "" },
                                Modifier.fillMaxWidth().clickable { nav.navigate("azkar/$ch") }.padding(vertical = 10.dp),
                            )
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun KnowledgeTab(nav: NavController) {
    data class Entry(val title: String, val sub: String, val icon: ImageVector, val route: String)
    val entries = listOf(
        Entry("99 имён Аллаха", "Список, толкование, викторина", Icons.Rounded.Star, "names"),
        Entry("Викторина по именам", "Проверьте знание имён", Icons.Rounded.Quiz, "quiz"),
        Entry("Сорок хадисов ан-Навави", "Арабский текст, перевод, заучивание", Icons.Rounded.Book, "hadiths"),
        Entry("Красивое чтение", "Подборка отрывков с чтецами", Icons.Rounded.GraphicEq, "selections"),
        Entry("Книги и статьи", "Таухид, сира, рукъя, мольбы", Icons.Rounded.LibraryBooks, "books"),
        Entry("Мои напоминания", "Свои заметки со временем", Icons.Rounded.Alarm, "tasks"),
        Entry("Слова учёных", "Изречения богословов", Icons.Rounded.FormatQuote, "sayings"),
        Entry("Хадисы о Рамадане", "Из «Сахиха» аль-Бухари", Icons.Rounded.NightsStay, "ramadan"),
    )
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        items(entries) { e ->
            Card(onClick = { nav.navigate(e.route) }) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Icon(e.icon, null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(28.dp))
                    Column(Modifier.padding(start = 14.dp)) {
                        Text(e.title, style = MaterialTheme.typography.titleMedium)
                        Text(e.sub, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}
