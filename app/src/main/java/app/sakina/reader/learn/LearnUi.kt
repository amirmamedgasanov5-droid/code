package app.sakina.reader.learn

import android.content.Context
import android.speech.tts.TextToSpeech
import android.widget.Toast
import androidx.compose.animation.core.*
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.collectIsPressedAsState
import androidx.compose.foundation.isSystemInDarkTheme
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.drawBehind
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.geometry.Size
import androidx.compose.ui.graphics.*
import androidx.compose.ui.graphics.drawscope.rotate
import androidx.compose.ui.graphics.drawscope.withTransform
import androidx.compose.ui.layout.onSizeChanged
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.unit.Dp
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import app.sakina.reader.R
import app.sakina.reader.ui.ArabicFont
import java.util.Locale
import kotlin.math.PI
import kotlin.math.cos
import kotlin.math.sin
import kotlin.random.Random

/** Palette taken from the Sakina logo: deep green, emerald, gold, warm paper. */
class LC(val dark: Boolean) {
    val bg = if (dark) Color(0xFF0C1512) else Color(0xFFF8F0D8)
    val bgTop = if (dark) Color(0xFF12201A) else Color(0xFFFCF6E4)
    val card = if (dark) Color(0xFF16231D) else Color(0xFFFFFCF2)
    val cardEdge = if (dark) Color(0xFF2A3D34) else Color(0xFFE3D6AE)
    val ink = if (dark) Color(0xFFE9F0EA) else Color(0xFF123A2C)
    val sub = if (dark) Color(0xFF9DB1A5) else Color(0xFF6B7F70)
    val green = Color(0xFF1E8E63)
    val greenDark = Color(0xFF136B49)
    val deep = Color(0xFF0E5A43)
    val gold = Color(0xFFD9A62B)
    val goldDark = Color(0xFFA97C14)
    val red = Color(0xFFE5484D)
    val redDark = Color(0xFFB02E33)
    val locked = if (dark) Color(0xFF2B3732) else Color(0xFFDCD3B8)
    val lockedDark = if (dark) Color(0xFF1C2622) else Color(0xFFBDB394)
    val okBg = if (dark) Color(0xFF123324) else Color(0xFFD8F2DF)
    val badBg = if (dark) Color(0xFF3A1A1C) else Color(0xFFFFE0E0)
}

@Composable
fun lc(): LC { val d = isSystemInDarkTheme(); return remember(d) { LC(d) } }

val Float.dpf: Float get() = this

/** Chunky 3D button in the style of the path nodes: a coloured face over a darker lip that sinks when pressed. */
@Composable
fun Chunky(
    text: String, onClick: () -> Unit, modifier: Modifier = Modifier, face: Color, lip: Color, content: Color = Color.White,
    enabled: Boolean = true, height: Dp = 54.dp, radius: Dp = 18.dp, fontSize: Int = 16,
) {
    val src = remember { MutableInteractionSource() }
    val pressed by src.collectIsPressedAsState()
    val c = lc()
    val dy by animateDpAsState(if (pressed && enabled) 4.dp else 0.dp, spring(dampingRatio = 0.5f, stiffness = 900f), label = "dy")
    val f = if (enabled) face else c.locked
    val l = if (enabled) lip else c.lockedDark
    Box(modifier.height(height + 4.dp).clickable(src, null, enabled = enabled, onClick = onClick)) {
        Box(Modifier.fillMaxWidth().height(height).align(Alignment.BottomCenter).clip(RoundedCornerShape(radius)).background(l))
        Box(
            Modifier.fillMaxWidth().height(height).offset(y = dy).clip(RoundedCornerShape(radius)).background(f),
            contentAlignment = Alignment.Center,
        ) { Text(text, color = if (enabled) content else c.sub, fontWeight = FontWeight.ExtraBold, fontSize = fontSize.sp, letterSpacing = 0.6.sp) }
    }
}

