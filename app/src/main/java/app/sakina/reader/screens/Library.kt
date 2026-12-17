package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import android.graphics.Bitmap
import android.graphics.pdf.PdfRenderer
import android.net.Uri
import android.os.ParcelFileDescriptor
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.animation.core.tween
import androidx.compose.animation.core.animateFloatAsState
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.blur
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.audio.BookSpeaker
import app.sakina.reader.audio.NeuralTts
import app.sakina.reader.data.LibBook
import app.sakina.reader.data.Library
import app.sakina.reader.ui.*
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import java.io.File
import java.net.HttpURLConnection
import java.net.URL

private val coverPalette = listOf(
    listOf(Color(0xFF1F6E46), Color(0xFF0E3B27)), listOf(Color(0xFF1B5E7A), Color(0xFF0B2F45)), listOf(Color(0xFF6B3A1F), Color(0xFF2E170A)),
    listOf(Color(0xFF7A1F3A), Color(0xFF330C19)), listOf(Color(0xFF3A3F8C), Color(0xFF151845)), listOf(Color(0xFF4A6B1F), Color(0xFF1D2D0A)),
)

/** Own-designed cover: gradient, title and a thin frame (no third-party artwork). */
@Composable
fun BookCover(b: LibBook, modifier: Modifier = Modifier, big: Boolean = false) {
    if (b.id == "kitab_tauhid" || b.id == "tamimi_tawhid") { app.sakina.reader.ui.TawhidCover(modifier); return }
    val cols = coverPalette[(b.id.hashCode() and 0x7fffffff) % coverPalette.size]
    Box(modifier.clip(RoundedCornerShape(if (big) 14.dp else 8.dp)).background(Brush.verticalGradient(cols)).padding(if (big) 14.dp else 6.dp), contentAlignment = Alignment.Center) {
        Canvas(Modifier.matchParentSize()) {
            val m = size.minDimension * 0.05f
            drawRoundRect(Color(0xFFE8C46A).copy(alpha = 0.7f), Offset(m, m), Size(size.width - 2 * m, size.height - 2 * m), androidx.compose.ui.geometry.CornerRadius(8f), style = Stroke(width = if (big) 3f else 1.5f))
        }
        Text(b.title, color = Color.White, textAlign = TextAlign.Center, fontFamily = FontFamily.Serif, fontWeight = FontWeight.Bold, fontSize = if (big) 22.sp else 9.sp, lineHeight = if (big) 28.sp else 11.sp, maxLines = if (big) 6 else 5, overflow = TextOverflow.Ellipsis)
    }
}

