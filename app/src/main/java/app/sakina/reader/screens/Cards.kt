package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import androidx.compose.foundation.gestures.detectTapGestures
import androidx.compose.foundation.gestures.detectHorizontalDragGestures
import androidx.compose.ui.input.pointer.pointerInput
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext
import app.sakina.reader.ui.LoadingButton
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.graphics.*
import android.net.Uri
import android.os.Build
import android.provider.MediaStore
import android.text.Layout
import android.text.StaticLayout
import android.text.TextPaint
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.border
import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.horizontalScroll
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
import androidx.compose.ui.graphics.asImageBitmap
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.core.content.FileProvider
import androidx.core.content.res.ResourcesCompat
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.R
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.File

/** Содержимое карточки + способ открыть редактор из любого места приложения. */
class CardContent(text: String, arabic: String = "", source: String = "") {
    val text = app.sakina.reader.ui.cleanMarks(text)
    val arabic = app.sakina.reader.ui.cleanMarks(arabic)
    val source = app.sakina.reader.ui.cleanMarks(source)
}

object Cards {
    var draft: CardContent = CardContent("")
    var nav: NavController? = null
    fun open(content: CardContent) { draft = content; nav?.navigate("card") }

    class Theme(val name: String, val top: Int, val bottom: Int, val text: Int, val accent: Int)
    val themes = listOf(
        Theme("Изумруд", 0xFF138A76.toInt(), 0xFF063A38.toInt(), 0xFFFFFFFF.toInt(), 0xFFE8D28A.toInt()),
        Theme("Ночь", 0xFF223660.toInt(), 0xFF0A1228.toInt(), 0xFFFFFFFF.toInt(), 0xFFE0C27A.toInt()),
        Theme("Песок", 0xFFF8EFD9.toInt(), 0xFFE5D0A2.toInt(), 0xFF3A2D14.toInt(), 0xFF9A7B2F.toInt()),
        Theme("Бордо", 0xFF86243F.toInt(), 0xFF35091B.toInt(), 0xFFFFFFFF.toInt(), 0xFFF0CF8A.toInt()),
        Theme("Графит", 0xFF34383D.toInt(), 0xFF111315.toInt(), 0xFFFFFFFF.toInt(), 0xFFD0D0D0.toInt()),
        Theme("Мята", 0xFFEAF5EF.toInt(), 0xFFC4DFD0.toInt(), 0xFF123B2C.toInt(), 0xFF1F7A5A.toInt()),
    )
    val fonts = listOf("Рукописный", "Современный", "Классика", "Курсив")

    class Spec(val content: CardContent, val theme: Int, val font: Int, val scale: Float, val logo: Int, val bg: Boolean, val pattern: Boolean = true)

    fun logoFile(ctx: Context) = File(ctx.filesDir, "card_logo.png")
    fun bgFile(ctx: Context) = File(ctx.filesDir, "card_bg.jpg")

    private fun typeface(ctx: Context, i: Int): Typeface = when (i) {
        0 -> ResourcesCompat.getFont(ctx, R.font.marck_script)
        1 -> ResourcesCompat.getFont(ctx, R.font.manrope)
        2 -> Typeface.SERIF
        else -> Typeface.create(Typeface.SERIF, Typeface.ITALIC)
    } ?: Typeface.DEFAULT

    private fun paint(color: Int, size: Float, tf: Typeface) = TextPaint(Paint.ANTI_ALIAS_FLAG).apply { this.color = color; textSize = size; typeface = tf }

    private fun layout(t: CharSequence, p: TextPaint, w: Int, align: Layout.Alignment = Layout.Alignment.ALIGN_CENTER, rtl: Boolean = false) =
        StaticLayout.Builder.obtain(t, 0, t.length, p, w).setAlignment(align).setLineSpacing(0f, if (rtl) 1.35f else 1.18f)
            .setTextDirection(if (rtl) android.text.TextDirectionHeuristics.RTL else android.text.TextDirectionHeuristics.FIRSTSTRONG_LTR).build()

    private fun sparkle(c: Canvas, x: Float, y: Float, r: Float, p: Paint) {
        val path = Path()
        path.moveTo(x, y - r); path.quadTo(x, y, x + r, y); path.quadTo(x, y, x, y + r); path.quadTo(x, y, x - r, y); path.quadTo(x, y, x, y - r)
        c.drawPath(path, p)
    }

