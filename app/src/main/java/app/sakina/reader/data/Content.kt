package app.sakina.reader.data

sealed class DuaBlock {
    /** kind: 'P' translation, 'A' Arabic, 'T' transcription */
    data class Text(val kind: Char, val text: String) : DuaBlock()
    data class Verse(val sura: Int, val aya: Int, val first: Boolean) : DuaBlock()
    object Divider : DuaBlock()
}

data class Dua(val index: Int, val title: String, val translation: String, val arabic: String, val transcription: String, val counter: Int, val blocks: List<DuaBlock> = emptyList())

data class DuaGroup(val title: String, val chapters: List<Int>)

data class Name(val index: Int, val arabic: String, val translit: String, val meaning: String)

data class Hadith(val index: Int, val arabicTitle: String, val title: String, val arabic: String, val text: String)

data class Book(val id: String, val title: String, val chapters: List<String>, val sources: List<String>)

/** Non-Quran content: invocations, names, hadiths and reference books. */
object Content {
    // ---- Invocations -------------------------------------------------------------------

    val duaChapterTitles: List<String> by lazy { Db.list("krepost_chapters").map { stripTags(it) } }

    val duaChapterShort: List<String> by lazy { Db.list("krepost_chapters_short").map { stripTags(it) } }
    /** Убирает html-теги и неразрывные пробелы из названий глав. */
    fun stripTags(t: String): String = t.replace(Regex("<[^>]+>"), "").replace("&nbsp;", " ").replace('\u00A0', ' ').trim().removeSurrounding("\"")

    private val duaKeys: List<String> by lazy { Db.list("krepost_string_array_adr_name") }
    private val duaCounters: List<String> by lazy { Db.list("krepost_chetki") }

    val duaGroups: List<DuaGroup> by lazy {
        val titles = Db.list("krepost_exList_groups")
        val keys = listOf(
            "kr_utro_vecher", "kr_dom_semia", "kr_eda_pitie", "kr_radost_bespokoistvo", "kr_putishesvie",
            "kr_namaz", "kr_molba", "kr_hadzh_umra", "kr_pravila", "kr_priroda", "kr_bolezn_smert",
        )
        val g = keys.mapIndexed { i, k -> DuaGroup(titles.getOrElse(i) { k }, Db.ints(k)) }
        // the last group of the old app: the collection "Мольбы пророка ﷺ" (opened as chapter 133)
        g + DuaGroup(titles.getOrElse(keys.size) { "Мольбы пророка ﷺ" }, listOf(MORE_CHAPTER))
    }

    /** Invocations belonging to a chapter (1-based). */
    const val MORE_CHAPTER = 133
    /** Pseudo-chapter: the supplications quoted in the Quran, one verse per page. */
    const val QURAN_CHAPTER = 134

    /** One piece of a verse: Arabic words [aS, aE) and the Russian text between two phrases. */
    private class Q(val sura: Int, val aya: Int, val aS: Int = 0, val aE: Int = -1, val ruS: String? = null, val ruE: String? = null)

