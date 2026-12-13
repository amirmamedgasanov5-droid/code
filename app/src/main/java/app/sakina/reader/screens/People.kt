package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import android.content.Context
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.ExperimentalFoundationApi
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectTransformGestures
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.horizontalScroll
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.pointer.pointerInput
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalDensity
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.drawText
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.rememberTextMeasurer
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import kotlin.math.*
import kotlin.random.Random

/** Simple persistent "done" marks for study screens (people, lessons, suras). */
object LearnStore {
    private var sp: android.content.SharedPreferences? = null
    var done by mutableStateOf<Set<String>>(emptySet())
        private set
    fun init(ctx: Context) {
        if (sp == null) { sp = ctx.applicationContext.getSharedPreferences("learn", Context.MODE_PRIVATE); done = sp!!.getStringSet("done", emptySet())!!.toSet() }
    }
    fun has(k: String) = k in done
    fun toggle(k: String) { set(k, k !in done) }
    fun set(k: String, v: Boolean) { done = if (v) done + k else done - k; sp?.edit()?.putStringSet("done", done)?.apply() }
    fun count(prefix: String) = done.count { it.startsWith(prefix) }
}

class Person(val id: String, val name: String, val era: Int, val cat: String, val dates: String, val blurb: String) {
    val links = mutableListOf<Pair<Person, String>>()
}

object People {
    val eras = listOf("Эпоха пророчества", "Ранний халифат", "Классическая эпоха", "Золотой век", "Новое время")
    val eraColors = listOf(Color(0xFFD9962B), Color(0xFF2E9E8F), Color(0xFF4F7DDB), Color(0xFF8E6BD0), Color(0xFFC25B7A))
    private var cache: List<Person>? = null
    fun all(ctx: Context): List<Person> = cache ?: load(ctx).also { cache = it }
    private fun load(ctx: Context): List<Person> {
        val ps = LinkedHashMap<String, Person>()
        val edges = ArrayList<List<String>>()
        ctx.assets.open("people.txt").bufferedReader().useLines { ls ->
            for (l in ls) {
                val f = l.split("|")
                if (f[0] == "P" && f.size >= 7) ps[f[1]] = Person(f[1], f[2], f[3].toInt(), f[4], f[5], f[6])
                else if (f[0] == "E" && f.size >= 4) edges += f
            }
        }
        for (e in edges) {
            val a = ps[e[1]] ?: continue; val b = ps[e[2]] ?: continue
            if (a.links.none { it.first === b }) a.links += b to e[3]
            if (b.links.none { it.first === a }) b.links += a to (e.getOrNull(4) ?: e[3])
        }
        return ps.values.toList()
    }

    /** Force-directed layout, normalised to roughly [-1, 1]. */
    fun layout(list: List<Person>): Pair<FloatArray, FloatArray> {
        val n = list.size
        val idx = list.withIndex().associate { it.value.id to it.index }
        val rnd = Random(7)
        val x = FloatArray(n); val y = FloatArray(n)
        val perEra = IntArray(5)
        list.forEach { perEra[it.era]++ }
        val seen = IntArray(5)
        for ((i, p) in list.withIndex()) {
            val r = 0.25f + 0.2f * p.era
            val a = (seen[p.era]++ / perEra[p.era].toFloat()) * 6.2831f + p.era
            x[i] = r * cos(a) + (rnd.nextFloat() - 0.5f) * 0.05f; y[i] = r * sin(a) + (rnd.nextFloat() - 0.5f) * 0.05f
        }
        val k = 0.17f
        val pairs = list.flatMapIndexed { i, p -> p.links.mapNotNull { (q, _) -> idx[q.id]?.takeIf { it > i }?.let { i to it } } }
        val dx = FloatArray(n); val dy = FloatArray(n)
        var temp = 0.12f
        repeat(260) {
            dx.fill(0f); dy.fill(0f)
            for (i in 0 until n) for (j in i + 1 until n) {
                var ux = x[i] - x[j]; var uy = y[i] - y[j]
                var d = sqrt(ux * ux + uy * uy); if (d < 0.001f) { ux = 0.01f; uy = 0.01f; d = 0.014f }
                val f = k * k / d
                dx[i] += ux / d * f; dy[i] += uy / d * f; dx[j] -= ux / d * f; dy[j] -= uy / d * f
            }
            for ((i, j) in pairs) {
                val ux = x[i] - x[j]; val uy = y[i] - y[j]
                val d = max(sqrt(ux * ux + uy * uy), 0.001f)
                val f = d * d / k * 0.6f
                dx[i] -= ux / d * f; dy[i] -= uy / d * f; dx[j] += ux / d * f; dy[j] += uy / d * f
            }
            for (i in 0 until n) {
                dx[i] -= x[i] * 0.6f; dy[i] -= y[i] * 0.6f
                val d = max(sqrt(dx[i] * dx[i] + dy[i] * dy[i]), 0.0001f)
                val s = min(d, temp)
                x[i] += dx[i] / d * s; y[i] += dy[i] / d * s
            }
            temp = max(temp * 0.985f, 0.004f)
        }
        val m = max(x.maxOf { abs(it) }, y.maxOf { abs(it) }).coerceAtLeast(0.01f)
        for (i in 0 until n) { x[i] /= m; y[i] /= m }
        return x to y
    }
}

