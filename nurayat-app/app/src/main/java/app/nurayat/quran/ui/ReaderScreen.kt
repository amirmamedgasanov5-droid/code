package app.nurayat.quran.ui

import android.content.Intent
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.outlined.ArrowBack
import androidx.compose.material.icons.outlined.Bookmark
import androidx.compose.material.icons.outlined.BookmarkBorder
import androidx.compose.material.icons.outlined.Pause
import androidx.compose.material.icons.outlined.PlayArrow
import androidx.compose.material.icons.outlined.Share
import androidx.compose.material3.Card
import androidx.compose.material3.CardDefaults
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.ExperimentalMaterial3Api
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.material3.TopAppBarDefaults
import androidx.compose.runtime.Composable
import androidx.compose.runtime.CompositionLocalProvider
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.snapshotFlow
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLayoutDirection
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.LayoutDirection
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.nurayat.quran.audio.AyahPlayer
import app.nurayat.quran.data.Quran
import app.nurayat.quran.data.Settings

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ReaderScreen(
    startIndex: Int,
    settings: Settings,
    player: AyahPlayer,
    onBack: () -> Unit,
    onOpen: (Int) -> Unit,
) {
    val sura = Quran.suraOf(startIndex)
    val startAyah = startIndex - sura.offset + 1
    val list = rememberLazyListState(initialFirstVisibleItemIndex = if (startAyah <= 1) 0 else startAyah)
    val ctx = LocalContext.current

    // Запоминаем место чтения.
    LaunchedEffect(sura.number) {
        snapshotFlow { list.firstVisibleItemIndex }.collect { pos ->
            settings.applyLastRead(sura.offset + (pos - 1).coerceIn(0, sura.ayas - 1))
        }
    }
    // Следуем за звучащим аятом.
    LaunchedEffect(player.playing) {
        val p = player.playing
        if (p >= sura.offset && p < sura.offset + sura.ayas) list.animateScrollToItem(p - sura.offset + 1)
    }

    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopAppBar(
                title = {
                    Column {
                        Text(sura.russian, style = MaterialTheme.typography.titleLarge)
                        Text("${sura.number} · ${sura.ayas} аятов", style = MaterialTheme.typography.labelMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                },
                navigationIcon = { IconButton(onBack) { Icon(Icons.AutoMirrored.Outlined.ArrowBack, "Назад") } },
                actions = { Text(sura.arabic, Modifier.padding(end = 16.dp), fontFamily = ArabicFont, fontSize = 24.sp,
                    color = MaterialTheme.colorScheme.primary) },
                colors = TopAppBarDefaults.topAppBarColors(containerColor = MaterialTheme.colorScheme.background),
            )
        },
    ) { pad ->
        LazyColumn(
            Modifier.padding(pad), state = list,
            contentPadding = PaddingValues(horizontal = 16.dp, vertical = 8.dp),
            verticalArrangement = Arrangement.spacedBy(10.dp),
        ) {
            item {
                if (sura.number != 1 && sura.number != 9) {
                    Text("بِسْمِ ٱللَّهِ ٱلرَّحْمَٰنِ ٱلرَّحِيمِ", Modifier.fillMaxWidth().padding(vertical = 12.dp),
                        fontFamily = ArabicFont, fontSize = (settings.arabicSize).sp, textAlign = TextAlign.Center,
                        color = MaterialTheme.colorScheme.primary)
                } else Spacer(Modifier.height(4.dp))
            }
            items(sura.ayas) { i ->
                val index = sura.offset + i
                AyahCard(index, i + 1, settings, player, onShare = {
                    val text = "${Quran.arabic[index]}\n\n${Quran.russian[index]}\n\n— Коран, ${sura.number}:${i + 1}"
                    ctx.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).apply {
                        type = "text/plain"; putExtra(Intent.EXTRA_TEXT, text)
                    }, null))
                })
            }
            item {
                Row(Modifier.fillMaxWidth().padding(vertical = 8.dp), horizontalArrangement = Arrangement.SpaceBetween) {
                    if (sura.number > 1) TextButton({ onOpen(Quran.suras[sura.number - 2].offset) }) {
                        Text("← ${Quran.suras[sura.number - 2].russian}")
                    } else Box {}
                    if (sura.number < 114) TextButton({ onOpen(Quran.suras[sura.number].offset) }) {
                        Text("${Quran.suras[sura.number].russian} →")
                    }
                }
                Spacer(Modifier.height(24.dp))
            }
        }
    }
}

@Composable
private fun AyahCard(index: Int, number: Int, settings: Settings, player: AyahPlayer, onShare: () -> Unit) {
    val active = player.playing == index
    Card(
        colors = CardDefaults.cardColors(
            if (active) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surface
        ),
        shape = RoundedCornerShape(16.dp),
    ) {
        Column(Modifier.padding(16.dp)) {
            CompositionLocalProvider(LocalLayoutDirection provides LayoutDirection.Rtl) {
                Text(
                    Quran.arabic[index], Modifier.fillMaxWidth(), fontFamily = ArabicFont,
                    fontSize = settings.arabicSize.sp, lineHeight = (settings.arabicSize * 1.8f).sp,
                    textAlign = TextAlign.Start,
                )
            }
            if (settings.showTranslation) {
                Spacer(Modifier.height(10.dp))
                Text(Quran.russian[index], fontSize = settings.translationSize.sp, lineHeight = (settings.translationSize * 1.5f).sp,
                    color = MaterialTheme.colorScheme.onSurface.copy(alpha = 0.85f))
            }
            Spacer(Modifier.height(6.dp))
            Row(verticalAlignment = Alignment.CenterVertically) {
                NumberBadge(number, 28.dp)
                Spacer(Modifier.weight(1f))
                IconButton({ player.toggle(index, settings.reciter) }) {
                    if (active && player.loading) CircularProgressIndicator(Modifier.size(20.dp), strokeWidth = 2.dp)
                    else Icon(if (active) Icons.Outlined.Pause else Icons.Outlined.PlayArrow,
                        if (active) "Остановить" else "Слушать", tint = MaterialTheme.colorScheme.primary)
                }
                val saved = index in settings.bookmarks
                IconButton({ settings.toggleBookmark(index) }) {
                    Icon(if (saved) Icons.Outlined.Bookmark else Icons.Outlined.BookmarkBorder,
                        if (saved) "Убрать закладку" else "В закладки", tint = MaterialTheme.colorScheme.primary)
                }
                IconButton(onShare) { Icon(Icons.Outlined.Share, "Поделиться", tint = MaterialTheme.colorScheme.primary) }
            }
        }
    }
}
