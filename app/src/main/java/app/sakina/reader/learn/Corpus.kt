package app.sakina.reader.learn

import app.sakina.reader.data.Db
import app.sakina.reader.data.Quran
import app.sakina.reader.data.Translation
import kotlin.random.Random

/** Тексты, которые лежат в данных приложения: хадисы, 40 хадисов ан-Навави, дуа «Хисн аль-муслим», короткие аяты. */
object Corpus {
    class Hadith(val n: Int, val text: String, val source: String, val book: String, val topic: String)
    class Dua(val chapter: String, val item: Item)

    val TOPICS = listOf("Очищение", "Намаз", "Пост", "Закят и милостыня", "Хадж и умра", "Сделки и долги", "Семья и наследство", "Еда, питьё и одежда")
    private val rx = listOf(
        "Очищение" to Regex("(?<![а-яё])(омовени|очищени|нечист|гусл|мисвак|вуду|тайаммум|обмыва|мочи|испражн|менструац|месячн|кровотечен)"),
        "Намаз" to Regex("(?<![а-яё])(молитв|намаз|такбир|азан|икам|поясн|земн\\S* поклон|ракат|кибл|мечет|имам|пятничн|суджуд|ташаххуд|витр)"),
        "Пост" to Regex("(?<![а-яё])(пост(?![а-яё]*ав)|поститься|постящ|разгов|рамадан|сухур|ифтар|итикаф|и‘тикаф)"),
        "Закят и милостыня" to Regex("(?<![а-яё])(закят|милостын|садак|бедн|нищ|ушр|нисаб)"),
        "Хадж и умра" to Regex("(?<![а-яё])(хадж|умр[аыу]|кааб|арафат|паломни|ихрам|таваф|муздалиф|жертвенн)"),
        "Сделки и долги" to Regex("(?<![а-яё])(торгов|продаж|продав|покуп|ростовщ|процент|долг|залог|аренд|обмен|сделк|занял|заём)"),
        "Семья и наследство" to Regex("(?<![а-яё])(брак|женит|разво[дк]|супруг|свадьб|вдов|наследств|завещ|сирот)"),
        "Еда, питьё и одежда" to Regex("(?<![а-яё])(вино|опьяня|мясо|мяса|животн|зарезан|забой|собак|шёлк|одежд|золот|борода|усы|ногт)"),
    )

    private fun app() = CourseCtx.app!!

    val hadiths: List<Hadith> by lazy {
        val out = ArrayList<Hadith>()
        app().assets.open("wisdom_hadith.tsv").bufferedReader().useLines { ls ->
            for (l in ls) {
                val f = l.split("\t"); if (f.size < 2) continue
                val t = f[0].trim().removePrefix("«").removeSuffix("»").trim()
                if (t.length < 25) continue
                val src = f[1].trim()
                val book = src.substringBefore(",").trim()
                val low = t.lowercase()
                val topic = rx.firstOrNull { it.second.containsMatchIn(low) }?.first ?: ""
                out += Hadith(out.size, t, src, book, topic)
            }
        }
        out
    }
    val fiqhHadiths: List<Hadith> by lazy { hadiths.filter { it.topic.isNotEmpty() } }
    val faithHadiths: List<Hadith> by lazy { hadiths.filter { it.topic.isEmpty() } }

    private fun cleanAr(s: String) = s.replace(Regex("[‪-‮‎‏\"“”«»]"), "").replace(Regex("\\s+"), " ").trim()
    fun cleanRu(s: String) = s.replace(Regex("&nbsp;?"), " ").replace(Regex("<[^>]*>"), "").replace("▲", "").replace("◢", "").replace(Regex("\\s+"), " ").trim()

