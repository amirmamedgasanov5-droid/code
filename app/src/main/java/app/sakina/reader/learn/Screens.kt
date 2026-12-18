package app.sakina.reader.learn

import androidx.compose.animation.*
import androidx.compose.animation.core.*
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.rememberLazyListState
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.Icon
import app.sakina.reader.ui.Text
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.alpha
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.scale
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Brush
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.StrokeCap
import androidx.compose.ui.graphics.drawscope.Stroke
import androidx.compose.ui.graphics.graphicsLayer
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import kotlinx.coroutines.delay
import java.time.LocalDate
import kotlin.math.PI
import kotlin.math.sin

private val tabNames = listOf("Учёба", "Повтор", "Лиги", "Ещё", "Профиль")
private val tabIcons = listOf(Icons.Rounded.Home, Icons.Rounded.FitnessCenter, Icons.Rounded.EmojiEvents, Icons.Rounded.Explore, Icons.Rounded.Person)

/** The home of the app: five tabs, with the learning path first. */
@Composable
fun LearnHome(nav: NavController) {
    val c = lc()
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { LP.init(ctx); Voice.init(ctx) }
    LaunchedEffect(Unit) { while (true) { delay(15000); LP.regenHearts() } }
    var tab by rememberSaveable { mutableIntStateOf(0) }
    if (!LP.onboarded) { Onboarding(); return }
    var picker by rememberSaveable { mutableStateOf(false) }
    var loaded by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { kotlinx.coroutines.withContext(kotlinx.coroutines.Dispatchers.Default) { courses; lessonById("a1"); exerciseIndex("a1") }; loaded = true }
    if (!loaded) { Box(Modifier.fillMaxSize().background(c.bg), contentAlignment = Alignment.Center) { Column(horizontalAlignment = Alignment.CenterHorizontally) { Sakin(110.dp, hop = true); Text("Готовим уроки…", color = c.sub, fontWeight = FontWeight.SemiBold) } }; return }
    Box(Modifier.fillMaxSize()) {
    Column(Modifier.fillMaxSize().background(Brush.verticalGradient(listOf(c.bgTop, c.bg))).statusBarsPadding()) {
        TopStats(nav) { picker = true }
        VoiceBanner()
        Box(Modifier.weight(1f)) {
            AnimatedContent(
                tab,
                transitionSpec = { fadeIn(tween(220)) + slideInVertically(tween(260)) { it / 24 } togetherWith fadeOut(tween(120)) },
                label = "tab",
            ) { t ->
                when (t) {
                    0 -> PathTab(nav)
                    1 -> PracticeTab(nav)
                    2 -> LeaguesTab()
                    3 -> ExploreTab(nav)
                    else -> ProfileTab()
                }
            }
        }
        BottomBar(tab) { tab = it }
    }
    AnimatedVisibility(picker, enter = fadeIn() + slideInVertically { it / 6 }, exit = fadeOut()) { CoursePicker { picker = false; tab = 0 } }
    }
}

@Composable
private fun VoiceBanner() {
    val c = lc(); val ctx = LocalContext.current
    var hide by rememberSaveable { mutableStateOf(false) }
    val pr = Voice.progress
    if (Voice.available || hide) return
    Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 4.dp).clip(RoundedCornerShape(16.dp)).background(c.green.copy(alpha = 0.12f)).border(1.dp, c.green.copy(alpha = 0.4f), RoundedCornerShape(16.dp)).padding(horizontal = 14.dp, vertical = 10.dp), verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) {
            Text("Голос диктора", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 14.sp)
            Text(if (pr != null) "Загрузка ${(pr * 100).toInt()}%" else if (Voice.error) "Не удалось скачать. Проверьте интернет." else "Чтобы слышать буквы, слова и дуа, скачайте голос один раз (63 МБ).", color = c.sub, fontSize = 12.sp)
        }
        if (pr == null) {
            Text("СКАЧАТЬ", color = c.green, fontWeight = FontWeight.ExtraBold, fontSize = 13.sp, modifier = Modifier.clickable { Voice.download(ctx) }.padding(8.dp))
            Icon(Icons.Rounded.Close, "Скрыть", tint = c.sub, modifier = Modifier.size(24.dp).clickable { hide = true })
        }
    }
}

@Composable
private fun CoursePicker(onClose: () -> Unit) {
    val c = lc()
    androidx.activity.compose.BackHandler { onClose() }
    Column(Modifier.fillMaxSize().background(c.bg).statusBarsPadding().navigationBarsPadding().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Text("Выберите курс", color = c.ink, fontSize = 24.sp, fontWeight = FontWeight.ExtraBold, modifier = Modifier.weight(1f))
            Icon(Icons.Rounded.Close, "Закрыть", tint = c.sub, modifier = Modifier.size(32.dp).clip(CircleShape).clickable { onClose() }.padding(4.dp))
        }
        courses.forEachIndexed { i, cd ->
            val on = cd.id == LP.courseId
            val col = Color(cd.color)
            val n = cd.exercises.size; val d = LP.courseDone(cd)
            val a = remember { Animatable(0f) }
            LaunchedEffect(Unit) { delay(i * 80L); a.animateTo(1f, spring(0.7f, 260f)) }
            Box(
                Modifier.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationY = (1 - a.value) * 60f }.fillMaxWidth().clip(RoundedCornerShape(22.dp))
                    .background(Brush.linearGradient(listOf(col, androidx.compose.ui.graphics.lerp(col, Color.Black, 0.3f)))).border(if (on) 3.dp else 0.dp, c.gold, RoundedCornerShape(22.dp))
                    .clickable { LP.chooseCourse(cd.id); onClose() },
            ) {
                ArabicText(cd.glyph, 96, Color.White.copy(alpha = 0.16f), Modifier.align(Alignment.CenterEnd).padding(end = 16.dp))
                Column(Modifier.padding(18.dp)) {
                    Text(cd.title, color = Color.White, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold)
                    Text(cd.subtitle, color = Color.White.copy(alpha = 0.92f), fontSize = 13.sp, modifier = Modifier.padding(end = 70.dp, top = 2.dp))
                    Spacer(Modifier.height(10.dp))
                    Text("$d из $n уроков", color = Color.White, fontSize = 13.sp, fontWeight = FontWeight.Bold)
                    Spacer(Modifier.height(6.dp))
                    Box(Modifier.fillMaxWidth(0.6f).height(8.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.25f))) {
                        Box(Modifier.fillMaxHeight().fillMaxWidth((d / n.toFloat()).coerceAtLeast(0.02f)).clip(CircleShape).background(Color.White))
                    }
                }
            }
        }
    }
}

