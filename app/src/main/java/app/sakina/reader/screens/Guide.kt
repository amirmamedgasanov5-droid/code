package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.ExpandLess
import androidx.compose.material.icons.rounded.ExpandMore
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

/** Темы «Пророки» — ссылки на отрывки Корана (сура, от, до). */
object Prophets {
    class Topic(val name: String, val refs: List<Triple<Int, Int, Int>>)

    private fun t(name: String, vararg r: String) = Topic(name, r.map {
        val (s, a) = it.split(":"); val (f, to) = if ("-" in a) a.split("-").let { p -> p[0].toInt() to p[1].toInt() } else a.toInt().let { x -> x to x }
        Triple(s.toInt(), f, to)
    })

    val all = listOf(
        t("Адам", "2:30-39", "7:11-25", "15:26-44", "20:115-123", "38:71-85"),
        t("Идрис", "19:56-57", "21:85"),
        t("Нух", "7:59-64", "11:25-49", "23:23-30", "26:105-122", "71:1-28"),
        t("Худ", "7:65-72", "11:50-60", "26:123-140"),
        t("Салих", "7:73-79", "11:61-68", "26:141-159"),
        t("Ибрахим", "2:124-129", "2:258-260", "6:74-83", "14:35-41", "19:41-50", "21:51-70", "37:83-113"),
        t("Исмаиль", "19:54-55", "2:125-127", "37:101-107"),
        t("Исхак", "11:69-73", "37:112-113"),
        t("Лут", "7:80-84", "11:77-83", "26:160-175", "27:54-58"),
        t("Якуб", "2:132-133", "12:4-6", "12:84-87", "12:93-98"),
        t("Юсуф", "12:4-6", "12:23-34", "12:99-101"),
        t("Шуайб", "7:85-93", "11:84-95", "26:176-191"),
        t("Айюб", "21:83-84", "38:41-44"),
        t("Муса", "20:9-24", "28:7-14", "28:29-35", "7:143-145"),
        t("Харун", "7:142", "20:29-36", "20:90-94"),
        t("Дауд", "21:78-80", "34:10-11", "38:17-26"),
        t("Сулейман", "21:78-82", "27:15-19", "38:30-40"),
        t("Юнус", "10:98", "21:87-88", "37:139-148", "68:48-50"),
        t("Закария", "3:37-41", "19:2-11", "21:89-90"),
        t("Яхья", "3:39", "19:12-15"),
        t("Иса", "3:45-51", "5:110-118", "19:27-36"),
        t("Зуль-Кифль", "21:85-86", "38:48"),
        t("Ильяс", "6:85", "37:123-132"),
        t("Аль-Ясаа", "6:86", "38:48"),
        t("Мухаммад ﷺ", "3:144", "33:40", "48:29", "61:6"),
    )
}

@Composable
fun GuideScreen(c: AppContainer, nav: NavController) {
    val tabs = listOf("Сира", "Шахада", "Таухид", "Ширк", "Дуа", "Коран", "Суджуд", "Раскрытие груди", "Основы")
    var tab by rememberSaveable { mutableIntStateOf(0) }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Указатели", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad)) {
            ScrollableTabRow(selectedTabIndex = tab, edgePadding = 8.dp, containerColor = MaterialTheme.colorScheme.surface) {
                tabs.forEachIndexed { i, t -> Tab(selected = tab == i, onClick = { tab = i }, text = { Text(t, maxLines = 1) }) }
            }
            when (tab) {
                0 -> BookGroups(nav, listOf("Пророк ﷺ" to "sira", "Три первых халифа" to "sahabi"), true)
                1 -> BookGroups(nav, listOf(null to "shahada"), false)
                2 -> BookGroups(nav, listOf(null to "tauhid"), false)
                3 -> BookGroups(nav, listOf("Ширк" to "shirk", "Мольба не к Аллаху" to "shirkdua"), true)
                4 -> BookGroups(nav, listOf("Пророки" to "duaprophets", "Мусульмане" to "duamuslim", "Остальное" to "duaother"), true)
                5 -> ProphetList(nav)
                6 -> BookGroups(nav, listOf(null to "sudjud"), false)
                7 -> BookGroups(nav, listOf(null to "opengrud"), false)
                else -> BookGroups(nav, listOf(null to "osnoveri"), false)
            }
        }
    }
}

