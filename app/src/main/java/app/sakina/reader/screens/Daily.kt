package app.sakina.reader.screens

import androidx.compose.animation.animateContentSize
import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowLeft
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowRight
import androidx.compose.material.icons.rounded.*
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDirection
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import kotlinx.coroutines.launch

/** Утренние / вечерние азкары: общая глава 27, разделённая на «утро» и «вечер». */
/** Пары: номер записи в главе 27 (для счётчиков) и блоки. Записи, относящиеся только к другому времени суток, пропускаются. */
private val morningOnly = setOf(21, 22)
private val eveningOnly = setOf(24)

private fun adapt(t: String, kind: Char, evening: Boolean): String {
    var r = Content.dayPart(t, evening)
    if (kind == 'P') r = r.replace("утром/вечером", if (evening) "вечером" else "утром").replace("этим утром/вечером", if (evening) "этим вечером" else "этим утром")
    return r
}

private fun dailyItems(evening: Boolean): List<Pair<Int, List<DuaBlock>>> {
    val out = ArrayList<Pair<Int, List<DuaBlock>>>()
    var k = 1
    while (true) {
        val item = Db.list("krepost_content27_$k")
        if (item.isEmpty()) break
        if ((evening && k in morningOnly) || (!evening && k in eveningOnly)) { k++; continue }
        var recipe = Db.list("krepost_content27_${k}_razbivka").ifEmpty { listOf("Perevod", "Arabic", "Transcrip") }
        var texts = item
        if (recipe.size == 6 && recipe.take(3) == recipe.drop(3)) {
            val from = if (evening) 3 else 0
            recipe = recipe.subList(from, from + 3); texts = item.drop(from).take(3)
        }
        val blocks = ArrayList<DuaBlock>()
        var first = true
        recipe.forEachIndexed { i, r ->
            when {
                r == "Perevod" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('P', eveningFix(k, 'P', adapt(it, 'P', evening), evening))) }
                r == "Arabic" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('A', eveningFix(k, 'A', adapt(it, 'A', evening), evening))) }
                r == "Transcrip" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('T', eveningFix(k, 'T', adapt(it, 'T', evening), evening))) }
                r == "Divider" -> blocks.add(DuaBlock.Divider)
                r.contains(',') -> Quran.refOrNull(r)?.let { blocks.add(DuaBlock.Verse(it.sura, it.aya, first)); first = false }
            }
        }
        // «Утром» / «Вечером» внутри текста — убираем лишнюю подпись другой половины
        out.add(k to blocks)
        k++
    }
    return out
}

/** Запись 17 в базе есть только в утренней форме; вечерняя отличается одним словом. */
private fun eveningFix(k: Int, kind: Char, t: String, evening: Boolean): String {
    if (!evening || k != 17) return t
    return when (kind) {
        'P' -> t.replace("Мы встретили утро", "Мы встретили вечер")
        'A' -> t.replace("أَصْبَحْنا", "أَمْسَيْنَا").replace("أَصْبَحْنَا", "أَمْسَيْنَا")
        else -> t.replace("А́сбахна", "А́мсайна").replace("Асбахна", "Амсайна")
    }
}

