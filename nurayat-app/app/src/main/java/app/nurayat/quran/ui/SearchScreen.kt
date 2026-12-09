package app.nurayat.quran.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import app.nurayat.quran.data.Quran

@Composable
fun SearchScreen(onOpen: (Int) -> Unit) {
    var query by rememberSaveable { mutableStateOf("") }
    val results = remember(query) { Quran.search(query) }
    Column(Modifier.fillMaxSize().statusBarsPadding()) {
        Text("Поиск", Modifier.padding(start = 20.dp, top = 16.dp), style = MaterialTheme.typography.headlineMedium)
        OutlinedTextField(
            query, { query = it }, singleLine = true,
            placeholder = { Text("Слово, название суры или 2:255") },
            modifier = Modifier.fillMaxWidth().padding(20.dp),
            shape = MaterialTheme.shapes.medium,
        )
        if (query.trim().length >= 2 && results.isEmpty()) {
            Text("Ничего не найдено", Modifier.padding(horizontal = 20.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        LazyColumn(Modifier.fillMaxSize()) {
            items(results) { index ->
                Column(Modifier.fillMaxWidth().clickable { onOpen(index) }.padding(horizontal = 20.dp, vertical = 12.dp)) {
                    Text(Quran.label(index), style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary)
                    Text(Quran.russian[index], style = MaterialTheme.typography.bodyMedium, maxLines = 3)
                }
                HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
            }
        }
    }
}