@Composable
private fun GroupHeader(title: String, open: Boolean, onClick: () -> Unit) {
    Row(Modifier.fillMaxWidth().clickable(onClick = onClick).padding(horizontal = 16.dp, vertical = 14.dp), verticalAlignment = Alignment.CenterVertically) {
        Icon(if (open) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore, null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
        Text(title, Modifier.weight(1f), textAlign = TextAlign.Center, fontWeight = FontWeight.SemiBold)
        Spacer(Modifier.width(24.dp))
    }
    HorizontalDivider(color = MaterialTheme.colorScheme.outline)
}

@Composable
private fun BookGroups(nav: NavController, groups: List<Pair<String?, String>>, collapsible: Boolean) {
    val open = remember { mutableStateMapOf<String, Boolean>() }
    LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(bottom = 24.dp)) {
        groups.forEach { (title, id) ->
            val book = Content.books.firstOrNull { it.id == id } ?: return@forEach
            val shown = !collapsible || open[id] == true
            if (title != null) item(key = "h$id") { GroupHeader(title, shown) { open[id] = !shown } }
            if (shown) itemsIndexed(book.chapters, key = { i, _ -> "$id$i" }) { i, ch ->
                Row(Modifier.fillMaxWidth().clickable { nav.navigate("bookRead/$id/$i") }.padding(horizontal = 16.dp, vertical = 12.dp), verticalAlignment = Alignment.CenterVertically) {
                    Text("${i + 1}", Modifier.width(32.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text(RichText.plain(ch), style = MaterialTheme.typography.bodyLarge)
                }
                HorizontalDivider(Modifier.padding(start = 48.dp), color = MaterialTheme.colorScheme.outline.copy(alpha = 0.5f))
            }
        }
    }
}

@Composable
private fun ProphetList(nav: NavController) {
    var open by rememberSaveable { mutableStateOf(true) }
    LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(bottom = 24.dp)) {
        item { GroupHeader("Пророки", open) { open = !open } }
        if (open) itemsIndexed(Prophets.all) { i, p ->
            Row(Modifier.fillMaxWidth().clickable { nav.navigate("prophet/$i") }.padding(horizontal = 20.dp, vertical = 13.dp), verticalAlignment = Alignment.CenterVertically) {
                Box(Modifier.size(7.dp).clip(RoundedCornerShape(50)).background(MaterialTheme.colorScheme.primary))
                Text(p.name, Modifier.padding(start = 14.dp), style = MaterialTheme.typography.bodyLarge)
            }
            HorizontalDivider(Modifier.padding(start = 40.dp), color = MaterialTheme.colorScheme.outline.copy(alpha = 0.5f))
        }
    }
}

@Composable
fun ProphetScreen(c: AppContainer, nav: NavController, index: Int) {
    val p = Prophets.all[index]
    val link = MaterialTheme.colorScheme.primary
    val arabicStyle = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize - 2).sp, lineHeight = (c.prefs.arabicSize * 1.7f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(p.name, onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(bottom = 32.dp)) {
            item {
                Box(Modifier.fillMaxWidth().height(120.dp).background(Brush.linearGradient(listOf(barColor(), MaterialTheme.colorScheme.primary))), contentAlignment = Alignment.BottomStart) {
                    Text(p.name, Modifier.padding(16.dp), color = Color.White, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold)
                }
            }
            itemsIndexed(p.refs) { _, (sura, from, toRaw) ->
                val info = Quran.sura(sura)
                val to = toRaw.coerceAtMost(info.ayahCount)
                Column(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 14.dp)) {
                    Text("${info.transcription} - ${info.meaning} : ${if (from == to) "$from" else "$from - $to"}", Modifier.fillMaxWidth(), textAlign = TextAlign.Center, style = MaterialTheme.typography.labelLarge, color = link, fontWeight = FontWeight.SemiBold)
                    Spacer(Modifier.height(10.dp))
                    for (a in from..to) {
                        RtlText(RichText.parse(Quran.arabic(Script.Tajweed, sura, a), link, true) + androidx.compose.ui.text.AnnotatedString(" ﴿${arabicNumber(a)}﴾"), style = arabicStyle)
                        Spacer(Modifier.height(4.dp))
                        Text(RichText.parse(Quran.translated(c.prefs.mainTranslation, sura, a), link), style = MaterialTheme.typography.bodyLarge)
                        Spacer(Modifier.height(10.dp))
                    }
                    TextButton({ nav.navigate("reader/$sura/$from") }, contentPadding = PaddingValues(0.dp)) { Text("Перейти к аяту") }
                    HorizontalDivider(color = MaterialTheme.colorScheme.outline)
                }
            }
        }
    }
}

internal class Letter(val ch: String, val name: String, val sound: String, val joins: Boolean = true)

internal val letters = listOf(
    Letter("ا", "Алиф", "а / гортанная смычка", false), Letter("ب", "Ба", "б"), Letter("ت", "Та", "т"), Letter("ث", "Са", "с (межзубный)"),
    Letter("ج", "Джим", "дж"), Letter("ح", "Ха", "х (глубокий, глухой)"), Letter("خ", "Хо", "х (хриплый)"), Letter("د", "Даль", "д", false),
    Letter("ذ", "Заль", "з (межзубный)", false), Letter("ر", "Ра", "р", false), Letter("ز", "Зай", "з", false), Letter("س", "Син", "с"),
    Letter("ش", "Шин", "ш"), Letter("ص", "Сад", "с (тяжёлый)"), Letter("ض", "Дад", "д (тяжёлый)"), Letter("ط", "То", "т (тяжёлый)"),
    Letter("ظ", "Зо", "з (тяжёлый, межзубный)"), Letter("ع", "Айн", "гортанный «ъ»"), Letter("غ", "Гайн", "г (картавый)"), Letter("ف", "Фа", "ф"),
    Letter("ق", "Каф", "к (глубокий)"), Letter("ك", "Кяф", "к"), Letter("ل", "Лям", "л"), Letter("م", "Мим", "м"),
    Letter("ن", "Нун", "н"), Letter("ه", "Ха", "х (лёгкий)"), Letter("و", "Вав", "в / у", false), Letter("ي", "Йа", "й / и"),
)

@Composable
fun AlphabetScreen(nav: NavController) {
    val big = MaterialTheme.typography.headlineMedium.copy(fontFamily = ArabicFont, fontSize = 30.sp, fontWeight = FontWeight.Normal)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Алфавит", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            item { Text("28 букв арабского письма. Справа налево: отдельная форма, начало, середина, конец слова.", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.bodySmall) }
            itemsIndexed(letters) { i, l ->
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(i + 1)
                        Column(Modifier.padding(start = 12.dp).weight(1f)) {
                            Text(l.name, fontWeight = FontWeight.SemiBold)
                            Text(l.sound, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
                            Row(horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                                Text(l.ch, style = big)
                                if (l.joins) { Text("‍${l.ch}", style = big); Text("‍${l.ch}‍", style = big); Text("${l.ch}‍", style = big) }
                                else Text("‍${l.ch}", style = big)
                            }
                        }
                    }
                }
            }
        }
    }
}
