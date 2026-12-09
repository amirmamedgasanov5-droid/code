package app.nurayat.quran.data

import android.content.Context

/** Сура: номер (с 1), число аятов, название на арабском/латиницей/по-русски, место ниспослания. */
class Sura(
    val number: Int,
    val ayas: Int,
    val arabic: String,
    val translit: String,
    val russian: String,
    val meccan: Boolean,
    /** Сквозной индекс первого аята суры (0..6235). */
    val offset: Int,
)

/**
 * Данные Корана. Источники: арабский текст и перевод — Tanzil.net (см. экран «Лицензии»),
 * метаданные сур — Tanzil (CC BY 3.0). Текст не изменяется.
 */
object Quran {
    const val COUNT = 6236

    lateinit var arabic: List<String> private set
    lateinit var russian: List<String> private set
    lateinit var suras: List<Sura> private set
    /** Начало каждого джуза: пары (сура, аят). */
    lateinit var juz: List<Pair<Int, Int>> private set

    fun load(ctx: Context) {
        fun text(name: String) = ctx.assets.open(name).bufferedReader(Charsets.UTF_8).readText()
        arabic = text("quran_ar.txt").split("\n")
        russian = text("quran_ru.txt").split("\n")
        check(arabic.size == COUNT && russian.size == COUNT) { "Повреждены данные Корана" }
        var offset = 0
        suras = text("suras.txt").split("\n").mapIndexed { i, line ->
            val p = line.split("|")
            Sura(i + 1, p[0].toInt(), p[1], p[2], p[3], p[4] == "M", offset).also { offset += it.ayas }
        }
        juz = text("juz.txt").split("\n").map { l -> l.split("|").let { it[0].toInt() to it[1].toInt() } }
    }

    fun indexOf(sura: Int, ayah: Int) = suras[sura - 1].offset + ayah - 1

    fun suraOf(index: Int): Sura = suras.last { it.offset <= index }

    fun ayahOf(index: Int) = index - suraOf(index).offset + 1

    fun label(index: Int): String = suraOf(index).let { "${it.russian}, ${index - it.offset + 1}" }

    private fun norm(s: String) = s.lowercase().replace('ё', 'е')

    /** Поиск по русскому переводу и названиям сур; также понимает запись «2:255». */
    fun search(query: String, limit: Int = 200): List<Int> {
        val q = norm(query.trim())
        if (q.length < 2) return emptyList()
        Regex("""^(\d{1,3})\s*[:.]\s*(\d{1,3})$""").find(q)?.let {
            val s = it.groupValues[1].toInt(); val a = it.groupValues[2].toInt()
            if (s in 1..114 && a in 1..suras[s - 1].ayas) return listOf(indexOf(s, a))
            return emptyList()
        }
        val out = ArrayList<Int>()
        for (s in suras) {
            if (norm(s.russian).contains(q) || norm(s.translit).contains(q)) out.add(s.offset)
        }
        for (i in 0 until COUNT) {
            if (out.size >= limit) break
            if (norm(russian[i]).contains(q) && i !in out) out.add(i)
        }
        return out
    }
}
