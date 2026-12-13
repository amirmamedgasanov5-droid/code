package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import app.sakina.reader.ui.Text

import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.clickable
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*

private class Q(val text: String, val arabic: String?, val options: List<String>, val answer: Int, val note: String = "")

private val quizCats = listOf("Все темы", "Имена Аллаха", "Коран", "Пророки", "Вера и поклонение", "Жизнь Пророка ﷺ", "Хадисы", "Календарь")

// category|question|correct|wrong|wrong|wrong|note
private const val BANK = """
3|Кто был первым пророком?|Адам|Нух|Ибрахим|Идрис|
3|Какие двое пророков построили Каабу?|Ибрахим и Исмаил|Нух и Худ|Муса и Харун|Адам и Шис|
3|Какого пророка проглотил кит (большая рыба)?|Юнус|Айюб|Яхья|Лут|
3|Какому пророку был ниспослан Таурат?|Муса|Иса|Давуд|Ибрахим|
3|Какому пророку был дарован Забур?|Давуд|Муса|Иса|Сулейман|
3|Какому пророку был ниспослан Инджиль?|Иса|Муса|Давуд|Юсуф|
3|Какой пророк известен великим терпением в болезни?|Айюб|Нух|Лут|Закария|
3|Кому из пророков Аллах подчинил ветер и джиннов?|Сулейман|Давуд|Иса|Харун|
3|Кого Аллах избрал «другом» (халилуллах)?|Ибрахим|Муса|Нух|Адам|
3|С каким пророком Аллах разговаривал напрямую?|Муса|Иса|Йусуф|Худ|Его называют «Калимуллах».
3|К какому народу был послан пророк Салих?|Самуд|‘Ад|Мадйан|Народ Лута|У народа Самуд была верблюдица Салиха.
3|К какому народу был послан пророк Худ?|‘Ад|Самуд|Мадйан|Народ Нуха|
3|К какому народу был послан пророк Шу‘айб?|Мадйан|Самуд|‘Ад|Египтяне|
3|Какой пророк построил ковчег?|Нух|Ибрахим|Йунус|Харун|
3|Какой пророк родился без отца?|Иса|Йахья|Муса|Исхак|
3|Как звали мать пророка Исы?|Марьям|Асия|Хаджар|Сарра|Единственная женщина, названная в Коране по имени.
3|Какого пророка бросили в колодец братья?|Йусуф|Исмаил|Йунус|Йакуб|
3|Как звали отца пророка Йусуфа?|Йакуб|Исхак|Ибрахим|Давуд|
3|Как звали брата пророка Мусы, который тоже стал пророком?|Харун|Хызр|Зуль-Кифль|Ильяс|
3|Сколько пророков названо в Коране по имени?|25|12|40|99|
3|Как звали сына пророка Закарии?|Йахья|Исмаил|Исхак|Сулейман|
3|Кому из пророков Аллах не дал умереть, а вознёс к Себе (по Корану)?|Иса|Муса|Йунус|Харун|
4|Сколько столпов у ислама?|5|4|6|7|Свидетельство веры, молитва, закят, пост, хадж.
4|Какой первый столп ислама?|Свидетельство веры (шахада)|Молитва|Пост|Хадж|
4|Сколько обязательных молитв в сутки?|5|3|4|6|
4|Сколько рак‘атов в обязательной молитве Фаджр?|2|3|4|1|
4|Сколько рак‘атов в обязательной молитве Магриб?|3|2|4|5|
4|Сколько рак‘атов в обязательной молитве Иша?|4|2|3|5|
4|В каком месяце мусульмане держат обязательный пост?|Рамадан|Шаабан|Мухаррам|Раджаб|
4|Какую долю накоплений составляет закят?|2,5 %|10 %|5 %|20 %|С накоплений, достигших нисаба и пролежавших год.
4|Сколько столпов веры (иман)?|6|5|4|7|
4|Сколько сур в Коране?|114|110|120|99|
4|Сколько джузов (частей) в Коране?|30|40|25|60|
4|Какая сура самая длинная?|Аль-Бакара|Аль-Имран|Ан-Ниса|Аль-Кахф|
4|Какая сура самая короткая?|Аль-Каусар|Аль-Ихлас|Аль-‘Аср|Ан-Наср|
4|Какая сура не начинается с басмалы?|Ат-Тауба|Аль-Анфаль|Аль-Фатиха|Йунус|
4|Какая сура равна по достоинству трети Корана?|Аль-Ихлас|Аль-Фатиха|Ан-Нас|Йа Син|
4|В какой суре находится Аят аль-Курси?|Аль-Бакара|Аль-Имран|Ан-Нур|Йа Син|2:255.
4|Какую суру желательно читать в пятницу?|Аль-Кахф|Ар-Рахман|Аль-Мульк|Йа Син|
4|Какие слова произносят в начале омовения?|Бисмиллях|Альхамдулиллях|Субханаллах|Аллаху акбар|
4|Что означает «Альхамдулиллях»?|Хвала Аллаху|Во имя Аллаха|Пречист Аллах|Аллах велик|
4|Что означает «Субханаллах»?|Пречист Аллах|Хвала Аллаху|Нет бога, кроме Аллаха|Прости меня, Аллах|
4|Что означает «Аллаху акбар»?|Аллах велик|Хвала Аллаху|Во имя Аллаха|Аллах знает лучше|
4|Сколько раз совершают обход вокруг Каабы (таваф)?|7|3|5|9|
4|Между какими холмами совершают са‘й?|Сафа и Марва|Хира и Савр|Ухуд и Арафат|Мина и Муздалифа|
4|Из чего созданы ангелы?|Из света|Из огня|Из глины|Из воды|
4|Из чего созданы джинны?|Из бездымного огня|Из света|Из глины|Из воды|
4|Какой ангел приносил откровение пророкам?|Джибриль|Микаиль|Исрафил|Малик|
4|Какой ангел дунет в Рог?|Исрафил|Джибриль|Микаиль|Ридван|
4|Сколько земных поклонов (суджудов) в одном рак‘ате?|2|1|3|4|
4|В какую сторону обращаются при молитве?|К Каабе в Мекке|К Масджид аль-Акса|К Медине|На восток|
4|Какую ночь Аллах назвал лучшей, чем тысяча месяцев?|Ночь могущества|Ночь Арафы|Ночь Мирадж|Ночь Рамадана|
4|Какие слова первыми ниспосланы пророку ﷺ?|«Читай!»|«О, облачившийся!»|«Скажи: Он — Аллах Единый»|«Во имя Аллаха»|Сура аль-‘Алак.
5|В каком городе родился пророк Мухаммад ﷺ?|Мекка|Медина|Таиф|Иерусалим|
5|Как звали мать пророка ﷺ?|Амина|Хадиджа|Фатима|Халима|
5|Как звали отца пророка ﷺ?|‘Абдуллах|Абу Талиб|‘Абдуль-Мутталиб|Хамза|
5|Как звали первую жену пророка ﷺ?|Хадиджа|‘Аиша|Хафса|Умм Салама|
5|В какой пещере пророк ﷺ получил первое откровение?|Хира|Савр|Ухуд|Ар-Рахма|
5|Сколько лет было пророку ﷺ, когда ему было ниспослано первое откровение?|40|25|30|63|
5|Кто из взрослых мужчин первым принял ислам?|Абу Бакр|‘Умар|‘Усман|Хамза|
5|В какой город совершил переселение (хиджру) пророк ﷺ?|Медина|Таиф|Эфиопия|Иерусалим|Прежнее название — Ясриб.
5|Кто сопровождал пророка ﷺ в хиджре?|Абу Бакр|‘Али|‘Умар|Билял|
5|Какая первая мечеть была построена в Медине ещё до приезда в город?|Куба|Масджид ан-Набави|Аль-Акса|Масджид аль-Харам|
5|Как называется первая великая битва мусульман с курайшитами?|Бадр|Ухуд|Хандак|Хунайн|2 г.х., у колодцев Бадра.
5|Как называется битва, в которой был выкопан ров?|Хандак|Ухуд|Бадр|Табук|
5|Как называется договор, заключённый между мусульманами и курайшитами в 6 г.х.?|Худайбийский|Акабский|Мединский|Хунайнский|
5|Кто был первым муэдзином в исламе?|Билял|‘Умар|Абу Бакр|Саад|
5|Как называли пророка ﷺ до пророчества за его честность?|Аль-Амин|Ас-Садик|Аль-Фарук|Аль-Хашими|Верный.
5|Как звали дочь пророка ﷺ, жену ‘Али?|Фатима|Зайнаб|Умм Кульсум|Рукайя|
5|Кто четвёртый из праведных халифов?|‘Али|‘Умар|‘Усман|Абу Бакр|
5|Кто второй из праведных халифов?|‘Умар|‘Али|‘Усман|Абу Бакр|
5|Сколько лет было пророку ﷺ на момент смерти?|63|40|53|70|
5|Как называется ночное путешествие из Мекки в Иерусалим и вознесение на небеса?|Исра и Ми‘радж|Хиджра|Бай‘ат|Фатх|
7|С какого события ведётся летосчисление по хиджре?|Переселение в Медину|Рождение пророка ﷺ|Первое откровение|Завоевание Мекки|
7|Сколько месяцев в году по хиджре?|12|10|13|11|
7|Как называется первый месяц хиджры?|Мухаррам|Рамадан|Рабиу аль-авваль|Раджаб|
7|Какой из этих месяцев — запретный?|Раджаб|Шаабан|Сафар|Рамадан|Запретные месяцы: Зуль-када, Зуль-хиджа, Мухаррам и Раджаб.
7|Какого числа Мухаррама Ашура?|10-го|1-го|15-го|27-го|
7|Какие числа каждого месяца называют «белыми днями»?|13, 14 и 15|1, 2 и 3|7, 8 и 9|27, 28 и 29|
7|Какого числа Зуль-хиджи — День Арафа?|9-го|1-го|10-го|13-го|
7|Какого числа Зуль-хиджи празднуют Ид аль-Адха?|10-го|9-го|8-го|12-го|
7|Сколько дней поста шавваля желательно добавить после Рамадана?|6|3|10|30|
7|В какие дни недели Пророк ﷺ особенно часто постился?|В понедельник и четверг|Во вторник и пятницу|В среду и субботу|В пятницу и воскресенье|
7|В какие ночи ищут Ночь могущества?|В нечётные ночи последней декады Рамадана|В первые ночи Рамадана|В ночь на 15 Шаабана|В ночь Арафы|
7|В какие праздничные дни пост запрещён?|Ид аль-Фитр и Ид аль-Адха|Ашура и Арафа|Понедельник и четверг|Белые дни|
"""

