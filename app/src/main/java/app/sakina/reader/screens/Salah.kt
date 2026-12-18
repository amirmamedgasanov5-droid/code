@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class, androidx.compose.material3.ExperimentalMaterial3Api::class)

package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import androidx.compose.animation.core.Animatable
import androidx.compose.animation.core.tween
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.automirrored.rounded.ArrowForward
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.DrawScope
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text

// =====================================================================================================
// Data (Hanafi school; other schools differ in some details)
// =====================================================================================================

private class Part(val rak: Int, val kind: String, val note: String = "")
private class Prayer(val id: String, val name: String, val ar: String, val time: String, val loud: String, val parts: List<Part>, val note: String = "") {
    val total get() = parts.sumOf { it.rak }
}

private val SUNNA = "Сунна муаккада"; private val SUNNA2 = "Сунна"; private val FARD = "Фард"; private val WAJIB = "Ваджиб"; private val NAFL = "Нафль"

private val prayers = listOf(
    Prayer("fajr", "Фаджр", "الفجر", "От истинного рассвета и до восхода солнца.", "Вслух: Фатиха и сура читаются вслух в обоих ракаатах фарда (для имама).", listOf(Part(2, SUNNA, "Особо подчёркнутая сунна: не оставляется даже при нехватке времени. Читается про себя."), Part(2, FARD, "Фатиха и сура — вслух (имам)."))),
    Prayer("zuhr", "Зухр", "الظهر", "С момента, когда солнце прошло зенит, и до начала времени Асра.", "Про себя: чтение в фарде не произносится вслух.", listOf(Part(4, SUNNA, "Перед фардом."), Part(4, FARD), Part(2, SUNNA, "После фарда."), Part(2, NAFL, "По желанию."))),
    Prayer("asr", "Аср", "العصر", "От начала времени Асра и до захода солнца.", "Про себя.", listOf(Part(4, SUNNA2, "Желательная сунна (гайр муаккада)."), Part(4, FARD))),
    Prayer("maghrib", "Магриб", "المغرب", "От захода солнца и до исчезновения вечерней зари.", "Вслух в первых двух ракаатах, про себя в третьем.", listOf(Part(3, FARD, "Три ракаата: сидение с ташаххудом после второго и после третьего."), Part(2, SUNNA, "После фарда."), Part(2, NAFL, "По желанию."))),
    Prayer("isha", "Иша", "العشاء", "От исчезновения вечерней зари и до истинного рассвета (лучше — до середины ночи).", "Вслух в первых двух ракаатах, про себя в остальных.", listOf(Part(4, SUNNA2, "Желательная сунна."), Part(4, FARD), Part(2, SUNNA, "После фарда."), Part(3, WAJIB, "Витр."), Part(2, NAFL, "По желанию."))),
    Prayer("jumua", "Джума", "الجمعة", "Время Зухра по пятницам; совершается только с джамаатом, после хутбы.", "Вслух.", listOf(Part(4, SUNNA, "До хутбы."), Part(2, FARD, "После хутбы, вслух."), Part(4, SUNNA, "После фарда."), Part(2, SUNNA, "После четырёх ракаатов.")), "Между сунной и фардом звучит хутба. Тот, у кого нет условий для Джумы, совершает обычный Зухр."),
    Prayer("eid", "Праздничный намаз", "العيد", "От поднятия солнца на высоту копья и до зенита, в первый день праздника.", "Вслух.", listOf(Part(2, WAJIB, "Без азана и икамата; затем две хутбы.")), "В каждом ракаате, по ханафитскому мазхабу, произносятся по три дополнительных такбира: в первом — после «Саны», во втором — перед поясным поклоном; при каждом такбире руки поднимаются."),
    Prayer("witr", "Витр", "الوتر", "После Иши и до истинного рассвета.", "Фатиха и сура — в каждом ракаате; в третьем после суры поднимают руки с такбиром и читают дуа «кунут».", listOf(Part(3, WAJIB, "Три ракаата с одним саляймом; ташаххуд — только после третьего.")), "В третьем ракаате после суры скажите «Аллаху акбар», поднимите руки до ушей, сложите их снова и прочтите кунут; затем поясной поклон."),
)

private class Nafl(val title: String, val sub: String, val body: String)
private val naflList = listOf(
    Nafl("Тахаджжуд", "Ночное бдение", "Ночной добровольный намаз после сна, лучшее время — последняя треть ночи. Обычно 2–12 ракаатов по два с салямом."),
    Nafl("Духа / Ишрак", "Предполуденный", "Совершается после того, как солнце поднялось на высоту копья, и до полуденного зенита. От 2 до 8 ракаатов по два."),
    Nafl("Аввабин", "Часто обращающиеся", "Добровольный намаз после Магриба. По ханафитским источникам — до шести ракаатов по два."),
    Nafl("Тахият аль-масджид", "Приветствие мечети", "Два ракаата, когда входите в мечеть, до того как сесть."),
    Nafl("Тахият аль-вуду", "Намаз омовения", "Два ракаата после совершения омовения, пока оно не высохло."),
    Nafl("Истихара", "Испрашивание блага", "Два ракаата добровольного намаза, затем дуа истихары — когда нужно принять решение."),
    Nafl("Салят ат-тауба", "Покаяние", "Два ракаата после греха с искренним раскаянием и просьбой о прощении."),
    Nafl("Салят аль-хаджат", "Нужда", "Намаз в нужде: омовение, два ракаата, затем дуа с просьбой к Аллаху."),
    Nafl("Салят ат-тасбих", "300 тасбихов", "Четыре ракаата, в которых читается «Субхана-Ллахи ва-ль-хамду ли-Ллахи ва ля иляха илля-Ллаху ва-Ллаху акбар» суммарно 300 раз (по 75 в каждом ракаате)."),
)

