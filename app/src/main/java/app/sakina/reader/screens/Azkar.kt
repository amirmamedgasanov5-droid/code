package app.sakina.reader.screens

import androidx.compose.animation.animateContentSize
import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.PlayArrow

import android.content.Intent
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.ViewCarousel
import androidx.compose.material.icons.automirrored.rounded.ViewList
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowLeft
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowRight
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import kotlinx.coroutines.launch
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.Share
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

private val quranDuaImages = listOf(
    "Адам" to "adam", "Нух" to "nuh", "Ибрахим" to "ibrahim", "Лут" to "lut", "Сулейман" to "sulayman", "Закарийа" to "zakariya",
    "Йунус" to "yunus", "Муса" to "musa", "Знания" to "knowledge", "От дьяволов" to "devils", "Прощение" to "forgive",
    "Добро в обоих" to "both", "Последние аяты" to "baqara", "Наши сердца" to "hearts", "Не напрасно" to "creation",
    "Мы уверовали" to "believe", "Сподвижники Исы" to "isa", "Последователи Мусы" to "musa_folk", "Приверженцы" to "prophets",
    "пещере" to "cave",
)

private fun quranDuaImage(title: String): String = "qd_" + (quranDuaImages.firstOrNull { title.contains(it.first) }?.second ?: "default")

