package app.sakina.reader.screens

import androidx.compose.foundation.background
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.shape.RoundedCornerShape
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
    val ctx0 = androidx.compose.ui.platform.LocalContext.current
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
            val plainAr = RichText.plain(h.arabic)
            val plainRu = RichText.plain(h.text)
            val titleRu = RichText.plain(h.title)
            val sharh = SharhDb.nawawi(ctx0, index)
            if (!memorize || fragments.isEmpty()) {
                item {
                    SCard {
                        RtlText(RichText.parse(h.arabic, link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                        Spacer(Modifier.height(10.dp))
                        Text(RichText.parse(h.text, link), style = MaterialTheme.typography.bodyLarge)
                    }
                }
                item {
                    HadithActions(ctx0, "$plainAr\n\n$plainRu\n\n— Сорок хадисов ан-Навави, хадис $index", plainRu, plainAr, "Хадис $index, ан-Навави")
                }
                if (sharh != null) item { SharhCard(ctx0, sharh, titleRu, index) }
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


/** Copy / share / card buttons used under a hadith. */
@Composable
fun HadithActions(ctx: android.content.Context, full: String, ru: String, ar: String, source: String) {
    val clip = androidx.compose.ui.platform.LocalClipboardManager.current
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        FilledTonalButton({ clip.setText(AnnotatedString(full)); android.widget.Toast.makeText(ctx, "Скопировано", android.widget.Toast.LENGTH_SHORT).show() }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) { Icon(Icons.Rounded.ContentCopy, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Копировать", maxLines = 1) }
        FilledTonalButton({
            ctx.startActivity(android.content.Intent.createChooser(android.content.Intent(android.content.Intent.ACTION_SEND).setType("text/plain").putExtra(android.content.Intent.EXTRA_TEXT, full), null))
        }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) { Icon(Icons.Rounded.Share, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Поделиться", maxLines = 1) }
        FilledTonalButton({ Cards.open(CardContent(ru, if (ar.length <= 260) ar else "", source)) }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) { Icon(Icons.Rounded.Palette, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Карточка", maxLines = 1) }
    }
}

/** Explanation of a hadith with its own copy / share / card buttons. */
@Composable
fun SharhCard(ctx: android.content.Context, s: Sharh, title: String, index: Int) {
    val link = MaterialTheme.colorScheme.primary
    SCard {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(Icons.Rounded.AutoStories, null, tint = link)
            Spacer(Modifier.width(8.dp))
            Text("Шарх (пояснение)", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold, color = link)
        }
        Spacer(Modifier.height(10.dp))
        Text("Смысл", fontWeight = FontWeight.SemiBold)
        Spacer(Modifier.height(4.dp))
        Text(s.meaning, style = MaterialTheme.typography.bodyLarge)
        if (s.benefits.isNotEmpty()) {
            Spacer(Modifier.height(12.dp))
            Text("Пользы и выводы", fontWeight = FontWeight.SemiBold)
            Spacer(Modifier.height(4.dp))
            s.benefits.forEach { b ->
                Row(Modifier.padding(vertical = 3.dp)) {
                    Text("•", color = link, fontWeight = FontWeight.Bold)
                    Spacer(Modifier.width(8.dp))
                    Text(b, style = MaterialTheme.typography.bodyLarge)
                }
            }
        }
        if (s.practice.isNotBlank()) {
            Spacer(Modifier.height(12.dp))
            Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp)).background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.55f)).padding(12.dp)) {
                Text("Как применять", style = MaterialTheme.typography.labelLarge, color = link)
                Text(s.practice, style = MaterialTheme.typography.bodyMedium)
            }
        }
        Spacer(Modifier.height(12.dp))
        HadithActions(ctx, s.fullText("Шарх. $title"), s.meaning, "", "Шарх к хадису $index")
        Spacer(Modifier.height(8.dp))
        Text("Пояснение составлено для приложения по общепринятым толкованиям и не заменяет книги учёных-комментаторов; для углублённого изучения обращайтесь к ним.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}