private class Reading(val id: String, val title: String, val when_: String, val ar: String, val tr: String, val ru: String, val link: String? = null)
private val readings = listOf(
    Reading("takbir", "Такбир", "В начале намаза и при переходах между положениями", "اللَّهُ أَكْبَرُ", "Аллаху акбар", "Аллах велик."),
    Reading("sana", "Сана (Субханака)", "Первый ракаат, после такбира; про себя", "سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ وَتَبَارَكَ اسْمُكَ وَتَعَالَى جَدُّكَ وَلَا إِلَهَ غَيْرُكَ", "Субханака-Ллахумма ва би-хамдика ва табаракасмука ва та‘аля джаддука ва ля иляха гайрук", "Пречист Ты, Аллах, и хвала Тебе, благословенно имя Твоё, возвышенно величие Твоё, и нет божества, кроме Тебя."),
    Reading("auza", "Истиаза и басмала", "Перед Фатихой в первом ракаате; про себя", "أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ · بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ", "А‘узу би-Лляхи мина-ш-шайтани-р-раджим. Би-сми-Лляхи-р-рахмани-р-рахим", "Прибегаю к защите Аллаха от шайтана, побиваемого камнями. Во имя Аллаха, Милостивого, Милосердного."),
    Reading("fatiha", "Сура аль-Фатиха", "В каждом ракаате", "الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ", "Аль-хамду ли-Ллахи рабби-ль-‘алямин…", "Открывающая Книгу. Читается полностью в каждом ракаате.", "mentor/1"),
    Reading("ruku", "Поясной поклон (руку‘)", "В поясном поклоне, 3 раза", "سُبْحَانَ رَبِّيَ الْعَظِيمِ", "Субхана раббияль-‘азым", "Пречист мой Господь Великий."),
    Reading("qawma", "Подъём из руку‘: слова имама и одиноко молящегося", "При выпрямлении из поясного поклона", "سَمِعَ اللَّهُ لِمَنْ حَمِدَهُ", "Сами‘а-Ллаху ли-ман хамидах", "Аллах услышал того, кто восхвалил Его."),
    Reading("qawma2", "«Раббана ва ля-кя-ль-хамд»", "Сразу после «Сами‘а-Ллаху ли-ман хамидах», когда выпрямился", "رَبَّنَا وَلَكَ الْحَمْدُ", "Раббана ва ля-кя-ль-хамд", "Господь наш, и Тебе хвала. (Встречается также без «ва»: «Раббана ля-кя-ль-хамд».)"),
    Reading("qawma3", "Дополнение к «Раббана ва ля-кя-ль-хамд»", "По желанию, в той же позе (аль-Бухари, со слов Рифа‘а ибн Рафи‘а)", "رَبَّنَا وَلَكَ الْحَمْدُ حَمْدًا كَثِيرًا طَيِّبًا مُبَارَكًا فِيهِ", "Раббана ва ля-кя-ль-хамду хамдан касиран таййибан мубаракан фи́хи", "Господь наш, и Тебе хвала: хвала многая, благая и благословенная."),
    Reading("sajda", "Земной поклон (саджда)", "В каждой саджде, 3 раза", "سُبْحَانَ رَبِّيَ الْأَعْلَى", "Субхана раббияль-а‘ля", "Пречист мой Господь Всевышний."),
    Reading("tashahhud", "Ташаххуд (ат-тахият)", "В сидении после второго ракаата и в последнем", "التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ, السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللَّهِ وَبَرَكَاتُهُ, السَّلَامُ عَلَيْنَا وَعَلَى عِبَادِ اللَّهِ الصَّالِحِينَ, أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللَّهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ", "Ат-тахиййату ли-Лляхи ва-с-салявату ва-т-таййибат. Ас-саляму ‘алейка аййуха-н-набиййу ва рахмату-Ллахи ва баракатух. Ас-саляму ‘аляйна ва ‘аля ‘ибади-Ллахи-с-салихин. Ашхаду ан ля иляха илля-Ллаху ва ашхаду анна Мухаммадан ‘абдуху ва расулух", "Приветствия Аллаху, молитвы и благие слова. Мир тебе, о Пророк, милость Аллаха и Его благословения. Мир нам и праведным рабам Аллаха. Свидетельствую, что нет божества, кроме Аллаха, и свидетельствую, что Мухаммад — Его раб и посланник."),
    Reading("salawat", "Салават (Ибрахимийя)", "В последнем сидении после ташаххуда", "اللَّهُمَّ صَلِّ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا صَلَّيْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ, اللَّهُمَّ بَارِكْ عَلَى مُحَمَّدٍ وَعَلَى آلِ مُحَمَّدٍ كَمَا بَارَكْتَ عَلَى إِبْرَاهِيمَ وَعَلَى آلِ إِبْرَاهِيمَ إِنَّكَ حَمِيدٌ مَجِيدٌ", "Аллахумма солли ‘аля Мухаммадин ва ‘аля али Мухаммад, кя-ма салляйта ‘аля Ибрахима ва ‘аля али Ибрахим, иннака хамидун маджид. Аллахумма барик ‘аля Мухаммадин ва ‘аля али Мухаммад, кя-ма барактa ‘аля Ибрахима ва ‘аля али Ибрахим, иннака хамидун маджид", "О Аллах, благослови Мухаммада и семью Мухаммада, как Ты благословил Ибрахима и семью Ибрахима. Поистине, Ты Достохвальный, Славный. О Аллах, ниспошли благодать Мухаммаду и его семье, как Ты ниспослал благодать Ибрахиму и его семье. Поистине, Ты Достохвальный, Славный."),
    Reading("dua", "Дуа перед саляймом", "После салавата, перед приветствием", "رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ", "Раббана атина фи-д-дунья хасанатан ва фи-ль-ахирати хасанатан ва кына ‘азаба-н-нар", "Господь наш! Даруй нам добро в этом мире и добро в мире ином и защити нас от мучений Огня. (2:201)"),
    Reading("salam", "Салям", "Завершение намаза: сначала вправо, затем влево", "السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللَّهِ", "Ас-саляму ‘алейкум ва рахмату-Ллах", "Мир вам и милость Аллаха."),
    Reading("qunut", "Кунут (в витре)", "В третьем ракаате витра, после суры и такбира", "اللَّهُمَّ إِنَّا نَسْتَعِينُكَ وَنَسْتَغْفِرُكَ وَنُؤْمِنُ بِكَ وَنَتَوَكَّلُ عَلَيْكَ وَنُثْنِي عَلَيْكَ الْخَيْرَ وَنَشْكُرُكَ وَلَا نَكْفُرُكَ وَنَخْلَعُ وَنَتْرُكُ مَنْ يَفْجُرُكَ, اللَّهُمَّ إِيَّاكَ نَعْبُدُ وَلَكَ نُصَلِّي وَنَسْجُدُ وَإِلَيْكَ نَسْعَى وَنَحْفِدُ وَنَرْجُو رَحْمَتَكَ وَنَخْشَى عَذَابَكَ إِنَّ عَذَابَكَ بِالْكُفَّارِ مُلْحِقٌ", "Аллахумма инна наста‘инука ва настагфирука ва ну’мину бика ва натаваккалю ‘алейк, ва нусни ‘алейкаль-хайр, ва наншкуруку ва ля накфурук, ва нахля‘у ва натруку ман яфджурук. Аллахумма иййака на‘буду ва лака нусалли ва насджуду ва илейка наса‘а ва нахфид, ва нарджу рахматака ва нахша ‘азабак, инна ‘азабака би-ль-куффари мульхик", "О Аллах, мы просим Тебя о помощи и о прощении, веруем в Тебя и полагаемся на Тебя, восхваляем Тебя наилучшим образом, благодарим Тебя и не отрекаемся от Тебя; отвергаем и покидаем того, кто не повинуется Тебе. О Аллах, только Тебе мы поклоняемся, Тебе молимся и падаем ниц, к Тебе стремимся и спешим, надеемся на Твою милость и боимся Твоего наказания; поистине, Твоё наказание постигнет неверующих."),
)

