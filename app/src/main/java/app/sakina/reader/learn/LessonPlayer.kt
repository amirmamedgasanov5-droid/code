package app.sakina.reader.learn

import androidx.compose.animation.*
import androidx.compose.animation.core.*
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.VolumeUp
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.draw.scale
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.hapticfeedback.HapticFeedbackType
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalHapticFeedback
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlin.math.sin

/** Lets tests feed a fixed list of steps into the player. */
object LessonTest { var steps: List<Step>? = null }

private enum class Phase { Ask, Right, Wrong }

private val praise = listOf("Отлично!", "Здорово!", "Молодец!", "В точку!", "Ма ша Аллах!", "Безупречно!", "Так держать!", "Прекрасно!")

@Composable
fun LessonPlayer(lessonId: String?, onClose: () -> Unit) {
    val ctx = LocalContext.current
    val c = lc()
    val haptic = LocalHapticFeedback.current
    val scope = rememberCoroutineScope()
    val practice = lessonId == null
    val def = remember(lessonId) { lessonId?.let { lessonById(it) } }
    LaunchedEffect(Unit) { Voice.init(ctx) }
    val ttsOk = Voice.available || (lessonId?.startsWith("q") == true)
    val steps = remember(lessonId) {
        mutableStateListOf<Step>().apply {
            addAll(LessonTest.steps ?: if (def != null) Exercises.build(def, def.pack(), ttsOk) else Exercises.practice(LP.dueWords(10), ttsOk))
        }
    }
    val retried = remember { HashSet<Step>() }
    var i by remember { mutableIntStateOf(0) }
    val questions = remember(lessonId) { steps.count { it !is Step.Intro } }
    var answered by remember { mutableIntStateOf(0) }
    var mistakes by remember { mutableIntStateOf(0) }
    var phase by remember { mutableStateOf(Phase.Ask) }
    var feedback by remember { mutableStateOf("") }
    var result by remember { mutableStateOf<LessonResult?>(null) }
    var quit by remember { mutableStateOf(false) }
    var dead by remember { mutableStateOf(false) }
    var heartPulse by remember { mutableIntStateOf(0) }
    val learned = remember { LinkedHashMap<String, Item>() }
    val bar by animateFloatAsState(if (questions == 0) 1f else answered / questions.toFloat(), spring(dampingRatio = 0.8f, stiffness = 120f), label = "bar")

    fun finish() {
        val all = (def?.pack?.invoke()?.items ?: emptyList()) + learned.values
        val r = LP.complete(lessonId ?: "practice", mistakes, questions, if (practice) learned.values.toList() else all.distinctBy { it.key }, practice)
        Beep.done(); result = r
    }
    fun next() {
        phase = Phase.Ask
        if (i + 1 >= steps.size) finish() else i++
    }
    fun judge(ok: Boolean, step: Step, item: Item?, right: String) {
        if (item != null) learned[item.key] = item
        if (ok) {
            answered++; feedback = praise.random(); phase = Phase.Right; Beep.ok()
            haptic.performHapticFeedback(HapticFeedbackType.TextHandleMove)
        } else {
            mistakes++; feedback = right; phase = Phase.Wrong; Beep.bad(); if (!practice) LP.loseHeart(); heartPulse++
            haptic.performHapticFeedback(HapticFeedbackType.LongPress)
            if (retried.add(step)) steps.add(step)
            if (LP.hearts <= 0 && !practice) scope.launch { delay(900); dead = true }
        }
    }

    androidx.activity.compose.BackHandler(enabled = result == null) { if (phase == Phase.Ask) quit = true }
    val r = result
    if (r != null) { LessonComplete(r, def, onClose); return }
    if (steps.isEmpty()) {
        Box(Modifier.fillMaxSize().background(c.bg), contentAlignment = Alignment.Center) {
            Column(horizontalAlignment = Alignment.CenterHorizontally, modifier = Modifier.padding(32.dp)) {
                Sakin(120.dp)
                Spacer(Modifier.height(16.dp))
                Text("Пока нечего повторять", color = c.ink, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold)
                Text("Сначала пройдите урок. Слова, которые вы встретите, вернутся сюда.", color = c.sub, textAlign = TextAlign.Center, modifier = Modifier.padding(top = 8.dp))
                Spacer(Modifier.height(24.dp))
                Chunky("НАЗАД", onClose, Modifier.fillMaxWidth(), c.green, c.greenDark)
            }
        }
        return
    }
    val step = steps[i]

    Column(Modifier.fillMaxSize().background(Brush.verticalGradient(listOf(c.bgTop, c.bg))).statusBarsPadding().navigationBarsPadding()) {
        Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 10.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            Box(Modifier.size(40.dp).clip(CircleShape).clickable { if (phase == Phase.Ask) quit = true }, contentAlignment = Alignment.Center) { Icon(Icons.Rounded.Close, "Закрыть", tint = c.sub, modifier = Modifier.size(28.dp)) }
            Box(Modifier.weight(1f).height(16.dp).clip(CircleShape).background(c.cardEdge)) {
                Box(Modifier.fillMaxHeight().fillMaxWidth(bar.coerceIn(0.04f, 1f)).clip(CircleShape).background(Brush.horizontalGradient(listOf(c.green, Color(0xFF5BD39A)))))
                Box(Modifier.padding(horizontal = 6.dp, vertical = 3.dp).fillMaxWidth(bar.coerceIn(0.04f, 1f)).height(4.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.35f)))
            }
            val pulse by animateFloatAsState(if (heartPulse > 0) 1f else 0f, label = "hp")
            val sc = remember { Animatable(1f) }
            LaunchedEffect(heartPulse) { if (heartPulse > 0) { sc.snapTo(1.5f); sc.animateTo(1f, spring(dampingRatio = 0.3f, stiffness = 300f)) } }
            Row(Modifier.scale(sc.value), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                Heart(24.dp, filled = LP.hearts > 0)
                Text(if (practice) "∞" else "${LP.hearts}", color = if (LP.hearts > 0) c.red else c.sub, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
            }
        }

        Box(Modifier.weight(1f).fillMaxWidth()) {
            AnimatedContent(
                targetState = i,
                transitionSpec = { (slideInHorizontally(spring(dampingRatio = 0.85f, stiffness = 300f)) { it / 2 } + fadeIn(tween(220))) togetherWith (slideOutHorizontally(tween(220)) { -it / 3 } + fadeOut(tween(160))) },
                label = "step",
            ) { idx ->
                val s = steps.getOrNull(idx) ?: step
                when (s) {
                    is Step.Intro -> IntroStep(s, def, onContinue = { next() })
                    is Step.Choice -> ChoiceStep(s, phase, onCheck = { sel -> judge(sel == s.answer, s, s.item, if (s.arabicOptions) s.options[s.answer] else s.options[s.answer]) })
                    is Step.Match -> MatchStep(s, onMistake = { mistakes++; if (!practice) LP.loseHeart(); heartPulse++; Beep.bad(); haptic.performHapticFeedback(HapticFeedbackType.LongPress); if (LP.hearts <= 0 && !practice) scope.launch { delay(700); dead = true } }, onDone = {
                        s.items.forEach { learned[it.key] = it }; answered++; feedback = "Пары найдены!"; phase = Phase.Right; Beep.ok()
                    })
                    is Step.Ninja -> NinjaStep(s, onMistake = { mistakes++; if (!practice) LP.loseHeart(); heartPulse++; Beep.bad(); haptic.performHapticFeedback(HapticFeedbackType.LongPress); if (LP.hearts <= 0 && !practice) scope.launch { delay(700); dead = true } }, onDone = {
                        s.targets.forEach { learned[it.key] = it }; answered++; feedback = "Чисто разрезано!"; phase = Phase.Right; Beep.ok()
                    })
                    is Step.Build -> BuildStep(s, phase, onCheck = { ok -> judge(ok, s, s.item, s.target.joinToString(" ")) })
                }
            }
        }

        // feedback bar / check bar
        val showFeedback = phase != Phase.Ask
        // Запоминаем итог, чтобы при уходе панели она не мигала красным (phase уже сброшен в Ask).
        val hold = remember { object { var p = Phase.Right; var st: Step? = null } }
        if (phase != Phase.Ask) { hold.p = phase; hold.st = step }
        AnimatedVisibility(
            visible = showFeedback,
            enter = slideInVertically(spring(dampingRatio = 0.7f, stiffness = 380f)) { it } + fadeIn(),
            exit = slideOutVertically(tween(160)) { it } + fadeOut(tween(120)),
        ) {
            val ok = hold.p == Phase.Right
            val tint = if (ok) c.green else c.red
            Column(Modifier.fillMaxWidth().background(if (ok) c.okBg else c.badBg).padding(horizontal = 20.dp, vertical = 16.dp)) {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Box(Modifier.size(40.dp).clip(CircleShape).background(tint), contentAlignment = Alignment.Center) { Text(if (ok) "✓" else "✕", color = Color.White, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold) }
                    Column {
                        Text(if (ok) feedback else "Не совсем", color = if (ok) c.greenDark else c.redDark, fontWeight = FontWeight.ExtraBold, fontSize = 20.sp)
                        if (!ok) { Text("Правильный ответ", color = c.redDark.copy(alpha = 0.8f), fontSize = 12.sp); if (isArabic(feedback)) ArabicText(feedback, 22, c.redDark, align = TextAlign.Start) else Text(feedback, color = c.redDark, fontSize = 16.sp, fontWeight = FontWeight.SemiBold) }
                        val ex = (hold.st as? Step.Choice)?.explain
                        if (ok && ex != null) Text(ex, color = c.greenDark.copy(alpha = 0.9f), fontSize = 13.sp)
                    }
                }
                Spacer(Modifier.height(14.dp))
                Chunky("ДАЛЬШЕ", { next() }, Modifier.fillMaxWidth(), if (ok) c.green else c.red, if (ok) c.greenDark else c.redDark)
            }
        }
    }

    if (quit) AlertDialog(
        onDismissRequest = { quit = false }, containerColor = c.card,
        title = { Text("Выйти из урока?", color = c.ink, fontWeight = FontWeight.ExtraBold) },
        text = { Text("Прогресс этой попытки пропадёт.", color = c.sub) },
        confirmButton = { TextButton({ quit = false; onClose() }) { Text("ВЫЙТИ", color = c.red, fontWeight = FontWeight.ExtraBold) } },
        dismissButton = { TextButton({ quit = false }) { Text("ПРОДОЛЖИТЬ", color = c.green, fontWeight = FontWeight.ExtraBold) } },
    )
    AnimatedVisibility(dead, enter = fadeIn() + scaleIn(initialScale = 0.9f), exit = fadeOut()) { OutOfHearts(onClose) }
}

