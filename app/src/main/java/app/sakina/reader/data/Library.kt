package app.sakina.reader.data

import android.content.Context
import java.io.File

/** One library entry: a PDF to read and, optionally, an audio recording. */
data class LibBook(
    val id: String,
    val title: String,
    val author: String,
    val about: String,
    val pdfUrl: String? = null,
    val audioUrl: String? = null,
    val audioParts: List<String> = emptyList(),
    val sizeMb: Int = 0,
    val mine: Boolean = false,
)

/** Catalog of freely distributed Russian books (IslamHouse) plus the user's own files. */
object Library {
    private const val MUSL = "https://s2.musulmanin.com/audio_knigi/tauhid-edinobojie/"
    private val tauhidParts = listOf("tauhid_part_01", "tauhid_part_02", "tauhid_part_03", "tauhid_part_04", "tauhid_part_05", "tauhid_part_06", "tauhid_part_07", "tauhid_part_08", "tauhid_part_09", "tauhid_part_10", "tauhid_part_11_01", "tauhid_part_11_02", "tauhid_part_12", "tauhid_part_13", "tauhid_part_14_01", "tauhid_part_14_02", "tauhid_part_15", "tauhid_part_16", "tauhid_part_17", "tauhid_part_18").map { MUSL + it + ".mp3" }
    private const val IH = "https://d1.islamhouse.com/data/ru/ih_books/"
    val catalog: List<LibBook> = listOf(
        LibBook("kitab_tauhid", "Книга единобожия (Китаб ат-Таухид) с комментарием ас-Саади", "Мухаммад ибн Сулейман ат-Тамими; комментарий Абдуррахмана ас-Саади «аль-Кауль ас-Садид»", "67 глав о таухиде. После каждой главы — «Здравое слово» шейха ас-Саади, в сносках — «Фатх аль-Маджид». Третье издание, 148 страниц.", "https://www.way-to-allah.com/ru/documents/TOVHID_part1.pdf", sizeMb = 1),
        LibBook("qawl_mufid", "Важные заметки из «Полезного слова» (к «Китаб ат-Таухид»)", "Хейсам Сархан по книге Ибн ‘Усеймина", "Разбор книги единобожия: главы «Китаб ат-Таухид» с пояснениями, таблицами и схемами. 360 страниц.", IH + "single/ru-attaq3iid-246-kitab-tawheed-sarkhan-ppp.pdf", sizeMb = 3),
        LibBook("fawzan", "Книга единобожия", "Салих аль-Фаузан", "Краткое руководство по таухиду: отклонения в жизни человечества, виды единобожия и многобожия, вероубеждение. 109 страниц.", "https://www.muslim-library.com/dl/books/ru1167.pdf", sizeMb = 1),
        LibBook("nawawi40", "Сорок хадисов имама ан-Навави", "Ан-Навави (перевод А. Ниршаи)", "Знаменитый сборник сорока хадисов с дополнением до пятидесяти.", IH + "single/ru-40-nawawee.pdf", sizeMb = 1),
        LibBook("riyad1", "Сады праведных, часть 1", "Абу Закария ан-Навави", "Классический сборник хадисов о нравственности, поклонении и благих деяниях.", IH + "parts/Ryad_AlSaliheen/ru_ryad_01.pdf", sizeMb = 2),
        LibBook("kuliev", "Смысловой перевод Корана", "Эльмир Кулиев", "Смысловой перевод Священного Корана на русский язык без комментариев.", IH + "single/ru_Quran_Kuliev_no_comments.pdf", sizeMb = 3),
        LibBook("sira", "Краткое жизнеописание Пророка ﷺ", "Хейсам Сархан", "Кратко о жизни Пророка Мухаммада ﷺ и его достоинствах.", IH + "single/ru-siraa.pdf", sizeMb = 6),
        LibBook("deen_kamil", "Совершенная религия ислам", "Мухаммад Амин аш-Шанкити", "О полноте и совершенстве религии ислам.", IH + "single/ru_alIslam_deen_kamil.pdf", sizeMb = 5),
        LibBook("invocations", "Молитвы из Корана и Сунны", "Саид ибн Али ибн Вахб", "Сборник мольб и слов поминания из Корана и достоверной Сунны.", IH + "single/ru-fortress-invocations-book.pdf", sizeMb = 13),
        LibBook("quran_adel", "Коран: перевод смысла и краткое толкование", "Абу Адель (Абу Мухаммад Булгарий)", "Перевод смыслов Корана с кратким толкованием.", IH + "single/ru_Quran_Abu_Adel_na_russkom.pdf", sizeMb = 44),
        LibBook("prayer_prophet", "Как совершал молитву пророк ﷺ", "Абдульазиз ибн Баз", "Описание молитвы Пророка ﷺ по достоверным хадисам.", IH + "single/ru_the_description_of_the_prophet_prayer3.pdf", sizeMb = 84),
        LibBook("tamimi_tawhid", "Книга единобожия (Китаб ат-Таухид)", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-altawhid.pdf", sizeMb = 6),
        LibBook("tamimi_usul3", "Три основы и их доказательства", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/risala_ru-tsalatsatul_usul-2.0.pdf", sizeMb = 1),
        LibBook("tamimi_qawaid4", "Четыре правила", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-four-fundamentals.pdf", sizeMb = 1),
        LibBook("tamimi_sitta", "Шесть основ", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-2833547-six-fundamental-principles.pdf", sizeMb = 1),
        LibBook("tamimi_iman", "Основы веры", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-osol-aliman.pdf", sizeMb = 1),
        LibBook("tamimi_islam", "Достоинство ислама", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-2833553-fadl-al-islam-pp.pdf", sizeMb = 4),
        LibBook("tamimi_shurut", "Условия молитвы, её столпы и обязательные действия", "Мухаммад ибн ‘Абду-ль-Ваххаб ат-Тамими", "", IH + "single/ru-shurut.pdf", sizeMb = 1),
        LibBook("creed_books", "Три вопроса в могиле; Четыре правила; Деяния, выводящие из ислама", "Ибн ‘Абду-ль-Ваххаб (разъяснение Хейсама Сархана)", "", IH + "single/ru-creed-books.pdf", sizeMb = 6),
        LibBook("khudair_tawhid", "Толкование «Книги о единобожии»", "Абдуль-Карим аль-Худайр", "", IH + "single/ru-tafsir-kitab-attawhiid.pdf", sizeMb = 4),
        LibBook("uth_osnovy", "Объяснение основ веры", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-nubdhat-fi-aleaqidat-aliislamia.pdf", sizeMb = 1),
        LibBook("uth_lumah", "Комментарий к «Лум‘ат аль-И‘тикад»", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru_lumat.pdf", sizeMb = 2),
        LibBook("uth_ahl", "Убеждения приверженцев Сунны и общины", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-3aqidat-ahl-assuna-waljama3a-ppppp.pdf", sizeMb = 1),
        LibBook("uth_names", "Идеальные правила к прекрасным Именам и Атрибутам Аллаха", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru_idealnie_pravila_imen_i_kachestv_Allaha.pdf", sizeMb = 1),
        LibBook("uth_usul", "Основы религии", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-usoul.pdf", sizeMb = 1),
        LibBook("uth_bida", "Совершенство шариата и опасность нововведений", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-alibda3.pdf", sizeMb = 1),
        LibBook("uth_sunna", "Приверженность пророческой Сунне и её следствия", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-altamasuk-bisunah.pdf", sizeMb = 1),
        LibBook("uth_zad", "Запас призывающего к Аллаху", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-zad-alda3iah.pdf", sizeMb = 1),
        LibBook("uth_akhlaq", "Благородные нравы", "Мухаммад ибн Салих аль-‘Усеймин", "", IH + "single/ru-2837740-makarim-al-akhlaq-ibn-uthaimin.pdf", sizeMb = 1),
        LibBook("saadi_virtues", "Краткое разъяснение достоинств ислама", "Абдуррахман ас-Саади", "", IH + "single/ru_Mahasen_addeen_al_islami.pdf", sizeMb = 5),
        LibBook("saadi_means", "Полезные средства для счастливой жизни", "Абдуррахман ас-Саади", "", IH + "single/risala_ru-alwasail_almufidah-2.pdf", sizeMb = 2),
        LibBook("saadi_buhja", "Радость сердец благочестивых", "Абдуррахман ас-Саади", "", IH + "single/ru_buhjat_qlop_abrar.pdf", sizeMb = 2),
        LibBook("saadi_unity", "Побуждение к единству мусульман", "Абдуррахман ас-Саади", "", IH + "single/ru-wihdat-almuslimin.pdf", sizeMb = 12),
        LibBook("baz_aqida", "Правильные убеждения (‘акыда) и то, что им противоречит", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru-aqidah_sohihah.pdf", sizeMb = 7),
        LibBook("baz_lessons", "Важные уроки для всей уммы", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru-addurus_almuhimmah-2.1.pdf", sizeMb = 5),
        LibBook("baz_sihr", "Постановление шариата о колдовстве и предсказаниях", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru_hukmu_assihri.pdf", sizeMb = 1),
        LibBook("baz_dua", "Доказательства о тех, кто взывает к кому-то, кроме Аллаха", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru_iqamatul_barahin.pdf", sizeMb = 2),
        LibBook("baz_bida", "Предупреждение о новшествах (бид‘а)", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru_attahzir_min_albidaa.pdf", sizeMb = 2),
        LibBook("baz_imam", "Жизнь и призыв имама Мухаммада ибн ‘Абду-ль-Ваххаба", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/ru-alimam.pdf", sizeMb = 5),
        LibBook("baz_first", "Послание первое: защита таухида", "‘Абдуль-‘Азиз ибн Баз", "", IH + "single/risala_ru-hirasah_tauhid-4.pdf", sizeMb = 27),
        LibBook("fawzan_wasit", "Комментарии к «Акыде аль-Васатийе»", "Салих аль-Фаузан", "", IH + "single/ru_explain_akida_al_wasatiya_Fauzan.pdf", sizeMb = 1),
        LibBook("fawzan_sufism", "Истина суфизма", "Салих аль-Фаузан", "", IH + "single/ru_fact_of_sufism.pdf", sizeMb = 1),
        LibBook("taymiyya_wasit", "Акыда Васатия", "Ибн Таймийя", "", IH + "single/ru_alaqida_al_wasitiyah.pdf", sizeMb = 1),
        LibBook("taymiyya_worship", "Богопочитание Аллаха", "Ибн Таймийя", "", IH + "single/ru_worshiping.pdf", sizeMb = 1),
        LibBook("taymiyya_40", "Сорок хадисов имама Ибн Таймийи", "Ибн Таймийя", "", IH + "single/ru-40-taimiiah.pdf", sizeMb = 3),
        LibBook("ahmad_sunna", "Основы Сунны", "Ахмад ибн Ханбаль", "", IH + "single/ru_Osol_elsunna.pdf", sizeMb = 1),
        LibBook("qayyim_fawaid", "Фаваид. Полезные наставления", "Ибн аль-Каййим", "", IH + "single/ru_fawaid.pdf", sizeMb = 2),
        LibBook("qayyim_prayer", "Тайны молитвы", "Ибн аль-Каййим", "", IH + "single/ru_Asrar_Assalah.pdf", sizeMb = 1),
        LibBook("badr_tawhid", "Доказательства единобожия", "Абдурраззак аль-Бадр", "", IH + "single/ru_Indications_of_Tawheed.pdf", sizeMb = 1),
        LibBook("badr_kalima", "Слово единобожия «Ля иляха илля-Ллах»", "Абдурраззак аль-Бадр", "", IH + "single/ru_Kalima_AL_BADR_WORD_VERSION.pdf", sizeMb = 1),
        LibBook("albani_tawassul", "Тавассуль", "Мухаммад Насыруддин аль-Албани", "", IH + "single/ru_tawassul.pdf", sizeMb = 1),
        LibBook("albani_sunna", "Место Сунны в исламе", "Мухаммад Насыруддин аль-Албани", "", IH + "single/ru_status_of_the_sunnah_in_islaam.pdf", sizeMb = 1),
        LibBook("muslim_abr", "Сахих Муслим (сокращённый)", "Имам Муслим (аль-Мунзири)", "", IH + "single/ru_sahih_muslim.pdf", sizeMb = 8),
    )

    private fun dir(ctx: Context) = File(ctx.filesDir, "library").also { it.mkdirs() }
    fun pdfFile(ctx: Context, id: String) = File(dir(ctx), "$id.pdf")
    fun audioFile(ctx: Context, id: String) = File(dir(ctx), "$id.audio")
    private fun index(ctx: Context) = File(dir(ctx), "user.tsv")

    fun mine(ctx: Context): List<LibBook> = index(ctx).takeIf { it.exists() }?.readLines()?.mapNotNull { l ->
        val p = l.split('\t'); if (p.size < 4) return@mapNotNull null
        LibBook(p[0], p[1], "Мой файл", "", pdfUrl = if (p[2] == "1") "file" else null, audioUrl = if (p[3] == "1") "file" else null, mine = true)
    } ?: emptyList()

    fun all(ctx: Context): List<LibBook> = mine(ctx) + catalog

    fun addMine(ctx: Context, title: String, pdf: File?, audio: File?): String {
        val id = "my" + System.currentTimeMillis()
        pdf?.copyTo(pdfFile(ctx, id), true); audio?.copyTo(audioFile(ctx, id), true)
        index(ctx).appendText("$id\t${title.replace('\t', ' ').replace('\n', ' ')}\t${if (pdf != null) 1 else 0}\t${if (audio != null) 1 else 0}\n")
        return id
    }

    fun removeMine(ctx: Context, id: String) {
        pdfFile(ctx, id).delete(); audioFile(ctx, id).delete()
        index(ctx).takeIf { it.exists() }?.let { f -> f.writeText(f.readLines().filter { !it.startsWith("$id\t") }.joinToString("") { it + "\n" }) }
    }

    fun find(ctx: Context, id: String): LibBook? = all(ctx).firstOrNull { it.id == id }

    fun downloaded(ctx: Context, b: LibBook) = pdfFile(ctx, b.id).exists()
}
