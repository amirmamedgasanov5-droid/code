package app.sakina.reader.data

import android.text.Html
import android.text.Spanned
import android.text.style.ForegroundColorSpan
import android.text.style.RelativeSizeSpan
import android.text.style.StyleSpan
import android.text.style.UnderlineSpan
import android.text.style.URLSpan
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.unit.em

const val LINK_TAG = "link"

/** Converts the HTML subset used in the bundled texts into Compose styled text. */
object RichText {
    private val cache = object : LinkedHashMap<String, AnnotatedString>(256, 0.75f, true) {
        override fun removeEldestEntry(eldest: MutableMap.MutableEntry<String, AnnotatedString>?) = size > 600
    }

    @Synchronized
    fun parse(html: String, linkColor: Color, colors: Boolean = true): AnnotatedString {
        val key = "${linkColor.value}|$colors|$html"
        cache[key]?.let { return it }
        val result = convert(html, linkColor, colors)
        cache[key] = result
        return result
    }

    private val quote = Regex("«[^»]{1,600}»")
    private val ref = Regex("\\(\\s*(?:[\\p{L}\\s.]{0,24}\\s)?\\d{1,3}\\s*:\\s*\\d{1,3}(?:\\s*[-–]\\s*\\d{1,3})?\\s*\\)")

    /** Plain commentary text: quotations in «» become bold, ayah references like (104:1) take the accent colour. */
    fun emphasize(text: String, accent: Color): AnnotatedString = buildAnnotatedString {
        append(text)
        quote.findAll(text).forEach { addStyle(SpanStyle(fontWeight = FontWeight.ExtraBold), it.range.first, it.range.last + 1) }
        ref.findAll(text).forEach { addStyle(SpanStyle(color = accent, fontWeight = FontWeight.Bold), it.range.first, it.range.last + 1) }
    }

    private fun isMark(c: Char) = Character.getType(c).let { it == Character.NON_SPACING_MARK.toInt() || it == Character.ENCLOSING_MARK.toInt() }

    private fun convert(html: String, linkColor: Color, colors: Boolean): AnnotatedString {
        val cleaned = Quran.clean(html).replace('\u060C', ',').replace('\u061B', ';').replace('\u061F', '?').replace("&nbsp;", " ")
        val spanned: Spanned = Html.fromHtml(cleaned, Html.FROM_HTML_MODE_LEGACY)
        val text = spanned.toString().trim('\n')
        val offset = spanned.toString().indexOf(text).coerceAtLeast(0)
        return buildAnnotatedString {
            append(text)
            for (span in spanned.getSpans(0, spanned.length, Any::class.java)) {
                var s = (spanned.getSpanStart(span) - offset).coerceIn(0, text.length)
                var e = (spanned.getSpanEnd(span) - offset).coerceIn(0, text.length)
                if (e <= s) continue
                if (span is ForegroundColorSpan) {
                    // A style boundary between a letter and its vowel marks breaks shaping (vowel lands on the wrong letter): keep them together.
                    while (s > 0 && s < text.length && isMark(text[s])) s--
                    while (e < text.length && isMark(text[e])) e++
                }
                when (span) {
                    is StyleSpan -> addStyle(
                        SpanStyle(
                            fontWeight = if (span.style and android.graphics.Typeface.BOLD != 0) FontWeight.Bold else null,
                            fontStyle = if (span.style and android.graphics.Typeface.ITALIC != 0) FontStyle.Italic else null,
                        ), s, e,
                    )
                    is ForegroundColorSpan -> if (colors) addStyle(SpanStyle(color = Color(span.foregroundColor)), s, e)
                    is RelativeSizeSpan -> addStyle(SpanStyle(fontSize = span.sizeChange.em), s, e)
                    is UnderlineSpan -> addStyle(SpanStyle(textDecoration = TextDecoration.Underline), s, e)
                    is URLSpan -> {
                        addStyle(SpanStyle(color = linkColor, fontWeight = FontWeight.Bold), s, e)
                        addStringAnnotation(LINK_TAG, span.url, s, e)
                    }
                }
            }
        }
    }

    /** Visible text only, for copying and sharing. */
    fun plain(html: String): String =
        Html.fromHtml(Quran.clean(html).replace("&nbsp;", " "), Html.FROM_HTML_MODE_LEGACY).toString().trim()
}