@Composable
private fun BottomBar(sel: Int, onSel: (Int) -> Unit) {
    val c = lc()
    Row(Modifier.fillMaxWidth().background(c.card).border(BorderStroke(1.dp, c.cardEdge)).navigationBarsPadding().padding(vertical = 6.dp), horizontalArrangement = Arrangement.SpaceAround) {
        tabNames.forEachIndexed { i, n ->
            val on = i == sel
            val sc by animateFloatAsState(if (on) 1.18f else 1f, spring(dampingRatio = 0.4f, stiffness = 380f), label = "ts")
            val lift by animateFloatAsState(if (on) -3f else 0f, spring(dampingRatio = 0.5f, stiffness = 400f), label = "tl")
            Column(Modifier.weight(1f).clip(RoundedCornerShape(14.dp)).clickable { onSel(i) }.padding(vertical = 4.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                Box(Modifier.size(width = 52.dp, height = 32.dp).clip(RoundedCornerShape(12.dp)).background(if (on) c.green.copy(alpha = 0.16f) else Color.Transparent), contentAlignment = Alignment.Center) {
                    Icon(tabIcons[i], n, tint = if (on) c.green else c.sub, modifier = Modifier.size(26.dp).graphicsLayer { scaleX = sc; scaleY = sc; translationY = lift })
                }
                Text(n, color = if (on) c.green else c.sub, fontSize = 11.sp, fontWeight = if (on) FontWeight.ExtraBold else FontWeight.Medium)
            }
        }
    }
}

@Composable
private fun TopStats(nav: NavController, onCourse: () -> Unit) {
    val c = lc()
    LP.tick
    val streakBump = remember { Animatable(1f) }
    LaunchedEffect(LP.streak) { streakBump.snapTo(1.4f); streakBump.animateTo(1f, spring(dampingRatio = 0.35f, stiffness = 300f)) }
    Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 6.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.SpaceBetween) {
        Row(Modifier.clip(RoundedCornerShape(14.dp)).clickable { onCourse() }.padding(end = 8.dp), verticalAlignment = Alignment.CenterVertically) {
            Image(R_LOGO, 34.dp)
            Spacer(Modifier.width(6.dp))
            Text(LP.course.title, color = c.deep.let { if (c.dark) Color(0xFFBFE8D2) else it }, fontWeight = FontWeight.ExtraBold, fontSize = 16.sp, maxLines = 1)
            Icon(Icons.Rounded.KeyboardArrowDown, "Курсы", tint = c.sub)
        }
        Row(horizontalArrangement = Arrangement.spacedBy(2.dp), verticalAlignment = Alignment.CenterVertically) {
            StatChip({ Flame(24.dp, LP.streak > 0, Modifier.scale(streakBump.value)) }, "${LP.streak}", if (LP.streak > 0) Color(0xFFFF8A3D) else c.sub)
            StatChip({ Gem(22.dp) }, "${LP.gems}", Color(0xFF1FA7C9))
            StatChip({ Heart(22.dp, LP.hearts > 0) }, "${LP.hearts}", if (LP.hearts > 0) c.red else c.sub)
        }
    }
}

@Composable
private fun Image(res: Int, size: androidx.compose.ui.unit.Dp) {
    androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(res), null, Modifier.size(size).clip(RoundedCornerShape(9.dp)))
}
private val R_LOGO get() = app.sakina.reader.R.drawable.learn_logo

// ---------------------------------------------------------------- onboarding

@Composable
private fun Onboarding() {
    val c = lc()
    var step by remember { mutableIntStateOf(0) }
    var goal by remember { mutableIntStateOf(20) }
    Box(Modifier.fillMaxSize().background(Brush.verticalGradient(listOf(c.bgTop, c.bg))).statusBarsPadding().navigationBarsPadding()) {
        Twinkle(Modifier.fillMaxSize())
        AnimatedContent(step, transitionSpec = { (slideInHorizontally(spring(0.8f, 300f)) { it } + fadeIn()) togetherWith (slideOutHorizontally { -it / 2 } + fadeOut()) }, label = "ob") { s ->
            if (s == 0) Column(Modifier.fillMaxSize().padding(28.dp), horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Center) {
                Sakin(190.dp, hop = true)
                Spacer(Modifier.height(18.dp))
                Text("Sakina Learn", color = c.ink, fontSize = 34.sp, fontWeight = FontWeight.ExtraBold)
                Text("Учите арабский, читайте Коран по словам и понимайте свой намаз. Пять минут в день.", color = c.sub, fontSize = 17.sp, textAlign = TextAlign.Center, modifier = Modifier.padding(top = 10.dp))
                Spacer(Modifier.height(36.dp))
                Chunky("НАЧАТЬ", { step = 1 }, Modifier.fillMaxWidth(), c.green, c.greenDark)
            } else Column(Modifier.fillMaxSize().padding(24.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                Spacer(Modifier.height(20.dp))
                Sakin(110.dp, hop = true)
                Text("Выберите цель на день", color = c.ink, fontSize = 28.sp, fontWeight = FontWeight.ExtraBold, modifier = Modifier.padding(top = 10.dp))
                Text("Её можно изменить в профиле.", color = c.sub, fontSize = 15.sp)
                Spacer(Modifier.height(20.dp))
                listOf(10 to "Лёгкая  ·  около 3 минут", 20 to "Обычная  ·  около 6 минут", 30 to "Серьёзная  ·  около 10 минут", 50 to "Интенсивная  ·  около 16 минут").forEachIndexed { i, (g, label) ->
                    val on = goal == g
                    val a = remember { Animatable(0f) }
                    LaunchedEffect(Unit) { delay(i * 90L); a.animateTo(1f, spring(0.7f, 260f)) }
                    Row(
                        Modifier.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationX = (1 - a.value) * 100f }.padding(vertical = 5.dp).fillMaxWidth().clip(RoundedCornerShape(18.dp))
                            .background(if (on) c.green.copy(alpha = 0.14f) else c.card).border(2.dp, if (on) c.green else c.cardEdge, RoundedCornerShape(18.dp)).clickable { goal = g }.padding(16.dp),
                        verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.SpaceBetween,
                    ) {
                        Text(label, color = c.ink, fontWeight = FontWeight.Bold, fontSize = 16.sp)
                        Text("$g XP", color = if (on) c.green else c.sub, fontWeight = FontWeight.ExtraBold, fontSize = 16.sp)
                    }
                }
                Spacer(Modifier.weight(1f))
                Chunky("ДАЛЬШЕ", { LP.chooseGoal(goal) }, Modifier.fillMaxWidth(), c.green, c.greenDark)
            }
        }
    }
}

// ---------------------------------------------------------------- path

private sealed class Row_ {
    class Header(val unit: UnitDef, val index: Int) : Row_()
    class Node(val lesson: LessonDef, val unit: UnitDef, val globalIndex: Int) : Row_()
    class End : Row_()
}