/** The Sakin triangle with a gentle breathing loop; [jump] makes it hop, [mood] swaps the expression. */
@Composable
fun Sakin(size: Dp, modifier: Modifier = Modifier, sad: Boolean = false, jump: Int = 0, hop: Boolean = false) {
    val inf = rememberInfiniteTransition(label = "sakin")
    val breathe by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(1800, easing = FastOutSlowInEasing), RepeatMode.Reverse), label = "b")
    val sway by inf.animateFloat(-1f, 1f, infiniteRepeatable(tween(2600, easing = FastOutSlowInEasing), RepeatMode.Reverse), label = "s")
    val hopA by inf.animateFloat(0f, 1f, infiniteRepeatable(keyframes { durationMillis = 1600; 0f at 0; 1f at 260 using FastOutSlowInEasing; 0f at 520 using FastOutLinearInEasing; 0f at 1600 }), label = "h")
    val j = remember { Animatable(0f) }
    LaunchedEffect(jump) {
        if (jump > 0) {
            j.snapTo(0f)
            j.animateTo(1f, tween(280, easing = FastOutSlowInEasing))
            j.animateTo(0f, spring(dampingRatio = 0.35f, stiffness = 380f))
        }
    }
    Box(modifier.size(size), contentAlignment = Alignment.BottomCenter) {
        Image(
            painterResource(if (sad) R.drawable.sakin_sad else R.drawable.sakin_happy), null,
            Modifier.fillMaxSize().graphicsLayer {
                transformOrigin = TransformOrigin(0.5f, 1f)
                scaleY = 1f + breathe * 0.045f - j.value * 0.0f
                scaleX = 1f - breathe * 0.025f
                rotationZ = sway * 2.5f
                translationY = -(j.value * 0.28f + (if (hop) hopA * 0.18f else 0f)) * size.toPx()
            },
        )
    }
}

/** Counts up from 0 to [value]. */
@Composable
fun CountUp(value: Int, modifier: Modifier = Modifier, color: Color, size: Int = 26, delayMs: Int = 300, suffix: String = "") {
    val a = remember { Animatable(0f) }
    LaunchedEffect(value) { a.snapTo(0f); kotlinx.coroutines.delay(delayMs.toLong()); a.animateTo(value.toFloat(), tween(900, easing = FastOutSlowInEasing)) }
    Text("${a.value.toInt()}$suffix", modifier, color = color, fontWeight = FontWeight.ExtraBold, fontSize = size.sp)
}

/** Flame whose tongues flicker. Drawn on a canvas so it scales and can animate. */
@Composable
fun Flame(size: Dp, lit: Boolean = true, modifier: Modifier = Modifier) {
    val inf = rememberInfiniteTransition(label = "flame")
    val t by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(900, easing = LinearEasing)), label = "ft")
    val c = lc()
    Canvas(modifier.size(size)) {
        val w = this.size.width; val h = this.size.height
        val wob = if (lit) sin(t * 2 * PI).toFloat() else 0f
        val outer = Path().apply {
            moveTo(w * 0.5f, h * (0.02f - wob * 0.01f))
            cubicTo(w * (0.62f + wob * 0.03f), h * 0.22f, w * 0.92f, h * 0.38f, w * 0.88f, h * 0.66f)
            cubicTo(w * 0.86f, h * 0.9f, w * 0.68f, h * 0.99f, w * 0.5f, h * 0.99f)
            cubicTo(w * 0.32f, h * 0.99f, w * 0.14f, h * 0.9f, w * 0.12f, h * 0.66f)
            cubicTo(w * 0.1f, h * 0.48f, w * 0.26f, h * 0.38f, w * (0.34f - wob * 0.03f), h * 0.28f)
            cubicTo(w * 0.4f, h * 0.2f, w * 0.44f, h * 0.1f, w * 0.5f, h * (0.02f - wob * 0.01f))
            close()
        }
        drawPath(outer, if (lit) Brush.verticalGradient(listOf(Color(0xFFFFB02E), Color(0xFFFF6B1A)), 0f, h) else Brush.verticalGradient(listOf(c.locked, c.lockedDark)))
        val inner = Path().apply {
            moveTo(w * 0.5f, h * (0.42f + wob * 0.015f))
            cubicTo(w * 0.62f, h * 0.55f, w * 0.74f, h * 0.64f, w * 0.7f, h * 0.8f)
            cubicTo(w * 0.67f, h * 0.92f, w * 0.58f, h * 0.96f, w * 0.5f, h * 0.96f)
            cubicTo(w * 0.42f, h * 0.96f, w * 0.33f, h * 0.92f, w * 0.3f, h * 0.8f)
            cubicTo(w * 0.27f, h * 0.65f, w * 0.4f, h * 0.55f, w * 0.5f, h * (0.42f + wob * 0.015f))
            close()
        }
        drawPath(inner, if (lit) Brush.verticalGradient(listOf(Color(0xFFFFE27A), Color(0xFFFFB02E)), h * 0.4f, h) else Brush.verticalGradient(listOf(c.lockedDark, c.locked)))
    }
}