    // The 39 supplications of the Quran in the order of the list the family is used to.
    private val quranSpec: List<List<Q>> = listOf(
        listOf(Q(2, 127, 7, ruS = "Господь наш! Прими")),
        listOf(Q(2, 128)),
        listOf(Q(2, 201, 3)),
        listOf(Q(2, 250, 5, ruS = "Господь наш! Пролей")),
        listOf(Q(2, 286, 12, 19, "Господь наш! Не наказывай", "ошиблись.")),
        listOf(Q(2, 286, 19, 30, "Господь наш! Не возлагай", "предшественников.")),
        listOf(Q(2, 286, 30, 49, "Господь наш! Не обременяй")),
        listOf(Q(3, 8)),
        listOf(Q(3, 9)),
        listOf(Q(3, 16, 2, ruS = "Господь наш! Воистину")),
        listOf(Q(3, 38, 5, ruS = "Господи! Одари")),
        listOf(Q(3, 53)),
        listOf(Q(3, 147, 6, ruS = "Господь наш! Прости")),
        listOf(Q(3, 194)),
        listOf(Q(5, 114, 4, ruS = "О Аллах, Господь наш")),
        listOf(Q(7, 23, 1, ruS = "Господь наш! Мы поступили")),
        listOf(Q(7, 47, 7, ruS = "Господь наш! Не помещай")),
        listOf(Q(7, 89, 33, ruS = "Господь наш! Рассуди")),
        listOf(Q(7, 126, 10, ruS = "Господь наш! Ниспошли")),
        listOf(Q(10, 85, 4, ruS = "Господь наш, не делай")),
        listOf(Q(14, 35, 3, ruS = "Господи! Сделай")),
        listOf(Q(14, 38)),
        listOf(Q(14, 40)),
        listOf(Q(14, 41)),
        listOf(Q(18, 10, 6, ruS = "Господь наш! Даруй")),
        listOf(Q(20, 25, 1, ruS = "Господи! Раскрой"), Q(20, 26), Q(20, 27), Q(20, 28)),
        listOf(Q(21, 89, 4, ruS = "Господи! Не оставляй")),
        listOf(Q(23, 109, 6, ruS = "Господи! Мы уверовали")),
        listOf(Q(25, 65, 2, ruS = "Господь наш! Отврати"), Q(25, 66)),
        listOf(Q(25, 74, 2, ruS = "Господь наш! Даруй")),
        listOf(Q(27, 19, 5, ruS = "Господи! Внуши")),
        listOf(Q(28, 16, 1, 7, "Господи! Я поступил", "Прости же меня!")),
        listOf(Q(46, 15, 21, ruS = "Господи! Внуши")),
        listOf(Q(59, 10, 5, ruS = "Господь наш! Прости нас и наших")),
        listOf(Q(60, 4, 45, ruS = "Господь наш! На Тебя")),
        listOf(Q(60, 5)),
        listOf(Q(66, 8, 34, ruS = "Господь наш! Дай нам")),
        listOf(Q(66, 11, 9, ruS = "Господи! Спаси")),
        listOf(Q(71, 28)),
    )

    private fun ruPiece(text: String, q: Q): String {
        var cut = RichText.plain(text)
        val st = q.ruS?.let { cut.indexOf(it) } ?: -1
        if (st > 0) cut = cut.substring(st)
        q.ruE?.let { e -> val i = cut.indexOf(e); if (i >= 0) cut = cut.substring(0, i + e.length) }
        cut = cut.trim()
        while (cut.endsWith("»") && cut.count { it == '»' } > cut.count { it == '«' }) cut = cut.dropLast(1).trimEnd()
        while (cut.endsWith("«") || cut.endsWith("—") || cut.endsWith("-")) cut = cut.dropLast(1).trimEnd()
        if (cut.endsWith(",") || cut.endsWith(";")) cut = cut.dropLast(1).trimEnd() + "."
        return cut
    }

    val quranDuas: List<Dua> by lazy {
        quranSpec.mapIndexed { i, segs ->
            val ar = segs.joinToString(" ") { q ->
                val w = Quran.words(q.sura, q.aya, true)
                w.subList(q.aS.coerceIn(0, w.size), (if (q.aE < 0) w.size else q.aE).coerceIn(0, w.size)).joinToString(" ")
            }
            val ru = segs.joinToString(" ") { q -> ruPiece(Quran.translated(Translation.Kuliev, q.sura, q.aya), q) }
            val f = segs.first(); val l = segs.last()
            val ref = if (segs.size == 1) "${f.sura}:${f.aya}" else "${f.sura}:${f.aya}-${l.aya}"
            Dua(i + 1, "", ru, ar, "", -1, listOf(DuaBlock.Text('A', ar), DuaBlock.Text('P', ru), DuaBlock.Text('Q', ref)))
        }
    }

    private fun refOrNull(s: String): AyahRef? = Quran.refOrNull(s)

