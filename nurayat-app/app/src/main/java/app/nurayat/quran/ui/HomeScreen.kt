package app.nurayat.quran.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.runtime.CompositionLocalProvider
import app.nurayat.quran.data.Quran
import app.nurayat.quran.data.Settings
import java.util.Calendar

@Composable
fun HomeScreen(settings: Settings, onOpen: (Int) -> Unit, onTab: (String) -> Unit) {
    val dayIndex = remember {
        val c = Calendar.getInstance()
        ((c.get(Calendar.YEAR) * 366 + c.get(Calendar.DAY_OF_YEAR)) * 7919) % Quran.COUNT
    }
    Column(
        Modifier.fillMaxSize().statusBarsPadding().verticalScroll(rememberScrollState()).padding(20.dp),
        verticalArrangement = Arrangement.spacedBy(16.dp),
    ) {
        Text("Нур Аят", style = MaterialTheme.typography.headlineMedium, color = MaterialTheme.colorScheme.primary)

        val last = settings.lastRead
        Card(
            Modifier.fillMaxWidth().clickable { onOpen(if (last >= 0) last else 0) },
            colors = CardDefaults.cardColors(MaterialTheme.colorScheme.primary),
        ) {
            Column(Modifier.padding(20.dp)) {
                Text(if (last >= 0) "Продолжить чтение" else "Начать чтение",
                    style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onPrimary)
                Spacer(Modifier.height(6.dp))
                Text(if (last >= 0) Quran.label(last) else "Аль-Фатиха, 1",
                    style = MaterialTheme.typography.titleLarge, color = MaterialTheme.colorScheme.onPrimary)
            }
        }

        Card(
            Modifier.fillMaxWidth().clickable { onOpen(dayIndex) },
            colors = CardDefaults.cardColors(MaterialTheme.colorScheme.surface),
        ) {
            Column(Modifier.padding(20.dp)) {
                Text("Аят дня · ${Quran.label(dayIndex)}", style = MaterialTheme.typography.labelMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(12.dp))
                CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
                    Text(Quran.arabic[dayIndex], fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp,
                        textAlign = TextAlign.Start, modifier = Modifier.fillMaxWidth())
                }
                Spacer(Modifier.height(10.dp))
                Text(Quran.russian[dayIndex], style = MaterialTheme.typography.bodyLarge)
            }
        }

        Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            QuickTile("Суры и джузы", Modifier.weight(1f)) { onTab("quran") }
            QuickTile("Поиск", Modifier.weight(1f)) { onTab("search") }
        }
    }
}

@Composable
private fun QuickTile(title: String, modifier: Modifier, onClick: () -> Unit) {
    Card(modifier.clickable(onClick = onClick), colors = CardDefaults.cardColors(MaterialTheme.colorScheme.primaryContainer)) {
        Text(title, Modifier.padding(18.dp), style = MaterialTheme.typography.titleMedium,
            color = MaterialTheme.colorScheme.onPrimaryContainer)
    }
}
