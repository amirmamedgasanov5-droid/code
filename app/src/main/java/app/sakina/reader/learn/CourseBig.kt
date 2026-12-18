package app.sakina.reader.learn

private val palette = listOf(0xFF8A6618, 0xFFC99A2E, 0xFF2E7D9B, 0xFF8E6BD0, 0xFFC25B7A, 0xFFD9962B, 0xFF2E9E8F, 0xFF4F7DDB, 0xFF35708C, 0xFF5B4B9A)

private fun mergeTail(parts: List<List<Item>>, min: Int): List<List<Item>> =
    if (parts.size > 1 && parts.last().size < min) parts.dropLast(2) + listOf(parts[parts.size - 2] + parts.last()) else parts

internal fun qaUnit(u: QUnit, tip: String): UnitDef {
    val unitPool = u.qa
    val parts = u.qa.chunked(8).let { if (it.size > 1 && it.last().size < 4) it.dropLast(2) + listOf(it[it.size - 2] + it.last()) else it }
    return UnitDef(u.id, u.title, u.sub, u.color, parts.mapIndexed { i, p ->
        LessonDef("${u.id}_${i + 1}", if (parts.size == 1) u.title else "${u.title} ${i + 1}", Kind.QUIZ, u.glyph) {
            Pack(p.map { Item("", it.second, it.first) }, tip = if (i == 0) tip else null, quiz = p, quizTitle = "Выберите верный ответ", qpool = unitPool)
        }
    })
}

// -------------------------------------------------------------- арабский язык

/** Сорок хадисов ан-Навави: арабские фразы с переводом, по хадисам. */
internal fun nawawiUnits(): List<UnitDef> = Corpus.nawawi.map { nh ->
    val parts = mergeTail(nh.phrases.chunked(2), 2)
    UnitDef("nw${nh.n}", "Хадис ${nh.n} из сорока", "Читаем по фразам: ${nh.phrases.size} фраз с переводом", palette[nh.n % palette.size],
        parts.mapIndexed { i, p ->
            LessonDef("nw${nh.n}.${i + 1}", "Часть ${i + 1}", Kind.SENTENCES, "حَدِيثٌ") {
                Pack(p, sentences = p, pool = nh.phrases, tip = if (i == 0) "Фразы из хадиса №${nh.n} сборника «Сорок хадисов» ан-Навави. Перевод из данных приложения." else null)
            }
        })
}

/** Дуа из «Хисн аль-муслим»: арабский, транскрипция, перевод. */
internal fun duaUnits(): List<UnitDef> = Corpus.duas.chunked(8).mapIndexed { ui, grp ->
    val pool = grp.map { it.item }
    UnitDef("du${ui + 1}", "Дуа и зикры ${ui + 1}", "Слова поминания из «Хисн аль-муслим»", palette[(ui + 3) % palette.size],
        grp.mapIndexed { i, d ->
            LessonDef("du${ui + 1}.${i + 1}", d.chapter.ifBlank { "Дуа ${i + 1}" }.let { if (it.length > 44) it.take(44).substringBeforeLast(" ") + "…" else it }, Kind.SENTENCES, "دُعَاءٌ") {
                Pack(listOf(d.item), sentences = listOf(d.item), pool = pool, tip = if (i == 0) "Дуа из «Хисн аль-муслим». Перевод и транскрипция из данных приложения. Не проверено знающим человеком." else null)
            }
        })
}

/** Короткие аяты с живым чтением Мишари Альафаси: читаем, понимаем, собираем. */
internal fun verseUnits(): List<UnitDef> {
    val vs = Corpus.shortVerses
    return vs.chunked(40).mapIndexed { ui, grp ->
        UnitDef("av${ui + 1}", "Короткие аяты ${ui + 1}", "Аяты из ${grp.minOf { 0 }.let { "3–7" }} слов с живым чтением", palette[(ui + 5) % palette.size],
            grp.chunked(4).let { ch -> if (ch.size > 1 && ch.last().size < 3) ch.dropLast(2) + listOf(ch[ch.size - 2] + ch.last()) else ch }.mapIndexed { i, p ->
                LessonDef("av${ui + 1}.${i + 1}", "Аяты ${i + 1}", Kind.SENTENCES, "آيَةٌ") {
                    val items = p.mapNotNull { (s, a) -> Corpus.verseItem(s, a) }.distinctBy { it.ar }
                    Pack(items, sentences = items, tip = if (i == 0) "Чтение Мишари Альафаси, нужен интернет. Перевод Э. Кулиева: в вопросах атрибутов Аллаха в нём бывают толкования, сверяйтесь с тафсиром ас-Саади или Ибн Касира." else null)
                }
            })
    }
}

// -------------------------------------------------------------- хадисы по темам

private fun hadithUnits(prefix: String, label: String, hs: List<Corpus.Hadith>, per: Int, two: Boolean, sub: String, colorShift: Int): List<UnitDef> =
    hs.chunked(per).mapIndexed { i, grp ->
        UnitDef("$prefix${i + 1}", if (hs.size > per) "$label ${i + 1}" else label, sub, palette[(i + colorShift) % palette.size], Corpus.hadithUnit("$prefix${i + 1}_", grp, two))
    }

internal fun faithHadithUnits(): List<UnitDef> = hadithUnits("hf", "Хадисы о вере и нравах", Corpus.faithHadiths, 40, false, "Читаем, вставляем слова, продолжаем хадис", 0)

internal fun fiqhHadithUnits(): List<UnitDef> = Corpus.TOPICS.flatMapIndexed { ti, topic ->
    val hs = Corpus.fiqhHadiths.filter { it.topic == topic }
    hadithUnits("fh$ti", "Хадисы: ${topic.lowercase()}", hs, 30, true, "Понимаем и запоминаем доводы по теме", ti)
}

// -------------------------------------------------------------- сборка курсов

internal fun islamUnitsNew(pick: (Array<String>) -> List<UnitDef>): List<UnitDef> =
    aqeedaUnits.map { qaUnit(it, AQ_TIP) } + pick(arrayOf("faith")) + faithHadithUnits() + pick(arrayOf("prayer", "suras", "people2", "und"))

internal fun fiqhUnitsNew(): List<UnitDef> {
    val base = fiqhUnits()
    val quizUnits = fiqhQUnits.map { qaUnit(it, FQ_TIP) }
    val fixed = base.filter { it.id == "fq2" || it.id == "fq1" }
    return fixed + quizUnits + fiqhHadithUnits()
}

internal fun arabicUnitsNew(pick: (Array<String>) -> List<UnitDef>): List<UnitDef> =
    pick(arrayOf("alpha", "vowels", "greet", "people", "numcol", "food", "world", "adj", "grammar1", "verbs", "sent")) + verseUnits() + duaUnits() + nawawiUnits() + pick(arrayOf("teacher", "gram2"))
