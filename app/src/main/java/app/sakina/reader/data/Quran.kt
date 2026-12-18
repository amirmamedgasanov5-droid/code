package app.sakina.reader.data

enum class Script(val key: String, val title: String) {
    Uthmani("SuraUthmani", "Усмани"),
    Tajweed("SuraUthmaniTjvd", "Таджвид (цветной)"),
    Clean("SuraClean", "Без огласовок"),
    Turki("SuraTurki", "Тюркский"),
    Simple("SuraSimpleExch", "Упрощённый"),
    UthmaniMe("SuraUthmaniMe", "Усмани (Ме)"),
}

enum class Translation(val key: String, val title: String, val lang: String) {
    Kuliev("ru_kuliev", "Э. Кулиев", "ru"),
    KulievNew("ru_kuliev_new", "Э. Кулиев (нов.)", "ru"),
    Adel("ru_adel", "Абу Адель", "ru"),
    Awqaf("tr78_", "Министерство вакфов Египта", "ru"),
    EnSahih("tr20_", "Saheeh International", "en"),
    EnHaleem("tr85_", "Abdel Haleem", "en"),
    Tr("tr77_", "Diyanet İşleri", "tr"),
    Uz("tr55_", "Muhammad Sodiq (lotin)", "uz"),
    Id("tr33_", "Kemenag", "id"),
    Fr("tr31_", "Hamidullah", "fr"),
    De("tr27_", "Bubenheim & Elyas", "de"),
    Ur("tr234_", "Jalandhari", "ur"),
    Es("tr83_", "Isa García", "es"),
    Tt("tr53_", "Татарча", "tt"),
    Kk("tr222_", "Халифа Алтай", "kk"),
    Az("tr75_", "Musayev", "az"),
    Tg("tr74_", "Ayati", "tg"),
    Fa("tr29_", "Taji Kal Dari", "fa"),
    Bn("tr161_", "Taisirul Quran", "bn"),
    Hi("tr122_", "Azizul Haque", "hi"),
    Zh("tr56_", "Ma Jian", "zh"),
    Ms("tr39_", "Basmeih", "ms");
}

data class SuraInfo(
    val number: Int,
    val arabic: String,
    val ruMeaning: String,
    val ruTranscription: String,
    val ayahCount: Int,
    val meccan: Boolean,
    val revelationOrder: Int,
    val ruku: Int,
) {
    val meaning: String get() = if (app.sakina.reader.ui.UiLang.isRu) ruMeaning else app.sakina.reader.ui.EnglishSuraNames.getOrNull(number - 1)?.second ?: ruMeaning
    val transcription: String get() = if (app.sakina.reader.ui.UiLang.isRu) ruTranscription else app.sakina.reader.ui.EnglishSuraNames.getOrNull(number - 1)?.first ?: ruTranscription
}

data class AyahRef(val sura: Int, val aya: Int) {
    val id: String get() = "$sura:$aya"
}

/** Structure and text of the Quran as bundled with the app. */
object Quran {
    val suras: List<SuraInfo> by lazy {
        val ar = Db.list("Suri_names_arab")
        val ru = Db.list("Suri_names_perevod")
        val tr = Db.list("Suri_names_transcription")
        val cnt = Db.ints("kol_ayatov")
        val mk = Db.list("mekka_medinan")
        val ord = Db.ints("poryadok_snisposlaniya")
        val ruku = Db.ints("kol_ruku_v_sure")
        (0 until 114).map {
            SuraInfo(
                number = it + 1,
                arabic = ar.getOrElse(it) { "" },
                ruMeaning = ru.getOrElse(it) { "" }.trim('«', '»'),
                ruTranscription = tr.getOrElse(it) { "" },
                ayahCount = cnt.getOrElse(it) { 0 },
                meccan = mk.getOrElse(it) { "" }.startsWith("Мекк"),
                revelationOrder = ord.getOrElse(it) { 0 },
                ruku = ruku.getOrElse(it) { 0 },
            )
        }
    }

    fun sura(n: Int): SuraInfo = suras[n - 1]

    fun text(script: Script, sura: Int): List<String> = Db.list("${script.key}$sura")

    fun translation(t: Translation, sura: Int): List<String> = Db.list("${t.key}$sura")

    /** KFGQPC draws U+06ED and a ZWNJ before stop signs as stray dotted circles; drop the former, turn the latter into a space. */
    /** Pause signs, ayah-end ornaments and the sajda mark: fonts draw them as circles and dotted rings, so they are dropped everywhere. */
    private val marks = Regex("[\u06D6-\u06DE\u06E9\u06ED]")
    private val tatweelAlef = Regex("\u0640((?:<[^>]*>)*)\u0670")
    fun clean(t: String): String {
        if (t.indexOf('\u06ED') < 0 && t.indexOf('\u200C') < 0 && t.indexOf('\u0640') < 0 && !marks.containsMatchIn(t)) return t
        // The tajweed data carries a tatweel before every dagger alef (to hold the colour); KFGQPC draws it as a visible stroke that cuts the word.
        return t.replace(marks, "").replace('\u200C', ' ').replace(tatweelAlef, "$1\u0670")
    }

    private val basmalaClean = "بسم الله الرحمن الرحيم"

