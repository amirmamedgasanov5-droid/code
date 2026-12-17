package app.sakina.recorder

import android.Manifest
import android.content.pm.PackageManager
import android.media.AudioAttributes
import android.media.AudioFormat
import android.media.AudioTrack
import android.os.Bundle
import android.view.WindowManager
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.compose.setContent
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Canvas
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
import androidx.compose.material.icons.automirrored.rounded.ArrowBack
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch
import kotlin.math.roundToInt
import kotlin.math.sqrt

private val PRIORITY = setOf(6, 17, 33, 36, 38, 40, 53, 56, 61, 64, 70, 75, 81, 84, 85, 86, 87, 88, 91, 94, 95, 97, 98, 99)
private val Green = Color(0xFF1B6B50)

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val cfg = Cfg(this); val store = Store(this)
        if (cfg.keepOn) window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        setContent {
            MaterialTheme(colorScheme = lightColorScheme(primary = Green, secondary = Color(0xFF7A5C00), surface = Color(0xFFFBFDF9), background = Color(0xFFFBFDF9))) {
                Surface(Modifier.fillMaxSize(), color = MaterialTheme.colorScheme.background) {
                    var screen by remember { mutableIntStateOf(0) }   // 0 список, 1 запись, 2 настройки
                    var cur by remember { mutableIntStateOf(0) }
                    var dua by remember { mutableStateOf(false) }
                    when (screen) {
                        1 -> RecordScreen(cur, dua, cfg, store, { cur = it }) { screen = 0 }
                        2 -> SettingsScreen(cfg) { screen = 0 }
                        else -> ListScreen(store, dua, { dua = it }, { cur = it; screen = 1 }) { screen = 2 }
                    }
                }
            }
        }
    }
}

// ───────────────────────── Список ─────────────────────────

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun ListScreen(store: Store, dua: Boolean, setDua: (Boolean) -> Unit, open: (Int) -> Unit, settings: () -> Unit) {
    val list = if (dua) DUAS else NAMES
    val ctx = LocalContext.current
    var filter by remember { mutableIntStateOf(0) }
    var tick by remember { mutableIntStateOf(0) }
    val done = remember(tick, dua) { store.count(dua) }
    val shown = remember(filter, tick, dua) {
        when {
            filter == 1 -> list.filter { !store.has(it.n, dua) }
            filter == 2 && !dua -> list.filter { it.n in PRIORITY }
            else -> list
        }
    }
    Column(Modifier.fillMaxSize().statusBarsPadding()) {
        TopAppBar(
            title = { Text("Запись имён Аллаха") },
            actions = {
                IconButton({
                    val i = store.export()
                    if (i == null) android.widget.Toast.makeText(ctx, "Пока нет записей", android.widget.Toast.LENGTH_SHORT).show()
                    else ctx.startActivity(android.content.Intent.createChooser(i, "Отправить файл"))
                }) { Icon(Icons.Rounded.Share, "Отправить") }
                IconButton(settings) { Icon(Icons.Rounded.Tune, "Настройки") }
            },
        )
        Column(Modifier.padding(horizontal = 16.dp)) {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                FilterChip(!dua, { setDua(false); filter = 0; tick++ }, { Text("Имена Аллаха") })
                FilterChip(dua, { setDua(true); filter = 0; tick++ }, { Text("Азкары (${DUAS.size})") })
            }
            Spacer(Modifier.height(8.dp))
            Text("Записано $done из ${list.size}", fontWeight = FontWeight.Medium)
            Spacer(Modifier.height(6.dp))
            LinearProgressIndicator(progress = { done / 99f }, Modifier.fillMaxWidth().height(8.dp).clip(RoundedCornerShape(4.dp)))
            Spacer(Modifier.height(10.dp))
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                (if (dua) listOf("Все", "Не записаны") else listOf("Все", "Не записаны", "Нужны срочно (24)")).forEachIndexed { i, t ->
                    FilterChip(filter == i, { filter = i; tick++ }, { Text(t, fontSize = 13.sp) })
                }
            }
            Spacer(Modifier.height(4.dp))
            Text("Когда запишете всё, нажмите значок «Отправить» вверху: одним файлом .zip.", style = MaterialTheme.typography.bodySmall, color = Color.Gray)
        }
        val st = androidx.compose.foundation.lazy.rememberLazyListState()
        LazyColumn(Modifier.fillMaxSize(), st, contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(8.dp)) {
            items(shown, key = { it.n }) { it ->
                val has = store.has(it.n, dua)
                Surface(Modifier.fillMaxWidth().clickable { open(list.indexOf(it)) }, shape = RoundedCornerShape(16.dp), tonalElevation = 2.dp) {
                    Row(Modifier.padding(12.dp), verticalAlignment = Alignment.CenterVertically) {
                        Box(Modifier.size(34.dp).clip(CircleShape).background(if (has) Green else Color(0xFFE3E8E4)), contentAlignment = Alignment.Center) {
                            if (has) Icon(Icons.Rounded.Check, null, tint = Color.White, modifier = Modifier.size(20.dp))
                            else Text("${it.n}", fontSize = 13.sp)
                        }
                        Column(Modifier.weight(1f).padding(horizontal = 12.dp)) {
                            Text(if (dua) "${it.n}. ${it.tr}" else it.tr, fontWeight = FontWeight.Medium, maxLines = 1)
                            Text(it.ru + if (!dua && it.n in PRIORITY) "  ★ нужно срочно" else "", style = MaterialTheme.typography.bodySmall, color = Color.Gray)
                        }
                        if (!dua) Text(it.ar, fontSize = 24.sp, color = Green)
                    }
                }
            }
        }
    }
}

