package app.sakina.reader.data

import android.content.Context
import android.content.SharedPreferences
import android.os.Handler
import android.os.Looper
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.setValue
import org.json.JSONArray
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.util.zip.GZIPInputStream
import java.util.zip.GZIPOutputStream

/**
 * Аккаунт и облако. Локальные данные остаются главными: приложение работает без сети и без входа.
 * В облаке один документ на человека: users/{uid} (данные сжаты и лежат одной строкой), чтобы тратить
 * минимум чтений и записей: одно чтение при запуске, запись не чаще раза в 30 секунд и только если данные изменились.
 */
object Cloud {
    /** Файлы настроек, которые уходят в облако (закладки, избранное, задачи, прогресс, настройки). */
    val FILES = listOf("sakina", "sakina_user", "sakina_tasks", "sakina_azkar", "learn", "sakina_tasbih", "sakina_ui")
    const val ADMIN_EMAIL = "amiruiux143@gmail.com"
    private val SKIP = Regex("(?i)token|device|seen|install|first_?run|launch|crash|cloud")
    private const val DEBOUNCE_MS = 30_000L

    var available by mutableStateOf(false); private set
    var email by mutableStateOf<String?>(null); private set
    var busy by mutableStateOf(false); private set
    var needsRestart by mutableStateOf(false)
    var lastSync by mutableStateOf(0L); private set
    var verified by mutableStateOf(false); private set
    /** Администратор: нужная почта и она подтверждена (то же проверяют правила Firestore). */
    val isAdmin get() = signedIn && verified && email.equals(ADMIN_EMAIL, ignoreCase = true)

    internal lateinit var app: Context
    private val main = Handler(Looper.getMainLooper())
    private val listeners = ArrayList<SharedPreferences.OnSharedPreferenceChangeListener>()
    private val pushRunnable = Runnable { push() }
    private var pulled = false

    internal fun meta() = app.getSharedPreferences("sakina_cloud", 0)

    fun init(ctx: Context) {
        app = ctx.applicationContext
        meta().edit().putInt("launches", meta().getInt("launches", 0) + 1).apply()
        available = runCatching { com.google.firebase.FirebaseApp.getApps(app).isNotEmpty() || com.google.firebase.FirebaseApp.initializeApp(app) != null }.getOrDefault(false)
        if (!available) return
        val auth = com.google.firebase.auth.FirebaseAuth.getInstance()
        email = auth.currentUser?.email
        verified = auth.currentUser?.isEmailVerified == true
        auth.addAuthStateListener { email = it.currentUser?.email; verified = it.currentUser?.isEmailVerified == true }
        auth.currentUser?.reload()?.addOnCompleteListener { verified = auth.currentUser?.isEmailVerified == true }
        FILES.forEach { f ->
            val l = SharedPreferences.OnSharedPreferenceChangeListener { _, k -> if (k == null || !SKIP.containsMatchIn(k)) schedulePush() }
            listeners.add(l); app.getSharedPreferences(f, 0).registerOnSharedPreferenceChangeListener(l)
        }
        if (auth.currentUser != null) { pull(); Analytics.flush() }
    }

    /** Письмо с подтверждением почты (нужно администратору, чтобы правила пустили в консоль). */
    fun sendVerification(done: (String?) -> Unit) {
        val u = com.google.firebase.auth.FirebaseAuth.getInstance().currentUser ?: return done("Сначала войдите")
        u.sendEmailVerification().addOnCompleteListener { done(if (it.isSuccessful) null else err(it.exception)) }
    }
    /** Обновить признак «почта подтверждена» (и токен, который читают правила). */
    fun refreshVerified(done: (Boolean) -> Unit) {
        val u = com.google.firebase.auth.FirebaseAuth.getInstance().currentUser ?: return done(false)
        u.reload().addOnCompleteListener { u.getIdToken(true).addOnCompleteListener { verified = u.isEmailVerified; done(verified) } }
    }

    val signedIn get() = available && email != null
    /** Нужно ли показывать обязательный вход. В автотестах (Robolectric) экран входа отключён. */
    val gateRequired get() = available && email == null && !android.os.Build.FINGERPRINT.contains("robolectric", true)

    /** Показывать окно регистрации: не сразу при первом запуске, не вошедшему, и не чаще раза в 3 дня после «Позже». */
    fun shouldPrompt(): Boolean {
        if (!available || signedIn) return false
        val m = meta()
        if (m.getBoolean("never", false)) return false
        if (m.getInt("launches", 0) < 2) return false
        return System.currentTimeMillis() - m.getLong("lastPrompt", 0L) > 3L * 24 * 3600 * 1000
    }
    fun postponed() { meta().edit().putLong("lastPrompt", System.currentTimeMillis()).apply() }
    fun never() { meta().edit().putBoolean("never", true).apply() }