@Composable
private fun DuaCard(c: AppContainer, key: String, title: String, arabic: String, text: String, translit: String, target: Int, links: LinkHandler, blocks: List<DuaBlock> = emptyList(), onNext: (() -> Unit)? = null) {
    val link = MaterialTheme.colorScheme.primary
    var count by remember(key) { mutableIntStateOf(c.prefs.counter(key)) }
    val ctx = LocalContext.current
    var showTranslit by remember { mutableStateOf(false) }
    val done = target > 0 && count >= target
    val parts = blocks.ifEmpty {
        buildList {
            if (arabic.isNotBlank()) add(DuaBlock.Text('A', arabic))
            if (translit.isNotBlank()) add(DuaBlock.Text('T', translit))
            if (text.isNotBlank()) add(DuaBlock.Text('P', text))
        }
    }
    val arabicStyle = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize - 2).sp, lineHeight = (c.prefs.arabicSize * 1.7f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface)
    val bodyStyle = MaterialTheme.typography.bodyLarge.copy(fontSize = c.prefs.textSize.sp, lineHeight = (c.prefs.textSize * 1.45f).sp)
    val isQuran = key.startsWith("d${Content.QURAN_CHAPTER}.")
    var sheetFor by remember { mutableStateOf<DuaBlock.Verse?>(null) }
    SCard(onClick = if (target > 0) ({ if (count < target) { count++; c.prefs.setCounter(key, count); if (count >= target) { onNext?.invoke() } } else { onNext?.invoke() }; Unit }) else onNext) {
        if (title.isNotBlank()) { Text(title, Modifier.fillMaxWidth(), style = MaterialTheme.typography.labelLarge, color = link, textAlign = if (isQuran) androidx.compose.ui.text.style.TextAlign.Center else null ?: androidx.compose.ui.text.style.TextAlign.Start); Spacer(Modifier.height(8.dp)) }
        parts.forEach { b ->
            when (b) {
                is DuaBlock.Text -> when (b.kind) {
                    'A' -> {
                        val an = parts.take(parts.indexOf(b) + 1).count { it is DuaBlock.Text && it.kind == 'A' }
                        val kk = key.removePrefix("d").split('.')
                        if (!isQuran && key.startsWith("d") && kk.size == 2) app.sakina.reader.audio.AzkarListenRow(app.sakina.reader.audio.AzkarAudio.run { app.sakina.reader.audio.AzkarAudio.init(ctx); file(kk[0].toIntOrNull() ?: 0, kk[1].toIntOrNull() ?: 0, an) })
                        RtlText(RichText.parse(b.text, link), style = arabicStyle); Spacer(Modifier.height(8.dp))
                    }
                    'T' -> {
                        TextButton({ showTranslit = !showTranslit }, contentPadding = PaddingValues(0.dp)) { Text(if (showTranslit) "Скрыть транскрипцию" else "Транскрипция") }
                        androidx.compose.animation.AnimatedVisibility(showTranslit, enter = androidx.compose.animation.expandVertically(androidx.compose.animation.core.tween(380, easing = app.sakina.reader.ui.Motion.ease)) + androidx.compose.animation.fadeIn(androidx.compose.animation.core.tween(300, 60)), exit = androidx.compose.animation.shrinkVertically(androidx.compose.animation.core.tween(280)) + androidx.compose.animation.fadeOut(androidx.compose.animation.core.tween(150))) { Column { Text(RichText.parse(b.text, link), fontStyle = FontStyle.Italic, color = MaterialTheme.colorScheme.onSurfaceVariant); Spacer(Modifier.height(8.dp)) } }
                    }
                    'Q' -> {
                        val sa = b.text.split(':')
                        Text("Коран, ${b.text}", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Spacer(Modifier.height(6.dp))
                        Button({ links.open("skr-read://ayah?sura=${sa[0]}&aya=${sa[1].substringBefore('-')}") }) { Text("Перейти к аяту") }
                    }
                    else -> { RichLinkText(RichText.parse(b.text, link), style = bodyStyle, onLink = links::open); Spacer(Modifier.height(8.dp)) }
                }
                is DuaBlock.Verse -> {
                    if (b.first) Text(ayahTitle(b.sura, b.aya), style = MaterialTheme.typography.labelLarge, color = link)
                    RtlText(RichText.parse(if (isQuran) DuaCut.arabic(b.sura, b.aya) else Quran.arabic(Script.Tajweed, b.sura, b.aya), link, true) + androidx.compose.ui.text.AnnotatedString(" ﴿${arabicNumber(b.aya)}﴾"), modifier = Modifier.clickable { links.open("skr-read://ayah?sura=${b.sura}&aya=${b.aya}") }, style = arabicStyle)
                    Spacer(Modifier.height(4.dp))
                    RichLinkText(RichText.parse(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya).let { if (isQuran && c.prefs.mainTranslation.lang == "ru") DuaCut.translation(it, b.sura, b.aya) else it }, link), style = bodyStyle, onLink = links::open)
                    Spacer(Modifier.height(6.dp))
                    val playingThis = (c.listen.active || c.recitation.isPlaying) && c.recitation.current?.let { it.sura == b.sura && it.aya == b.aya } == true
                    if (!isQuran) {
                        FilledTonalIconButton({ if (playingThis) c.listen.stop() else c.listen.play(b.sura, b.aya, b.aya) }) {
                            Icon(if (playingThis) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, if (playingThis) "Пауза" else "Слушать аят")
                        }
                        Spacer(Modifier.height(6.dp))
                    }
                    if (isQuran) {
                        Button({ links.open("skr-read://ayah?sura=${b.sura}&aya=${b.aya}") }) { Text("Перейти к аяту") }
                    }
                }
                DuaBlock.Divider -> HorizontalDivider(Modifier.padding(vertical = 8.dp), color = MaterialTheme.colorScheme.outline)
            }
        }
        Row(verticalAlignment = Alignment.CenterVertically) {
            if (target > 0) {
                FilledTonalButton({ count++; c.prefs.setCounter(key, count) }, colors = if (done) ButtonDefaults.filledTonalButtonColors(containerColor = link, contentColor = MaterialTheme.colorScheme.onPrimary) else ButtonDefaults.filledTonalButtonColors()) {
                    Text("$count / $target", fontWeight = FontWeight.Bold)
                }
                IconButton({ count = 0; c.prefs.setCounter(key, 0) }) { Icon(Icons.Rounded.Refresh, "Сбросить") }
            }
            Spacer(Modifier.weight(1f))
            sheetFor?.let { v -> AyahSheet(c, v.sura, v.aya, { c.listen.play(v.sura, v.aya, v.aya) }) { sheetFor = null } }
            IconButton({
                val s = parts.joinToString("\n\n") { b -> when (b) { is DuaBlock.Text -> if (b.kind == 'T' || b.kind == 'Q') "" else RichText.plain(b.text); is DuaBlock.Verse -> RichText.plain(Quran.arabic(Script.Uthmani, b.sura, b.aya)) + "\n" + RichText.plain(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya)); else -> "" } }.trim()
                ctx.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, s), "Поделиться"))
            }) { Icon(Icons.Rounded.Share, "Поделиться") }
        }
    }
}

