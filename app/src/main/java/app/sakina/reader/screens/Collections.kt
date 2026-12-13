package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.input.ImeAction
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

private fun share(ctx: android.content.Context, h: HItem, title: String) {
    val i = android.content.Intent(android.content.Intent.ACTION_SEND).setType("text/plain")
        .putExtra(android.content.Intent.EXTRA_TEXT, "${h.ar}\n\n${h.ru}\n\n— $title, №${h.num}")
    ctx.startActivity(android.content.Intent.createChooser(i, null))
}

@Composable
private fun HadithBody(h: HItem, title: String, onOpen: (() -> Unit)?, c: AppContainer?) {
    val ctx = LocalContext.current
    val arabicStyle = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 24.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface)
    SCard(onClick = onOpen) {
        Text("$title · №${h.num}", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
        if (h.ar.isNotBlank() && onOpen == null) {
            Spacer(Modifier.height(8.dp))
            RtlText(h.ar, style = arabicStyle)
        }
        Spacer(Modifier.height(8.dp))
        Text(h.ru, style = MaterialTheme.typography.bodyLarge, maxLines = if (onOpen != null) 8 else Int.MAX_VALUE)
        if (HadithDb.referential(h)) {
            Spacer(Modifier.height(6.dp))
            Text("Это повторная цепочка передачи: сам текст хадиса — в предыдущих записях (№${(h.num - 1).coerceAtLeast(1)}).", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.primary)
        }
        val clip = androidx.compose.ui.platform.LocalClipboardManager.current
        val full = (if (h.ar.isNotBlank()) h.ar + "\n\n" else "") + h.ru + "\n\n— $title, №${h.num}"
        val copy = { clip.setText(androidx.compose.ui.text.AnnotatedString(full)); android.widget.Toast.makeText(ctx, "Скопировано", android.widget.Toast.LENGTH_SHORT).show() }
        if (onOpen == null) HadithActions(ctx, full, h.ru, h.ar, "$title, №${h.num}")
        else Row(Modifier.fillMaxWidth().padding(top = 4.dp), horizontalArrangement = Arrangement.End) {
            IconButton(copy) { Icon(Icons.Rounded.ContentCopy, "Копировать") }
            IconButton({ share(ctx, h, title) }) { Icon(Icons.Rounded.Share, "Поделиться") }
            IconButton({ Cards.open(CardContent(h.ru, if (h.ar.length <= 260) h.ar else "", "$title, №${h.num}")) }) { Icon(Icons.Rounded.Palette, "Карточка") }
        }
    }
}

@Composable
fun HadithBooksScreen(nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Сборники хадисов", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad)) { HadithBooksList(nav) }
    }
}

@Composable
fun HadithBooksList(nav: NavController) {
    val ctx = LocalContext.current
    val booksState = rememberLoad("books") { HadithDb.books(ctx) }
    val books = booksState.value ?: emptyList()
    var q by rememberSaveable { mutableStateOf("") }
    val dq by produceState(q, q) { if (q.isNotEmpty()) kotlinx.coroutines.delay(300); value = q }
    val foundState = rememberLoad(dq.trim()) { if (dq.trim().length >= 3) HadithDb.search(ctx, dq) else emptyList() }
    val found = foundState.value ?: emptyList()
    val searching = q.trim().length >= 3 && (dq != q || foundState.value == null)
    Column {
    LoadBar(searching || booksState.value == null)
    LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        item {
            OutlinedTextField(q, { q = it }, Modifier.fillMaxWidth(), singleLine = true, placeholder = { Text("Поиск по всем хадисам") },
                leadingIcon = { Icon(Icons.Rounded.Search, null) }, shape = MaterialTheme.shapes.large,
                keyboardOptions = KeyboardOptions(imeAction = ImeAction.Search))
        }
        if (q.trim().length >= 3) {
            if (searching) items(4) { SCard { SkeletonText(Modifier.padding(0.dp), 4) } }
            else if (found.isEmpty()) item { Empty("Ничего не найдено") }
            if (!searching) items(found) { h -> HadithBody(h, books.firstOrNull { it.id == h.book }?.title ?: h.book, { nav.navigate("hadithOne/${h.book}/${h.num}") }, null) }
        } else {
            item {
                SCard(onClick = { nav.navigate("hadiths") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Icon(Icons.Rounded.Book, null, tint = MaterialTheme.colorScheme.primary)
                        Column(Modifier.padding(start = 14.dp)) {
                            Text("Сорок хадисов ан-Навави", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                            Text("40 хадисов с режимом заучивания", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
            if (booksState.value == null) items(3) { SCard { SkeletonRow() } }
            items(books) { b ->
                SCard(onClick = { nav.navigate("hbook/${b.id}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Icon(Icons.Rounded.MenuBook, null, tint = MaterialTheme.colorScheme.primary)
                        Column(Modifier.padding(start = 14.dp)) {
                            Text(b.title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                            Text("${b.count} хадисов на русском и арабском, по разделам", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
            item { Text("Переводы принадлежат своим переводчикам. В Муслиме и Абу Дауде переведена только часть хадисов: показаны те, у которых перевод есть.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
        }
    }
    }
}

@Composable
fun HadithBookScreen(nav: NavController, book: String) {
    val ctx = LocalContext.current
    val title = rememberLoad(book) { HadithDb.title(ctx, book) }.value ?: ""
    val chapsState = rememberLoad(book) { HadithDb.chapters(ctx, book) }
    val chaps = chapsState.value ?: emptyList()
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(title, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad)) {
        LoadBar(chapsState.value == null)
        LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            if (chapsState.value == null) items(8) { SCard { SkeletonRow(lines = 1) } }
            items(chaps) { ch ->
                SCard(onClick = { nav.navigate("hchap/$book/${ch.idx}") }) {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        NumberBadge(ch.idx.coerceAtLeast(0))
                        Text(ch.title, Modifier.padding(start = 14.dp).weight(1f), fontWeight = FontWeight.Medium)
                        Text("${ch.n}", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                    }
                }
            }
        }
        }
    }
}

@Composable
fun HadithChapterScreen(nav: NavController, book: String, chap: Int) {
    val ctx = LocalContext.current
    val title = rememberLoad(book) { HadithDb.title(ctx, book) }.value ?: ""
    val name = rememberLoad(book to chap) { HadithDb.chapters(ctx, book).firstOrNull { it.idx == chap }?.title ?: "" }.value ?: ""
    val listState = rememberLoad(book to chap) { HadithDb.inChapter(ctx, book, chap) }
    val list = listState.value ?: emptyList()
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(name.ifBlank { title }, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad)) {
        LoadBar(listState.value == null)
        LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
            if (listState.value == null) items(4) { SCard { SkeletonText(Modifier.padding(0.dp), 5) } }
            items(list, key = { it.num }) { h -> HadithBody(h, title, { nav.navigate("hadithOne/$book/${h.num}") }, null) }
        }
        }
    }
}

@Composable
fun HadithOneScreen(nav: NavController, book: String, num: Int) {
    val ctx = LocalContext.current
    val title = rememberLoad(book) { HadithDb.title(ctx, book) }.value ?: ""
    val hState = rememberLoad(book to num) { listOfNotNull(HadithDb.one(ctx, book, num)) }
    val h = hState.value?.firstOrNull()
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(title, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(16.dp)) {
            if (hState.value == null) SkeletonText(lines = 9) else if (h == null) Empty("Хадис не найден") else HadithBody(h, title, null, null)
        }
    }
}