private class Diff(val title: String, val men: String, val women: String, val note: String = "")
private val diffs = listOf(
    Diff("Поднятие рук при такбире", "До мочек ушей.", "До плеч."),
    Diff("Сложение рук", "Правая поверх левой ниже пупка, мизинец и большой палец правой охватывают запястье левой.", "Правая ладонь на тыльной стороне левой кисти на груди, без обхвата."),
    Diff("Поясной поклон (руку‘)", "Спина ровная, пальцы раздвинуты и охватывают колени, локти разведены в стороны.", "Наклон слегка меньше, пальцы вместе лежат на коленях, локти и колени держатся близко."),
    Diff("Земной поклон (саджда)", "Локти приподняты от пола, живот подальше от бёдер.", "Предплечья на полу, живот прижат к бёдрам, части тела собраны."),
    Diff("Сидение (джальса, ташаххуд)", "Сидят на левой ступне, правая стоит на пальцах.", "Обе ступни выведены вправо, сидят на левом бедре."),
    Diff("Чтение вслух", "Имам читает вслух там, где положено.", "Женщина читает про себя, если её не слышат посторонние мужчины."),
    Diff("Скромность и покрытие", "Аврат мужчины — от пупка до колен.", "Аврат женщины — всё тело, кроме лица, кистей рук и ступней."),
)