private fun isArabic(s: String) = s.any { it in '؀'..'ۿ' }

@Composable
private fun IntroStep(s: Step.Intro, def: LessonDef?, onContinue: () -> Unit) {
    val c = lc(); val ctx = LocalContext.current
    Column(Modifier.fillMaxSize()) {
        LazyColumn(Modifier.weight(1f).padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(10.dp), contentPadding = PaddingValues(bottom = 12.dp)) {
            item {
                Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    Sakin(76.dp, hop = true)
                    Column {
                        Text(def?.title ?: "Повтор", color = c.ink, fontSize = 24.sp, fontWeight = FontWeight.ExtraBold)
                        Text(if (s.items.any { it.ar.isNotBlank() }) "Новое в этом уроке. Нажмите на карточку, чтобы услышать." else "Прочитайте внимательно перед вопросами.", color = c.sub, fontSize = 14.sp)
                    }
                }
            }
            if (s.tip != null) item {
                val appear = remember { Animatable(0f) }
                LaunchedEffect(Unit) { appear.animateTo(1f, tween(500)) }
                Row(Modifier.graphicsLayer { alpha = appear.value; translationY = (1 - appear.value) * 30f }.fillMaxWidth().clip(RoundedCornerShape(18.dp)).background(c.gold.copy(alpha = 0.16f)).border(BorderStroke(1.5.dp, c.gold.copy(alpha = 0.5f)), RoundedCornerShape(18.dp)).padding(14.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    Text("Совет", color = c.goldDark, fontWeight = FontWeight.ExtraBold, fontSize = 14.sp)
                    Text(s.tip, color = c.ink, fontSize = 14.sp, lineHeight = 20.sp)
                }
            }
            itemsIndexed(s.items) { idx, it ->
                val a = remember { Animatable(0f) }
                LaunchedEffect(Unit) { delay((idx * 70L).coerceAtMost(700)); a.animateTo(1f, spring(dampingRatio = 0.65f, stiffness = 220f)) }
                Row(
                    Modifier.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationX = (1 - a.value) * 120f; scaleX = 0.9f + 0.1f * a.value; scaleY = 0.9f + 0.1f * a.value }
                        .fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(c.card).border(BorderStroke(2.dp, c.cardEdge), RoundedCornerShape(20.dp))
                        .clickable { if (it.ar.isNotBlank()) Voice.say(ctx, it.speak) }.padding(horizontal = 16.dp, vertical = 12.dp),
                    verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp),
                ) {
                    if (it.ar.isNotBlank()) Icon(Icons.Rounded.VolumeUp, null, tint = c.green, modifier = Modifier.size(24.dp))
                    Column(Modifier.weight(1f)) {
                        if (it.note == "H") {
                            Text(it.en, color = c.ink, fontWeight = FontWeight.SemiBold, fontSize = 16.sp, lineHeight = 22.sp)
                            Text(it.tr, color = c.sub, fontSize = 13.sp, modifier = Modifier.padding(top = 4.dp))
                        } else {
                            Text(if (it.tr.isNotBlank()) it.tr else it.en, color = c.ink, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                            if (it.tr.isNotBlank()) Text(it.en, color = c.sub, fontSize = 13.sp, lineHeight = 17.sp)
                        }
                    }
                    if (it.ar.isNotBlank()) ArabicText(it.ar, if (it.ar.length > 14) 20 else 30, c.deep.let { d -> if (c.dark) Color(0xFFBFE8D2) else d })
                }
            }
        }
        Box(Modifier.padding(16.dp)) { Chunky("ПОЕХАЛИ", onContinue, Modifier.fillMaxWidth(), c.green, c.greenDark) }
    }
}