    /** Сквозной номер записи (как в старом приложении), 1-based; 0 — не найдено. */
    private val altFont = Regex("<font[^>]*>([^<]*)</font>\\s*/\\s*<font[^>]*>([^<]*)</font>")
    private val altArabic = Regex("(\u0623\u064E?\u0635\u0652?\u0628\u064E?\u062D\\S*)\\s*/\\s*(\u0623\u064E?\u0645\u0652?\u0633\\S*)")
    private val altBoth = Regex("([Уу])тром и[\\s\u00A0]+вечером")
    private val altPlain = Regex("(утром|ранним утром)/(вечером)")

    /** Entries written as «утром/вечером» (and «أصبح / أمسى») keep only the form that fits [evening]. */
    fun dayPart(t: String, evening: Boolean): String {
        var r = altFont.replace(t) { m -> m.groupValues[if (evening) 2 else 1] }
        r = altArabic.replace(r) { m -> m.groupValues[if (evening) 2 else 1] }
        r = altPlain.replace(r) { m -> m.groupValues[if (evening) 2 else 1] }
        r = altBoth.replace(r) { m -> (if (m.groupValues[1] == "У") (if (evening) "В" else "У") else (if (evening) "в" else "у")) + (if (evening) "ечером" else "тром") }
        return r
    }

    fun isEveningNow(): Boolean = java.util.Calendar.getInstance().get(java.util.Calendar.HOUR_OF_DAY) >= 15

    fun duaGlobal(chapter: Int, k: Int): Int = duaKeys.indexOf("krepost_content${chapter}_$k") + 1

    fun duas(chapter: Int): List<Dua> {
        if (chapter == MORE_CHAPTER) return moreDuas
        if (chapter == QURAN_CHAPTER) return quranDuas
        val out = ArrayList<Dua>()
        var k = 1
        while (true) {
            val key = "krepost_content${chapter}_$k"
            val item = Db.list(key).let { l -> if (chapter == 27) l.map { dayPart(it, isEveningNow()) } else l }
            if (item.isEmpty()) break
            val idx = duaKeys.indexOf(key)
            val c = if (idx >= 0) duaCounters.getOrNull(idx)?.toIntOrNull() ?: -1 else -1
            val recipe = Db.list(key + "_razbivka").ifEmpty { listOf("Arabic", "Transcrip", "Perevod").let { listOf("Perevod", "Arabic", "Transcrip") } }
            val blocks = ArrayList<DuaBlock>()
            var firstVerse = true
            val default = recipe == listOf("Perevod", "Arabic", "Transcrip")
            recipe.forEachIndexed { i, r ->
                when {
                    r == "Perevod" -> item.getOrNull(i)?.let { blocks.add(DuaBlock.Text('P', it)) }
                    r == "Arabic" -> item.getOrNull(i)?.let { blocks.add(DuaBlock.Text('A', it)) }
                    r == "Transcrip" -> item.getOrNull(i)?.let { blocks.add(DuaBlock.Text('T', it)) }
                    r == "Divider" -> blocks.add(DuaBlock.Divider)
                    r.contains(',') -> Quran.refOrNull(r)?.let { blocks.add(DuaBlock.Verse(it.sura, it.aya, firstVerse)); firstVerse = false }
                }
            }
            if (default) {
                // Arabic first, then translation: easier to read than the original order.
                val a = blocks.filterIsInstance<DuaBlock.Text>()
                blocks.clear()
                blocks.addAll(a.filter { it.kind == 'A' } + a.filter { it.kind == 'T' } + a.filter { it.kind == 'P' })
            }
            val texts = blocks.filterIsInstance<DuaBlock.Text>()
            out.add(Dua(k, duaChapterShort.getOrElse(chapter - 1) { "" },
                texts.firstOrNull { it.kind == 'P' }?.text ?: "", texts.firstOrNull { it.kind == 'A' }?.text ?: "",
                texts.firstOrNull { it.kind == 'T' }?.text ?: "", c, blocks))
            k++
        }
        return out
    }

    /** Additional "Prophets' supplications" collection. */
    val moreDuas: List<Dua> by lazy {
        val out = ArrayList<Dua>()
        val chapts = Db.list("krepost_more_chapts")
        for (i in 1..chapts.size) {
            val d = Db.list("krepost_more_dua$i")
            if (d.size >= 4) out.add(Dua(i, "Мольба $i", d[1], d[2], d[3], -1))
        }
        out
    }