    /** Рисуем карточку 1080×1350, затем масштабируем до нужной ширины. */
    fun render(ctx: Context, spec: Spec, width: Int = 1080): Bitmap {
        val W = 1080f
        val k = width / W
        val th = themes[spec.theme.coerceIn(0, themes.lastIndex)]
        var textColor = th.text; var accent = th.accent
        val bgBmp = if (spec.bg) bgFile(ctx).takeIf { it.exists() }?.let { BitmapFactory.decodeFile(it.path) } else null
        if (bgBmp != null) { textColor = 0xFFFFFFFF.toInt(); accent = 0xFFE8D28A.toInt() }
        // Измеряем текст заранее: длинный текст не обрезается, а растягивает карточку вниз.
        val topY = 120f + (if (spec.logo == 1 || spec.logo == 2) 190f + 50f else 50f)
        val boxL = 120f; val boxW = (W - 240).toInt()
        val tf = typeface(ctx, spec.font); val ar = ResourcesCompat.getFont(ctx, R.font.kfgqpc_uthmanic_hafs) ?: Typeface.DEFAULT
        var size = 74f * spec.scale
        var tl: StaticLayout; var al: StaticLayout? = null; var total: Float
        val baseH = 1350f
        while (true) {
            tl = layout(spec.content.text, paint(textColor, size, tf), boxW)
            al = if (spec.content.arabic.isNotBlank()) layout(spec.content.arabic, paint(textColor, size * 0.95f, ar), boxW, rtl = true) else null
            total = tl.height + (al?.let { it.height + 40f } ?: 0f)
            if (topY + total <= baseH - 250f || size <= 44f) break
            size -= 3f
        }
        val srcH = if (spec.content.source.isNotBlank()) layout(spec.content.source, paint(accent, 38f, typeface(ctx, 1)), boxW).height.toFloat() else 0f
        val H = minOf(maxOf(baseH, topY + total + 250f + maxOf(0f, srcH - 90f)), 9000f)
        val bmp = Bitmap.createBitmap(width, (H * k).toInt(), Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp); c.scale(k, k)
        val bgPaint = Paint(Paint.ANTI_ALIAS_FLAG)
        if (bgBmp != null) {
            val s = maxOf(W / bgBmp.width, H / bgBmp.height)
            val dw = bgBmp.width * s; val dh = bgBmp.height * s
            c.drawBitmap(bgBmp, null, RectF((W - dw) / 2, (H - dh) / 2, (W + dw) / 2, (H + dh) / 2), bgPaint)
            c.drawRect(0f, 0f, W, H, Paint().apply { shader = LinearGradient(0f, 0f, 0f, H, 0x66000000, 0xCC000000.toInt(), Shader.TileMode.CLAMP) })
            textColor = 0xFFFFFFFF.toInt(); accent = 0xFFE8D28A.toInt()
        } else {
            bgPaint.shader = LinearGradient(0f, 0f, W * 0.3f, H, th.top, th.bottom, Shader.TileMode.CLAMP)
            c.drawRect(0f, 0f, W, H, bgPaint)
            c.drawCircle(W / 2, H * 0.3f, 520f, Paint().apply { shader = RadialGradient(W / 2, H * 0.3f, 520f, 0x22FFFFFF, 0x00FFFFFF, Shader.TileMode.CLAMP) })
        }
        if (spec.pattern) {
            val wm: Bitmap? = when (spec.logo) {
                2 -> logoFile(ctx).takeIf { it.exists() }?.let { BitmapFactory.decodeFile(it.path) }
                else -> BitmapFactory.decodeResource(ctx.resources, R.drawable.logo_mark)
            }
            if (wm != null) {
                val tw = 300f; val th2 = tw * wm.height / wm.width
                val wp = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG).apply { alpha = 22 }
                if (spec.logo != 2) wp.colorFilter = PorterDuffColorFilter(accent, PorterDuff.Mode.SRC_IN)
                c.save(); c.rotate(-18f, W / 2, H / 2)
                var row = 0; var yy = -300f
                while (yy < H + 300) {
                    var xx = -300f - (if (row % 2 == 0) 0f else tw * 0.55f)
                    while (xx < W + 300) { c.drawBitmap(wm, null, RectF(xx, yy, xx + tw, yy + th2), wp); xx += tw * 1.1f }
                    yy += th2 + 70f; row++
                }
                c.restore()
            }
        }
        val line = Paint(Paint.ANTI_ALIAS_FLAG).apply { style = Paint.Style.STROKE; color = accent }
        line.strokeWidth = 4f; line.alpha = 210; c.drawRoundRect(40f, 40f, W - 40, H - 40, 52f, 52f, line)
        line.strokeWidth = 1.6f; line.alpha = 120; c.drawRoundRect(60f, 60f, W - 60, H - 60, 40f, 40f, line)
        val fill = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = accent }
        for ((x, y) in listOf(110f to 110f, W - 110 to 110f, 110f to H - 110, W - 110 to H - 110)) sparkle(c, x, y, 20f, fill)

        // логотип
        var top = 120f
        val logoBmp: Bitmap? = when (spec.logo) {
            1 -> BitmapFactory.decodeResource(ctx.resources, R.drawable.logo_mark)
            2 -> logoFile(ctx).takeIf { it.exists() }?.let { BitmapFactory.decodeFile(it.path) }
            else -> null
        }
        if (logoBmp != null) {
            val k0 = minOf(460f / logoBmp.width, 190f / logoBmp.height)
            val lw = logoBmp.width * k0; val lh = logoBmp.height * k0
            val p = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
            if (spec.logo == 1) p.colorFilter = PorterDuffColorFilter(accent, PorterDuff.Mode.SRC_IN)
            c.drawBitmap(logoBmp, null, RectF(W / 2 - lw / 2, top + (190f - lh) / 2, W / 2 + lw / 2, top + (190f - lh) / 2 + lh), p)
            line.strokeWidth = 2f; line.alpha = 150
            c.drawLine(120f, top + 95f, W / 2 - lw / 2 - 30, top + 95f, line)
            c.drawLine(W / 2 + lw / 2 + 30, top + 95f, W - 120, top + 95f, line)
            val s = 190f
            top += s + 50
        } else top += 50

        // текст
        val bottomLimit = H - 250f
        val avail = bottomLimit - top
        var y = top + maxOf(0f, (avail - total) / 2)
        if (al != null) { c.save(); c.translate(boxL, y); al.draw(c); c.restore(); y += al.height + 40f }
        c.save(); c.translate(boxL, y); tl.draw(c); c.restore()

        // источник
        val sy = H - 235f
        line.strokeWidth = 2f; line.alpha = 170
        c.drawLine(W / 2 - 200, sy, W / 2 - 24, sy, line); c.drawLine(W / 2 + 24, sy, W / 2 + 200, sy, line)
        c.save(); c.translate(W / 2, sy); c.rotate(45f); c.drawRect(-8f, -8f, 8f, 8f, fill); c.restore()
        if (spec.content.source.isNotBlank()) {
            val sl = layout(spec.content.source, paint(accent, 38f, typeface(ctx, 1)), boxW)
            c.save(); c.translate(boxL, sy + 30); sl.draw(c); c.restore()
        }
        val fp = paint(accent, 28f, typeface(ctx, 1)).apply { alpha = 170; textAlign = Paint.Align.CENTER; letterSpacing = 0.2f }
        c.drawText("САКИНА", W / 2, H - 88f, fp)
        return bmp
    }

    fun saveCache(ctx: Context, bmp: Bitmap): Uri {
        val f = File(ctx.cacheDir, "share/card_${System.currentTimeMillis()}.png"); f.parentFile?.mkdirs()
        f.outputStream().use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
        return FileProvider.getUriForFile(ctx, "${ctx.packageName}.files", f)
    }

    fun share(ctx: Context, bmp: Bitmap) {
        val i = Intent(Intent.ACTION_SEND).setType("image/png").putExtra(Intent.EXTRA_STREAM, saveCache(ctx, bmp)).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        ctx.startActivity(Intent.createChooser(i, "Поделиться карточкой"))
    }

    fun saveToGallery(ctx: Context, bmp: Bitmap): Boolean = try {
        if (Build.VERSION.SDK_INT >= 29) {
            val v = ContentValues().apply {
                put(MediaStore.Images.Media.DISPLAY_NAME, "sakina_${System.currentTimeMillis()}.png"); put(MediaStore.Images.Media.MIME_TYPE, "image/png")
                put(MediaStore.Images.Media.RELATIVE_PATH, "Pictures/Sakina")
            }
            val uri = ctx.contentResolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, v)!!
            ctx.contentResolver.openOutputStream(uri)!!.use { bmp.compress(Bitmap.CompressFormat.PNG, 100, it) }
            true
        } else false
    } catch (_: Exception) { false }

    /** Копирует выбранное изображение в память приложения, уменьшая до maxSide. */
    fun importImage(ctx: Context, uri: Uri, dest: File, maxSide: Int, png: Boolean): Boolean = try {
        val opts = BitmapFactory.Options().apply { inJustDecodeBounds = true }
        ctx.contentResolver.openInputStream(uri)?.use { BitmapFactory.decodeStream(it, null, opts) }
        var sample = 1; while (maxOf(opts.outWidth, opts.outHeight) / sample > maxSide * 2) sample *= 2
        val bmp = ctx.contentResolver.openInputStream(uri)!!.use { BitmapFactory.decodeStream(it, null, BitmapFactory.Options().apply { inSampleSize = sample }) }!!
        val k = maxSide / maxOf(bmp.width, bmp.height).toFloat()
        val out = if (k < 1f) Bitmap.createScaledBitmap(bmp, (bmp.width * k).toInt(), (bmp.height * k).toInt(), true) else bmp
        dest.outputStream().use { out.compress(if (png) Bitmap.CompressFormat.PNG else Bitmap.CompressFormat.JPEG, 90, it) }
        true
    } catch (_: Exception) { false }
}

