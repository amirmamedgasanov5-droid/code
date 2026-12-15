# Задача для сессии «Сакина Learn» (applicationId app.sakina.learn): аккаунт и облако Firebase

Ты работаешь над Android-приложением **Сакина Learn** (Kotlin, Jetpack Compose). Рядом есть основное приложение **Сакина**
(пакет `app.sakina.reader`), в нём уже сделаны регистрация и облако. Нужно сделать то же самое в Learn, на **том же проекте Firebase**,
чтобы у человека был один аккаунт на оба приложения.

Отвечай по-русски. Работай быстро, без лишних вопросов. Честно пиши, что проверено, а что нет (на телефоне ты не запускаешь).

## Что дано
- Файл `google-services.json` лежит в загрузках сессии (я прикрепил его). Положи его в `app/google-services.json`.
  В нём должен быть клиент с пакетом `app.sakina.learn`. Если его там нет, остановись и скажи мне: я добавлю приложение в консоли Firebase и пришлю новый файл.
- Проект Firebase: `app-sakina-reader`. Вход по почте и паролю и база Firestore я включаю сам в консоли.

## Что сделать
1. **Gradle.** В корневом `build.gradle.kts` в `plugins` добавь `id("com.google.gms.google-services") version "4.4.2" apply false`.
   В `app/build.gradle.kts` после блока `plugins` добавь:
   `if (file("google-services.json").exists()) apply(plugin = "com.google.gms.google-services")`
   (без файла приложение должно собираться и работать как раньше, без облака).
   Зависимости: `implementation(platform("com.google.firebase:firebase-bom:33.5.1"))`, `com.google.firebase:firebase-auth`, `com.google.firebase:firebase-firestore`.
2. **Код.** Ниже в этом файле лежат `Cloud.kt` и `Auth.kt` из Сакины, уже слегка адаптированные. Перенеси их в проект и поправь пакеты и импорты.
   - В `Cloud.FILES` пропиши **реальные** имена SharedPreferences-файлов Learn (прогресс уроков, XP, серия, избранное, настройки).
     Найди их через `getSharedPreferences(`. Если прогресс лежит не в SharedPreferences (Room, DataStore), скажи мне и предложи, как его сериализовать: не выдумывай.
   - Документ Learn в облаке: `users/{uid}/apps/learn` (у Сакины свой: `users/{uid}`). Менять это нельзя: от этого зависят правила.
3. **Подключение.** В `Application.onCreate()` вызови `Cloud.init(this)`. В `MainActivity.onStop()` вызови `Cloud.flush()`.
   Хост `CloudHost()` положи в корневой Compose-контент, чтобы окно регистрации и окно «перезапустить» показывались поверх приложения.
   В настройки добавь карточку `AccountCard()`.
4. **Поведение (так уже работает в Сакине, сохрани):**
   - Окно регистрации в виде диалога появляется на втором запуске, через пару секунд. «Позже» откладывает на 3 дня, «Не нужно» отключает навсегда. Если человек уже вошёл, окно не показывается.
   - Данные на телефоне главные. При входе облако и телефон **сливаются**: чего нет на телефоне, берётся из облака, множества и списки объединяются, остальное остаётся как на телефоне. Выход из аккаунта данные на телефоне не стирает.
   - Затраты минимальны: одно чтение на запуск, запись не чаще раза в 30 секунд и только если данные изменились (сравнение хэша), один документ на человека, данные сжаты gzip.
   - Если Firebase не настроен (нет `google-services.json`), `Cloud.available == false`, окно не показывается, в настройках пишется «Облако пока не подключено».