@Composable
private fun PathTab(nav: NavController) {
    val c = lc()
    val rows = remember(LP.courseId) {
        val l = ArrayList<Row_>(); var g = 0
        LP.course.units.forEachIndexed { ui, u -> l += Row_.Header(u, ui); u.lessons.forEach { l += Row_.Node(it, u, g++) } }
        l += Row_.End(); l
    }
    val state = rememberLazyListState()
    val cur = LP.current
    LaunchedEffect(LP.courseId) { val idx = rows.indexOfFirst { it is Row_.Node && it.lesson.id == cur?.id }; state.scrollToItem(if (idx > 1) idx - 2 else 0) }
    var picked by remember { mutableStateOf<LessonDef?>(null) }
    Box(Modifier.fillMaxSize()) {
        Twinkle(Modifier.fillMaxSize())
        LazyColumn(state = state, modifier = Modifier.fillMaxSize(), contentPadding = PaddingValues(bottom = 40.dp, top = 6.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            rows.forEachIndexed { idx, r ->
                item(key = idx) {
                    when (r) {
                        is Row_.Header -> UnitHeader(r.unit, r.index)
                        is Row_.Node -> PathNode(r, cur?.id == r.lesson.id) { if (r.lesson.kind == Kind.LINK) nav.navigate(r.lesson.link!!) else picked = r.lesson }
                        is Row_.End -> Column(Modifier.fillMaxWidth().padding(top = 30.dp), horizontalAlignment = Alignment.CenterHorizontally) {
                            Sakin(90.dp, hop = true)
                            Text("Скоро появятся новые разделы", color = c.sub, fontWeight = FontWeight.SemiBold)
                        }
                    }
                }
            }
        }
        // lesson sheet
        AnimatedVisibility(picked != null, enter = fadeIn(), exit = fadeOut()) {
            Box(Modifier.fillMaxSize().background(Color.Black.copy(alpha = 0.45f)).clickable(indication = null, interactionSource = remember { MutableInteractionSource() }) { picked = null })
        }
        val p = picked
        AnimatedVisibility(p != null, Modifier.align(Alignment.BottomCenter), enter = slideInVertically(spring(0.75f, 380f)) { it } + fadeIn(), exit = slideOutVertically { it } + fadeOut()) {
            if (p != null) LessonSheet(p, onStart = { picked = null; nav.navigate("learnLesson/${p.id}") })
            else Spacer(Modifier.height(1.dp))
        }
    }
}

@Composable
private fun UnitHeader(u: UnitDef, index: Int) {
    val c = lc()
    val col = Color(u.color)
    val appear = remember { Animatable(0f) }
    LaunchedEffect(Unit) { appear.animateTo(1f, tween(500, easing = FastOutSlowInEasing)) }
    val done = u.lessons.count { LP.isDone(it) }
    Box(
        Modifier.graphicsLayer { alpha = appear.value; translationY = (1 - appear.value) * 40f }.padding(horizontal = 16.dp, vertical = 14.dp).fillMaxWidth().clip(RoundedCornerShape(24.dp))
            .background(Brush.linearGradient(listOf(col, androidx.compose.ui.graphics.lerp(col, Color.Black, 0.28f)))),
    ) {
        ArabicText(u.lessons.first().glyph, 84, Color.White.copy(alpha = 0.14f), Modifier.align(Alignment.CenterEnd).padding(end = 14.dp))
        Column(Modifier.padding(18.dp)) {
            Text("РАЗДЕЛ ${index + 1}", color = Color.White.copy(alpha = 0.8f), fontSize = 12.sp, fontWeight = FontWeight.ExtraBold, letterSpacing = 1.5.sp)
            Text(u.title, color = Color.White, fontSize = 22.sp, fontWeight = FontWeight.ExtraBold)
            Text(u.subtitle, color = Color.White.copy(alpha = 0.9f), fontSize = 13.sp, lineHeight = 18.sp, modifier = Modifier.padding(top = 2.dp, end = 70.dp))
            Spacer(Modifier.height(10.dp))
            Box(Modifier.fillMaxWidth(0.5f).height(8.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.25f))) {
                val f by animateFloatAsState(done / u.lessons.size.toFloat(), tween(800), label = "uh")
                Box(Modifier.fillMaxHeight().fillMaxWidth(f.coerceAtLeast(0.02f)).clip(CircleShape).background(Color.White))
            }
        }
    }
}

@Composable
private fun PathNode(r: Row_.Node, isCurrent: Boolean, onClick: () -> Unit) {
    val c = lc()
    val id = r.lesson.id
    val isLink = r.lesson.kind == Kind.LINK
    val done = LP.isDone(r.lesson)
    val open = LP.unlocked(id)
    val stars = LP.done[id] ?: 0
    val col = Color(r.unit.color)
    val dx = (sin(r.globalIndex * 0.95) * 78).toFloat()
    val src = remember { MutableInteractionSource() }
    val pressed by src.collectIsPressedAsState()
    val dy by animateDpAsState(if (pressed && open) 6.dp else 0.dp, spring(0.5f, 900f), label = "nd")
    val inf = rememberInfiniteTransition(label = "node")
    val pulse by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(1300, easing = FastOutSlowInEasing), RepeatMode.Restart), label = "p")
    val bob by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(700, easing = FastOutSlowInEasing), RepeatMode.Reverse), label = "bob")
    val appear = remember { Animatable(0f) }
    LaunchedEffect(Unit) { delay((r.globalIndex % 6) * 60L); appear.animateTo(1f, spring(0.55f, 260f)) }
    val face = when { done -> c.gold; open -> col; else -> c.locked }
    val lip = when { done -> c.goldDark; open -> androidx.compose.ui.graphics.lerp(col, Color.Black, 0.35f); else -> c.lockedDark }
    Box(Modifier.fillMaxWidth().height(if (isCurrent) 128.dp else 104.dp), contentAlignment = Alignment.Center) {
        Box(Modifier.graphicsLayer { translationX = dx * density; scaleX = appear.value; scaleY = appear.value; alpha = appear.value.coerceIn(0f, 1f) }, contentAlignment = Alignment.Center) {
            if (isCurrent) {
                Canvas(Modifier.size(120.dp)) {
                    val rad = (44.dp.toPx()) + pulse * 18.dp.toPx()
                    drawCircle(col.copy(alpha = (1f - pulse) * 0.5f), rad, style = Stroke(4.dp.toPx()))
                }
                Box(Modifier.align(Alignment.TopCenter).offset(y = (-6 - bob * 6).dp).clip(RoundedCornerShape(12.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(12.dp)).padding(horizontal = 12.dp, vertical = 5.dp)) {
                    Text("СТАРТ", color = col, fontWeight = FontWeight.ExtraBold, fontSize = 13.sp, letterSpacing = 1.sp)
                }
                Sakin(66.dp, Modifier.align(Alignment.Center).offset(x = if (dx >= 0) (-104).dp else 104.dp, y = 8.dp), hop = true)
            }
            Box(Modifier.size(78.dp).clickable(src, null, enabled = open) { onClick() }) {
                Box(Modifier.size(78.dp, 72.dp).align(Alignment.BottomCenter).clip(CircleShape).background(lip))
                Box(Modifier.size(72.dp).offset(y = dy).clip(CircleShape).background(face), contentAlignment = Alignment.Center) {
                    Box(Modifier.align(Alignment.TopCenter).padding(top = 6.dp).size(width = 34.dp, height = 8.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.28f)))
                    if (open) ArabicText(r.lesson.glyph, when { r.lesson.glyph.length > 4 -> 15; r.lesson.glyph.length > 2 -> 20; else -> 36 }, Color.White)
                    else Icon(Icons.Rounded.Lock, "Закрыто", tint = c.sub, modifier = Modifier.size(30.dp))
                }
            }
            if (done) Row(Modifier.align(Alignment.BottomCenter).offset(y = 12.dp), horizontalArrangement = Arrangement.spacedBy(1.dp)) {
                repeat(3) { Icon(Icons.Rounded.Star, null, tint = if (it < stars) c.gold else c.locked, modifier = Modifier.size(15.dp)) }
            }
        }
    }
}