/** Карточка-превью: перерисовывается при изменении параметров. */
@Composable
fun CardPreview(spec: Cards.Spec, modifier: Modifier = Modifier, onBitmap: (Bitmap) -> Unit = {}) {
    val ctx = LocalContext.current
    var bmp by remember { mutableStateOf<Bitmap?>(null) }
    LaunchedEffect(spec.content.text, spec.content.arabic, spec.content.source, spec.theme, spec.font, spec.scale, spec.logo, spec.bg, spec.pattern) {
        val b = withContext(Dispatchers.Default) { Cards.render(ctx, spec, 1080) }
        bmp = b; onBitmap(b)
    }
    Box(modifier.fillMaxWidth().aspectRatio(bmp?.let { it.width / it.height.toFloat() } ?: 0.8f).clip(RoundedCornerShape(20.dp)).background(MaterialTheme.colorScheme.surfaceVariant), contentAlignment = Alignment.Center) {
        bmp?.let { Image(it.asImageBitmap(), "Карточка", Modifier.fillMaxSize(), filterQuality = androidx.compose.ui.graphics.FilterQuality.High) }
    }
}

fun specFrom(p: Prefs, content: CardContent) =
    Cards.Spec(content, p.intOf("card_theme", 0), p.intOf("card_font", 0), p.intOf("card_scale", 100) / 100f, p.intOf("card_logo", 1), p.intOf("card_bg", 0) == 1, p.intOf("card_pattern", 1) == 1)

