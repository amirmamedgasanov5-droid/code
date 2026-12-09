package app.nurayat.quran.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.outlined.Close
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import app.nurayat.quran.data.Quran
import app.nurayat.quran.data.Settings

@Composable
fun BookmarksScreen(settings: Settings, onOpen: (Int) -> Unit) {
    Column(Modifier.fillMaxSize().statusBarsPadding()) {
        Text("Закладки", Modifier.padding(start = 20.dp, top = 16.dp, bottom = 8.dp), style = MaterialTheme.typography.headlineMedium)
        if (settings.bookmarks.isEmpty()) {
            Text("Пока пусто. Нажмите на значок закладки рядом с аятом, чтобы сохранить его.",
                Modifier.padding(20.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        LazyColumn(Modifier.fillMaxSize()) {
            items(settings.bookmarks.toList()) { index ->
                Row(Modifier.fillMaxWidth().clickable { onOpen(index) }.padding(start = 20.dp, top = 8.dp, bottom = 8.dp),
                    verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.weight(1f)) {
                        Text(Quran.label(index), style = MaterialTheme.typography.titleMedium)
                        Text(Quran.russian[index], style = MaterialTheme.typography.bodyMedium, maxLines = 2,
                            color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                    IconButton({ settings.toggleBookmark(index) }) { Icon(Icons.Outlined.Close, "Удалить закладку") }
                }
                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
            }
        }
    }
}
