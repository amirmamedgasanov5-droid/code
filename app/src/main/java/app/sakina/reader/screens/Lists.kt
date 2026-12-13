package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material.icons.rounded.Edit
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

@Composable
fun SearchScreen(c: AppContainer, nav: NavController) {
    var query by rememberSaveable { mutableStateOf("") }
    var results by remember { mutableStateOf<List<Quran.Hit>>(emptyList()) }
    val focus = remember { FocusRequester() }
    val link = MaterialTheme.colorScheme.primary
    val t = c.prefs.translations.firstOrNull() ?: Translation.Kuliev
    LaunchedEffect(query) {
        kotlinx.coroutines.delay(250)
        results = kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.Default) { Quran.search(query, t) }
    }
    LaunchedEffect(Unit) { focus.requestFocus() }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Поиск", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).padding(horizontal = 16.dp)) {
            OutlinedTextField(
                query, { query = it }, Modifier.fillMaxWidth().focusRequester(focus), singleLine = true,
                placeholder = { Text("Слово по-русски или по-арабски") }, leadingIcon = { Icon(Icons.Rounded.Search, null) },
            )
            Spacer(Modifier.height(8.dp))
            if (query.length >= 2) Text("Найдено: ${results.size}${if (results.size >= 200) "+" else ""}", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
            LazyColumn(verticalArrangement = Arrangement.spacedBy(10.dp), contentPadding = PaddingValues(vertical = 8.dp)) {
                items(results) { h ->
                    SCard(onClick = { nav.navigate("reader/${h.ref.sura}/${h.ref.aya}") }) {
                        Text("${Quran.sura(h.ref.sura).transcription} · ${h.ref.sura}:${h.ref.aya}", style = MaterialTheme.typography.labelLarge, color = link)
                        Spacer(Modifier.height(6.dp))
                        Text(RichText.plain(h.translation))
                    }
                }
            }
        }
    }
}

