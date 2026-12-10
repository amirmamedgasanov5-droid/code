package app.sakina.reader.screens

import app.sakina.reader.ui.Text
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowLeft
import androidx.compose.material.icons.automirrored.rounded.KeyboardArrowRight
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDirection
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import kotlinx.coroutines.launch

/** Утренние / вечерние азкары: общая глава 27, разделённая на «утро» и «вечер». */
private fun dailyItems(evening: Boolean): List<List<DuaBlock>> {
    val out = ArrayList<List<DuaBlock>>()
    var k = 1
    while (true) {
        val item = Db.list("krepost_content27_$k")
        if (item.isEmpty()) break
        var recipe = Db.list("krepost_content27_${k}_razbivka").ifEmpty { listOf("Perevod", "Arabic", "Transcrip") }
        var texts = item
        if (recipe.size == 6 && recipe.take(3) == recipe.drop(3)) {
            val from = if (evening) 3 else 0
            recipe = recipe.subList(from, from + 3); texts = item.drop(from).take(3)
        }
        val blocks = ArrayList<DuaBlock>()
        var first = true
        recipe.forEachIndexed { i, r ->
            when {
                r == "Perevod" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('P', it)) }
                r == "Arabic" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('A', it)) }
                r == "Transcrip" -> texts.getOrNull(i)?.let { blocks.add(DuaBlock.Text('T', it)) }
                r == "Divider" -> blocks.add(DuaBlock.Divider)
                r.contains(',') -> Quran.refOrNull(r)?.let { blocks.add(DuaBlock.Verse(it.sura, it.aya, first)); first = false }
            }
        }
        // «Утром» / «Вечером» внутри текста — убираем лишнюю подпись другой половины
        out.add(blocks)
        k++
    }
    return out
}

@Composable
@OptIn(androidx.compose.foundation.ExperimentalFoundationApi::class)
fun DailyAzkarScreen(c: AppContainer, nav: NavController, evening: Boolean) {
    val items = remember(evening) { dailyItems(evening) }
    val pager = rememberPagerState { items.size }
    val scope = rememberCoroutineScope()
    val link = MaterialTheme.colorScheme.primary
    val links = rememberLinks(nav)
    val dark = MaterialTheme.colorScheme.background.let { (it.red + it.green + it.blue) / 3f < 0.5f }
    val paper = if (dark) MaterialTheme.colorScheme.background else Color(0xFFF3F1EC)
    val title = if (evening) "Вечером" else "Утром"
    val arabicStyle = MaterialTheme.typography.titleLarge.copy(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize - 4).sp, lineHeight = (c.prefs.arabicSize * 2.2f).sp, fontWeight = FontWeight.Normal, color = MaterialTheme.colorScheme.onSurface, textAlign = TextAlign.Center, textDirection = TextDirection.Rtl)
    val bodyStyle = MaterialTheme.typography.bodyLarge.copy(fontSize = c.prefs.textSize.sp, lineHeight = (c.prefs.textSize * 1.45f).sp, textAlign = TextAlign.Center)
    Scaffold(containerColor = paper, topBar = { TopBar("Азкары · ${title.lowercase()}", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize()) {
            Column(Modifier.fillMaxWidth().padding(top = 10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                Text(title, style = MaterialTheme.typography.headlineSmall.copy(fontStyle = FontStyle.Italic), fontWeight = FontWeight.Bold, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text(buildAnnotatedString {
                    withStyle(SpanStyle(color = Color(0xFF1F3A6B))) { append("${pager.currentPage + 1}") }
                    append("/")
                    withStyle(SpanStyle(color = Color(0xFF8B1A1A))) { append("${items.size}") }
                }, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold)
                HorizontalDivider(Modifier.padding(top = 8.dp), thickness = 2.dp, color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.7f))
            }
            HorizontalPager(pager, Modifier.weight(1f)) { page ->
                Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 20.dp, vertical = 16.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                    items[page].forEachIndexed { i, b ->
                        when (b) {
                            is DuaBlock.Text -> when (b.kind) {
                                'A' -> CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) { Text(RichText.parse(b.text.airy(), link), Modifier.fillMaxWidth(), style = arabicStyle) }
                                'T' -> Text(RichText.parse(b.text, link), Modifier.fillMaxWidth(), style = bodyStyle, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                else -> RichLinkText(RichText.parse(b.text, link), Modifier.fillMaxWidth(), style = bodyStyle, onLink = links::open)
                            }
                            is DuaBlock.Verse -> {
                                if (b.first) Text("${Quran.sura(b.sura).transcription} - ${Quran.sura(b.sura).meaning}" + (if (b.sura == 2 || b.sura >= 112) " : ${b.aya}" else ""), Modifier.fillMaxWidth().padding(vertical = 6.dp), textAlign = TextAlign.Center, style = MaterialTheme.typography.labelLarge, color = link, fontWeight = FontWeight.SemiBold)
                                CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
                                    Text(RichText.parse(Quran.arabic(Script.Tajweed, b.sura, b.aya).airy(), link, true) + AnnotatedString(" ﴿${arabicNumber(b.aya)}﴾"), Modifier.fillMaxWidth(), style = arabicStyle)
                                }
                                Spacer(Modifier.height(4.dp))
                                Text(RichText.parse(Quran.translated(c.prefs.mainTranslation, b.sura, b.aya), link), Modifier.fillMaxWidth(), style = bodyStyle)
                            }
                            DuaBlock.Divider -> {}
                        }
                        if (i < items[page].lastIndex) HorizontalDivider(Modifier.padding(vertical = 14.dp), color = MaterialTheme.colorScheme.outline)
                    }
                }
            }
            Row(Modifier.fillMaxWidth().padding(horizontal = 8.dp), verticalAlignment = Alignment.CenterVertically) {
                IconButton({ scope.launch { pager.animateScrollToPage((pager.currentPage - 1).coerceAtLeast(0)) } }) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowLeft, "Назад") }
                LinearProgressIndicator(progress = { (pager.currentPage + 1f) / items.size.coerceAtLeast(1) }, Modifier.weight(1f).height(6.dp))
                IconButton({ scope.launch { pager.animateScrollToPage((pager.currentPage + 1).coerceAtMost(items.lastIndex)) } }) { Icon(Icons.AutoMirrored.Rounded.KeyboardArrowRight, "Далее") }
            }
        }
    }
}

/** Увеличивает пробелы между арабскими словами (вне HTML-тегов), чтобы слова не слипались. */
private fun String.airy() = replace(Regex(" (?![^<]*>)"), " \u2009\u2009")