/** A faceted gem. */
@Composable
fun Gem(size: Dp, modifier: Modifier = Modifier) {
    val inf = rememberInfiniteTransition(label = "gem")
    val glint by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(2400, easing = LinearEasing)), label = "g")
    Canvas(modifier.size(size)) {
        val w = this.size.width; val h = this.size.height
        val body = Path().apply { moveTo(w * 0.2f, h * 0.15f); lineTo(w * 0.8f, h * 0.15f); lineTo(w * 0.98f, h * 0.4f); lineTo(w * 0.5f, h * 0.97f); lineTo(w * 0.02f, h * 0.4f); close() }
        drawPath(body, Brush.linearGradient(listOf(Color(0xFF66E0C4), Color(0xFF1FA7C9)), Offset.Zero, Offset(w, h)))
        val top = Path().apply { moveTo(w * 0.2f, h * 0.15f); lineTo(w * 0.8f, h * 0.15f); lineTo(w * 0.98f, h * 0.4f); lineTo(w * 0.02f, h * 0.4f); close() }
        drawPath(top, Color.White.copy(alpha = 0.28f))
        val g = glint
        if (g < 0.4f) drawCircle(Color.White.copy(alpha = (1f - g / 0.4f) * 0.9f), w * 0.07f, Offset(w * (0.3f + g), h * 0.28f))
    }
}

/** Confetti burst. Increase [trigger] to fire again. */
@Composable
fun Confetti(trigger: Int, modifier: Modifier = Modifier, count: Int = 90) {
    val colors = listOf(Color(0xFFD9A62B), Color(0xFF1E8E63), Color(0xFFE5484D), Color(0xFF4F7DDB), Color(0xFFFF8A3D), Color(0xFF8E6BD0), Color(0xFF3CC8B4))
    class P(val x: Float, val vx: Float, val vy: Float, val rot: Float, val vr: Float, val col: Color, val sz: Float, val round: Boolean)
    val parts = remember(trigger) {
        val r = Random(trigger * 31 + 7)
        List(count) { P(0.5f + (r.nextFloat() - 0.5f) * 0.3f, (r.nextFloat() - 0.5f) * 1.6f, -(0.9f + r.nextFloat() * 1.3f), r.nextFloat() * 360f, (r.nextFloat() - 0.5f) * 720f, colors[r.nextInt(colors.size)], 6f + r.nextFloat() * 8f, r.nextInt(3) == 0) }
    }
    val a = remember(trigger) { Animatable(0f) }
    LaunchedEffect(trigger) { if (trigger > 0) a.animateTo(1f, tween(2600, easing = LinearEasing)) }
    if (trigger > 0 && a.value < 1f) Canvas(modifier.fillMaxSize()) {
        val t = a.value * 2.2f
        parts.forEach { p ->
            val x = (p.x + p.vx * t * 0.5f) * size.width
            val y = size.height * 0.35f + (p.vy * t + 2.4f * t * t) * size.height * 0.32f
            val alpha = (1f - (a.value - 0.65f).coerceAtLeast(0f) / 0.35f).coerceIn(0f, 1f)
            withTransform({ rotate(p.rot + p.vr * t, Offset(x, y)) }) {
                if (p.round) drawCircle(p.col.copy(alpha = alpha), p.sz * 0.5f * density, Offset(x, y))
                else drawRect(p.col.copy(alpha = alpha), Offset(x - p.sz * density / 2, y - p.sz * density / 3), Size(p.sz * density, p.sz * density * 0.6f))
            }
        }
    }
}

