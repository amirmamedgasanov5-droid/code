package app.sakina.reader.screens

import app.sakina.reader.ui.Text

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

private val refRegex = Regex("^\\s*(\\d+),(\\d+)\\s*$")

/** Renders a mixed list of paragraphs and "sura,aya" quotations. */
@Composable
fun MixedContent(items: List<String>, nav: NavController, links: LinkHandler, c: AppContainer?) {
    val link = MaterialTheme.colorScheme.primary
    val script = c?.prefs?.script ?: Script.Tajweed
    val trans = c?.prefs?.translations?.firstOrNull() ?: Translation.Kuliev
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        itemsIndexed(items) { _, raw ->
            val m = refRegex.find(raw)
            if (raw.isBlank()) return@itemsIndexed
            if (m != null) {
                val s = m.groupValues[1].toInt(); val a = m.groupValues[2].toInt()
                if (s in 1..114 && a in 1..Quran.sura(s).ayahCount) {
                    SCard(onClick = { nav.navigate("reader/$s/$a") }) {
                        Text("${Quran.sura(s).transcription} · $s:$a", style = MaterialTheme.typography.labelLarge, color = link)
                        Spacer(Modifier.height(6.dp))
                        RtlText(RichText.parse(Quran.arabic(script, s, a), link, script == Script.Tajweed), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                        Spacer(Modifier.height(6.dp))
                        Text(RichText.parse(Quran.translated(trans, s, a), link))
                    }
                }
            } else {
                RichLinkText(RichText.parse(raw, link), style = MaterialTheme.typography.bodyLarge.copy(lineHeight = 26.sp), onLink = links::open)
            }
        }
    }
}

// ---- Names -------------------------------------------------------------------------------------

@Composable
fun NamesScreen(nav: NavController) {
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("99 имён Аллаха", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) { NamesList(nav) }
    }
}

@Composable
fun NamesList(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    run {
        LazyColumn(Modifier, contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    SCard(Modifier.weight(1f), onClick = { nav.navigate("quiz") }) { Icon(Icons.Rounded.Quiz, null, tint = link); Text("Викторина", fontWeight = FontWeight.SemiBold) }
                    SCard(Modifier.weight(1f), onClick = { nav.navigate("name/1") }) { Icon(Icons.Rounded.Star, null, tint = link); Text("Читать по порядку", fontWeight = FontWeight.SemiBold) }
                }
            }
            items(Content.names) { n ->
                SCard(onClick = { nav.navigate("name/${n.index}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(n.index)
                        Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                            Text(RichText.parse(n.translit, link), style = MaterialTheme.typography.titleMedium)
                            Text(n.meaning, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Text(n.arabic, fontFamily = ArabicFont, fontSize = 26.sp, color = link)
                        val ctx = androidx.compose.ui.platform.LocalContext.current
                        IconButton({ NameAudio.play(ctx, n.index) }) { Icon(Icons.Rounded.VolumeUp, "Произношение", tint = link) }
                    }
                }
            }
        }
    }
}

@Composable
fun NameScreen(c: AppContainer, nav: NavController, index: Int) {
    val n = Content.names[index - 1]
    val link = MaterialTheme.colorScheme.primary
    val links = rememberLinks(nav)
    val body = remember(index) { Content.nameContent(index) }
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(n.meaning, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad)) {
            SCard(Modifier.padding(16.dp)) {
                Text(n.arabic, Modifier.fillMaxWidth(), fontFamily = ArabicFont, fontSize = 48.sp, color = link, textAlign = TextAlign.Center)
                Text(RichText.parse(n.translit, link), Modifier.fillMaxWidth(), textAlign = TextAlign.Center, style = MaterialTheme.typography.titleMedium)
                val ctx = androidx.compose.ui.platform.LocalContext.current
                OutlinedButton({ NameAudio.play(ctx, index) }, Modifier.align(Alignment.CenterHorizontally)) { Icon(Icons.Rounded.VolumeUp, null); Spacer(Modifier.width(8.dp)); Text("Послушать имя") }
            }
            MixedContent(body.map { it.replace(',', ',') }, nav, links, c)
        }
    }
    FootnoteDialog(links)
}