@Composable
internal fun PromptHeader(title: String) {
    val c = lc()
    Text(title, color = c.ink, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold, modifier = Modifier.padding(horizontal = 20.dp, vertical = 8.dp))
}

@Composable
private fun SpeakButton(text: String, big: Boolean = false) {
    val c = lc(); val ctx = LocalContext.current
    val ring = remember { Animatable(0f) }
    val scope = rememberCoroutineScope()
    val s = if (big) 84.dp else 44.dp
    Box(
        Modifier.size(s).graphicsLayer { scaleX = 1f + ring.value * 0.12f; scaleY = 1f + ring.value * 0.12f }.clip(CircleShape).background(c.green.copy(alpha = 0.14f)).border(2.dp, c.green, CircleShape)
            .clickable { Voice.say(ctx, text); scope.launch { ring.snapTo(1f); ring.animateTo(0f, tween(500)) } },
        contentAlignment = Alignment.Center,
    ) { Icon(Icons.Rounded.VolumeUp, "Слушать", tint = c.green, modifier = Modifier.size(if (big) 44.dp else 24.dp)) }
}

@Composable
private fun ChoiceStep(s: Step.Choice, phase: Phase, onCheck: (Int) -> Unit) {
    val c = lc()
    var sel by remember { mutableStateOf<Int?>(null) }
    val shake = remember { Animatable(0f) }
    LaunchedEffect(phase) { if (phase == Phase.Wrong) { for (k in 0 until 4) { shake.animateTo(if (k % 2 == 0) 14f else -14f, tween(60)) }; shake.animateTo(0f, tween(60)) } }
    LaunchedEffect(s) { if (s.speak != null && s.promptAr == null) { delay(350); } }
    val ctx = LocalContext.current
    LaunchedEffect(s) { if (s.promptAr == null && s.speak != null) { delay(500); Voice.say(ctx, s.speak) } }
    Column(Modifier.fillMaxSize()) {
        PromptHeader(s.title)
        Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            if (s.promptAr != null) {
                Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(22.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(22.dp)).padding(horizontal = 20.dp, vertical = 18.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                    if (s.speak != null) SpeakButton(s.speak)
                    Box(Modifier.weight(1f), contentAlignment = Alignment.Center) { ArabicText(s.promptAr, if (s.promptAr.length > 12) 28 else 46, if (c.dark) Color(0xFFBFE8D2) else c.deep) }
                }
            } else if (s.speak != null && s.promptText == null) {
                Box(Modifier.fillMaxWidth().padding(vertical = 18.dp), contentAlignment = Alignment.Center) { SpeakButton(s.speak, big = true) }
            }
            if (s.promptText != null) Text(s.promptText, color = c.ink, fontSize = 22.sp, fontWeight = FontWeight.Bold, textAlign = TextAlign.Center, modifier = Modifier.fillMaxWidth().padding(vertical = 14.dp))
            Spacer(Modifier.height(2.dp))
            s.options.forEachIndexed { idx, o ->
                val chosen = sel == idx
                val judged = phase != Phase.Ask
                val good = judged && idx == s.answer
                val bad = judged && chosen && idx != s.answer
                val border = when { good -> c.green; bad -> c.red; chosen -> c.green; else -> c.cardEdge }
                val bg = when { good -> c.okBg; bad -> c.badBg; chosen -> c.green.copy(alpha = 0.12f); else -> c.card }
                val scale by animateFloatAsState(if (chosen && !judged) 1.03f else 1f, spring(dampingRatio = 0.5f, stiffness = 500f), label = "o")
                val appear = remember { Animatable(0f) }
                LaunchedEffect(s) { delay(idx * 60L); appear.animateTo(1f, spring(dampingRatio = 0.7f, stiffness = 300f)) }
                Box(
                    Modifier.graphicsLayer { scaleX = scale * (0.92f + 0.08f * appear.value); scaleY = scale * (0.92f + 0.08f * appear.value); alpha = appear.value.coerceIn(0f, 1f); translationX = if (bad) shake.value else 0f }
                        .fillMaxWidth().clip(RoundedCornerShape(18.dp)).background(bg).border(BorderStroke(2.dp, border), RoundedCornerShape(18.dp))
                        .clickable(enabled = !judged) { sel = idx }.padding(horizontal = 16.dp, vertical = 14.dp),
                    contentAlignment = Alignment.Center,
                ) {
                    if (s.arabicOptions) ArabicText(o, if (o.length > 10) 24 else 34, if (c.dark) Color(0xFFBFE8D2) else c.deep)
                    else Text(o, color = c.ink, fontSize = 17.sp, fontWeight = FontWeight.SemiBold, textAlign = TextAlign.Center)
                }
            }
        }
        if (phase == Phase.Ask) Box(Modifier.padding(16.dp)) { Chunky("ПРОВЕРИТЬ", { sel?.let(onCheck) }, Modifier.fillMaxWidth(), c.green, c.greenDark, enabled = sel != null) }
        else Spacer(Modifier.height(160.dp))
    }
}