private suspend fun download(url: String, to: File, onProgress: (Float) -> Unit): Boolean = withContext(Dispatchers.IO) {
    val tmp = File(to.path + ".part")
    try {
        val conn = URL(url).openConnection() as HttpURLConnection
        conn.connectTimeout = 15000; conn.readTimeout = 30000
        val total = conn.contentLengthLong.coerceAtLeast(1)
        conn.inputStream.use { i -> tmp.outputStream().use { o ->
            val buf = ByteArray(64 * 1024); var done = 0L
            while (true) { val n = i.read(buf); if (n < 0) break; o.write(buf, 0, n); done += n; onProgress((done.toFloat() / total).coerceAtMost(1f)) }
        } }
        tmp.renameTo(to)
    } catch (e: Exception) { tmp.delete(); false }
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
fun LibraryScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    var tick by remember { mutableIntStateOf(0) }
    var filter by rememberSaveable { mutableIntStateOf(0) }
    val books = remember(tick) { Library.all(ctx) }
    val p = c.prefs
    val pickPdf = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri -> if (uri != null) pendingAdd = uri to false }
    val pickAudio = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri -> if (uri != null) pendingAdd = uri to true }
    var addMenu by remember { mutableStateOf(false) }
    var asking by remember { mutableStateOf(false) }
    var title by remember { mutableStateOf("") }
    LaunchedEffect(pendingAdd) { if (pendingAdd != null) { asking = true; title = "" } }
    val lastId = p.intOf("lib_last_hash", 0)
    val last = books.firstOrNull { (it.id.hashCode()) == lastId && Library.downloaded(ctx, it) }
    val shown = books.filter { b ->
        when (filter) {
            1 -> Library.downloaded(ctx, b)
            2 -> b.audioUrl != null || BookSpeaker.hasText(ctx, b.id)
            3 -> b.pdfUrl != null
            4 -> p.intOf("lib_fav_${b.id}", 0) == 1
            5 -> b.mine
            else -> true
        }
    }
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = { TopBar("Библиотека", onBack = { nav.popBackStack() }) },
        floatingActionButton = { ExtendedFloatingActionButton(text = { Text("Добавить файл") }, icon = { Icon(Icons.Rounded.Add, null) }, onClick = { addMenu = true }) },
    ) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(start = 20.dp, end = 20.dp, top = 8.dp, bottom = 96.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            if (last != null) item {
                Text("Последняя книга", style = MaterialTheme.typography.headlineSmall, fontFamily = FontFamily.Serif, fontWeight = FontWeight.Bold)
                Spacer(Modifier.height(12.dp))
                val prog = p.intOf("lib_page_${last.id}", 0).toFloat() / p.intOf("lib_count_${last.id}", 1).coerceAtLeast(1)
                Row(Modifier.clickable { nav.navigate("pdf/${last.id}") }, verticalAlignment = Alignment.CenterVertically) {
                    Box(Modifier.size(112.dp), contentAlignment = Alignment.Center) {
                        val track = MaterialTheme.colorScheme.outlineVariant; val arc = MaterialTheme.colorScheme.primary
                        Canvas(Modifier.matchParentSize()) {
                            drawCircle(track, style = Stroke(10f))
                            drawArc(arc, -90f, 360f * prog, false, style = Stroke(10f, cap = StrokeCap.Round))
                        }
                        BookCover(last, Modifier.size(88.dp).clip(CircleShape))
                        Icon(Icons.Rounded.PlayArrow, null, tint = Color.White, modifier = Modifier.size(36.dp))
                    }
                    Column(Modifier.padding(start = 16.dp)) {
                        Text(last.title, style = MaterialTheme.typography.titleLarge, fontFamily = FontFamily.Serif, fontWeight = FontWeight.SemiBold, maxLines = 3)
                        Text(last.author, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Text("Прочитано ${(prog * 100).toInt()}%", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
                    }
                }
            }
            item {
                Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    listOf("Все", "Скачано", "Аудио", "PDF", "Избранное", "Мои файлы").forEachIndexed { i, n -> Pill(n, filter == i) { filter = i } }
                }
            }
            if (shown.isEmpty()) item { Empty(if (filter == 5) "Добавьте свой PDF или аудио кнопкой «Добавить файл»." else "Здесь пока пусто.") }
            items(shown, key = { it.id }) { b ->
                Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(18.dp)).clickable { nav.navigate("libbook/${b.id}") }.background(MaterialTheme.colorScheme.surface).padding(10.dp), verticalAlignment = Alignment.CenterVertically) {
                    BookCover(b, Modifier.width(64.dp).height(90.dp))
                    Column(Modifier.weight(1f).padding(horizontal = 14.dp)) {
                        Text(b.title, style = MaterialTheme.typography.titleMedium, fontFamily = FontFamily.Serif, fontWeight = FontWeight.SemiBold, maxLines = 3, overflow = TextOverflow.Ellipsis)
                        Text(b.author, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant, maxLines = 1)
                        Row(Modifier.padding(top = 6.dp), horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
                            if (b.pdfUrl != null) Text("PDF" + if (b.sizeMb > 0) " · ${b.sizeMb} МБ" else "", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary)
                            if (b.audioUrl != null || BookSpeaker.hasText(ctx, b.id)) Row(verticalAlignment = Alignment.CenterVertically) { Icon(Icons.Rounded.Headphones, null, Modifier.size(14.dp), tint = MaterialTheme.colorScheme.primary); Text(" аудио", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.primary) }
                            if (Library.downloaded(ctx, b)) Icon(Icons.Rounded.CheckCircle, "Скачано", Modifier.size(14.dp), tint = MaterialTheme.colorScheme.primary)
                        }
                    }
                    val fav = p.intOf("lib_fav_${b.id}", 0) == 1
                    IconButton({ p.putInt("lib_fav_${b.id}", if (fav) 0 else 1); tick++ }) { HeartIcon(fav) }
                    //faceVariant) }
                }
            }
            item { Text("Книги — с сайта IslamHouse, где они выложены для свободного распространения. Они скачиваются по нажатию и дальше читаются без интернета.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
        }
    }
    if (addMenu) AlertDialog(
        onDismissRequest = { addMenu = false },
        confirmButton = {},
        title = { Text("Добавить в библиотеку") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Button({ addMenu = false; pickPdf.launch("application/pdf") }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.PictureAsPdf, null); Spacer(Modifier.width(8.dp)); Text("PDF-файл") }
                Button({ addMenu = false; pickAudio.launch("audio/*") }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.Headphones, null); Spacer(Modifier.width(8.dp)); Text("Аудиофайл") }
                Text("Файл копируется в приложение и остаётся только на вашем устройстве.", style = MaterialTheme.typography.bodySmall)
            }
        },
    )
    val add = pendingAdd
    if (asking && add != null) AlertDialog(
        onDismissRequest = { asking = false; pendingAdd = null },
        title = { Text("Название") },
        text = { OutlinedTextField(title, { title = it }, singleLine = true, placeholder = { Text("Например: Китаб …") }) },
        confirmButton = {
            TextButton({
                val (uri, isAudio) = add
                val name = title.ifBlank { "Без названия" }
                asking = false; pendingAdd = null
                val tmp = File(ctx.cacheDir, "import.tmp")
                ctx.contentResolver.openInputStream(uri)?.use { i -> tmp.outputStream().use { i.copyTo(it) } }
                Library.addMine(ctx, name, if (!isAudio) tmp else null, if (isAudio) tmp else null)
                tmp.delete(); tick++
            }) { Text("Добавить") }
        },
        dismissButton = { TextButton({ asking = false; pendingAdd = null }) { Text("Отмена") } },
    )
}