@Composable
@OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)
fun AzkarScreen(c: AppContainer, nav: NavController, chapter: Int) {
    val duas = remember(chapter) { Content.duas(chapter) }
    val links = rememberLinks(nav)
    val isQ = chapter == Content.QURAN_CHAPTER
    var qList by remember { mutableStateOf(true) }
    val paged = if (isQ) !qList else c.prefs.azkarPager && duas.size > 1
    val pager = androidx.compose.foundation.pager.rememberPagerState { duas.size }
    val scope = rememberCoroutineScope()
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = {
        TopBar(if (chapter == Content.QURAN_CHAPTER) "Дуа из Корана" else Content.duaChapterShort.getOrElse(chapter - 1) { "Азкары" }, onBack = { nav.popBackStack() }) {
            if (duas.size > 1) IconButton({ if (isQ) qList = !qList else c.prefs.setAzkarPager(!c.prefs.azkarPager) }) {
                Icon(if (paged) Icons.AutoMirrored.Rounded.ViewList else Icons.Rounded.ViewCarousel, if (paged) "Списком" else "Листать")
            }
        }
    }) { pad ->
        if (paged) {
            Column(Modifier.padding(pad)) {
                Text(if (chapter == Content.QURAN_CHAPTER) "Мольбы, приведённые в Коране (${duas.size})" else Content.duaChapterTitles.getOrElse(chapter - 1) { "" }, Modifier.padding(horizontal = 16.dp, vertical = 8.dp), style = MaterialTheme.typography.titleSmall, maxLines = 3)
                Row(Modifier.fillMaxWidth().padding(horizontal = 8.dp), verticalAlignment = Alignment.CenterVertically) {
                    IconButton({ scope.launch { pager.animateScrollToPage((pager.currentPage - 1).coerceAtLeast(0)) } }, enabled = pager.currentPage > 0) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowLeft, "Назад") }
                    Text("${pager.currentPage + 1} из ${duas.size}", Modifier.weight(1f), textAlign = androidx.compose.ui.text.style.TextAlign.Center, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.ExtraBold, color = MaterialTheme.colorScheme.primary)
                    IconButton({ scope.launch { pager.animateScrollToPage((pager.currentPage + 1).coerceAtMost(duas.size - 1)) } }, enabled = pager.currentPage < duas.size - 1) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowRight, "Дальше") }
                }
                androidx.compose.foundation.pager.HorizontalPager(pager, Modifier.weight(1f), beyondBoundsPageCount = 1) { i ->
                    val d = duas[i]
                    Column(Modifier.graphicsLayer {
                        val off = kotlin.math.abs((pager.currentPage - i) + pager.currentPageOffsetFraction).coerceIn(0f, 1f)
                        alpha = 1f - 0.55f * off; scaleX = 1f - 0.06f * off; scaleY = scaleX
                    }.verticalScroll(rememberScrollState()).padding(16.dp)) {
                        DuaCard(c, "d$chapter.${d.index}", "", d.arabic, d.translation, d.transcription, d.counter, links, d.blocks, onNext = if (i < duas.size - 1) ({ scope.launch { kotlinx.coroutines.delay(300); pager.animateScrollToPage(i + 1) } }) else null)
                        Text("Нажмите на текст — дальше. Или листайте влево и вправо", Modifier.fillMaxWidth().padding(top = 12.dp), textAlign = androidx.compose.ui.text.style.TextAlign.Center, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
        } else if (isQ) {
            LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(horizontal = 16.dp, vertical = 8.dp)) {
                item { Text("Мольбы, приведённые в Коране", Modifier.padding(bottom = 8.dp), style = MaterialTheme.typography.titleSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                itemsIndexed(duas) { i, d ->
                    val ref = (d.blocks.firstOrNull { it is DuaBlock.Text && it.kind == 'Q' } as? DuaBlock.Text)?.text ?: ""
                    Row(Modifier.fillMaxWidth().clickable { qList = false; scope.launch { pager.scrollToPage(i) } }.padding(vertical = 12.dp), verticalAlignment = Alignment.CenterVertically) {
                        Surface(shape = androidx.compose.foundation.shape.CircleShape, color = MaterialTheme.colorScheme.primaryContainer, modifier = Modifier.size(34.dp)) {
                            Box(contentAlignment = Alignment.Center) { Text("${d.index}", style = MaterialTheme.typography.labelLarge, fontWeight = FontWeight.ExtraBold, color = MaterialTheme.colorScheme.primary) }
                        }
                        Spacer(Modifier.width(14.dp))
                        Column(Modifier.weight(1f)) {
                            Text(d.translation, maxLines = 2, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis, style = MaterialTheme.typography.bodyLarge, fontWeight = FontWeight.Medium)
                            Text("Коран, $ref", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                    if (i < duas.size - 1) HorizontalDivider(color = MaterialTheme.colorScheme.outline)
                }
            }
        } else {
            LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                item { Text(Content.duaChapterTitles.getOrElse(chapter - 1) { "" }, style = MaterialTheme.typography.titleMedium) }
                itemsIndexed(duas) { _, d -> DuaCard(c, "d$chapter.${d.index}", "", d.arabic, d.translation, d.transcription, d.counter, links, d.blocks) }
            }
        }
    }
    FootnoteDialog(links)
}

@Composable
fun MoreDuasScreen(c: AppContainer, nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Мольбы пророков ﷺ", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) { MoreDuasList(c, nav) }
    }
}

@Composable
fun MoreDuasList(c: AppContainer, nav: NavController) {
    val links = rememberLinks(nav)
    LazyColumn(Modifier, contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        items(Content.moreDuas) { d -> DuaCard(c, "m${d.index}", "№ ${d.index}", d.arabic, d.translation, d.transcription, -1, links) }
    }
    FootnoteDialog(links)
}

@Composable
fun MyDuasScreen(c: AppContainer, nav: NavController) {
    val user = c.user
    var adding by remember { mutableStateOf(false) }
    val links = rememberLinks(nav)
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = { TopBar("Мои азкары", onBack = { nav.popBackStack() }) },
        floatingActionButton = { FloatingActionButton({ adding = true }) { Icon(Icons.Rounded.Add, "Добавить") } },
    ) { pad ->
        if (user.duas.isEmpty()) Empty("Добавьте свои мольбы и слова поминания — они сохранятся на устройстве.")
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            items(user.duas.toList(), key = { it.id }) { d ->
                Box {
                    DuaCard(c, "u${d.id}", d.title, d.arabic, d.text, "", 33, links)
                    IconButton({ user.removeDua(d.id) }, Modifier.align(Alignment.TopEnd)) { Icon(Icons.Rounded.Delete, "Удалить") }
                }
            }
        }
    }
    if (adding) {
        var title by remember { mutableStateOf("") }
        var ar by remember { mutableStateOf("") }
        var tx by remember { mutableStateOf("") }
        AlertDialog(
            onDismissRequest = { adding = false }, title = { Text("Новая запись") },
            text = {
                Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    OutlinedTextField(title, { title = it }, label = { Text("Название") }, singleLine = true)
                    OutlinedTextField(ar, { ar = it }, label = { Text("Арабский текст") })
                    OutlinedTextField(tx, { tx = it }, label = { Text("Перевод") })
                }
            },
            confirmButton = { TextButton({ if (title.isNotBlank() || ar.isNotBlank() || tx.isNotBlank()) user.addDua(title, ar, tx); adding = false }) { Text("Сохранить") } },
            dismissButton = { TextButton({ adding = false }) { Text("Отмена") } },
        )
    }
    FootnoteDialog(links)
}