@Composable
private fun MatchStep(s: Step.Match, onMistake: () -> Unit, onDone: () -> Unit) {
    val c = lc(); val ctx = LocalContext.current
    val left = remember(s) { s.pairs.map { it.first } }
    val right = remember(s) { s.pairs.map { it.second }.shuffled() }
    var selL by remember { mutableStateOf<String?>(null) }
    var selR by remember { mutableStateOf<String?>(null) }
    var matched by remember { mutableStateOf(setOf<String>()) }
    var wrong by remember { mutableStateOf<Pair<String, String>?>(null) }
    val shake = remember { Animatable(0f) }
    LaunchedEffect(wrong) { if (wrong != null) { for (k in 0 until 4) shake.animateTo(if (k % 2 == 0) 12f else -12f, tween(55)); shake.animateTo(0f, tween(55)); delay(60); wrong = null; selL = null; selR = null } }
    LaunchedEffect(selL, selR) {
        val l = selL; val r = selR
        if (l != null && r != null) {
            val ok = s.pairs.any { it.first == l && it.second == r }
            if (ok) { matched = matched + l; selL = null; selR = null }
            else { onMistake(); wrong = l to r }
        }
    }
    LaunchedEffect(matched.size) { if (matched.size == s.pairs.size) { delay(300); onDone() } }
    Column(Modifier.fillMaxSize()) {
        PromptHeader("Найдите пары")
        Row(Modifier.fillMaxWidth().padding(horizontal = 16.dp), horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                left.forEachIndexed { idx, l ->
                    val done = l in matched; val isSel = selL == l; val isBad = wrong?.first == l
                    Tile(done, isSel, isBad, shake.value, idx, onClick = {
                        if (!done && wrong == null) { selL = l; Voice.say(ctx, s.items.firstOrNull { it.ar == l }?.speak ?: l) }
                    }) { ArabicText(l, if (l.length > 8) 22 else 30, if (c.dark) Color(0xFFBFE8D2) else c.deep) }
                }
            }
            Column(Modifier.weight(1f), verticalArrangement = Arrangement.spacedBy(12.dp)) {
                right.forEachIndexed { idx, r ->
                    val done = s.pairs.any { it.second == r && it.first in matched }; val isSel = selR == r; val isBad = wrong?.second == r
                    Tile(done, isSel, isBad, shake.value, idx + 3, onClick = { if (!done && wrong == null) selR = r }) {
                        Text(r, color = c.ink, fontSize = 15.sp, fontWeight = FontWeight.SemiBold, textAlign = TextAlign.Center, lineHeight = 19.sp)
                    }
                }
            }
        }
    }
}