    // ---- Footnotes ----------------------------------------------------------------------

    fun footnote(tip: String, number: Int): String? {
        val list = Db.list("snoski_$tip")
        return list.getOrNull(number - 1)
    }

    // ---- Names of Allah -----------------------------------------------------------------

    val names: List<Name> by lazy {
        val a = Db.list("namesofGod_arabic")
        val t = Db.list("namesofGod_transcript")
        val r = Db.list("namesofGod_rus")
        a.indices.map { Name(it + 1, a[it], t.getOrElse(it) { "" }, r.getOrElse(it) { "" }) }
    }

    /** Commentary items of a name: either "sura,aya" references or HTML paragraphs. */
    fun nameContent(n: Int): List<String> = Db.list("names_content$n")

    // ---- Forty hadiths ------------------------------------------------------------------

    val hadiths: List<Hadith> by lazy {
        val at = Db.list("hadis_arabic_counter")
        val rt = Db.list("hadis_names_chapter")
        val rc = Db.list("hadis_rus_counter")
        rt.indices.map {
            val c = Db.list("hadis_navavi_content${it + 1}")
            Hadith(it + 1, at.getOrElse(it) { "" }, rc.getOrElse(it) { "" } + ". " + rt[it], c.getOrElse(0) { "" }, c.getOrElse(1) { "" })
        }
    }

    /** Sentence-by-sentence text of hadith for memorisation: pairs of Arabic and Russian. */
    fun hadithFragments(n: Int): List<Pair<String, String>> {
        val items = Db.list("hadis_naizust_cont$n")
        val out = ArrayList<Pair<String, String>>()
        var i = 0
        while (i + 2 < items.size) {
            out.add(items[i + 1] to items[i + 2])
            i += 3
        }
        return out
    }

    val scholarSayings: List<String> by lazy { Db.list("kalama_ulyama") }

    val ramadanHadith: List<String> by lazy { Db.list("ramadan_reminder") }

    // ---- Beautiful recitations ----------------------------------------------------------

    data class Selection(val sura: Int, val from: Int, val to: Int, val reciter: String, val title: String)

    val selections: List<Selection> by lazy {
        Db.list("nice_read_collection").mapNotNull {
            val m = Regex("^(\\d+):(\\d+)[–-](\\d+)\\*([^#]+)#\\d+%(.*)$", RegexOption.DOT_MATCHES_ALL).find(it) ?: return@mapNotNull null
            Selection(m.groupValues[1].toInt(), m.groupValues[2].toInt(), m.groupValues[3].toInt(), m.groupValues[4], m.groupValues[5])
        }
    }

    // ---- Reference books ----------------------------------------------------------------

    val books: List<Book> by lazy {
        fun book(id: String, title: String, chap: String, names: String) =
            Book(id, title, Db.list(chap), Db.list(names))
        listOf(
            book("osnoveri", "Три основы и их доказательства", "osnoveri_chapt", "osnoveri_cont_names"),
            book("opengrud", "Открой свою грудь", "opengrud_chap", "opengrud_cont_names"),
            book("tauhid", "Знай Таухид", "know_Tauhid_chap", "know_Tauhid_cont_names"),
            book("shahada", "Свидетельство веры", "shahada_chap", "shahada_cont_names"),
            book("shirk", "О многобожии", "shirk_chap", "shirk_res_cont_names"),
            book("rukya", "Рукъя", "rukya_chap", "rukya_cont_names"),
            book("sudjud", "Аяты земного поклона", "sudjud_quran_chap", "sudjud_res_cont_names"),
            book("sira", "Жизнеописание Пророка ﷺ", "main_sira_chap", "main_sira_cont_names"),
            book("sahabi", "Сподвижники", "sahabi_sira_chap", "sahabi_sira_cont_names"),
            book("duaprophets", "Мольбы пророков", "dua_Prorokov_chap", "dua_Prorokov_cont_names"),
            book("duamuslim", "Мольбы верующих", "dua_Musulman_chap", "dua_Musulman_cont_names"),
            book("duaother", "Другие мольбы", "dua_Other_chap", "dua_Other_cont_names"),
            book("shirkdua", "Дуа не к Аллаху", "shirk_dua_chap", "shirk_dua_res_cont_names"),
            book("tolk", "Толкование имён Аллаха", "tolkovanie_names_chap", "tolkovanie_names_res_cont_names"),
            book("author", "Об авторе тафсира", "about_avtor_chap", "about_avtor_res_cont_names"),
        ).filter { it.chapters.isNotEmpty() }
    }

