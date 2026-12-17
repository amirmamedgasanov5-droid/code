package app.sakina.reader.screens

import androidx.compose.animation.togetherWith
import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.Canvas
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.verticalScroll
import kotlinx.coroutines.launch
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.BorderStroke
import androidx.compose.ui.graphics.graphicsLayer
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
import androidx.compose.material.icons.outlined.*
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
import app.sakina.reader.R
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import java.util.Calendar

private val tabTitles = listOf("Главная", "Коран", "Поминание", "Вместе")
private val tabIcons = listOf(Icons.Outlined.Home, Icons.Outlined.MenuBook, Icons.Outlined.Schedule, Icons.Outlined.Groups)

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun HomeScreen(c: AppContainer, nav: NavController) {
    var tab by rememberSaveable { mutableIntStateOf(0) }
    val drawer = rememberDrawerState(DrawerValue.Closed)
    val scope = rememberCoroutineScope()
    fun pick(i: Int) = scope.launch { drawer.close(); tab = i }
    fun go(route: String) = scope.launch { drawer.close(); nav.navigate(route) }
    val dark = MaterialTheme.colorScheme.background.red < 0.3f
    val email = Cloud.email
    val who = email?.substringBefore('@')?.replaceFirstChar { it.uppercase() }
    val toggleTheme = { c.prefs.setThemeMode(if (dark) ThemeMode.Light else ThemeMode.Dark) }
    ModalNavigationDrawer(
        drawerState = drawer,
        drawerContent = {
            ModalDrawerSheet(
                modifier = Modifier.padding(8.dp).width(320.dp), drawerShape = RoundedCornerShape(28.dp),
                drawerContainerColor = MaterialTheme.colorScheme.surface, drawerTonalElevation = 0.dp, windowInsets = WindowInsets(0),
            ) {
                Column(Modifier.statusBarsPadding().navigationBarsPadding().fillMaxHeight()) {
                    Row(Modifier.padding(horizontal = 24.dp, vertical = 20.dp), verticalAlignment = Alignment.CenterVertically) {
                        androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(R.drawable.az_quran), null, Modifier.size(44.dp))
                        Spacer(Modifier.width(14.dp))
                        Column {
                            Text("Сакина", style = MaterialTheme.typography.titleLarge)
                            Text("Коран, поминание, знания", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                    Column(Modifier.weight(1f).verticalScroll(rememberScrollState())) {
                        DrawerGroup("Основное")
                        DrawerRow("Главная", Icons.Outlined.Home, tab == 0) { pick(0) }
                        DrawerRow("Коран", Icons.Outlined.MenuBook, tab == 1) { pick(1) }
                        DrawerRow("Поминание (азкары)", Icons.Outlined.Schedule, tab == 2) { pick(2) }
                        DrawerRow("Вместе", Icons.Outlined.Groups, tab == 3) { pick(3) }
                        DrawerRow("Имена Аллаха", Icons.Outlined.AutoAwesome) { go("names") }
                        DrawerRow("Хадисы", Icons.Outlined.Book) { go("hbooks") }
                        DrawerRow("Закладки", Icons.Outlined.BookmarkBorder) { go("bookmarks") }
                        DrawerGroup("Поклонение")
                        DrawerRow("Руководство по намазу", Icons.Outlined.Mosque) { go("salah") }
                        DrawerRow("Понимай свой намаз", Icons.Outlined.Translate) { go("understand") }
                        DrawerRow("Исламский календарь", Icons.Outlined.CalendarMonth) { go("calendar") }
                        DrawerRow("Хадисы о Рамадане", Icons.Outlined.NightsStay) { go("ramadan") }
                        DrawerRow("Указатели", Icons.Outlined.Explore) { go("guide") }
                        DrawerGroup("Поминание")
                        DrawerRow("Азкары утром", Icons.Outlined.WbSunny) { go("daily/0") }
                        DrawerRow("Азкары вечером", Icons.Outlined.DarkMode) { go("daily/1") }
                        DrawerRow("Дуа из Корана", Icons.Outlined.MenuBook) { go("azkar/${Content.QURAN_CHAPTER}") }
                        DrawerRow("Мои азкары", Icons.Outlined.EditNote) { go("azkarMine") }
                        DrawerGroup("Чтение")
                        DrawerRow("Красивое чтение", Icons.Outlined.GraphicEq) { go("selections") }
                        DrawerRow("Библиотека", Icons.Outlined.LocalLibrary) { go("library") }
                        DrawerRow("Все книги", Icons.Outlined.LibraryBooks) { go("books") }
                        DrawerRow("Чудеса Аллаха", Icons.Outlined.Public) { go("cosmos") }
                        DrawerRow("Слова учёных", Icons.Outlined.FormatQuote) { go("sayings") }
                        DrawerRow("Мудрость", Icons.Outlined.Lightbulb) { go("wisdom") }
                        DrawerGroup("Изучение")
                        DrawerRow("Учитель Корана", Icons.Outlined.School) { go("teacher") }
                        DrawerRow("Чтение с наставником", Icons.Outlined.AutoStories) { go("mentor") }
                        DrawerRow("Арабская грамматика", Icons.Outlined.Language) { go("grammar") }
                        DrawerRow("Личности ислама", Icons.Outlined.AccountBalance) { go("people") }
                        DrawerRow("Алфавит", Icons.Outlined.SortByAlpha) { go("alphabet") }
                        DrawerRow("Викторина", Icons.Outlined.Quiz) { go("quiz") }
                        DrawerRow("Открытка", Icons.Outlined.Image) { go("card") }
                        DrawerGroup("Напоминания")
                        DrawerRow("Мои напоминания", Icons.Outlined.Alarm) { go("tasks") }
                        DrawerRow("Уведомления без ограничений", Icons.Outlined.NotificationsActive) { go("permissions") }
                        DrawerGroup("Помощь")
                        val ctxH = androidx.compose.ui.platform.LocalContext.current
                        DrawerRow("Написать в поддержку", Icons.Outlined.MailOutline) { scope.launch { drawer.close(); app.sakina.reader.Support.write(ctxH) } }
                        Spacer(Modifier.height(8.dp))
                    }
                    Surface(
                        Modifier.padding(12.dp).fillMaxWidth().clickable { go("settings") }, shape = RoundedCornerShape(20.dp),
                        color = MaterialTheme.colorScheme.surface, border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                    ) {
                        Row(Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                            Box(Modifier.size(40.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) {
                                Text((who ?: "С").take(2).uppercase(), color = MaterialTheme.colorScheme.onPrimaryContainer, fontWeight = FontWeight.Bold)
                            }
                            Text(who ?: "Настройки и аккаунт", Modifier.weight(1f).padding(horizontal = 12.dp), maxLines = 1)
                            Icon(Icons.Outlined.Tune, "Настройки", tint = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
        },
    ) {
        BoxWithConstraints(Modifier.fillMaxSize()) {
            val wide = maxWidth >= 600.dp
            val panel = maxWidth >= 840.dp
            val actions: @Composable () -> Unit = {
                HeaderButton(Icons.Outlined.Search, "Поиск") { nav.navigate("search") }
                HeaderButton(if (dark) Icons.Outlined.LightMode else Icons.Outlined.DarkMode, "Тема", toggleTheme)
                HeaderButton(Icons.Outlined.NotificationsNone, "Уведомления") { nav.navigate("tasks") }
            }
            Row(Modifier.fillMaxSize()) {
                IosScaffold(
                    modifier = Modifier.weight(1f),
                    containerColor = MaterialTheme.colorScheme.background,
                    topBar = {
                        Row(Modifier.statusBarsPadding().padding(horizontal = 16.dp, vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
                            HeaderButton(Icons.Outlined.Menu, "Меню") { scope.launch { drawer.open() } }
                            androidx.compose.animation.AnimatedContent(
                                if (tab == 0) (if (wide) (if (who != null) "Ассаламу алейкум, $who" else "Ассаламу алейкум") else (who ?: "Сакина")) else tabTitles[tab],
                                Modifier.weight(1f).padding(horizontal = 14.dp), label = "title",
                                transitionSpec = { (androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(280, 90)) + androidx.compose.animation.slideInVertically(androidx.compose.animation.core.tween(380, easing = Motion.ease)) { it / 3 }) togetherWith androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(120)) },
                            ) { t -> Text(t, maxLines = 1, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis, style = MaterialTheme.typography.titleLarge) }
                            if (!wide) Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) { actions() }
                        }
                    },
                    bottomBar = {
                        Column {
                            MiniPlayer(c, nav)
                            if (!wide) {
                                HorizontalDivider(color = MaterialTheme.colorScheme.outline)
                                NavigationBar(containerColor = MaterialTheme.colorScheme.surface, tonalElevation = 0.dp) {
                                    tabTitles.forEachIndexed { i, t ->
                                        NavigationBarItem(selected = tab == i, onClick = { tab = i }, icon = { val sc by androidx.compose.animation.core.animateFloatAsState(if (tab == i) 1.18f else 1f, Motion.pop, label = "tabIcon"); Icon(tabIcons[i], t, Modifier.graphicsLayer { scaleX = sc; scaleY = sc }) }, label = { Text(t, maxLines = 1, style = MaterialTheme.typography.labelSmall) },
                                            colors = NavigationBarItemDefaults.colors(indicatorColor = Color.Transparent, selectedIconColor = MaterialTheme.colorScheme.primary, selectedTextColor = MaterialTheme.colorScheme.primary, unselectedIconColor = MaterialTheme.colorScheme.onSurfaceVariant, unselectedTextColor = MaterialTheme.colorScheme.onSurfaceVariant))
                                    }
                                }
                            }
                        }
                    },
                ) { pad ->
                    Box(Modifier.padding(pad).fillMaxSize(), contentAlignment = Alignment.TopCenter) {
                        Box(Modifier.widthIn(max = if (panel) 1100.dp else 820.dp).fillMaxSize()) {
                            val reducedM = app.sakina.reader.ui.rememberReducedMotion()
                            androidx.compose.animation.AnimatedContent(tab, Modifier.fillMaxSize(), label = "tab", transitionSpec = {
                                val sp = androidx.compose.animation.core.tween<androidx.compose.ui.unit.IntOffset>(320, easing = androidx.compose.animation.core.CubicBezierEasing(0.32f, 0.72f, 0f, 1f))
                                val fs = androidx.compose.animation.core.tween<Float>(260)
                                if (reducedM) androidx.compose.animation.EnterTransition.None togetherWith androidx.compose.animation.ExitTransition.None
                                else if (targetState > initialState) (androidx.compose.animation.slideInHorizontally(sp) { it / 4 } + androidx.compose.animation.fadeIn(fs)) togetherWith (androidx.compose.animation.slideOutHorizontally(sp) { -it / 4 } + androidx.compose.animation.fadeOut(fs))
                                else (androidx.compose.animation.slideInHorizontally(sp) { -it / 4 } + androidx.compose.animation.fadeIn(fs)) togetherWith (androidx.compose.animation.slideOutHorizontally(sp) { it / 4 } + androidx.compose.animation.fadeOut(fs))
                            }) { tabNow -> when (tabNow) {
                                0 -> Box(Modifier.fillMaxSize().swipeNav({ tab = 1 }, {})) { TodayTab(c, nav) { tab = it } }
                                1 -> QuranTab(c, nav, { tab = 2 }, { tab = 0 })
                                2 -> AzkarTab(c, nav, { tab = 3 }, { tab = 1 })
                                else -> Box(Modifier.fillMaxSize().swipeNav({}, { tab = 2 })) { TogetherTab(nav) }
                            } }
                        }
                    }
                }
                if (wide) {
                    // Справа: поиск, тема, уведомления сверху; разделы внизу.
                    Column(
                        Modifier.width(104.dp).fillMaxHeight().background(MaterialTheme.colorScheme.background).statusBarsPadding().navigationBarsPadding().padding(vertical = 10.dp),
                        horizontalAlignment = Alignment.CenterHorizontally,
                    ) {
                        Column(verticalArrangement = Arrangement.spacedBy(10.dp), horizontalAlignment = Alignment.CenterHorizontally) { actions() }
                        Spacer(Modifier.weight(1f))
                        Column(verticalArrangement = Arrangement.spacedBy(14.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                            tabTitles.forEachIndexed { i, t ->
                                val col by androidx.compose.animation.animateColorAsState(if (tab == i) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant, androidx.compose.animation.core.tween(280), label = "railCol")
                                val sc by androidx.compose.animation.core.animateFloatAsState(if (tab == i) 1.16f else 1f, Motion.pop, label = "railScale")
                                val src = remember { androidx.compose.foundation.interaction.MutableInteractionSource() }
                                Column(Modifier.width(88.dp).pressScale(src, 0.92f).clip(RoundedCornerShape(16.dp)).clickable(src, null) { tab = i }.padding(vertical = 8.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                                    Icon(tabIcons[i], t, tint = col, modifier = Modifier.size(30.dp).graphicsLayer { scaleX = sc; scaleY = sc })
                                    Text(t, color = col, style = MaterialTheme.typography.labelSmall, maxLines = 1)
                                }
                            }
                        }
                        Spacer(Modifier.height(8.dp))
                    }
                }
            }
        }
    }
}

@Composable
private fun HeaderButton(icon: ImageVector, desc: String, onClick: () -> Unit) {
    val src = remember { androidx.compose.foundation.interaction.MutableInteractionSource() }
    Surface(onClick = onClick, modifier = Modifier.size(48.dp).pressScale(src, 0.9f), interactionSource = src, shape = RoundedCornerShape(16.dp), color = MaterialTheme.colorScheme.surface, border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)) {
        Box(contentAlignment = Alignment.Center) {
            // смена значка (луна ↔ солнце) — плавное превращение
            androidx.compose.animation.Crossfade(icon, animationSpec = androidx.compose.animation.core.tween(300), label = "hdr") { ic -> Icon(ic, desc, tint = MaterialTheme.colorScheme.onSurface, modifier = Modifier.size(24.dp)) }
        }
    }
}

@Composable
private fun DrawerGroup(title: String) =
    Text(title.uppercase(), Modifier.padding(start = 28.dp, top = 18.dp, bottom = 6.dp), style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, letterSpacing = 1.sp)

@Composable
private fun DrawerRow(title: String, icon: ImageVector, selected: Boolean = false, onClick: () -> Unit) {
    NavigationDrawerItem(
        label = { Text(title, style = MaterialTheme.typography.bodyMedium) }, icon = { Icon(icon, null, modifier = Modifier.size(22.dp)) }, selected = selected, onClick = onClick,
        modifier = Modifier.padding(horizontal = 12.dp).height(46.dp),
        colors = NavigationDrawerItemDefaults.colors(selectedContainerColor = MaterialTheme.colorScheme.primaryContainer, unselectedContainerColor = Color.Transparent, selectedIconColor = MaterialTheme.colorScheme.primary, selectedTextColor = MaterialTheme.colorScheme.onSurface, unselectedIconColor = MaterialTheme.colorScheme.onSurfaceVariant, unselectedTextColor = MaterialTheme.colorScheme.onSurface),
    )
}

@Composable
private fun TogetherTab(nav: NavController) {
    data class Item(val icon: Int, val title: String, val sub: String, val route: String)
    val items = listOf(
        Item(R.drawable.sec_card, "Открытка", "Оформите аят или хадис и поделитесь с близкими", "card"),
        Item(R.drawable.sec_quiz, "Викторина", "Проверьте знания и сыграйте вместе с семьёй", "quiz"),
        Item(R.drawable.sec_people, "Личности ислама", "Пророки, сподвижники и учёные", "people"),
        Item(R.drawable.sec_wisdom, "Мудрость", "Мудрые слова на каждый день", "wisdom"),
        Item(R.drawable.sec_sayings, "Слова учёных", "Наставления и напоминания", "sayings"),
    )
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        items(items) { it ->
            SCard(onClick = { nav.navigate(it.route) }) {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(it.icon), null, Modifier.size(56.dp))
                    Column(Modifier.weight(1f).padding(start = 14.dp)) {
                        Text(it.title, style = MaterialTheme.typography.titleMedium)
                        Text(it.sub, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                    Icon(Icons.Outlined.ChevronRight, null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
        }
    }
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
        item { NotifyBanner(nav) }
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
                            SmoothRing(progress = { seconds / (prefs.goalMinutes * 60f) }, Modifier.fillMaxSize(), strokeWidth = 8.dp, trackColor = MaterialTheme.colorScheme.primaryContainer)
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
                SmoothBar(progress = { streak / next.toFloat() }, Modifier.fillMaxWidth().height(8.dp), trackColor = MaterialTheme.colorScheme.primaryContainer)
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
                Text(Content.duaChapterTitles.getOrElse(ch - 1) { "" })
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
private fun QuranTab(c: AppContainer, nav: NavController, toNext: () -> Unit, toPrev: () -> Unit) {
    var mode by rememberSaveable { mutableIntStateOf(0) }
    var goTo by remember { mutableStateOf(false) }
    val chrono = remember { Db.ints("poryadok_snisposlaniya").mapNotNull { n -> Quran.suras.getOrNull(n - 1) } }
    Column(Modifier.fillMaxSize().swipeNav({ if (mode < 4) mode++ else toNext() }, { if (mode > 0) mode-- else toPrev() })) {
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
                        Text(d.title)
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
private fun AzkarTab(c: AppContainer, nav: NavController, toNext: () -> Unit, toPrev: () -> Unit) {
    var mode by rememberSaveable { mutableIntStateOf(1) }
    val open = remember { mutableStateMapOf<Int, Boolean>() }
    var query by rememberSaveable { mutableStateOf("") }
    Column(Modifier.fillMaxSize().swipeNav({ if (mode < 3) mode++ else toNext() }, { if (mode > 0) mode-- else toPrev() })) {
        Row(Modifier.padding(horizontal = 16.dp, vertical = 4.dp).horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            listOf("Все", "Группы", "Картинки", "Раббана").forEachIndexed { i, t -> Pill(t, mode == i) { mode = i } }
            EmojiChip("Мои азкары", R.drawable.sec_card) { nav.navigate("azkarMine") }
        }
        when (mode) {
            0 -> {
                OutlinedTextField(query, { query = it }, Modifier.fillMaxWidth().padding(horizontal = 16.dp), placeholder = { Text("Поиск по названиям") }, singleLine = true, leadingIcon = { Icon(Icons.Rounded.Search, null) })
                val all = azkarEntries().filter { query.isBlank() || it.title.contains(query, ignoreCase = true) }
                LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    items(all) { e ->
                        SCard(onClick = { nav.navigate(e.route) }) {
                            Row(verticalAlignment = Alignment.CenterVertically) { NumberBadge(e.chapter); Text(e.title, Modifier.padding(start = 14.dp)) }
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
                                ExpandChevron(open[gi] == true)
                            }
                            Reveal(open[gi] == true) {
                                Column {
                                    Spacer(Modifier.height(8.dp))
                                    g.chapters.forEach { ch ->
                                        azkarEntries().filter { it.chapter == ch }.forEach { e ->
                                            Text(e.title, Modifier.fillMaxWidth().clip(RoundedCornerShape(10.dp)).clickable { nav.navigate(e.route) }.padding(vertical = 10.dp, horizontal = 4.dp))
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            2 -> {
                val pics = remember { azkarPics() }
                androidx.compose.foundation.lazy.grid.LazyVerticalGrid(
                    androidx.compose.foundation.lazy.grid.GridCells.Fixed(3), contentPadding = PaddingValues(12.dp),
                    horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp),
                ) {
                    items(pics.size) { i ->
                        val e = pics[i]
                        val src = remember { androidx.compose.foundation.interaction.MutableInteractionSource() }
                        Surface(
                            onClick = { nav.navigate(e.route) }, shape = RoundedCornerShape(20.dp), color = MaterialTheme.colorScheme.surface,
                            border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                            interactionSource = src,
                            modifier = Modifier.fillMaxWidth().height(150.dp).appear(i % 12 / 3).pressScale(src, 0.94f),
                        ) {
                            Column(Modifier.padding(horizontal = 6.dp, vertical = 10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                                androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(e.icon), null, Modifier.size(76.dp))
                                Spacer(Modifier.height(8.dp))
                                Text(e.title, maxLines = 3, textAlign = androidx.compose.ui.text.style.TextAlign.Center, style = MaterialTheme.typography.bodySmall, lineHeight = 15.sp)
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
        Entry("Чудеса Аллаха и то, что Он создал", "От Земли до края видимой Вселенной", Icons.Rounded.Public, "cosmos"),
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
    Surface(tonalElevation = 0.dp, border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline), color = MaterialTheme.colorScheme.surface, modifier = Modifier.navigationBarsPadding()) {
        Row(Modifier.fillMaxWidth().clickable { nav.navigate("reader/${cur.sura}/${cur.aya}") }.padding(horizontal = 12.dp, vertical = 6.dp), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text("${Quran.sura(cur.sura).transcription}, аят ${cur.aya}", maxLines = 1)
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
                        if (book != null) ExpandChevron(open[gi] == true)
                    }
                    if (book != null) Reveal(open[gi] == true) {
                        Column {
                            Spacer(Modifier.height(8.dp))
                            book.chapters.forEachIndexed { i, ch ->
                                Text(RichText.parse(ch, link), Modifier.fillMaxWidth().clip(RoundedCornerShape(10.dp)).clickable { nav.navigate("bookRead/${book.id}/$i") }.padding(vertical = 10.dp, horizontal = 4.dp))
                            }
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
    class Item(val icon: Int, val label: String, val go: () -> Unit)
    val azkar = listOf(
        Item(R.drawable.az_morning, "Азкары утром") { nav.navigate("daily/0") },
        Item(R.drawable.az_evening, "Азкары вечером") { nav.navigate("daily/1") },
        Item(R.drawable.az_quran, "Дуа из Корана") { nav.navigate("azkar/${Content.QURAN_CHAPTER}") },
        Item(R.drawable.az_shield, "Крепость") { onTab(2) },
    )
    val read = listOf(
        Item(R.drawable.az_quran, "Коран") { onTab(1) },
        Item(R.drawable.sec_hadith, "Хадисы") { nav.navigate("hbooks") },
        Item(R.drawable.sec_names, "Имена") { nav.navigate("names") },
        Item(R.drawable.sec_guide, "Указатели") { nav.navigate("guide") },
        Item(R.drawable.sec_ramadan, "Рамадан") { nav.navigate("ramadan") },
    )
    val learn = listOf(
        Item(R.drawable.sec_library, "Библиотека") { nav.navigate("library") },
        Item(R.drawable.sec_bookm, "Книги") { nav.navigate("books") },
        Item(R.drawable.sec_quiz, "Викторина") { nav.navigate("quiz") },
        Item(R.drawable.sec_alpha, "Алфавит") { nav.navigate("alphabet") },
        Item(R.drawable.sec_audio, "Красивое чтение") { nav.navigate("selections") },
        Item(R.drawable.sec_teacher, "Учитель Корана") { nav.navigate("teacher") },
        Item(R.drawable.sec_mentor, "Чтение с наставником") { nav.navigate("mentor") },
        Item(R.drawable.sec_grammar, "Арабская грамматика") { nav.navigate("grammar") },
        Item(R.drawable.sec_people, "Личности ислама") { nav.navigate("people") },
    )
    val more = listOf(
        Item(R.drawable.sec_calendar, "Календарь") { nav.navigate("calendar") },
        Item(R.drawable.az_prayerstart, "Руководство по намазу") { nav.navigate("salah") },
        Item(R.drawable.sec_wisdom, "Мудрость") { nav.navigate("wisdom") },
        Item(R.drawable.sec_cosmos, "Чудеса Аллаха") { nav.navigate("cosmos") },
        Item(R.drawable.sec_card, "Своя карточка") { Cards.open(CardContent("")) },
        Item(R.drawable.sec_sayings, "Слова учёных") { nav.navigate("sayings") },
    )
    val sections = listOf("Азкары" to azkar, "Читать" to read, "Учиться" to learn, "Ещё" to more)
    var filter by rememberSaveable { mutableIntStateOf(-1) }
    Column {
        Box(
            Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp))
                .background(MaterialTheme.colorScheme.surface).border(1.dp, MaterialTheme.colorScheme.outline, RoundedCornerShape(24.dp))
                .clickable { nav.navigate("reader/${c.prefs.lastSura}/${c.prefs.lastAya}") }.padding(horizontal = 22.dp, vertical = 20.dp),
        ) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text(hijriLabel(), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(8.dp))
                    Text("Продолжить чтение", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text("${Quran.sura(c.prefs.lastSura).transcription}, аят ${c.prefs.lastAya}", style = MaterialTheme.typography.titleLarge)
                }
                Box(Modifier.size(56.dp).clip(CircleShape).background(MaterialTheme.colorScheme.primary), contentAlignment = Alignment.Center) {
                    Icon(Icons.Rounded.PlayArrow, "Продолжить", tint = Color.White, modifier = Modifier.size(32.dp))
                }
            }
        }
        Row(Modifier.fillMaxWidth().horizontalScroll(rememberScrollState()).padding(vertical = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            FilterChip(filter == -1, { filter = -1 }, { Text("Всё") }, shape = RoundedCornerShape(20.dp))
            sections.forEachIndexed { i, (t, _) -> FilterChip(filter == i, { filter = if (filter == i) -1 else i }, { Text(t) }, shape = RoundedCornerShape(20.dp)) }
        }
        BoxWithConstraints(Modifier.fillMaxWidth()) {
            val cols = (maxWidth / 92.dp).toInt().coerceIn(3, 6)
            Column {
                sections.forEachIndexed { si, (title, items) ->
                    if (filter == -1 || filter == si) {
                        Text(title, Modifier.padding(top = 10.dp, bottom = 8.dp), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        items.chunked(cols).forEach { row ->
                            Row(Modifier.fillMaxWidth().padding(bottom = 10.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                                row.forEach { it ->
                                    Card(it.go, Modifier.weight(1f).height(112.dp), shape = RoundedCornerShape(20.dp), colors = CardDefaults.cardColors(containerColor = MaterialTheme.colorScheme.surface), elevation = CardDefaults.cardElevation(0.dp), border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline)) {
                                        Column(Modifier.fillMaxSize().padding(horizontal = 4.dp, vertical = 8.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                                            androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(it.icon), null, Modifier.size(58.dp))
                                            Spacer(Modifier.height(6.dp))
                                            Text(it.label, style = MaterialTheme.typography.labelMedium, fontWeight = FontWeight.SemiBold, textAlign = androidx.compose.ui.text.style.TextAlign.Center, maxLines = 2, lineHeight = 15.sp)
                                        }
                                    }
                                }
                                repeat(cols - row.size) { Spacer(Modifier.weight(1f)) }
                            }
                        }
                    }
                }
            }
        }
    }
}

@Composable
private fun EmojiChip(label: String, icon: Int, onClick: () -> Unit) {
    AssistChip(onClick, { Text(label) }, shape = RoundedCornerShape(20.dp),
        leadingIcon = { androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(icon), null, Modifier.size(24.dp)) })
}


private class AzkarEntry(val chapter: Int, val title: String, val route: String, val icon: Int)

/** Chapter 27 «Утром и вечером» is split into two separate entries; everything else is one entry per chapter. */
private fun azkarEntries(): List<AzkarEntry> = buildList {
    Content.duaChapterShort.forEachIndexed { i, t ->
        val n = i + 1
        if (n == 27) {
            add(AzkarEntry(n, "Азкары утром", "daily/0", R.drawable.az_morning))
            add(AzkarEntry(n, "Азкары вечером", "daily/1", R.drawable.az_evening))
        } else add(AzkarEntry(n, t, "azkar/$n", AzkarEmoji.of(n)))
    }
}




/** Режим «Картинки»: набор и порядок как в старом приложении; иконки свои, единым стилем. */
private fun azkarPics(): List<AzkarEntry> {
    fun ch(n: Int, icon: Int) = AzkarEntry(n, Content.duaChapterShort.getOrElse(n - 1) { "" }, "azkar/$n", icon)
    return listOf(
        AzkarEntry(27, "Утром", "daily/0", R.drawable.az_morning),
        AzkarEntry(27, "Вечером", "daily/1", R.drawable.az_evening),
        AzkarEntry(Content.QURAN_CHAPTER, "Дуа из Корана", "azkar/${Content.QURAN_CHAPTER}", R.drawable.az_quran),
        AzkarEntry(Content.MORE_CHAPTER, "Дуа пророка ﷺ", "azkar/${Content.MORE_CHAPTER}", R.drawable.az_prophet),
        AzkarEntry(0, "Рук'я ★", "book/rukya", R.drawable.az_ruqya),
        ch(115, R.drawable.az_kaaba), ch(129, R.drawable.az_repent), ch(130, R.drawable.az_zikr),
        ch(1, R.drawable.az_wake), ch(8, R.drawable.az_wudu), ch(69, R.drawable.az_eat), ch(10, R.drawable.az_exithome),
        ch(95, R.drawable.az_ride), ch(98, R.drawable.az_market), ch(53, R.drawable.az_calamity),
        ch(96, R.drawable.az_travel), ch(13, R.drawable.az_mosquein), ch(15, R.drawable.az_azan),
        ch(16, R.drawable.az_prayerstart), ch(25, R.drawable.az_taslim), ch(21, R.drawable.az_sujud),
        ch(14, R.drawable.az_mosqueout), ch(11, R.drawable.az_homein), ch(28, R.drawable.az_sleep),
        ch(48, R.drawable.az_kids), ch(49, R.drawable.az_sick), ch(124, R.drawable.az_pain),
        ch(80, R.drawable.az_wedding), ch(67, R.drawable.az_moon), ch(61, R.drawable.az_wind),
        ch(64, R.drawable.az_rain), ch(26, R.drawable.az_istikhara), ch(62, R.drawable.az_thunder),
        ch(35, R.drawable.az_grief), ch(42, R.drawable.az_shield), ch(36, R.drawable.az_enemy),
        ch(123, R.drawable.az_joy), ch(34, R.drawable.az_worry), ch(68, R.drawable.az_iftar), ch(91, R.drawable.az_debt),
    )
}