    internal fun err(e: Exception?): String = when (e) {
        null -> ""
        is com.google.firebase.FirebaseNetworkException -> "Нет сети. Данные сохранены на телефоне, попробуйте позже."
        is com.google.firebase.auth.FirebaseAuthException -> when (e.errorCode) {
            "ERROR_EMAIL_ALREADY_IN_USE" -> "Такая почта уже зарегистрирована: нажмите «Войти»."
            "ERROR_INVALID_EMAIL" -> "Проверьте адрес почты."
            "ERROR_WEAK_PASSWORD" -> "Пароль слишком простой: нужно не меньше 6 символов."
            "ERROR_WRONG_PASSWORD", "ERROR_INVALID_CREDENTIAL", "ERROR_USER_NOT_FOUND" -> "Неверная почта или пароль."
            "ERROR_TOO_MANY_REQUESTS" -> "Слишком много попыток, подождите немного."
            else -> "Ошибка входа (${e.errorCode})."
        }
        else -> "Не получилось: ${e.message?.take(80)}"
    }

    fun register(mail: String, pass: String, done: (String?) -> Unit) {
        if (!available) { done("Облако не настроено"); return }
        busy = true
        com.google.firebase.auth.FirebaseAuth.getInstance().createUserWithEmailAndPassword(mail.trim(), pass).addOnCompleteListener { t ->
            busy = false
            if (t.isSuccessful) { email = mail.trim(); runCatching { t.result?.user?.sendEmailVerification() }; push(force = true); Analytics.flush(); done(null) } else done(err(t.exception))
        }
    }

    fun login(mail: String, pass: String, done: (String?) -> Unit) {
        if (!available) { done("Облако не настроено"); return }
        busy = true
        com.google.firebase.auth.FirebaseAuth.getInstance().signInWithEmailAndPassword(mail.trim(), pass).addOnCompleteListener { t ->
            busy = false
            if (t.isSuccessful) { email = mail.trim(); verified = t.result?.user?.isEmailVerified == true; pulled = false; pull(); Analytics.flush(); done(null) } else done(err(t.exception))
        }
    }

    fun resetPassword(mail: String, done: (String?) -> Unit) {
        if (!available || mail.isBlank()) { done("Введите почту"); return }
        com.google.firebase.auth.FirebaseAuth.getInstance().sendPasswordResetEmail(mail.trim()).addOnCompleteListener { done(if (it.isSuccessful) null else err(it.exception)) }
    }

    /** Выход не стирает данные на телефоне. */
    fun logout() { if (available) { push(force = true); com.google.firebase.auth.FirebaseAuth.getInstance().signOut(); email = null; pulled = false } }

    fun deleteAccount(done: (String?) -> Unit) {
        if (!signedIn) return
        val u = com.google.firebase.auth.FirebaseAuth.getInstance().currentUser ?: return
        val doc = com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(u.uid)
        com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("profiles").document(u.uid).delete()
        doc.delete().addOnCompleteListener {
            u.delete().addOnCompleteListener { t -> if (t.isSuccessful) { email = null; pulled = false; done(null) } else done("Войдите заново и повторите: так требует безопасность. ${err(t.exception)}") }
        }
    }

    private fun schedulePush() { if (!signedIn) return; main.removeCallbacks(pushRunnable); main.postDelayed(pushRunnable, DEBOUNCE_MS) }
    /** Вызывается при сворачивании приложения: отправить накопленное. */
    fun flush() { if (signedIn) { main.removeCallbacks(pushRunnable); push(); Analytics.flush() } }

    internal fun uid() = com.google.firebase.auth.FirebaseAuth.getInstance().currentUser?.uid

    fun push(force: Boolean = false) {
        val uid = uid() ?: return
        val blob = CloudSync.encode(CloudSync.snapshot(app))
        val h = blob.hashCode()
        if (!force && h == meta().getInt("lastHash", 0)) return
        if (blob.length > 900_000) return
        com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(uid)
            .set(mapOf("data" to blob, "updatedAt" to com.google.firebase.firestore.FieldValue.serverTimestamp(), "v" to 1, "email" to (email ?: "")))
            .addOnSuccessListener { meta().edit().putInt("lastHash", h).apply(); lastSync = System.currentTimeMillis() }
    }

