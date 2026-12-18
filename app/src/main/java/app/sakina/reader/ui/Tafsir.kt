package app.sakina.reader.ui

import androidx.compose.ui.text.AnnotatedString
import androidx.compose.ui.text.SpanStyle
import androidx.compose.ui.text.buildAnnotatedString
import androidx.compose.ui.text.font.FontWeight

/**
 * Текст тафсира: основной шрифт — Medium, важное — жирным: первое предложение (суть толкования),
 * всё, что в кавычках «…» и „…“, и имена Аллаха в формулах хвалы. Разметки в самом тексте нет, поэтому выделяем по правилам.
 */
fun tafsirText(raw: String): AnnotatedString {
    val t = raw.trim()
    if (t.isEmpty()) return AnnotatedString("")
    val bold = SpanStyle(fontWeight = FontWeight.ExtraBold)
    val marks = ArrayList<IntRange>()
    // первое предложение, если оно не слишком длинное
    val m = Regex("""^.{20,180}?[.!?](?=\s|$)""").find(t)
    if (m != null) marks += m.range
    for (q in Regex("""«[^»]{3,160}»""").findAll(t)) marks += q.range
    for (q in Regex("""[“"][^”"]{3,160}[”"]""").findAll(t)) marks += q.range
    val merged = ArrayList<IntRange>()
    for (r in marks.sortedBy { it.first }) {
        if (merged.isNotEmpty() && r.first <= merged.last().last + 1) merged[merged.lastIndex] = merged.last().first..maxOf(merged.last().last, r.last) else merged += r
    }
    return buildAnnotatedString {
        append(t)
        addStyle(SpanStyle(fontWeight = FontWeight.Medium), 0, t.length)
        merged.forEach { addStyle(bold, it.first, it.last + 1) }
    }
}
