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
import androidx.compose.material.icons.rounded.PlayArrow
import androidx.compose.material.icons.rounded.Pause
import androidx.compose.material.icons.rounded.Subject
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.withStyle
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

/** Page-by-page mushaf view: 604 pages, right-to-left swipe, text laid out as continuous lines. */
@OptIn(ExperimentalFoundationApi::class)
@Composable
fun MushafScreen(c: AppContainer, nav: NavController, startPage: Int) {
    val prefs = c.prefs
    val rec = c.recitation
    val pager = rememberPagerState(initialPage = startPage - 1) { 604 }
    val link = MaterialTheme.colorScheme.primary
    val page = pager.currentPage + 1
    LaunchedEffect(page) { Quran.pageStarts.getOrNull(page - 1)?.let { prefs.setLast(it.sura, it.aya) } }
    val playing = rec.current
    LaunchedEffect(playing) {
        if (playing != null && prefs.followAudio) {
            val p = Quran.pageOf(playing.sura, playing.aya) - 1
            if (p != pager.currentPage) pager.animateScrollToPage(p)
        }
    }
    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar("Страница $page", onBack = { nav.popBackStack() }) {
                val st = Quran.pageStarts[page - 1]
                IconButton({ nav.navigate("reader/${st.sura}/${st.aya}") }) { Icon(Icons.Rounded.Subject, "Списком") }
                IconButton({
                    if (rec.isPlaying) rec.toggle() else {
                        val ayahs = Quran.pageAyahs(page)
                        val first = ayahs.first()
                        val last = ayahs.takeWhile { it.sura == first.sura }.last()
                        c.listen.play(first.sura, first.aya, if (first.sura == last.sura) last.aya else Quran.sura(first.sura).ayahCount)
                    }
                }) { Icon(if (rec.isPlaying) Icons.Rounded.Pause else Icons.Rounded.PlayArrow, "Слушать") }
            }
        },
    ) { pad ->
        HorizontalPager(pager, Modifier.padding(pad), reverseLayout = true, beyondBoundsPageCount = 1) { idx ->
            val ayahs = remember(idx) { Quran.pageAyahs(idx + 1) }
            Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(horizontal = 18.dp, vertical = 8.dp)) {
                val suraHere = ayahs.map { it.sura }.distinct().joinToString(" · ") { Quran.sura(it).transcription }
                Text(suraHere, Modifier.fillMaxWidth(), textAlign = TextAlign.Center, color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge)
                Spacer(Modifier.height(10.dp))
                val onSurface = MaterialTheme.colorScheme.onSurface
                val hi = MaterialTheme.colorScheme.primaryContainer
                val text = remember(idx, prefs.script, playing) {
                    buildAnnotatedString {
                        for (r in ayahs) {
                            if (r.aya == 1) {
                                withStyle(SpanStyle(color = link, fontWeight = FontWeight.Bold)) { append("\n﴾ ${Quran.sura(r.sura).arabic} ﴿\n") }
                                if (r.sura != 1 && r.sura != 9) append("بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ\n")
                            }
                            val body = RichText.parse(Quran.arabic(prefs.script, r.sura, r.aya), link, prefs.script == Script.Tajweed)
                            val bg = if (playing?.sura == r.sura && playing.aya == r.aya) hi else androidx.compose.ui.graphics.Color.Unspecified
                            withStyle(SpanStyle(background = bg)) { append(body); append(" ﴿${arabicNumber(r.aya)}﴾ ") }
                        }
                    }
                }
                RtlText(text, style = MaterialTheme.typography.headlineSmall.copy(fontFamily = ArabicFont, fontSize = (prefs.arabicSize - 2).sp, lineHeight = (prefs.arabicSize * 2.0f).sp, fontWeight = FontWeight.Normal, color = onSurface, textAlign = TextAlign.Justify))
                if (idx == 603) EndDuaCard()
                Spacer(Modifier.height(24.dp))
            }
        }
    }
}

fun arabicNumber(n: Int): String = n.toString().map { '٠' + (it - '0') }.joinToString("")