private var pendingAdd by mutableStateOf<Pair<Uri, Boolean>?>(null)

@Composable
fun LibBookScreen(c: AppContainer, nav: NavController, id: String) {
    val ctx = LocalContext.current
    val b = remember(id) { Library.find(ctx, id) }
    val scope = rememberCoroutineScope()
    var tick by remember { mutableIntStateOf(0) }
    var progress by remember { mutableStateOf<Float?>(null) }
    var failed by remember { mutableStateOf(false) }
    if (b == null) { IosScaffold(topBar = { TopBar("Книга", onBack = { nav.popBackStack() }) }) { Box(Modifier.padding(it)) { Empty("Книга не найдена") } }; return }
    val has = remember(tick) { Library.downloaded(ctx, b) }
    val audio = remember(tick) { Library.audioFile(ctx, b.id).takeIf { it.exists() } }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(b.title, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(20.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(14.dp)) {
            BookCover(b, Modifier.width(180.dp).height(250.dp), big = true)
            Text(b.title, style = MaterialTheme.typography.headlineSmall, fontFamily = FontFamily.Serif, fontWeight = FontWeight.Bold, textAlign = TextAlign.Center)
            Text(b.author, color = MaterialTheme.colorScheme.onSurfaceVariant)
            if (b.about.isNotBlank()) Text(b.about, textAlign = TextAlign.Center, style = MaterialTheme.typography.bodyLarge)
            if (b.pdfUrl != null) {
                if (has) {
                    Button({ nav.navigate("pdf/${b.id}") }, Modifier.fillMaxWidth().height(52.dp)) { Icon(Icons.Rounded.MenuBook, null); Spacer(Modifier.width(8.dp)); Text("Читать") }
                } else {
                    val pr = progress
                    LoadingButton("Скачать и читать" + if (b.sizeMb > 0) " (${b.sizeMb} МБ)" else "", "Скачивание ${((pr ?: 0f) * 100).toInt()}%", pr != null, {
                        failed = false; progress = 0f
                        scope.launch { val ok = download(b.pdfUrl, Library.pdfFile(ctx, b.id)) { progress = it }; progress = null; failed = !ok; tick++ }
                    }, Modifier.fillMaxWidth().height(52.dp), icon = { Icon(Icons.Rounded.Download, null) })
                    progress?.let { LinearProgressIndicator({ it }, Modifier.fillMaxWidth()) }
                    if (failed) Text("Не удалось скачать. Проверьте интернет и попробуйте ещё раз.", color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
                }
            }
            if (b.audioParts.isNotEmpty()) AudioPlayerCard(b.audioParts, b.audioParts.indices.map { "Часть ${it + 1}" })
            else if (audio != null) AudioPlayerCard(listOf(Uri.fromFile(audio).toString()), listOf(b.title))
            else if (b.audioUrl != null) Text("Аудио доступно только после добавления файла.", style = MaterialTheme.typography.bodySmall)
            if (remember(b.id) { BookSpeaker.hasText(ctx, b.id) }) TtsCard(b)
            else if (b.audioParts.isEmpty() && audio == null && !b.mine) Text("Озвучка для этой книги недоступна: в PDF нет текстового слоя (это сканы).", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            if (b.mine || has) OutlinedButton({
                if (b.mine) Library.removeMine(ctx, b.id) else Library.pdfFile(ctx, b.id).delete()
                if (b.mine) nav.popBackStack() else tick++
            }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.Delete, null); Spacer(Modifier.width(8.dp)); Text(if (b.mine) "Удалить из библиотеки" else "Удалить скачанное") }
            if (!b.mine && b.pdfUrl != null) TextButton({
                ctx.startActivity(android.content.Intent.createChooser(android.content.Intent(android.content.Intent.ACTION_SEND).setType("text/plain").putExtra(android.content.Intent.EXTRA_TEXT, "${b.title}\n${b.pdfUrl}"), null))
            }) { Icon(Icons.Rounded.Share, null); Spacer(Modifier.width(6.dp)); Text("Поделиться ссылкой") }
            if (b.mine && b.pdfUrl == null && audio == null) Text("Файл не найден.")
            if (b.mine) {
                var show by remember { mutableStateOf(false) }
                val pickAudio = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
                    if (uri != null) { ctx.contentResolver.openInputStream(uri)?.use { i -> Library.audioFile(ctx, b.id).outputStream().use { i.copyTo(it) } }; tick++ }
                }
                if (audio == null) OutlinedButton({ pickAudio.launch("audio/*") }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.Headphones, null); Spacer(Modifier.width(8.dp)); Text("Прикрепить аудио") }
                @Suppress("UNUSED_VARIABLE") val s = show
            }
        }
    }
}

