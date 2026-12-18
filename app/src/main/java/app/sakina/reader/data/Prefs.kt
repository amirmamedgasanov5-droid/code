package app.sakina.reader.data

import android.content.Context
import android.content.SharedPreferences
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue

enum class ThemeMode(val title: String) { System("Как в системе"), Light("Светлая"), Dark("Тёмная") }

enum class Palette(val title: String, val seed: Long, val paper: Boolean = false) {
    Paper("Бумага", 0xFFB08A2E, true),
    Ink("Чернила", 0xFF3F4A66, true),
    Green("Хвоя", 0xFF4F9A5A),
    Ocean("Океан", 0xFF1E6A8C),
    Plum("Слива", 0xFF7A3E7E),
    Sand("Песок", 0xFFA66A2C),
    Rose("Роза", 0xFFB8476B),
    Gold("Золото", 0xFFC99A2E),
    Teal("Бирюза", 0xFF1F8A8A),
    Indigo("Ночь", 0xFF4452A8),
    Graphite("Графит", 0xFF5B6770),
}

/** User settings backed by SharedPreferences and exposed as Compose state. */
class Prefs(context: Context) {
    private val sp: SharedPreferences = context.getSharedPreferences("sakina", Context.MODE_PRIVATE)

    @set:JvmName("_themeMode")
    var themeMode by mutableStateOf(ThemeMode.entries.getOrElse(sp.getInt("theme", 0)) { ThemeMode.System })
        private set
    @set:JvmName("_palette")
    var palette by mutableStateOf(Palette.entries.firstOrNull { it.name == sp.getString("paletteName", null) } ?: Palette.Paper)
        private set
    @set:JvmName("_script")
    var script by mutableStateOf(Script.entries.getOrElse(sp.getInt("script", 1)) { Script.Tajweed })
        private set
    @set:JvmName("_translations")
    var translations by mutableStateOf(sp.getStringSet("translations", setOf("Kuliev"))!!.mapNotNull { n -> Translation.entries.firstOrNull { it.name == n } }.toSet())
        private set
    @set:JvmName("_showTranslation")
    var showTranslation by mutableStateOf(sp.getBoolean("showTranslation", true))
        private set
    @set:JvmName("_arabicSize")
    var arabicSize by mutableStateOf(sp.getInt("arabicSize", 28))
        private set
    @set:JvmName("_textSize")
    var textSize by mutableStateOf(sp.getInt("textSize", 16))
        private set
    @set:JvmName("_reciter")
    var reciter by mutableStateOf(sp.getString("reciter", "Alafasy_128kbps")!!)
        private set
    @set:JvmName("_keepScreenOn")
    var keepScreenOn by mutableStateOf(sp.getBoolean("keepOn", false))
        private set
    @set:JvmName("_followAudio")
    var followAudio by mutableStateOf(sp.getBoolean("follow", true))
        private set
    @set:JvmName("_goalMinutes")
    var goalMinutes by mutableStateOf(sp.getInt("goal", 5))
        private set
    @set:JvmName("_lastSura")
    var lastSura by mutableStateOf(sp.getInt("lastSura", 1))
        private set
    @set:JvmName("_lastAya")
    var lastAya by mutableStateOf(sp.getInt("lastAya", 1))
        private set
    @set:JvmName("_remindReading")
    var remindReading by mutableStateOf(sp.getBoolean("remindReading", true))
        private set
    @set:JvmName("_remindMorning")
    var remindMorning by mutableStateOf(sp.getBoolean("remindMorning", false))
        private set
    @set:JvmName("_remindEvening")
    var remindEvening by mutableStateOf(sp.getBoolean("remindEvening", false))
        private set
    @set:JvmName("_readingHour")
    var readingHour by mutableStateOf(sp.getInt("readingHour", 20))
        private set

    fun setThemeMode(v: ThemeMode) { themeMode = v; sp.edit().putInt("theme", v.ordinal).apply() }
    fun setPalette(v: Palette) { palette = v; sp.edit().putString("paletteName", v.name).apply() }
    fun setScript(v: Script) { script = v; sp.edit().putInt("script", v.ordinal).apply() }
    fun toggleTranslation(t: Translation) {
        translations = if (t in translations) translations - t else translations + t
        sp.edit().putStringSet("translations", translations.map { it.name }.toSet()).apply()
    }
    @set:JvmName("_language")
    var language by mutableStateOf(sp.getString("language", "ru") ?: "ru")
        private set

