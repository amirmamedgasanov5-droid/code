package app.sakina.reader.screens

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.verticalScroll
import kotlinx.coroutines.launch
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

private val tabTitles = listOf("Сегодня", "Коран", "Азкары", "Имена", "Хадис")

@OptIn(ExperimentalMaterial3Api::class, androidx.compose.foundation.ExperimentalFoundationApi::class)
@Composable
fun HomeScreen(c: AppContainer, nav: NavController) {
    val pager = rememberPagerState(initialPage = 0) { tabTitles.size }
    val drawer = rememberDrawerState(DrawerValue.Closed)
    val scope = rememberCoroutineScope()
    fun tab(i: Int) = scope.launch { drawer.close(); pager.animateScrollToPage(i) }
    fun go(route: String) = scope.launch { drawer.close(); nav.navigate(route) }
    ModalNavigationDrawer(
        drawerState = drawer,
        drawerContent = {
            ModalDrawerSheet {
                Column(Modifier.verticalScroll(rememberScrollState()).padding(vertical = 12.dp)) {
                    Text("Сакина", Modifier.padding(horizontal = 28.dp, vertical = 14.dp), style = MaterialTheme.typography.headlineSmall, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold)
                    DrawerRow("Главная", Icons.Rounded.Home) { tab(0) }
                    DrawerRow("Коран", Icons.Rounded.MenuBook) { tab(1) }
                    DrawerRow("Имена Аллаха", Icons.Rounded.Star) { tab(3) }
                    DrawerRow("Крепость Мусульманина", Icons.Rounded.WbSunny) { tab(2) }
                    DrawerRow("40 хадисов", Icons.Rounded.Book) { tab(4) }
                    DrawerRow("Закладки", Icons.Rounded.BookmarkBorder) { go("bookmarks") }
                    HorizontalDivider(Modifier.padding(vertical = 8.dp))
                    DrawerRow("Красивое чтение", Icons.Rounded.GraphicEq) { go("selections") }
                    DrawerRow("Все книги", Icons.Rounded.LibraryBooks) { go("books") }
                    DrawerRow("Слова учёных", Icons.Rounded.FormatQuote) { go("sayings") }
                    DrawerRow("Хадисы о Рамадане", Icons.Rounded.NightsStay) { go("ramadan") }
                    DrawerRow("Мои азкары", Icons.Rounded.EditNote) { go("azkarMine") }
                    DrawerRow("Мои напоминания", Icons.Rounded.Alarm) { go("tasks") }
                    HorizontalDivider(Modifier.padding(vertical = 8.dp))
                    DrawerRow("Настройки", Icons.Rounded.Settings) { go("settings") }
                    DrawerRow("О программе", Icons.Rounded.Info) { go("settings") }
                }
            }
        },
    ) {
        Scaffold(
            containerColor = MaterialTheme.colorScheme.background,
            topBar = {
                Column {
                    TopAppBar(
                        title = { Text("Сакина", fontWeight = FontWeight.Bold) },
                        navigationIcon = { IconButton({ scope.launch { drawer.open() } }) { Icon(Icons.Rounded.Menu, "Меню") } },
                        actions = {
                            IconButton({ nav.navigate("search") }) { Icon(Icons.Rounded.Search, "Поиск") }
                            IconButton({ nav.navigate("bookmarks") }) { Icon(Icons.Rounded.StarBorder, "Закладки") }
                            IconButton({ nav.navigate("settings") }) { Icon(Icons.Rounded.Settings, "Настройки") }
                        },
                        colors = TopAppBarDefaults.topAppBarColors(containerColor = MaterialTheme.colorScheme.surface, titleContentColor = MaterialTheme.colorScheme.onSurface, navigationIconContentColor = MaterialTheme.colorScheme.onSurface, actionIconContentColor = MaterialTheme.colorScheme.onSurface),
                    )
                    TabRow(
                        selectedTabIndex = pager.currentPage,
                        containerColor = MaterialTheme.colorScheme.surface, contentColor = MaterialTheme.colorScheme.primary,
                    ) {
                        tabTitles.forEachIndexed { i, t ->
                            Tab(pager.currentPage == i, { scope.launch { pager.animateScrollToPage(i) } }, text = { Text(t, maxLines = 1, style = MaterialTheme.typography.labelLarge) })
                        }
                    }
                }
            },
            bottomBar = { MiniPlayer(c, nav) },
        ) { pad ->
            HorizontalPager(pager, Modifier.padding(pad).fillMaxSize(), beyondBoundsPageCount = 1) { page ->
                Box(Modifier.fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                    Box(Modifier.widthIn(max = 760.dp).fillMaxSize()) {
                        when (page) {
                            0 -> TodayTab(c, nav)
                            1 -> QuranTab(c, nav)
                            2 -> AzkarTab(c, nav)
                            3 -> NamesList(nav)
                            else -> HadithList(nav)
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun DrawerRow(title: String, icon: ImageVector, onClick: () -> Unit) {
    NavigationDrawerItem(
        label = { Text(title) }, icon = { Icon(icon, null) }, selected = false, onClick = onClick,
        modifier = Modifier.padding(horizontal = 12.dp),
    )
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
            SCard(onClick = { nav.navigate("reader/${prefs.lastSura}/${prefs.lastAya}") }) {
                Text("Продолжить чтение", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Text("${Quran.sura(prefs.lastSura).transcription}, аят ${prefs.lastAya}", style = MaterialTheme.typography.titleLarge)
                Text(Quran.sura(prefs.lastSura).meaning, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        item {
            SCard(onClick = { nav.navigate("reader/${verse.sura}/${verse.aya}") }) {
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
            if (dua != null) SCard(onClick = { nav.navigate("azkar/$ch") }) {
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
                    SCard(onClick = { nav.navigate("reader/${s.number}/1") }) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            NumberBadge(s.number)
                            Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                                Text(s.transcription, style = MaterialTheme.typography.titleMedium)
                                Text("${s.meaning} · ${s.ayahCount} ${ayahWord(s.ayahCount)} · ${if (s.meccan) "Мекка" else "Медина"}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Text(s.arabic, fontFamily = ArabicFont, fontSize = 22.sp, color = MaterialTheme.colorScheme.primary)
                            IconButton({ c.recitation.play(c.prefs.reciter, s.number, 1) }) { Icon(Icons.Rounded.PlayCircle, "Слушать", tint = MaterialTheme.colorScheme.primary) }
                        }
                    }
                }
            }
            1 -> DivisionList(Quran.juz, nav)
            2 -> DivisionList(Quran.hizb, nav)
            else -> LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                items(Quran.pageStarts.size) { p ->
                    val st = Quran.pageStarts[p]
                    SCard(onClick = { nav.navigate("mushaf/${p + 1}") }) {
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
            SCard(onClick = { nav.navigate("reader/${d.start.sura}/${d.start.aya}") }) {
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

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun AzkarTab(c: AppContainer, nav: NavController) {
    var mode by rememberSaveable { mutableIntStateOf(1) }
    val open = remember { mutableStateMapOf<Int, Boolean>() }
    var query by rememberSaveable { mutableStateOf("") }
    Column(Modifier.fillMaxSize()) {
        Row(Modifier.padding(horizontal = 16.dp, vertical = 4.dp).horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            listOf("Все", "Группы", "Картинки", "Раббана").forEachIndexed { i, t -> Pill(t, mode == i) { mode = i } }
            Pill("Мои азкары", false) { nav.navigate("azkarMine") }
        }
        when (mode) {
            0 -> {
                OutlinedTextField(query, { query = it }, Modifier.fillMaxWidth().padding(horizontal = 16.dp), placeholder = { Text("Поиск по названиям") }, singleLine = true, leadingIcon = { Icon(Icons.Rounded.Search, null) })
                val all = Content.duaChapterShort.mapIndexed { i, t -> i + 1 to t }.filter { query.isBlank() || it.second.contains(query, ignoreCase = true) }
                LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    items(all) { (n, t) ->
                        SCard(onClick = { nav.navigate("azkar/$n") }) {
                            Row(verticalAlignment = Alignment.CenterVertically) { NumberBadge(n); Text(t, Modifier.padding(start = 14.dp)) }
                        }
                    }
                }
            }
            1 -> LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Content.duaGroups.forEachIndexed { gi, g ->
                    item {
                        SCard(onClick = { open[gi] = !(open[gi] ?: false) }) {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                NumberBadge(gi + 1)
                                Text(g.title, Modifier.weight(1f).padding(horizontal = 14.dp), style = MaterialTheme.typography.titleMedium)
                                Text("${g.chapters.size}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                                Icon(if (open[gi] == true) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, null)
                            }
                            if (open[gi] == true) {
                                Spacer(Modifier.height(8.dp))
                                g.chapters.forEach { ch ->
                                    Text(Content.duaChapterShort.getOrElse(ch - 1) { "" }, Modifier.fillMaxWidth().clickable { nav.navigate("azkar/$ch") }.padding(vertical = 10.dp, horizontal = 4.dp))
                                }
                            }
                        }
                    }
                }
            }
            2 -> {
                val tints = listOf(0xFFE8F5E9, 0xFFFFF3E0, 0xFFE3F2FD, 0xFFF3E5F5, 0xFFFFEBEE, 0xFFE0F7FA).map { androidx.compose.ui.graphics.Color(it) }
                androidx.compose.foundation.lazy.grid.LazyVerticalGrid(
                    androidx.compose.foundation.lazy.grid.GridCells.Fixed(2), contentPadding = PaddingValues(16.dp),
                    horizontalArrangement = Arrangement.spacedBy(10.dp), verticalArrangement = Arrangement.spacedBy(10.dp),
                ) {
                    items(Content.duaChapterShort.size) { i ->
                        Surface(
                            onClick = { nav.navigate("azkar/${i + 1}") }, shape = MaterialTheme.shapes.large, color = tints[i % tints.size],
                            modifier = Modifier.fillMaxWidth().height(130.dp),
                        ) {
                            Column(Modifier.padding(10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                                DrawableImage("krep_svg_" + (AzkarPictures[i + 1] ?: "dua"), Modifier.size(56.dp))
                                Spacer(Modifier.height(6.dp))
                                Text(Content.duaChapterShort[i], maxLines = 2, textAlign = androidx.compose.ui.text.style.TextAlign.Center, style = MaterialTheme.typography.bodySmall, color = androidx.compose.ui.graphics.Color(0xFF263238))
                            }
                        }
                    }
                }
            }
            else -> MoreDuasList(c, nav)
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
            SCard(onClick = { nav.navigate(e.route) }) {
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


@Composable
private fun MiniPlayer(c: AppContainer, nav: NavController) {
    val rec = c.recitation
    val cur = rec.current ?: return
    Surface(tonalElevation = 6.dp, color = MaterialTheme.colorScheme.surface, modifier = Modifier.navigationBarsPadding()) {
        Row(Modifier.fillMaxWidth().clickable { nav.navigate("reader/${cur.sura}/${cur.aya}") }.padding(horizontal = 12.dp, vertical = 6.dp), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("${Quran.sura(cur.sura).transcription}, аят ${cur.aya}", fontWeight = FontWeight.SemiBold, maxLines = 1)
                Text(Content.reciters.firstOrNull { it.folder == c.prefs.reciter }?.title ?: c.prefs.reciter, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 1)
            }
            IconButton(rec::previous) { Icon(Icons.Rounded.SkipPrevious, "Назад") }
            FilledIconButton(rec::toggle) { Icon(if (rec.isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Пауза") }
            IconButton(rec::next) { Icon(Icons.Rounded.SkipNext, "Вперёд") }
            IconButton(rec::stop) { Icon(Icons.Rounded.Close, "Стоп") }
        }
    }
}
