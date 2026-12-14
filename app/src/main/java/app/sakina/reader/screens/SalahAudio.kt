@file:OptIn(androidx.compose.material3.ExperimentalMaterial3Api::class)

package app.sakina.reader.screens

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.audio.AzkarAudio
import app.sakina.reader.audio.AzkarPlayButton
import app.sakina.reader.data.Content
import app.sakina.reader.data.Quran
import app.sakina.reader.data.RichText
import app.sakina.reader.data.Script
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text

private fun ayahUrl(sura: Int, aya: Int) = "https://everyayah.com/data/Alafasy_128kbps/%03d%03d.mp3".format(sura, aya)

/** Сура аль-Фатиха целиком: цветной таджвид, перевод и запись чтеца для каждого аята. */
@Composable
fun SalahFatihaScreen(c: AppContainer, nav: NavController) {
    val link = MaterialTheme.colorScheme.primary
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Фатиха с таджвидом", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text("Читается в каждом ракаате. Цвета показывают правила таджвида (мадды, гунна, калькаля и др.). Нажмите на кнопку — послушайте аят в исполнении чтеца (нужен интернет, после первого раза запись хранится на устройстве).", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            for (a in 1..7) {
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("Аят $a", Modifier.weight(1f), style = MaterialTheme.typography.labelLarge, color = link, fontWeight = FontWeight.Bold)
                        AzkarPlayButton("fatiha_$a", url = ayahUrl(1, a))
                    }
                    RtlText(RichText.parse(Quran.arabic(Script.Tajweed, 1, a), link, true), Modifier.fillMaxWidth(), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 30.sp, lineHeight = 54.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                    val tr = Quran.wordTranslit(1, a)
                    if (tr.isNotEmpty()) Text(tr.joinToString(" "), style = MaterialTheme.typography.bodyMedium, color = link)
                    Spacer(Modifier.height(4.dp))
                    Text(RichText.parse(Quran.translated(c.prefs.mainTranslation, 1, a), link), style = MaterialTheme.typography.bodyLarge)
                }
            }
            TextButton({ nav.navigate("mentor/1") }) { Text("Прочитать по словам") }
        }
    }
}

private class Phrase(val title: String, val where: String, val chapter: Int, val k: Int)
private val phrases = listOf(
    Phrase("Сана (дуа вступления)", "Первый ракаат, после такбира", 16, 2),
    Phrase("Поясной поклон: «Субхана раббияль-‘азым»", "В руку‘", 17, 1),
    Phrase("«Сами‘а-Ллаху ли-ман хамидах»", "При подъёме из руку‘", 18, 1),
    Phrase("«Раббана ва ля-кя-ль-хамд» (полный вариант)", "После выпрямления", 18, 2),
    Phrase("«Раббана ва ля-кя-ль-хамд, милья-с-самават…»", "После выпрямления", 18, 3),
    Phrase("Земной поклон: «Субхана раббияль-а‘ля»", "В саджде", 19, 1),
    Phrase("Дуа в саджде: «Субханака Аллахумма…»", "В саджде", 19, 2),
    Phrase("Между двумя саджами: «Рабби-гфир ли»", "В сидении между саджами", 20, 1),
    Phrase("Между двумя саджами (полное)", "В сидении между саджами", 20, 2),
    Phrase("Ташаххуд (ат-тахият)", "Сидение после 2-го и последнего ракаата", 22, 1),
    Phrase("Салават (Ибрахимийя)", "Последнее сидение", 23, 1),
    Phrase("Салават (второй вариант)", "Последнее сидение", 23, 2),
    Phrase("Защита от мук Ада, могилы, Даджжаля", "Перед саляймом", 24, 1),
    Phrase("Защита от мук могилы и искушений", "Перед саляймом", 24, 2),
    Phrase("«Аллахумма инни залямту нафси…»", "Перед саляймом", 24, 3),
)

/** Все слова намаза с озвучкой (записи те же, что в разделе азкаров «Крепость мусульманина»). */
@Composable
fun SalahAudioScreen(c: AppContainer, nav: NavController) {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    LaunchedEffect(Unit) { AzkarAudio.init(ctx) }
    val link = MaterialTheme.colorScheme.primary
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Слова намаза: слушать", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            SCard(onClick = { nav.navigate("salah/fatiha") }) {
                Text("Сура аль-Фатиха — целиком", fontWeight = FontWeight.SemiBold, style = MaterialTheme.typography.titleMedium)
                Text("7 аятов, таджвид цветом, перевод и запись чтеца", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Text("Такбир «Аллаху акбар» и таслим (салям) отдельных записей не имеют — произносятся так же, как в азане и приветствии.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            phrases.forEach { p ->
                val d = remember(p) { Content.duas(p.chapter).getOrNull(p.k - 1) }
                if (d != null) SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Column(Modifier.weight(1f)) {
                            Text(p.title, fontWeight = FontWeight.SemiBold, style = MaterialTheme.typography.titleSmall)
                            Text(p.where, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                        AzkarPlayButton(AzkarAudio.file(p.chapter, p.k))
                    }
                    Spacer(Modifier.height(6.dp))
                    RtlText(RichText.parse(d.arabic, link, true), Modifier.fillMaxWidth(), style = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface))
                    if (d.transcription.isNotBlank()) Text(RichText.parse(d.transcription, link), style = MaterialTheme.typography.bodyMedium, color = link)
                    Spacer(Modifier.height(4.dp))
                    Text(RichText.parse(d.translation, link), style = MaterialTheme.typography.bodyMedium)
                }
            }
            Text("Записи берутся с сервера при первом прослушивании. Если «Нет сети» — проверьте интернет.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