    fun bookContent(source: String): List<String> = Db.list(source)

    // ---- Reciters -----------------------------------------------------------------------

    data class Reciter(val folder: String, val title: String)

    val reciters: List<Reciter> by lazy {
        val v = Db.list("chteci_value")
        val t = Db.list("chteci_title_lv")
        v.indices.map { Reciter(v[it], t.getOrElse(it) { v[it] }) }
    }
}


/**
 * Cuts the supplication itself out of a Quranic verse, e.g. only "Господь наш, прими от нас…" without the
 * narrative before it ("Когда Ибрахим возводил основы Дома…").
 */
object DuaCut {
    // explicit starts / ends so that every supplication shows only the supplication itself
    private val arabicStart = mapOf("2:285" to "سمعنا", "21:87" to "لا", "2:67" to "اعوذ", "28:22" to "عسى")
    private val arabicIdx = mapOf("3:38" to 5, "21:89" to 4, "28:16" to 1)
    private val arabicEnd = mapOf("28:16" to 7)
    private val ruStart = mapOf("2:285" to "Слушаем и повинуемся", "21:87" to "Нет божества, кроме Тебя", "2:67" to "Упаси меня Аллах", "28:22" to "Быть может, мой Господь")
    private val ruEnd = mapOf("28:16" to "Прости же меня!»")
    private val whole = setOf("23:98")
    private val generic = Regex("(Господь наш|Господи|Господь мой|Мой Господь|О Господь|Рабби|Раббана)")
    private val diacritics = Regex("[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED\u0640]")

    private fun norm(w: String) = w.replace(Regex("<[^>]+>"), "").replace(diacritics, "").replace('ٱ', 'ا')

    /** Arabic words of the supplication (tajweed markup kept). */
    fun arabic(sura: Int, aya: Int): String {
        val words = Quran.words(sura, aya, true)
        val key = "$sura:$aya"
        if (key in whole || words.isEmpty()) return words.joinToString(" ")
        val start = arabicStart[key]
        val idx = arabicIdx[key] ?: if (start != null) words.indexOfFirst { val n = norm(it); if (start == "لا") n == start else n.startsWith(start) }
        else words.indexOfFirst { val n = norm(it); n.startsWith("رب") && !n.startsWith("ربا") && !n.startsWith("ربه") }
        return words.drop(if (idx < 0) 0 else idx).let { w -> arabicEnd[key]?.let { e -> w.take((e - (if (idx < 0) 0 else idx)).coerceAtLeast(1)) } ?: w }.joinToString(" ")
    }

    private fun tidy(t: String): String {
        var r = t.trim()
        while (r.endsWith("«") || r.endsWith("—") || r.endsWith("-")) r = r.dropLast(1).trimEnd()
        if (r.endsWith(",") || r.endsWith(";")) r = r.dropLast(1).trimEnd() + "."
        return r
    }

    /** The supplication part of a (Russian) translation; other languages keep the whole verse. */
    fun translation(text: String, sura: Int, aya: Int): String {
        val key = "$sura:$aya"
        if (key in whole) return text
        val plain = RichText.plain(text)
        val from = ruStart[key]?.let { plain.indexOf(it) } ?: generic.find(plain)?.range?.first ?: -1
        var cut = if (from <= 0) plain else plain.substring(from).trim()
        ruEnd[key]?.let { e -> val i = cut.indexOf(e); if (i >= 0) cut = cut.substring(0, i + e.length) }
        // drop an unmatched closing quote left from the narrative
        while (cut.endsWith("»") && cut.count { it == '»' } > cut.count { it == '«' }) cut = cut.dropLast(1).trimEnd()
        return tidy(cut)
    }
}