    init { Quran.tafsirLang = if (language == "az") "az_" else ""; app.sakina.reader.ui.UiLang.code = app.sakina.reader.ui.UiLang.forLanguage(language); app.sakina.reader.ui.UiLang.lang = language.ifEmpty { "ru" } }
    var langChosen by mutableStateOf(sp.getBoolean("langChosen", false)); private set

    /** Tafsir text is bundled in Russian only. */
    val tafsirAvailable: Boolean get() = language == "" || language == "ru" || language == "az"

    val mainTranslation: Translation get() = translations.minByOrNull { it.ordinal } ?: Translation.Kuliev

    /** First-launch choice: interface language and the default translation for it. */
    fun setLanguage(code: String) {
        val l = Languages.byCode(code) ?: return
        language = code; Quran.tafsirLang = if (code == "az") "az_" else ""
        app.sakina.reader.ui.UiLang.code = app.sakina.reader.ui.UiLang.forLanguage(code); app.sakina.reader.ui.UiLang.lang = code; langChosen = true
        translations = setOf(l.translation)
        sp.edit().putString("language", code).putBoolean("langChosen", true).putStringSet("translations", setOf(l.translation.name)).apply()
    }

    /** Снова показать экран выбора языка. */
    fun resetLanguageChoice() { langChosen = false }

    fun setShowTranslation(v: Boolean) { showTranslation = v; sp.edit().putBoolean("showTranslation", v).apply() }
    fun setArabicSize(v: Int) { arabicSize = v; sp.edit().putInt("arabicSize", v).apply() }
    fun setTextSize(v: Int) { textSize = v; sp.edit().putInt("textSize", v).apply() }
    fun setReciter(v: String) { reciter = v; sp.edit().putString("reciter", v).apply() }
    fun setKeepScreenOn(v: Boolean) { keepScreenOn = v; sp.edit().putBoolean("keepOn", v).apply() }
    fun setFollowAudio(v: Boolean) { followAudio = v; sp.edit().putBoolean("follow", v).apply() }
    fun setGoal(v: Int) { goalMinutes = v.coerceIn(1, 120); sp.edit().putInt("goal", goalMinutes).apply() }
    fun setLast(sura: Int, aya: Int) {
        lastSura = sura; lastAya = aya
        sp.edit().putInt("lastSura", sura).putInt("lastAya", aya).apply()
    }
    fun setRemindReading(v: Boolean) { remindReading = v; sp.edit().putBoolean("remindReading", v).apply() }
    fun setRemindMorning(v: Boolean) { remindMorning = v; sp.edit().putBoolean("remindMorning", v).apply() }
    fun setRemindEvening(v: Boolean) { remindEvening = v; sp.edit().putBoolean("remindEvening", v).apply() }
    fun setReadingHour(v: Int) { readingHour = v.coerceIn(0, 23); sp.edit().putInt("readingHour", readingHour).apply() }

    // ---- time spent reading, seconds per day ----

    fun totalSeconds(): Long = (0 until 400).sumOf { secondsOn(it) }

    @set:JvmName("_showTafsir")
    var showTafsir by mutableStateOf(sp.getBoolean("showTafsir", true))
        private set
    fun setShowTafsir(v: Boolean) { showTafsir = v; sp.edit().putBoolean("showTafsir", v).apply() }

