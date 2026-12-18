package app.sakina.reader.data

import android.os.Build
import com.google.firebase.firestore.FieldValue
import com.google.firebase.firestore.FirebaseFirestore

/**
 * Простая аналитика для администратора: кто заходил и что открывал. Только счётчики разделов, без текстов, поиска и содержимого заметок.
 * Один документ profiles/{uid}; пишется при сворачивании приложения и при входе, не чаще раза в минуту.
 */
object Analytics {
    private const val MAX_KEYS = 150
    private fun sp() = Cloud.app.getSharedPreferences("sakina_stats", 0)
    private var lastWrite = 0L
    @Volatile private var route = ""

    /** Вызывается при каждом переходе по экранам. */
    fun track(pattern: String?, args: android.os.Bundle?) {
        if (pattern == null) return
        val key = pattern.substringBefore('/').substringBefore('?')
        route = key
        val id = args?.let { it.getInt("sura", -1).takeIf { v -> v > 0 } ?: it.getInt("chapter", -1).takeIf { v -> v >= 0 } ?: it.getInt("i", -1).takeIf { v -> v >= 0 } }
        val ed = sp().edit()
        ed.putInt(key, sp().getInt(key, 0) + 1)
        if (id != null) { val k = key + "_" + id; if (sp().all.size < MAX_KEYS || sp().contains(k)) ed.putInt(k, sp().getInt(k, 0) + 1) }
        ed.apply()
    }

    fun flush() {
        val uid = Cloud.uid() ?: return
        val now = System.currentTimeMillis()
        if (now - lastWrite < 60_000) return
        lastWrite = now
        val m = Cloud.meta()
        if (m.getLong("firstSeen", 0L) == 0L) m.edit().putLong("firstSeen", now).apply()
        val stats = HashMap<String, Int>()
        sp().all.forEach { (k, v) -> if (v is Int) stats[k] = v }
        val ver = runCatching { Cloud.app.packageManager.getPackageInfo(Cloud.app.packageName, 0).let { it.versionName + " (" + (if (Build.VERSION.SDK_INT >= 28) it.longVersionCode else 0) + ")" } }.getOrDefault("")
        val doc = mapOf(
            "email" to (com.google.firebase.auth.FirebaseAuth.getInstance().currentUser?.email ?: ""),
            "firstSeen" to m.getLong("firstSeen", now),
            "lastSeen" to FieldValue.serverTimestamp(),
            "sessions" to m.getInt("launches", 1),
            "ver" to ver,
            "device" to (Build.MANUFACTURER + " " + Build.MODEL).take(60),
            "sdk" to Build.VERSION.SDK_INT,
            "lastRoute" to route.take(40),
            "stats" to stats,
        )
        FirebaseFirestore.getInstance().collection("profiles").document(uid).set(doc)
    }
}
