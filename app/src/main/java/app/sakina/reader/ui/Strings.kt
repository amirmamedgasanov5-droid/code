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
    /** Точный код выбранного языка (az, tr, uz, ...); [code] сводит его к ru/az/en для интерфейса. */
    var lang by mutableStateOf("ru")
    /** Перевод Корана для уроков: язык, выбранный при входе. */
    val quranTranslation: app.sakina.reader.data.Translation get() = app.sakina.reader.data.Languages.byCode(lang)?.translation ?: app.sakina.reader.data.Translation.Kuliev
    val isRu get() = code == "ru"
    /** Язык интерфейса для выбранного языка: ru, az, иначе en. */
    fun forLanguage(l: String) = when (l) { "", "ru" -> "ru"; "az" -> "az"; else -> "en" }
}

/** Переводы из assets/i18n_{код}.tsv: «русский текст TAB перевод». Загружаются один раз. */
object I18n {
    private val cache = HashMap<String, Map<String, String>>()
    var ctx: android.content.Context? = null
    private val fragCache = HashMap<String, List<Pair<String, String>>>()
    fun frags(code: String): List<Pair<String, String>> = synchronized(fragCache) {
        fragCache.getOrPut(code) { map(code + "_frag").toList().sortedByDescending { it.first.length } }
    }
    fun map(code: String): Map<String, String> = synchronized(cache) {
        cache.getOrPut(code) {
            val c = ctx ?: return@getOrPut emptyMap()
            runCatching {
                val m = HashMap<String, String>()
                c.assets.open("i18n_$code.tsv").bufferedReader().useLines { ls ->
                    ls.forEach { l -> val i = l.indexOf('\t'); if (i > 0) m[l.substring(0, i)] = l.substring(i + 1).replace("\\n", "\n") }
                }
                m
            }.getOrDefault(emptyMap())
        }
    }
}

private val fragments = listOf(
    " мин из " to " min of ", " мин" to " min", "Серия: " to "Streak: ", "Хадис " to "Hadith ", "Мольба " to "Supplication ", "Глава " to "Chapter ",
    "аят " to "verse ", "дней" to "days", "день" to "day", "дня" to "days", "Тафсир " to "Tafsir ", "Сура " to "Surah ",
    "Перенесено закладок: " to "Bookmarks moved: ", ", новых групп: " to ", new groups: ", "Закладок в файле не найдено" to "No bookmarks found in the file",
    "Новых данных нет." to "No new data.", "Ниспослана" to "Revealed", "ниспослана" to "revealed",
)

/** Маркер в начале строки: русская «практическая транскрипция» арабского, её надо перевести в письмо нужного языка. */
const val TM = "\u200B"

/** Русская практическая транскрипция -> латиница. [az] даёт азербайджанское письмо, иначе английское. */
object Translit {
    private val vowels = "аеёиоуыэюя"
    fun convert(src: String, az: Boolean): String {
        val s = src.replace("аль-", if (az) "əl-" else "al-").replace("Аль-", if (az) "Əl-" else "Al-")
        val sb = StringBuilder()
        var i = 0
        while (i < s.length) {
            val c = s[i]; val low = c.lowercaseChar(); val up = c.isUpperCase()
            val prev = if (i > 0) s[i - 1].lowercaseChar() else ' '
            val afterCons = prev.isLetter() && prev !in vowels && prev != 'й' && prev != 'ь' && prev != 'ъ'
            val two = if (i + 1 < s.length) "" + low + s[i + 1].lowercaseChar() else ""
            var out: String? = null; var adv = 1
            when {
                two == "къ" -> { out = "q"; adv = 2 }
                two == "дж" -> { out = if (az) "c" else "j"; adv = 2 }
                two == "кх" -> { out = "kh"; adv = 2 }
                else -> out = when (low) {
                    'а' -> "a"; 'б' -> "b"; 'в' -> "v"; 'г' -> if (az) "ğ" else "gh"; 'д' -> "d"; 'е', 'э' -> "e"; 'ё' -> "yo"
                    'ж' -> "j"; 'з' -> "z"; 'и' -> "i"; 'й' -> "y"; 'к' -> "k"; 'л' -> "l"; 'м' -> "m"; 'н' -> "n"; 'о' -> "o"
                    'п' -> "p"; 'р' -> "r"; 'с' -> "s"; 'т' -> "t"; 'у' -> "u"; 'ф' -> "f"; 'х' -> if (az) "h" else "kh"; 'ц' -> "ts"
                    'ч' -> if (az) "ç" else "ch"; 'ш', 'щ' -> if (az) "ş" else "sh"; 'ы' -> if (az) "ı" else "y"
                    'ю' -> if (afterCons) "u" else "yu"; 'я' -> if (afterCons) "a" else "ya"
                    'ь', 'ъ' -> ""; '‘' -> "ʿ"; '’' -> "ʾ"
                    else -> null
                }
            }
            if (out == null) sb.append(c) else sb.append(if (up && out.isNotEmpty()) out.replaceFirstChar { it.uppercase() } else out)
            i += adv
        }
        return sb.toString()
    }
}

/** Translates a Russian source string into the current interface language. */
fun tr(s: String): String {
    if (s.startsWith(TM)) {
        val rest = s.substring(1)
        return when (UiLang.code) {
            "ru" -> rest
            else -> Translit.convert(rest, UiLang.code == "az")
        }
    }
    if (UiLang.isRu || s.isBlank()) return s
    val code = UiLang.code
    I18n.map(code)[s]?.let { return it }
    if (code == "en") EnglishStrings[s]?.let { return it }
    var out = s
    for ((ru, t) in I18n.frags(code)) if (out.contains(ru)) out = out.replace(ru, t)
    if (code == "en") for ((ru, en) in fragments) if (out.contains(ru)) out = out.replace(ru, en)
    return out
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
        tr(text), modifier, color, fontSize, fontStyle, fontWeight, fontFamily, letterSpacing, textDecoration,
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
        text, modifier, color, fontSize, fontStyle, fontWeight, fontFamily, letterSpacing, textDecoration,
        textAlign, lineHeight, overflow, softWrap, maxLines, minLines, emptyMap(), onTextLayout ?: {}, style,
    )
}