@Composable
private fun LessonSheet(l: LessonDef, onStart: () -> Unit) {
    val c = lc()
    val u = unitOf(l.id)
    val col = Color(u?.color ?: 0xFFC99A2E)
    val open = LP.unlocked(l.id)
    val done = LP.isDone(l)
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(topStart = 28.dp, topEnd = 28.dp)).background(c.card).navigationBarsPadding().padding(20.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Box(Modifier.align(Alignment.CenterHorizontally).size(width = 44.dp, height = 5.dp).clip(CircleShape).background(c.cardEdge))
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            Box(Modifier.size(64.dp).clip(CircleShape).background(col), contentAlignment = Alignment.Center) { ArabicText(l.glyph, if (l.glyph.length > 3) 16 else 28, Color.White) }
            Column {
                Text(u?.title ?: "", color = col, fontWeight = FontWeight.ExtraBold, fontSize = 12.sp, letterSpacing = 1.sp)
                Text(l.title, color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 22.sp)
                Text(when (l.kind) { Kind.LETTERS -> "Буквы и звуки"; Kind.VOWELS -> "Огласовки и знаки"; Kind.WORDS -> "Слова"; Kind.SENTENCES -> "Фразы и предложения"; Kind.QURAN -> "Коран по словам"; Kind.QUIZ -> "Викторина"; Kind.LINK -> "Чтение" }, color = c.sub, fontSize = 14.sp)
            }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalAlignment = Alignment.CenterVertically) {
            Icon(Icons.Rounded.Bolt, null, tint = c.gold, modifier = Modifier.size(20.dp)); Text(if (done) "+8 XP за повторение" else "+10 XP  ·  +5 за урок без ошибок", color = c.sub, fontSize = 14.sp)
        }
        if (LP.hearts <= 0) Text("Сердец нет. Пройдите повторение, чтобы получить одно.", color = c.red, fontSize = 13.sp, fontWeight = FontWeight.SemiBold)
        Chunky(if (done) "ПОВТОРИТЬ УРОК" else "СТАРТ", onStart, Modifier.fillMaxWidth(), col, androidx.compose.ui.graphics.lerp(col, Color.Black, 0.35f), enabled = open && LP.hearts > 0)
    }
}

// ---------------------------------------------------------------- practice

@Composable
private fun PracticeTab(nav: NavController) {
    val c = lc()
    val seen = LP.seen.values.sortedBy { it.level }
    val due = LP.dueCount()
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
        Text("Повтор", color = c.ink, fontSize = 28.sp, fontWeight = FontWeight.ExtraBold)
        Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(Brush.linearGradient(listOf(Color(0xFFC99A2E), Color(0xFF8A6618)))).padding(20.dp)) {
            Row(verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text("Интервальное повторение", color = Color.White.copy(alpha = 0.85f), fontSize = 12.sp, fontWeight = FontWeight.ExtraBold, letterSpacing = 1.sp)
                    Text(if (seen.isEmpty()) "Слов пока нет" else "К повтору: $due", color = Color.White, fontSize = 26.sp, fontWeight = FontWeight.ExtraBold)
                    Text("Слова возвращаются как раз перед тем, как вы начнёте их забывать.", color = Color.White.copy(alpha = 0.9f), fontSize = 13.sp, lineHeight = 18.sp, modifier = Modifier.padding(top = 4.dp))
                }
                Sakin(88.dp, hop = true)
            }
            Spacer(Modifier.height(14.dp))
            Chunky("НАЧАТЬ ПОВТОР", { nav.navigate("learnPractice") }, Modifier.fillMaxWidth(), Color.White, Color(0xFFF3E6C4), content = Color(0xFF8A6618), enabled = seen.size >= 4)
            if (seen.size < 4) Text("Пройдите урок, чтобы открыть повторение.", color = Color.White.copy(alpha = 0.85f), fontSize = 12.sp, modifier = Modifier.padding(top = 8.dp))
        }
        Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            MiniStat("Слов встречено", "${seen.size}", Icons.Rounded.AutoStories, c.green, Modifier.weight(1f))
            MiniStat("Крепкие", "${seen.count { it.level >= 4 }}", Icons.Rounded.Shield, c.gold, Modifier.weight(1f))
            MiniStat("Сердца", "${LP.hearts}/5", Icons.Rounded.Favorite, c.red, Modifier.weight(1f))
        }
        if (seen.isNotEmpty()) {
            Text("Ваши слова", color = c.ink, fontSize = 20.sp, fontWeight = FontWeight.ExtraBold)
            seen.take(60).forEachIndexed { i, s ->
                val a = remember { Animatable(0f) }
                LaunchedEffect(Unit) { delay((i % 12) * 40L); a.animateTo(1f, tween(350)) }
                Row(Modifier.graphicsLayer { alpha = a.value; translationY = (1 - a.value) * 24f }.fillMaxWidth().clip(RoundedCornerShape(16.dp)).background(c.card).border(1.5.dp, c.cardEdge, RoundedCornerShape(16.dp)).padding(horizontal = 14.dp, vertical = 10.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                    ArabicText(s.item.ar, if (s.item.ar.length > 10) 20 else 26, if (c.dark) Color(0xFFBFE8D2) else c.deep, Modifier.widthIn(min = 70.dp, max = 140.dp))
                    Column(Modifier.weight(1f)) {
                        Text(if (s.item.tr.isNotBlank() && s.item.en.length > 30) s.item.tr else s.item.en, color = c.ink, fontWeight = FontWeight.SemiBold, fontSize = 14.sp, maxLines = 2)
                        if (s.item.tr.isNotBlank() && s.item.en.length <= 30) Text(s.item.tr, color = c.sub, fontSize = 12.sp)
                    }
                    Row(horizontalArrangement = Arrangement.spacedBy(3.dp)) { repeat(5) { k -> Box(Modifier.size(8.dp).clip(CircleShape).background(if (k < s.level) c.green else c.cardEdge)) } }
                }
            }
        }
        Spacer(Modifier.height(12.dp))
    }
}