@Composable
private fun NeuralVoiceBlock() {
    val ctx = LocalContext.current
    val scope = rememberCoroutineScope()
    val prefs = remember { ctx.getSharedPreferences("sakina_tts", 0) }
    @Suppress("UNUSED_VARIABLE") val ver = NeuralTts.version
    LaunchedEffect(Unit) { val v = prefs.getString("neural", "") ?: ""; if (v.isNotEmpty() && NeuralTts.ready(ctx, v)) BookSpeaker.neural = v }
    var pick by remember { mutableStateOf(NeuralTts.voices.first().id) }
    var busy by remember { mutableStateOf(false) }
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text("Нейроголос (офлайн)", fontWeight = FontWeight.SemiBold)
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.horizontalScroll(rememberScrollState())) {
            NeuralTts.voices.forEach { v ->
                val ok = NeuralTts.ready(ctx, v.id)
                FilterChip(pick == v.id, { pick = v.id }, { Text(v.title.substringBefore(" —") + if (ok) " ✓" else "") })
            }
        }
        Text(NeuralTts.voices.first { it.id == pick }.title, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        val ready = NeuralTts.ready(ctx, pick)
        val pr = NeuralTts.progress
        if (!ready) {
            LoadingButton("Скачать голос (около 63 МБ)", "Скачивание ${((pr ?: 0f) * 100).toInt()}%", busy || pr != null, {
                busy = true
                scope.launch { kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.IO) { NeuralTts.download(ctx, pick) }; busy = false }
            }, Modifier.fillMaxWidth(), icon = { Icon(Icons.Rounded.Download, null) })
            pr?.let { LinearProgressIndicator({ it }, Modifier.fillMaxWidth()) }
            if (NeuralTts.error) Text("Не удалось скачать голос. Проверьте интернет.", color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall)
        } else {
            val on = BookSpeaker.neural == pick
            Button({ val n = if (on) "" else pick; BookSpeaker.useNeural(n); prefs.edit().putString("neural", n).apply() }, Modifier.fillMaxWidth()) {
                Text(if (on) "Использован нейроголос — вернуть голос телефона" else "Читать этим голосом")
            }
            TextButton({ NeuralTts.delete(ctx, pick); if (BookSpeaker.neural == pick) { BookSpeaker.useNeural(""); prefs.edit().putString("neural", "").apply() } }) { Text("Удалить голос") }
        }
        if (NeuralTts.loading) Text("Загрузка модели в память…", style = MaterialTheme.typography.bodySmall)
    }
}