private class Step(val title: String, val ar: String, val sub: String, val body: String, val pose: String, val menNote: String, val womenNote: String, val reads: List<String> = emptyList())
private val steps = listOf(
    Step("Нийя", "نِيَّة", "Намерение", "Встаньте прямо лицом к кибле, ровно и спокойно. Сформируйте в сердце намерение совершить намаз.", "stand", "Стопы на ширине примерно четырёх пальцев.", "Стопы вместе; взгляд на месте земного поклона."),
    Step("Такбир аль-ихрам", "تَكْبِيرَةُ الْإِحْرَام", "Открывающий такбир", "Поднимите руки, произнесите такбир и сложите руки. С этого момента вы в намазе.", "takbir", "Ладони до уровня ушей, большие пальцы касаются мочек.", "Поднимите руки только до плеч.", listOf("takbir")),
    Step("Кыям", "قِيَام", "Стояние", "Чтение стоя: сана — только в первом ракаате, затем истиаза и басмала, Фатиха и ещё одна сура или несколько аятов.", "fold", "Руки сложены ниже пупка.", "Руки сложены на груди.", listOf("sana", "auza", "fatiha")),
    Step("Руку‘", "رُكُوع", "Поясной поклон", "Скажите «Аллаху акбар» и наклонитесь так, чтобы тело образовало прямой угол — как буква «Г»: спина ровная и параллельная полу, голова на одной линии со спиной, ладони лежат на коленях, пальцы раздвинуты. Трижды произнесите тасбих.", "ruku", "", "", listOf("ruku")),
    Step("Кавма", "قَوْمَة", "Выпрямление из поясного поклона", "Поднимаясь из поясного поклона, скажите «Сами‘а-Ллаху ли-ман хамидах» (Аллах услышал того, кто восхвалил Его). Выпрямившись, скажите «Раббана ва ля-кя-ль-хамд». Ибн ‘Умар передал, что Пророк ﷺ поднимал руки до уровня плеч при вступительном такбире, при поясном поклоне и при подъёме из него (аль-Бухари, Муслим). Ханафиты руки при руку‘ и кавме не поднимают — это разногласие мазхабов. Имам произносит «Сами‘а-Ллаху…» вслух; о том, что произносит муктади, мазхабы расходятся.", "qawma", "", "", listOf("qawma", "qawma2", "qawma3")),
    Step("Саджда", "سُجُود", "Земной поклон", "Скажите «Аллаху акбар» и опуститесь: колени, ладони, затем нос и лоб. Трижды произнесите тасбих.", "sajda", "Локти приподняты, живот не касается бёдер.", "Предплечья на полу, живот прижат к бёдрам.", listOf("sajda")),
    Step("Джальса", "جَلْسَة", "Сидение между поклонами", "Поднимите голову, скажите «Аллаху акбар» и сядьте спокойно.", "sit", "Сидите на левой ступне, правая стоит.", "Обе ступни вправо, сидите на левом бедре."),
    Step("Вторая саджда", "سَجْدَة ثَانِيَة", "Второй земной поклон", "Снова «Аллаху акбар», второй земной поклон; трижды тасбих.", "sajda", "Так же, как в первой саджде.", "Так же, как в первой саджде.", listOf("sajda")),
    Step("Второй ракаат: кыям", "قِيَام", "Начало второго ракаата", "Встаньте без помощи рук, сложите руки. Читаются басмала, Фатиха и сура. Сана и истиаза — только в первом ракаате.", "fold", "Руки ниже пупка.", "Руки на груди.", listOf("fatiha")),
    Step("Руку‘", "رُكُوع", "Поясной поклон", "Как в первом ракаате.", "ruku", "Как раньше.", "Как раньше.", listOf("ruku")),
    Step("Кавма", "قَوْمَة", "Выпрямление", "Как в первом ракаате.", "qawma", "", "", listOf("qawma", "qawma2", "qawma3")),
    Step("Саджда", "سُجُود", "Земной поклон", "Как в первом ракаате.", "sajda", "", "", listOf("sajda")),
    Step("Джальса", "جَلْسَة", "Сидение между поклонами", "Как в первом ракаате.", "sit", "", ""),
    Step("Вторая саджда", "سَجْدَة ثَانِيَة", "Второй земной поклон", "Как в первом ракаате.", "sajda", "", "", listOf("sajda")),
    Step("Каъда: ташаххуд", "قَعْدَة", "Заключительное сидение", "Сядьте. Прочтите ташаххуд; при словах «ля иляха» поднимите указательный палец, при «илля-Ллах» опустите. Затем салават и дуа.", "sit", "Сидите на левой ступне.", "Сидите на левом бедре.", listOf("tashahhud", "salawat", "dua")),
    Step("Салям вправо", "تَسْلِيم", "Первое приветствие", "Поверните голову вправо и скажите «Ас-саляму ‘алейкум ва рахмату-Ллах».", "salamR", "", "", listOf("salam")),
    Step("Салям влево", "تَسْلِيم", "Второе приветствие", "То же самое — влево. Намаз закончен.", "salamL", "", "", listOf("salam")),
)

// =====================================================================================================
// Screens
// =====================================================================================================

private val posIcons = mapOf("fard" to Color(0xFF2E7D55))
private fun kindColor(k: String): Color = when (k) { FARD -> Color(0xFF2F6FDB); SUNNA -> Color(0xFF2E9E70); WAJIB -> Color(0xFFB88A1E); SUNNA2 -> Color(0xFF6BA58C); else -> Color(0xFF8A8F98) }

@Composable
private fun KindChip(kind: String) {
    Box(Modifier.clip(RoundedCornerShape(50)).background(kindColor(kind).copy(alpha = 0.16f)).padding(horizontal = 10.dp, vertical = 3.dp)) { Text(kind, style = MaterialTheme.typography.labelMedium, color = kindColor(kind), fontWeight = FontWeight.SemiBold) }
}

@Composable
fun SalahGuideScreen(c: AppContainer, nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Руководство по намазу", onBack = { nav.popBackStack() }) }) { pad ->
        Box(Modifier.padding(pad).fillMaxSize()) { SalahGuideBody(nav) }
    }
}

/** Содержимое руководства без собственной шапки — его же показывает вкладка «Намаз». */
@Composable
fun SalahGuideBody(nav: NavController) {
    var sel by rememberSaveable { mutableStateOf("fajr") }
    run {
        BoxWithConstraints(Modifier.fillMaxSize()) {
            val wide = maxWidth >= 820.dp
            val list: @Composable ColumnScope.() -> Unit = {
                Text("По ханафитскому мазхабу. В других мазхабах есть отличия в деталях.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                SectionLabel("Пять обязательных намазов")
                prayers.take(5).forEach { p -> PrayerRow(p, sel == p.id && wide) { if (wide) sel = p.id else nav.navigate("salah/${p.id}") } }
                SectionLabel("Коллективные намазы")
                prayers.subList(5, 7).forEach { p -> PrayerRow(p, sel == p.id && wide) { if (wide) sel = p.id else nav.navigate("salah/${p.id}") } }
                SectionLabel("Витр — необходимый (ваджиб) намаз")
                prayers.last().let { p -> PrayerRow(p, sel == p.id && wide) { if (wide) sel = p.id else nav.navigate("salah/${p.id}") } }
                SectionLabel("Как совершается ракаат")
                BigLink(Icons.Rounded.PlayCircle, "Пошагово: двухракаатный намаз", "Положения тела, что читать, различия для мужчин и женщин.") { nav.navigate("salah/steps") }
                SectionLabel("Дополнительные намазы (нафль)")
                naflList.forEach { n -> SCard { Text(n.title, fontWeight = FontWeight.SemiBold); Text(n.sub, color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.labelMedium); Spacer(Modifier.height(4.dp)); Text(n.body, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }; Spacer(Modifier.height(8.dp)) }
                SectionLabel("Справка")
                BigLink(Icons.Rounded.Translate, "Понимай свой намаз", "13 уроков: пословный разбор всех слов намаза, шафиитский и ханафитский варианты.") { nav.navigate("understand") }
                Spacer(Modifier.height(8.dp))
                BigLink(Icons.Rounded.GraphicEq, "Слова намаза с аудио", "Фатиха, «Сами‘а-Ллаху», «Раббана ва ля-кя-ль-хамд», тасбих, ташаххуд, салават: послушай и повтори.") { nav.navigate("salah/audio") }
                Spacer(Modifier.height(8.dp))
                BigLink(Icons.Rounded.MenuBook, "Чтения", "Такбир, сана, Фатиха, тасбих, ташаххуд, салават, кунут — с переводом.") { nav.navigate("salah/readings") }
                Spacer(Modifier.height(12.dp))
            }
            if (wide) Row(Modifier.fillMaxSize()) {
                Column(Modifier.width(420.dp).fillMaxHeight().verticalScroll(rememberScrollState()).padding(16.dp), content = list)
                VerticalDivider()
                Column(Modifier.weight(1f).fillMaxHeight().verticalScroll(rememberScrollState()).padding(20.dp)) { PrayerDetail(prayers.first { it.id == sel }) }
            } else Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), content = list)
        }
    }
}

