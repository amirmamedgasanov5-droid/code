@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class)

package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import androidx.compose.ui.graphics.Color

import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text

// ====================================================================================================
// Reading with a mentor: word by word through short suras
// ====================================================================================================

private val mentorSuras = listOf(1) + (78..114).toList()

@Composable
fun MentorListScreen(c: AppContainer, nav: NavController) {
    LaunchedEffect(Unit) { LearnStore.init(c.appContext) }
    val done = LearnStore.count("m:")
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Чтение с наставником", onBack = { nav.popBackStack() }) }) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth >= 700.dp
            val header: @Composable ColumnScope.() -> Unit = {
                SCard {
                    Text("Коран учит вас слово за словом", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                    Spacer(Modifier.height(6.dp))
                    Text("Пройдено сур: $done из ${mentorSuras.size}", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(8.dp))
                    LinearProgressIndicator(progress = { done / mentorSuras.size.toFloat() }, Modifier.fillMaxWidth())
                    Spacer(Modifier.height(10.dp))
                    Text("Каждое слово — с произношением, переводом и озвучкой. В конце аята — целиком его перевод.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            val list: @Composable () -> Unit = {
                LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    item { SectionLabel("Аль-Фатиха") }
                    item { SuraRow(nav, 1) }
                    item { SectionLabel("Джуз Амма") }
                    items(mentorSuras.drop(1)) { SuraRow(nav, it) }
                }
            }
            if (wide) Row(Modifier.fillMaxSize()) { Column(Modifier.width(340.dp).padding(16.dp)) { header() }; Box(Modifier.weight(1f)) { list() } }
            else Column(Modifier.fillMaxSize()) { Column(Modifier.padding(16.dp)) { header() }; Box(Modifier.weight(1f)) { list() } }
        }
    }
}

@Composable
private fun SuraRow(nav: NavController, n: Int) {
    val info = Quran.sura(n)
    SCard(onClick = { nav.navigate("mentor/$n") }) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            NumberBadge(n)
            Column(Modifier.padding(start = 12.dp).weight(1f)) {
                Text(info.ruTranscription, fontWeight = FontWeight.SemiBold)
                Text("Аятов: ${info.ayahCount}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            if (LearnStore.has("m:$n")) Icon(Icons.Rounded.CheckCircle, null, tint = MaterialTheme.colorScheme.primary, modifier = Modifier.padding(end = 8.dp))
            Text(info.arabic, style = TextStyle(fontFamily = ArabicFont, fontSize = 22.sp, color = MaterialTheme.colorScheme.onSurface))
        }
    }
}