private fun parseBank(): List<Pair<Int, Q>> = BANK.lineSequence().map { it.trim() }.filter { it.isNotEmpty() }.mapNotNull { line ->
    val p = line.split('|')
    if (p.size < 6) return@mapNotNull null
    val opts = listOf(p[2], p[3], p[4], p[5]).shuffled()
    p[0].toInt() to Q(p[1], null, opts, opts.indexOf(p[2]), p.getOrElse(6) { "" })
}.toList()

private fun suraLabel(n: Int) = Quran.sura(n).let { "${it.transcription} (${it.meaning})" }

private fun buildQuiz(c: AppContainer, cat: Int, total: Int): List<Q> {
    val rnd = kotlin.random.Random(System.nanoTime())
    val pool = ArrayList<Q>()
    fun names() {
        repeat(total) {
            val q = Content.names.random(rnd)
            val opts = (Content.names.filter { it.index != q.index }.shuffled(rnd).take(3) + q).shuffled(rnd)
            pool += Q("Как переводится это имя Аллаха?", q.arabic, opts.map { it.meaning }, opts.indexOf(q), q.translit)
        }
    }
    fun quran() {
        repeat(total) {
            val kind = rnd.nextInt(5)
            val s = rnd.nextInt(1, 115)
            val info = Quran.sura(s)
            val others = (1..114).filter { it != s }.shuffled(rnd)
            when (kind) {
                0 -> {
                    var tries = 0
                    while (tries++ < 40) {
                        val a = rnd.nextInt(1, info.ayahCount + 1)
                        val t = RichText.plain(Quran.translated(c.prefs.mainTranslation, s, a)).trim()
                        if (t.length in 45..220) {
                            val opts = (others.take(3) + s).shuffled(rnd)
                            pool += Q("В какой суре этот аят?\\n\\n«$t»", null, opts.map { suraLabel(it) }, opts.indexOf(s), "Сура ${suraLabel(s)}, аят $a")
                            break
                        }
                    }
                }
                1 -> {
                    val correct = info.ayahCount
                    val wrong = linkedSetOf<Int>()
                    while (wrong.size < 3) { val w = (correct + rnd.nextInt(-12, 13)).coerceAtLeast(3); if (w != correct) wrong += w }
                    val opts = (wrong.toList() + correct).shuffled(rnd)
                    pool += Q("Сколько аятов в суре «${info.transcription}»?", null, opts.map { "$it" }, opts.indexOf(correct))
                }
                2 -> pool += Q("Сура «${info.transcription}» мекканская или мединская?", null, listOf("Мекканская", "Мединская"), if (info.meccan) 0 else 1)
                3 -> {
                    val opts = (others.take(3) + s).shuffled(rnd)
                    pool += Q("Как называется сура №$s?", null, opts.map { suraLabel(it) }, opts.indexOf(s))
                }
                else -> {
                    val opts = (others.take(3) + s).shuffled(rnd)
                    pool += Q("Какая сура называется «${info.meaning}»?", null, opts.map { Quran.sura(it).transcription }, opts.indexOf(s), "Сура №$s")
                }
            }
        }
    }
    fun hadith() {
        val hs = Content.hadiths
        repeat(total) {
            val h = hs.random(rnd)
            val body = RichText.plain(h.text).trim()
            if (body.length < 40) return@repeat
            val title = { x: Hadith -> RichText.plain(x.title).substringAfter(". ").trim() }
            val opts = (hs.filter { it.index != h.index }.shuffled(rnd).take(3) + h).shuffled(rnd)
            val shown = if (body.length > 260) body.take(250).substringBeforeLast(' ') + "…" else body
            pool += Q("О каком хадисе из сорока ан-Навави этот текст?\\n\\n$shown", null, opts.map { title(it) }, opts.indexOf(h), "Хадис №${h.index}")
        }
    }
    val bank = parseBank()
    when (cat) {
        0 -> { names(); quran(); hadith(); bank.forEach { pool += it.second } }
        1 -> names()
        2 -> quran()
        6 -> hadith()
        else -> bank.filter { it.first == cat }.forEach { pool += it.second }
    }
    return pool.shuffled(rnd).take(total).map { Q(it.text.replace("\\n", "\n"), it.arabic, it.options, it.answer, it.note) }
}

