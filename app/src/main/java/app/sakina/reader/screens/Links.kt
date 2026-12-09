package app.sakina.reader.screens

import android.net.Uri
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.text.font.FontWeight
import androidx.navigation.NavController
import app.sakina.reader.data.Content
import app.sakina.reader.data.RichText

/** Resolves in-text links: footnotes open a dialog, ayah references open the reader. */
class LinkHandler(private val nav: NavController) {
    var footnote by mutableStateOf<String?>(null)
        private set

    fun open(url: String) {
        val uri = Uri.parse(url)
        when (uri.scheme) {
            "skr-note" -> {
                val tip = uri.getQueryParameter("tip") ?: return
                val n = uri.getQueryParameter("snoska")?.toIntOrNull() ?: return
                footnote = Content.footnote(tip, n) ?: "Примечание недоступно."
            }
            "skr-read" -> {
                val s = uri.getQueryParameter("sura")?.toIntOrNull() ?: return
                val a = uri.getQueryParameter("aya")?.toIntOrNull() ?: 1
                nav.navigate("reader/$s/$a")
            }
        }
    }

    fun dismiss() { footnote = null }
}

@Composable
fun rememberLinks(nav: NavController) = remember(nav) { LinkHandler(nav) }

@Composable
fun FootnoteDialog(links: LinkHandler) {
    val text = links.footnote ?: return
    val color = MaterialTheme.colorScheme.primary
    AlertDialog(
        onDismissRequest = links::dismiss,
        title = { Text("Примечание", fontWeight = FontWeight.Bold) },
        text = { Text(RichText.parse(text, color)) },
        confirmButton = { TextButton(links::dismiss) { Text("Закрыть") } },
    )
}