@Composable
fun MentorScreen(c: AppContainer, nav: NavController, sura: Int) {
    LaunchedEffect(Unit) { LearnStore.init(c.appContext) }
    val info = Quran.sura(sura)
    var aya by rememberSaveable(sura) { mutableIntStateOf(1) }
    var wi by rememberSaveable(sura) { mutableIntStateOf(0) }
    var whole by rememberSaveable(sura) { mutableStateOf(false) }
    val words = remember(sura, aya) { Quran.words(sura, aya, false) }
    val mean = remember(sura, aya) { Quran.wordMeanings(sura, aya) }
    val tr = remember(sura, aya) { Quran.wordTranslit(sura, aya) }
    DisposableEffect(Unit) { onDispose { WordAudio.stop() } }
    val big = TextStyle(fontFamily = ArabicFont, fontSize = (c.prefs.arabicSize + 14).sp, color = MaterialTheme.colorScheme.onSurface)
    fun nextWord() { if (wi < words.size - 1) wi++ else whole = true }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("${info.ruTranscription} · $aya/${info.ayahCount}", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            LinearProgressIndicator(progress = { ((aya - 1) + (if (whole) 1f else (wi + 1f) / words.size.coerceAtLeast(1))) / info.ayahCount }, Modifier.fillMaxWidth())
            CompositionLocalRtl {
                FlowRow(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                    words.forEachIndexed { i, w ->
                        val cur = i == wi && !whole
                        Surface(onClick = { wi = i; whole = false }, shape = RoundedCornerShape(14.dp), color = if (cur) MaterialTheme.colorScheme.primaryContainer else if (i < wi || whole) MaterialTheme.colorScheme.surfaceVariant else MaterialTheme.colorScheme.surface, tonalElevation = if (cur) 0.dp else 1.dp) {
                            Text(w, Modifier.padding(horizontal = 12.dp, vertical = 8.dp), style = big.copy(fontSize = (c.prefs.arabicSize + 2).sp))
                        }
                    }
                }
            }
            if (!whole) {
                val w = words.getOrNull(wi) ?: ""
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text("Слово ${wi + 1} из ${words.size}", Modifier.weight(1f), style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
                        IconButton({ WordAudio.play(sura, aya, wi + 1) }) { Icon(Icons.Rounded.VolumeUp, "Послушать слово") }
                    }
                    Text(w, Modifier.fillMaxWidth().padding(vertical = 8.dp), textAlign = TextAlign.Center, style = big.copy(fontSize = (c.prefs.arabicSize + 18).sp))
                    Text(tr.getOrNull(wi) ?: "", Modifier.fillMaxWidth(), textAlign = TextAlign.Center, style = MaterialTheme.typography.titleMedium, color = MaterialTheme.colorScheme.primary)
                    Text(mean.getOrNull(wi) ?: "", Modifier.fillMaxWidth().padding(top = 4.dp), textAlign = TextAlign.Center, style = MaterialTheme.typography.titleMedium)
                }
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedButton({ if (wi > 0) wi-- }, Modifier.weight(1f), enabled = wi > 0) { Text("Назад") }
                    Button({ nextWord() }, Modifier.weight(2f)) { Text(if (wi < words.size - 1) "Дальше" else "Весь аят") }
                }
            } else {
                SCard {
                    CompositionLocalRtl { Text(words.joinToString(" "), Modifier.fillMaxWidth(), style = big) }
                    Spacer(Modifier.height(8.dp))
                    Text(tr.joinToString(" "), style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.primary)
                    Spacer(Modifier.height(8.dp))
                    Text(RichText.plain(Quran.translated(c.prefs.mainTranslation, sura, aya)), style = MaterialTheme.typography.bodyLarge)
                    TextButton({ WordAudio.playAll(sura, aya, words.size) }) { Icon(Icons.Rounded.VolumeUp, null); Spacer(Modifier.width(6.dp)); Text("Прослушать по словам") }
                }
                Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedButton({ whole = false; wi = 0 }, Modifier.weight(1f)) { Text("Повторить") }
                    Button({
                        if (aya < info.ayahCount) { aya++; wi = 0; whole = false }
                        else { LearnStore.set("m:$sura", true); nav.popBackStack() }
                    }, Modifier.weight(2f)) { Text(if (aya < info.ayahCount) "Аят ${aya + 1}" else "Завершить суру") }
                }
            }
        }
    }
}

@Composable
private fun CompositionLocalRtl(content: @Composable () -> Unit) =
    CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl, content = content)

// ====================================================================================================
// Lessons (Quran teacher and Arabic grammar share the same lesson screen)
// ====================================================================================================

class Les(val id: String, val sec: String, val title: String, val sub: String, val body: String, val ex: List<Pair<String, String>> = emptyList(), val go: String? = null, val big: String? = null)

private fun les(id: String, sec: String, title: String, sub: String, body: String, vararg ex: Pair<String, String>, go: String? = null) = Les(id, sec, title, sub, body, ex.toList(), go)

private val ZW = "‍"
private val teacherLetters: List<Les> = letters.mapIndexed { i, l ->
    val forms = if (l.joins) listOf(l.ch to "отдельно", l.ch + ZW to "в начале", ZW + l.ch + ZW to "в середине", ZW + l.ch to "в конце")
    else listOf(l.ch to "отдельно", ZW + l.ch to "в конце (с предыдущей буквой)")
    Les("t:L${i + 1}", "Буквы", "Урок ${i + 1} · ${l.name}", l.sound,
        "Буква «${l.name}». Звучит как: ${l.sound}. ${if (l.joins) "Соединяется с соседними буквами с обеих сторон, поэтому у неё четыре формы." else "Соединяется только с предыдущей буквой (справа), поэтому следующая за ней буква пишется отдельно."}",
        forms, big = l.ch)
}