@Composable
@OptIn(ExperimentalLayoutApi::class)
fun CardEditorScreen(c: AppContainer, nav: NavController) {
    val p = c.prefs
    val ctx = LocalContext.current
    var text by remember { mutableStateOf(Cards.draft.text) }
    var arabic by remember { mutableStateOf(Cards.draft.arabic) }
    var source by remember { mutableStateOf(Cards.draft.source) }
    var theme by remember { mutableIntStateOf(p.intOf("card_theme", 0)) }
    var font by remember { mutableIntStateOf(p.intOf("card_font", 0)) }
    var scale by remember { mutableFloatStateOf(p.intOf("card_scale", 100) / 100f) }
    var logo by remember { mutableIntStateOf(p.intOf("card_logo", 1)) }
    var bg by remember { mutableStateOf(p.intOf("card_bg", 0) == 1 && Cards.bgFile(ctx).exists()) }
    var pattern by remember { mutableStateOf(p.intOf("card_pattern", 1) == 1) }
    var current by remember { mutableStateOf<Bitmap?>(null) }
    var busy by remember { mutableIntStateOf(0) }
    val scope = rememberCoroutineScope()
    val pickBg = rememberLauncherForActivityResult(ActivityResultContracts.GetContent()) { uri ->
        if (uri != null && Cards.importImage(ctx, uri, Cards.bgFile(ctx), 1600, false)) { bg = true; p.putInt("card_bg", 1) }
    }
    val spec = Cards.Spec(CardContent(text, arabic, source), theme, font, scale, logo, bg, pattern)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Карточка", onBack = { nav.popBackStack() }) },
        bottomBar = {
            Surface(tonalElevation = 3.dp, shadowElevation = 6.dp) {
                Row(Modifier.navigationBarsPadding().padding(12.dp), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                    OutlinedButton({
                        if (busy != 0 || current == null) return@OutlinedButton
                        busy = 1
                        scope.launch {
                            val ok = withContext(Dispatchers.Default) { Cards.saveToGallery(ctx, Cards.render(ctx, spec, 2160)) }
                            busy = 0
                            android.widget.Toast.makeText(ctx, if (ok) "Сохранено в Pictures/Sakina" else "Сохранение доступно с Android 10 — используйте «Поделиться»", android.widget.Toast.LENGTH_LONG).show()
                        }
                    }, Modifier.weight(1f).height(52.dp), enabled = busy == 0) {
                        if (busy == 1) CircularProgressIndicator(Modifier.size(18.dp), strokeWidth = 2.dp) else Icon(Icons.Rounded.Download, null)
                        Spacer(Modifier.width(8.dp)); Text(if (busy == 1) "Сохраняем…" else "Сохранить")
                    }
                    LoadingButton("Поделиться", "Готовим…", busy == 2, {
                        if (busy != 0) return@LoadingButton
                        busy = 2
                        scope.launch { val bmp = withContext(Dispatchers.Default) { Cards.render(ctx, spec, 2160) }; busy = 0; Cards.share(ctx, bmp) }
                    }, Modifier.weight(1f).height(52.dp), enabled = busy != 1, icon = { Icon(Icons.Rounded.Share, null) })
                }
            }
        }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            CardPreview(spec) { current = it }
            Text("Тема", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(Modifier.fillMaxWidth(), horizontalArrangement = Arrangement.spacedBy(10.dp)) {
                Cards.themes.forEachIndexed { i, t ->
                    Box(
                        Modifier.size(44.dp).clip(CircleShape).background(androidx.compose.ui.graphics.Brush.linearGradient(listOf(androidx.compose.ui.graphics.Color(t.top), androidx.compose.ui.graphics.Color(t.bottom))))
                            .border(if (theme == i && !bg) 3.dp else 1.dp, if (theme == i && !bg) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.outline, CircleShape)
                            .clickable { theme = i; bg = false; p.putInt("card_theme", i); p.putInt("card_bg", 0) },
                    )
                }
            }
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedButton({ pickBg.launch("image/*") }) { Icon(Icons.Rounded.Image, null); Spacer(Modifier.width(6.dp)); Text("Своё фото") }
                if (bg) TextButton({ bg = false; p.putInt("card_bg", 0) }) { Text("Убрать фото") }
            }
            Row(Modifier.fillMaxWidth(), verticalAlignment = Alignment.CenterVertically) {
                Text("Узор из надписей на фоне", Modifier.weight(1f))
                Switch(pattern, { pattern = it; p.putInt("card_pattern", if (it) 1 else 0) })
            }
            Text("Шрифт", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
            FlowRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) { Cards.fonts.forEachIndexed { i, n -> Pill(n, font == i) { font = i; p.putInt("card_font", i) } } }
            Text("Размер текста: ${(scale * 100).toInt()}%", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Slider(scale, { scale = it }, valueRange = 0.6f..1.4f, onValueChangeFinished = { p.putInt("card_scale", (scale * 100).toInt()) })
            Text("Логотип", style = MaterialTheme.typography.labelLarge, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                Pill("Нет", logo == 0) { logo = 0; p.putInt("card_logo", 0) }
                Pill("Сакина", logo == 1) { logo = 1; p.putInt("card_logo", 1) }
                if (Cards.logoFile(ctx).exists()) Pill("Мой", logo == 2) { logo = 2; p.putInt("card_logo", 2) }
            }
            Text("Свой логотип загружается в Настройки → Карточки.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            OutlinedTextField(text, { text = it }, Modifier.fillMaxWidth(), label = { Text("Текст") }, minLines = 3)
            OutlinedTextField(arabic, { arabic = it }, Modifier.fillMaxWidth(), label = { Text("Арабский текст (необязательно)") }, minLines = 1)
            OutlinedTextField(source, { source = it }, Modifier.fillMaxWidth(), label = { Text("Источник (необязательно)") })
            Spacer(Modifier.height(8.dp))
        }
    }
}

