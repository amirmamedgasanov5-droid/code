package app.sakina.reader.audio

import android.content.Context
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import android.speech.tts.Voice
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import java.util.Locale
import java.util.zip.GZIPInputStream

/**
 * Reads a library book aloud with the system neural voice. The text is bundled (assets/books/ID.txt.gz) and
 * passes through a pronunciation filter so that Islamic phrases and apostrophe marks are read properly.
 */
object BookSpeaker {
    var bookId by mutableStateOf<String?>(null); private set
    var playing by mutableStateOf(false); private set
    var index by mutableIntStateOf(0); private set
    var total by mutableIntStateOf(0); private set
    var ready by mutableStateOf(false); private set
    var voiceName by mutableStateOf(""); private set
    var voices by mutableStateOf<List<Pair<String, String>>>(emptyList()); private set
    var speed by mutableStateOf(1f)
    /** Neural voice id ("" = phone voice). */
    var neural by mutableStateOf("")

    private var tts: TextToSpeech? = null
    private var paras: List<String> = emptyList()
    private var gen = 0
    private lateinit var app: Context
    private val main = android.os.Handler(android.os.Looper.getMainLooper())

    var extracting by mutableStateOf(false); private set
    var failed by mutableStateOf(false); private set

    private fun cache(ctx: Context, id: String) = java.io.File(ctx.filesDir, "library/$id.txt")
    private fun pdf(ctx: Context, id: String) = java.io.File(ctx.filesDir, "library/$id.pdf")
    private fun hasAsset(ctx: Context, id: String) = try { ctx.assets.open("books/$id.txt.gz").close(); true } catch (e: Exception) { false }

    /** A book can be read aloud when its text is bundled, cached, or its PDF is on the device. */
    fun hasText(ctx: Context, id: String) = hasAsset(ctx, id) || cache(ctx, id).exists() || pdf(ctx, id).exists()

    private fun tidy(raw: String): String {
        val s = raw.replace('\u000c', '\n').replace(Regex("(\\w)-\\n(\\w)"), "$1$2")
        return s.split(Regex("\\n\\s*\\n")).map { p ->
            p.lines().map { it.trim() }.filter { it.isNotEmpty() && !Regex("[\\d\\W_]{1,6}").matches(it) }.joinToString(" ")
                .replace(Regex("[\\u0600-\\u06FF\\u0750-\\u077F\\uFB50-\\uFDFF\\uFE70-\\uFEFF]+"), " ").replace(Regex("\\s+"), " ").trim()
        }.filter { p -> p.count { it.isLetter() } >= 8 }.joinToString("\n")
    }

    /** Pulls the text layer out of a PDF in chunks of pages. Returns "" for scans or broken fonts. */
    private fun extract(ctx: Context, id: String): String {
        return try {
            com.tom_roush.pdfbox.android.PDFBoxResourceLoader.init(ctx.applicationContext)
            val out = StringBuilder()
            com.tom_roush.pdfbox.pdmodel.PDDocument.load(pdf(ctx, id)).use { doc ->
                val st = com.tom_roush.pdfbox.text.PDFTextStripper()
                var p = 1; val n = doc.numberOfPages
                while (p <= n) { st.startPage = p; st.endPage = minOf(n, p + 9); out.append(st.getText(doc)).append('\n'); p += 10 }
            }
            val t = tidy(out.toString())
            val cyr = t.count { it in 'А'..'я' || it == 'ё' || it == 'Ё' }
            if (cyr < 500 || cyr * 4 < t.length) "" else t
        } catch (e: Throwable) { "" }
    }

    private fun load(ctx: Context, id: String): List<String> {
        try {
            if (hasAsset(ctx, id)) return GZIPInputStream(ctx.assets.open("books/$id.txt.gz")).bufferedReader().readLines().flatMap { split(it) }
            val c = cache(ctx, id)
            if (c.exists()) return c.readLines().flatMap { split(it) }
            if (pdf(ctx, id).exists()) {
                extracting = true
                val t = extract(ctx, id)
                extracting = false
                if (t.isNotEmpty()) { c.writeText(t); return t.lines().flatMap { split(it) } }
            }
        } catch (e: Exception) { extracting = false }
        return emptyList()
    }

    /** Keep every utterance well under the engine limit, cutting at sentence ends. */
    private fun split(p: String): List<String> {
        if (p.length <= 1200) return listOf(p)
        val out = ArrayList<String>(); val sb = StringBuilder()
        for (s in p.split(Regex("(?<=[.!?…»])\\s+"))) {
            if (sb.length + s.length > 1200 && sb.isNotEmpty()) { out += sb.toString(); sb.clear() }
            if (s.length > 1200) { s.chunked(1000).forEach { out += it } } else { if (sb.isNotEmpty()) sb.append(' '); sb.append(s) }
        }
        if (sb.isNotEmpty()) out += sb.toString()
        return out
    }

    private val rules: List<Pair<Regex, String>> = listOf(
        "ﷺ" to " мир ему и благословение Аллаха ",
        "ﷻ" to " Всевышний ",
        "ﷲ" to " Аллах ",
        "[‘’ʿʻʼ´`ʾ]" to "",
        "\\bсвт\\.?" to "свято",
        "\\(\\s*\\d{1,3}\\s*\\)" to " ",
        "\\[\\s*\\d{1,3}\\s*\\]" to " ",
        "\\bт\\.е\\." to "то есть",
        "\\bи т\\.д\\." to "и так далее",
        "\\bи т\\.п\\." to "и тому подобное",
        "\\bсм\\. " to "смотри ",
        "\\bстр\\. " to "страница ",
        "\\bок\\. " to "около ",
        "ал-" to "аль-",
        "\\bпр\\. " to "пророк ",
        "\\bр\\.а\\." to "да будет доволен им Аллах",
        "\\bрады?аллаху анх(у|а|ум)\\b" to "да будет доволен им Аллах",
        "https?://\\S+" to " ",
        "[*_#•▪■□●◆►]" to " ",
    ).map { Regex(it.first, RegexOption.IGNORE_CASE) to it.second }

