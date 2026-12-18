package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import android.content.Intent
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.ui.draw.clip
import androidx.compose.foundation.combinedClickable
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ReaderScreen(c: AppContainer, nav: NavController, sura: Int, startAya: Int) {
    val prefs = c.prefs
    val rec = c.recitation
    val info = Quran.sura(sura)
    val links = rememberLinks(nav)
    val listState = rememberLazyListState()
    var showDisplay by remember { mutableStateOf(false) }
    var showMemorize by remember { mutableStateOf(false) }
    var showReciters by remember { mutableStateOf(false) }
    val hasBasmala = sura != 1 && sura != 9
    val offset = if (hasBasmala) 1 else 0

    LaunchedEffect(sura, startAya) { listState.scrollToItem((startAya - 1 + offset + 1).coerceAtLeast(0).coerceAtMost(info.ayahCount + offset)) }
    LaunchedEffect(listState) {
        snapshotFlow { listState.firstVisibleItemIndex }.collect { idx ->
            val aya = (idx - offset).coerceIn(1, info.ayahCount)
            prefs.setLast(sura, aya)
        }
    }
    val playing = rec.current
    LaunchedEffect(playing) {
        if (playing != null && playing.sura == sura && prefs.followAudio) {
            listState.animateScrollToItem(playing.aya - 1 + offset + 1)
        }
    }

    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar(info.transcription, onBack = { nav.popBackStack() }) {
                IconButton({ nav.navigate("mushaf/${Quran.pageOf(sura, 1)}") }) { Icon(Icons.Rounded.AutoStories, "Страницы") }
                IconButton({ nav.navigate("immersive/$sura/1") }) { Icon(Icons.Rounded.Fullscreen, "Аят на экране") }
                IconButton({ showDisplay = true }) { Icon(Icons.Rounded.TextFields, "Вид") }
            }
        },
        bottomBar = { PlayerBar(c, sura, onMemorize = { showMemorize = true }, onReciter = { showReciters = true }) },
    ) { pad ->
        LazyColumn(
            Modifier.padding(pad).swipeNav({ if (sura < 114) nav.navigate("reader/${sura + 1}/1") { popUpTo("reader/$sura/$startAya") { inclusive = true } } }, { if (sura > 1) nav.navigate("reader/${sura - 1}/1") { popUpTo("reader/$sura/$startAya") { inclusive = true } } }), state = listState,
            contentPadding = PaddingValues(bottom = 16.dp), verticalArrangement = Arrangement.spacedBy(0.dp),
        ) {
            item(key = "head") { SuraHeader(info) }
            if (hasBasmala) item(key = "basmala") {
                RtlText("بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ", Modifier.padding(vertical = 4.dp), MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, textAlign = TextAlign.Center, color = MaterialTheme.colorScheme.primary, lineHeight = 50.sp, fontWeight = FontWeight.Normal))
            }
            itemsIndexed(List(info.ayahCount) { it + 1 }, key = { _, a -> a }) { _, aya ->
                AyahCard(c, sura, aya, highlighted = playing?.sura == sura && playing.aya == aya, links = links, onPlay = {
                    c.listen.play(sura, aya)
                })
            }
            if (sura == 114) item(key = "enddua") { EndDuaCard() }
            item { Spacer(Modifier.height(24.dp)) }
        }
    }
    FootnoteDialog(links)
    if (showDisplay) DisplaySheet(prefs) { showDisplay = false }
    if (showReciters) ReciterDialog(prefs) { showReciters = false }
    if (showMemorize) MemorizeSheet(c, sura, playing?.aya ?: prefs.lastAya) { showMemorize = false }
}