/** Slowly twinkling stars behind the path. */
@Composable
fun Twinkle(modifier: Modifier = Modifier, count: Int = 26) {
    val inf = rememberInfiniteTransition(label = "tw")
    val t by inf.animateFloat(0f, 1f, infiniteRepeatable(tween(5200, easing = LinearEasing)), label = "t")
    val c = lc()
    val stars = remember { val r = Random(42); List(count) { floatArrayOf(r.nextFloat(), r.nextFloat(), 1.5f + r.nextFloat() * 2.5f, r.nextFloat()) } }
    Canvas(modifier) {
        stars.forEach { s ->
            val a = (0.5f + 0.5f * sin((t + s[3]) * 2 * PI).toFloat()) * (if (c.dark) 0.55f else 0.35f)
            val col = if (c.dark) Color.White else c.gold
            drawCircle(col.copy(alpha = a), s[2] * density, Offset(s[0] * size.width, s[1] * size.height))
        }
    }
}

/** Plays Arabic through the system voice if one is installed. */
object Voice {
    /** Нейросетевой арабский голос (Piper через sherpa-onnx). Системный синтезатор телефона не используется. */
    var available by mutableStateOf(false); private set
    var progress by mutableStateOf<Float?>(null); private set
    var error by mutableStateOf(false); private set
    private var engine: com.k2fsa.sherpa.onnx.OfflineTts? = null
    private var track: android.media.AudioTrack? = null
    private val urls = java.util.concurrent.ConcurrentHashMap<String, String>()
    private var player: android.media.MediaPlayer? = null
    private val io = java.util.concurrent.Executors.newSingleThreadExecutor()
    private val synth = java.util.concurrent.Executors.newSingleThreadExecutor()
    private val main = android.os.Handler(android.os.Looper.getMainLooper())
    @Volatile private var gen = 0
    var ready by mutableStateOf(false); private set
    /** Последний результат синтеза для диагностики: показывается в настройках. */
    var lastInfo by mutableStateOf(""); private set

    private const val BASE = "https://huggingface.co/csukuangfj/vits-piper-ar_JO-kareem-medium/resolve/main/"
    private fun dir(ctx: Context) = java.io.File(ctx.filesDir, "tts/ar").also { it.mkdirs() }
    fun modelReady(ctx: Context) = java.io.File(dir(ctx), "model.onnx").length() > 1_000_000 && java.io.File(dir(ctx), "tokens.txt").exists()

    /** Запись живого чтеца для текста (слова и аяты Корана). */
    fun register(text: String, url: String) { urls[text] = url }
    fun hasRecording(text: String) = urls.containsKey(text)

    fun init(ctx: Context) {
        ready = true
        available = modelReady(ctx)
    }

    fun download(ctx: Context) {
        if (progress != null) return
        error = false; progress = 0f
        Thread {
            try {
                fetch(BASE + "tokens.txt", java.io.File(dir(ctx), "tokens.txt")) { }
                fetch(BASE + "ar_JO-kareem-medium.onnx", java.io.File(dir(ctx), "model.onnx")) { p -> main.post { progress = p } }
                main.post { available = true; Toast.makeText(ctx, "Голос скачан", Toast.LENGTH_SHORT).show() }
            } catch (e: Exception) { java.io.File(dir(ctx), "model.onnx").delete(); main.post { error = true; Toast.makeText(ctx, "Не удалось скачать голос. Проверьте интернет.", Toast.LENGTH_LONG).show() } }
            finally { main.post { progress = null } }
        }.start()
    }

    private fun fetch(url: String, to: java.io.File, on: (Float) -> Unit) {
        val tmp = java.io.File(to.path + ".part")
        val c = java.net.URL(url).openConnection() as java.net.HttpURLConnection
        c.connectTimeout = 20000; c.readTimeout = 30000; c.instanceFollowRedirects = true
        val total = c.contentLengthLong
        c.inputStream.use { i -> tmp.outputStream().use { o ->
            val buf = ByteArray(64 * 1024); var done = 0L; var n: Int
            while (i.read(buf).also { n = it } > 0) { o.write(buf, 0, n); done += n; if (total > 0) on(done.toFloat() / total) }
        } }
        tmp.renameTo(to)
    }

    private fun espeak(ctx: Context): String {
        val d = java.io.File(ctx.filesDir, "tts/espeak-ng-data")
        val mark = java.io.File(ctx.filesDir, "tts/espeak2.ok")
        if (!mark.exists()) {
            d.deleteRecursively()
            fun copy(path: String, to: java.io.File) {
                val l = ctx.assets.list(path)
                if (l.isNullOrEmpty()) { to.parentFile?.mkdirs(); ctx.assets.open(path).use { i -> to.outputStream().use { i.copyTo(it) } } }
                else { to.mkdirs(); l.forEach { copy("$path/$it", java.io.File(to, it)) } }
            }
            copy("espeak-ng-data", d); mark.writeText("1")
        }
        return d.path
    }

