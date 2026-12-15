package app.sakina.reader.cloud

import android.content.Context
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import com.google.firebase.auth.FirebaseAuth
import com.google.firebase.firestore.FirebaseFirestore
import com.google.firebase.firestore.Query
import java.time.LocalDate
import java.time.temporal.IsoFields

class Rival(val uid: String, val name: String, val xp: Int)

/** Недельные лиги. Ранг (лига) зависит от всего накопленного XP, соперники — другие ученики той же лиги на этой неделе.
 *  В облако уходит только ник и XP недели: users/… не затрагивается. */
object Leagues {
    /** Порог общего XP для входа в лигу: Семя, Росток, Олива, Пальма, Гранат, Жемчуг, Полумесяц, Звезда. */
    val thresholds = listOf(0, 300, 1000, 2500, 5000, 9000, 15000, 25000)

    fun tier(totalXp: Int): Int = thresholds.indexOfLast { totalXp >= it }.coerceAtLeast(0)
    fun weekKey(d: LocalDate = LocalDate.now()) = "%d-W%02d".format(d.get(IsoFields.WEEK_BASED_YEAR), d.get(IsoFields.WEEK_OF_WEEK_BASED_YEAR))
    fun board(tier: Int, d: LocalDate = LocalDate.now()) = "${weekKey(d)}_$tier"

    var rivals by mutableStateOf<List<Rival>>(emptyList()); private set
    var loading by mutableStateOf(false); private set
    var error by mutableStateOf<String?>(null); private set
    private var lastPush = 0L
    private var lastXp = -1
    private lateinit var meta: android.content.SharedPreferences

    fun init(ctx: Context) { if (!::meta.isInitialized) meta = ctx.applicationContext.getSharedPreferences("cloud_meta", Context.MODE_PRIVATE) }

    var nick: String
        get() = meta.getString("nick", "") ?: ""
        set(v) { meta.edit().putString("nick", v.trim().take(24)).apply(); lastXp = -1 }

    fun displayName(uid: String) = nick.ifBlank { "Ученик " + uid.takeLast(4) }

    /** Отправить свой XP недели (не чаще раза в 30 секунд и только если он изменился) и получить таблицу лиги. */
    fun refresh(ctx: Context, totalXp: Int, weekXp: Int, force: Boolean = false) {
        init(ctx)
        val user = runCatching { FirebaseAuth.getInstance().currentUser }.getOrNull() ?: return
        val tier = tier(totalXp)
        val col = FirebaseFirestore.getInstance().collection("leagues").document(board(tier)).collection("entries")
        val now = System.currentTimeMillis()
        loading = true; error = null
        val load = {
            col.orderBy("xp", Query.Direction.DESCENDING).limit(30).get()
                .addOnSuccessListener { s -> rivals = s.documents.map { Rival(it.id, it.getString("name").orEmpty(), (it.getLong("xp") ?: 0L).toInt()) }; loading = false }
                .addOnFailureListener { error = "Не удалось загрузить таблицу. Проверьте интернет."; loading = false }
        }
        if (force || (weekXp != lastXp && now - lastPush > 30_000)) {
            lastPush = now; lastXp = weekXp
            col.document(user.uid).set(mapOf("name" to displayName(user.uid), "xp" to weekXp, "v" to 1))
                .addOnCompleteListener { load() }
        } else load()
    }
}
