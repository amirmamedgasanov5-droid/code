package app.sakina.reader.screens

import android.content.Intent
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.Share
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

@Composable
private fun DuaCard(c: AppContainer, key: String, title: String, arabic: String, text: String, translit: String, target: Int, links: LinkHandler) {
    val link = MaterialTheme.colorScheme.primary
    var count by remember(key) { mutableIntStateOf(c.prefs.counter(key)) }
    val ctx = LocalContext.current
    var showTranslit by remember { mutableStateOf(false) }
    val done = target > 0 && count >= target
    SCard {
        if (title.isNotBlank()) Text(title, style = MaterialTheme.typography.labelLarge, color = link)
        Spacer(Modifier.height(8.dp))
        RtlText(RichText.parse(arabic, link), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize - 2).sp, lineHeight = (c.prefs.arabicSize * 1.8f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
        if (translit.isNotBlank()) {
            Spacer(Modifier.height(8.dp))
            TextButton({ showTranslit = !showTranslit }, contentPadding = PaddingValues(0.dp)) { Text(if (showTranslit) "Скрыть транскрипцию" else "Транскрипция") }
            if (showTranslit) Text(RichText.parse(translit, link), fontStyle = FontStyle.Italic, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        Spacer(Modifier.height(8.dp))
        RichLinkText(RichText.parse(text, link), style = MaterialTheme.typography.bodyLarge.copy(fontSize = c.prefs.textSize.sp, lineHeight = (c.prefs.textSize * 1.45f).sp), onLink = links::open)
        Spacer(Modifier.height(12.dp))
        Row(verticalAlignment = Alignment.CenterVertically) {
            if (target > 0) {
                FilledTonalButton({ count++; c.prefs.setCounter(key, count) }, colors = if (done) ButtonDefaults.filledTonalButtonColors(containerColor = link, contentColor = MaterialTheme.colorScheme.onPrimary) else ButtonDefaults.filledTonalButtonColors()) {
                    Text("$count / $target", fontWeight = FontWeight.Bold)
                }
                IconButton({ count = 0; c.prefs.setCounter(key, 0) }) { Icon(Icons.Rounded.Refresh, "Сбросить") }
            }
            Spacer(Modifier.weight(1f))
            IconButton({
                val s = RichText.plain(arabic) + "\n\n" + RichText.plain(text)
                ctx.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, s), "Поделиться"))
            }) { Icon(Icons.Rounded.Share, "Поделиться") }
        }
    }
}

@Composable
fun AzkarScreen(c: AppContainer, nav: NavController, chapter: Int) {
    val duas = remember(chapter) { Content.duas(chapter) }
    val links = rememberLinks(nav)
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(Content.duaChapterShort.getOrElse(chapter - 1) { "Азкары" }, onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            item { Text(Content.duaChapterTitles.getOrElse(chapter - 1) { "" }, style = MaterialTheme.typography.titleMedium) }
            itemsIndexed(duas) { _, d -> DuaCard(c, "d$chapter.${d.index}", "", d.arabic, d.translation, d.transcription, d.counter, links) }
        }
    }
    FootnoteDialog(links)
}

@Composable
fun MoreDuasScreen(c: AppContainer, nav: NavController) {
    Scaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Мольбы пророков ﷺ", onBack = { nav.popBackStack() }) }) { pad ->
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
    Scaffold(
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