@Composable
fun QuizScreen(nav: NavController) {
    var total by remember { mutableIntStateOf(10) }
    var started by remember { mutableStateOf(false) }
    var round by remember { mutableIntStateOf(0) }
    var score by remember { mutableIntStateOf(0) }
    var picked by remember { mutableStateOf<Int?>(null) }
    val link = MaterialTheme.colorScheme.primary
    val order = remember(started) { Content.names.shuffled().take(total) }
    val options = remember(round, started) {
        if (!started || round >= order.size) emptyList() else (Content.names.filter { it.index != order[round].index }.shuffled().take(3) + order[round]).shuffled()
    }
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Викторина", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            when {
                !started -> {
                    SCard {
                        Text("Выберите правильный перевод имени Аллаха.", style = MaterialTheme.typography.bodyLarge)
                        Spacer(Modifier.height(12.dp))
                        Text("Вопросов: $total", fontWeight = FontWeight.SemiBold)
                        Slider(total.toFloat(), { total = it.toInt() }, valueRange = 5f..50f, steps = 8)
                        Button({ started = true; round = 0; score = 0; picked = null }, Modifier.fillMaxWidth()) { Text("Начать") }
                    }
                }
                round >= order.size -> {
                    SCard {
                        Text("Готово!", style = MaterialTheme.typography.headlineSmall)
                        Text("Верно: $score из ${order.size}", style = MaterialTheme.typography.titleLarge, color = link)
                        Spacer(Modifier.height(12.dp))
                        Button({ started = false }, Modifier.fillMaxWidth()) { Text("Ещё раз") }
                    }
                }
                else -> {
                    val q = order[round]
                    Text("Вопрос ${round + 1} из ${order.size}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    SCard {
                        Text(q.arabic, Modifier.fillMaxWidth(), fontFamily = ArabicFont, fontSize = 52.sp, color = link, textAlign = TextAlign.Center)
                        Text(RichText.parse(q.translit, link), Modifier.fillMaxWidth(), textAlign = TextAlign.Center)
                    }
                    options.forEach { o ->
                        val chosen = picked
                        val correct = o.index == q.index
                        val container = when {
                            chosen == null -> MaterialTheme.colorScheme.surface
                            correct -> MaterialTheme.colorScheme.primaryContainer
                            chosen == o.index -> MaterialTheme.colorScheme.errorContainer
                            else -> MaterialTheme.colorScheme.surface
                        }
                        androidx.compose.material3.Card(
                            Modifier.fillMaxWidth().clickable(enabled = chosen == null) { picked = o.index; if (correct) score++ },
                            colors = CardDefaults.cardColors(containerColor = container),
                            border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                        ) { Text(o.meaning, Modifier.padding(16.dp), fontWeight = FontWeight.Medium) }
                    }
                    if (picked != null) Button({ picked = null; round++ }, Modifier.fillMaxWidth()) { Text(if (round + 1 >= order.size) "Итог" else "Дальше") }
                }
            }
        }
    }
}

// ---- Hadith ------------------------------------------------------------------------------------

@Composable
fun HadithListScreen(nav: NavController) {
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Сорок хадисов", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) { HadithList(nav) }
    }
}