@Composable
private fun Tile(done: Boolean, selected: Boolean, bad: Boolean, shake: Float, idx: Int, onClick: () -> Unit, content: @Composable () -> Unit) {
    val c = lc()
    val border = when { done -> c.green.copy(alpha = 0.3f); bad -> c.red; selected -> c.green; else -> c.cardEdge }
    val bg = when { done -> c.green.copy(alpha = 0.08f); bad -> c.badBg; selected -> c.green.copy(alpha = 0.14f); else -> c.card }
    val appear = remember { Animatable(0f) }
    LaunchedEffect(Unit) { delay(idx * 50L); appear.animateTo(1f, spring(dampingRatio = 0.65f, stiffness = 300f)) }
    val pop by animateFloatAsState(if (selected) 1.06f else if (done) 0.94f else 1f, spring(dampingRatio = 0.45f, stiffness = 500f), label = "tp")
    Box(
        Modifier.fillMaxWidth().height(74.dp).graphicsLayer { alpha = (if (done) 0.45f else 1f) * appear.value.coerceIn(0f, 1f); scaleX = pop * (0.85f + 0.15f * appear.value); scaleY = pop * (0.85f + 0.15f * appear.value); translationX = if (bad) shake else 0f }
            .clip(RoundedCornerShape(18.dp)).background(bg).border(BorderStroke(2.dp, border), RoundedCornerShape(18.dp)).clickable(enabled = !done, onClick = onClick).padding(8.dp),
        contentAlignment = Alignment.Center,
    ) { content() }
}

