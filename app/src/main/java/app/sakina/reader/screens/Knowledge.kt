package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.foundation.background
import androidx.compose.foundation.Image
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.TextStyle
import app.sakina.reader.R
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
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("99 имён Аллаха", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) { NamesList(nav) }
    }
}

/** Привычный порядок — как в списке ат-Тирмизи (ар-Рахман, ар-Рахим, аль-Малик…). Имена, которых в нём нет, идут в конце. */
private val TRADITIONAL = ("الله الرحمن الرحيم الملك القدوس السلام المؤمن المهيمن العزيز الجبار المتكبر الخالق البارئ المصور الغفار القهار الوهاب الرزاق الفتاح العليم القابض الباسط الخافض الرافع المعز المذل السميع البصير الحكم العدل اللطيف الخبير الحليم العظيم الغفور الشكور العلي الكبير الحفيظ المقيت الحسيب الجليل الكريم الرقيب المجيب الواسع الحكيم الودود المجيد الباعث الشهيد الحق الوكيل القوي المتين الولي الحميد المحصي المبدئ المعيد المحيي المميت الحي القيوم الواجد الماجد الواحد الصمد القادر المقتدر المقدم المؤخر الأول الآخر الظاهر الباطن الوالي المتعالي البر التواب المنتقم العفو الرؤوف مالك_الملك ذو_الجلال_والإكرام المقسط الجامع الغني المغني المانع الضار النافع النور الهادي البديع الباقي الوارث الرشيد الصبور").split(" ")

private fun normName(s: String): String {
    val t = s.replace(Regex("[\\u064B-\\u0652\\u0670\\u0640]"), "").replace(Regex("[إأآٱ]"), "ا").replace('ى', 'ي').replace('ة', 'ه')
        .replace(Regex("[ءؤئ]"), "").replace(Regex("[^\\u0621-\\u064A]"), "")
    return if (t.startsWith("ال")) t.substring(2) else t
}

private val traditionalOrder: List<Name> by lazy {
    val tn = TRADITIONAL.map(::normName)
    fun pos(n: Name): Int { val k = normName(n.arabic); val i = tn.indexOf(k); return if (i >= 0) i else tn.indexOf(k + "ي").let { if (it >= 0) it else Int.MAX_VALUE } }
    Content.names.sortedBy { pos(it) }
}

@OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)
@Composable
fun NamesList(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    val ctx = androidx.compose.ui.platform.LocalContext.current
    val sp = remember { ctx.getSharedPreferences("sakina_ui", 0) }
    var order by remember { mutableIntStateOf(sp.getInt("names_order", 0)) }   // 0 — привычный порядок, 1 — по смыслу
    val list = if (order == 0) traditionalOrder else Content.names
    run {
        LazyColumn(Modifier, contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    Pill("Привычный порядок", order == 0) { order = 0; sp.edit().putInt("names_order", 0).apply() }
                    Pill("По смыслу", order == 1) { order = 1; sp.edit().putInt("names_order", 1).apply() }
                }
            }
            item {
                Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    SCard(Modifier.weight(1f), onClick = { nav.navigate("quiz") }) { Icon(Icons.Rounded.Quiz, null, tint = link); Text("Викторина", fontWeight = FontWeight.SemiBold) }
                    SCard(Modifier.weight(1f), onClick = { nav.navigate("name/${list.first().index}") }) { Icon(Icons.Rounded.Star, null, tint = link); Text("Читать по порядку", fontWeight = FontWeight.SemiBold) }
                }
            }
            itemsIndexed(list, key = { _, n -> n.index }) { pos, n ->
                SCard(Modifier.animateItemPlacement(), onClick = { nav.navigate("name/${n.index}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(pos + 1)
                        Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                            Text(RichText.parse(n.translit, link), style = MaterialTheme.typography.titleMedium)
                            Text(n.meaning, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        Text(n.arabic, fontFamily = ArabicFont, fontSize = 26.sp, color = link)
                        if (NameAudio.has(ctx, n.index)) IconButton({ NameAudio.play(ctx, n.index) }) { Icon(Icons.Rounded.VolumeUp, "Произношение", tint = link) }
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
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(n.meaning, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad)) {
            SCard(Modifier.padding(16.dp)) {
                Text(n.arabic, Modifier.fillMaxWidth(), fontFamily = ArabicFont, fontSize = 48.sp, color = link, textAlign = TextAlign.Center)
                Text(RichText.parse(n.translit, link), Modifier.fillMaxWidth(), textAlign = TextAlign.Center, style = MaterialTheme.typography.titleMedium)
                val ctx = androidx.compose.ui.platform.LocalContext.current
                if (NameAudio.has(ctx, index)) OutlinedButton({ NameAudio.play(ctx, index) }, Modifier.align(Alignment.CenterHorizontally)) { Icon(Icons.Rounded.VolumeUp, null); Spacer(Modifier.width(8.dp)); Text("Послушать имя") }
            }
            MixedContent(body.map { it.replace(',', ',') }, nav, links, c)
        }
    }
    FootnoteDialog(links)
}

// ---- Hadith ------------------------------------------------------------------------------------

@Composable
fun HadithListScreen(nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Сорок хадисов", onBack = { nav.popBackStack() }) }) { pad ->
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
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Хадис $index", onBack = { nav.popBackStack() }) }) { pad ->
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
fun SayingsScreen(c: AppContainer, nav: NavController) {
    Favs.init(c.prefs)
    val link = MaterialTheme.colorScheme.primary
    val ctx = androidx.compose.ui.platform.LocalContext.current
    val all = Content.scholarSayings
    var idx by rememberSaveable { mutableIntStateOf(if (all.isEmpty()) 0 else kotlin.random.Random.nextInt(all.size)) }
    val text = remember(idx) { RichText.plain(all.getOrElse(idx) { "" }).trim() }
    val spec = specFrom(c.prefs, CardContent(text, "", "Слова учёных"))
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Слова учёных", onBack = { nav.popBackStack() }) { FavButton(text, "Слова учёных", tint = androidx.compose.ui.graphics.Color.White); IconButton({ nav.navigate("favorites") }) { Icon(Icons.Rounded.Bookmarks, "Избранное") } } }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            item {
                Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                    SwipeCard(spec, onNext = { if (all.isNotEmpty()) idx = kotlin.random.Random.nextInt(all.size) }, onShare = { Cards.share(ctx, Cards.render(ctx, spec, 2160)) })
                    Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                        Button({ if (all.isNotEmpty()) idx = kotlin.random.Random.nextInt(all.size) }, Modifier.weight(1f).height(52.dp)) { Icon(Icons.Rounded.Refresh, null); Spacer(Modifier.width(8.dp)); Text("Ещё") }
                        FilledTonalIconButton({ Cards.open(CardContent(text, "", "Слова учёных")) }, Modifier.size(52.dp)) { Icon(Icons.Rounded.Palette, "Настроить") }
                        FilledTonalIconButton({ Cards.share(ctx, Cards.render(ctx, spec, 2160)) }, Modifier.size(52.dp)) { Icon(Icons.Rounded.Share, "Поделиться") }
                    }
                    Text("Проведите по карточке — другая фраза, нажмите на неё — поделиться картинкой.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            itemsIndexed(all) { i, s ->
                val plain = RichText.plain(s.substringBefore("<small>")).trim()
                val src = RichText.plain(s.substringAfter("<small>", "")).trim()
                SCard(onClick = { nav.navigate("saying/$i") }) {
                    Text(RichText.parse(s, link), style = MaterialTheme.typography.bodyLarge)
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        val clip = androidx.compose.ui.platform.LocalClipboardManager.current
                        IconButton({ clip.setText(androidx.compose.ui.text.AnnotatedString(if (src.isBlank()) plain else "$plain\n\n— $src")); android.widget.Toast.makeText(ctx, "Скопировано", android.widget.Toast.LENGTH_SHORT).show() }) { Icon(Icons.Rounded.ContentCopy, "Копировать") }
                        FavButton(plain, src)
                        Spacer(Modifier.weight(1f))
                        Text("Подробнее", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                    }
                }
            }
        }
    }
}

