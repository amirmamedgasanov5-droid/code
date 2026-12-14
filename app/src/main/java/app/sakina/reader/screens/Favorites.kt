package app.sakina.reader.screens

import android.content.Intent
import android.widget.Toast
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.ContentCopy
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material.icons.rounded.Favorite
import androidx.compose.material.icons.rounded.FavoriteBorder
import androidx.compose.material.icons.rounded.Palette
import androidx.compose.material.icons.rounded.Share
import androidx.compose.material3.*
import androidx.compose.runtime.Composable
import androidx.compose.runtime.remember
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalClipboardManager
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.Favs
import app.sakina.reader.ui.IosScaffold
import app.sakina.reader.ui.SCard
import app.sakina.reader.ui.Text
import app.sakina.reader.ui.TopBar

/** Heart button: adds / removes a card from favourites. */
@Composable
fun FavButton(text: String, source: String, modifier: Modifier = Modifier, tint: androidx.compose.ui.graphics.Color = androidx.compose.ui.graphics.Color.Unspecified) {
    val on = Favs.has(text)
    IconButton({ Favs.toggle(text, source) }, modifier) {
        Icon(if (on) Icons.Rounded.Favorite else Icons.Rounded.FavoriteBorder, if (on) "Убрать из избранного" else "В избранное", tint = if (on) androidx.compose.ui.graphics.Color(0xFFE0526B) else tint)
    }
}

/** Copy / share row for a quote. */
@Composable
fun QuoteActions(text: String, source: String) {
    val ctx = LocalContext.current
    val clip = LocalClipboardManager.current
    val full = if (source.isBlank()) text else "$text\n\n— $source"
    Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        FilledTonalButton({ clip.setText(AnnotatedString(full)); Toast.makeText(ctx, "Скопировано", Toast.LENGTH_SHORT).show() }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) {
            Icon(Icons.Rounded.ContentCopy, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Копировать")
        }
        FilledTonalButton({ ctx.startActivity(Intent.createChooser(Intent(Intent.ACTION_SEND).setType("text/plain").putExtra(Intent.EXTRA_TEXT, full), null)) }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) {
            Icon(Icons.Rounded.Share, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Поделиться")
        }
        FilledTonalButton({ Cards.open(CardContent(text, "", source)) }, Modifier.weight(1f), contentPadding = PaddingValues(horizontal = 8.dp)) {
            Icon(Icons.Rounded.Palette, null, Modifier.size(18.dp)); Spacer(Modifier.width(4.dp)); Text("Карточка")
        }
    }
}

@Composable
fun FavoritesScreen(c: AppContainer, nav: NavController) {
    Favs.init(c.prefs)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Избранное", onBack = { nav.popBackStack() }) }) { pad ->
        if (Favs.items.isEmpty()) Box(Modifier.padding(pad).fillMaxSize().padding(32.dp), contentAlignment = Alignment.Center) {
            Text("Пока пусто. Нажмите на сердечко на карточке в «Мудрости» или в «Словах учёных», и она появится здесь.", style = MaterialTheme.typography.bodyLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
        } else LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            items(Favs.items.toList()) { f ->
                SCard {
                    Text(f.text, style = MaterialTheme.typography.bodyLarge)
                    if (f.source.isNotBlank()) { Spacer(Modifier.height(6.dp)); Text(f.source, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.primary) }
                    Spacer(Modifier.height(10.dp))
                    QuoteActions(f.text, f.source)
                    TextButton({ Favs.remove(f) }, contentPadding = PaddingValues(0.dp)) { Icon(Icons.Rounded.Delete, null, Modifier.size(18.dp)); Spacer(Modifier.width(6.dp)); Text("Убрать из избранного") }
                }
            }
        }
    }
}

private val authorKeys = listOf(
    "шафи" to "shafii", "ибн мас" to "ibnmasud", "ибн масу" to "ibnmasud", "хасан" to "hasanbasri", "ибн теймия" to "ibntaymiyya", "ибн таймия" to "ibntaymiyya",
    "ибн аль-къайим" to "ibnqayyim", "ибн аль-кайим" to "ibnqayyim", "ибн аль-каййим" to "ibnqayyim", "мубарак" to "ibnmubarak", "тахауи" to "tahawi", "тахави" to "tahawi",
    "суюты" to "suyuti", "суюти" to "suyuti", "ибн хазм" to "ibnhazm", "джаузи" to "ibnaljawzi", "имам ахмад" to "ahmad", "ахмад ибн ханбал" to "ahmad", "абу ханифа" to "abuhanifa",
    "малик" to "malik", "али ибн абу талиб" to "ali", "ибн аббас" to "ibnabbas", "аббас" to "ibnabbas", "навави" to "nawawi", "суфьян ас-саури" to "thawri",
)

@Composable
fun SayingScreen(c: AppContainer, nav: NavController, index: Int) {
    Favs.init(c.prefs)
    val ctx = LocalContext.current
    val all = app.sakina.reader.data.Content.scholarSayings
    val raw = all.getOrElse(index) { "" }
    val text = app.sakina.reader.data.RichText.plain(raw.substringBefore("<small>")).trim()
    val author = app.sakina.reader.data.RichText.plain(raw.substringAfter("<small>", "")).trim()
    val norm = author.lowercase().replace("’", "").replace("‘", "").replace("'", "").replace("ъ", "").replace("къ", "к")
    val person = remember(index) {
        val id = authorKeys.firstOrNull { (k, _) -> norm.contains(k.replace("къ", "к").replace("ъ", "")) }?.second
        id?.let { i -> People.all(ctx).firstOrNull { it.id == i } }
    }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = {
        TopBar("Слова учёных", onBack = { nav.popBackStack() }) { FavButton(text, author, tint = androidx.compose.ui.graphics.Color.White) }
    }) { pad ->
        androidx.compose.foundation.layout.Column(Modifier.padding(pad).fillMaxSize().verticalScroll(androidx.compose.foundation.rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            SCard {
                Text(text, style = MaterialTheme.typography.titleLarge)
                if (author.isNotBlank()) { Spacer(Modifier.height(10.dp)); Text(author, style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary) }
            }
            QuoteActions(text, author)
            if (person != null) SCard {
                Text("Об авторе", style = MaterialTheme.typography.titleMedium, fontWeight = androidx.compose.ui.text.font.FontWeight.SemiBold)
                Text("${person.name} · ${person.cat} · ${person.dates}", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(6.dp))
                Text(person.blurb)
                Spacer(Modifier.height(6.dp))
                Text("Краткая справка составлена автором приложения и должна быть проверена знающим человеком.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            SCard {
                Text("Пояснение к изречению", style = MaterialTheme.typography.titleMedium, fontWeight = androidx.compose.ui.text.font.FontWeight.SemiBold)
                Spacer(Modifier.height(4.dp))
                Text("Для этого изречения в базе приложения нет пояснения учёного. Я не добавляю своих толкований без источника: чтобы появился разбор, нужен текст шарха из проверенной книги.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
    }
}

