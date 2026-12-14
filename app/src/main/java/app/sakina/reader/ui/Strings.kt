package app.sakina.reader.ui

import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.text.TextLayoutResult
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontFamily
import androidx.compose.ui.text.font.FontStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextDecoration
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.TextUnit

/** Interface language: "ru" (the source language of all strings) or "en". */
object UiLang {
    var code by mutableStateOf("ru")
    val isRu get() = code == "ru"
}

private val fragments = listOf(
    " мин из " to " min of ", " мин" to " min", "Серия: " to "Streak: ", "Хадис " to "Hadith ", "Мольба " to "Supplication ", "Глава " to "Chapter ",
    "аят " to "verse ", "дней" to "days", "день" to "day", "дня" to "days", "Тафсир " to "Tafsir ", "Сура " to "Surah ",
    "Перенесено закладок: " to "Bookmarks moved: ", ", новых групп: " to ", new groups: ", "Закладок в файле не найдено" to "No bookmarks found in the file",
    "Новых данных нет." to "No new data.", "Ниспослана" to "Revealed", "ниспослана" to "revealed",
)

/** Translates a Russian source string into the current interface language. */
fun tr(s: String): String {
    if (UiLang.isRu || s.isBlank()) return s
    EnglishStrings[s]?.let { return it }
    var out = s
    for ((ru, en) in fragments) if (out.contains(ru)) out = out.replace(ru, en)
    return out
}

/** Marks that some fonts draw as a dotted circle: Arabic comma/semicolon/question mark and the end-of-ayah ornaments. Same length, so spans stay valid. */
fun cleanMarks(s: String): String {
    if (s.none { it == '\u060C' || it == '\u061B' || it == '\u061F' || it == '\u06DD' || it == '\u06DE' }) return s
    val b = StringBuilder(s.length)
    for (ch in s) b.append(when (ch) { '\u060C' -> ','; '\u061B' -> ';'; '\u061F' -> '?'; '\u06DD', '\u06DE' -> '\u200B'; else -> ch })
    return b.toString()
}

fun cleanMarks(a: androidx.compose.ui.text.AnnotatedString): androidx.compose.ui.text.AnnotatedString {
    val t = cleanMarks(a.text)
    if (t == a.text) return a
    val b = androidx.compose.ui.text.AnnotatedString.Builder(t)
    a.spanStyles.forEach { b.addStyle(it.item, it.start, it.end) }
    a.paragraphStyles.forEach { b.addStyle(it.item, it.start, it.end) }
    a.getStringAnnotations(0, a.length).forEach { b.addStringAnnotation(it.tag, it.item, it.start, it.end) }
    return b.toAnnotatedString()
}

/** Drop-in replacement for material3 Text(String) that translates the string first. */
@Composable
fun Text(
    text: String,
    modifier: Modifier = Modifier,
    color: Color = Color.Unspecified,
    fontSize: TextUnit = TextUnit.Unspecified,
    fontStyle: FontStyle? = null,
    fontWeight: FontWeight? = null,
    fontFamily: FontFamily? = null,
    letterSpacing: TextUnit = TextUnit.Unspecified,
    textDecoration: TextDecoration? = null,
    textAlign: TextAlign? = null,
    lineHeight: TextUnit = TextUnit.Unspecified,
    overflow: TextOverflow = TextOverflow.Clip,
    softWrap: Boolean = true,
    maxLines: Int = Int.MAX_VALUE,
    minLines: Int = 1,
    onTextLayout: ((TextLayoutResult) -> Unit)? = null,
    style: TextStyle = androidx.compose.material3.LocalTextStyle.current,
) {
    androidx.compose.material3.Text(
        cleanMarks(tr(text)), modifier, color, fontSize, fontStyle, fontWeight, fontFamily, letterSpacing, textDecoration,
        textAlign, lineHeight, overflow, softWrap, maxLines, minLines, onTextLayout, style,
    )
}

@Composable
fun Text(
    text: androidx.compose.ui.text.AnnotatedString,
    modifier: Modifier = Modifier,
    color: Color = Color.Unspecified,
    fontSize: TextUnit = TextUnit.Unspecified,
    fontStyle: FontStyle? = null,
    fontWeight: FontWeight? = null,
    fontFamily: FontFamily? = null,
    letterSpacing: TextUnit = TextUnit.Unspecified,
    textDecoration: TextDecoration? = null,
    textAlign: TextAlign? = null,
    lineHeight: TextUnit = TextUnit.Unspecified,
    overflow: TextOverflow = TextOverflow.Clip,
    softWrap: Boolean = true,
    maxLines: Int = Int.MAX_VALUE,
    minLines: Int = 1,
    onTextLayout: ((TextLayoutResult) -> Unit)? = null,
    style: TextStyle = androidx.compose.material3.LocalTextStyle.current,
) {
    androidx.compose.material3.Text(
        cleanMarks(text), modifier, color, fontSize, fontStyle, fontWeight, fontFamily, letterSpacing, textDecoration,
        textAlign, lineHeight, overflow, softWrap, maxLines, minLines, emptyMap(), onTextLayout ?: {}, style,
    )
}