private val teacherRest: List<Les> = listOf(
    les("t:V1", "Долгие гласные", "Алиф: долгое «а»", "фатха + алиф", "Знак фатха над буквой даёт короткое «а». Если после неё стоит алиф без огласовки, звук тянется — получается долгое «аа».", "بَ" to "ба (коротко)", "بَا" to "баа (долго)", "تَا" to "таа", "ثَا" to "саа"),
    les("t:V2", "Долгие гласные", "Йа: долгое «и»", "кясра + йа", "Кясра под буквой — короткое «и». Если за ней идёт йа без огласовки, получается долгое «ии».", "بِ" to "би (коротко)", "بِي" to "бии (долго)", "تِي" to "тии", "ثِي" to "сии"),
    les("t:V3", "Долгие гласные", "Вав: долгое «у»", "дамма + вав", "Дамма над буквой — короткое «у». Вав без огласовки после неё тянет звук: долгое «уу».", "بُ" to "бу (коротко)", "بُو" to "буу (долго)", "تُو" to "туу", "ثُو" to "суу"),
    les("t:V4", "Долгие гласные", "Короткие и долгие", "разница в длительности", "Долгий гласный примерно вдвое длиннее короткого. От этого зависит смысл слова, поэтому в Коране длительность важна.", "كَتَبَ" to "катаба — он написал", "كَاتِب" to "катиб — пишущий", "نُور" to "нуур — свет", "سَمِيع" to "самиии‘ — Слышащий"),
    les("t:S1", "Знаки письма", "Сукун", "знак отсутствия гласной", "Маленький кружок над буквой — сукун. Он показывает, что после согласной нет гласного звука, и она сливается со следующей.", "مَنْ" to "ман", "هَلْ" to "халь", "قَدْ" to "кад", "يَوْم" to "йаум"),
    les("t:S2", "Знаки письма", "Шадда", "удвоение согласной", "Знак, похожий на маленькую букву «ш» над буквой, означает удвоение: согласная произносится дважды — сначала замыкает предыдущий слог, затем открывает следующий.", "رَبِّ" to "раббии — мой Господь", "ٱللَّه" to "Аллах (лям с шаддой)", "أَنَّ" to "анна — что"),
    les("t:S3", "Знаки письма", "Танвин: ан", "двойная фатха", "Две фатхи на конце слова — танвин «ан»: добавляется звук «н». Обычно пишется вместе с алифом.", "كِتَابًا" to "китааб-ан", "عَلِيمًا" to "‘алиим-ан — Знающий"),
    les("t:S4", "Знаки письма", "Танвин: ин", "двойная кясра", "Две кясры под буквой — танвин «ин».", "كِتَابٍ" to "китааб-ин", "رَحِيمٍ" to "рахиим-ин"),
    les("t:S5", "Знаки письма", "Танвин: ун", "двойная дамма", "Две даммы над буквой — танвин «ун».", "كِتَابٌ" to "китааб-ун", "غَفُورٌ" to "гафуур-ун — Прощающий"),
    les("t:S6", "Знаки письма", "Хамза", "гортанная смычка", "Хамза — резкая остановка звука в горле. Она пишется на алифе, вав, йа или отдельно на строке — в зависимости от соседних гласных.", "سَأَلَ" to "са’аля — он спросил", "مُؤْمِن" to "му’мин — верующий", "شَيْء" to "шай’ — вещь", "قُرْآن" to "кур’аан"),
    les("t:S7", "Знаки письма", "Та марбута", "круглая «та»", "Буква ة стоит на конце слов женского рода. При остановке читается как лёгкое «а» (без «т»), а в середине фразы — как «т».", "رَحْمَة" to "рахма(т)", "جَنَّة" to "джанна(т) — рай", "سُورَة" to "суура(т) — сура"),
    les("t:S8", "Знаки письма", "Алиф васль", "соединительный алиф", "Алиф с маленьким знаком над ним ٱ не произносится, если читается слитно с предыдущим словом. В начале речи он произносится с кратким гласным.", "ٱللَّه" to "Аллах", "ٱلْحَمْدُ" to "аль-хамд — хвала", "بِسْمِ ٱللَّهِ" to "би-смиллях (алиф не слышен)"),
    les("t:S9", "Знаки письма", "Малый алиф", "кинжальный алиф", "Маленькая чёрточка над буквой означает долгое «аа», хотя алиф не написан целиком. Так пишутся некоторые слова в мусхафе.", "ٱلرَّحْمَٰن" to "ар-Рахмаан", "ذَٰلِك" to "заалик — то", "هَٰذَا" to "хаазаа — этот"),
    les("t:R1", "Правила чтения", "Нун сакина и танвин", "четыре правила", "Когда после «н» с сукуном или танвина стоит определённая буква, чтение меняется. Всего четыре правила: изхар (чётко), идгам (слияние), икляб (замена на «м») и ихфа (скрытие).", "مَنْ آمَنَ" to "изхар — «н» чётко", "مِن وَلِيٍّ" to "идгам — слияние", "مِنْ بَعْدِ" to "икляб — «н» → «м»", "مِنْ قَبْلُ" to "ихфа — скрытое «н»"),
    les("t:R2", "Правила чтения", "Изхар", "ясное чтение", "Если после «н» сакина или танвина идёт одна из горловых букв — ء ه ع ح غ خ, «н» произносится чётко, без слияния.", "مَنْ آمَنَ" to "ман аамана", "مِنْ هَادٍ" to "мин хаад", "عَلِيمٌ حَكِيمٌ" to "‘алиимун хакиим"),
    les("t:R3", "Правила чтения", "Идгам", "слияние", "Если после «н» сакина или танвина идёт одна из букв ي ر م ل و ن, звук «н» сливается со следующей. С буквами ي ن م و слияние сопровождается носовым звуком (гунна); с ل и ر — без гунны.", "مِن وَلِيٍّ" to "ми-н-валиййин (с гунной)", "مِنْ رَبِّهِمْ" to "ми-р-раббихим (без гунны)", "غَفُورٌ رَحِيمٌ" to "гафуурур-рахиим"),
    les("t:R4", "Правила чтения", "Икляб", "замена", "Если после «н» сакина или танвина идёт буква «ба» (ب), «н» превращается в «м» и произносится с гунной, при этом губы смыкаются.", "مِنْ بَعْدِ" to "ми-м-ба‘ди", "سَمِيعٌ بَصِيرٌ" to "самии‘ум-басыыр"),
    les("t:R5", "Правила чтения", "Ихфа", "скрытие", "Перед остальными пятнадцатью буквами «н» не произносится ни чётко, ни слитно, а скрывается с носовым звуком — язык не касается нёба.", "مِنْ قَبْلُ" to "мин кабл (скрытое «н»)", "أَنتُمْ" to "антум", "كُنتُمْ" to "кунтум"),
    les("t:R6", "Правила чтения", "Мим сакина", "три правила", "Если после «м» с сукуном идёт «ми́м» — слияние (идгам). Если «ба» — скрытие с губной гунной (ихфа шафавий). Перед остальными буквами «м» произносится чётко (изхар).", "لَهُم مَّا" to "идгам: лаху-м-ма", "تَرْمِيهِم بِحِجَارَةٍ" to "ихфа шафавий", "هُمْ فِيهَا" to "изхар: хум фиха"),
    les("t:R7", "Правила чтения", "Калькаля", "отскок", "Пять букв — ق ط ب ج د — при сукуне произносятся с лёгким отскоком звука (калькаля). Он заметнее в конце слова при остановке.", "قَدْ" to "кад", "يَدْخُلُونَ" to "йадхулуун", "أَحَد" to "ахад (при остановке)"),
    les("t:R8", "Правила чтения", "«Лям» в слове Аллах", "тафхим и тарик", "После фатхи или даммы «лям» в слове «Аллах» читается полным, «тяжёлым» звуком (тафхим); после кясры — тонким (тарик).", "قَالَ ٱللَّهُ" to "калял-лаху (тяжёлый)", "بِسْمِ ٱللَّهِ" to "бисмил-лахи (тонкий)", "رَسُولُ ٱللَّهِ" to "расуулул-лахи"),
    les("t:R9", "Правила чтения", "Буква «ра»", "тяжёлая и тонкая", "«Ра» читается тяжело (тафхим), когда она с фатхой или даммой, и тонко (тарик), когда с кясрой.", "رَبِّ" to "раб (тяжёлое)", "رُوح" to "рух (тяжёлое)", "رِزْق" to "ризк (тонкое)"),
    les("t:R10", "Правила чтения", "Мадд", "протяжение", "Долгие гласные в зависимости от последующих знаков тянутся от двух до шести хараката (счётов). Обычный мадд — два хараката; если после долгой буквы стоит хамза или сукун, звук тянут дольше.", "قَالَ" to "каа-аля (2)", "جَاءَ" to "джаа’а (тянется дольше)", "ٱلضَّالِّين" to "ад-даал-лиин (тянется дольше)"),
) + listOf(1 to "Открывающая", 112 to "Очищение (аль-Ихлас)", 113 to "Рассвет (аль-Фаляк)", 114 to "Люди (ан-Нас)", 108 to "Изобилие (аль-Каусар)", 103 to "Предвечернее время (аль-Аср)", 110 to "Помощь (ан-Наср)", 109 to "Неверующие (аль-Кафирун)").mapIndexed { i, (n, name) ->
    Les("t:U$n", "Суры", "Сура «$name»", "${Quran.sura(n).ayahCount} аят(ов)", "Откройте суру в режиме «Чтение с наставником»: каждое слово с произношением, переводом и озвучкой, затем весь аят.", go = "mentor/$n")
}