    @Synchronized private fun load(ctx: Context): com.k2fsa.sherpa.onnx.OfflineTts {
        engine?.let { return it }
        val dd = dir(ctx)
        val vits = com.k2fsa.sherpa.onnx.OfflineTtsVitsModelConfig(model = java.io.File(dd, "model.onnx").path, tokens = java.io.File(dd, "tokens.txt").path, dataDir = espeak(ctx))
        val cfg = com.k2fsa.sherpa.onnx.OfflineTtsConfig(model = com.k2fsa.sherpa.onnx.OfflineTtsModelConfig(vits = vits, numThreads = 3, debug = false, provider = "cpu"))
        return com.k2fsa.sherpa.onnx.OfflineTts(null, cfg).also { engine = it }
    }

    fun say(ctx: Context, text: String) {
        val my = ++gen
        runCatching { player?.release(); player = null; track?.pause(); track?.flush() }
        val url = urls[text]
        if (url != null) {
            io.execute {
                val f = runCatching { cached(ctx.applicationContext, url) }.getOrNull()
                main.post { if (my == gen) { if (f == null || !play(f)) speak(ctx.applicationContext, text, my) } }
            }
        } else speak(ctx.applicationContext, text, my)
    }

    private fun speak(ctx: Context, text: String, my: Int) {
        if (!modelReady(ctx)) {
            if (progress != null) toast(ctx, "Голос скачивается: ${((progress ?: 0f) * 100).toInt()}%. Подождите.")
            else { toast(ctx, "Скачиваю арабский голос (63 МБ). Нужен интернет."); download(ctx) }
            return
        }
        synth.execute {
            if (my != gen) return@execute
            try {
                val t = load(ctx)
                val a = t.generate(text, 0, 0.85f)
                main.post { lastInfo = "отсчётов ${a.samples.size}, ${t.sampleRate()} Гц, ${"%.1f".format(a.samples.size / t.sampleRate().toFloat())} с" }
                if (a.samples.isEmpty()) { toast(ctx, "Голос вернул пустой звук для этого текста."); return@execute }
                if (my != gen) return@execute
                val sr = t.sampleRate()
                var peak = 0f; for (x in a.samples) { val v = Math.abs(x); if (v > peak) peak = v }
                val gain = if (peak > 0.001f) minOf(4f, 0.9f / peak) else 1f
                val lead = sr / 5; val tail = sr / 3
                val pcm = FloatArray(lead + a.samples.size + tail)
                for (k in a.samples.indices) pcm[lead + k] = a.samples[k] * gain
                val at = android.media.AudioTrack.Builder()
                    .setAudioAttributes(android.media.AudioAttributes.Builder().setUsage(android.media.AudioAttributes.USAGE_MEDIA).setContentType(android.media.AudioAttributes.CONTENT_TYPE_SPEECH).build())
                    .setAudioFormat(android.media.AudioFormat.Builder().setSampleRate(sr).setEncoding(android.media.AudioFormat.ENCODING_PCM_FLOAT).setChannelMask(android.media.AudioFormat.CHANNEL_OUT_MONO).build())
                    .setBufferSizeInBytes(pcm.size * 4).setTransferMode(android.media.AudioTrack.MODE_STATIC).build()
                track?.release(); track = at
                at.write(pcm, 0, pcm.size, android.media.AudioTrack.WRITE_BLOCKING)
                at.setVolume(1f)
                if (my == gen) at.play()
            } catch (e: Throwable) { toast(ctx, "Голос не запустился: ${e.javaClass.simpleName} ${e.message?.take(80) ?: ""}") }
        }
    }

    private fun toast(ctx: Context, t: String) { main.post { Toast.makeText(ctx, t, Toast.LENGTH_LONG).show() } }

