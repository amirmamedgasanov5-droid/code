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
        LibBook("tawhid_hashimi", "Единобожие. Учебное пособие", "‘Абд аль-Мун‘им аль-Хашими", "Подробное пособие по таухиду издательства «Умма» с вопросами и заданиями. 512 страниц.", "https://archive.org/download/Tawheed-IslamicRussianBook-Alhamdulillah-library.blogspot.in.pdf/Tawheed-IslamicRussianBook-Alhamdulillah-library.blogspot.in.pdf", audioUrl = tauhidParts.first(), audioParts = tauhidParts, sizeMb = 3),
        LibBook("tauhid_fiqh", "Ат-Таухид и фикх", "Учебное пособие для школьников", "Основы единобожия и фикха: короткие темы, понятным языком, с вопросами для повторения.", IH + "chain/Educational_curriculum/ru_01_altawhid_walfiqh.pdf", sizeMb = 1),
        LibBook("nawawi40", "Сорок хадисов имама ан-Навави", "Ан-Навави (перевод А. Ниршаи)", "Знаменитый сборник сорока хадисов с дополнением до пятидесяти.", IH + "single/ru-40-nawawee.pdf", sizeMb = 1),
        LibBook("riyad1", "Сады праведных, часть 1", "Абу Закария ан-Навави", "Классический сборник хадисов о нравственности, поклонении и благих деяниях.", IH + "parts/Ryad_AlSaliheen/ru_ryad_01.pdf", sizeMb = 2),
        LibBook("kuliev", "Смысловой перевод Корана", "Эльмир Кулиев", "Смысловой перевод Священного Корана на русский язык без комментариев.", IH + "single/ru_Quran_Kuliev_no_comments.pdf", sizeMb = 3),
        LibBook("sira", "Краткое жизнеописание Пророка ﷺ", "Хейсам Сархан", "Кратко о жизни Пророка Мухаммада ﷺ и его достоинствах.", IH + "single/ru-siraa.pdf", sizeMb = 6),
        LibBook("understanding", "Понимание ислама", "Сборник", "Введение в ислам для тех, кто хочет разобраться в основах религии.", IH + "single/ru_understanding_Islam.pdf", sizeMb = 4),
        LibBook("deen_kamil", "Совершенная религия ислам", "Мухаммад Амин аш-Шанкити", "О полноте и совершенстве религии ислам.", IH + "single/ru_alIslam_deen_kamil.pdf", sizeMb = 5),
        LibBook("faith", "Упрощённое вероубеждение", "Ахмад Абдурахман Кады", "Основы веры, взятые из Корана и Сунны, простым языком.", IH + "single/ru-faith-book.pdf", sizeMb = 7),
        LibBook("invocations", "Молитвы из Корана и Сунны", "Саид ибн Али ибн Вахб", "Сборник мольб и слов поминания из Корана и достоверной Сунны.", IH + "single/ru-fortress-invocations-book.pdf", sizeMb = 13),
        LibBook("quran_adel", "Коран: перевод смысла и краткое толкование", "Абу Адель (Абу Мухаммад Булгарий)", "Перевод смыслов Корана с кратким толкованием.", IH + "single/ru_Quran_Abu_Adel_na_russkom.pdf", sizeMb = 44),
        LibBook("prayer_prophet", "Как совершал молитву пророк ﷺ", "Абдульазиз ибн Баз", "Описание молитвы Пророка ﷺ по достоверным хадисам.", IH + "single/ru_the_description_of_the_prophet_prayer3.pdf", sizeMb = 84),
        LibBook("last_tenth", "Толкование трёх последних джузов Корана", "Группа учёных", "Тафсир трёх последних частей Корана и важные вопросы для мусульманина: таджвид, вероубеждение, очищение, молитва, закят, хадж, мольбы.", IH + "single/ru_Explanation_of_the_Last_Tenth_of_the_Quran.pdf", sizeMb = 179),
        LibBook("lets_learn", "Давайте обучаться вместе", "Сборник", "Учебное пособие по основам ислама.", IH + "single/ru-lets-learn.pdf", sizeMb = 25),
        LibBook("brief_islam", "Ислам: коротко на основе Корана и Сунны", "Rowad Translation Center", "Краткий обзор веры, поклонения и нравов в исламе.", IH + "single/ru-rus-nub-mug-3an-alis-musht-sgfhsth-vwqdvb-okjuu095678-p.pdf", sizeMb = 23),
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