val teacherAll: List<Les> = teacherLetters + teacherRest

val grammarAll: List<Les> get() = grammarBase + grammarMore
private val grammarBase: List<Les> = listOf(
    les("g:1", "Основы", "Три типа слов", "имя · глагол · частица", "В арабском языке все слова делятся на три типа: имя (исм) — предмет, человек, качество; глагол (фи‘ль) — действие, связанное со временем; частица (харф) — служебное слово, которое получает смысл только в предложении.", "كِتَاب" to "имя — книга", "كَتَبَ" to "глагол — он написал", "فِي" to "частица — в"),
    les("g:2", "Основы", "Мужской и женский род", "род и та марбута", "Имена бывают мужского и женского рода. Чаще всего женский род отмечен окончанием «та марбута» (ـة). Слова без этого признака обычно мужского рода, но есть и исключения (например, парные части тела).", "مُعَلِّم" to "учитель", "مُعَلِّمَة" to "учительница", "كَبِير" to "большой (м.)", "كَبِيرَة" to "большая (ж.)"),
    les("g:3", "Основы", "Число: ед., дв., мн.", "единственное · двойственное · множественное", "В арабском три числа: единственное, двойственное (два предмета) и множественное (три и более). Двойственное образуется окончанием «ани» (именительный) или «айни» (косвенные). Множественное бывает правильным (с окончаниями) и «ломаным» (меняется корневая форма слова).", "كِتَاب" to "одна книга", "كِتَابَانِ" to "две книги", "كُتُب" to "книги (ломаное мн.)"),
    les("g:4", "Основы", "Местоимения", "отдельные и слитные", "Отдельные местоимения стоят как самостоятельные слова. Слитные присоединяются к концу слова: к имени — «мой, твой, его», к глаголу — «меня, тебя, его», к предлогу — «у меня, для тебя».", "أَنَا" to "я", "أَنْتَ / أَنْتِ" to "ты (м. / ж.)", "هُوَ / هِيَ" to "он / она", "نَحْنُ" to "мы", "كِتَابِي" to "моя книга", "كِتَابُكَ" to "твоя книга", "كِتَابُهُ" to "его книга"),
    les("g:5", "Слова и словосочетания", "Артикль «аль»", "солнечные и лунные буквы", "Определённость выражается приставкой «аль» (ٱل). Перед «солнечными» буквами (ت ث د ذ ر ز س ش ص ض ط ظ ل ن) лям не произносится, а следующая буква удваивается. Перед «лунными» произносится как есть.", "ٱلْقَمَر" to "аль-камар — луна (лунная буква)", "ٱلشَّمْس" to "аш-шамс — солнце (солнечная буква)", "ٱلرَّحْمَن" to "ар-Рахман"),
    les("g:6", "Слова и словосочетания", "Указательные местоимения", "этот и тот", "«Этот» — هَذَا (м.), هَذِهِ (ж.); «тот» — ذَلِكَ (м.), تِلْكَ (ж.). Указательное стоит перед определением с артиклем или как подлежащее.", "هَذَا كِتَابٌ" to "это книга", "هَذِهِ مَدِينَةٌ" to "это город", "ذَلِكَ ٱلْكِتَابُ" to "та Книга"),
    les("g:7", "Слова и словосочетания", "Прилагательные", "согласование", "Прилагательное стоит после определяемого и согласуется с ним в роде, числе, падеже и определённости.", "رَجُلٌ كَبِيرٌ" to "большой мужчина", "مَدِينَةٌ كَبِيرَةٌ" to "большой город", "ٱلرَّجُلُ ٱلْكَبِيرُ" to "этот большой мужчина"),
    les("g:8", "Слова и словосочетания", "Идафа", "притяжательная конструкция", "Идафа — сочетание двух имён: первое (мудаф) не имеет артикля и танвина, второе (мудаф илейхи) стоит в родительном падеже. Так по-арабски выражается «чего-то кого-то».", "كِتَابُ ٱلطَّالِبِ" to "книга студента", "بَيْتُ ٱللَّهِ" to "Дом Аллаха", "رَبُّ ٱلْعَالَمِينَ" to "Господь миров"),
    les("g:9", "Предложение", "Именное предложение", "подлежащее + сказуемое", "Предложение, начинающееся с имени, называется именным. Подлежащее (мубтада) и сказуемое (хабар) стоят в именительном падеже. Глагола «есть» в настоящем времени нет.", "ٱللَّهُ رَبُّنَا" to "Аллах — наш Господь", "ٱلطَّالِبُ مُجْتَهِدٌ" to "студент усерден"),
    les("g:10", "Предложение", "Глагольное предложение", "глагол + деятель + дополнение", "Предложение, начинающееся с глагола, — глагольное. Порядок: глагол, затем деятель (фаиль, именительный падеж), затем дополнение (мафъуль, винительный падеж).", "كَتَبَ ٱلطَّالِبُ ٱلدَّرْسَ" to "студент написал урок", "قَرَأَ ٱلْقُرْآنَ" to "он прочитал Коран"),
    les("g:11", "Предложение", "Предлоги и родительный падеж", "маленькие слова", "После предлога имя ставится в родительный падеж (джарр). Основные предлоги: مِنْ «из», إِلَى «к», فِي «в», عَلَى «на», عَنْ «о, от», بِـ «с, посредством», لِـ «для, у».", "فِي ٱلْبَيْتِ" to "в доме", "مِنَ ٱلْمَسْجِدِ" to "из мечети", "إِلَى ٱللَّهِ" to "к Аллаху", "لِلَّهِ" to "Аллаху (принадлежит)"),
    les("g:12", "Предложение", "Вопросы", "хамза, халь и вопросительные слова", "Вопрос без вопросительного слова начинают частицами أَ или هَلْ. Вопросительные слова: مَنْ «кто», مَا «что», أَيْنَ «где», مَتَى «когда», كَيْفَ «как», لِمَاذَا «почему», كَمْ «сколько».", "هَلْ أَنْتَ طَالِبٌ؟" to "ты студент?", "أَيْنَ ٱلْمَسْجِدُ؟" to "где мечеть?", "مَنْ هَذَا؟" to "кто это?"),
    les("g:13", "Падежи (и‘раб)", "Падежные окончания", "рафъ · насб · джарр", "У имён три падежа: рафъ (именительный, дамма), насб (винительный, фатха) и джарр (родительный, кясра). Падеж определяется ролью слова в предложении.", "جَاءَ ٱلرَّجُلُ" to "пришёл мужчина (рафъ)", "رَأَيْتُ ٱلرَّجُلَ" to "я увидел мужчину (насб)", "مَرَرْتُ بِٱلرَّجُلِ" to "я прошёл мимо мужчины (джарр)"),
    les("g:14", "Падежи (и‘раб)", "Правильные мн. и двойственное", "окончания -уна/-ина, -ат", "Правильное мужское множественное: ـُونَ в рафъе, ـِينَ в насбе и джарре. Правильное женское множественное: ـَاتٌ. Двойственное: ـَانِ (рафъ), ـَيْنِ (насб, джарр).", "مُسْلِمُونَ" to "мусульмане (рафъ)", "مُسْلِمِينَ" to "мусульман (насб/джарр)", "مُسْلِمَاتٌ" to "мусульманки", "مُسْلِمَانِ" to "двое мусульман"),
    les("g:15", "Падежи (и‘раб)", "Инна и её сёстры", "ставят подлежащее в насб", "إِنَّ, أَنَّ, كَأَنَّ, لَكِنَّ, لَيْتَ, لَعَلَّ входят в именное предложение: подлежащее становится винительным (насб), а сказуемое остаётся в рафъе.", "إِنَّ ٱللَّهَ غَفُورٌ" to "поистине, Аллах — Прощающий", "لَعَلَّكُمْ تَتَّقُونَ" to "быть может, вы будете богобоязненны"),
    les("g:16", "Падежи (и‘раб)", "Кана и её сёстры", "сказуемое в насб", "كَانَ «был» и её сёстры входят в именное предложение так: подлежащее остаётся в рафъе, а сказуемое переходит в насб.", "كَانَ ٱللَّهُ غَفُورًا" to "Аллах был Прощающим", "كَانَ ٱلْجَوُّ بَارِدًا" to "погода была холодной"),
    les("g:17", "Глагол", "Прошедшее время", "аль-мади", "Прошедшее время изменяется окончаниями по лицу, числу и роду. Основа — форма «он сделал».", "كَتَبَ" to "он написал", "كَتَبَتْ" to "она написала", "كَتَبُوا" to "они написали", "كَتَبْتُ" to "я написал"),
    les("g:18", "Глагол", "Настоящее и будущее", "аль-мудари‘", "Настоящее образуется приставками (ي, ت, أ, ن). Будущее: приставка سَ или частица سَوْفَ перед формой настоящего времени.", "يَكْتُبُ" to "он пишет", "تَكْتُبُ" to "ты пишешь / она пишет", "أَكْتُبُ" to "я пишу", "سَيَكْتُبُ" to "он напишет"),
    les("g:19", "Глагол", "Повеление и запрет", "аль-амр и ан-нахи", "Повеление образуется от формы настоящего времени (без приставки), запрет — частицей لَا перед формой настоящего времени в усечённой форме.", "ٱكْتُبْ" to "пиши!", "لَا تَكْتُبْ" to "не пиши!", "ٱقْرَأْ" to "читай!"),
    les("g:20", "Глагол", "Отрицание", "ля, ма, лям, лян, лейса", "لَا — отрицание настоящего; مَا — прошедшего и настоящего; لَمْ + усечённая форма — отрицание прошедшего; لَنْ + винительная форма — отрицание будущего; لَيْسَ — «не является».", "لَمْ يَكْتُبْ" to "он не писал", "لَنْ يَكْتُبَ" to "он не напишет", "لَيْسَ هَذَا كِتَابًا" to "это не книга"),
    les("g:21", "Связь идей", "Относительные местоимения", "тот, который", "ٱلَّذِي (м.), ٱلَّتِي (ж.), ٱلَّذِينَ (мн. м.). Они согласуются с определяемым словом и вводят придаточное предложение.", "ٱلرَّجُلُ ٱلَّذِي جَاءَ" to "мужчина, который пришёл", "ٱلْمَرْأَةُ ٱلَّتِي جَاءَتْ" to "женщина, которая пришла"),
    les("g:22", "Связь идей", "Союзы", "и, потом, но", "وَ «и», فَ «и затем / и поэтому», ثُمَّ «потом», لَكِنْ «но», أَوْ «или», بَلْ «наоборот». Союзы ставят следующее слово в тот же падеж, что и предыдущее.", "ٱلصَّلَاةُ وَٱلزَّكَاةُ" to "молитва и закят", "جَاءَ ثُمَّ ذَهَبَ" to "пришёл, потом ушёл"),
    les("g:23", "Связь идей", "Условные предложения", "если… то…", "إِنْ «если», إِذَا «когда, если», لَوْ «если бы». После إِنْ глагол условия и ответа ставятся в усечённой форме.", "إِنْ تَجْتَهِدْ تَنْجَحْ" to "если будешь стараться — преуспеешь", "إِذَا جَاءَ نَصْرُ ٱللَّهِ" to "когда придёт помощь Аллаха"),
    les("g:24", "Связь идей", "Числительные с именами", "число и считаемое", "От 3 до 10 числительное стоит в обратном роде к считаемому, а считаемое — в родительном падеже множественного числа. С 11 до 99 считаемое — в единственном числе в винительном падеже.", "ثَلَاثَةُ كُتُبٍ" to "три книги", "أَحَدَ عَشَرَ كَوْكَبًا" to "одиннадцать звёзд", "عَشَرَةُ رِجَالٍ" to "десять мужчин"),
)