5. **Правила Firestore** (их применяю я в консоли, ты только положи файл в `firebase/firestore.rules` и проверь, что код им соответствует):
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, delete: if request.auth != null && request.auth.uid == uid;
      allow create, update: if request.auth != null && request.auth.uid == uid
        && request.resource.data.keys().hasOnly(['data', 'updatedAt', 'v', 'email'])
        && request.resource.data.data is string
        && request.resource.data.data.size() < 900000
        && request.resource.data.v is int;
      match /apps/{app} {
        allow read, delete: if request.auth != null && request.auth.uid == uid;
        allow create, update: if request.auth != null && request.auth.uid == uid
          && request.resource.data.keys().hasOnly(['data', 'updatedAt', 'v', 'email'])
          && request.resource.data.data is string
          && request.resource.data.data.size() < 900000
          && request.resource.data.v is int;
      }
    }
    match /{document=**} { allow read, write: if false; }
  }
}
```
6. **Тесты (Robolectric).** Добавь юнит-тест слияния (как `CloudSyncTest` в Сакине): локальное не затирается, множества объединяются,
   новое из облака добавляется, служебные ключи (`token`, `device` и т. п.) не переносятся, повторное слияние ничего не меняет.
   Прогони все тесты и сборку `assembleRelease`. Если какой-то экран нельзя проверить в Robolectric, так и скажи.
7. **Не делай:** не добавляй платежи и подписки, не собирай данные, которых нет в списке выше, не вставляй пароли и ключи в код.
   Приложение Kids в этот проект не подключай (там отдельный проект: дети, нельзя собирать данные без согласия родителей).

## В конце
Кратко (по-русски): что сделано, что проверено, что **не** проверено, и что мне нужно сделать в консоли Firebase
(добавить Android-приложение `app.sakina.learn` и SHA-1 ключа подписи, обновить правила).

---

## Cloud.kt (из Сакины, адаптируй)
```kotlin
package app.sakina.learn.data  // ЗАМЕНИ на реальный пакет, если другой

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
    val FILES = listOf(/* ИМЕНА SharedPreferences-файлов Learn: прогресс уроков, XP, серия, настройки. Найди их по getSharedPreferences(...) */ "learn_progress")
    private val SKIP = Regex("(?i)token|device|seen|install|first_?run|launch|crash|cloud")
    private const val DEBOUNCE_MS = 30_000L

    var available by mutableStateOf(false); private set
    var email by mutableStateOf<String?>(null); private set
    var busy by mutableStateOf(false); private set
    var needsRestart by mutableStateOf(false)
    var lastSync by mutableStateOf(0L); private set

    private lateinit var app: Context
    private val main = Handler(Looper.getMainLooper())
    private val listeners = ArrayList<SharedPreferences.OnSharedPreferenceChangeListener>()
    private val pushRunnable = Runnable { push() }
    private var pulled = false

    private fun meta() = app.getSharedPreferences("sakina_cloud", 0)

    fun init(ctx: Context) {
        app = ctx.applicationContext
        meta().edit().putInt("launches", meta().getInt("launches", 0) + 1).apply()
        available = runCatching { com.google.firebase.FirebaseApp.getApps(app).isNotEmpty() || com.google.firebase.FirebaseApp.initializeApp(app) != null }.getOrDefault(false)
        if (!available) return
        val auth = com.google.firebase.auth.FirebaseAuth.getInstance()
        email = auth.currentUser?.email
        auth.addAuthStateListener { email = it.currentUser?.email }
        FILES.forEach { f ->
            val l = SharedPreferences.OnSharedPreferenceChangeListener { _, k -> if (k == null || !SKIP.containsMatchIn(k)) schedulePush() }
            listeners.add(l); app.getSharedPreferences(f, 0).registerOnSharedPreferenceChangeListener(l)
        }
        if (auth.currentUser != null) pull()
    }

    val signedIn get() = available && email != null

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

    private fun err(e: Exception?): String = when (e) {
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
            if (t.isSuccessful) { email = mail.trim(); push(force = true); done(null) } else done(err(t.exception))
        }
    }

    fun login(mail: String, pass: String, done: (String?) -> Unit) {
        if (!available) { done("Облако не настроено"); return }
        busy = true
        com.google.firebase.auth.FirebaseAuth.getInstance().signInWithEmailAndPassword(mail.trim(), pass).addOnCompleteListener { t ->
            busy = false
            if (t.isSuccessful) { email = mail.trim(); pulled = false; pull(); done(null) } else done(err(t.exception))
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
        val doc = com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(u.uid).collection("apps").document("learn")
        doc.delete().addOnCompleteListener {
            u.delete().addOnCompleteListener { t -> if (t.isSuccessful) { email = null; pulled = false; done(null) } else done("Войдите заново и повторите: так требует безопасность. ${err(t.exception)}") }
        }
    }

    private fun schedulePush() { if (!signedIn) return; main.removeCallbacks(pushRunnable); main.postDelayed(pushRunnable, DEBOUNCE_MS) }
    /** Вызывается при сворачивании приложения: отправить накопленное. */
    fun flush() { if (signedIn) { main.removeCallbacks(pushRunnable); push() } }

    private fun uid() = com.google.firebase.auth.FirebaseAuth.getInstance().currentUser?.uid

    fun push(force: Boolean = false) {
        val uid = uid() ?: return
        val blob = CloudSync.encode(CloudSync.snapshot(app))
        val h = blob.hashCode()
        if (!force && h == meta().getInt("lastHash", 0)) return
        if (blob.length > 900_000) return
        com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(uid).collection("apps").document("learn")
            .set(mapOf("data" to blob, "updatedAt" to com.google.firebase.firestore.FieldValue.serverTimestamp(), "v" to 1, "email" to (email ?: "")))
            .addOnSuccessListener { meta().edit().putInt("lastHash", h).apply(); lastSync = System.currentTimeMillis() }
    }

    /** Одно чтение: подтягиваем облако и сливаем с телефоном, ничего не затирая. */
    fun pull() {
        val uid = uid() ?: return
        if (pulled) return
        pulled = true
        com.google.firebase.firestore.FirebaseFirestore.getInstance().collection("users").document(uid).collection("apps").document("learn").get().addOnCompleteListener { t ->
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

```

## Auth.kt (из Сакины, адаптируй под UI-слой Learn)
```kotlin
package app.sakina.learn.screens  // ЗАМЕНИ при необходимости

import androidx.compose.foundation.layout.*
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp
import app.sakina.learn.data.Cloud
// используй свой Text/SCard/SectionLabel из UI-слоя Learn или material3 напрямую

/** Окошко регистрации/входа. Данные с телефона не теряются: при входе они сливаются с облаком, при выходе остаются на телефоне. */
@Composable
fun AuthDialog(onClose: () -> Unit) {
    var register by remember { mutableStateOf(true) }
    var mail by remember { mutableStateOf("") }
    var pass by remember { mutableStateOf("") }
    var error by remember { mutableStateOf<String?>(null) }
    var info by remember { mutableStateOf<String?>(null) }
    val busy = Cloud.busy
    AlertDialog(
        onDismissRequest = { if (!busy) { Cloud.postponed(); onClose() } },
        title = { Text(if (register) "Сохранить прогресс" else "Войти в аккаунт") },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
                Text(
                    if (register) "Создайте аккаунт, и закладки, избранное, задачи и прогресс будут сохранены и появятся на новом телефоне. Всё, что уже есть у вас в приложении, останется." else "Войдите: данные из облака объединятся с теми, что на телефоне, ничего не потеряется.",
                    style = MaterialTheme.typography.bodyMedium,
                )
                OutlinedTextField(mail, { mail = it; error = null }, label = { Text("Почта") }, singleLine = true, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email), modifier = Modifier.fillMaxWidth())
                OutlinedTextField(pass, { pass = it; error = null }, label = { Text("Пароль (от 6 символов)") }, singleLine = true, visualTransformation = PasswordVisualTransformation(), keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password), modifier = Modifier.fillMaxWidth())
                error?.let { Text(it, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall) }
                info?.let { Text(it, color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.bodySmall) }
                Row(verticalAlignment = Alignment.CenterVertically) {
                    TextButton({ register = !register; error = null }) { Text(if (register) "Уже есть аккаунт? Войти" else "Создать аккаунт") }
                }
                if (!register) TextButton({ Cloud.resetPassword(mail) { info = if (it == null) "Письмо для смены пароля отправлено" else null; error = it } }) { Text("Забыли пароль?") }
                if (busy) LinearProgressIndicator(Modifier.fillMaxWidth())
            }
        },
        confirmButton = {
            Button({
                error = null
                val cb: (String?) -> Unit = { e -> if (e == null) onClose() else error = e }
                if (register) Cloud.register(mail, pass, cb) else Cloud.login(mail, pass, cb)
            }, enabled = !busy && mail.contains("@") && pass.length >= 6) { Text(if (register) "Создать" else "Войти") }
        },
        dismissButton = {
            Row {
                TextButton({ Cloud.never(); onClose() }, enabled = !busy) { Text("Не нужно") }
                TextButton({ Cloud.postponed(); onClose() }, enabled = !busy) { Text("Позже") }
            }
        },
    )
}