@Composable
@OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class, ExperimentalMaterial3Api::class)
fun DailyAzkarScreen(c: AppContainer, nav: NavController, startEvening: Boolean) {
    // Утро и вечер переключаются прямо на этом экране, без перехода (никаких вспышек).
    var evening by rememberSaveable { mutableStateOf(startEvening) }
    val all = remember(evening) { dailyItems(evening) }
    val items = remember(all) { all.map { it.second } }
    val orig = remember(all) { all.map { it.first } }
    val targets = remember { Content.duas(27).map { it.counter } }
    val pager = rememberPagerState { items.size }
    val scope = rememberCoroutineScope()
    val link = MaterialTheme.colorScheme.primary
    val links = rememberLinks(nav)
    val ctx = LocalContext.current
    val view = androidx.compose.ui.platform.LocalView.current
    DisposableEffect(Unit) { view.keepScreenOn = true; onDispose { view.keepScreenOn = false } }
    var showTranslit by rememberSaveable { mutableStateOf(true) }
    val tag = if (evening) "e" else "m"
    val counts = remember(evening) { mutableStateMapOf<Int, Int>().also { m -> items.indices.forEach { m[it] = c.prefs.counter("d27$tag.${orig[it]}") } } }
    LaunchedEffect(evening) { pager.scrollToPage(0) }
    fun need(i: Int) = targets.getOrNull(orig.getOrElse(i) { 1 } - 1)?.takeIf { it > 0 } ?: 1
    val finished = items.indices.count { (counts[it] ?: 0) >= need(it) }
    val arabicStyle = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize).sp, lineHeight = (c.prefs.arabicSize * 2.3f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface, textAlign = TextAlign.Center, textDirection = TextDirection.Rtl)
    val bodyStyle = MaterialTheme.typography.bodyLarge.copy(fontSize = c.prefs.textSize.sp, lineHeight = (c.prefs.textSize * 1.5f).sp)
    fun tap(i: Int) {
        val n = counts[i] ?: 0
        val t = need(i)
        if (n < t) {
            counts[i] = n + 1; c.prefs.setCounter("d27$tag.${orig[i]}", n + 1)
            if (n + 1 >= t && i < items.lastIndex) scope.launch { kotlinx.coroutines.delay(350); pager.animateScrollToPage(i + 1) }
        } else if (i < items.lastIndex) scope.launch { pager.animateScrollToPage(i + 1) }
    }
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar("${if (evening) "Вечерние" else "Утренние"} азкары", onBack = { nav.popBackStack() }) {
                IconButton({ showTranslit = !showTranslit }) { Icon(Icons.Rounded.Translate, "Транскрипция", tint = if (showTranslit) Color.White else Color.White.copy(alpha = 0.55f)) }
                IconButton({
                    val sb = StringBuilder()
                    items[pager.currentPage].forEach { b -> when (b) { is DuaBlock.Text -> sb.append(RichText.plain(b.text)).append("\n\n"); is DuaBlock.Verse -> sb.append(RichText.plain(Quran.arabic(Script.Uthmani, b.sura, b.aya))).append("\n\n"); else -> {} } }
                    ctx.startActivity(android.content.Intent.createChooser(android.content.Intent(android.content.Intent.ACTION_SEND).setType("text/plain").putExtra(android.content.Intent.EXTRA_TEXT, sb.toString().trim()), "Поделиться"))
                }) { Icon(Icons.Rounded.Share, "Поделиться") }
            }
        },
        bottomBar = {
            Surface(tonalElevation = 3.dp, shadowElevation = 6.dp) {
                Column(Modifier.navigationBarsPadding().padding(horizontal = 12.dp, vertical = 8.dp)) {
                    val i = pager.currentPage
                    val n = counts[i] ?: 0
                    val t = need(i)
                    val done = n >= t
                    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                        FilledTonalIconButton({ scope.launch { pager.animateScrollToPage((i - 1).coerceAtLeast(0)) } }, Modifier.size(52.dp), enabled = i > 0) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowLeft, "Назад") }
                        Button(
                            onClick = { tap(i) },
                            modifier = Modifier.weight(1f).height(56.dp), shape = RoundedCornerShape(28.dp),
                            colors = if (done) ButtonDefaults.buttonColors(containerColor = MaterialTheme.colorScheme.primaryContainer, contentColor = MaterialTheme.colorScheme.onPrimaryContainer) else ButtonDefaults.buttonColors(),
                        ) {
                            if (done) { Icon(Icons.Rounded.Check, null); Spacer(Modifier.width(8.dp)); Text(if (i < items.lastIndex) "Готово · дальше" else "Готово", fontWeight = FontWeight.Bold) }
                            else Text(if (t > 1) "Прочитано $n из $t" else "Прочитано", fontWeight = FontWeight.Bold, style = MaterialTheme.typography.titleMedium)
                        }
                        if (n > 0) IconButton({ counts[i] = 0; c.prefs.setCounter("d27$tag.${orig[i]}", 0) }) { Icon(Icons.Rounded.Refresh, "Сбросить") }
                        FilledTonalIconButton({ scope.launch { pager.animateScrollToPage((i + 1).coerceAtMost(items.lastIndex)) } }, Modifier.size(52.dp), enabled = i < items.lastIndex) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowRight, "Далее") }
                    }
                }
            }
        },
    ) { pad ->
        Column(Modifier.padding(pad).fillMaxSize()) {
            Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
                val segColors = SegmentedButtonDefaults.colors(inactiveContainerColor = Color.Transparent, activeContainerColor = MaterialTheme.colorScheme.primaryContainer, activeContentColor = MaterialTheme.colorScheme.onPrimaryContainer)
                SingleChoiceSegmentedButtonRow(Modifier.weight(1f)) {
                    SegmentedButton(!evening, { evening = false }, SegmentedButtonDefaults.itemShape(0, 2), colors = segColors) { Text("Утро") }
                    SegmentedButton(evening, { evening = true }, SegmentedButtonDefaults.itemShape(1, 2), colors = segColors) { Text("Вечер") }
                }
                Spacer(Modifier.width(14.dp))
                Text(buildAnnotatedString {
                    withStyle(SpanStyle(color = link, fontWeight = FontWeight.Bold)) { append("${pager.currentPage + 1}") }
                    append(" / ${items.size}")
                }, style = MaterialTheme.typography.titleMedium)
            }
            LinearProgressIndicator(progress = { finished / items.size.coerceAtLeast(1).toFloat() }, Modifier.fillMaxWidth().padding(horizontal = 16.dp).height(4.dp), strokeCap = androidx.compose.ui.graphics.StrokeCap.Round)
            HorizontalPager(pager, Modifier.weight(1f)) { page ->
                val blocks = items[page]
                val firstArabic = blocks.indexOfFirst { it is DuaBlock.Text && it.kind == 'A' || it is DuaBlock.Verse }
                Column(Modifier.fillMaxSize().clickable(interactionSource = remember { androidx.compose.foundation.interaction.MutableInteractionSource() }, indication = null) { tap(page) }.verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
                    blocks.forEachIndexed { i, b ->
                        when (b) {
                            is DuaBlock.Text -> when (b.kind) {
                                'A' -> SCard { app.sakina.reader.audio.AzkarAudio.init(ctx); app.sakina.reader.audio.AzkarListenRow(if (evening && orig[page] == 17) null else app.sakina.reader.audio.AzkarAudio.file(27, orig[page], if (evening && orig[page] in setOf(4, 5, 16)) 2 else 1)); CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) { Text(RichText.parse(b.text, link), Modifier.fillMaxWidth(), style = arabicStyle) } }
                                'T' -> if (showTranslit) Text(RichText.parse(b.text, link), Modifier.fillMaxWidth().padding(horizontal = 4.dp), style = bodyStyle.copy(fontStyle = FontStyle.Italic, textAlign = TextAlign.Center), color = MaterialTheme.colorScheme.onSurfaceVariant)
                                else -> if (firstArabic in 0 until i) {
                                    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(16.dp)).background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.55f)).padding(14.dp)) {
                                        Icon(Icons.Rounded.AutoAwesome, null, tint = link, modifier = Modifier.size(20.dp).padding(top = 2.dp))
                                        Spacer(Modifier.width(10.dp))
                                        Column {
                                            Text("Достоинство", style = MaterialTheme.typography.labelLarge, color = link)
                                            RichLinkText(RichText.parse(b.text, link), style = bodyStyle.copy(fontSize = (c.prefs.textSize - 1).sp), onLink = links::open)
                                        }
                                    }
                                } else RichLinkText(RichText.parse(b.text, link), Modifier.fillMaxWidth(), style = bodyStyle, onLink = links::open)
                            }
                            is DuaBlock.Verse -> SCard(onClick = { nav.navigate("reader/${b.sura}/${b.aya}") }) {
                                if (b.first) Text(ayahTitle(b.sura, b.aya).let { if (b.sura >= 112) it.substringBefore(" : ") else it }, Modifier.fillMaxWidth().padding(bottom = 8.dp), textAlign = TextAlign.Center, style = MaterialTheme.typography.labelLarge, color = link)
                                CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
                                    Text(RichText.parse(Quran.arabic(Script.Tajweed, b.sura, b.aya), link, true) + AnnotatedString(" ﴿${arabicNumber(b.aya)}﴾"), Modifier.fillMaxWidth(), style = arabicStyle)
                                }
                                val playingThis = (c.listen.active || c.recitation.isPlaying) && c.recitation.current?.let { it.sura == b.sura && it.aya == b.aya } == true
                                FilledTonalIconButton({ if (playingThis) c.listen.stop() else c.listen.play(b.sura, b.aya, b.aya) }) {
                                    Icon(if (playingThis) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, if (playingThis) "Пауза" else "Слушать аят")
                                }
                                Spacer(Modifier.height(10.dp))
                                Text(RichText.parse(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya), link), Modifier.fillMaxWidth(), style = bodyStyle)
                            }
                            DuaBlock.Divider -> HorizontalDivider(color = MaterialTheme.colorScheme.outline)
                        }
                    }
                    app.sakina.reader.data.AzkarSharh.of(orig[page])?.let { sh ->
                        var open by remember(page, evening) { mutableStateOf(false) }
                        SCard(onClick = { open = !open }) {
                            Text("Разъяснение", style = MaterialTheme.typography.labelLarge, color = link)
                            Text(sh, Modifier.then(Modifier.animateContentSize(androidx.compose.animation.core.tween(380, easing = app.sakina.reader.ui.Motion.ease))), maxLines = if (open) Int.MAX_VALUE else 3, overflow = androidx.compose.ui.text.style.TextOverflow.Ellipsis, style = bodyStyle.copy(fontSize = (c.prefs.textSize - 1).sp))
                            if (open) Text(app.sakina.reader.data.AzkarSharh.NOTE, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant, modifier = Modifier.padding(top = 6.dp))
                            else Text("Читать полностью", style = MaterialTheme.typography.labelMedium, color = link, modifier = Modifier.padding(top = 4.dp))
                        }
                    }
                    Spacer(Modifier.height(24.dp))
                }
            }
        }
    }
}

fun ayahTitle(sura: Int, aya: Int) = "${Quran.sura(sura).transcription} - ${Quran.sura(sura).meaning} : $aya"