@Composable
private fun MiniStat(label: String, value: String, icon: ImageVector, tint: Color, modifier: Modifier) {
    val c = lc()
    Column(modifier.clip(RoundedCornerShape(18.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(18.dp)).padding(12.dp), horizontalAlignment = Alignment.CenterHorizontally) {
        Icon(icon, null, tint = tint, modifier = Modifier.size(26.dp))
        Text(value, color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 20.sp)
        Text(label, color = c.sub, fontSize = 12.sp)
    }
}

// ---------------------------------------------------------------- leagues + quests

private class League(val name: String, val color: Color)
private val leagueTiers = listOf(
    League("Семя", Color(0xFFA7B59A)), League("Росток", Color(0xFF58B368)), League("Олива", Color(0xFF8A9A3B)), League("Пальма", Color(0xFF2E9E8F)),
    League("Гранат", Color(0xFFC25B7A)), League("Жемчуг", Color(0xFF9FB4D9)), League("Полумесяц", Color(0xFFD9A62B)), League("Звезда", Color(0xFF8E6BD0)),
)

@Composable
private fun LeaguesTab() {
    val c = lc()
    val week = LP.calWeekXp()
    val ctx0 = LocalContext.current
    remember { app.sakina.reader.cloud.Leagues.init(ctx0) }
    val tier = app.sakina.reader.cloud.Leagues.tier
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
        Text("Лиги", color = c.ink, fontSize = 28.sp, fontWeight = FontWeight.ExtraBold)
        // tier row
        androidx.compose.foundation.lazy.LazyRow(horizontalArrangement = Arrangement.spacedBy(10.dp), contentPadding = PaddingValues(vertical = 4.dp)) {
            leagueTiers.forEachIndexed { i, l ->
                item {
                    val inf = rememberInfiniteTransition(label = "lt")
                    val sh by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(2600, delayMillis = i * 120, easing = LinearEasing)), label = "sh")
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Box(Modifier.size(64.dp).graphicsLayer { scaleX = if (i == tier) 1.1f else 1f; scaleY = if (i == tier) 1.1f else 1f }.clip(CircleShape).background(if (i <= tier) Brush.linearGradient(listOf(l.color, androidx.compose.ui.graphics.lerp(l.color, Color.Black, 0.3f))) else Brush.linearGradient(listOf(c.locked, c.lockedDark))), contentAlignment = Alignment.Center) {
                            if (i <= tier) Icon(Icons.Rounded.EmojiEvents, null, tint = Color.White, modifier = Modifier.size(32.dp).graphicsLayer { rotationZ = sin(sh * 2 * PI).toFloat() * 8f })
                            else Icon(Icons.Rounded.Lock, null, tint = c.sub, modifier = Modifier.size(22.dp))
                        }
                        Text(l.name, color = if (i == tier) c.ink else c.sub, fontSize = 11.sp, fontWeight = if (i == tier) FontWeight.ExtraBold else FontWeight.Medium, modifier = Modifier.padding(top = 4.dp))
                    }
                }
            }
        }
        LeagueBoard(tier, week)
        WeekChart()
        QuestsCard()
        Spacer(Modifier.height(10.dp))
    }
}

private val avatarColors = listOf(0xFF58B368, 0xFF2E9E8F, 0xFF4F86D9, 0xFF8E6BD0, 0xFFC25B7A, 0xFFD9A62B, 0xFFE0793B, 0xFF8A9A3B, 0xFF5C6BC0, 0xFF26A69A, 0xFFAB5E3B, 0xFF607D8B).map { Color(it) }
private val avatarIcons = listOf(Icons.Rounded.Star, Icons.Rounded.Bolt, Icons.Rounded.Favorite, Icons.Rounded.MenuBook, Icons.Rounded.WbSunny, Icons.Rounded.NightsStay,
    Icons.Rounded.Eco, Icons.Rounded.Spa, Icons.Rounded.Public, Icons.Rounded.Flag, Icons.Rounded.Lightbulb, Icons.Rounded.Shield)

@Composable
private fun Avatar(i: Int, size: androidx.compose.ui.unit.Dp, ring: Boolean = false) {
    val k = i.coerceIn(0, avatarColors.lastIndex)
    Box(Modifier.size(size).clip(CircleShape).background(Brush.linearGradient(listOf(avatarColors[k], androidx.compose.ui.graphics.lerp(avatarColors[k], Color.Black, 0.25f)))).then(if (ring) Modifier.border(3.dp, Color.White, CircleShape) else Modifier), contentAlignment = Alignment.Center) {
        Icon(avatarIcons[k], null, tint = Color.White, modifier = Modifier.size(size * 0.55f))
    }
}

@Composable
private fun ZoneBand(text: String, color: Color, up: Boolean) {
    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(10.dp)).background(color.copy(alpha = 0.14f)).padding(horizontal = 12.dp, vertical = 6.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(8.dp)) {
        Icon(if (up) Icons.Rounded.KeyboardDoubleArrowUp else Icons.Rounded.KeyboardDoubleArrowDown, null, tint = color, modifier = Modifier.size(20.dp))
        Text(text, color = color, fontWeight = FontWeight.ExtraBold, fontSize = 13.sp)
    }
}

@Composable
private fun LeagueBoard(tier: Int, week: Int) {
    val c = lc()
    val ctx = LocalContext.current
    val L = app.sakina.reader.cloud.Leagues
    val A = app.sakina.reader.cloud.Account
    LaunchedEffect(Unit) { A.init(ctx); L.init(ctx) }
    LaunchedEffect(A.email, week) { if (A.available && A.email != null) L.refresh(ctx, week) }
    val me = runCatching { com.google.firebase.auth.FirebaseAuth.getInstance().currentUser?.uid }.getOrNull()
    val lg = leagueTiers[tier]
    val red = Color(0xFFD9534F)
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
            Box(Modifier.size(56.dp).clip(CircleShape).background(Brush.linearGradient(listOf(lg.color, androidx.compose.ui.graphics.lerp(lg.color, Color.Black, 0.3f)))), contentAlignment = Alignment.Center) { Icon(Icons.Rounded.EmojiEvents, null, tint = Color.White, modifier = Modifier.size(30.dp)) }
            Column(Modifier.weight(1f)) {
                Text("Лига «${lg.name}»", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 20.sp)
                Text("Ваш XP за неделю: $week. До конца недели: ${L.daysLeft()} дн.", color = c.sub, fontSize = 13.sp)
            }
        }
        L.result?.let { r ->
            Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(14.dp)).background(c.gold.copy(alpha = 0.18f)).padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(r, color = c.ink, fontSize = 13.sp, fontWeight = FontWeight.SemiBold, modifier = Modifier.weight(1f))
                androidx.compose.material3.TextButton({ L.result = null }) { Text("Ок", color = c.green) }
            }
        }
        when {
            !A.available -> Text("Облако пока не подключено, поэтому таблицы нет.", color = c.sub, fontSize = 13.sp)
            A.email == null -> Text("Чтобы соревноваться, войдите в аккаунт: Ещё, затем Настройки, затем Аккаунт.", color = c.sub, fontSize = 13.sp)
            else -> {
                Text("Аватарка", color = c.sub, fontSize = 12.sp, fontWeight = FontWeight.Bold)
                androidx.compose.foundation.lazy.LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    items(app.sakina.reader.cloud.Leagues.AVATARS) { i -> Box(Modifier.clickable { L.pickAvatar(i); L.refresh(ctx, week, force = true) }) { Avatar(i, 40.dp, ring = i == L.avatar) } }
                }
                val rows = L.rivals
                val up = L.promoteCount(tier, rows.size); val down = L.demoteCount(tier, rows.size)
                if (L.loading && rows.isEmpty()) Text("Загружаем таблицу…", color = c.sub, fontSize = 13.sp)
                L.error?.let { Text(it, color = c.sub, fontSize = 13.sp) }
                rows.forEachIndexed { i, r ->
                    if (up > 0 && i == 0) ZoneBand("Зона повышения: первые $up", c.green, true)
                    if (i == up && up > 0 && i < rows.size - down) Text("Остаются в лиге", color = c.sub, fontSize = 12.sp, fontWeight = FontWeight.Bold, modifier = Modifier.padding(top = 4.dp))
                    if (down > 0 && i == rows.size - down) ZoneBand("Зона понижения: последние $down", red, false)
                    val mine = r.uid == me
                    Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(16.dp)).background(if (mine) c.green.copy(alpha = 0.14f) else Color.Transparent).padding(horizontal = 10.dp, vertical = 8.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                        Text("${i + 1}", color = if (i < up) c.green else if (down > 0 && i >= rows.size - down) red else c.sub, fontWeight = FontWeight.ExtraBold, modifier = Modifier.width(26.dp))
                        Avatar(if (mine) L.avatar else r.av, 40.dp)
                        Text(if (mine) "${r.name} (вы)" else r.name, color = c.ink, fontWeight = if (mine) FontWeight.ExtraBold else FontWeight.SemiBold, modifier = Modifier.weight(1f), maxLines = 1)
                        Text("${r.xp} XP", color = if (mine) c.green else c.sub, fontWeight = FontWeight.ExtraBold)
                    }
                }
                if (rows.size < 3 && !L.loading) Text("Пока в лиге мало учеников, зоны повышения и понижения появятся, когда соберётся хотя бы три. Позовите друзей.", color = c.sub, fontSize = 12.sp)
                else if (rows.isNotEmpty()) Text(if (tier >= L.TOP) "Это высшая лига: здесь держатся лучшие." else "В конце недели верх таблицы поднимается, низ опускается. Чем выше лига, тем меньше мест в зоне повышения.", color = c.sub, fontSize = 12.sp)
                androidx.compose.material3.TextButton({ L.refresh(ctx, week, force = true) }) { Text("Обновить", color = c.green) }
            }
        }
    }
}