@Composable
fun RamadanScreen(nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    val items = remember { Content.ramadanHadith }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Хадисы о Рамадане", onBack = { nav.popBackStack() }) }) { pad ->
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

private val selGradients = listOf(
    0xFF0F5C4A to 0xFF2E9E78, 0xFF1B3F7A to 0xFF4C7BD6, 0xFF5B2A86 to 0xFF9C5DD0, 0xFF8A3B12 to 0xFFE08A3C,
    0xFF0E4D64 to 0xFF2FA4B8, 0xFF7A1E3A to 0xFFD0587A, 0xFF2F5D1F to 0xFF7CB342, 0xFF3A3A6E to 0xFF7E7EC9,
)
private val selProps = listOf(R.drawable.p_quran, R.drawable.p_moon, R.drawable.p_star, R.drawable.p_sunrise, R.drawable.p_rose, R.drawable.p_lantern, R.drawable.p_leaves, R.drawable.p_galaxy, R.drawable.p_rainbow, R.drawable.p_gem)

@Composable
fun SelectionsScreen(c: AppContainer, nav: NavController) {
    val rec = c.recitation
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Красивое чтение", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            itemsIndexed(Content.selections) { i, s ->
                val (c1, c2) = selGradients[i % selGradients.size]
                val effFolder = s.reciter.takeIf { r -> Content.reciters.any { it.folder == r } } ?: c.prefs.reciter
                val reciterName = Content.reciters.firstOrNull { it.folder == effFolder }?.title ?: effFolder.replace('_', ' ')
                val ayah = remember(s.sura, s.from) { RichText.plain(Quran.arabic(Script.Uthmani, s.sura, s.from)).trim() }
                Box(
                    Modifier.fillMaxWidth().clip(RoundedCornerShape(28.dp))
                        .background(androidx.compose.ui.graphics.Brush.linearGradient(listOf(androidx.compose.ui.graphics.Color(c1), androidx.compose.ui.graphics.Color(c2))))
                        .drawBehind {
                            drawCircle(androidx.compose.ui.graphics.Color.White.copy(alpha = 0.10f), radius = size.height * 0.9f, center = androidx.compose.ui.geometry.Offset(size.width * 0.95f, -size.height * 0.1f))
                            drawCircle(androidx.compose.ui.graphics.Color.White.copy(alpha = 0.07f), radius = size.height * 0.6f, center = androidx.compose.ui.geometry.Offset(size.width * 0.05f, size.height * 1.05f))
                        }
                        .clickable {
                            rec.play(effFolder, s.sura, s.from, s.to)
                            nav.navigate("immersive/${s.sura}/${s.from}")
                        }.padding(20.dp),
                ) {
                    Image(painterResource(selProps[i % selProps.size]), null, Modifier.size(72.dp).align(Alignment.TopEnd))
                    Column(Modifier.padding(end = 70.dp)) {
                        Text("${Quran.sura(s.sura).transcription} · ${s.sura}:${s.from}–${s.to}", style = MaterialTheme.typography.labelLarge, color = androidx.compose.ui.graphics.Color.White.copy(alpha = 0.85f))
                        Spacer(Modifier.height(4.dp))
                        Text(RichText.plain(s.title), style = MaterialTheme.typography.titleLarge.copy(fontFamily = androidx.compose.ui.text.font.FontFamily.Serif, fontStyle = androidx.compose.ui.text.font.FontStyle.Italic, fontWeight = FontWeight.Medium), color = androidx.compose.ui.graphics.Color.White)
                    }
                    Column(Modifier.padding(top = 78.dp)) {
                        CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
                            Text(ayah, Modifier.fillMaxWidth(), maxLines = 2, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis,
                                style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 48.sp, color = androidx.compose.ui.graphics.Color.White))
                        }
                        Spacer(Modifier.height(12.dp))
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Box(Modifier.size(40.dp).clip(CircleShape).background(androidx.compose.ui.graphics.Color.White), contentAlignment = Alignment.Center) {
                                Icon(Icons.Rounded.PlayArrow, "Слушать", tint = androidx.compose.ui.graphics.Color(c1))
                            }
                            Spacer(Modifier.width(12.dp))
                            Text(reciterName, style = MaterialTheme.typography.labelMedium, color = androidx.compose.ui.graphics.Color.White.copy(alpha = 0.85f))
                        }
                    }
                }
            }
        }
    }
}

// ---- Books -------------------------------------------------------------------------------------

@Composable
fun BooksScreen(nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Книги и статьи", onBack = { nav.popBackStack() }) }) { pad ->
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
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(book.title, onBack = { nav.popBackStack() }) }) { pad ->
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
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(RichText.plain(book.chapters.getOrElse(chapter) { book.title }), onBack = { nav.popBackStack() }) }) { pad ->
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