    /** User pronunciation dictionary: one "слово=как читать" per line. Ударение можно ставить знаком ́ после гласной. */
    var userDict by mutableStateOf("")
    private var userRules: List<Pair<Regex, String>> = emptyList()
    fun loadDict(ctx: Context) {
        userDict = ctx.getSharedPreferences("sakina_tts", 0).getString("pron", "") ?: ""
        compile()
    }
    fun saveDict(ctx: Context, text: String) {
        userDict = text; ctx.getSharedPreferences("sakina_tts", 0).edit().putString("pron", text).apply(); compile()
        if (playing) speakCurrent()
    }
    private fun compile() {
        userRules = userDict.lines().mapNotNull { l ->
            val i = l.indexOf('='); if (i <= 0) return@mapNotNull null
            val w = l.substring(0, i).trim(); val to = l.substring(i + 1).trim()
            if (w.isEmpty()) null else Regex("(?<![\\p{L}])" + Regex.escape(w) + "(?![\\p{L}])", RegexOption.IGNORE_CASE) to to
        }
    }

    fun clean(s: String): String {
        var t = s
        for ((r, to) in rules) t = r.replace(t, to)
        for ((r, to) in userRules) t = r.replace(t, java.util.regex.Matcher.quoteReplacement(to))
        return t.replace(Regex("\\s+"), " ").trim()
    }

    fun init(ctx: Context) {
        if (tts != null) return
        loadDict(ctx)
        app = ctx.applicationContext
        tts = TextToSpeech(app) { st ->
            val t = tts ?: return@TextToSpeech
            if (st != TextToSpeech.SUCCESS) return@TextToSpeech
            t.language = Locale("ru", "RU")
            t.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                override fun onStart(id: String?) {}
                override fun onError(id: String?) { main.post { if (id == "b$gen") advance() } }
                override fun onDone(id: String?) { main.post { if (id == "b$gen") advance() } }
            })
            val ru = try { t.voices?.filter { it.locale.language == "ru" }.orEmpty() } catch (e: Exception) { emptyList() }
            // Best first: higher quality, then network (neural) voices.
            val sorted = ru.sortedWith(compareByDescending<Voice> { it.quality }.thenByDescending { it.isNetworkConnectionRequired })
            voices = sorted.map { it.name to label(it) }
            sorted.firstOrNull()?.let { t.voice = it; voiceName = it.name }
            ready = true
        }
    }

    private fun label(v: Voice): String {
        val q = when { v.quality >= Voice.QUALITY_VERY_HIGH -> "высокое"; v.quality >= Voice.QUALITY_HIGH -> "хорошее"; else -> "обычное" }
        val net = if (v.isNetworkConnectionRequired) ", нейросеть" else ""
        return "${v.name.substringAfterLast('-').ifBlank { v.name }} ($q$net)"
    }

    fun setVoice(name: String) {
        val t = tts ?: return
        t.voices?.firstOrNull { it.name == name }?.let { t.voice = it; voiceName = name }
        if (playing) speakCurrent()
    }

    fun open(ctx: Context, id: String, startAt: Int) {
        init(ctx)
        if (bookId != id) {
            stop(); bookId = id; paras = emptyList(); total = 0; failed = false
            Thread {
                val l = load(ctx, id)
                main.post { if (bookId == id) { paras = l; total = l.size; failed = l.isEmpty(); index = startAt.coerceIn(0, (l.size - 1).coerceAtLeast(0)) } }
            }.start()
        }
    }

    fun toggle() { if (playing) pause() else play() }

    fun play() {
        if (paras.isEmpty() || (!ready && neural.isEmpty())) return
        playing = true; speakCurrent()
    }

    fun pause() { playing = false; gen++; tts?.stop(); NeuralTts.stop() }
    fun stop() { playing = false; gen++; tts?.stop(); NeuralTts.stop() }

    fun seek(delta: Int) { index = (index + delta).coerceIn(0, (paras.size - 1).coerceAtLeast(0)); if (playing) speakCurrent() }
    fun seekTo(i: Int) { index = i.coerceIn(0, (paras.size - 1).coerceAtLeast(0)); if (playing) speakCurrent() }
    fun applySpeed() { tts?.setSpeechRate(speed); if (playing) speakCurrent() }
    fun useNeural(id: String) { neural = id; if (playing) speakCurrent() }
    fun current(): String = paras.getOrNull(index).orEmpty()

    private fun advance() {
        if (!playing) return
        if (index + 1 >= paras.size) { playing = false; return }
        index++; speakCurrent()
    }

    private fun speakCurrent() {
        if (neural.isNotEmpty() && NeuralTts.ready(app, neural)) {
            gen++; tts?.stop()
            NeuralTts.play(app, neural, paras, index, speed, ::clean,
                onIndex = { i -> main.post { index = i } },
                onEnd = { main.post { playing = false } })
            return
        }
        val t = tts ?: return
        gen++
        val text = clean(paras.getOrNull(index).orEmpty())
        t.setSpeechRate(speed)
        if (text.isBlank()) { advance(); return }
        t.speak(text, TextToSpeech.QUEUE_FLUSH, null, "b$gen")
    }
}