    /** Одно чтение: подтягиваем облако и сливаем с телефоном, ничего не затирая. */
    fun pull() {
        val uid = uid() ?: return
        if (pulled) return
        pulled = true
        com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(uid).get().addOnCompleteListener { t ->
            if (!t.isSuccessful) { pulled = false; return@addOnCompleteListener }
            val s = t.result?.getString("data")
            val changed = if (s != null) runCatching { CloudSync.merge(app, CloudSync.decode(s)) }.getOrDefault(false) else false
            if (changed) needsRestart = true
            push(force = true)
        }
    }

    fun restartApp() {
        val i = app.packageManager.getLaunchIntentForPackage(app.packageName) ?: return
        i.addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK or android.content.Intent.FLAG_ACTIVITY_CLEAR_TASK)
        app.startActivity(i)
        android.os.Process.killProcess(android.os.Process.myPid())
    }
}

/** Снимок и слияние настроек. Без Firebase, поэтому проверяется обычными тестами. */
object CloudSync {
    private val SKIP = Regex("(?i)token|device|seen|install|first_?run|launch|crash|cloud")

    fun snapshot(ctx: Context): JSONObject {
        val root = JSONObject()
        Cloud.FILES.forEach { f ->
            val o = JSONObject()
            ctx.getSharedPreferences(f, 0).all.forEach { (k, v) ->
                if (SKIP.containsMatchIn(k) || v == null) return@forEach
                val e = JSONObject()
                when (v) {
                    is String -> e.put("t", "s").put("v", v)
                    is Int -> e.put("t", "i").put("v", v)
                    is Long -> e.put("t", "l").put("v", v)
                    is Float -> e.put("t", "f").put("v", v.toDouble())
                    is Boolean -> e.put("t", "b").put("v", v)
                    is Set<*> -> e.put("t", "S").put("v", JSONArray(v.map { it.toString() }.sorted()))
                    else -> return@forEach
                }
                o.put(k, e)
            }
            root.put(f, o)
        }
        return root
    }

    fun encode(o: JSONObject): String {
        val bos = ByteArrayOutputStream()
        GZIPOutputStream(bos).use { it.write(o.toString().toByteArray()) }
        return android.util.Base64.encodeToString(bos.toByteArray(), android.util.Base64.NO_WRAP)
    }

    fun decode(s: String): JSONObject {
        val raw = android.util.Base64.decode(s, android.util.Base64.NO_WRAP)
        return JSONObject(GZIPInputStream(raw.inputStream()).use { String(it.readBytes()) })
    }

    /** Чего нет на телефоне — берём из облака; множества и списки объединяем; остальное оставляем как на телефоне. */
    fun merge(ctx: Context, cloud: JSONObject): Boolean {
        var changed = false
        Cloud.FILES.forEach { f ->
            val c = cloud.optJSONObject(f) ?: return@forEach
            val sp = ctx.getSharedPreferences(f, 0)
            val local = sp.all
            val ed = sp.edit()
            c.keys().forEach { k ->
                if (SKIP.containsMatchIn(k)) return@forEach
                val e = c.getJSONObject(k)
                val has = local.containsKey(k)
                when (e.getString("t")) {
                    "s" -> {
                        val cv = e.getString("v"); val lv = local[k] as? String
                        if (!has) { ed.putString(k, cv); changed = true }
                        else if (lv != null && lv != cv && lv.startsWith("[") && cv.startsWith("[")) {
                            val m = unionArrays(lv, cv); if (m != null && m != lv) { ed.putString(k, m); changed = true }
                        }
                    }
                    "i" -> if (!has) { ed.putInt(k, e.getInt("v")); changed = true }
                    "l" -> if (!has) { ed.putLong(k, e.getLong("v")); changed = true }
                    "f" -> if (!has) { ed.putFloat(k, e.getDouble("v").toFloat()); changed = true }
                    "b" -> if (!has) { ed.putBoolean(k, e.getBoolean("v")); changed = true }
                    "S" -> {
                        val cs = (0 until e.getJSONArray("v").length()).map { e.getJSONArray("v").getString(it) }.toSet()
                        @Suppress("UNCHECKED_CAST") val ls = (local[k] as? Set<String>) ?: emptySet()
                        val u = ls + cs
                        if (u != ls) { ed.putStringSet(k, u); changed = true }
                    }
                }
            }
            ed.apply()
        }
        return changed
    }

    private fun unionArrays(a: String, b: String): String? = runCatching {
        val ja = JSONArray(a); val jb = JSONArray(b)
        val seen = HashSet<String>(); val out = JSONArray()
        for (i in 0 until ja.length()) if (seen.add(ja.get(i).toString())) out.put(ja.get(i))
        for (i in 0 until jb.length()) if (seen.add(jb.get(i).toString())) out.put(jb.get(i))
        out.toString()
    }.getOrNull()
}