@Composable
fun QuizScreen(c: AppContainer, nav: NavController) {
    var total by rememberSaveable { mutableIntStateOf(10) }
    var cat by rememberSaveable { mutableIntStateOf(0) }
    var started by remember { mutableStateOf(false) }
    var run by remember { mutableIntStateOf(0) }
    var round by remember { mutableIntStateOf(0) }
    var score by remember { mutableIntStateOf(0) }
    var picked by remember { mutableStateOf<Int?>(null) }
    val link = MaterialTheme.colorScheme.primary
    val questions = remember(run) { if (started) buildQuiz(c, cat, total) else emptyList() }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Викторина", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            when {
                !started -> {
                    SCard {
                        Text("Выберите тему", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        Row(Modifier.horizontalScroll(rememberScrollState()).padding(vertical = 8.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                            quizCats.forEachIndexed { i, n -> Pill(n, cat == i) { cat = i } }
                        }
                        Text("Вопросов: $total", fontWeight = FontWeight.SemiBold)
                        Slider(total.toFloat(), { total = it.toInt() }, valueRange = 5f..50f, steps = 8)
                        Button({ started = true; run++; round = 0; score = 0; picked = null }, Modifier.fillMaxWidth().height(52.dp)) { Text("Начать") }
                    }
                }
                questions.isEmpty() -> SCard { Text("Не удалось составить вопросы. Выберите другую тему."); Button({ started = false }) { Text("Назад") } }
                round >= questions.size -> {
                    SCard {
                        Text("Готово!", style = MaterialTheme.typography.headlineSmall)
                        Text("Верно: $score из ${questions.size}", style = MaterialTheme.typography.titleLarge, color = link)
                        Spacer(Modifier.height(12.dp))
                        Button({ run++; round = 0; score = 0; picked = null }, Modifier.fillMaxWidth()) { Text("Ещё раз") }
                        OutlinedButton({ started = false }, Modifier.fillMaxWidth()) { Text("Выбрать другую тему") }
                    }
                }
                else -> {
                    val q = questions[round]
                    Text("Вопрос ${round + 1} из ${questions.size}  ·  ${quizCats[cat]}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    LinearProgressIndicator(progress = { (round + 1f) / questions.size }, Modifier.fillMaxWidth())
                    SCard {
                        if (q.arabic != null) Text(q.arabic, Modifier.fillMaxWidth(), fontFamily = ArabicFont, fontSize = 52.sp, color = link, textAlign = TextAlign.Center)
                        Text(q.text, Modifier.fillMaxWidth(), style = MaterialTheme.typography.titleMedium, textAlign = if (q.arabic != null) TextAlign.Center else TextAlign.Start)
                    }
                    q.options.forEachIndexed { i, o ->
                        val chosen = picked
                        val container = when {
                            chosen == null -> MaterialTheme.colorScheme.surface
                            i == q.answer -> MaterialTheme.colorScheme.primaryContainer
                            chosen == i -> MaterialTheme.colorScheme.errorContainer
                            else -> MaterialTheme.colorScheme.surface
                        }
                        Card(
                            Modifier.fillMaxWidth().clickable(enabled = chosen == null) { picked = i; if (i == q.answer) score++ },
                            colors = CardDefaults.cardColors(containerColor = container),
                            border = BorderStroke(1.dp, MaterialTheme.colorScheme.outline),
                        ) { Text(o, Modifier.padding(16.dp), fontWeight = FontWeight.Medium) }
                    }
                    if (picked != null) {
                        if (q.note.isNotBlank()) Text(q.note, style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        Button({ picked = null; round++ }, Modifier.fillMaxWidth().height(52.dp)) { Text(if (round + 1 >= questions.size) "Итог" else "Дальше") }
                    }
                }
            }
        }
    }
}
