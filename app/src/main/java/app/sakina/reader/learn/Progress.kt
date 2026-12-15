package app.sakina.reader.learn

import android.content.Context
import android.content.SharedPreferences
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import java.time.LocalDate

class Badge(val id: String, val title: String, val desc: String, val glyph: String, val check: () -> Boolean)

class Quest(val id: String, val title: String, val goal: Int, val reward: Int, val progress: () -> Int)

/** A word the learner has met. [level] is the spaced-repetition box (0..5), [due] the epoch day it should come back. */
class Seen(val item: Item, val level: Int, val due: Long)

class LessonResult(val xp: Int, val gems: Int, val perfect: Boolean, val accuracy: Int, val streak: Int, val streakExtended: Boolean, val badges: List<Badge>, val goalReached: Boolean)

/** All learner progress: XP, streak, hearts, gems, finished lessons, spaced repetition. Stored on the device only. */
object LP {
    const val MAX_HEARTS = 5
    private const val HEART_MS = 30 * 60 * 1000L
    private var sp: SharedPreferences? = null

    var xp by mutableIntStateOf(0); private set
    var gems by mutableIntStateOf(0); private set
    var hearts by mutableIntStateOf(MAX_HEARTS); private set
    var freezes by mutableIntStateOf(0); private set
    var goal by mutableIntStateOf(20); private set
    var onboarded by mutableStateOf(false); private set
    var sound by mutableStateOf(true)
    var done by mutableStateOf<Map<String, Int>>(emptyMap()); private set
    var days by mutableStateOf<Set<String>>(emptySet()); private set
    var frozen by mutableStateOf<Set<String>>(emptySet()); private set
    var dayXp by mutableStateOf<Map<String, Int>>(emptyMap()); private set
    var dayLessons by mutableStateOf<Map<String, Int>>(emptyMap()); private set
    var dayPerfect by mutableStateOf<Map<String, Int>>(emptyMap()); private set
    var badges by mutableStateOf<Set<String>>(emptySet()); private set
    var claimed by mutableStateOf<Set<String>>(emptySet()); private set
    var seen by mutableStateOf<Map<String, Seen>>(emptyMap()); private set
    var heartTs = 0L; private set
    var courseId by mutableStateOf("arabic"); private set
    val course: CourseDef get() = courses.firstOrNull { it.id == courseId } ?: courses[0]
    fun chooseCourse(id: String) { courseId = id; save() }
    fun courseDone(c: CourseDef) = c.exercises.count { it.id in done }
    var tick by mutableIntStateOf(0); private set

    fun init(ctx: Context) {
        if (sp != null) return
        CourseCtx.app = ctx.applicationContext
        app.sakina.reader.screens.LearnStore.init(ctx)
        val p = ctx.applicationContext.getSharedPreferences("learn2", Context.MODE_PRIVATE).also { sp = it }
        xp = p.getInt("xp", 0); gems = p.getInt("gems", 0); hearts = p.getInt("hearts", MAX_HEARTS); freezes = p.getInt("freezes", 0)
        goal = p.getInt("goal", 20); onboarded = p.getBoolean("onboarded", false); sound = p.getBoolean("sound", true); heartTs = p.getLong("heartTs", 0L); courseId = p.getString("course", "arabic") ?: "arabic"
        done = readMap(p.getString("done", "")); dayXp = readMap(p.getString("dayXp", "")); dayLessons = readMap(p.getString("dayLessons", "")); dayPerfect = readMap(p.getString("dayPerfect", ""))
        days = p.getStringSet("days", emptySet())!!.toSet(); frozen = p.getStringSet("frozen", emptySet())!!.toSet()
        badges = p.getStringSet("badges", emptySet())!!.toSet(); claimed = p.getStringSet("claimed", emptySet())!!.toSet()
        seen = p.getStringSet("seen", emptySet())!!.mapNotNull { parseSeen(it) }.associateBy { it.item.key }
        applyFreeze(); regenHearts()
    }

    private fun readMap(s: String?): Map<String, Int> =
        if (s.isNullOrBlank()) emptyMap() else s.split(";").mapNotNull { e -> e.split("=").takeIf { it.size == 2 }?.let { it[0] to (it[1].toIntOrNull() ?: 0) } }.toMap()
    private fun writeMap(m: Map<String, Int>) = m.entries.joinToString(";") { "${it.key}=${it.value}" }
    private fun parseSeen(s: String): Seen? {
        val f = s.split("\u0001"); if (f.size < 6) return null
        return Seen(Item(f[0], f[1], f[2], speak = f[3]), f[4].toIntOrNull() ?: 0, f[5].toLongOrNull() ?: 0)
    }
    private fun writeSeen(s: Seen) = listOf(s.item.ar, s.item.en, s.item.tr, s.item.speak, s.level, s.due).joinToString("\u0001")