@Composable
private fun PrayerRow(p: Prayer, selected: Boolean, onClick: () -> Unit) {
    SCard(Modifier.padding(bottom = 8.dp).then(if (selected) Modifier.background(MaterialTheme.colorScheme.primaryContainer.copy(alpha = 0.4f), RoundedCornerShape(24.dp)) else Modifier), onClick = onClick) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Column(Modifier.weight(1f)) {
                Text(p.name, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                Text("всего ${p.total} ${if (p.total in 2..4) "ракаата" else "ракаатов"}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Text(p.ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, color = MaterialTheme.colorScheme.primary))
        }
        Spacer(Modifier.height(8.dp))
        FlowRow(horizontalArrangement = Arrangement.spacedBy(6.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) { p.parts.forEach { pt -> Box(Modifier.clip(RoundedCornerShape(50)).background(kindColor(pt.kind).copy(alpha = 0.14f)).padding(horizontal = 9.dp, vertical = 2.dp)) { Text("${pt.rak} ${pt.kind.lowercase()}", style = MaterialTheme.typography.labelSmall, color = kindColor(pt.kind)) } } }
    }
}

@Composable
private fun BigLink(icon: androidx.compose.ui.graphics.vector.ImageVector, title: String, sub: String, onClick: () -> Unit) {
    SCard(onClick = onClick) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Box(Modifier.size(44.dp).clip(RoundedCornerShape(14.dp)).background(MaterialTheme.colorScheme.primaryContainer), contentAlignment = Alignment.Center) { Icon(icon, null, tint = MaterialTheme.colorScheme.primary) }
            Column(Modifier.padding(horizontal = 14.dp).weight(1f)) { Text(title, fontWeight = FontWeight.SemiBold); Text(sub, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
            Icon(Icons.Rounded.ChevronRight, null)
        }
    }
}

@Composable
private fun PrayerDetail(p: Prayer) {
    Text(p.name, style = MaterialTheme.typography.headlineMedium, fontWeight = FontWeight.Bold)
    Text("всего ${p.total} ${if (p.total in 2..4) "ракаата" else "ракаатов"}", color = MaterialTheme.colorScheme.onSurfaceVariant)
    Spacer(Modifier.height(12.dp))
    SCard {
        Row { Text(p.ar, Modifier.weight(1f), style = TextStyle(fontFamily = ArabicFont, fontSize = 40.sp, color = MaterialTheme.colorScheme.primary)); Text(p.loud.substringBefore(":"), color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge) }
        HorizontalDivider(Modifier.padding(vertical = 10.dp))
        Text("ВРЕМЯ", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant); Text(p.time)
        Spacer(Modifier.height(8.dp))
        Text("ЧТЕНИЕ", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant); Text(p.loud)
        if (p.note.isNotEmpty()) { Spacer(Modifier.height(8.dp)); Text(p.note, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
    }
    SectionLabel("Порядок намаза")
    Text("Совершайте части именно в этом порядке, сверху вниз.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
    Spacer(Modifier.height(8.dp))
    p.parts.forEachIndexed { i, pt ->
        Row(Modifier.padding(bottom = 10.dp)) {
            Box(Modifier.size(34.dp).clip(CircleShape).background(kindColor(pt.kind).copy(alpha = 0.18f)), contentAlignment = Alignment.Center) { Text("${i + 1}", color = kindColor(pt.kind), fontWeight = FontWeight.Bold) }
            SCard(Modifier.padding(start = 10.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically) { Text("${pt.rak} ${if (pt.rak in 2..4) "ракаата" else "ракаатов"}", style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold); Spacer(Modifier.width(10.dp)); KindChip(pt.kind) }
                if (pt.note.isNotEmpty()) Text(pt.note, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
    }
}

@Composable
fun SalahPrayerScreen(c: AppContainer, nav: NavController, id: String) {
    val p = prayers.firstOrNull { it.id == id } ?: return
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar(p.name, onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp)) {
            PrayerDetail(p)
            FilledTonalButton({ nav.navigate("salah/steps") }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.PlayCircle, null); Spacer(Modifier.width(8.dp)); Text("Как совершается ракаат — по шагам") }
        }
    }
}

@Composable
fun SalahReadingsScreen(c: AppContainer, nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Чтения в намазе", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            readings.forEach { r -> ReadingCard(r, nav, expanded = false) }
        }
    }
}

@Composable
private fun ReadingCard(r: Reading, nav: NavController?, expanded: Boolean = true) {
    SCard {
        Text(r.title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
        Text(r.when_, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
        Spacer(Modifier.height(8.dp))
        if (r.id == "fatiha") { FatihaFull(); return@SCard }
        androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
            Text(r.ar, Modifier.fillMaxWidth(), style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, color = MaterialTheme.colorScheme.onSurface))
        }
        Text(r.tr, style = MaterialTheme.typography.bodyMedium.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic), color = MaterialTheme.colorScheme.primary)
        Spacer(Modifier.height(4.dp))
        Text(r.ru, style = MaterialTheme.typography.bodyMedium)
        if (r.link != null && nav != null) TextButton({ nav.navigate(r.link) }, contentPadding = PaddingValues(0.dp)) { Text("Прочитать по словам") }
    }
}

private val fatihaTr = listOf(
    "Би-сми-Ллахи р-рахмани р-рахим",
    "Аль-хамду ли-Ллахи рабби-ль-‘алямин",
    "Ар-рахмани р-рахим",
    "Малики йаум-ид-дин",
    "Ийя-кя на‘буду ва ийя-кя наста‘ин",
    "Ихдина с-сырата-ль-мустакым",
    "Сырата-ль-лязина ан‘амта ‘алейхим, гайри-ль-магдуби ‘алейхим ва ля-д-даллин",
)

/** Al-Fatiha in full: tajweed text, transliteration, Russian meaning and audio for each ayah. */
@Composable
private fun FatihaFull() {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    LaunchedEffect(Unit) { app.sakina.reader.audio.AzkarAudio.init(ctx) }
    val link = MaterialTheme.colorScheme.primary
    Column(verticalArrangement = Arrangement.spacedBy(14.dp)) {
        for (n in 1..7) {
            val ar = remember(n) { app.sakina.reader.data.RichText.parse(app.sakina.reader.data.Quran.arabic(app.sakina.reader.data.Script.Tajweed, 1, n), link, true) }
            val ru = remember(n) { app.sakina.reader.data.RichText.plain(app.sakina.reader.data.Quran.translated(app.sakina.reader.data.Translation.Kuliev, 1, n)).trim() }
            Column {
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Text("Аят $n", style = MaterialTheme.typography.labelMedium, color = link, modifier = Modifier.weight(1f))
                    val name = "fatiha_$n"
                    val on = app.sakina.reader.audio.AzkarAudio.current == name
                    IconButton({ app.sakina.reader.audio.AzkarAudio.toggle(ctx, name, "https://everyayah.com/data/Alafasy_128kbps/00100$n.mp3") }) {
                        when {
                            on && app.sakina.reader.audio.AzkarAudio.loading -> CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp)
                            on -> Icon(Icons.Rounded.Pause, "Пауза")
                            else -> Icon(Icons.Rounded.PlayArrow, "Слушать")
                        }
                    }
                }
                RtlText(ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, color = MaterialTheme.colorScheme.onSurface))
                Text(fatihaTr[n - 1], style = MaterialTheme.typography.bodyMedium.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic), color = link)
                Text(ru, style = MaterialTheme.typography.bodyMedium)
            }
        }
        Text("После Фатихи имам и молящийся про себя говорят «Амин» (Ами́н). Текст с таджвидом, перевод смыслов Э. Кулиева.", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}

