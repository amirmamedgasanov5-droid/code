package app.sakina.reader.cloud

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.firestore.FirebaseFirestore
import com.google.firebase.firestore.Query
import java.time.LocalDate
import java.time.temporal.IsoFields

class Rival(val uid: String, val name: String, val xp: Int, val av: Int)

/** Недельные лиги как в играх: 8 лиг, на неделю вас собирают в таблицу с учениками той же лиги.
 *  В конце недели верх таблицы поднимается, низ опускается. Чем выше лига, тем уже зона повышения.
 *  В облако уходят ник, номер аватарки и XP недели; почта не передаётся. */
object Leagues {
    const val TOP = 7
    const val AVATARS = 12
    private val promoPct = listOf(0.5, 0.4, 0.33, 0.27, 0.2, 0.15, 0.1)

    /** Сколько мест сверху получают повышение (в высшей лиге повышения нет; в таблице меньше 3 человек зон нет). */
    fun promoteCount(tier: Int, size: Int): Int = if (tier >= TOP || size < 3) 0 else kotlin.math.ceil(size * promoPct[tier]).toInt().coerceIn(1, size - 1)
    /** Сколько мест снизу опускаются (в первой лиге понижения нет; нужно не меньше 5 человек). */
    fun demoteCount(tier: Int, size: Int): Int = if (tier == 0 || size < 5) 0 else (size / 5).coerceAtLeast(1)

    fun weekKey(d: LocalDate = LocalDate.now()) = "%d-W%02d".format(d.get(IsoFields.WEEK_BASED_YEAR), d.get(IsoFields.WEEK_OF_WEEK_BASED_YEAR))
    fun board(tier: Int, week: String = weekKey()) = "${week}_$tier"
    fun daysLeft(d: LocalDate = LocalDate.now()) = 8 - d.dayOfWeek.value

    var rivals by mutableStateOf<List<Rival>>(emptyList()); private set
    var loading by mutableStateOf(false); private set
    var error by mutableStateOf<String?>(null); private set
    var tier by mutableIntStateOf(0); private set
    var avatar by mutableIntStateOf(0); private set
    var result by mutableStateOf<String?>(null)
    private var lastPush = 0L
    private var lastXp = -1
    private lateinit var meta: android.content.SharedPreferences

    fun init(ctx: Context) {
        if (::meta.isInitialized) return
        meta = ctx.applicationContext.getSharedPreferences("cloud_meta", Context.MODE_PRIVATE)
        tier = meta.getInt("tier", 0).coerceIn(0, TOP); avatar = meta.getInt("avatar", 0).coerceIn(0, AVATARS - 1)
    }

    var nick: String
        get() = meta.getString("nick", "") ?: ""
        set(v) { meta.edit().putString("nick", v.trim().take(24)).apply(); lastXp = -1 }

    fun pickAvatar(i: Int) { avatar = i; meta.edit().putInt("avatar", i).apply(); lastXp = -1 }
    fun displayName(uid: String) = nick.ifBlank { "Ученик " + uid.takeLast(4) }

    private fun entries(tier: Int, week: String) =
        FirebaseFirestore.getInstance().collection("leagues").document(board(tier, week)).collection("entries")

    private fun parse(s: com.google.firebase.firestore.QuerySnapshot) =
        s.documents.map { Rival(it.id, it.getString("name").orEmpty(), (it.getLong("xp") ?: 0L).toInt(), (it.getLong("av") ?: 0L).toInt().coerceIn(0, AVATARS - 1)) }

    /** Подвести итог прошлой недели: поднять или опустить на лигу. Если связи нет, повторится при следующем открытии. */
    private fun settle(uid: String, done: () -> Unit) {
        val last = meta.getString("week", "") ?: ""
        val now = weekKey()
        if (last == now) { done(); return }
        if (last.isEmpty()) { meta.edit().putString("week", now).apply(); done(); return }
        entries(tier, last).orderBy("xp", Query.Direction.DESCENDING).limit(50).get()
            .addOnSuccessListener { snap ->
                val list = parse(snap)
                val rank = list.indexOfFirst { it.uid == uid }
                var t = tier
                if (rank >= 0 && list[rank].xp > 0) {
                    val up = promoteCount(tier, list.size); val down = demoteCount(tier, list.size)
                    when {
                        rank < up -> { t = (tier + 1).coerceAtMost(TOP); result = "Неделя закончена: вы на ${rank + 1} месте и поднялись в новую лигу." }
                        down > 0 && rank >= list.size - down -> { t = tier - 1; result = "Неделя закончена: вы на ${rank + 1} месте и опустились на лигу ниже." }
                        else -> result = "Неделя закончена: вы на ${rank + 1} месте и остались в своей лиге."
                    }
                }
                tier = t
                meta.edit().putInt("tier", t).putString("week", now).apply(); lastXp = -1
                done()
            }
            .addOnFailureListener { done() }
    }

    /** Отправить XP календарной недели (не чаще раза в 30 секунд и только если он изменился) и получить таблицу лиги. */
    fun refresh(ctx: Context, weekXp: Int, force: Boolean = false) {
        init(ctx)
        val user = runCatching { FirebaseAuth.getInstance().currentUser }.getOrNull() ?: return
        loading = true; error = null
        settle(user.uid) {
            val col = entries(tier, weekKey())
            val now = System.currentTimeMillis()
            val load = {
                col.orderBy("xp", Query.Direction.DESCENDING).limit(50).get()
                    .addOnSuccessListener { s -> rivals = parse(s); loading = false }
                    .addOnFailureListener { error = "Не удалось загрузить таблицу. Проверьте интернет."; loading = false }
            }
            if (force || (weekXp != lastXp && now - lastPush > 30_000)) {
                lastPush = now; lastXp = weekXp
                col.document(user.uid).set(mapOf("name" to displayName(user.uid), "xp" to weekXp, "av" to avatar, "v" to 1))
                    .addOnCompleteListener { load() }
            } else load()
        }
    }
}