/** «Мудрость»: случайная цитата на красивой карточке. */
private val wisdomCats = listOf("Все", "Аяты", "Хадисы", "40 хадисов", "Слова учёных")

private var wisdomCache: List<Pair<String, String>>? = null
/** Complete, self-contained sayings of the Prophet ﷺ picked from the useful chapters (faith, knowledge, manners, supplications). */
fun wisdomHadith(ctx: android.content.Context): List<Pair<String, String>> = wisdomCache ?: runCatching {
    ctx.assets.open("wisdom_hadith.tsv").bufferedReader().readLines().mapNotNull { l -> l.split('\t').takeIf { it.size == 2 }?.let { it[0] to it[1] } }
}.getOrDefault(emptyList()).also { wisdomCache = it }

private fun wisdomPick(ctx: android.content.Context, c: AppContainer, cat: Int, rnd: kotlin.random.Random): CardContent {
    val kind = if (cat == 0) rnd.nextInt(1, 5) else cat
    when (kind) {
        1 -> repeat(40) {
            val ref = Quran.byGlobalIndex(rnd.nextInt(6236))
            val t = RichText.plain(Quran.translated(c.prefs.mainTranslation, ref.sura, ref.aya)).trim()
            if (t.length in 40..260) return CardContent(t, RichText.plain(Quran.arabic(Script.Uthmani, ref.sura, ref.aya)), ayahTitle(ref.sura, ref.aya))
        }
        2 -> {
            val l = wisdomHadith(ctx)
            if (l.isNotEmpty()) { val h = l[rnd.nextInt(l.size)]; return CardContent(h.first, "", h.second) }
        }
        3 -> {
            val hs = Content.hadiths.filter { RichText.plain(it.text).trim().length in 40..460 }
            if (hs.isNotEmpty()) {
                val h = hs[rnd.nextInt(hs.size)]
                return CardContent(RichText.plain(h.text).trim(), "", "40 хадисов ан-Навави, " + RichText.plain(h.title).substringBefore('.'))
            }
        }
    }
    val q = Content.scholarSayings.map { RichText.plain(it).trim() }.filter { it.length in 30..420 }
    return CardContent(q[rnd.nextInt(q.size.coerceAtLeast(1))], "", "Слова учёных")
}