// ───────────────────────── Запись ─────────────────────────

private object Player {
    private var t: AudioTrack? = null
    fun stop() { try { t?.stop() } catch (_: Exception) {}; t?.release(); t = null }
    fun play(pcm: ShortArray, sr: Int) {
        stop()
        val tr = AudioTrack.Builder()
            .setAudioAttributes(AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_MEDIA).setContentType(AudioAttributes.CONTENT_TYPE_SPEECH).build())
            .setAudioFormat(AudioFormat.Builder().setEncoding(AudioFormat.ENCODING_PCM_16BIT).setSampleRate(sr).setChannelMask(AudioFormat.CHANNEL_OUT_MONO).build())
            .setBufferSizeInBytes(pcm.size * 2).setTransferMode(AudioTrack.MODE_STATIC).build()
        tr.write(pcm, 0, pcm.size); tr.play(); t = tr
    }
}

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun RecordScreen(pos: Int, dua: Boolean, cfg: Cfg, store: Store, setIdx: (Int) -> Unit, back: () -> Unit) {
    val list = if (dua) DUAS else NAMES
    val ctx = LocalContext.current
    val item = list[pos.coerceIn(0, list.size - 1)]
    var phase by remember { mutableIntStateOf(0) }          // 0 ждёт, 1 отсчёт, 2 запись
    var cd by remember { mutableIntStateOf(0) }
    var level by remember { mutableFloatStateOf(0f) }
    var ver by remember { mutableIntStateOf(0) }
    var info by remember { mutableStateOf("") }
    var rec by remember { mutableStateOf<Rec?>(null) }
    var pending by remember { mutableStateOf(false) }
    val scope = rememberCoroutineScope()
    val data = remember(pos, ver, dua) { Wav.read(store.file(item.n, dua)) }
    val bars = remember(data) { data?.first?.let { Dsp.bars(it, 90) } }

    fun finish() {
        val r = rec ?: return
        rec = null
        val raw = r.stop()
        phase = 0; level = 0f
        if (raw.size < r.sampleRate / 5) { info = "Слишком коротко, повторите"; return }
        val rawPeak = Dsp.peakDb(raw)
        val out = Dsp.process(raw, r.sampleRate, cfg)
        Wav.write(store.file(item.n, dua), out, r.sampleRate)
        ver++
        val sec = out.size / r.sampleRate.toFloat()
        info = buildString {
            append("Сохранено: ${"%.1f".format(sec)} с")
            if (rawPeak > -1f) append(" · ПЕРЕГРУЗ, говорите тише или дальше от микрофона")
            else if (rawPeak < -30f) append(" · тихо, поднесите микрофон ближе")
            if (r.notes.isNotEmpty()) append("\n" + r.notes.joinToString("; "))
        }
        Player.play(out, r.sampleRate)
        if (cfg.autoNext && pos < list.size - 1) scope.launch { delay(1500); setIdx(pos + 1) }
    }

    fun begin() {
        val r = Rec(cfg, dua, { level = it }, { finish() })
        if (!r.start()) { info = "Не удалось открыть микрофон"; phase = 0; return }
        rec = r; phase = 2; info = ""
    }

    fun startRec() {
        Player.stop(); info = ""
        if (cfg.countdown > 0) {
            phase = 1
            scope.launch {
                for (s in cfg.countdown downTo 1) { cd = s; delay(1000) }
                if (phase == 1) begin()
            }
        } else begin()
    }

    val permLauncher = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { if (it) pending = true else info = "Нужно разрешение на микрофон" }
    LaunchedEffect(pending) { if (pending) { pending = false; startRec() } }
    fun toggle() {
        when (phase) {
            2 -> finish()
            1 -> phase = 0
            else -> if (ctx.checkSelfPermission(Manifest.permission.RECORD_AUDIO) == PackageManager.PERMISSION_GRANTED) startRec() else permLauncher.launch(Manifest.permission.RECORD_AUDIO)
        }
    }
    DisposableEffect(Unit) { onDispose { rec?.stop(); Player.stop() } }
    BackHandler { rec?.stop(); rec = null; back() }

    Column(Modifier.fillMaxSize().statusBarsPadding().navigationBarsPadding()) {
        TopAppBar(
            title = { Text(if (dua) "Дуа ${pos + 1} из ${list.size}" else "Имя ${item.n} из 99") },
            navigationIcon = { IconButton({ rec?.stop(); rec = null; back() }) { Icon(Icons.AutoMirrored.Rounded.ArrowBack, "Назад") } },
            actions = { if (!dua && item.n in PRIORITY) Text("★ срочно  ", color = Color(0xFF7A5C00), fontWeight = FontWeight.Medium) },
        )
        Column(Modifier.weight(1f).verticalScroll(rememberScrollState()).padding(20.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Text(item.ar, fontSize = if (dua) (if (item.ar.length > 120) 22.sp else 30.sp) else 64.sp, lineHeight = if (dua) 46.sp else 70.sp, color = Green, textAlign = TextAlign.Center)
            Text(if (dua) "№ ${item.n}. ${item.tr}" else item.tr, fontSize = if (dua) 18.sp else 26.sp, fontWeight = FontWeight.Medium, textAlign = TextAlign.Center)
            Text(item.ru, color = Color.Gray)
            Spacer(Modifier.height(4.dp))
            Text("Заглавные буквы — ударный слог. Читайте с «аль-», как в таблице.", style = MaterialTheme.typography.bodySmall, color = Color.Gray, textAlign = TextAlign.Center)
            Spacer(Modifier.height(20.dp))
            // Шкала уровня
            Box(Modifier.fillMaxWidth().height(14.dp).clip(RoundedCornerShape(7.dp)).background(Color(0xFFE3E8E4))) {
                val v = sqrt(level).coerceIn(0f, 1f)
                Box(Modifier.fillMaxHeight().fillMaxWidth(v).background(if (level > 0.95f) Color(0xFFC62828) else Green))
            }
            Spacer(Modifier.height(16.dp))
            // Форма волны записанного
            Box(Modifier.fillMaxWidth().height(90.dp).clip(RoundedCornerShape(12.dp)).background(Color(0xFFEFF3EF)), contentAlignment = Alignment.Center) {
                if (bars == null) Text(when (phase) { 1 -> "Приготовьтесь…"; 2 -> "Идёт запись…"; else -> "Записи ещё нет" }, color = Color.Gray)
                else Canvas(Modifier.fillMaxSize().padding(8.dp)) {
                    val w = size.width / bars.size
                    bars.forEachIndexed { i, b ->
                        val h = (b.coerceAtLeast(0.02f)) * size.height
                        drawRect(Green, Offset(i * w + w * 0.15f, (size.height - h) / 2), Size(w * 0.7f, h))
                    }
                }
            }
            if (data != null) Text("%.1f с · %d Гц".format(data.first.size / data.second.toFloat(), data.second), style = MaterialTheme.typography.bodySmall, color = Color.Gray)
            if (info.isNotEmpty()) { Spacer(Modifier.height(8.dp)); Text(info, textAlign = TextAlign.Center, color = if (info.contains("ПЕРЕГРУЗ") || info.contains("Не удалось")) Color(0xFFC62828) else Color.DarkGray) }
        }
        Row(Modifier.fillMaxWidth().padding(horizontal = 12.dp, vertical = 6.dp), horizontalArrangement = Arrangement.SpaceEvenly, verticalAlignment = Alignment.CenterVertically) {
            IconButton({ if (pos > 0) { rec?.stop(); rec = null; setIdx(pos - 1) } }, enabled = phase == 0 && pos > 0) { Icon(Icons.Rounded.SkipPrevious, "Предыдущее", Modifier.size(36.dp)) }
            IconButton({ data?.let { Player.play(it.first, it.second) } }, enabled = data != null && phase == 0) { Icon(Icons.Rounded.PlayArrow, "Прослушать", Modifier.size(40.dp)) }
            Box(Modifier.size(84.dp).clip(CircleShape).background(if (phase == 2) Color(0xFFC62828) else Green).clickable { toggle() }, contentAlignment = Alignment.Center) {
                when (phase) {
                    1 -> Text("$cd", color = Color.White, fontSize = 36.sp, fontWeight = FontWeight.Bold)
                    2 -> Icon(Icons.Rounded.Stop, "Стоп", tint = Color.White, modifier = Modifier.size(42.dp))
                    else -> Icon(Icons.Rounded.Mic, "Запись", tint = Color.White, modifier = Modifier.size(42.dp))
                }
            }
            IconButton({ store.delete(item.n, dua); ver++; info = "Запись удалена" }, enabled = data != null && phase == 0) { Icon(Icons.Rounded.Delete, "Удалить", Modifier.size(32.dp)) }
            IconButton({ if (pos < list.size - 1) { rec?.stop(); rec = null; setIdx(pos + 1) } }, enabled = phase == 0 && pos < list.size - 1) { Icon(Icons.Rounded.SkipNext, "Следующее", Modifier.size(36.dp)) }
        }
        Text("Нажмите круг — отсчёт — читайте имя — запись сама остановится после паузы", Modifier.fillMaxWidth().padding(bottom = 10.dp), textAlign = TextAlign.Center, style = MaterialTheme.typography.bodySmall, color = Color.Gray)
    }
}

// ───────────────────────── Настройки ─────────────────────────

@OptIn(ExperimentalMaterial3Api::class)
@Composable
fun SettingsScreen(cfg: Cfg, back: () -> Unit) {
    BackHandler(onBack = back)
    Column(Modifier.fillMaxSize().statusBarsPadding().navigationBarsPadding()) {
        TopAppBar(title = { Text("Настройки записи") }, navigationIcon = { IconButton(back) { Icon(Icons.AutoMirrored.Rounded.ArrowBack, "Назад") } })
        Column(Modifier.verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
            Head("Микрофон")
            var src by remember { mutableIntStateOf(cfg.source) }
            Choice("Источник звука", listOf("Речь (лучший)" to 6, "Обычный" to 1, "Без обработки" to 9, "Видео" to 5), src) { src = it; cfg.source = it }
            Note("«Речь» — без автоусиления, обычно самый чистый. «Без обработки» — сырой звук, подходит для хорошего микрофона.")
            var sr by remember { mutableIntStateOf(cfg.sampleRate) }
            Choice("Частота записи", listOf("44,1 кГц" to 44100, "48 кГц" to 48000, "22 кГц" to 22050), sr) { sr = it; cfg.sampleRate = it }

            Head("Шумоподавление")
            var ns by remember { mutableStateOf(cfg.hwNs) }
            Sw("Шумоподавление телефона", "Встроенное в железо, есть не на всех телефонах", ns) { ns = it; cfg.hwNs = it }
            var aec by remember { mutableStateOf(cfg.hwAec) }
            Sw("Эхоподавление", "Нужно, только если комната гулкая", aec) { aec = it; cfg.hwAec = it }
            var agc by remember { mutableStateOf(cfg.hwAgc) }
            Sw("Автоусиление (AGC)", "Лучше выключить: искажает голос", agc) { agc = it; cfg.hwAgc = it }
            var nr by remember { mutableIntStateOf(cfg.nr) }
            Slide("Программное шумоподавление", nr, 0, 100, "%") { nr = it; cfg.nr = it }
            Note("Приглушает шум между звуками и в паузах. 0 — выключено, 40–60 — обычно хватает, больше — может «съедать» окончания.")
            var hp by remember { mutableIntStateOf(cfg.hpHz) }
            Choice("Фильтр низких частот (гул, дыхание)", listOf("Выкл" to 0, "60 Гц" to 60, "80 Гц" to 80, "120 Гц" to 120, "160 Гц" to 160), hp) { hp = it; cfg.hpHz = it }

            Head("Обработка записи")
            var trim by remember { mutableStateOf(cfg.trim) }
            Sw("Обрезать тишину по краям", null, trim) { trim = it; cfg.trim = it }
            var trimDb by remember { mutableIntStateOf(cfg.trimDb) }
            Slide("Порог тишины", trimDb, -70, -25, " дБ") { trimDb = it; cfg.trimDb = it }
            var pad by remember { mutableIntStateOf(cfg.padMs) }
            Slide("Тишина до и после слова", pad, 0, 600, " мс") { pad = it; cfg.padMs = it }
            var nm by remember { mutableStateOf(cfg.normalize) }
            Sw("Выровнять громкость", "Все имена будут одной громкости", nm) { nm = it; cfg.normalize = it }
            var tg by remember { mutableIntStateOf(cfg.targetDb) }
            Slide("Пиковая громкость", tg, -12, 0, " дБ") { tg = it; cfg.targetDb = it }
            var fd by remember { mutableIntStateOf(cfg.fadeMs) }
            Slide("Плавное начало и конец", fd, 0, 80, " мс") { fd = it; cfg.fadeMs = it }

            Head("Запись")
            var cdn by remember { mutableIntStateOf(cfg.countdown) }
            Slide("Отсчёт перед записью", cdn, 0, 5, " с") { cdn = it; cfg.countdown = it }
            var au by remember { mutableStateOf(cfg.autoStop) }
            Sw("Остановить сам после паузы", "Закончили имя — запись сама остановится", au) { au = it; cfg.autoStop = it }
            var sil by remember { mutableIntStateOf(cfg.silenceMs) }
            Slide("Пауза для остановки", sil, 300, 2500, " мс") { sil = it; cfg.silenceMs = it }
            var vd by remember { mutableIntStateOf(cfg.voiceDb) }
            Slide("Порог голоса (что считать речью)", vd, -60, -15, " дБ") { vd = it; cfg.voiceDb = it }
            var an by remember { mutableStateOf(cfg.autoNext) }
            Sw("Сразу переходить к следующему имени", null, an) { an = it; cfg.autoNext = it }
            var ko by remember { mutableStateOf(cfg.keepOn) }
            Sw("Не гасить экран (применится при следующем запуске)", null, ko) { ko = it; cfg.keepOn = it }
            Spacer(Modifier.height(24.dp))
        }
    }
}

@Composable private fun Head(t: String) { Spacer(Modifier.height(10.dp)); Text(t, fontWeight = FontWeight.Bold, color = Green, fontSize = 17.sp) }
@Composable private fun Note(t: String) { Text(t, style = MaterialTheme.typography.bodySmall, color = Color.Gray) }

@Composable
private fun Sw(title: String, sub: String?, v: Boolean, on: (Boolean) -> Unit) {
    Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
        Column(Modifier.weight(1f)) { Text(title); if (sub != null) Note(sub) }
        Switch(v, on)
    }
}

@Composable
private fun Slide(title: String, v: Int, lo: Int, hi: Int, unit: String, on: (Int) -> Unit) {
    Column {
        Text("$title: $v$unit")
        Slider(v.toFloat(), { on(it.roundToInt()) }, valueRange = lo.toFloat()..hi.toFloat())
    }
}

@OptIn(ExperimentalLayoutApi::class)
@Composable
private fun Choice(title: String, opts: List<Pair<String, Int>>, sel: Int, on: (Int) -> Unit) {
    Column {
        Text(title)
        FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            opts.forEach { (l, v) -> FilterChip(sel == v, { on(v) }, { Text(l) }) }
        }
    }
}