@Composable
fun SalahAudioScreen(c: AppContainer, nav: NavController) {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    LaunchedEffect(Unit) { app.sakina.reader.audio.AzkarAudio.init(ctx) }
    val chapters = listOf(
        16 to "Начало намаза: дуа аль-истифтах (сана)", 17 to "Поясной поклон (руку‘)", 18 to "Подъём из поясного поклона", 19 to "Земной поклон (саджда)",
        20 to "Между двумя земными поклонами", 22 to "Ташаххуд", 23 to "Салават Пророку ﷺ", 24 to "Мольбы перед саляймом", 25 to "Поминание после намаза",
    )
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Слова намаза с аудио", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            SectionLabel("Сура аль-Фатиха")
            SCard { FatihaFull() }
            SectionLabel("Подъём из поясного поклона")
            readings.filter { it.id.startsWith("qawma") }.forEachIndexed { i, r ->
                SCard {
                    Row(verticalAlignment = Alignment.CenterVertically) {
                        Text(r.title, Modifier.weight(1f), style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                        app.sakina.reader.audio.AzkarPlayButton(app.sakina.reader.audio.AzkarAudio.file(18, i + 1))
                    }
                    Text(r.when_, style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    Spacer(Modifier.height(6.dp))
                    RtlText(r.ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 26.sp, lineHeight = 46.sp, color = MaterialTheme.colorScheme.onSurface))
                    Text(r.tr, style = MaterialTheme.typography.bodyMedium.copy(fontStyle = androidx.compose.ui.text.font.FontStyle.Italic), color = MaterialTheme.colorScheme.primary)
                    Text(r.ru, style = MaterialTheme.typography.bodyMedium)
                }
            }
            Text("Озвучка к «Раббана ва ля-кя-ль-хамд» читает фразу вместе с дополнением («хамдан касиран…»). Записи те же, что в приложении «Коран и Сунна», скачиваются при первом нажатии и дальше играют без сети.", style = MaterialTheme.typography.labelMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
            SectionLabel("Остальные слова намаза: арабский, транскрипция, перевод, аудио")
            chapters.forEach { (n, t) -> BigLink(Icons.Rounded.GraphicEq, t, "Открыть и послушать") { nav.navigate("azkar/$n") } }
            Spacer(Modifier.height(12.dp))
        }
    }
}