@Composable
private fun WeekChart() {
    val c = lc()
    val t = LocalDate.now()
    val vals = (6 downTo 0).map { LP.dayXp[t.minusDays(it.toLong()).toString()] ?: 0 }
    val mx = maxOf(vals.max(), LP.goal)
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp)) {
        Text("XP за неделю", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        Text("${vals.sum()} XP  ·  цель дня ${LP.goal}", color = c.sub, fontSize = 13.sp)
        Spacer(Modifier.height(12.dp))
        Row(Modifier.fillMaxWidth().height(120.dp), horizontalArrangement = Arrangement.SpaceBetween, verticalAlignment = Alignment.Bottom) {
            vals.forEachIndexed { i, v ->
                val h by animateFloatAsState(v / mx.toFloat(), tween(700, delayMillis = i * 70, easing = FastOutSlowInEasing), label = "bar")
                Column(horizontalAlignment = Alignment.CenterHorizontally, verticalArrangement = Arrangement.Bottom, modifier = Modifier.weight(1f).fillMaxHeight()) {
                    Text("$v", color = c.sub, fontSize = 10.sp)
                    Box(Modifier.width(22.dp).fillMaxHeight(h.coerceAtLeast(0.03f) * 0.8f).clip(RoundedCornerShape(8.dp)).background(if (v >= LP.goal) c.gold else c.green))
                    Text(t.minusDays((6 - i).toLong()).dayOfWeek.name.take(1), color = c.sub, fontSize = 11.sp, fontWeight = FontWeight.SemiBold)
                }
            }
        }
    }
}

@Composable
private fun QuestsCard() {
    val c = lc()
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Text("Задания дня", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        LP.quests.forEach { q ->
            val p = q.progress().coerceAtMost(q.goal)
            val claimed = LP.questClaimed(q)
            val can = !claimed && p >= q.goal
            val f by animateFloatAsState(p / q.goal.toFloat(), tween(800), label = "q")
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Box(Modifier.size(44.dp).clip(CircleShape).background(if (p >= q.goal) c.gold else c.cardEdge), contentAlignment = Alignment.Center) { Icon(if (p >= q.goal) Icons.Rounded.Check else Icons.Rounded.Flag, null, tint = Color.White) }
                Column(Modifier.weight(1f)) {
                    Text(q.title, color = c.ink, fontWeight = FontWeight.Bold)
                    Box(Modifier.padding(top = 6.dp).fillMaxWidth().height(10.dp).clip(CircleShape).background(c.cardEdge)) { Box(Modifier.fillMaxHeight().fillMaxWidth(f.coerceAtLeast(0.02f)).clip(CircleShape).background(c.gold)) }
                    Text("$p / ${q.goal}", color = c.sub, fontSize = 11.sp, modifier = Modifier.padding(top = 3.dp))
                }
                if (claimed) Text("Готово", color = c.green, fontWeight = FontWeight.ExtraBold)
                else Box(Modifier.width(96.dp)) { Chunky(if (can) "ЗАБРАТЬ ${q.reward}" else "${q.reward} крист.", { LP.claimQuest(q) }, Modifier.fillMaxWidth(), c.gold, c.goldDark, enabled = can, height = 40.dp, radius = 14.dp, fontSize = 12) }
            }
        }
    }
}

// ---------------------------------------------------------------- explore

private class Exp(val title: String, val sub: String, val route: String, val icon: ImageVector, val color: Long)

private val exploreItems = listOf(
    Exp("Читать Коран", "Текст, чтение по словам, звук", "home", Icons.Rounded.MenuBook, 0xFFC99A2E),
    Exp("Учитель Корана", "Учимся читать Коран шаг за шагом", "teacher", Icons.Rounded.School, 0xFF4F7DDB),
    Exp("Арабская грамматика", "82 урока грамматики", "grammar", Icons.Rounded.Translate, 0xFF8E6BD0),
    Exp("Руководство по намазу", "Как совершать намаз по шагам", "salah", Icons.Rounded.SelfImprovement, 0xFF2E9E8F),
    Exp("Понимай свой намаз", "13 уроков о значении слов намаза", "understand", Icons.Rounded.Hearing, 0xFFC25B7A),
    Exp("Чётки", "Зикр со счётчиком и целью", "tasbih", Icons.Rounded.RadioButtonChecked, 0xFFB58A2E),
    Exp("Личности ислама", "Пророки, сподвижники и учёные", "people", Icons.Rounded.Hub, 0xFFD9962B),
    Exp("Чтение с наставником", "Читайте суру по словам", "mentor", Icons.Rounded.AutoStories, 0xFF8A6618),
)