    // ---- listening mode: what to read aloud ----
    /** Letters A (Arabic), T (translation), F (tafsir) in the order the user switched them on. */
    /** Azkar are shown as swipeable pages (like the previous app) instead of one long list. */
    @set:JvmName("_azkarPager")
    var azkarPager by mutableStateOf(sp.getBoolean("azkarPager", true)); private set
    fun setAzkarPager(v: Boolean) { azkarPager = v; sp.edit().putBoolean("azkarPager", v).apply() }
    @set:JvmName("_listenOrder")
    var listenOrder by mutableStateOf(sp.getString("listenOrder", "ATF") ?: "ATF"); private set
    fun setListenOrder(v: String) { listenOrder = v; sp.edit().putString("listenOrder", v).apply() }
    /** The enabled parts in playback order. */
    fun listenParts(): List<Char> = "ATF".filter { (it == 'A' && listenArabic) || (it == 'T' && listenTranslation) || (it == 'F' && listenTafsir && tafsirAvailable) }.toList()
    @set:JvmName("_listenArabic")
    var listenArabic by mutableStateOf(sp.getBoolean("listenArabic", true)); private set
    fun setListenArabic(v: Boolean) { listenArabic = v; sp.edit().putBoolean("listenArabic", v).apply() }
    @set:JvmName("_listenTranslation")
    var listenTranslation by mutableStateOf(sp.getBoolean("listenTranslation", false)); private set
    fun setListenTranslation(v: Boolean) { listenTranslation = v; sp.edit().putBoolean("listenTranslation", v).apply() }
    @set:JvmName("_listenTafsir")
    var listenTafsir by mutableStateOf(sp.getBoolean("listenTafsir", false)); private set
    fun setListenTafsir(v: Boolean) { listenTafsir = v; sp.edit().putBoolean("listenTafsir", v).apply() }
    /** Use the recorded narrator voice (as in the previous app) for translation and tafsir where it exists. */
    @set:JvmName("_recordedVoice")
    var recordedVoice by mutableStateOf(sp.getBoolean("recordedVoice", true)); private set
    fun setRecordedVoice(v: Boolean) { recordedVoice = v; sp.edit().putBoolean("recordedVoice", v).apply() }
    @set:JvmName("_ttsRate")
    var ttsRate by mutableStateOf(sp.getFloat("ttsRate", 0.9f)); private set
    fun setTtsRate(v: Float) { ttsRate = v; sp.edit().putFloat("ttsRate", v).apply() }
    /** Package of the chosen speech engine ("" = system default). */
    @set:JvmName("_ttsEngine")
    var ttsEngine by mutableStateOf(sp.getString("ttsEngine", "") ?: ""); private set
    fun setTtsEngine(v: String) { ttsEngine = v; sp.edit().putString("ttsEngine", v).apply() }
    /** The old app's switch: a good engine (e.g. Yandex) reads raw text; otherwise text is adapted for the robot voice. */
    @set:JvmName("_goodVoice")
    var goodVoice by mutableStateOf(sp.getBoolean("goodVoice", false)); private set
    fun setGoodVoice(v: Boolean) { goodVoice = v; sp.edit().putBoolean("goodVoice", v).apply() }

    private fun dayKey(daysAgo: Int): String {
        val c = java.util.Calendar.getInstance()
        c.add(java.util.Calendar.DAY_OF_YEAR, -daysAgo)
        return "t_" + java.text.SimpleDateFormat("yyyyMMdd", java.util.Locale.US).format(c.time)
    }

    fun secondsOn(daysAgo: Int): Long = sp.getLong(dayKey(daysAgo), 0L)

    fun addSeconds(seconds: Long) {
        if (seconds > 0) sp.edit().putLong(dayKey(0), secondsOn(0) + seconds).apply()
    }

    fun streak(): Int {
        var n = 0
        var d = if (secondsOn(0) >= 60) 0 else 1
        while (d < 400 && secondsOn(d) >= 60) { n++; d++ }
        return n
    }

    // ---- counters of invocations (per day) ----

    fun counter(key: String): Int = sp.getInt("c_${dayKey(0)}_$key", 0)
    fun setCounter(key: String, v: Int) { sp.edit().putInt("c_${dayKey(0)}_$key", v).apply() }

    // Карточки (цитаты, аяты): оформление по умолчанию
    fun intOf(key: String, def: Int): Int = sp.getInt(key, def)
    fun putInt(key: String, v: Int) { sp.edit().putInt(key, v).apply() }
    fun strOf(key: String, def: String = ""): String = sp.getString(key, def) ?: def
    fun putStr(key: String, v: String) { sp.edit().putString(key, v).apply() }
}