@OptIn(ExperimentalMaterial3Api::class, ExperimentalLayoutApi::class)
@Composable
fun PeopleScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { LearnStore.init(ctx) }
    val people = remember { People.all(ctx) }
    var pos by remember { mutableStateOf<Pair<FloatArray, FloatArray>?>(null) }
    LaunchedEffect(Unit) { pos = withContext(Dispatchers.Default) { People.layout(people) } }
    var era by rememberSaveable { mutableStateOf(-1) }
    var query by rememberSaveable { mutableStateOf("") }
    var selected by remember { mutableStateOf<Person?>(null) }
    var mode by rememberSaveable { mutableIntStateOf(0) }
    val list = mode == 4
    val graphMode = mode == 0
    var center by remember { mutableStateOf<Person?>(null) }
    var info by remember { mutableStateOf(false) }
    var scale by remember { mutableFloatStateOf(1f) }
    var offset by remember { mutableStateOf(Offset.Zero) }
    var boxSize by remember { mutableStateOf(androidx.compose.ui.unit.IntSize.Zero) }
    val density = LocalDensity.current.density
    val measurer = rememberTextMeasurer()
    val colors = MaterialTheme.colorScheme
    val studied = LearnStore.done.count { it.startsWith("p:") }
    val matches = remember(query) { if (query.isBlank()) emptyList() else people.filter { it.name.contains(query.trim(), true) }.take(6) }

    fun base() = min(boxSize.width, boxSize.height) / 2.25f
    fun focus(p: Person) {
        val i = people.indexOf(p); val ps = pos ?: return
        scale = 2.6f; offset = Offset(-ps.first[i] * base() * scale, -ps.second[i] * base() * scale)
    }
    fun select(p: Person) { selected = p; query = ""; focus(p) }

    IosScaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar("Личности ислама", onBack = { nav.popBackStack() }) {
                IconButton({ info = true }) { Icon(Icons.Rounded.Info, "О разделе") }
            }
        },
    ) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth >= 840.dp
            Row(Modifier.fillMaxSize()) {
                Column(Modifier.weight(1f).fillMaxHeight()) {
                    val compact = graphMode && !wide && selected != null
                    androidx.compose.animation.AnimatedVisibility(!compact) { Column {
                    Text("Изучено $studied из ${people.size}", Modifier.padding(horizontal = 16.dp, vertical = 6.dp), style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
                    LinearProgressIndicator(progress = { studied / people.size.toFloat() }, Modifier.fillMaxWidth().padding(horizontal = 16.dp))
                    Box {
                        OutlinedTextField(query, { query = it }, Modifier.fillMaxWidth().padding(horizontal = 16.dp, vertical = 8.dp), singleLine = true,
                            placeholder = { Text("Поиск личностей…") }, leadingIcon = { Icon(Icons.Rounded.Search, null) }, shape = RoundedCornerShape(28.dp))
                    }
                    if (matches.isNotEmpty()) {
                        Column(Modifier.padding(horizontal = 16.dp).clip(RoundedCornerShape(16.dp)).background(colors.surface)) {
                            matches.forEach { m -> Text("${m.name} · ${m.cat}", Modifier.fillMaxWidth().clickable { select(m) }.padding(14.dp)) }
                        }
                    }
                    } }
                    Row(Modifier.horizontalScroll(rememberScrollState()).padding(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        listOf("Паутина" to Icons.Rounded.Hub, "Эпохи" to Icons.Rounded.Timeline, "Цепочка" to Icons.Rounded.AccountTree, "Родство" to Icons.Rounded.FamilyRestroom, "Список" to Icons.Rounded.FormatListBulleted).forEachIndexed { i, (t, ic) ->
                            FilterChip(mode == i, { mode = i }, { Text(t) }, leadingIcon = { Icon(ic, null, Modifier.size(18.dp)) })
                        }
                    }
                    if (!compact && (mode == 0 || mode == 1 || mode == 4)) Row(Modifier.horizontalScroll(rememberScrollState()).padding(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        FilterChip(era == -1, { era = -1 }, { Text("Все эпохи") })
                        People.eras.forEachIndexed { i, t -> FilterChip(era == i, { era = i }, { Text(t) }, leadingIcon = { Box(Modifier.size(10.dp).clip(CircleShape).background(People.eraColors[i])) }) }
                    }
                    if (mode == 1) TimelineView(people, era) { selected = it }
                    else if (mode == 2) ChainView(people.firstOrNull { it.id == "bukhari" }!!, center, { center = it }) { selected = it }
                    else if (mode == 3) KinView(people.firstOrNull { it.id == "muhammad" }!!, center, { center = it }) { selected = it }
                    else if (list) {
                        LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                            items(people.filter { era == -1 || it.era == era }) { p ->
                                SCard(onClick = { selected = p }) {
                                    Row(verticalAlignment = Alignment.CenterVertically) {
                                        Box(Modifier.size(12.dp).clip(CircleShape).background(People.eraColors[p.era]))
                                        Column(Modifier.padding(start = 12.dp).weight(1f)) {
                                            Text(p.name, fontWeight = FontWeight.SemiBold)
                                            Text("${p.cat} · ${p.dates}", style = MaterialTheme.typography.bodySmall, color = colors.onSurfaceVariant)
                                        }
                                        if (LearnStore.has("p:${p.id}")) Icon(Icons.Rounded.CheckCircle, null, tint = colors.primary)
                                    }
                                }
                            }
                        }
                    } else Box(Modifier.weight(1f).fillMaxWidth().padding(top = 6.dp).onSizeChanged { boxSize = it }) {
                        val ps = pos
                        if (ps == null) CircularProgressIndicator(Modifier.align(Alignment.Center))
                        else {
                            Canvas(
                                Modifier.fillMaxSize()
                                    .pointerInput(Unit) {
                                        detectTransformGestures { centroid, pan, zoom, _ ->
                                            val ns = (scale * zoom).coerceIn(0.6f, 9f)
                                            val ctr = Offset(boxSize.width / 2f, boxSize.height / 2f)
                                            val k = ns / scale
                                            offset = (centroid - ctr) - (centroid - ctr - offset) * k + pan
                                            scale = ns
                                        }
                                    }
                                    .pointerInput(era) {
                                        detectTapGestures { tap ->
                                            val ctr = Offset(boxSize.width / 2f, boxSize.height / 2f)
                                            val s = base() * scale
                                            var best: Person? = null; var bd = 36f * density
                                            people.forEachIndexed { i, p ->
                                                if (era != -1 && p.era != era) return@forEachIndexed
                                                val d = (ctr + offset + Offset(ps.first[i] * s, ps.second[i] * s) - tap).getDistance()
                                                if (d < bd) { bd = d; best = p }
                                            }
                                            selected = best
                                        }
                                    },
                            ) {
                                val ctr = Offset(this.size.width / 2f, this.size.height / 2f)
                                val s = base() * scale
                                fun at(i: Int) = ctr + offset + Offset(ps.first[i] * s, ps.second[i] * s)
                                val sel = selected
                                val nb = sel?.links?.map { it.first.id }?.toSet() ?: emptySet()
                                val shown = { p: Person -> era == -1 || p.era == era }
                                people.forEachIndexed { i, p ->
                                    if (!shown(p)) return@forEachIndexed
                                    p.links.forEach { (q, _) ->
                                        val j = people.indexOf(q)
                                        if (j > i && shown(q)) {
                                            val hot = sel != null && (p === sel || q === sel)
                                            drawLine(if (hot) colors.primary else colors.outline.copy(alpha = if (sel != null) 0.12f else 0.35f), at(i), at(j), strokeWidth = (if (hot) 2.4f else 1f) * density)
                                        }
                                    }
                                }
                                people.forEachIndexed { i, p ->
                                    if (!shown(p)) return@forEachIndexed
                                    val o = at(i)
                                    if (o.x < -60 || o.y < -60 || o.x > this.size.width + 60 || o.y > this.size.height + 60) return@forEachIndexed
                                    val dim = sel != null && p !== sel && p.id !in nb
                                    val r = (4f + 1.5f * sqrt(p.links.size.toFloat())) * density * scale.coerceIn(0.8f, 2.2f).pow(0.5f)
                                    val col = People.eraColors[p.era]
                                    drawCircle(col.copy(alpha = if (dim) 0.25f else 1f), r, o)
                                    if (LearnStore.has("p:${p.id}")) drawCircle(Color.White, r * 0.35f, o)
                                    if (p === sel) drawCircle(colors.primary, r + 4 * density, o, style = androidx.compose.ui.graphics.drawscope.Stroke(2.5f * density))
                                    val label = p === sel || p.id in nb || (!dim && (p.links.size >= 9 || scale >= 1.7f || (scale >= 1.1f && p.links.size >= 5)))
                                    if (label) {
                                        val t = measurer.measure(p.name, TextStyle(fontSize = 11.sp, fontWeight = if (p === sel) FontWeight.Bold else FontWeight.Medium, color = if (dim) colors.onSurface.copy(alpha = 0.4f) else colors.onSurface))
                                        drawText(t, topLeft = Offset(o.x - t.size.width / 2f, o.y + r + 2 * density))
                                    }
                                }
                            }
                            Column(Modifier.align(Alignment.BottomEnd).padding(12.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
                                FilledTonalIconButton({ scale = (scale * 1.4f).coerceAtMost(9f); offset *= 1.4f }) { Icon(Icons.Rounded.Add, "Приблизить") }
                                FilledTonalIconButton({ scale = (scale / 1.4f).coerceAtLeast(0.6f); offset /= 1.4f }) { Icon(Icons.Rounded.Remove, "Отдалить") }
                                FilledTonalIconButton({ scale = 1f; offset = Offset.Zero; selected = null }) { Icon(Icons.Rounded.Refresh, "Сбросить") }
                            }
                            Text("Щипок — масштаб, перетаскивание — сдвиг, касание — карточка", Modifier.align(Alignment.BottomStart).padding(12.dp), style = MaterialTheme.typography.labelSmall, color = colors.onSurfaceVariant)
                        }
                    }
                    val ps0 = selected
                    if (ps0 != null && graphMode && !wide) androidx.compose.animation.AnimatedVisibility(true, enter = androidx.compose.animation.slideInVertically { it }) {
                        Surface(Modifier.fillMaxWidth().heightIn(max = this@BoxWithConstraints.maxHeight * 0.4f), shape = RoundedCornerShape(topStart = 24.dp, topEnd = 24.dp), tonalElevation = 3.dp, shadowElevation = 8.dp) {
                            Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 20.dp).padding(top = 8.dp, bottom = 20.dp)) {
                                Box(Modifier.align(Alignment.CenterHorizontally).size(width = 36.dp, height = 4.dp).clip(CircleShape).background(colors.onSurfaceVariant.copy(alpha = 0.4f)))
                                PersonDetail(nav, ps0, onPick = { select(it) }, onClose = { selected = null })
                            }
                        }
                    }
                }
                val s = selected
                if (wide && s != null && graphMode) {
                    Column(Modifier.width(360.dp).fillMaxHeight().background(colors.surface).verticalScroll(rememberScrollState()).padding(20.dp)) { PersonDetail(nav, s, onPick = { select(it) }, onClose = { selected = null }) }
                }
            }
            val s = selected
            if (s != null && !graphMode) {
                ModalBottomSheet({ selected = null }) {
                    Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 20.dp).padding(bottom = 32.dp)) { PersonDetail(nav, s, onPick = { selected = it; if (graphMode) focus(it) }, onClose = { selected = null }) }
                }
            }
        }
    }
    if (info) AlertDialog({ info = false }, confirmButton = { TextButton({ info = false }) { Text("Понятно") } },
        title = { Text("О разделе") },
        text = { Text("Граф связей между ${people.size} личностями: пророки, их семьи, сподвижники, табиины, имамы, учёные. Связи — родство, ученичество, преемственность, современность. Краткие справки составлены вручную и ещё должны быть проверены знающим человеком; даты указаны там, где они твёрдо известны.") })
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun PersonDetail(nav: NavController, p: Person, onPick: (Person) -> Unit, onClose: () -> Unit) {
    val done = LearnStore.has("p:${p.id}")
    Row(verticalAlignment = Alignment.CenterVertically) {
        Box(Modifier.size(14.dp).clip(CircleShape).background(People.eraColors[p.era]))
        Text(p.name, Modifier.padding(start = 10.dp).weight(1f), style = MaterialTheme.typography.headlineSmall, fontWeight = FontWeight.Bold)
        IconButton(onClose) { Icon(Icons.Rounded.Close, "Закрыть") }
    }
    Text("${p.cat} · ${People.eras[p.era]}" + if (p.dates != "—") " · ${p.dates}" else "", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.primary)
    Spacer(Modifier.height(10.dp))
    Text(p.blurb, style = MaterialTheme.typography.bodyLarge)
    Spacer(Modifier.height(14.dp))
    val idx = Prophets.all.indexOfFirst { it.name == p.name }
    if (p.cat == "Пророк" && idx >= 0) {
        FilledTonalButton({ nav.navigate("prophet/$idx") }) { Icon(Icons.Rounded.MenuBook, null); Spacer(Modifier.width(8.dp)); Text("Аяты о нём") }
        Spacer(Modifier.height(8.dp))
    }
    Button({ LearnStore.toggle("p:${p.id}") }, colors = if (done) ButtonDefaults.filledTonalButtonColors() else ButtonDefaults.buttonColors()) {
        Icon(if (done) Icons.Rounded.CheckCircle else Icons.Rounded.CheckCircleOutline, null); Spacer(Modifier.width(8.dp)); Text(if (done) "Изучено" else "Отметить изученным")
    }
    if (p.links.isNotEmpty()) {
        Spacer(Modifier.height(16.dp))
        SectionLabel("Связи")
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            p.links.forEach { (q, kind) -> AssistChip({ onPick(q) }, { Text("${q.name} · $kind") }) }
        }
    }
}