@Composable
fun SalahMenWomenScreen(c: AppContainer, nav: NavController) {
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Мужчины и женщины", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            SCard { Text("Порядок и чтения намаза одинаковы для мужчин и женщин; различаются некоторые положения тела. Ниже — по ханафитскому мазхабу.") }
            diffs.forEach { d ->
                SCard {
                    Text(d.title, style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.SemiBold)
                    Spacer(Modifier.height(8.dp))
                    Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                        Column(Modifier.weight(1f).clip(RoundedCornerShape(12.dp)).background(Color(0xFF2F6FDB).copy(alpha = 0.10f)).padding(12.dp)) { Text("МУЖЧИНЫ", style = MaterialTheme.typography.labelMedium, color = Color(0xFF2F6FDB), fontWeight = FontWeight.Bold); Text(d.men) }
                        Column(Modifier.weight(1f).clip(RoundedCornerShape(12.dp)).background(Color(0xFF8E6BD0).copy(alpha = 0.12f)).padding(12.dp)) { Text("ЖЕНЩИНЫ", style = MaterialTheme.typography.labelMedium, color = Color(0xFF8E6BD0), fontWeight = FontWeight.Bold); Text(d.women) }
                    }
                }
            }
        }
    }
}

// ---- step by step with a faceless animated figure ---------------------------------------------------

/** Joint order: head, neck, hip, knee, ankle, toe, elbow, hand. Side view, facing right; coordinates 0..1. */
private typealias PoseArr = FloatArray
private fun pose(vararg v: Float): PoseArr = v

private fun poseFor(name: String, women: Boolean): PoseArr = when (name) {
    "stand" -> pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.46f, 0.40f, 0.47f, 0.53f)
    "takbir" -> if (women) pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.52f, 0.34f, 0.55f, 0.27f)
        else pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.53f, 0.28f, 0.55f, 0.18f)
    "fold" -> if (women) pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.47f, 0.40f, 0.51f, 0.34f)
        else pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.47f, 0.42f, 0.51f, 0.45f)
    "ruku" -> pose(0.77f, 0.45f, 0.66f, 0.47f, 0.46f, 0.47f, 0.46f, 0.67f, 0.45f, 0.86f, 0.52f, 0.88f, 0.565f, 0.57f, 0.47f, 0.66f)
    "qawma" -> pose(0.48f, 0.17f, 0.47f, 0.26f, 0.46f, 0.46f, 0.46f, 0.66f, 0.45f, 0.86f, 0.52f, 0.88f, 0.52f, 0.36f, 0.56f, 0.27f)
    "sajda" -> if (women) pose(0.62f, 0.82f, 0.55f, 0.77f, 0.33f, 0.70f, 0.42f, 0.84f, 0.27f, 0.85f, 0.22f, 0.88f, 0.60f, 0.84f, 0.69f, 0.86f)
        else pose(0.62f, 0.82f, 0.55f, 0.75f, 0.30f, 0.62f, 0.42f, 0.84f, 0.26f, 0.85f, 0.21f, 0.88f, 0.56f, 0.67f, 0.68f, 0.86f)
    "sit" -> if (women) pose(0.40f, 0.43f, 0.40f, 0.52f, 0.40f, 0.76f, 0.58f, 0.82f, 0.36f, 0.86f, 0.43f, 0.88f, 0.50f, 0.66f, 0.58f, 0.78f)
        else pose(0.39f, 0.43f, 0.38f, 0.52f, 0.38f, 0.73f, 0.56f, 0.81f, 0.34f, 0.86f, 0.41f, 0.88f, 0.48f, 0.64f, 0.57f, 0.77f)
    else -> poseFor("sit", women)
}

private fun DrawScope.seg(a: Offset, b: Offset, color: Color, w: Float) = drawLine(color, a, b, w, StrokeCap.Round)

@Composable
private fun SalatFigure(poseName: String, women: Boolean, head: Int, modifier: Modifier) {
    var from by remember { mutableStateOf(poseFor(poseName, women)) }
    var to by remember { mutableStateOf(poseFor(poseName, women)) }
    val t = remember { Animatable(1f) }
    LaunchedEffect(poseName, women) {
        val cur = FloatArray(from.size) { from[it] + (to[it] - from[it]) * t.value }
        from = cur; to = poseFor(poseName, women); t.snapTo(0f); t.animateTo(1f, tween(600))
    }
    val body = if (women) Color(0xFF6A4FA3) else Color(0xFF284B7A)
    val limb = if (women) Color(0xFF7D63B5) else Color(0xFF35609A)
    val cover = if (women) Color(0xFF51397F) else Color(0xFFE9E4D6)
    val mat = MaterialTheme.colorScheme.primary
    Canvas(modifier) {
        val s = size.minDimension
        val ox = (size.width - s) / 2f
        fun P(x: Float, y: Float) = Offset(ox + x * s, y * s)
        val j = FloatArray(from.size) { from[it] + (to[it] - from[it]) * t.value }
        // prayer mat
        drawRoundRect(mat.copy(alpha = 0.85f), P(0.08f, 0.875f), Size(0.84f * s, 0.05f * s), androidx.compose.ui.geometry.CornerRadius(0.02f * s))
        drawRoundRect(Color.White.copy(alpha = 0.5f), P(0.11f, 0.89f), Size(0.78f * s, 0.02f * s), androidx.compose.ui.geometry.CornerRadius(0.01f * s), style = Stroke(1.5f))
        val headP = P(j[0], j[1]); val neck = P(j[2], j[3]); val hip = P(j[4], j[5]); val knee = P(j[6], j[7]); val ankle = P(j[8], j[9]); val toe = P(j[10], j[11]); val elbow = P(j[12], j[13]); val hand = P(j[14], j[15])
        val w = 0.045f * s
        // far limbs (slightly dimmer)
        seg(hip, knee, limb, w); seg(knee, ankle, limb, w * 0.85f); seg(ankle, toe, limb, w * 0.6f)
        seg(neck, hip, body, w * 1.9f)
        val sleeve = if (women) Color(0xFFB9A3E3) else Color(0xFF7FA6D8)
        seg(neck, elbow, Color.White, w * 1.05f); seg(elbow, hand, Color.White, w * 0.95f)
        seg(neck, elbow, sleeve, w * 0.85f); seg(elbow, hand, sleeve, w * 0.75f)
        drawCircle(Color.White, w * 0.62f, hand)
        drawCircle(Color(0xFFE2B98F), w * 0.5f, hand)
        // head without any facial features
        drawCircle(cover, 0.06f * s * (if (women) 1.12f else 1f), headP)
        if (!women) drawArc(Color(0xFFF7F3E8), 180f, 180f, true, Offset(headP.x - 0.06f * s, headP.y - 0.06f * s), Size(0.12f * s, 0.12f * s))
        if (head != 0) {
            val dir = if (head > 0) 1f else -1f
            val a = Offset(headP.x + dir * 0.02f * s, headP.y - 0.11f * s); val b = Offset(headP.x + dir * 0.11f * s, headP.y - 0.11f * s)
            seg(a, b, mat, 4f); seg(b, Offset(b.x - dir * 0.025f * s, b.y - 0.02f * s), mat, 4f); seg(b, Offset(b.x - dir * 0.025f * s, b.y + 0.02f * s), mat, 4f)
        }
    }
}