@Composable
private fun BuildStep(s: Step.Build, phase: Phase, onCheck: (Boolean) -> Unit) {
    val c = lc(); val ctx = LocalContext.current
    var picked by remember(s) { mutableStateOf(listOf<Int>()) }
    val shake = remember { Animatable(0f) }
    LaunchedEffect(phase) { if (phase == Phase.Wrong) { for (k in 0 until 4) shake.animateTo(if (k % 2 == 0) 12f else -12f, tween(55)); shake.animateTo(0f, tween(55)) } }
    Column(Modifier.fillMaxSize()) {
        PromptHeader(s.title)
        Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(horizontal = 16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(20.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(20.dp)).padding(16.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                SpeakButton(s.target.joinToString(" "))
                Column { Text(s.prompt, color = c.ink, fontSize = 19.sp, fontWeight = FontWeight.Bold); if (s.translit.isNotBlank()) Text(s.translit, color = c.sub, fontSize = 13.sp) }
            }
            // answer line (right to left)
            androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
                FlowRowCompat(Modifier.fillMaxWidth().heightIn(min = 92.dp).graphicsLayer { translationX = shake.value }.drawLines(c.cardEdge)) {
                    picked.forEach { bi -> WordChip(s.bank[bi], phase == Phase.Ask) { if (phase == Phase.Ask) picked = picked - bi } }
                }
            }
            androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
                FlowRowCompat(Modifier.fillMaxWidth().padding(top = 8.dp), center = true) {
                    s.bank.forEachIndexed { bi, w -> if (bi in picked) Box(Modifier.alpha(0.0f)) { WordChip(w, false) {} } else WordChip(w, true) { if (phase == Phase.Ask) { picked = picked + bi; Voice.say(ctx, w) } } }
                }
            }
        }
        if (phase == Phase.Ask) Box(Modifier.padding(16.dp)) { Chunky("ПРОВЕРИТЬ", { onCheck(picked.map { s.bank[it] } == s.target) }, Modifier.fillMaxWidth(), c.green, c.greenDark, enabled = picked.isNotEmpty()) }
        else Spacer(Modifier.height(160.dp))
    }
}