    /** Фразы 40 хадисов ан-Навави: арабский текст и перевод построчно. */
    class NHadith(val n: Int, val phrases: List<Item>)
    val nawawi: List<NHadith> by lazy {
        (1..42).mapNotNull { n ->
            val v = Db.list("hadis_naizust_cont$n"); if (v.size < 6) return@mapNotNull null
            val time = Regex("^\\d+(\\.\\d+)?\\$\\d+(\\.\\d+)?$")
            val ph = ArrayList<Item>(); val seen = HashSet<String>()
            var i = 0
            while (i < v.size) {
                if (time.matches(v[i].trim()) && i + 2 < v.size) {
                    val ar = cleanAr(v[i + 1]); val ru = cleanRu(v[i + 2])
                    val toks = ar.split(" ").filter { it.isNotBlank() }
                    val bareAr = ar.replace(Regex("[\u064b-\u065f\u0670]"), "")
                    val formula = bareAr.contains("صلى الله عليه") || bareAr.startsWith("رضي الله") || bareAr.startsWith("رحمه")
                    if (toks.size >= 2 && !formula && ru.isNotBlank() && !ar.startsWith("رَوَاهُ") && seen.add(ar)) ph += Item(ar, ru)
                    i += 3
                } else i++
            }
            if (ph.size >= 4) NHadith(n, ph) else null
        }
    }

    /** Дуа «Хисн аль-муслим»: арабский, транскрипция, перевод. */
    val duas: List<Dua> by lazy {
        val chapters = Db.list("krepost_chapters")
        val ids = ArrayList<Triple<Int, Int, String>>()
        val re = Regex("^krepost_content(\\d+)_(\\d+)$")
        val maxChap = chapters.size + 5
        for (c in 1..maxChap) for (k in 1..12) {
            val name = "krepost_content${c}_$k"
            val v = Db.list(name); if (v.size < 3) { if (k > 1) break else continue }
            ids += Triple(c, k, name)
        }
        ids.mapNotNull { (c, _, name) ->
            val v = Db.list(name)
            val ar = cleanAr(v[1]); val ru = cleanRu(v[0]); val tr = cleanRu(v[2])
            if (ar.isBlank() || ru.isBlank()) null
            else Dua(cleanRu(chapters.getOrElse(c - 1) { "" }), Item(ar, ru, tr))
        }
    }

    val shortVerses: List<Pair<Int, Int>> by lazy {
        app().assets.open("short_verses.txt").bufferedReader().readLines().mapNotNull { l -> l.split(",").takeIf { it.size == 2 }?.let { it[0].toInt() to it[1].toInt() } }
    }

    fun verseItem(s: Int, a: Int): Item? {
        val ws = Quran.words(s, a, false); if (ws.isEmpty()) return null
        val ru = cleanRu(Quran.translated(app.sakina.reader.ui.UiLang.quranTranslation, s, a))
        val ts = Quran.wordTranslit(s, a).joinToString(" ")
        return Item(ws.joinToString(" ") { Quran.clean(it) }, ru, ts, note = "$s:$a", audio = "https://everyayah.com/data/Alafasy_128kbps/%03d%03d.mp3".format(s, a))
    }

    // ------------------------------------------------------------ уроки по хадисам

    private val BOOKS = listOf("Сахих аль-Бухари", "Сахих Муслим", "Сунан Абу Дауда")
    private fun words(t: String) = t.split(" ").filter { it.isNotBlank() }
    private fun bare(w: String) = w.trim { !it.isLetter() }

    private fun note(h: Hadith) = buildString {
        append("Источник: ${h.source}. Не проверено знающим человеком.")
        if (h.book == "Сунан Абу Дауда") append(" Степень достоверности хадисов Абу Дауда проверяйте по трудам аль-Албани.")
    }

    private fun cloze(h: Hadith, rnd: Random): Step.Choice? {
        val w = words(h.text)
        val cand = w.indices.filter { bare(w[it]).length >= 6 && it >= 1 }
        if (cand.isEmpty()) return null
        val i = cand.random(rnd)
        val right = bare(w[i])
        val pool = hadiths.asSequence().flatMap { words(it.text).asSequence() }.map { bare(it) }.filter { it.length in (right.length - 2)..(right.length + 2) && it != right && it.lowercase() != right.lowercase() }.distinct().toList()
        if (pool.size < 3) return null
        val wrong = pool.shuffled(rnd).take(3)
        val opts = (wrong + right).shuffled(rnd)
        val shown = w.mapIndexed { k, x -> if (k == i) x.replace(right, "_____") else x }.joinToString(" ")
        return Step.Choice("Вставьте пропущенное слово", null, shown, null, opts, opts.indexOf(right), false, null, "Источник: ${h.source}")
    }

