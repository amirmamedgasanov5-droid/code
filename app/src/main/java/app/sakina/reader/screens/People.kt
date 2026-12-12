package app.sakina.reader.screens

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
            if (b.links.none { it.first === a }) b.links += a to e[3]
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
    var list by rememberSaveable { mutableStateOf(false) }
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

    Scaffold(
        containerColor = MaterialTheme.colorScheme.background,
        topBar = {
            TopBar("Личности ислама", onBack = { nav.popBackStack() }) {
                IconButton({ info = true }) { Icon(Icons.Rounded.Info, "О разделе") }
                IconButton({ list = !list }) { Icon(if (list) Icons.Rounded.Hub else Icons.Rounded.FormatListBulleted, "Список/граф") }
            }
        },
    ) { pad ->
        BoxWithConstraints(Modifier.padding(pad).fillMaxSize()) {
            val wide = maxWidth >= 840.dp
            Row(Modifier.fillMaxSize()) {
                Column(Modifier.weight(1f).fillMaxHeight()) {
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
                    Row(Modifier.horizontalScroll(rememberScrollState()).padding(horizontal = 12.dp), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                        FilterChip(era == -1, { era = -1 }, { Text("Все эпохи") })
                        People.eras.forEachIndexed { i, t -> FilterChip(era == i, { era = i }, { Text(t) }, leadingIcon = { Box(Modifier.size(10.dp).clip(CircleShape).background(People.eraColors[i])) }) }
                    }
                    if (list) {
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
                    } else Box(Modifier.fillMaxSize().padding(top = 6.dp).onSizeChanged { boxSize = it }) {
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
                }
                val s = selected
                if (wide && s != null && !list) {
                    Column(Modifier.width(360.dp).fillMaxHeight().background(colors.surface).verticalScroll(rememberScrollState()).padding(20.dp)) { PersonDetail(nav, s, onPick = { select(it) }, onClose = { selected = null }) }
                }
            }
            val s = selected
            if (s != null && (!wide || list)) {
                ModalBottomSheet({ selected = null }) {
                    Column(Modifier.verticalScroll(rememberScrollState()).padding(horizontal = 20.dp).padding(bottom = 32.dp)) { PersonDetail(nav, s, onPick = { selected = it; if (!list) focus(it) }, onClose = { selected = null }) }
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