private fun List<Les>.firstUndone() = firstOrNull { !LearnStore.has(it.id) }

@Composable
fun LessonListScreen(c: AppContainer, nav: NavController, title: String, subtitle: String, route: String, all: List<Les>, grid: Boolean) {
    LaunchedEffect(Unit) { LearnStore.init(c.appContext) }
    val done = all.count { LearnStore.has(it.id) }
    val next = all.firstUndone() ?: all.first()
    val secs = all.groupBy { it.sec }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(title, onBack = { nav.popBackStack() }) }) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth >= 760.dp
            val left: @Composable ColumnScope.() -> Unit = {
                SCard {
                    Text(subtitle, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(8.dp))
                    Row { Text("Пройдено $done из ${all.size}", Modifier.weight(1f), fontWeight = FontWeight.SemiBold); Text("${done * 100 / all.size}%", color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.Bold) }
                    Spacer(Modifier.height(6.dp))
                    LinearProgressIndicator(progress = { done / all.size.toFloat() }, Modifier.fillMaxWidth())
                    if (!grid) Text("${done * 10} XP", Modifier.padding(top = 8.dp), style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
                    Spacer(Modifier.height(14.dp))
                    Button({ nav.navigate("$route/${next.id.replace(":", "_")}") }, Modifier.fillMaxWidth()) { Text(if (done == 0) "Начать · ${next.title}" else if (done == all.size) "Повторить · ${next.title}" else "Продолжить · ${next.title}") }
                }
            }
            val right: @Composable ColumnScope.() -> Unit = {
                secs.forEach { (sec, ls) ->
                    SectionLabel("$sec · ${ls.count { LearnStore.has(it.id) }}/${ls.size}")
                    if (grid && sec == "Буквы") {
                                FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            ls.forEach { l ->
                                val ok = LearnStore.has(l.id)
                                Box(Modifier.size(56.dp).clip(RoundedCornerShape(14.dp)).background(if (ok) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceVariant).clickable { nav.navigate("$route/${l.id.replace(":", "_")}") }, contentAlignment = Alignment.Center) {
                                    Text(l.big ?: "", style = TextStyle(fontFamily = ArabicFont, fontSize = 28.sp, color = MaterialTheme.colorScheme.onSurface))
                                }
                            }
                        }
                    } else ls.forEach { l ->
                        val ok = LearnStore.has(l.id)
                        SCard(onClick = { nav.navigate("$route/${l.id.replace(":", "_")}") }) {
                            Row(verticalAlignment = Alignment.CenterVertically) {
                                Box(Modifier.size(34.dp).clip(CircleShape).background(if (ok) MaterialTheme.colorScheme.primary else if (l === next) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceVariant), contentAlignment = Alignment.Center) {
                                    if (ok) Icon(Icons.Rounded.Check, null, tint = Color.White, modifier = Modifier.size(18.dp)) else Text("${all.indexOf(l) + 1}", fontSize = 12.sp)
                                }
                                Column(Modifier.padding(start = 12.dp).weight(1f)) {
                                    Text(l.title, fontWeight = FontWeight.SemiBold)
                                    Text(l.sub, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                                }
                                Icon(Icons.Rounded.ChevronRight, null, tint = MaterialTheme.colorScheme.onSurfaceVariant)
                            }
                        }
                        Spacer(Modifier.height(8.dp))
                    }
                    Spacer(Modifier.height(10.dp))
                }
                if (!grid) Text("Тексты уроков написаны для приложения и ещё должны быть проверены знающим арабский язык человеком.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            if (wide) Row(Modifier.fillMaxSize().padding(16.dp), horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                Column(Modifier.width(360.dp).verticalScroll(rememberScrollState()), content = left)
                Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), content = right)
            } else Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp)) { left(); Spacer(Modifier.height(14.dp)); right() }
        }
    }
}