    private fun cont(h: Hadith, rnd: Random): Step.Choice? {
        val w = words(h.text); if (w.size < 9) return null
        val cut = (w.size * (0.4 + rnd.nextFloat() * 0.2)).toInt().coerceIn(4, w.size - 4)
        val first = w.take(cut).joinToString(" ") + " …"; val rest = w.drop(cut).joinToString(" ")
        val pool = hadiths.filter { it !== h && words(it.text).size >= 9 }.shuffled(rnd).take(40).map { o -> val ow = words(o.text); ow.drop((ow.size * 0.5).toInt().coerceIn(4, ow.size - 4)).joinToString(" ") }
            .filter { it != rest }.distinct().sortedBy { Math.abs(it.length - rest.length) }.take(3)
        if (pool.size < 3) return null
        val opts = (pool + rest).shuffled(rnd)
        return Step.Choice("Как продолжается хадис?", null, first, null, opts, opts.indexOf(rest), false, null, "Источник: ${h.source}")
    }

    private fun sourceQ(h: Hadith, rnd: Random): Step.Choice {
        val opts = BOOKS.shuffled(rnd)
        return Step.Choice("В каком сборнике этот хадис?", null, h.text, null, opts, opts.indexOf(h.book), false, null, h.source)
    }

    private fun build(h: Hadith, rnd: Random, minWords: Int = 6): Step.Build? {
        val w = words(h.text); if (w.size < minWords) return null
        val target = w.take(minOf(9, w.size))
        val extra = hadiths.shuffled(rnd).take(30).flatMap { words(it.text) }.filter { it !in target && bare(it).length >= 3 }.distinct().take(3)
        return Step.Build("Соберите начало хадиса", "Хадис из сборника «${h.book}»", "", target, (target + extra).shuffled(rnd), false, Item("", h.text, h.source, note = "H"))
    }

    /** Режим 0: прочитать и понять; 1: запомнить; 2: повторить подборку. */
    fun hadithLesson(id: String, title: String, glyph: String, hs: List<Hadith>, mode: Int): LessonDef =
        LessonDef(id, title, Kind.QUIZ, glyph) {
            val items = hs.map { Item("", it.text, it.source, note = "H") }
            Pack(items, tip = note(hs.first()), custom = { rnd ->
                val st = ArrayList<Step>()
                when (mode) {
                    0 -> {
                        st += Step.Intro(items, note(hs.first()))
                        val h = hs.first()
                        st += sourceQ(h, rnd)
                        cloze(h, rnd)?.let { st += it }
                        cont(h, rnd)?.let { st += it }
                        cloze(h, rnd)?.let { st += it }
                    }
                    1 -> {
                        val h = hs.first()
                        st += Step.Intro(items, note(h))
                        cloze(h, rnd)?.let { st += it }
                        cont(h, rnd)?.let { st += it }
                        build(h, rnd)?.let { st += it }
                        cloze(h, rnd)?.let { st += it }
                        st += sourceQ(h, rnd)
                    }
                    else -> hs.forEach { h ->
                        listOfNotNull(if (rnd.nextBoolean()) cloze(h, rnd) else cont(h, rnd), sourceQ(h, rnd).takeIf { rnd.nextInt(3) == 0 }).forEach { st += it }
                    }
                }
                if (st.none { it !is Step.Intro }) st += sourceQ(hs.first(), rnd)
                if (st.size < 3) build(hs.first(), rnd, 3)?.let { st += it }
                st
            })
        }

    private fun short(t: String, n: Int = 70) = if (t.length <= n) t else t.take(n).substringBeforeLast(" ") + "…"

    /** Раздел хадисов: на каждый хадис два урока («Понять», «Запомнить») и подборка повторения после каждых пяти. */
    fun hadithUnit(prefix: String, hs: List<Hadith>, twoLessons: Boolean): List<LessonDef> {
        val out = ArrayList<LessonDef>()
        hs.chunked(5).forEachIndexed { ci, grp ->
            grp.forEachIndexed { i, h ->
                val label = "Хадис ${ci * 5 + i + 1}"
                out += hadithLesson("$prefix${h.n}a", "$label: понять", "حَدِيثٌ", listOf(h), 0)
                if (twoLessons) out += hadithLesson("$prefix${h.n}b", "$label: запомнить", "حَدِيثٌ", listOf(h), 1)
            }
            if (grp.size >= 3) out += hadithLesson("$prefix" + "r${ci + 1}_${grp.first().n}", "Повторение ${ci + 1}", "مُرَاجَعَةٌ", grp, 2)
        }
        return out
    }
}
