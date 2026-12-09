package app.nurayat.quran.ui

import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.ArrowBack
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp

private const val SOURCES = """Источники и условия использования

• Арабский текст Корана (Усмани) — проект Tanzil, tanzil.net. Текст используется без изменений; указание источника и ссылка на tanzil.net обязательны по условиям Tanzil.
• Перевод смыслов на русский язык — Эльмир Кулиев (версия Tanzil, ru.kuliev), источник: Tanzil.net.
• Метаданные сур и джузов — Tanzil, Creative Commons Attribution 3.0.
• Аудио аятов проигрывается по сети с everyayah.com. Права на записи принадлежат чтецам и правообладателям.
• Шрифт Amiri Quran — The Amiri Quran Project Authors, SIL Open Font License 1.1.
• Интерфейс построен на AndroidX и Jetpack Compose (Apache License 2.0).

Полные тексты — ниже."""

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun LicensesScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    val text = remember {
        listOf("license_tanzil_quran.txt", "license_tanzil_kuliev.txt", "license_amiri_ofl.txt").joinToString("\n\n————————\n\n") { f ->
            ctx.assets.open(f).bufferedReader().readText().lines().joinToString("\n") { it.trimStart('#', ' ') }
        }
    }
    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopAppBar(
                title = { Text("Лицензии и источники") },
                navigationIcon = { IconButton(onBack) { Icon(Icons.AutoMirrored.Outlined.ArrowBack, "Назад") } },
                colors = TopAppBarDefaults.topAppBarColors(containerColor = MaterialTheme.colorScheme.background),
            )
        },
    ) { pad ->
        Column(Modifier.fillMaxSize().padding(pad).verticalScroll(rememberScrollState()).padding(20.dp)) {
            Text(SOURCES, style = MaterialTheme.typography.bodyMedium)
            Text("\n$text", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