    fun today(): String = LocalDate.now().toString()
    fun epochDay(): Long = LocalDate.now().toEpochDay()

    private fun save() {
        sp?.edit()
            ?.putInt("xp", xp)?.putInt("gems", gems)?.putInt("hearts", hearts)?.putInt("freezes", freezes)?.putInt("goal", goal)
            ?.putBoolean("onboarded", onboarded)?.putBoolean("sound", sound)?.putLong("heartTs", heartTs)?.putString("course", courseId)
            ?.putString("done", writeMap(done))?.putString("dayXp", writeMap(dayXp.trimmed()))?.putString("dayLessons", writeMap(dayLessons.trimmed()))?.putString("dayPerfect", writeMap(dayPerfect.trimmed()))
            ?.putStringSet("days", days)?.putStringSet("frozen", frozen)?.putStringSet("badges", badges)?.putStringSet("claimed", claimed)
            ?.putStringSet("seen", seen.values.map { writeSeen(it) }.toSet())
            ?.apply()
    }
    private fun Map<String, Int>.trimmed() = entries.sortedByDescending { it.key }.take(120).associate { it.key to it.value }

    fun chooseGoal(g: Int) { goal = g; onboarded = true; save() }
    fun chooseSound(on: Boolean) { sound = on; save() }

    // ---- streak ----
    private fun active(d: LocalDate) = d.toString() in days || d.toString() in frozen
    val streak: Int get() {
        var d = LocalDate.now()
        if (!active(d)) d = d.minusDays(1)
        var n = 0
        while (active(d)) { n++; d = d.minusDays(1) }
        return n
    }
    val todayDone: Boolean get() = today() in days
    private fun applyFreeze() {
        val y = LocalDate.now().minusDays(1)
        if (freezes > 0 && !active(y) && active(y.minusDays(1)) && !active(LocalDate.now())) { frozen = frozen + y.toString(); freezes--; save() }
    }
    fun buyFreeze(): Boolean { if (gems < 200 || freezes >= 2) return false; gems -= 200; freezes++; save(); return true }

    // ---- hearts ----
    fun regenHearts() {
        if (hearts >= MAX_HEARTS) return
        val now = System.currentTimeMillis()
        if (heartTs == 0L) heartTs = now
        val n = ((now - heartTs) / HEART_MS).toInt()
        if (n > 0) { hearts = minOf(MAX_HEARTS, hearts + n); heartTs = if (hearts >= MAX_HEARTS) 0L else heartTs + n * HEART_MS; save() }
        tick++
    }
    fun msToNextHeart(): Long = if (hearts >= MAX_HEARTS || heartTs == 0L) 0 else maxOf(0, heartTs + HEART_MS - System.currentTimeMillis())
    fun loseHeart() { if (hearts > 0) { if (hearts == MAX_HEARTS) heartTs = System.currentTimeMillis(); hearts--; save() } }
    fun addHeart() { if (hearts < MAX_HEARTS) { hearts++; if (hearts >= MAX_HEARTS) heartTs = 0L; save() } }
    fun refillHearts(): Boolean { if (gems < 350 || hearts >= MAX_HEARTS) return false; gems -= 350; hearts = MAX_HEARTS; heartTs = 0L; save(); return true }

    // ---- lessons ----
    fun isDone(l: LessonDef) = if (l.kind == Kind.LINK) app.sakina.reader.screens.LearnStore.has(l.id) else l.id in done
    /** Все уроки открыты: можно начинать с любого места курса. */
    fun unlocked(id: String): Boolean = lessonById(id) != null
    val current: LessonDef? get() = course.exercises.firstOrNull { it.id !in done }
    val finished: Int get() = course.exercises.count { it.id in done }

    fun todayXp() = dayXp[today()] ?: 0
    /** XP с понедельника текущей недели: по нему считаются лиги. */
    fun calWeekXp(): Int { val t = LocalDate.now(); return (0 until t.dayOfWeek.value).sumOf { dayXp[t.minusDays(it.toLong()).toString()] ?: 0 } }
    fun weekXp(): Int { val t = LocalDate.now(); return (0..6).sumOf { dayXp[t.minusDays(it.toLong()).toString()] ?: 0 } }