private fun handsCaption(pose: String, women: Boolean) = when (pose) {
    "takbir" -> "Руки подняты, ладони к кибле"
    "fold" -> "Руки сложены перед собой"
    "ruku" -> "Спина ровная, ладони на коленях"
    "qawma" -> "Руки подняты до плеч (по хадису Ибн ‘Умара)"
    "sajda" -> "Ладони на полу у головы"
    "sit" -> "Ладони лежат на бёдрах"
    "stand" -> "Руки опущены вдоль тела"
    else -> "Руки на бёдрах"
}

@Composable
fun SalahStepsScreen(c: AppContainer, nav: NavController) {
    var i by rememberSaveable { mutableIntStateOf(0) }
    val women = false
    val st = steps[i]
    val note = ""
    val rak = if (i < 8) 1 else 2
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Как совершается ракаат", onBack = { nav.popBackStack() }) }) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth >= 760.dp
            val figure: @Composable (Modifier) -> Unit = { m ->
                Column(m, horizontalAlignment = Alignment.CenterHorizontally) {
                    SalatFigure(st.pose, women, when (st.pose) { "salamR" -> 1; "salamL" -> -1; else -> 0 }, Modifier.fillMaxWidth().weight(1f).heightIn(min = 240.dp))
                    Text(handsCaption(st.pose, women), Modifier.padding(top = 6.dp), style = MaterialTheme.typography.bodyMedium, fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary, textAlign = TextAlign.Center)
                    Text("Фигура схематична и намеренно без лица.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                }
            }
            val info: @Composable ColumnScope.() -> Unit = {
                LinearProgressIndicator(progress = { (i + 1) / steps.size.toFloat() }, Modifier.fillMaxWidth())
                Row(Modifier.padding(top = 6.dp)) { Text("Ракаат $rak из 2", Modifier.weight(1f), color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.labelLarge); Text("Шаг ${i + 1} / ${steps.size}", color = MaterialTheme.colorScheme.onSurfaceVariant, style = MaterialTheme.typography.labelLarge) }
                Row(verticalAlignment = Alignment.CenterVertically) {
                    Column(Modifier.weight(1f)) { Text(st.title, style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold); Text(st.sub, color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold) }
                    Text(st.ar, style = TextStyle(fontFamily = ArabicFont, fontSize = 30.sp, color = MaterialTheme.colorScheme.primary))
                }
                Text(st.body, Modifier.padding(vertical = 8.dp), style = MaterialTheme.typography.bodyLarge)
                if (note.isNotEmpty()) SCard { Text(if (women) "ЖЕНЩИНЫ" else "МУЖЧИНЫ", style = MaterialTheme.typography.labelMedium, color = if (women) Color(0xFF8E6BD0) else Color(0xFF2F6FDB), fontWeight = FontWeight.Bold); Text(note) }
                if (st.reads.isNotEmpty()) { SectionLabel("Читается здесь"); st.reads.forEach { id -> readings.firstOrNull { it.id == id }?.let { r -> ReadingCard(r, nav, expanded = false); Spacer(Modifier.height(8.dp)) } } }
            }
            val controls: @Composable () -> Unit = {
                Row(Modifier.fillMaxWidth().padding(top = 8.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    FilledTonalButton({ if (i > 0) i-- }, Modifier.weight(1f), enabled = i > 0) { Icon(Icons.AutoMirrored.Rounded.ArrowBack, null); Spacer(Modifier.width(6.dp)); Text("Назад") }
                    Button({ if (i < steps.size - 1) i++ else nav.popBackStack() }, Modifier.weight(1.4f)) { Text(if (i < steps.size - 1) "Далее" else "Готово"); Spacer(Modifier.width(6.dp)); Icon(Icons.AutoMirrored.Rounded.ArrowForward, null) }
                }
            }
            if (wide) Row(Modifier.fillMaxSize().padding(16.dp), horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                figure(Modifier.weight(1f).fillMaxHeight())
                Column(Modifier.weight(1f).fillMaxHeight()) { Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), content = info); controls() }
            } else Column(Modifier.fillMaxSize().padding(16.dp)) {
                figure(Modifier.fillMaxWidth().height(300.dp))
                Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), content = info); controls()
            }
        }
    }
}