    /** Ayah text; the bundled first ayah of most suras carries the basmala in front, which is shown separately. */
    fun arabic(script: Script, sura: Int, aya: Int): String {
        val t = clean(text(script, sura).getOrElse(aya - 1) { "" })
        if (aya != 1 || sura == 1 || sura == 9) return t
        val br = Regex("<br\\s*/?>").find(t)
        if (br != null) return t.substring(br.range.last + 1).trim()
        if (t.startsWith(basmalaClean)) return t.removePrefix(basmalaClean).trim()
        return t
    }

    fun translated(t: Translation, sura: Int, aya: Int): String =
        translation(t, sura).getOrElse(aya - 1) { "" }

    /** Words of one ayah (index-aligned with the word-by-word arrays). */
    fun words(sura: Int, aya: Int, tajweed: Boolean): List<String> =
        Db.list((if (tajweed) "S_WordsTjvd" else "S_Words") + "${sura}_$aya")

    /** Word-by-word meaning and transliteration for one ayah. */
    fun wordMeanings(sura: Int, aya: Int): List<String> = Db.list("wbw_${sura}_$aya").map { if (app.sakina.reader.ui.UiLang.isRu) Gloss.ru(it) else it }
    fun wordTranslit(sura: Int, aya: Int): List<String> = Db.list("wbwtr_${sura}_$aya")

    /** Commentary for an ayah; ayahs explained together share the text of the first one in the group. */
    /** Commentary written for exactly this ayah (empty when it is explained together with a previous one). */
    fun tafsirOwn(sura: Int, aya: Int): String = Db.list("tafsir_${tafsirLang}$sura").getOrNull(aya - 1) ?: ""
    @Volatile var tafsirLang: String = ""
    fun tafsir(sura: Int, aya: Int): String {
        val l = Db.list("tafsir_${tafsirLang}$sura")
        var i = (aya - 1).coerceAtMost(l.size - 1)
        while (i >= 0 && l[i].isBlank()) i--
        return if (i >= 0) l[i] else ""
    }

    private fun parseRef(s: String): AyahRef? {
        val p = s.split(',')
        if (p.size != 2) return null
        val a = p[0].trim().toIntOrNull() ?: return null
        val b = p[1].trim().toIntOrNull() ?: return null
        return AyahRef(a, b)
    }

    fun refOrNull(s: String): AyahRef? = parseRef(s)

    /** First ayah of each mushaf page (604 pages). */
    val pageStarts: List<AyahRef> by lazy { Db.list("quran_paper_pages_start_aya").mapNotNull(::parseRef) }

    fun pageOf(sura: Int, aya: Int): Int {
        var lo = 0
        var hi = pageStarts.size - 1
        while (lo < hi) {
            val mid = (lo + hi + 1) / 2
            val p = pageStarts[mid]
            if (p.sura < sura || (p.sura == sura && p.aya <= aya)) lo = mid else hi = mid - 1
        }
        return lo + 1
    }

    /** All ayahs on a mushaf page in reading order. */
    fun pageAyahs(page: Int): List<AyahRef> {
        val start = pageStarts[page - 1]
        val end = if (page < pageStarts.size) pageStarts[page] else null
        val out = ArrayList<AyahRef>()
        var s = start.sura
        var a = start.aya
        while (s <= 114) {
            if (end != null && s == end.sura && a == end.aya) break
            out.add(AyahRef(s, a))
            a++
            if (a > sura(s).ayahCount) { s++; a = 1 }
        }
        return out
    }

    class Division(val title: String, val start: AyahRef)

    val juz: List<Division> by lazy {
        Db.list("juze").mapIndexed { i, t ->
            val m = Regex("\\((\\d+):(\\d+)\\)").find(t)
            Division(t, AyahRef(m?.groupValues?.get(1)?.toInt() ?: 1, m?.groupValues?.get(2)?.toInt() ?: 1))
        }
    }

    val hizb: List<Division> by lazy {
        Db.list("Hisb").map { t ->
            val m = Regex("\\((\\d+):(\\d+)\\)").find(t)
            Division(t.substringBefore('(').trim(), AyahRef(m?.groupValues?.get(1)?.toInt() ?: 1, m?.groupValues?.get(2)?.toInt() ?: 1))
        }
    }

    val totalAyahs: Int by lazy { suras.sumOf { it.ayahCount } }

    /** Ayah for a 0-based global index, used for the daily verse. */
    fun byGlobalIndex(index: Int): AyahRef {
        var left = index.mod(totalAyahs)
        for (s in suras) {
            if (left < s.ayahCount) return AyahRef(s.number, left + 1)
            left -= s.ayahCount
        }
        return AyahRef(1, 1)
    }

    data class Hit(val ref: AyahRef, val arabic: String, val translation: String)

    /** Plain-text search over the translation, transliterated and unvocalised Arabic text. */
    fun search(query: String, t: Translation, limit: Int = 200): List<Hit> {
        val q = query.trim().lowercase()
        if (q.length < 2) return emptyList()
        val out = ArrayList<Hit>()
        for (s in suras) {
            val ru = translation(t, s.number)
            val clean = text(Script.Clean, s.number)
            for (i in ru.indices) {
                val r = ru[i].lowercase()
                val c = clean.getOrElse(i) { "" }
                if (r.contains(q) || c.contains(q)) {
                    out.add(Hit(AyahRef(s.number, i + 1), text(Script.Uthmani, s.number).getOrElse(i) { c }, ru[i]))
                    if (out.size >= limit) return out
                }
            }
        }
        return out
    }
}