@Composable
private fun ExploreTab(nav: NavController) {
    val c = lc()
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        app.sakina.reader.ui.CalligraphyBanner("وَقُل رَّبِّ زِدْنِي عِلْمًا", "«Скажи: Господи, приумножь мои знания» (20:114)")
        Text("Ещё", color = c.ink, fontSize = 28.sp, fontWeight = FontWeight.ExtraBold)
        Text("Глубокие материалы из полной «Сакины».", color = c.sub, fontSize = 14.sp)
        exploreItems.forEachIndexed { i, e ->
            val a = remember { Animatable(0f) }
            LaunchedEffect(Unit) { delay(i * 70L); a.animateTo(1f, spring(0.7f, 260f)) }
            val src = remember { MutableInteractionSource() }
            val pr by src.collectIsPressedAsState()
            val dy by animateDpAsState(if (pr) 4.dp else 0.dp, spring(0.5f, 900f), label = "ed")
            Box(Modifier.graphicsLayer { alpha = a.value.coerceIn(0f, 1f); translationX = (1 - a.value) * 90f }.fillMaxWidth().clickable(src, null) { nav.navigate(e.route) }) {
                Box(Modifier.matchParentSize().padding(top = 4.dp).clip(RoundedCornerShape(22.dp)).background(c.cardEdge))
                Row(Modifier.fillMaxWidth().offset(y = dy).clip(RoundedCornerShape(22.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(22.dp)).padding(16.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
                    Box(Modifier.size(54.dp).clip(RoundedCornerShape(16.dp)).background(Color(e.color)), contentAlignment = Alignment.Center) { Icon(e.icon, null, tint = Color.White, modifier = Modifier.size(30.dp)) }
                    Column(Modifier.weight(1f)) { Text(e.title, color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 17.sp); Text(e.sub, color = c.sub, fontSize = 13.sp) }
                    Icon(Icons.Rounded.ChevronRight, null, tint = c.sub)
                }
            }
        }
        Row(Modifier.fillMaxWidth().clip(RoundedCornerShape(16.dp)).background(c.gold.copy(alpha = 0.14f)).padding(14.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            Icon(Icons.Rounded.Info, null, tint = c.goldDark)
            Text("Эти разделы перенесены из основного приложения «Сакина». Тексты написаны без проверки знающим человеком.", color = c.ink, fontSize = 12.sp, lineHeight = 17.sp)
        }
    }
}

// ---------------------------------------------------------------- profile

@Composable
private fun ProfileTab() {
    val c = lc()
    val level = LP.xp / 100 + 1
    val into = LP.xp % 100
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
        Box(Modifier.fillMaxWidth().clip(RoundedCornerShape(28.dp)).background(Brush.linearGradient(listOf(Color(0xFFC99A2E), Color(0xFF8A6618)))).padding(20.dp)) {
            Twinkle(Modifier.matchParentSize(), 18)
            Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(16.dp)) {
                Sakin(100.dp, hop = true)
                Column(Modifier.weight(1f)) {
                    Text("Уровень $level", color = Color.White, fontSize = 28.sp, fontWeight = FontWeight.ExtraBold)
                    Text("Всего ${LP.xp} XP", color = Color.White.copy(alpha = 0.9f), fontSize = 14.sp)
                    val f by animateFloatAsState(into / 100f, tween(900), label = "lv")
                    Box(Modifier.padding(top = 10.dp).fillMaxWidth().height(10.dp).clip(CircleShape).background(Color.White.copy(alpha = 0.25f))) { Box(Modifier.fillMaxHeight().fillMaxWidth(f.coerceAtLeast(0.03f)).clip(CircleShape).background(Color(0xFFFFD86B))) }
                    Text("${100 - into} XP до уровня ${level + 1}", color = Color.White.copy(alpha = 0.85f), fontSize = 12.sp, modifier = Modifier.padding(top = 4.dp))
                }
            }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            BigStat("Дней подряд", "${LP.streak}", Modifier.weight(1f)) { Flame(26.dp, LP.streak > 0) }
            BigStat("Кристаллы", "${LP.gems}", Modifier.weight(1f)) { Gem(24.dp) }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
            BigStat("Уроки", "${LP.finished}/${LP.course.exercises.size}", Modifier.weight(1f)) { Icon(Icons.Rounded.School, null, tint = c.green, modifier = Modifier.size(24.dp)) }
            BigStat("Слов встречено", "${LP.seen.size}", Modifier.weight(1f)) { Icon(Icons.Rounded.AutoStories, null, tint = c.gold, modifier = Modifier.size(24.dp)) }
        }
        StreakCalendar()
        GoalPicker()
        Shop()
        Badges()
        SettingsCard()
        Text("Sakina Learn  ·  0.1.0-beta4", color = c.sub, fontSize = 12.sp, textAlign = TextAlign.Center, modifier = Modifier.fillMaxWidth())
        Spacer(Modifier.height(8.dp))
    }
}

@Composable
private fun BigStat(label: String, value: String, modifier: Modifier, icon: @Composable () -> Unit) {
    val c = lc()
    Row(modifier.clip(RoundedCornerShape(20.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(20.dp)).padding(14.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
        icon()
        Column { Text(value, color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 22.sp); Text(label, color = c.sub, fontSize = 12.sp) }
    }
}

@Composable
private fun StreakCalendar() {
    val c = lc()
    val today = LocalDate.now()
    val start = today.minusDays(((today.dayOfWeek.value - 1) + 7 * 4).toLong())
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp)) {
        Text("Календарь серии", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        Spacer(Modifier.height(10.dp))
        Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.SpaceBetween) { "ПВСЧПСВ".forEach { Text("$it", color = c.sub, fontSize = 11.sp, modifier = Modifier.width(36.dp), textAlign = TextAlign.Center) } }
        repeat(5) { w ->
            Row(Modifier.fillMaxWidth().padding(top = 6.dp), horizontalArrangement = Arrangement.SpaceBetween) {
                repeat(7) { d ->
                    val date = start.plusDays((w * 7 + d).toLong())
                    val future = date.isAfter(today)
                    val on = date.toString() in LP.days; val fr = date.toString() in LP.frozen
                    val a = remember { Animatable(0f) }
                    LaunchedEffect(Unit) { delay((w * 7 + d) * 18L); a.animateTo(1f, spring(0.5f, 300f)) }
                    Box(Modifier.size(36.dp).graphicsLayer { scaleX = a.value; scaleY = a.value }.clip(CircleShape).background(when { on -> Color(0xFFFF9A2E); fr -> Color(0xFF7CC8E8); else -> c.cardEdge.copy(alpha = if (future) 0.3f else 0.8f) }).then(if (date == today) Modifier.border(2.dp, c.green, CircleShape) else Modifier), contentAlignment = Alignment.Center) {
                        Text("${date.dayOfMonth}", color = if (on || fr) Color.White else c.sub, fontSize = 12.sp, fontWeight = FontWeight.Bold)
                    }
                }
            }
        }
        if (LP.freezes > 0) Text("Заморозок серии: ${LP.freezes}", color = Color(0xFF168BA8), fontSize = 13.sp, fontWeight = FontWeight.SemiBold, modifier = Modifier.padding(top = 10.dp))
    }
}

