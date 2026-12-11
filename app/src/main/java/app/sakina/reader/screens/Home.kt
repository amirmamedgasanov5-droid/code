package app.sakina.reader.screens

import app.sakina.reader.ui.Text

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.verticalScroll
import kotlinx.coroutines.launch
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.background
import androidx.compose.foundation.border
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

private val tabTitles = listOf("Главная", "Коран", "Азкары", "Имена", "Хадис")
private val tabIcons = listOf(Icons.Rounded.BarChart, Icons.Rounded.MenuBook, Icons.Rounded.WbSunny, Icons.Rounded.Star, Icons.Rounded.Book)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(c: AppContainer, nav: NavController) {
    var tab by rememberSaveable { mutableIntStateOf(0) }
    val drawer = rememberDrawerState(DrawerValue.Closed)
    val scope = rememberCoroutineScope()
    fun pick(i: Int) = scope.launch { drawer.close(); tab = i }
    fun go(route: String) = scope.launch { drawer.close(); nav.navigate(route) }
    val bar = barColor()
    ModalNavigationDrawer(
        drawerState = drawer,
        drawerContent = {
            ModalDrawerSheet {
                Column(Modifier.verticalScroll(rememberScrollState()).padding(vertical = 12.dp)) {
                    Text("Сакина", Modifier.padding(horizontal = 28.dp, vertical = 14.dp), style = MaterialTheme.typography.headlineSmall, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold)
                    DrawerRow("Главная", Icons.Rounded.Home) { pick(0) }
                    DrawerRow("Коран", Icons.Rounded.MenuBook) { pick(1) }
                    DrawerRow("Имена Аллаха", Icons.Rounded.Star) { pick(3) }
                    DrawerRow("Крепость Мусульманина", Icons.Rounded.WbSunny) { pick(2) }
                    DrawerRow("40 хадисов", Icons.Rounded.Book) { pick(4) }
                    DrawerRow("Закладки", Icons.Rounded.BookmarkBorder) { go("bookmarks") }
                    DrawerRow("Указатели", Icons.Rounded.Explore) { go("guide") }
                    HorizontalDivider(Modifier.padding(vertical = 8.dp))
                    DrawerRow("Красивое чтение", Icons.Rounded.GraphicEq) { go("selections") }
                    DrawerRow("Все книги", Icons.Rounded.LibraryBooks) { go("books") }
                    DrawerRow("Слова учёных", Icons.Rounded.FormatQuote) { go("sayings") }
                    DrawerRow("Хадисы о Рамадане", Icons.Rounded.NightsStay) { go("ramadan") }
                    DrawerRow("Мои азкары", Icons.Rounded.EditNote) { go("azkarMine") }
                    DrawerRow("Дуа из Корана", Icons.Rounded.MenuBook) { go("azkar/${Content.QURAN_CHAPTER}") }
                    DrawerRow("Мои напоминания", Icons.Rounded.Alarm) { go("tasks") }
                    HorizontalDivider(Modifier.padding(vertical = 8.dp))
                    DrawerRow("Настройки", Icons.Rounded.Settings) { go("settings") }
                }
            }
        },
    ) {
        BoxWithConstraints(Modifier.fillMaxSize()) {
            val wide = maxWidth >= 600.dp
            Row(Modifier.fillMaxSize()) {
                if (wide) {
                    NavigationRail(containerColor = bar, contentColor = Color.White, header = {
                        Spacer(Modifier.height(12.dp))
                        Icon(Icons.Rounded.AutoStories, null, tint = Color.White, modifier = Modifier.size(32.dp))
                        Spacer(Modifier.height(12.dp))
                    }) {
                        tabTitles.forEachIndexed { i, t ->
                            NavigationRailItem(
                                selected = tab == i, onClick = { tab = i }, icon = { Icon(tabIcons[i], t) },
                                label = { Text(t, style = MaterialTheme.typography.labelSmall) }, alwaysShowLabel = true,
                                colors = NavigationRailItemDefaults.colors(selectedIconColor = Color.White, selectedTextColor = Color.White, unselectedIconColor = Color.White.copy(alpha = 0.75f), unselectedTextColor = Color.White.copy(alpha = 0.75f), indicatorColor = Color.White.copy(alpha = 0.22f)),
                            )
                        }
                    }
                }
                Scaffold(
                    modifier = Modifier.weight(1f),
                    containerColor = MaterialTheme.colorScheme.background,
                    topBar = {
                        TopAppBar(
                            title = { Text(if (tab == 0) "Сакина" else tabTitles[tab], fontWeight = FontWeight.Bold) },
                            navigationIcon = { IconButton({ scope.launch { drawer.open() } }) { Icon(Icons.Rounded.Menu, "Меню") } },
                            actions = {
                                IconButton({ nav.navigate("search") }) { Icon(Icons.Rounded.Search, "Поиск") }
                                IconButton({ nav.navigate("bookmarks") }) { Icon(Icons.Rounded.StarBorder, "Закладки") }
                                IconButton({ nav.navigate("settings") }) { Icon(Icons.Rounded.Settings, "Настройки") }
                            },
                            modifier = Modifier.background(brandBrush()),
                            colors = TopAppBarDefaults.topAppBarColors(containerColor = Color.Transparent, titleContentColor = Color.White, navigationIconContentColor = Color.White, actionIconContentColor = Color.White),
                        )
                    },
                    bottomBar = {
                        Column {
                            MiniPlayer(c, nav)
                            if (!wide) NavigationBar(containerColor = MaterialTheme.colorScheme.surface) {
                                tabTitles.forEachIndexed { i, t ->
                                    NavigationBarItem(selected = tab == i, onClick = { tab = i }, icon = { Icon(tabIcons[i], t) }, label = { Text(t, maxLines = 1, style = MaterialTheme.typography.labelSmall) }, colors = NavigationBarItemDefaults.colors(indicatorColor = MaterialTheme.colorScheme.primaryContainer, selectedIconColor = MaterialTheme.colorScheme.primary, selectedTextColor = MaterialTheme.colorScheme.primary))
                                }
                            }
                        }
                    },
                ) { pad ->
                    Box(Modifier.padding(pad).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                        Box(Modifier.widthIn(max = 820.dp).fillMaxSize()) {
                            when (tab) {
                                0 -> TodayTab(c, nav) { tab = it }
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
private fun SectionTitle(text: String, action: String? = null, onAction: () -> Unit = {}) {
    Row(Modifier.fillMaxWidth().padding(top = 6.dp), verticalAlignment = Alignment.CenterVertically) {
        Text(text, Modifier.weight(1f), style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
        if (action != null) Text(action, Modifier.clickable(onClick = onAction), style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
    }
}

@Composable
private fun TodayTab(c: AppContainer, nav: NavController, onTab: (Int) -> Unit) {
    val prefs = c.prefs
    val ctx = LocalContext.current
    val day = remember { Calendar.getInstance().get(Calendar.DAY_OF_YEAR) + Calendar.getInstance().get(Calendar.YEAR) * 400 }
    var shift by rememberSaveable { mutableIntStateOf(0) }
    val verse = remember(shift) { Quran.byGlobalIndex((day + shift) * 37 % 6236) }
    val link = MaterialTheme.colorScheme.primary
    val seconds = prefs.secondsOn(0)
    val minutes = (seconds / 60).toInt()
    val streak = prefs.streak()
    val goalMet = seconds >= prefs.goalMinutes * 60L
    LazyColumn(Modifier.fillMaxSize().padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(12.dp), contentPadding = PaddingValues(top = 12.dp, bottom = 24.dp)) {
        item { HomeGrid(c, nav, onTab) }
        item { SectionTitle("Ежедневное чтение") }
        item {
            SCard {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.weight(1f)) {
                        Text("Прочитано сегодня", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Row(verticalAlignment = Alignment.Bottom) {
                            Text("$minutes мин", style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
                            Text("  / ${prefs.goalMinutes} мин", Modifier.padding(bottom = 3.dp), style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Spacer(Modifier.height(10.dp))
                        Text("Текущая серия", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text("$streak ${days(streak)}", style = MaterialTheme.typography.titleLarge)
                    }
                    Box(Modifier.size(88.dp), contentAlignment = Alignment.Center) {
                        if (goalMet) {
                            Box(Modifier.fillMaxSize().clip(CircleShape).background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) {
                                Icon(Icons.Rounded.Check, "Цель выполнена", tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(44.dp))
                            }
                        } else {
                            CircularProgressIndicator(progress = { (seconds / (prefs.goalMinutes * 60f)).coerceIn(0f, 1f) }, Modifier.fillMaxSize(), strokeWidth = 8.dp, trackColor = MaterialTheme.colorScheme.primaryContainer, strokeCap = androidx.compose.ui.graphics.StrokeCap.Round)
                            Text("${minutes}/${prefs.goalMinutes}", style = MaterialTheme.typography.labelLarge)
                        }
                    }
                }
                HorizontalDivider(Modifier.padding(vertical = 10.dp), color = MaterialTheme.colorScheme.outline)
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text("Цель на день", Modifier.weight(1f), color = MaterialTheme.colorScheme.onSurfaceVariant)
                    IconButton({ prefs.setGoal(prefs.goalMinutes - 1) }) { Icon(Icons.Rounded.Remove, "Меньше") }
                    Text("${prefs.goalMinutes} мин", fontWeight = FontWeight.Bold)
                    IconButton({ prefs.setGoal(prefs.goalMinutes + 1) }) { Icon(Icons.Rounded.Add, "Больше") }
                }
            }
        }
        item { WeekCard(prefs) }
        item {
            val steps = listOf(3, 7, 14, 30, 60, 100, 365)
            val next = steps.firstOrNull { it > streak } ?: (streak + 1)
            SCard {
                Row {
                    Column(Modifier.weight(1f)) { Text("${streak}д", fontWeight = FontWeight.Bold); Text("Текущая серия", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                    Column(horizontalAlignment = Alignment.End) { Text("${next}д", fontWeight = FontWeight.Bold); Text("Следующая веха", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                }
                Spacer(Modifier.height(8.dp))
                LinearProgressIndicator(progress = { (streak / next.toFloat()).coerceIn(0f, 1f) }, Modifier.fillMaxWidth().height(8.dp), trackColor = MaterialTheme.colorScheme.primaryContainer, strokeCap = androidx.compose.ui.graphics.StrokeCap.Round)
            }
        }
        item { SectionTitle("Награды") }
        item {
            val total = remember(seconds) { prefs.totalSeconds() }
            val badges = listOf(
                Triple("Первый шаг", Icons.Rounded.Flag, total > 0),
                Triple("3 дня подряд", Icons.Rounded.LocalFireDepartment, streak >= 3),
                Triple("Неделя чтения", Icons.Rounded.EmojiEvents, streak >= 7),
                Triple("Час с Кораном", Icons.Rounded.Timer, total >= 3600),
            )
            SCard {
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceEvenly) {
                    badges.forEach { (name, icon, on) ->
                        Column(Modifier.weight(1f), horizontalAlignment = Alignment.CenterHorizontally) {
                            Box(Modifier.size(52.dp).clip(CircleShape).background(if (on) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceVariant), contentAlignment = Alignment.Center) {
                                Icon(if (on) icon else Icons.Rounded.Lock, name, tint = if (on) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                            Spacer(Modifier.height(6.dp))
                            Text(name, style = MaterialTheme.typography.labelSmall, textAlign = androidx.compose.ui.text.style.TextAlign.Center, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
        }
        item { SectionTitle("Аят дня") }
        item {
            SCard {
                RtlText(RichText.parse(Quran.arabic(Script.Tajweed, verse.sura, verse.aya), link), style = MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                Spacer(Modifier.height(8.dp))
                Text(RichText.plain(Quran.translated(prefs.mainTranslation, verse.sura, verse.aya)))
                Spacer(Modifier.height(6.dp))
                Text(ayahTitle(verse.sura, verse.aya), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.End) {
                    IconButton({
                        val t = RichText.plain(Quran.arabic(Script.Uthmani, verse.sura, verse.aya)) + "\n\n" + RichText.plain(Quran.translated(prefs.mainTranslation, verse.sura, verse.aya)) + "\n— ${verse.sura}:${verse.aya}"
                        ctx.startActivity(android.content.Intent.createChooser(android.content.Intent(android.content.Intent.ACTION_SEND).setType("text/plain").putExtra(android.content.Intent.EXTRA_TEXT, t), "Поделиться"))
                    }) { Icon(Icons.Rounded.Share, "Поделиться") }
                    IconButton({ nav.navigate("reader/${verse.sura}/${verse.aya}") }) { Icon(Icons.Rounded.OpenInNew, "Открыть") }
                    IconButton({ Cards.open(CardContent(RichText.plain(Quran.translated(prefs.mainTranslation, verse.sura, verse.aya)).trim(), RichText.plain(Quran.arabic(Script.Uthmani, verse.sura, verse.aya)), ayahTitle(verse.sura, verse.aya))) }) { Icon(Icons.Rounded.Palette, "Карточка") }
                    IconButton({ shift += 1 }) { Icon(Icons.Rounded.Refresh, "Другой аят") }
                }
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
            val ch = remember { (day % Content.duaChapterTitles.size) + 1 }
            val dua = remember(ch) { Content.duas(ch).firstOrNull { it.arabic.isNotBlank() } ?: Content.duas(ch).firstOrNull { it.blocks.any { b -> b is DuaBlock.Verse } } }
            if (dua != null) SCard(onClick = { nav.navigate("azkar/$ch") }) {
                Text("Мольба дня", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Text(Content.duaChapterTitles.getOrElse(ch - 1) { "" }, fontWeight = FontWeight.SemiBold)
                Spacer(Modifier.height(6.dp))
                val verse0 = dua.blocks.filterIsInstance<DuaBlock.Verse>().firstOrNull()
                RtlText(RichText.parse(if (dua.arabic.isNotBlank()) dua.arabic else verse0?.let { Quran.arabic(Script.Uthmani, it.sura, it.aya) } ?: "", link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 22.sp, lineHeight = 38.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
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
private fun WeekCard(prefs: Prefs) {
    val goal = (prefs.goalMinutes * 60).coerceAtLeast(60)
    val labels = remember {
        val all = if (UiLang.isRu) listOf("В", "П", "В", "С", "Ч", "П", "С") else listOf("S", "M", "T", "W", "T", "F", "S")
        val c = Calendar.getInstance(); c.add(Calendar.DAY_OF_YEAR, -6)
        List(7) { val l = all[c.get(Calendar.DAY_OF_WEEK) - 1]; c.add(Calendar.DAY_OF_YEAR, 1); l }
    }
    val primary = MaterialTheme.colorScheme.primary
    val track = MaterialTheme.colorScheme.surfaceVariant
    SCard {
        Text("Эта неделя", Modifier.fillMaxWidth(), textAlign = androidx.compose.ui.text.style.TextAlign.Center, style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
        Spacer(Modifier.height(8.dp))
        Canvas(Modifier.fillMaxWidth().height(96.dp)) {
            val slot = size.width / 7
            val bar = 18.dp.toPx()
            for (i in 0 until 7) {
                val x = slot * i + (slot - bar) / 2
                drawRoundRect(track, Offset(x, 0f), Size(bar, size.height), CornerRadius(bar / 2))
                val frac = (prefs.secondsOn(6 - i).toFloat() / goal).coerceIn(0f, 1f)
                if (frac > 0f) {
                    val h = maxOf(bar, size.height * frac)
                    drawRoundRect(if (i == 6) primary else primary.copy(alpha = 0.55f), Offset(x, size.height - h), Size(bar, h), CornerRadius(bar / 2))
                }
            }
        }
        Row(Modifier.fillMaxWidth().padding(top = 4.dp)) { labels.forEach { Text(it, Modifier.weight(1f), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = androidx.compose.ui.text.style.TextAlign.Center) } }
        Row(Modifier.fillMaxWidth()) { (0 until 7).forEach { i -> Text("${prefs.secondsOn(6 - i) / 60} м", Modifier.weight(1f), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, textAlign = androidx.compose.ui.text.style.TextAlign.Center) } }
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
                            IconButton({ c.listen.play(s.number, 1) }) { Icon(Icons.Rounded.PlayCircle, "Слушать", tint = MaterialTheme.colorScheme.primary) }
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
            Pill("Утро", false) { nav.navigate("daily/0") }
            Pill("Вечер", false) { nav.navigate("daily/1") }
            Pill("Дуа из Корана", false) { nav.navigate("azkar/${Content.QURAN_CHAPTER}") }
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
            else -> RabbanaTab(nav)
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


/** The old app's "Раббана" tab: supplications of the prophets, believers and others, mostly from the Quran. */
@Composable
fun RabbanaTab(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    val open = remember { mutableStateMapOf<Int, Boolean>() }
    val groups = listOf(
        "Мольбы пророка ﷺ" to "azkar/${Content.MORE_CHAPTER}",
        "Пророки" to "duaprophets",
        "Мусульмане" to "duamuslim",
        "Остальные" to "duaother",
        "Дуа не к Аллаху" to "shirkdua",
    )
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        groups.forEachIndexed { gi, (title, target) ->
            val book = Content.books.firstOrNull { it.id == target }
            item {
                SCard(onClick = { if (book == null) nav.navigate(target) else open[gi] = !(open[gi] ?: false) }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(gi + 1)
                        Text(title, Modifier.weight(1f).padding(horizontal = 14.dp), style = MaterialTheme.typography.titleMedium)
                        Text(if (book == null) "${Content.moreDuas.size}" else "${book.chapters.size}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                        if (book != null) Icon(if (open[gi] == true) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, null)
                    }
                    if (book != null && open[gi] == true) {
                        Spacer(Modifier.height(8.dp))
                        book.chapters.forEachIndexed { i, ch ->
                            Text(RichText.parse(ch, link), Modifier.fillMaxWidth().clickable { nav.navigate("bookRead/${book.id}/$i") }.padding(vertical = 10.dp, horizontal = 4.dp))
                        }
                    }
                }
            }
        }
    }
}


private fun hijriLabel(): String {
    val months = listOf("Мухаррам", "Сафар", "Раби аль-авваль", "Раби ас-сани", "Джумада аль-уля", "Джумада ас-сания", "Раджаб", "Шаабан", "Рамадан", "Шавваль", "Зуль-каада", "Зуль-хиджа")
    return try {
        val h = java.time.chrono.HijrahDate.now()
        "${h.get(java.time.temporal.ChronoField.YEAR)} г.х. | ${months[h.get(java.time.temporal.ChronoField.MONTH_OF_YEAR) - 1]} ${h.get(java.time.temporal.ChronoField.DAY_OF_MONTH)}"
    } catch (e: Throwable) { "" }
}

@Composable
private fun RoundAction(icon: ImageVector, label: String, onClick: () -> Unit) {
    Column(Modifier.clip(RoundedCornerShape(16.dp)).clickable(onClick = onClick).padding(10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        Box(Modifier.size(52.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) {
            Icon(icon, label, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(26.dp))
        }
        Spacer(Modifier.height(4.dp))
        Text(label, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun GridTile(icon: ImageVector, label: String, modifier: Modifier, onClick: () -> Unit) {
    Column(
        modifier.heightIn(min = 104.dp).clip(RoundedCornerShape(20.dp)).background(MaterialTheme.colorScheme.surface)
            .border(1.dp, MaterialTheme.colorScheme.outline.copy(alpha = 0.7f), RoundedCornerShape(20.dp))
            .clickable(onClick = onClick).padding(vertical = 14.dp, horizontal = 6.dp),
        horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center,
    ) {
        Box(Modifier.size(48.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) {
            Icon(icon, null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.size(26.dp))
        }
        Spacer(Modifier.height(8.dp))
        Text(label, style = MaterialTheme.typography.labelMedium, maxLines = 2, textAlign = androidx.compose.ui.text.style.TextAlign.Center)
    }
}

@Composable
private fun HomeGrid(c: AppContainer, nav: NavController, onTab: (Int) -> Unit) {
    val main = listOf<Triple<ImageVector, String, () -> Unit>>(
        Triple(Icons.Rounded.Star, "Имена") { onTab(3) },
        Triple(Icons.Rounded.MenuBook, "Коран") { onTab(1) },
        Triple(Icons.Rounded.Shield, "Крепость") { onTab(2) },
        Triple(Icons.Rounded.Book, "40 хадисов") { onTab(4) },
        Triple(Icons.Rounded.Explore, "Указатели") { nav.navigate("guide") },
        Triple(Icons.Rounded.WbSunny, "Азкары утром") { nav.navigate("daily/0") },
        Triple(Icons.Rounded.NightsStay, "Азкары вечером") { nav.navigate("daily/1") },
        Triple(Icons.Rounded.AutoStories, "Дуа из Корана") { nav.navigate("azkar/${Content.QURAN_CHAPTER}") },
        Triple(Icons.Rounded.LibraryBooks, "Сборники хадисов") { nav.navigate("hbooks") },
        Triple(Icons.Rounded.CalendarMonth, "Календарь") { nav.navigate("calendar") },
        Triple(Icons.Rounded.Quiz, "Викторина") { nav.navigate("quiz") },
    )
    val extra = listOf<Triple<ImageVector, String, () -> Unit>>(
        Triple(Icons.Rounded.SortByAlpha, "Алфавит") { nav.navigate("alphabet") },
        Triple(Icons.Rounded.LibraryBooks, "Книги") { nav.navigate("books") },
        Triple(Icons.Rounded.GraphicEq, "Красивое чтение") { nav.navigate("selections") },
        Triple(Icons.Rounded.FormatQuote, "Мудрость") { nav.navigate("wisdom") },
        Triple(Icons.Rounded.Palette, "Своя карточка") { Cards.open(CardContent("")) },
        Triple(Icons.Rounded.Notes, "Слова учёных") { nav.navigate("sayings") },
        Triple(Icons.Rounded.NightsStay, "Рамадан") { nav.navigate("ramadan") },
    )
    Column {
        Box(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp))
                .background(androidx.compose.ui.graphics.Brush.linearGradient(listOf(barColor(), MaterialTheme.colorScheme.secondary)))
                .clickable { nav.navigate("reader/${c.prefs.lastSura}/${c.prefs.lastAya}") }.padding(20.dp),
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text(hijriLabel(), style = MaterialTheme.typography.labelMedium, color = Color.White.copy(alpha = 0.8f))
                    Spacer(Modifier.height(10.dp))
                    Text("Продолжить чтение", style = MaterialTheme.typography.labelLarge, color = Color.White.copy(alpha = 0.85f))
                    Text("${Quran.sura(c.prefs.lastSura).transcription}, аят ${c.prefs.lastAya}", style = MaterialTheme.typography.titleLarge, color = Color.White)
                }
                Box(Modifier.size(52.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.2f)), contentAlignment = Alignment.Center) {
                    Icon(Icons.Rounded.PlayArrow, "Продолжить", tint = Color.White, modifier = Modifier.size(30.dp))
                }
            }
        }
        Row(Modifier.fillMaxWidth().padding(top = 8.dp), horizontalArrangement = Arrangement.SpaceEvenly) {
            RoundAction(Icons.Rounded.StarBorder, "Закладки") { nav.navigate("bookmarks") }
            RoundAction(Icons.Rounded.Search, "Поиск") { nav.navigate("search") }
            RoundAction(Icons.Rounded.Settings, "Настройки") { nav.navigate("settings") }
        }
        Spacer(Modifier.height(12.dp))
        main.chunked(3).forEach { row ->
            Row(Modifier.fillMaxWidth().padding(bottom = 10.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                row.forEach { (i, l, f) -> GridTile(i, l, Modifier.weight(1f), f) }
                repeat(3 - row.size) { Spacer(Modifier.weight(1f)) }
            }
        }
        SectionTitle("Дополнительно")
        Spacer(Modifier.height(6.dp))
        extra.chunked(3).forEach { row ->
            Row(Modifier.fillMaxWidth().padding(bottom = 10.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                row.forEach { (i, l, f) -> GridTile(i, l, Modifier.weight(1f), f) }
                repeat(3 - row.size) { Spacer(Modifier.weight(1f)) }
            }
        }
    }
}