@Composable
private fun TtsCard(b: LibBook) {
    val ctx = LocalContext.current
    val prefs = remember { ctx.getSharedPreferences("sakina_tts", 0) }
    LaunchedEffect(b.id) { BookSpeaker.open(ctx, b.id, prefs.getInt("pos_" + b.id, 0)) }
    LaunchedEffect(BookSpeaker.index, BookSpeaker.bookId) { if (BookSpeaker.bookId == b.id) prefs.edit().putInt("pos_" + b.id, BookSpeaker.index).apply() }
    var menu by remember { mutableStateOf(false) }
    SCard {
        Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Icon(Icons.Rounded.RecordVoiceOver, null, tint = MaterialTheme.colorScheme.primary)
                Spacer(Modifier.width(8.dp))
                Text("Озвучка", fontWeight = FontWeight.Bold, style = MaterialTheme.typography.titleMedium)
            }
            if (!BookSpeaker.ready && BookSpeaker.neural.isEmpty()) Text("Подготовка голоса…", style = MaterialTheme.typography.bodySmall)
            LoadBar(BookSpeaker.extracting || NeuralTts.loading, Modifier.clip(RoundedCornerShape(2.dp)))
            if (BookSpeaker.extracting) Text("Извлекаю текст из PDF…", style = MaterialTheme.typography.bodySmall)
            if (BookSpeaker.failed && BookSpeaker.bookId == b.id) Text("В этом PDF нет читаемого текста (скан или нестандартные шрифты), озвучить не получится.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.error)
            val mine = BookSpeaker.bookId == b.id
            val total = if (mine) BookSpeaker.total else 0
            if (total > 0) {
                Text("Абзац ${BookSpeaker.index + 1} из $total", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Slider(BookSpeaker.index.toFloat(), { BookSpeaker.seekTo(it.toInt()) }, valueRange = 0f..(total - 1).coerceAtLeast(1).toFloat())
                Text(BookSpeaker.current().take(220) + if (BookSpeaker.current().length > 220) "…" else "", style = MaterialTheme.typography.bodyMedium, maxLines = 5, overflow = TextOverflow.Ellipsis)
            }
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceEvenly, verticalAlignment = Alignment.CenterVertically) {
                IconButton({ BookSpeaker.seek(-1) }) { Icon(Icons.Rounded.SkipPrevious, "Назад") }
                FilledIconButton({ BookSpeaker.toggle() }, Modifier.size(56.dp)) { Icon(if (BookSpeaker.playing) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Играть") }
                IconButton({ BookSpeaker.seek(1) }) { Icon(Icons.Rounded.SkipNext, "Вперёд") }
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp), modifier = Modifier.horizontalScroll(rememberScrollState())) {
                listOf(0.8f, 1f, 1.15f, 1.3f).forEach { sp ->
                    FilterChip(BookSpeaker.speed == sp, { BookSpeaker.speed = sp; BookSpeaker.applySpeed() }, { Text("×$sp") })
                }
            }
            NeuralVoiceBlock()
            var dictOpen by remember { mutableStateOf(false) }
            var draft by remember { mutableStateOf("") }
            TextButton({ draft = BookSpeaker.userDict; dictOpen = true }) { Icon(Icons.Rounded.Spellcheck, null); Spacer(Modifier.width(6.dp)); Text("Произношение слов") }
            if (dictOpen) AlertDialog(
                onDismissRequest = { dictOpen = false },
                title = { Text("Как читать слова") },
                text = {
                    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                        Text("По одному правилу в строке: слово=как читать. Например:\nтаухид=тау́хид\nширк=шир́к\nИбн Усеймин=Ибн Усеймин\nУдарение — знак ́ после гласной. Пишите так, как слышится по-русски.", style = MaterialTheme.typography.bodySmall)
                        OutlinedTextField(draft, { draft = it }, Modifier.fillMaxWidth().heightIn(min = 140.dp))
                    }
                },
                confirmButton = { TextButton({ BookSpeaker.saveDict(ctx, draft); dictOpen = false }) { Text("Сохранить") } },
                dismissButton = { TextButton({ dictOpen = false }) { Text("Отмена") } },
            )
            if (BookSpeaker.neural.isEmpty() && BookSpeaker.voices.isNotEmpty()) Box {
                OutlinedButton({ menu = true }, Modifier.fillMaxWidth()) { Text("Голос: " + (BookSpeaker.voices.firstOrNull { it.first == BookSpeaker.voiceName }?.second ?: "по умолчанию"), maxLines = 1, overflow = TextOverflow.Ellipsis) }
                DropdownMenu(menu, { menu = false }) {
                    BookSpeaker.voices.forEach { (n, l) -> DropdownMenuItem({ Text(l) }, { BookSpeaker.setVoice(n); menu = false }) }
                }
            }
            if (BookSpeaker.neural.isEmpty()) Text("Сейчас читает голос телефона. Нейроголос ниже звучит намного естественнее и работает без интернета.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}

@Composable
private fun AudioPlayerCard(items: List<String>, titles: List<String>) {
    val ctx = LocalContext.current
    val player = remember {
        androidx.media3.exoplayer.ExoPlayer.Builder(ctx).build().apply {
            setMediaItems(items.map { androidx.media3.common.MediaItem.fromUri(it) }); prepare()
        }
    }
    DisposableEffect(Unit) { onDispose { player.release() } }
    var playing by remember { mutableStateOf(false) }
    var pos by remember { mutableLongStateOf(0L) }
    var dur by remember { mutableLongStateOf(1L) }
    var idx by remember { mutableIntStateOf(0) }
    var open by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { while (true) { playing = player.isPlaying; pos = player.currentPosition; dur = player.duration.coerceAtLeast(1L); idx = player.currentMediaItemIndex; kotlinx.coroutines.delay(400) } }
    SCard {
        Text(titles.getOrElse(idx) { "" }, fontWeight = FontWeight.SemiBold)
        Row(verticalAlignment = Alignment.CenterVertically) {
            FilledIconButton({ if (player.isPlaying) player.pause() else player.play() }, Modifier.size(52.dp)) { Icon(if (playing) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Воспроизвести") }
            Column(Modifier.padding(start = 12.dp).weight(1f)) {
                Slider(pos.toFloat(), { player.seekTo(it.toLong()); pos = it.toLong() }, valueRange = 0f..dur.toFloat())
                Text("${fmt(pos)} / ${fmt(dur)}", style = MaterialTheme.typography.labelSmall)
            }
        }
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceEvenly, verticalAlignment = Alignment.CenterVertically) {
            if (items.size > 1) IconButton({ player.seekToPreviousMediaItem() }) { Icon(Icons.Rounded.SkipPrevious, "Предыдущая часть") }
            TextButton({ player.seekTo((player.currentPosition - 15000).coerceAtLeast(0)) }) { Text("−15 с") }
            TextButton({ player.setPlaybackSpeed(if (player.playbackParameters.speed >= 2f) 1f else player.playbackParameters.speed + 0.25f) }) { Text("Скорость") }
            TextButton({ player.seekTo(player.currentPosition + 15000) }) { Text("+15 с") }
            if (items.size > 1) IconButton({ player.seekToNextMediaItem() }) { Icon(Icons.Rounded.SkipNext, "Следующая часть") }
        }
        if (items.size > 1) {
            TextButton({ open = !open }) { Text(if (open) "Скрыть части" else "Все части (${items.size})") }
            androidx.compose.animation.AnimatedVisibility(open, enter = androidx.compose.animation.expandVertically(androidx.compose.animation.core.tween(380, easing = app.sakina.reader.ui.Motion.ease)) + androidx.compose.animation.fadeIn(), exit = androidx.compose.animation.shrinkVertically() + androidx.compose.animation.fadeOut()) { Column { titles.forEachIndexed { i, t -> Text(t, Modifier.fillMaxWidth().clickable { player.seekTo(i, 0); player.play() }.padding(vertical = 8.dp), color = if (i == idx) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurface, fontWeight = if (i == idx) FontWeight.Bold else FontWeight.Normal) } } }
        }
    }
}

private fun fmt(ms: Long): String { val s = ms / 1000; return "%d:%02d".format(s / 60, s % 60) }

/** One PDF page: space is reserved by the page proportions, a small sharp-enough preview appears first, the full page fades in over it. */
@Composable
private fun PdfPage(renderer: PdfRenderer, i: Int, width: Int, ratios: HashMap<Int, Float>) {
    val reduced = rememberReducedMotion()
    var ratio by remember(i) { mutableFloatStateOf(ratios[i] ?: ratios[-1] ?: 0.707f) }
    var small by remember(i) { mutableStateOf<Bitmap?>(null) }
    var full by remember(i) { mutableStateOf<Bitmap?>(null) }
    LaunchedEffect(i) {
        withContext(Dispatchers.IO) {
            suspend fun render(w: Int): Bitmap? = synchronized(renderer) {
                val page = renderer.openPage(i)
                try {
                    ratios[i] = page.width.toFloat() / page.height
                    val h = (w.toFloat() * page.height / page.width).toInt()
                    Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888).also { it.eraseColor(android.graphics.Color.WHITE); page.render(it, null, null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY) }
                } finally { page.close() }
            }
            val sm = render((width / 5).coerceAtLeast(80)); small = sm; ratios[i]?.let { ratio = it }
            full = render(width)
        }
    }
    val fullA by animateFloatAsState(if (full != null) 1f else 0f, tween(if (reduced) 0 else 250), label = "page")
    Box(Modifier.fillMaxWidth().aspectRatio(ratio)) {
        if (small == null) SkeletonBox(Modifier.fillMaxSize(), RoundedCornerShape(0.dp))
        small?.let { Image(it.asImageBitmap(), null, Modifier.fillMaxSize().blur(if (full == null) 3.dp else 0.dp), contentScale = androidx.compose.ui.layout.ContentScale.FillBounds) }
        full?.let { Image(it.asImageBitmap(), null, Modifier.fillMaxSize().alpha(fullA), contentScale = androidx.compose.ui.layout.ContentScale.FillBounds) }
    }
}

@Composable
fun PdfReaderScreen(c: AppContainer, nav: NavController, id: String) {
    val ctx = LocalContext.current
    val b = remember(id) { Library.find(ctx, id) }
    val file = remember(id) { Library.pdfFile(ctx, id) }
    val p = c.prefs
    val renderer = remember(id) { try { PdfRenderer(ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)) } catch (e: Exception) { null } }
    DisposableEffect(id) { onDispose { runCatching { renderer?.close() } } }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(b?.title ?: "Книга", onBack = { nav.popBackStack() }) }) { pad ->
        if (renderer == null) { Box(Modifier.padding(pad)) { Empty("Не удалось открыть файл. Скачайте книгу заново.") }; return@IosScaffold }
        val count = renderer.pageCount
        val state = rememberLazyListState(initialFirstVisibleItemIndex = p.intOf("lib_page_$id", 0).coerceIn(0, (count - 1).coerceAtLeast(0)))
        LaunchedEffect(state) {
            snapshotFlow { state.firstVisibleItemIndex }.collect { p.putInt("lib_page_$id", it); p.putInt("lib_count_$id", count); p.putInt("lib_last_hash", id.hashCode()) }
        }
        val width = (ctx.resources.displayMetrics.widthPixels).coerceAtMost(1400)
        val ratios = remember(id) { HashMap<Int, Float>().also { m -> runCatching { synchronized(renderer) { renderer.openPage(0).use { pg -> m[-1] = pg.width.toFloat() / pg.height } } } } }
        Box(Modifier.padding(pad).fillMaxSize()) {
            LazyColumn(Modifier.fillMaxSize(), state = state, verticalArrangement = Arrangement.spacedBy(6.dp)) {
                items(count) { i ->
                    PdfPage(renderer, i, width, ratios)
                }
            }
            Surface(Modifier.align(Alignment.BottomCenter).padding(12.dp), shape = RoundedCornerShape(20.dp), tonalElevation = 6.dp, shadowElevation = 4.dp) {
                Text("${state.firstVisibleItemIndex + 1} / $count", Modifier.padding(horizontal = 14.dp, vertical = 6.dp), style = MaterialTheme.typography.labelLarge)
            }
        }
    }
}
