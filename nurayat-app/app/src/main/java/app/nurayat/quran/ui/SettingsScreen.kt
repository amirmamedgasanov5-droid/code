package app.nurayat.quran.ui

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.statusBarsPadding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.RadioButton
import androidx.compose.material3.Slider
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.nurayat.quran.data.RECITERS
import app.nurayat.quran.data.Settings

@Composable
fun SettingsScreen(settings: Settings, onLicenses: () -> Unit) {
    Column(Modifier.fillMaxSize().statusBarsPadding().verticalScroll(rememberScrollState()).padding(bottom = 24.dp)) {
        Text("Ещё", Modifier.padding(start = 20.dp, top = 16.dp, bottom = 8.dp), style = MaterialTheme.typography.headlineMedium)

        Section("Тема")
        listOf("Как в системе", "Светлая", "Тёмная").forEachIndexed { i, name ->
            ChoiceRow(name, settings.theme == i) { settings.applyTheme(i) }
        }

        Section("Текст")
        Column(Modifier.padding(horizontal = 20.dp)) {
            Text("Размер арабского текста", style = MaterialTheme.typography.bodyMedium)
            Slider(settings.arabicSize, { settings.applyArabicSize(it) }, valueRange = 24f..48f)
            Text("Размер перевода", style = MaterialTheme.typography.bodyMedium)
            Slider(settings.translationSize, { settings.applyTranslationSize(it) }, valueRange = 13f..24f)
        }
        Row(Modifier.fillMaxWidth().padding(horizontal = 20.dp, vertical = 4.dp), verticalAlignment = Alignment.CenterVertically) {
            Text("Показывать перевод (Э. Кулиев)", Modifier.weight(1f))
            Switch(settings.showTranslation, { settings.applyShowTranslation(it) })
        }

        Section("Чтец")
        RECITERS.forEach { r -> ChoiceRow(r.name, settings.reciter == r.id) { settings.applyReciter(r.id) } }

        Section("О приложении")
        Text("Лицензии и источники", Modifier.fillMaxWidth().clickable(onClick = onLicenses).padding(horizontal = 20.dp, vertical = 14.dp))
        HorizontalDivider(color = MaterialTheme.colorScheme.outlineVariant)
        Text("Версия 0.1.0", Modifier.padding(horizontal = 20.dp, vertical = 14.dp), color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
private fun Section(title: String) {
    Text(title.uppercase(), Modifier.padding(start = 20.dp, top = 20.dp, bottom = 4.dp),
        style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary, letterSpacing = 1.sp)
}

@Composable
private fun ChoiceRow(title: String, selected: Boolean, onClick: () -> Unit) {
    Row(Modifier.fillMaxWidth().clickable(onClick = onClick).padding(horizontal = 12.dp), verticalAlignment = Alignment.CenterVertically) {
        RadioButton(selected, onClick)
        Text(title)
    }
}
