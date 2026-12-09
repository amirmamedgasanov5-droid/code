package app.nurayat.quran.data

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableFloatStateOf
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import androidx.compose.runtime.mutableStateListOf

data class Reciter(val id: String, val name: String)

val RECITERS = listOf(
    Reciter("Alafasy_128kbps", "Мишари Рашид аль-Афаси"),
    Reciter("Husary_128kbps", "Махмуд Халиль аль-Хусари"),
    Reciter("Abdul_Basit_Murattal_192kbps", "Абдульбасит Абдуссамад (муратталь)"),
    Reciter("Minshawy_Murattal_128kbps", "Мухаммад Сиддик аль-Миншави"),
    Reciter("Hudhaify_128kbps", "Али аль-Худайфи"),
    Reciter("Saood_ash-Shuraym_128kbps", "Сауд аш-Шурайм"),
    Reciter("Abdurrahmaan_As-Sudais_192kbps", "Абдуррахман ас-Судейс"),
    Reciter("Ghamadi_40kbps", "Саад аль-Гамиди"),
)

/** Настройки и закладки. Хранятся в SharedPreferences, состояние наблюдается из Compose. */
class Settings(ctx: Context) {
    private val sp = ctx.getSharedPreferences("nurayat", Context.MODE_PRIVATE)

    /** 0 — как в системе, 1 — светлая, 2 — тёмная. */
    var theme by mutableIntStateOf(sp.getInt("theme", 0)); private set
    var arabicSize by mutableFloatStateOf(sp.getFloat("arabicSize", 30f)); private set
    var translationSize by mutableFloatStateOf(sp.getFloat("translationSize", 16f)); private set
    var showTranslation by mutableStateOf(sp.getBoolean("showTranslation", true)); private set
    var reciter by mutableStateOf(sp.getString("reciter", RECITERS[0].id) ?: RECITERS[0].id); private set
    var lastRead by mutableIntStateOf(sp.getInt("lastRead", -1)); private set

    val bookmarks = mutableStateListOf<Int>().apply {
        sp.getString("bookmarks", "")!!.split(",").mapNotNull { it.toIntOrNull() }.forEach { add(it) }
    }

    fun applyTheme(v: Int) { theme = v; sp.edit().putInt("theme", v).apply() }
    fun applyArabicSize(v: Float) { arabicSize = v; sp.edit().putFloat("arabicSize", v).apply() }
    fun applyTranslationSize(v: Float) { translationSize = v; sp.edit().putFloat("translationSize", v).apply() }
    fun applyShowTranslation(v: Boolean) { showTranslation = v; sp.edit().putBoolean("showTranslation", v).apply() }
    fun applyReciter(v: String) { reciter = v; sp.edit().putString("reciter", v).apply() }
    fun applyLastRead(v: Int) { if (v != lastRead) { lastRead = v; sp.edit().putInt("lastRead", v).apply() } }

    fun toggleBookmark(index: Int) {
        if (!bookmarks.remove(index)) bookmarks.add(0, index)
        sp.edit().putString("bookmarks", bookmarks.joinToString(",")).apply()
    }
}
