package app.sakina.reader.audio

import android.content.Context
import android.os.Handler
import android.os.Looper
import android.speech.tts.TextToSpeech
import android.speech.tts.UtteranceProgressListener
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import app.sakina.reader.data.AyahRef
import app.sakina.reader.data.Prefs
import app.sakina.reader.data.Quran
import app.sakina.reader.data.RichText
import java.util.Locale

/**
 * Reads ayahs aloud in the order Arabic recitation → translation → tafsir, according to the
 * "what to listen to" switches. Translation and tafsir use the system speech engine (like the old app).
 */
class Listen(private val ctx: Context, private val rec: Recitation, private val prefs: Prefs) {
    var active by mutableStateOf(false); private set
    var paused by mutableStateOf(false); private set

    private val main = Handler(Looper.getMainLooper())
    private var tts: TextToSpeech? = null
    private var ttsEngine = "?"
    private var ready = false
    private var sura = 1
    private var aya = 1
    private var last = 1
    private var part = 0
    private var gen = 0
    private var endId = ""
    private var onDone: (() -> Unit)? = null

    /** True when the current switches need more than plain recitation. */
    val needsSequencer get() = !prefs.listenArabic || prefs.listenTranslation || prefs.listenTafsir

    private val russian get() = prefs.language == "" || prefs.language == "ru"

    fun play(sura: Int, from: Int, to: Int = Quran.sura(sura).ayahCount) {
        // The recorded narrator files cannot be cut per ayah, so they are used only when Arabic is not mixed in.
        if (prefs.recordedVoice && russian && needsSequencer && !prefs.listenArabic) {
            stop()
            rec.playMixed(prefs.reciter, sura, from, prefs.listenParts().filter { it != 'A' })
            return
        }
        if (!needsSequencer) { stop(); rec.play(prefs.reciter, sura, from, to); return }
        stop()
        this.sura = sura; aya = from; last = to
        active = true; paused = false
        startAya()
    }

    fun stop() {
        gen++; onDone = null
        tts?.stop(); rec.stop()
        active = false; paused = false
    }

    fun toggle() {
        if (!active) return
        if (!paused) {
            paused = true
            if (parts.getOrNull(part) == 'A') rec.toggle() else { gen++; tts?.stop() }
        } else {
            paused = false
            if (parts.getOrNull(part) == 'A') rec.toggle() else run(++gen, part)
        }
    }

    fun next() { if (active && aya < last) { gen++; tts?.stop(); rec.stop(); active = true; aya++; paused = false; startAya() } }
    fun previous() { if (active && aya > 1) { gen++; tts?.stop(); rec.stop(); active = true; aya--; paused = false; startAya() } }

    private var parts: List<Char> = emptyList()

    private fun startAya() {
        rec.mark(AyahRef(sura, aya))
        parts = prefs.listenParts()
        run(++gen, 0)
    }

    private fun run(g: Int, p: Int) {
        if (g != gen || !active) return
        part = p
        rec.mark(AyahRef(sura, aya))
        val kind = parts.getOrNull(p)
        when (kind) {
            'A' -> {
                rec.onEnded = { main.post { rec.onEnded = null; run(g, p + 1) } }
                rec.play(prefs.reciter, sura, aya, aya)
            }
            'T' -> {
                val t = prefs.mainTranslation
                speak(g, RichText.plain(Quran.translated(t, sura, aya)), t.lang) { run(g, p + 1) }
            }
            'F' -> {
                val text = Quran.tafsirOwn(sura, aya)
                if (text.isNotBlank()) speak(g, text, if (prefs.language == "az") "az" else "ru") { run(g, p + 1) } else run(g, p + 1)
            }
            else -> {
                if (aya >= last) { stop(); return }
                aya++; startAya()
            }
        }
    }

    // ---- speech --------------------------------------------------------------------------

    private fun ensureTts(then: () -> Unit) {
        val eng = prefs.ttsEngine
        if (tts != null && ready && ttsEngine == eng) { then(); return }
        tts?.shutdown(); ready = false; ttsEngine = eng
        val init = TextToSpeech.OnInitListener { st ->
            if (st == TextToSpeech.SUCCESS) {
                ready = true
                tts?.setPitch(1f)
                tts?.setOnUtteranceProgressListener(object : UtteranceProgressListener() {
                    override fun onStart(id: String?) {}
                    override fun onDone(id: String?) { if (id == endId) main.post { onDone?.invoke() } }
                    @Deprecated("") override fun onError(id: String?) { if (id == endId) main.post { onDone?.invoke() } }
                })
                main.post(then)
            } else main.post { stop() }
        }
        tts = if (eng.isEmpty()) TextToSpeech(ctx.applicationContext, init) else TextToSpeech(ctx.applicationContext, init, eng)
    }

    private fun speak(g: Int, raw: String, lang: String, done: () -> Unit) {
        ensureTts {
            if (g != gen) return@ensureTts
            val t = tts ?: return@ensureTts
            val avail = t.isLanguageAvailable(Locale(lang))
            if (avail >= 0) t.language = Locale(lang)
            t.setSpeechRate(prefs.ttsRate)
            val text = adapt(raw)
            val chunks = ArrayList<String>()
            for (s in text.split(Regex("(?<=[.!?;:\\n])\\s+"))) {
                if (s.isBlank()) continue
                if (chunks.isNotEmpty() && chunks.last().length + s.length < 600) chunks[chunks.size - 1] = chunks.last() + " " + s else chunks.add(s)
            }
            if (chunks.isEmpty()) { done(); return@ensureTts }
            endId = "L${g}_end"
            onDone = { if (g == gen) { onDone = null; done() } }
            chunks.forEachIndexed { i, c ->
                t.speak(c.take(3500), TextToSpeech.QUEUE_ADD, null, if (i == chunks.lastIndex) endId else "L${g}_$i")
            }
        }
    }

    /** Same text clean-up as the old app; the extra replacements only apply to the plain (robot) voice. */
    private fun adapt(s: String): String {
        var r = s.replace(Regex("\\p{InArabic}"), "").replace("◢", "").replace("▲", "").replace("#", "")
            .replace("(салля Ллаху 'алейхи ва саллям)", "да благословит его Аллах и приветствует,")
        if (!prefs.goodVoice && prefs.language != "az") {
            r = r.replace(" т.п.", " тому подобное ").replace(" т.д.", " так далее ").replace(" пр.", " прочее ").replace(" г. ", " год ")
                .replace(" др. ", " другое ").replace(" см. ", " смотри ").replace("хадис", "Ха дис").replace("№", " номер ")
                .replace("(", ".").replace(")", ",").replace("Господом", "Госпа дам").replace("[", ",").replace("]", ".").replace("«", "").replace("»", ".")
        }
        return r
    }

    /** Speech engines installed on the device (name to package), for the voice picker. */
    fun engines(onResult: (List<Pair<String, String>>) -> Unit) {
        var tmp: TextToSpeech? = null
        tmp = TextToSpeech(ctx.applicationContext) {
            val list = tmp?.engines?.map { it.label to it.name } ?: emptyList()
            main.post { onResult(list) }
            tmp?.shutdown()
        }
    }
}