@Composable
private fun GoalPicker() {
    val c = lc()
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text("Цель дня", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        val f by animateFloatAsState((LP.todayXp() / LP.goal.toFloat()).coerceAtMost(1f), tween(900), label = "g")
        Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            Box(Modifier.size(64.dp), contentAlignment = Alignment.Center) {
                Canvas(Modifier.fillMaxSize()) {
                    val sw = 8.dp.toPx()
                    drawArc(c.cardEdge, -90f, 360f, false, Offset(sw / 2, sw / 2), Size(size.width - sw, size.height - sw), style = Stroke(sw, cap = StrokeCap.Round))
                    drawArc(c.gold, -90f, 360f * f, false, Offset(sw / 2, sw / 2), Size(size.width - sw, size.height - sw), style = Stroke(sw, cap = StrokeCap.Round))
                }
                Text("${LP.todayXp()}", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 16.sp)
            }
            Column { Text("${LP.todayXp()} из ${LP.goal} XP сегодня", color = c.ink, fontWeight = FontWeight.Bold); Text("+10 кристаллов за выполнение", color = c.sub, fontSize = 13.sp) }
        }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            listOf(10, 20, 30, 50).forEach { g ->
                val on = LP.goal == g
                Box(Modifier.weight(1f).clip(RoundedCornerShape(14.dp)).background(if (on) c.green else c.bg).border(2.dp, if (on) c.greenDark else c.cardEdge, RoundedCornerShape(14.dp)).clickable { LP.chooseGoal(g) }.padding(vertical = 10.dp), contentAlignment = Alignment.Center) {
                    Text("$g", color = if (on) Color.White else c.ink, fontWeight = FontWeight.ExtraBold)
                }
            }
        }
    }
}

@Composable
private fun Shop() {
    val c = lc()
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Text("Магазин", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        ShopRow("Заморозка серии", "Сохранит серию, если пропустите день. У вас ${LP.freezes}/2.", 200, LP.gems >= 200 && LP.freezes < 2, { Icon(Icons.Rounded.AcUnit, null, tint = Color(0xFF168BA8)) }) { LP.buyFreeze() }
        ShopRow("Пополнить сердца", "Сразу вернёт 5 сердец.", 350, LP.gems >= 350 && LP.hearts < LP.MAX_HEARTS, { Heart(24.dp) }) { LP.refillHearts() }
    }
}

@Composable
private fun ShopRow(title: String, sub: String, price: Int, can: Boolean, icon: @Composable () -> Unit, buy: () -> Unit) {
    val c = lc()
    Row(verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(12.dp)) {
        Box(Modifier.size(48.dp).clip(RoundedCornerShape(14.dp)).background(c.bg), contentAlignment = Alignment.Center) { icon() }
        Column(Modifier.weight(1f)) { Text(title, color = c.ink, fontWeight = FontWeight.Bold); Text(sub, color = c.sub, fontSize = 12.sp, lineHeight = 16.sp) }
        Box(Modifier.width(88.dp)) { Chunky("$price", buy, Modifier.fillMaxWidth(), Color(0xFF1FA7C9), Color(0xFF168BA8), enabled = can, height = 40.dp, radius = 14.dp, fontSize = 14) }
    }
}

@Composable
private fun Badges() {
    val c = lc()
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(10.dp)) {
        Text("Награды  ·  ${LP.badges.size}/${LP.badgeDefs.size}", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        LP.badgeDefs.chunked(2).forEach { pair ->
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                pair.forEach { b ->
                    val on = b.id in LP.badges
                    Row(Modifier.weight(1f).clip(RoundedCornerShape(16.dp)).background(if (on) c.gold.copy(alpha = 0.14f) else c.bg).padding(10.dp), verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                        BadgeDisc(b.glyph, on, 42.dp)
                        Column { Text(b.title, color = if (on) c.ink else c.sub, fontWeight = FontWeight.Bold, fontSize = 13.sp, lineHeight = 15.sp); Text(b.desc, color = c.sub, fontSize = 10.sp, lineHeight = 12.sp) }
                    }
                }
                if (pair.size == 1) Spacer(Modifier.weight(1f))
            }
        }
    }
}

@Composable
private fun SettingsCard() {
    val c = lc()
    var confirm by remember { mutableStateOf(false) }
    Column(Modifier.fillMaxWidth().clip(RoundedCornerShape(24.dp)).background(c.card).border(2.dp, c.cardEdge, RoundedCornerShape(24.dp)).padding(18.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        Text("Настройки", color = c.ink, fontWeight = FontWeight.ExtraBold, fontSize = 18.sp)
        app.sakina.reader.cloud.AccountCard()
        run {
            val appCtx = LocalContext.current.applicationContext as? app.sakina.reader.SakinaApp
            if (appCtx != null) Row(Modifier.fillMaxWidth().clickable { appCtx.container.prefs.resetLanguageChoice() }, verticalAlignment = Alignment.CenterVertically) {
                Text("Язык", color = c.ink, modifier = Modifier.weight(1f), fontWeight = FontWeight.SemiBold)
                Text(app.sakina.reader.data.Languages.byCode(app.sakina.reader.ui.UiLang.lang)?.native ?: "", color = c.green, fontWeight = FontWeight.ExtraBold, fontSize = 14.sp)
            }
        }
        Row(Modifier.fillMaxWidth().clickable { LP.chooseSound(!LP.sound) }, verticalAlignment = Alignment.CenterVertically) {
            Text("Звуковые эффекты", color = c.ink, modifier = Modifier.weight(1f), fontWeight = FontWeight.SemiBold)
            androidx.compose.material3.Switch(LP.sound, { LP.chooseSound(it) })
        }
        Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
            Text("Арабский голос", color = c.ink, modifier = Modifier.weight(1f), fontWeight = FontWeight.SemiBold)
            val pr = Voice.progress
            val ctx = LocalContext.current
            when {
                pr != null -> Text("Загрузка ${(pr * 100).toInt()}%", color = c.sub, fontSize = 13.sp)
                Voice.available -> Text("Скачан", color = c.green, fontSize = 13.sp, fontWeight = FontWeight.Bold)
                else -> Text(if (Voice.error) "Ошибка, повторить (63 МБ)" else "Скачать (63 МБ)", color = c.green, fontWeight = FontWeight.ExtraBold, fontSize = 13.sp, modifier = Modifier.clickable { Voice.download(ctx) })
            }
        }
        if (Voice.available) {
            val ctx2 = LocalContext.current
            Row(Modifier.fillMaxWidth().clickable { Voice.say(ctx2, "مَرْحَبًا بِكُمْ") }, verticalAlignment = Alignment.CenterVertically) {
                Column(Modifier.weight(1f)) {
                    Text("Проверить голос", color = c.ink, fontWeight = FontWeight.SemiBold)
                    if (Voice.lastInfo.isNotBlank()) Text(Voice.lastInfo, color = c.sub, fontSize = 12.sp)
                }
                Icon(Icons.Rounded.VolumeUp, null, tint = c.green)
            }
        }
        if (!confirm) Text("Сбросить весь прогресс", color = c.red, fontWeight = FontWeight.Bold, modifier = Modifier.clickable { confirm = true })
        else Row(horizontalArrangement = Arrangement.spacedBy(10.dp), verticalAlignment = Alignment.CenterVertically) {
            Text("Стереть XP, серию и уроки?", color = c.ink, modifier = Modifier.weight(1f), fontSize = 13.sp)
            Text("Отмена", color = c.sub, fontWeight = FontWeight.Bold, modifier = Modifier.clickable { confirm = false })
            Text("Стереть", color = c.red, fontWeight = FontWeight.ExtraBold, modifier = Modifier.clickable { LP.resetAll(); confirm = false })
        }
    }
}
