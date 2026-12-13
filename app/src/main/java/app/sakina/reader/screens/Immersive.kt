package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.pager.HorizontalPager
import androidx.compose.foundation.pager.rememberPagerState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.Landscape
import androidx.compose.foundation.background
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

/** One ayah per screen; swipe to move, optional recitation that follows the pager. */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun ImmersiveScreen(c: AppContainer, nav: NavController, sura: Int, startAya: Int) {
    val prefs = c.prefs
    val rec = c.recitation
    val info = Quran.sura(sura)
    val pager = rememberPagerState(initialPage = (startAya - 1).coerceIn(0, info.ayahCount - 1)) { info.ayahCount }
    val link = MaterialTheme.colorScheme.primary
    val playing = rec.current
    var video by rememberSaveable { mutableStateOf(true) }
    val fg = if (video) androidx.compose.ui.graphics.Color.White else MaterialTheme.colorScheme.onBackground
    val fg2 = if (video) androidx.compose.ui.graphics.Color(0xFFE0E0E0) else MaterialTheme.colorScheme.onSurfaceVariant
    LaunchedEffect(playing) {
        if (playing != null && playing.sura == sura && playing.aya - 1 != pager.currentPage) pager.animateScrollToPage(playing.aya - 1)
    }
    LaunchedEffect(pager.currentPage) { prefs.setLast(sura, pager.currentPage + 1) }
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar("${info.transcription} · ${pager.currentPage + 1}/${info.ayahCount}", onBack = { nav.popBackStack() }) {
                IconButton({ video = !video }) { Icon(Icons.Rounded.Landscape, "Фон", tint = if (video) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.onSurfaceVariant) }
                IconButton({
                    if (c.listen.active) c.listen.toggle() else if (rec.isPlaying) rec.toggle() else c.listen.play(sura, pager.currentPage + 1)
                }) { Icon(if (rec.isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Слушать") }
            }
        },
    ) { pad ->
        Box(Modifier.padding(pad).fillMaxSize()) {
        if (video) { VideoBackdrop(Modifier.fillMaxSize()); Box(Modifier.fillMaxSize().background(androidx.compose.ui.graphics.Color(0x88000000))) }
        HorizontalPager(pager, Modifier.fillMaxSize()) { i ->
            val aya = i + 1
            Column(
                Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(24.dp),
                verticalArrangement = Arrangement.Center, horizontalAlignment = Alignment.CenterHorizontally,
            ) {
                RtlText(
                    RichText.parse(Quran.arabic(prefs.script, sura, aya), link, prefs.script == Script.Tajweed),
                    style = MaterialTheme.typography.headlineMedium.copy(fontFamily = ArabicFont, fontSize = (prefs.arabicSize + 8).sp, lineHeight = ((prefs.arabicSize + 8) * 1.9f).sp, fontWeight = FontWeight.Normal, textAlign = TextAlign.Center, color = fg),
                )
                if (prefs.showTranslation) {
                    Spacer(Modifier.height(24.dp))
                    prefs.translations.sortedBy { it.ordinal }.take(1).forEach { t ->
                        Text(RichText.parse(Quran.translated(t, sura, aya), link), textAlign = TextAlign.Center, style = MaterialTheme.typography.bodyLarge.copy(fontSize = (prefs.textSize + 2).sp, lineHeight = ((prefs.textSize + 2) * 1.6f).sp), color = fg2)
                    }
                }
            }
        }
        }
    }
}