@Composable
private fun SuraHeader(info: SuraInfo) {
    val green = androidx.compose.ui.graphics.Color(0xFF4CAF7A)
    Column(Modifier.fillMaxWidth().padding(top = 22.dp, bottom = 10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        Box(Modifier.fillMaxWidth(0.62f).height(2.dp).background(green))
        Spacer(Modifier.height(3.dp))
        Text("${info.transcription} - ${info.meaning}", Modifier.padding(vertical = 4.dp), style = androidx.compose.ui.text.TextStyle(fontFamily = androidx.compose.ui.text.font.FontFamily.Serif, fontStyle = androidx.compose.ui.text.font.FontStyle.Italic, fontWeight = FontWeight.Bold, fontSize = 16.sp), color = MaterialTheme.colorScheme.onSurfaceVariant)
        Box(Modifier.fillMaxWidth(0.62f).height(2.dp).background(green))
        Text(info.arabic, Modifier.padding(top = 8.dp), fontFamily = ArabicFont, fontSize = 30.sp, color = MaterialTheme.colorScheme.primary)
        Text("${if (info.meccan) "Мекканская" else "Мединская"} · ${info.ayahCount} ${ayahWord(info.ayahCount)}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

/** Compact reading row: the ayah as plain text with its translation. Tap for words, tafsir and actions. */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun AyahCard(c: AppContainer, sura: Int, aya: Int, highlighted: Boolean, links: LinkHandler, onPlay: () -> Unit) {
    val prefs = c.prefs
    val link = MaterialTheme.colorScheme.primary
    var sheet by remember { mutableStateOf(false) }
    val haptic = androidx.compose.ui.platform.LocalHapticFeedback.current
    val bookmarked = c.user.isBookmarked(sura, aya)
    val arabic = remember(sura, aya, prefs.script) { Quran.arabic(prefs.script, sura, aya) }
    val hl = if (highlighted) MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.7f) else androidx.compose.ui.graphics.Color.Transparent
    Column(
        Modifier.fillMaxWidth().background(hl).combinedClickable(
            onClick = { sheet = true },
            onLongClick = { haptic.performHapticFeedback(androidx.compose.ui.hapticfeedback.HapticFeedbackType.LongPress); onPlay() },
        ).padding(horizontal = 5.dp),
    ) {
        Row(Modifier.fillMaxWidth().padding(start = 2.dp, top = 6.dp), verticalAlignment = Alignment.CenterVertically) {
            Text("${sura}:${aya}", style = MaterialTheme.typography.labelSmall.copy(fontSize = 11.sp), color = MaterialTheme.colorScheme.onSurfaceVariant)
            if (bookmarked) Icon(Icons.Rounded.Bookmark, null, tint = link, modifier = Modifier.padding(start = 6.dp).size(14.dp))
        }
        RtlText(
            RichText.parse(arabic, link, prefs.script == Script.Tajweed) + AnnotatedString("  ﴿${arabicNumber(aya)}﴾"),
            Modifier.padding(horizontal = 5.dp, vertical = 4.dp),
            style = MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, fontSize = prefs.arabicSize.sp, lineHeight = (prefs.arabicSize * 1.9f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface),
        )
        if (prefs.showTranslation) {
            prefs.translations.sortedBy { it.ordinal }.forEach { t ->
                RichLinkText(
                    RichText.parse(Quran.translated(t, sura, aya), link), Modifier.padding(start = 15.dp, end = 10.dp, bottom = 8.dp),
                    style = androidx.compose.ui.text.TextStyle(fontFamily = androidx.compose.ui.text.font.FontFamily.Default, fontWeight = FontWeight.Normal, fontSize = prefs.textSize.sp, lineHeight = (prefs.textSize * 1.35f).sp),
                    onLink = links::open,
                )
            }
        }
        if (prefs.showTafsir && prefs.tafsirAvailable) {
            val tafsir = remember(sura, aya) { Quran.tafsir(sura, aya) }
            if (tafsir.isNotBlank()) {
                var expanded by remember { mutableStateOf(false) }
                Text(if (prefs.language == "az") "Təfsir (Əl-Muxtəsər)" else "Тафсир ас-Саади", Modifier.padding(start = 15.dp, top = 2.dp), style = MaterialTheme.typography.labelMedium, color = link)
                Text(remember(tafsir) { app.sakina.reader.ui.tafsirText(tafsir) }, Modifier.padding(start = 15.dp, end = 10.dp), style = MaterialTheme.typography.bodyMedium.copy(fontSize = (prefs.textSize - 1).sp, lineHeight = ((prefs.textSize - 1) * 1.4f).sp), color = MaterialTheme.colorScheme.onSurface)
            }
        }
        c.user.bookmarkOf(sura, aya)?.note?.takeIf { it.isNotBlank() }?.let { Box(Modifier.padding(start = 15.dp, end = 10.dp, bottom = 6.dp)) { NoteBox(it) } }
        Spacer(Modifier.height(10.dp))
    }
    if (sheet) AyahSheet(c, sura, aya, onPlay) { sheet = false }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun AyahSheet(c: AppContainer, sura: Int, aya: Int, onPlay: () -> Unit, onDismiss: () -> Unit) {
    val prefs = c.prefs
    val user = c.user
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    val link = MaterialTheme.colorScheme.primary
    val words = remember(sura, aya, prefs.script) { Quran.words(sura, aya, prefs.script == Script.Tajweed) }
    val mean = remember(sura, aya) { Quran.wordMeanings(sura, aya) }
    val tr = remember(sura, aya) { Quran.wordTranslit(sura, aya) }
    val tafsir = remember(sura, aya) { Quran.tafsir(sura, aya) }
    var bookmarked by remember { mutableStateOf(user.isBookmarked(sura, aya)) }
    DisposableEffect(Unit) { onDispose { WordAudio.stop(); Speaker.stop() } }
    ModalBottomSheet(onDismiss, sheetState = rememberModalBottomSheetState(skipPartiallyExpanded = true)) {
        Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 16.dp).padding(bottom = 32.dp)) {
            Text("${Quran.sura(sura).transcription}, аят $aya", style = MaterialTheme.typography.titleMedium, color = link)
            FlowRow(Modifier.padding(vertical = 6.dp)) {
                IconButton({ onPlay(); onDismiss() }) { Icon(Icons.Rounded.PlayArrow, "Слушать") }
                IconButton({ user.toggleBookmark(sura, aya); bookmarked = !bookmarked }) { Icon(if (bookmarked) Icons.Rounded.Bookmark else Icons.Rounded.BookmarkBorder, "Закладка", tint = if (bookmarked) link else MaterialTheme.colorScheme.onSurfaceVariant) }
                IconButton({ Speaker.speak(ctx, RichText.plain(Quran.translated(prefs.translations.minByOrNull { it.ordinal } ?: Translation.Kuliev, sura, aya))) }) { Icon(Icons.Rounded.RecordVoiceOver, "Озвучить перевод") }
                IconButton({ Cards.open(CardContent(RichText.plain(Quran.translated(prefs.mainTranslation, sura, aya)).trim(), RichText.plain(Quran.arabic(Script.Uthmani, sura, aya)), ayahTitle(sura, aya))); onDismiss() }) { Icon(Icons.Rounded.Palette, "Карточка") }
                IconButton({ clip.setText(AnnotatedString(shareText(prefs, sura, aya))) }) { Icon(Icons.Rounded.ContentCopy, "Копировать") }
                IconButton({
                    val i = Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, shareText(prefs, sura, aya))
                    ctx.startActivity(Intent.createChooser(i, "Поделиться"))
                }) { Icon(Icons.Rounded.Share, "Поделиться") }
            }
            if (bookmarked) {
                var note by remember(sura, aya) { mutableStateOf(user.bookmarkOf(sura, aya)?.note ?: "") }
                OutlinedTextField(note, { note = it; user.bookmarkOf(sura, aya)?.let { b -> user.update(b, b.group, it) } }, Modifier.fillMaxWidth().padding(vertical = 8.dp), label = { Text("Заметка к закладке") }, minLines = 2)
            }
            HorizontalDivider(color = MaterialTheme.colorScheme.outline)
            SectionLabel("По словам")
            TextButton({ WordAudio.playAll(sura, aya, words.size) }) { Icon(Icons.Rounded.VolumeUp, null); Spacer(Modifier.width(6.dp)); Text("Прослушать по словам") }
            androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
            FlowRow(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                words.forEachIndexed { n, w ->
                    Surface(onClick = { WordAudio.play(sura, aya, n + 1) }, shape = MaterialTheme.shapes.small, color = MaterialTheme.colorScheme.surfaceVariant) {
                        Column(Modifier.padding(horizontal = 10.dp, vertical = 6.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                            Text(RichText.parse(w, link, prefs.script == Script.Tajweed), maxLines = 1, softWrap = false, style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (prefs.arabicSize - 4).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                            tr.getOrNull(n)?.let { Text(it, style = MaterialTheme.typography.labelMedium, color = link) }
                            mean.getOrNull(n)?.let { Text(it, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
                        }
                    }
                }
            }
            }
            if (tafsir.isNotBlank() && prefs.tafsirAvailable) {
                SectionLabel(if (prefs.language == "az") "Təfsir (Əl-Muxtəsər)" else "Тафсир ас-Саади")
                Text(remember(tafsir) { app.sakina.reader.ui.tafsirText(tafsir) }, style = MaterialTheme.typography.bodyMedium.copy(fontSize = prefs.textSize.sp))
            }
        }
    }
}

private fun shareText(prefs: Prefs, sura: Int, aya: Int): String {
    val sb = StringBuilder(RichText.plain(Quran.arabic(Script.Uthmani, sura, aya)))
    prefs.translations.sortedBy { it.ordinal }.forEach { sb.append("\n\n").append(RichText.plain(Quran.translated(it, sura, aya))) }
    sb.append("\n\n— ${Quran.sura(sura).transcription}, ${sura}:${aya}")
    return sb.toString()
}

// ---------------------------------------------------------------------------------------------
// Player bar and sheets
// ---------------------------------------------------------------------------------------------

@Composable
fun PlayerBar(c: AppContainer, sura: Int, onMemorize: () -> Unit, onReciter: () -> Unit) {
    val rec = c.recitation
    val L = c.listen
    val p = c.prefs
    val cur = rec.current
    val playingNow = if (L.active) !L.paused else rec.isPlaying
    Surface(tonalElevation = 0.dp, border = androidx.compose.foundation.BorderStroke(1.dp, MaterialTheme.colorScheme.outline), color = MaterialTheme.colorScheme.surface, modifier = Modifier.navigationBarsPadding()) {
        Column {
        Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 4.dp), horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
            Text("Слушать:", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Pill("Арабский", p.listenArabic) { p.setListenArabic(!p.listenArabic) }
            Pill("Перевод", p.listenTranslation) { p.setListenTranslation(!p.listenTranslation) }
            if (p.tafsirAvailable) Pill("Тафсир", p.listenTafsir) { p.setListenTafsir(!p.listenTafsir) }
        }
        Row(Modifier.fillMaxWidth().padding(horizontal = 8.dp, vertical = 6.dp), verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f).padding(start = 8.dp)) {
                Text(if (cur != null) "${Quran.sura(cur.sura).transcription}, аят ${cur.aya}" else "Слушать суру", maxLines = 1)
                Text(if (rec.nowPart.isNotEmpty()) "Сейчас: ${rec.nowPart} (голос диктора)" else Content.reciters.firstOrNull { it.folder == c.prefs.reciter }?.title ?: c.prefs.reciter, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 1)
            }
            val ctx = androidx.compose.ui.platform.LocalContext.current
            val saved = rec.isDownloaded(c.prefs.reciter, sura)
            if (rec.downloadProgress >= 0) Text("${rec.downloadProgress}%", style = MaterialTheme.typography.labelMedium)
            else IconButton({
                if (saved) { rec.deleteDownloaded(c.prefs.reciter, sura); android.widget.Toast.makeText(ctx, "Скачанное аудио удалено", android.widget.Toast.LENGTH_SHORT).show() }
                else rec.download(c.prefs.reciter, sura) { ok -> android.widget.Toast.makeText(ctx, if (ok) "Сура сохранена для офлайна" else "Не удалось скачать", android.widget.Toast.LENGTH_SHORT).show() }
            }) { Icon(if (saved) Icons.Rounded.DownloadDone else Icons.Rounded.Download, "Скачать") }
            IconButton({ rec.setSleepTimer(when (rec.sleepMinutes) { 0 -> 15; in 1..15 -> 30; in 16..30 -> 60; else -> 0 }) }) {
                Icon(Icons.Rounded.Bedtime, "Таймер сна", tint = if (rec.sleepMinutes > 0) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant)
            }
            IconButton(onReciter) { Icon(Icons.Rounded.RecordVoiceOver, "Чтец") }
            IconButton(onMemorize) { Icon(Icons.Rounded.Repeat, "Заучивание") }
            if (cur != null) {
                IconButton({ if (L.active) L.previous() else rec.previous() }) { Icon(Icons.Rounded.SkipPrevious, "Назад") }
                FilledIconButton({ if (L.active) L.toggle() else rec.toggle() }) {
                    if (rec.isBuffering && !L.active) CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp, color = MaterialTheme.colorScheme.onPrimary)
                    else Icon(if (playingNow) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Пауза")
                }
                IconButton({ if (L.active) L.next() else rec.next() }) { Icon(Icons.Rounded.SkipNext, "Вперёд") }
                IconButton({ L.stop() }) { Icon(Icons.Rounded.Close, "Стоп") }
            } else {
                FilledIconButton({ L.play(sura, 1) }) { Icon(Icons.Rounded.PlayArrow, "Слушать") }
            }
        }
        }
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun DisplaySheet(prefs: Prefs, onDismiss: () -> Unit) {
    ModalBottomSheet(onDismiss) {
        Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 20.dp).padding(bottom = 32.dp)) {
            SectionLabel("Арабский текст")
            @OptIn(ExperimentalLayoutApi::class)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { Script.entries.forEach { Pill(it.title, prefs.script == it) { prefs.setScript(it) } } }
            SectionLabel("Перевод")
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text("Показывать перевод", Modifier.weight(1f)); Switch(prefs.showTranslation, prefs::setShowTranslation)
            }
            @OptIn(ExperimentalLayoutApi::class)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                TranslationPicker(prefs)
            }
            if (prefs.tafsirAvailable) Row(verticalAlignment = Alignment.CenterVertically) {
                Text("Показывать тафсир под аятом", Modifier.weight(1f)); Switch(prefs.showTafsir, prefs::setShowTafsir)
            }
            SectionLabel("Размер арабского: ${prefs.arabicSize}")
            Slider(prefs.arabicSize.toFloat(), { prefs.setArabicSize(it.toInt()) }, valueRange = 20f..52f)
            SectionLabel("Размер перевода: ${prefs.textSize}")
            Slider(prefs.textSize.toFloat(), { prefs.setTextSize(it.toInt()) }, valueRange = 12f..28f)
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text("Следовать за чтецом", Modifier.weight(1f)); Switch(prefs.followAudio, prefs::setFollowAudio)
            }
            Row(verticalAlignment = Alignment.CenterVertically) {
                Text("Не гасить экран", Modifier.weight(1f)); Switch(prefs.keepScreenOn, prefs::setKeepScreenOn)
            }
        }
    }
}