    private fun cached(ctx: Context, url: String): java.io.File {
        if (url.startsWith("asset:")) {
            val name = url.removePrefix("asset:")
            val f = java.io.File(ctx.cacheDir, "aud/" + name.replace('/', '_')).also { it.parentFile?.mkdirs() }
            if (!f.exists() || f.length() < 500) ctx.assets.open(name).use { i -> f.outputStream().use { o -> i.copyTo(o) } }
            return f
        }
        val dir = java.io.File(ctx.cacheDir, "aud").apply { mkdirs() }
        val f = java.io.File(dir, url.hashCode().toUInt().toString(16) + ".mp3")
        if (f.exists() && f.length() > 500) return f
        val c = java.net.URL(url).openConnection() as java.net.HttpURLConnection
        c.connectTimeout = 6000; c.readTimeout = 8000
        c.inputStream.use { i -> f.outputStream().use { o -> i.copyTo(o) } }
        if (f.length() < 500) { f.delete(); error("bad") }
        return f
    }

    private fun play(f: java.io.File): Boolean = runCatching {
        player?.release()
        player = android.media.MediaPlayer().apply {
            setDataSource(f.absolutePath); setOnCompletionListener { it.release(); if (player === it) player = null }; prepare(); start()
        }
        true
    }.getOrDefault(false)
}

/** Short feedback beeps, off if the learner turned sound off. */
object Beep {
    private var tg: android.media.ToneGenerator? = null
    fun ok() = play(android.media.ToneGenerator.TONE_PROP_ACK, 120)
    fun bad() = play(android.media.ToneGenerator.TONE_PROP_NACK, 160)
    fun done() = play(android.media.ToneGenerator.TONE_CDMA_CONFIRM, 400)
    private fun play(tone: Int, ms: Int) {
        if (!LP.sound) return
        runCatching {
            val g = tg ?: android.media.ToneGenerator(android.media.AudioManager.STREAM_MUSIC, 35).also { tg = it }
            g.startTone(tone, ms)
        }
    }
}

@Composable
fun ArabicText(text: String, size: Int, color: Color, modifier: Modifier = Modifier, align: TextAlign = TextAlign.Center) {
    androidx.compose.runtime.CompositionLocalProvider(androidx.compose.ui.platform.LocalLayoutDirection provides androidx.compose.ui.unit.LayoutDirection.Rtl) {
        Text(text, modifier, color = color, fontFamily = ArabicFont, fontSize = size.sp, lineHeight = (size * 1.6f).sp, textAlign = align)
    }
}

/** Little round stat chip used on the top bar. */
@Composable
fun StatChip(icon: @Composable () -> Unit, value: String, color: Color, modifier: Modifier = Modifier, onClick: (() -> Unit)? = null) {
    Row(
        modifier.clip(RoundedCornerShape(14.dp)).then(if (onClick != null) Modifier.clickable { onClick() } else Modifier).padding(horizontal = 8.dp, vertical = 6.dp),
        verticalAlignment = Alignment.CenterVertically, horizontalArrangement = Arrangement.spacedBy(5.dp),
    ) { icon(); Text(value, color = color, fontWeight = FontWeight.ExtraBold, fontSize = 16.sp) }
}

@Composable
fun Heart(size: Dp, filled: Boolean = true, modifier: Modifier = Modifier) {
    val c = lc()
    Canvas(modifier.size(size)) {
        val w = this.size.width; val h = this.size.height
        val p = Path().apply {
            moveTo(w * 0.5f, h * 0.92f)
            cubicTo(w * 0.05f, h * 0.58f, w * 0.0f, h * 0.2f, w * 0.27f, h * 0.12f)
            cubicTo(w * 0.42f, h * 0.08f, w * 0.5f, h * 0.2f, w * 0.5f, h * 0.28f)
            cubicTo(w * 0.5f, h * 0.2f, w * 0.58f, h * 0.08f, w * 0.73f, h * 0.12f)
            cubicTo(w * 1.0f, h * 0.2f, w * 0.95f, h * 0.58f, w * 0.5f, h * 0.92f)
            close()
        }
        drawPath(p, if (filled) Brush.verticalGradient(listOf(Color(0xFFFF6B6F), Color(0xFFE5484D))) else Brush.verticalGradient(listOf(c.locked, c.lockedDark)))
        if (filled) drawCircle(Color.White.copy(alpha = 0.5f), w * 0.07f, Offset(w * 0.28f, h * 0.28f))
    }
}