@Composable
fun TeacherScreen(c: AppContainer, nav: NavController) =
    LessonListScreen(c, nav, "Учитель Корана", "От букв и огласовок до правил чтения и коротких сур", "teacher", teacherAll, true)

@Composable
fun GrammarScreen(c: AppContainer, nav: NavController) =
    LessonListScreen(c, nav, "Арабская грамматика", "${grammarAll.size} уроков: от основ до форм глагола и синтаксиса", "grammar", grammarAll, false)

@Composable
fun LessonScreen(c: AppContainer, nav: NavController, route: String, all: List<Les>, rawId: String) {
    LaunchedEffect(Unit) { LearnStore.init(c.appContext) }
    val id = rawId.replace("_", ":")
    val l = all.firstOrNull { it.id == id } ?: return
    val i = all.indexOf(l)
    val ok = LearnStore.has(l.id)
    val ar = TextStyle(fontFamily = ArabicFont, color = MaterialTheme.colorScheme.onSurface)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(l.title, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            LinearProgressIndicator(progress = { (i + 1) / all.size.toFloat() }, Modifier.fillMaxWidth())
            if (l.big != null) Text(l.big, Modifier.fillMaxWidth(), textAlign = TextAlign.Center, style = ar.copy(fontSize = 96.sp))
            SCard { Text(l.body, style = MaterialTheme.typography.bodyLarge) }
            if (l.ex.isNotEmpty()) {
                SectionLabel(if (l.big != null) "Формы буквы" else "Примеры")
                l.ex.forEach { (a, t) ->
                    SCard {
                        Row(verticalAlignment = Alignment.CenterVertically) {
                            Text(t, Modifier.weight(1f), style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                            CompositionLocalRtl { Text(a, style = ar.copy(fontSize = 34.sp)) }
                        }
                    }
                }
            }
            l.go?.let { g -> FilledTonalButton({ nav.navigate(g) }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.PlayArrow, null); Spacer(Modifier.width(8.dp)); Text("Открыть суру по словам") } }
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                OutlinedButton({ nav.popBackStack() }, Modifier.weight(1f)) { Text("К списку") }
                Button({
                    LearnStore.set(l.id, true)
                    val nx = all.getOrNull(i + 1)
                    if (nx != null) nav.navigate("$route/${nx.id.replace(":", "_")}") { popUpTo("$route/$rawId") { inclusive = true } } else nav.popBackStack()
                }, Modifier.weight(2f)) { Text(if (ok) "Дальше" else if (i == all.size - 1) "Завершить" else "Пройдено · дальше") }
            }
        }
    }
}