@Composable
fun ReciterDialog(prefs: Prefs, onDismiss: () -> Unit) {
    AlertDialog(
        onDismissRequest = onDismiss,
        title = { Text("Чтец", fontWeight = FontWeight.Bold) },
        text = {
            LazyColumn {
                itemsIndexed(Content.reciters) { _, r ->
                    Row(Modifier.fillMaxWidth().clickableRow { prefs.setReciter(r.folder); onDismiss() }.padding(vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
                        RadioButton(prefs.reciter == r.folder, null)
                        Text(r.title, Modifier.padding(start = 12.dp))
                    }
                }
            }
        },
        confirmButton = { TextButton(onDismiss) { Text("Закрыть") } },
    )
}

private fun Modifier.clickableRow(onClick: () -> Unit) = this.then(Modifier.clickable(onClick = onClick))

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun MemorizeSheet(c: AppContainer, sura: Int, currentAya: Int, onDismiss: () -> Unit) {
    val max = Quran.sura(sura).ayahCount
    var from by remember { mutableFloatStateOf(currentAya.coerceIn(1, max).toFloat()) }
    var to by remember { mutableFloatStateOf(minOf(max, currentAya + 4).toFloat()) }
    var each by remember { mutableFloatStateOf(3f) }
    var loops by remember { mutableFloatStateOf(1f) }
    ModalBottomSheet(onDismiss) {
        Column(Modifier.padding(horizontal = 20.dp).padding(bottom = 32.dp)) {
            Text("Заучивание", style = MaterialTheme.typography.titleLarge)
            Text("Каждый аят повторяется заданное число раз.", color = MaterialTheme.colorScheme.onSurfaceVariant)
            SectionLabel("С аята ${from.toInt()}")
            Slider(from, { from = it; if (to < it) to = it }, valueRange = 1f..max.toFloat().coerceAtLeast(2f))
            SectionLabel("По аят ${to.toInt()}")
            Slider(to, { to = it.coerceAtLeast(from) }, valueRange = 1f..max.toFloat().coerceAtLeast(2f))
            SectionLabel("Повторов каждого аята: ${each.toInt()}")
            Slider(each, { each = it }, valueRange = 1f..10f, steps = 8)
            SectionLabel("Кругов всего отрывка: ${loops.toInt()}")
            Slider(loops, { loops = it }, valueRange = 1f..10f, steps = 8)
            Spacer(Modifier.height(8.dp))
            Button({
                c.recitation.play(c.prefs.reciter, sura, from.toInt(), to.toInt(), each.toInt(), loops.toInt()); onDismiss()
            }, Modifier.fillMaxWidth()) { Text("Начать") }
        }
    }
}

/** Просьба автора в конце Корана. Это не аят и не хадис: обычная просьба помянуть в дуа. */
@Composable
fun EndDuaCard() {
    Column(
        Modifier.fillMaxWidth().padding(16.dp).clip(androidx.compose.foundation.shape.RoundedCornerShape(20.dp)).background(MaterialTheme.colorScheme.surfaceVariant.copy(alpha = 0.6f)).padding(18.dp),
        verticalArrangement = Arrangement.spacedBy(8.dp),
    ) {
        Text("Просьба автора приложения", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
        RtlText(
            "اللَّهُمَّ اغْفِرْ لِصَاحِبِ هَذَا التَّطْبِيقِ وَلِوَالِدَيْهِ وَلِأَهْلِهِ وَلِجَمِيعِ الْمُسْلِمِينَ وَالْمُسْلِمَاتِ",
            Modifier.fillMaxWidth(),
            MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, textAlign = TextAlign.Center, lineHeight = 46.sp, fontWeight = FontWeight.Normal),
        )
        Text("«О Аллах, прости создателя этого приложения, его родителей, его семью и всех верующих мужчин и женщин».", style = MaterialTheme.typography.bodyLarge)
        Text("Если приложение было вам полезно, помяните в дуа его создателя и его семью, чтобы Аллах простил его. Пусть Аллах примет от всех нас и воздаст вам благом.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
        Text("Это просьба автора, а не аят и не хадис.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}
