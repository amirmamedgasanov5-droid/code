package app.sakina.reader.cloud

import android.content.Context
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.ui.draw.clip
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp
import com.google.firebase.FirebaseApp
import com.google.firebase.auth.FirebaseAuth
import kotlinx.coroutines.delay

/** Аккаунт Сакины: вход и регистрация по почте и паролю. Без google-services.json облако недоступно, приложение работает как раньше. */
object Account {
    private var started = false
    var available by mutableStateOf(false); private set
    var email by mutableStateOf<String?>(null); private set
    var showPrompt by mutableStateOf(false)
    private lateinit var meta: android.content.SharedPreferences

    fun init(ctx: Context) {
        if (started) return
        started = true
        meta = ctx.applicationContext.getSharedPreferences("cloud_meta", Context.MODE_PRIVATE)
        available = runCatching { FirebaseApp.getApps(ctx).isNotEmpty() || FirebaseApp.initializeApp(ctx) != null }.getOrDefault(false)
        if (!available) return
        val a = FirebaseAuth.getInstance()
        email = a.currentUser?.email
        a.addAuthStateListener { email = it.currentUser?.email }
        val launches = meta.getInt("launches", 0) + 1
        meta.edit().putInt("launches", launches).apply()
        showPrompt = launches >= 2 && email == null && !meta.getBoolean("never", false) && System.currentTimeMillis() > meta.getLong("snooze", 0L)
    }

    fun later() { meta.edit().putLong("snooze", System.currentTimeMillis() + 3 * 86_400_000L).apply(); showPrompt = false }
    fun never() { meta.edit().putBoolean("never", true).apply(); showPrompt = false }
    fun signOut() { runCatching { FirebaseAuth.getInstance().signOut() }; email = null }

    fun signIn(mail: String, pass: String, create: Boolean, done: (String?) -> Unit) {
        val a = FirebaseAuth.getInstance()
        val t = if (create) a.createUserWithEmailAndPassword(mail.trim(), pass) else a.signInWithEmailAndPassword(mail.trim(), pass)
        t.addOnSuccessListener { email = a.currentUser?.email; showPrompt = false; done(null) }
            .addOnFailureListener { done(explain(it, create)) }
    }

    private fun explain(e: Exception, create: Boolean): String {
        val c = (e as? com.google.firebase.auth.FirebaseAuthException)?.errorCode.orEmpty()
        return when {
            c == "ERROR_INVALID_EMAIL" -> "Неверный адрес почты."
            c == "ERROR_WEAK_PASSWORD" -> "Пароль слишком простой: нужно не меньше 6 символов."
            c == "ERROR_EMAIL_ALREADY_IN_USE" -> "Эта почта уже зарегистрирована. Нажмите «Войти»."
            c in setOf("ERROR_WRONG_PASSWORD", "ERROR_INVALID_CREDENTIAL", "ERROR_USER_NOT_FOUND", "ERROR_INVALID_LOGIN_CREDENTIALS") -> "Неверная почта или пароль."
            e is com.google.firebase.FirebaseNetworkException -> "Нет сети. Проверьте интернет."
            c == "ERROR_OPERATION_NOT_ALLOWED" -> "Вход по почте не включён в консоли Firebase."
            else -> (if (create) "Не удалось зарегистрироваться" else "Не удалось войти") + (e.message?.let { ": $it" } ?: "")
        }
    }
}

@Composable
internal fun AuthForm(onDone: () -> Unit) {
    var mail by remember { mutableStateOf("") }
    var pass by remember { mutableStateOf("") }
    var err by remember { mutableStateOf<String?>(null) }
    var busy by remember { mutableStateOf(false) }
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        OutlinedTextField(mail, { mail = it }, Modifier.fillMaxWidth(), singleLine = true, label = { Text("Почта") })
        OutlinedTextField(pass, { pass = it }, Modifier.fillMaxWidth(), singleLine = true, label = { Text("Пароль (от 6 символов)") }, visualTransformation = PasswordVisualTransformation())
        err?.let { Text(it, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall) }
        Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
            Button({ busy = true; err = null; Account.signIn(mail, pass, false) { busy = false; err = it; if (it == null) onDone() } }, enabled = !busy && mail.isNotBlank() && pass.length >= 6) { Text("Войти") }
            FilledTonalButton({ busy = true; err = null; Account.signIn(mail, pass, true) { busy = false; err = it; if (it == null) onDone() } }, enabled = !busy && mail.isNotBlank() && pass.length >= 6) { Text("Регистрация") }
        }
    }
}

/** Без аккаунта войти в приложение нельзя: пока человек не вошёл, показывается только экран входа и регистрации.
 *  Если облако не подключено (нет google-services.json), регистрироваться негде и приложение открывается как раньше. */
@Composable
fun AccountGate(content: @Composable () -> Unit) {
    val ctx = LocalContext.current
    remember { Account.init(ctx); true }
    if (!Account.available || Account.email != null) { content(); return }
    androidx.compose.foundation.layout.Box(Modifier.fillMaxSize().background(MaterialTheme.colorScheme.background).statusBarsPadding().navigationBarsPadding().imePadding(), contentAlignment = androidx.compose.ui.Alignment.Center) {
        Column(Modifier.fillMaxWidth().verticalScroll(rememberScrollState()).padding(24.dp), horizontalAlignment = androidx.compose.ui.Alignment.CenterHorizontally, verticalArrangement = Arrangement.spacedBy(14.dp)) {
            androidx.compose.foundation.Image(androidx.compose.ui.res.painterResource(app.sakina.reader.R.drawable.learn_logo), null, Modifier.size(110.dp).clip(androidx.compose.foundation.shape.RoundedCornerShape(26.dp)))
            Text("Сакина Learn", style = MaterialTheme.typography.headlineMedium)
            Text("Чтобы начать, войдите или зарегистрируйтесь по почте. Один аккаунт подходит для всех приложений Сакины.", style = MaterialTheme.typography.bodyMedium, textAlign = androidx.compose.ui.text.style.TextAlign.Center)
            AuthForm {}
            Text("Нужен интернет только для первого входа. Дальше приложение откроется без него.", style = MaterialTheme.typography.labelMedium, textAlign = androidx.compose.ui.text.style.TextAlign.Center, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}

/** Карточка для настроек. */
@Composable
fun AccountCard() {
    val ctx = LocalContext.current
    LaunchedEffect(Unit) { Account.init(ctx) }
    var form by remember { mutableStateOf(false) }
    Column(verticalArrangement = Arrangement.spacedBy(8.dp)) {
        Text("Аккаунт", style = MaterialTheme.typography.titleMedium)
        when {
            !Account.available -> Text("Облако пока не подключено", style = MaterialTheme.typography.bodySmall)
            Account.email != null -> {
                Text("Вы вошли как ${Account.email}", style = MaterialTheme.typography.bodyMedium)
                var nick by remember { mutableStateOf(Leagues.run { init(ctx); nick }) }
                OutlinedTextField(nick, { nick = it.take(24); Leagues.nick = it }, Modifier.fillMaxWidth(), singleLine = true, label = { Text("Ник в таблице лиг") }, supportingText = { Text("Виден другим ученикам вашей лиги вместе с XP недели. Почта не показывается.") })
                OutlinedButton({ Account.signOut() }) { Text("Выйти") }
            }
            form -> AuthForm { form = false }
            else -> Button({ form = true }) { Text("Войти или зарегистрироваться") }
        }
    }
}