/** Показывает окно регистрации один раз в нужный момент и окно «перезапустить» после загрузки данных из облака. */
@Composable
fun CloudHost() {
    var show by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) { kotlinx.coroutines.delay(2500); show = Cloud.shouldPrompt() }
    if (show && !Cloud.signedIn) AuthDialog { show = false }
    if (Cloud.needsRestart) {
        AlertDialog(
            onDismissRequest = { Cloud.needsRestart = false },
            title = { Text("Данные загружены") },
            text = { Text("Из облака добавлены ваши закладки и прогресс. Перезапустим приложение, чтобы они появились везде.") },
            confirmButton = { Button({ Cloud.restartApp() }) { Text("Перезапустить") } },
            dismissButton = { TextButton({ Cloud.needsRestart = false }) { Text("Позже") } },
        )
    }
}

/** Блок «Аккаунт» для настроек. */
@Composable
fun AccountCard() {
    var dialog by remember { mutableStateOf(false) }
    var confirmDelete by remember { mutableStateOf(false) }
    var note by remember { mutableStateOf<String?>(null) }
    androidx.compose.material3.Card {
        androidx.compose.material3.Text("Аккаунт и облако")
        if (!Cloud.available) {
            Text("Облако пока не подключено в этой сборке. Всё сохраняется на телефоне.", style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant)
        } else if (Cloud.signedIn) {
            Text("Вы вошли: ${Cloud.email}", style = MaterialTheme.typography.bodyMedium)
            Text("Закладки, избранное, задачи и прогресс сохраняются в облако сами, не чаще раза в полминуты и только если что-то изменилось.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                OutlinedButton({ Cloud.push(force = true); note = "Отправлено" }) { Text("Сохранить сейчас") }
                TextButton({ Cloud.logout() }) { Text("Выйти") }
            }
            TextButton({ confirmDelete = true }) { Text("Удалить аккаунт и облачные данные", color = MaterialTheme.colorScheme.error) }
            note?.let { Text(it, style = MaterialTheme.typography.bodySmall) }
        } else {
            Text("Создайте аккаунт, чтобы прогресс не потерялся при смене телефона.", style = MaterialTheme.typography.bodyMedium)
            Button({ dialog = true }) { Text("Регистрация / вход") }
        }
    }
    if (dialog) AuthDialog { dialog = false }
    if (confirmDelete) AlertDialog(
        onDismissRequest = { confirmDelete = false },
        title = { Text("Удалить аккаунт?") },
        text = { Text("Аккаунт и данные в облаке будут удалены. На телефоне всё останется.") },
        confirmButton = { Button({ Cloud.deleteAccount { note = it ?: "Аккаунт удалён" }; confirmDelete = false }) { Text("Удалить") } },
        dismissButton = { TextButton({ confirmDelete = false }) { Text("Отмена") } },
    )
}

```