@Composable
fun WisdomScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    var cat by rememberSaveable { mutableIntStateOf(0) }
    var seed by rememberSaveable { mutableIntStateOf((System.currentTimeMillis() / 86400000L).toInt()) }
    val content = remember(cat, seed) { wisdomPick(ctx, c, cat, kotlin.random.Random(seed * 31 + cat)) }
    var current by remember { mutableStateOf<Bitmap?>(null) }
    val spec = specFrom(c.prefs, content)
    Favs.init(c.prefs)
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Мудрость", onBack = { nav.popBackStack() }) { FavButton(content.text, content.source, tint = androidx.compose.ui.graphics.Color.White); IconButton({ nav.navigate("favorites") }) { Icon(Icons.Rounded.Bookmarks, "Избранное") } } }) { pad ->
        Column(Modifier.padding(pad).verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(14.dp)) {
            Row(Modifier.horizontalScroll(rememberScrollState()), horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                wisdomCats.forEachIndexed { i, n -> Pill(n, cat == i) { cat = i; seed = (0..1_000_000).random() } }
            }
            SwipeCard(spec, onNext = { seed = (0..1_000_000).random() }, onShare = { Cards.share(ctx, Cards.render(ctx, spec, 2160)) })
            Row(horizontalArrangement = Arrangement.spacedBy(10.dp), modifier = Modifier.fillMaxWidth()) {
                Button({ seed = (0..1_000_000).random() }, Modifier.weight(1f).height(52.dp)) { Icon(Icons.Rounded.Refresh, null); Spacer(Modifier.width(8.dp)); Text("Ещё") }
                FilledTonalIconButton({ Cards.open(content) }, Modifier.size(52.dp)) { Icon(Icons.Rounded.Palette, "Настроить") }
                FilledTonalIconButton({ Cards.share(ctx, Cards.render(ctx, spec, 2160)) }, Modifier.size(52.dp)) { Icon(Icons.Rounded.Share, "Поделиться") }
            }
            Text("Проведите по карточке — другая мысль. Нажмите на карточку — поделиться картинкой. Палитра — тема, шрифт, фон и логотип.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}


/** Like the old app: swipe the card sideways for another phrase, tap it to share the picture. */
@Composable
fun SwipeCard(spec: Cards.Spec, onNext: () -> Unit, onShare: (Bitmap?) -> Unit) {
    var bmp by remember { mutableStateOf<Bitmap?>(null) }
    var drag by remember { mutableStateOf(0f) }
    Box(
        Modifier
            .pointerInput(Unit) { detectTapGestures(onTap = { onShare(bmp) }) }
            .pointerInput(Unit) {
                detectHorizontalDragGestures(
                    onDragStart = { drag = 0f },
                    onDragEnd = { if (kotlin.math.abs(drag) > 90f) onNext() },
                    onHorizontalDrag = { _, d -> drag += d }
                )
            }
    ) { CardPreview(spec) { bmp = it } }
}