    fun complete(lessonId: String, mistakes: Int, total: Int, learned: List<Item>, practice: Boolean): LessonResult {
        val perfect = mistakes == 0
        val acc = if (total <= 0) 100 else (100 * (total - mistakes.coerceAtMost(total)) / total)
        val gain = (if (practice) 8 else 10) + (if (perfect) 5 else 0)
        val gemGain = (if (practice) 3 else 8) + (if (perfect) 4 else 0)
        val wasToday = todayDone
        val t = today()
        xp += gain; gems += gemGain
        dayXp = dayXp + (t to (dayXp[t] ?: 0) + gain)
        dayLessons = dayLessons + (t to (dayLessons[t] ?: 0) + 1)
        if (perfect) dayPerfect = dayPerfect + (t to (dayPerfect[t] ?: 0) + 1)
        days = days + t
        if (!practice) done = done + (lessonId to maxOf(done[lessonId] ?: 0, if (perfect) 3 else if (acc >= 80) 2 else 1))
        val ed = epochDay()
        val m = seen.toMutableMap()
        for (it in learned.filter { x -> x.ar.isNotBlank() }) {
            val old = m[it.key]
            val lvl = if (old == null) 0 else if (mistakes == 0) minOf(5, old.level + 1) else maxOf(0, old.level - 1)
            val gap = longArrayOf(1, 2, 4, 8, 16, 30)[lvl]
            m[it.key] = Seen(it, lvl, ed + gap)
        }
        seen = m
        if (practice) addHeart()
        val newly = badgeDefs.filter { it.id !in badges && it.check() }
        badges = badges + newly.map { it.id }
        val goalHit = todayXp() >= goal && (todayXp() - gain) < goal
        if (goalHit) gems += 10
        save()
        return LessonResult(gain, gemGain + if (goalHit) 10 else 0, perfect, acc, streak, !wasToday, newly, goalHit)
    }

    /** Words whose review is due now, most overdue first, else the weakest words. */
    fun dueWords(limit: Int): List<Item> {
        val ed = epochDay()
        val due = seen.values.filter { it.due <= ed }.sortedBy { it.due }
        val pool = if (due.size >= 4) due else seen.values.sortedBy { it.level }
        return pool.take(limit).map { it.item }
    }
    fun dueCount(): Int { val ed = epochDay(); return seen.values.count { it.due <= ed } }

    // ---- quests ----
    val quests: List<Quest> by lazy {
        listOf(
            Quest("xp", "Наберите 20 XP", 20, 10) { todayXp() },
            Quest("lessons", "Пройдите 2 урока", 2, 10) { dayLessons[today()] ?: 0 },
            Quest("perfect", "Пройдите урок без ошибок", 1, 15) { dayPerfect[today()] ?: 0 },
        )
    }
    fun questKey(q: Quest) = today() + ":" + q.id
    fun questClaimed(q: Quest) = questKey(q) in claimed
    fun claimQuest(q: Quest): Boolean {
        if (questClaimed(q) || q.progress() < q.goal) return false
        claimed = claimed + questKey(q); gems += q.reward; save(); return true
    }

    // ---- badges ----
    val badgeDefs: List<Badge> by lazy {
        listOf(
            Badge("first", "Первые шаги", "Пройдите первый урок", "1") { done.isNotEmpty() },
            Badge("alpha", "Знаток букв", "Пройдите все уроки букв", "ا") { allUnits.first { it.id == "alpha" }.lessons.all { it.id in done } },
            Badge("streak3", "В ритме", "Серия 3 дня", "3") { streak >= 3 },
            Badge("streak7", "Неделя подряд", "Серия 7 дней", "7") { streak >= 7 },
            Badge("streak30", "Не остановить", "Серия 30 дней", "30") { streak >= 30 },
            Badge("xp100", "Сотня", "Наберите 100 XP", "100") { xp >= 100 },
            Badge("xp500", "Пятьсот", "Наберите 500 XP", "500") { xp >= 500 },
            Badge("perfect", "Без ошибок", "Пройдите урок без ошибок", "★") { dayPerfect.values.sum() > 0 },
            Badge("prayer", "Слова намаза", "Пройдите раздел «Намаз»", "ص") { allUnits.first { it.id == "prayer" }.lessons.all { it.id in done } },
            Badge("quran", "Читатель Корана", "Пройдите урок по Корану", "ق") { done.keys.any { it.startsWith("q") } },
            Badge("words50", "Коллекционер слов", "Встретьте 50 слов", "50") { seen.size >= 50 },
        )
    }

    fun resetAll() {
        sp?.edit()?.clear()?.apply()
        xp = 0; gems = 0; hearts = MAX_HEARTS; freezes = 0; goal = 20; onboarded = false; heartTs = 0L
        done = emptyMap(); days = emptySet(); frozen = emptySet(); dayXp = emptyMap(); dayLessons = emptyMap(); dayPerfect = emptyMap()
        badges = emptySet(); claimed = emptySet(); seen = emptyMap()
    }
}