@Composable
private fun WordChip(w: String, live: Boolean, onClick: () -> Unit) {
    val c = lc()
    val pop = remember { Animatable(0.7f) }
    LaunchedEffect(Unit) { pop.animateTo(1f, spring(dampingRatio = 0.5f, stiffness = 450f)) }
    Box(Modifier.padding(4.dp).scale(pop.value).clip(RoundedCornerShape(14.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(14.dp)).clickable(enabled = live, onClick = onClick).padding(horizontal = 14.dp, vertical = 8.dp)) {
        ArabicText(w, 24, if (c.dark) Color(0xFFBFE8D2) else c.deep)
    }
}

/** Wrapping row without the experimental FlowRow API. */
@Composable
private fun FlowRowCompat(modifier: Modifier, center: Boolean = false, content: @Composable () -> Unit) {
    androidx.compose.ui.layout.Layout(content, modifier) { measurables, constraints ->
        val ps = measurables.map { it.measure(constraints.copy(minWidth = 0, minHeight = 0)) }
        val rows = ArrayList<List<androidx.compose.ui.layout.Placeable>>()
        var cur = ArrayList<androidx.compose.ui.layout.Placeable>(); var w = 0
        for (p in ps) { if (cur.isNotEmpty() && w + p.width > constraints.maxWidth) { rows += cur; cur = ArrayList(); w = 0 }; cur += p; w += p.width }
        if (cur.isNotEmpty()) rows += cur
        val rh = rows.map { r -> r.maxOf { it.height } }
        val height = (rh.sum()).coerceIn(constraints.minHeight, constraints.maxHeight.coerceAtLeast(constraints.minHeight))
        layout(constraints.maxWidth, height) {
            var y = 0
            rows.forEachIndexed { ri, r ->
                val rowW = r.sumOf { it.width }
                var x = if (layoutDirection == androidx.compose.ui.unit.LayoutDirection.Rtl) constraints.maxWidth - (if (center) (constraints.maxWidth - rowW) / 2 else 0) else (if (center) (constraints.maxWidth - rowW) / 2 else 0)
                r.forEach { p ->
                    if (layoutDirection == androidx.compose.ui.unit.LayoutDirection.Rtl) { x -= p.width; p.placeRelative(x, y) } else { p.placeRelative(x, y); x += p.width }
                }
                y += rh[ri]
            }
        }
    }
}

private fun Modifier.drawLines(color: Color): Modifier = this.drawBehind {
    val gap = 48.dp.toPx()
    var y = gap
    while (y < size.height + 1f) { drawLine(color, androidx.compose.ui.geometry.Offset(0f, y), androidx.compose.ui.geometry.Offset(size.width, y), 2.dp.toPx()); y += gap }
}

@Composable
private fun OutOfHearts(onClose: () -> Unit) {
    val c = lc()
    var left by remember { mutableLongStateOf(LP.msToNextHeart()) }
    LaunchedEffect(Unit) { while (true) { delay(1000); LP.regenHearts(); left = LP.msToNextHeart() } }
    val canBuy = LP.gems >= 350
    Box(Modifier.fillMaxSize().background(c.bg).statusBarsPadding().navigationBarsPadding().padding(24.dp), contentAlignment = Alignment.Center) {
        Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Sakin(140.dp, sad = true)
            Text("Сердца закончились", color = c.ink, fontSize = 26.sp, fontWeight = FontWeight.ExtraBold, textAlign = TextAlign.Center)
            Text("Ошибка стоит сердца. Одно сердце возвращается каждые 30 минут.", color = c.sub, textAlign = TextAlign.Center)
            if (left > 0) Text("Следующее сердце через ${left / 60000}:${"%02d".format(left / 1000 % 60)}", color = c.red, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
            Spacer(Modifier.height(6.dp))
            Chunky(if (canBuy) "СЕРДЦА  ·  350 КРИСТ." else "НУЖНО 350 КРИСТ. (у вас ${LP.gems})", { if (LP.refillHearts()) onClose() }, Modifier.fillMaxWidth(), c.gold, c.goldDark, enabled = canBuy, fontSize = 14)
            Chunky("ВЫЙТИ", onClose, Modifier.fillMaxWidth(), c.red, c.redDark)
        }
    }
}