@Composable
fun HadithList(nav: NavController) {
    run {
        LazyColumn(Modifier, contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(Content.hadiths) { h ->
                SCard(onClick = { nav.navigate("hadith/${h.index}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(h.index)
                        Text(RichText.plain(h.title).substringAfter(". "), Modifier.padding(start = 14.dp), fontWeight = FontWeight.Medium)
                    }
                }
            }
        }
    }
}

@Composable
fun HadithScreen(nav: NavController, index: Int) {
    val h = Content.hadiths[index - 1]
    val link = MaterialTheme.colorScheme.primary
    var memorize by remember { mutableStateOf(false) }
    val fragments = remember(index) { Content.hadithFragments(index) }
    var revealed by remember { mutableStateOf(setOf<Int>()) }
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Хадис $index", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            item { Text(RichText.parse(h.title, link), style = MaterialTheme.typography.titleLarge) }
            if (fragments.isNotEmpty()) item {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text("Режим заучивания", Modifier.weight(1f)); Switch(memorize, { memorize = it; revealed = emptySet() })
                }
            }
            if (!memorize || fragments.isEmpty()) {
                item {
                    SCard {
                        RtlText(RichText.parse(h.arabic, link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                        Spacer(Modifier.height(10.dp))
                        Text(RichText.parse(h.text, link), style = MaterialTheme.typography.bodyLarge)
                    }
                }
            } else {
                items(fragments.size) { i ->
                    val (ar, ru) = fragments[i]
                    SCard(onClick = { revealed = if (i in revealed) revealed - i else revealed + i }) {
                        RtlText(RichText.parse(ar, link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                        if (i in revealed) { Spacer(Modifier.height(8.dp)); Text(RichText.parse(ru, link)) }
                        else Text("Нажмите, чтобы увидеть перевод", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        }
    }
}

@Composable
fun SayingsScreen(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Слова учёных", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(Content.scholarSayings) { s -> SCard { Text(RichText.parse(s, link), style = MaterialTheme.typography.bodyLarge) } }
        }
    }
}

@Composable
fun RamadanScreen(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    val items = remember { Content.ramadanHadith }
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Хадисы о Рамадане", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(items.size / 2) { i ->
                SCard {
                    RtlText(RichText.parse(items.getOrElse(i * 2 + 1) { "" }.trim('"'), link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 22.sp, lineHeight = 40.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                    Spacer(Modifier.height(8.dp))
                    Text(RichText.parse(items.getOrElse(i * 2) { "" }.trim('"'), link))
                }
            }
        }
    }
}

@Composable
fun SelectionsScreen(c: AppContainer, nav: NavController) {
    val rec = c.recitation
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Красивое чтение", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(Content.selections) { s ->
                SCard(onClick = {
                    rec.play(s.reciter.takeIf { r -> Content.reciters.any { it.folder == r } } ?: c.prefs.reciter, s.sura, s.from, s.to)
                    nav.navigate("reader/${s.sura}/${s.from}")
                }) {
                    Text("${Quran.sura(s.sura).transcription} ${s.sura}:${s.from}–${s.to}", style = MaterialTheme.typography.titleMedium)
                    Text(RichText.plain(s.title), color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Text(Content.reciters.firstOrNull { it.folder == s.reciter }?.title ?: s.reciter.replace('_', ' '), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                }
            }
        }
    }
}

// ---- Books -------------------------------------------------------------------------------------

@Composable
fun BooksScreen(nav: NavController) {
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Книги и статьи", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            items(Content.books) { b ->
                SCard(onClick = { nav.navigate("book/${b.id}") }) {
                    Text(b.title, style = MaterialTheme.typography.titleMedium)
                    Text("${b.chapters.size} разделов", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.bodySmall)
                }
            }
        }
    }
}

@Composable
fun BookScreen(nav: NavController, id: String) {
    val book = Content.books.first { it.id == id }
    val link = MaterialTheme.colorScheme.primary
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(book.title, onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            itemsIndexed(book.chapters) { i, ch ->
                SCard(onClick = { nav.navigate("bookRead/$id/$i") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(i + 1)
                        Text(RichText.parse(ch, link), Modifier.padding(start = 14.dp))
                    }
                }
            }
        }
    }
}

@Composable
fun BookReadScreen(c: AppContainer, nav: NavController, id: String, chapter: Int) {
    val book = Content.books.first { it.id == id }
    val links = rememberLinks(nav)
    val items = remember(id, chapter) { Content.bookContent(book.sources.getOrElse(chapter) { "" }) }
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(RichText.plain(book.chapters.getOrElse(chapter) { book.title }), onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) {
            if (items.isEmpty()) Empty("Текст раздела недоступен.") else MixedContent(items, nav, links, c)
        }
    }
    FootnoteDialog(links)
}