@Composable
fun BookmarksScreen(c: AppContainer, nav: NavController) {
    val user = c.user
    var group by rememberSaveable { mutableStateOf(ALL) }
    var newGroup by remember { mutableStateOf(false) }
    var editing by remember { mutableStateOf<Bookmark?>(null) }
    var query by rememberSaveable { mutableStateOf("") }
    var period by rememberSaveable { mutableStateOf(0) }
    var newestFirst by rememberSaveable { mutableStateOf(false) }
    val now = System.currentTimeMillis()
    val day = 24L * 3600 * 1000
    val since = when (period) { 1 -> now - day; 2 -> now - 7 * day; 3 -> now - 30 * day; else -> 0L }
    val q = query.trim().lowercase()
    val items = when (group) {
        ALL -> user.bookmarks.distinctBy { it.sura to it.aya }
        NOTES -> user.bookmarks.filter { it.note.isNotBlank() }.distinctBy { it.sura to it.aya }
        else -> user.bookmarks.filter { it.group == group }
    }.filter { b ->
        (since == 0L || b.time >= since) && (q.isEmpty() ||
            b.note.lowercase().contains(q) || b.group.lowercase().contains(q) ||
            "${b.sura}:${b.aya}" == q || Quran.sura(b.sura).transcription.lowercase().contains(q) || Quran.sura(b.sura).arabic.contains(q) ||
            RichText.plain(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya)).lowercase().contains(q))
    }.let { l -> if (newestFirst) l.sortedByDescending { it.time } else l.sortedWith(compareBy({ it.sura }, { it.aya })) }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = {
        TopBar("Закладки", onBack = { nav.popBackStack() }) {
            TextButton({ newGroup = true }) { Text("Новая группа") }
        }
    }) { pad ->
        Column(Modifier.padding(pad)) {
            OutlinedTextField(
                query, { query = it }, Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 4.dp), singleLine = true,
                placeholder = { Text("Поиск: слово, заметка, сура, 2:255") }, leadingIcon = { Icon(Icons.Rounded.Search, null) },
                trailingIcon = { if (query.isNotEmpty()) IconButton({ query = "" }) { Icon(Icons.Rounded.Close, "Очистить") } },
            )
            androidx.compose.foundation.lazy.LazyRow(contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                listOf("Всё время", "Сегодня", "Неделя", "Месяц").forEachIndexed { i, n -> item { Pill(n, period == i) { period = i } } }
                item { Pill(if (newestFirst) "Новые сверху" else "По порядку Корана", true) { newestFirst = !newestFirst } }
            }
            Spacer(Modifier.height(6.dp))
            androidx.compose.foundation.lazy.LazyRow(contentPadding = PaddingValues(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                item { Pill("Все (${user.bookmarks.distinctBy { it.sura to it.aya }.size})", group == ALL) { group = ALL } }
                val withNotes = user.bookmarks.count { it.note.isNotBlank() }
                if (withNotes > 0) item { Pill("С заметками ($withNotes)", group == NOTES) { group = NOTES } }
                items(user.groups.toList()) { g ->
                    Pill("$g (${user.bookmarks.count { it.group == g }})", g == group) { group = g }
                }
            }
            if (group != ALL && group != NOTES && group != UserData.DEFAULT_GROUP) TextButton({ user.removeGroup(group); group = UserData.DEFAULT_GROUP }, Modifier.padding(start = 8.dp)) { Text("Удалить группу «$group»") }
            if (items.isEmpty()) Empty("В этой группе пока пусто. Нажмите на закладку у аята при чтении.")
            LazyColumn(contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
                items(items) { b ->
                    SCard(onClick = { nav.navigate("reader/${b.sura}/${b.aya}") }) {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Column(Modifier.weight(1f)) {
                                Text("${Quran.sura(b.sura).transcription}, аят ${b.aya}", style = MaterialTheme.typography.titleMedium)
                                if (group == ALL || group == NOTES) {
                                    val gs = user.bookmarks.filter { it.sura == b.sura && it.aya == b.aya }.map { it.group }.filter { it != UserData.DEFAULT_GROUP }
                                    if (gs.isNotEmpty()) Text(gs.joinToString(" · "), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                                }
                            }
                            IconButton({ editing = b }) { Icon(Icons.Rounded.Edit, "Изменить") }
                            IconButton({ user.toggleBookmark(b.sura, b.aya) }) { Icon(Icons.Rounded.Delete, "Удалить") }
                        }
                        Spacer(Modifier.height(6.dp))
                        Text(RichText.plain(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya)), maxLines = 3, style = MaterialTheme.typography.bodyMedium)
                        if (b.note.isNotBlank()) { Spacer(Modifier.height(8.dp)); NoteBox(b.note) }
                    }
                }
            }
        }
    }
    if (newGroup) {
        var name by remember { mutableStateOf("") }
        AlertDialog(onDismissRequest = { newGroup = false }, title = { Text("Новая группа") },
            text = { OutlinedTextField(name, { name = it }, singleLine = true) },
            confirmButton = { TextButton({ user.addGroup(name); if (name.isNotBlank()) group = name.trim(); newGroup = false }) { Text("Создать") } },
            dismissButton = { TextButton({ newGroup = false }) { Text("Отмена") } })
    }
    editing?.let { b ->
        var g by remember { mutableStateOf(b.group) }
        var note by remember { mutableStateOf(b.note) }
        AlertDialog(onDismissRequest = { editing = null }, title = { Text("Закладка ${b.sura}:${b.aya}") },
            text = {
                Column {
                    OutlinedTextField(note, { note = it }, label = { Text("Заметка") })
                    Spacer(Modifier.height(8.dp))
                    user.groups.forEach { name -> Row(Modifier.fillMaxWidth().clickable { g = name }, verticalAlignment = Alignment.CenterVertically) { RadioButton(g == name, { g = name }); Text(name) } }
                }
            },
            confirmButton = { TextButton({ user.update(b, g, note); editing = null }) { Text("Сохранить") } },
            dismissButton = { TextButton({ editing = null }) { Text("Отмена") } })
    }
}

private const val ALL = "\u0000all"
private const val NOTES = "\u0000notes"