// ---- Other views ----------------------------------------------------------------------------------

private val eraNotes = listOf(
    "Пророки и ближайшее окружение Посланника ﷺ.",
    "Праведные халифы и сподвижники.",
    "Табиины, имамы мазхабов, составители сборников хадисов.",
    "Золотой век исламской науки: богословы, историки, врачи, путешественники.",
    "Богословы, учёные и общественные деятели последних веков.",
)

@Composable
private fun TimelineView(people: List<Person>, era: Int, onPick: (Person) -> Unit) {
    LazyColumn(Modifier.fillMaxSize(), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
        People.eras.indices.filter { era == -1 || it == era }.forEach { e ->
            item {
                Row(verticalAlignment = Alignment.Top) {
                    Column(horizontalAlignment = Alignment.CenterHorizontally) {
                        Box(Modifier.size(16.dp).clip(CircleShape).background(People.eraColors[e]))
                        Box(Modifier.width(3.dp).height(36.dp).background(People.eraColors[e].copy(alpha = 0.35f)))
                    }
                    Column(Modifier.padding(start = 12.dp)) {
                        Text(People.eras[e], style = MaterialTheme.typography.titleMedium, fontWeight = FontWeight.Bold)
                        Text(eraNotes[e], style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            }
            people.filter { it.era == e }.groupBy { it.cat }.forEach { (cat, ps) ->
                item {
                    Column(Modifier.padding(start = 28.dp)) {
                        Text("$cat · ${ps.size}", style = MaterialTheme.typography.labelLarge, color = People.eraColors[e])
                        @OptIn(ExperimentalLayoutApi::class)
                        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                            ps.forEach { p -> AssistChip({ onPick(p) }, { Text(p.name) }, leadingIcon = if (LearnStore.has("p:${p.id}")) ({ Icon(Icons.Rounded.CheckCircle, null, Modifier.size(16.dp)) }) else null) }
                        }
                    }
                }
            }
        }
    }
}

private fun Person.rel(vararg labels: String) = links.filter { it.second in labels }.map { it.first }

private fun tree(p: Person, up: Boolean, depth: Int, seen: MutableSet<String>, out: MutableList<Pair<Person, Int>>, level: Int = 1) {
    if (level > depth) return
    val next = if (up) p.rel("учитель", "пророк ﷺ") else p.rel("ученик", "сподвижник")
    for (q in next) { if (seen.add(q.id)) { out += q to level; tree(q, up, depth, seen, out, level + 1) } }
}

/** Shortest chain "teacher of teacher … up to the Prophet ﷺ" (BFS over teacher links). */
private fun chainToProphet(p: Person): List<Person>? {
    val prev = HashMap<String, Person?>(); prev[p.id] = null
    val q = ArrayDeque(listOf(p))
    while (q.isNotEmpty()) {
        val x = q.removeFirst()
        if (x.id == "muhammad") { val path = ArrayList<Person>(); var c: Person? = x; while (c != null) { path.add(c); c = prev[c.id] }; return path.reversed() }
        for (t in x.rel("учитель", "пророк ﷺ")) if (t.id !in prev) { prev[t.id] = x; q.addLast(t) }
    }
    return null
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun PersonPicker(people: List<Person>, current: Person, onCenter: (Person) -> Unit) {
    var open by remember { mutableStateOf(false) }
    var q by remember { mutableStateOf("") }
    OutlinedButton({ open = true }, Modifier.fillMaxWidth()) { Icon(Icons.Rounded.Person, null); Spacer(Modifier.width(8.dp)); Text(current.name, Modifier.weight(1f)); Icon(Icons.Rounded.ExpandMore, null) }
    if (open) AlertDialog({ open = false }, confirmButton = { TextButton({ open = false }) { Text("Закрыть") } }, title = { Text("Выберите человека") }, text = {
        Column {
            OutlinedTextField(q, { q = it }, singleLine = true, placeholder = { Text("Поиск") })
            Column(Modifier.heightIn(max = 320.dp).verticalScroll(rememberScrollState())) {
                people.filter { it.name.contains(q.trim(), true) }.forEach { p -> Text(p.name, Modifier.fillMaxWidth().clickable { onCenter(p); open = false }.padding(vertical = 10.dp)) }
            }
        }
    })
}

@Composable
private fun TreeRows(title: String, rows: List<Pair<Person, Int>>, empty: String, onCenter: (Person) -> Unit) {
    SCard {
        Text(title, fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary)
        if (rows.isEmpty()) Text(empty, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        rows.forEach { (q, lv) ->
            Row(Modifier.fillMaxWidth().clickable { onCenter(q) }.padding(start = ((lv - 1) * 18).dp, top = 6.dp, bottom = 6.dp), verticalAlignment = Alignment.CenterVertically) {
                Text(if (lv > 1) "└ " else "• ", color = People.eraColors[q.era])
                Column { Text(q.name, fontWeight = if (lv == 1) FontWeight.SemiBold else FontWeight.Normal); Text(q.dates.takeIf { it != "—" } ?: q.cat, style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant) }
            }
        }
    }
}

@Composable
private fun ChainView(default: Person, center: Person?, onCenter: (Person) -> Unit, onInfo: (Person) -> Unit) {
    val p = center ?: default
    val teachers = remember(p) { ArrayList<Pair<Person, Int>>().also { tree(p, true, 4, mutableSetOf(p.id), it) } }
    val students = remember(p) { ArrayList<Pair<Person, Int>>().also { tree(p, false, 3, mutableSetOf(p.id), it) } }
    val chain = remember(p) { chainToProphet(p) }
    val appCtx = androidx.compose.ui.platform.LocalContext.current
    val all = remember { People.all(appCtx) }
    BoxWithConstraints(Modifier.fillMaxSize()) {
        val wide = maxWidth >= 760.dp
        val head: @Composable ColumnScope.() -> Unit = {
            PersonPicker(all, p, onCenter)
            SCard(onClick = { onInfo(p) }) {
                Text("${p.name} · ${p.cat}", fontWeight = FontWeight.Bold)
                Text(p.blurb, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Text("Подробнее", color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.labelLarge)
            }
            if (chain != null && chain.size > 1) SCard {
                Text("Цепочка до пророка ﷺ", fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary)
                Text(chain.reversed().joinToString("  ←  ") { it.name }, style = MaterialTheme.typography.bodyMedium)
                Text("Каждое звено — учитель следующего (по имеющимся записям).", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
        }
        val cols: @Composable () -> Unit = {
            TreeRows("Учителя", teachers, "В базе нет записей об учителях.", onCenter)
            TreeRows("Ученики", students, "В базе нет записей об учениках.", onCenter)
        }
        if (wide) Row(Modifier.fillMaxSize().padding(16.dp), horizontalArrangement = Arrangement.spacedBy(14.dp)) {
            Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(12.dp), content = head)
            Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(12.dp)) { TreeRows("Учителя", teachers, "В базе нет записей об учителях.", onCenter) }
            Column(Modifier.weight(1f).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(12.dp)) { TreeRows("Ученики", students, "В базе нет записей об учениках.", onCenter) }
        } else Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) { head(); cols() }
    }
}

private val kinGroups = listOf(
    "Родители и предки" to listOf("отец", "мать", "дед", "предок", "приёмный отец"),
    "Супруги" to listOf("супруг", "супруга"),
    "Братья" to listOf("брат"),
    "Дети и потомки" to listOf("сын", "дочь", "внук", "потомок", "приёмный сын"),
    "Дяди и племянники" to listOf("дядя", "племянник"),
    "Другие связи" to listOf("кормилица", "вскормленный ею", "опекун", "воспитанница"),
)

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun KinView(default: Person, center: Person?, onCenter: (Person) -> Unit, onInfo: (Person) -> Unit) {
    val p = center ?: default
    val appCtx = androidx.compose.ui.platform.LocalContext.current
    val all = remember { People.all(appCtx) }
    val lineage = remember(p) {
        val path = ArrayList<Person>(); var c: Person? = p; val seen = HashSet<String>()
        while (c != null && seen.add(c.id)) { path.add(c); c = c.rel("отец", "предок").firstOrNull() }
        path.reversed()
    }
    Column(Modifier.fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
        PersonPicker(all, p, onCenter)
        SCard(onClick = { onInfo(p) }) {
            Text("${p.name} · ${p.cat}", fontWeight = FontWeight.Bold)
            Text(p.blurb, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Text("Подробнее", color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.labelLarge)
        }
        if (lineage.size > 1) SCard {
            Text("Родословная (по имеющимся записям)", fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary)
            Text(lineage.joinToString("  →  ") { it.name }, style = MaterialTheme.typography.bodyMedium)
            Text("Некоторые поколения могут отсутствовать: в базе только известные личности.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
        var any = false
        kinGroups.forEach { (title, labels) ->
            val rows = p.links.filter { it.second in labels }
            if (rows.isNotEmpty()) {
                any = true
                SCard {
                    Text(title, fontWeight = FontWeight.SemiBold, color = MaterialTheme.colorScheme.primary)
                    FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                        rows.forEach { (q, label) -> AssistChip({ onCenter(q) }, { Text("${q.name} · $label") }) }
                    }
                }
            }
        }
        if (!any) Text("О родственных связях этого человека в базе нет записей.", color = MaterialTheme.colorScheme.onSurfaceVariant)
    }
}
