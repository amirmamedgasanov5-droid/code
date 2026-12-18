package app.sakina.reader.screens

import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.verticalScroll
import androidx.compose.foundation.text.KeyboardOptions
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.text.input.KeyboardType
import androidx.compose.ui.text.input.PasswordVisualTransformation
import androidx.compose.ui.unit.dp
import app.sakina.reader.data.Cloud
import app.sakina.reader.ui.Text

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
    LaunchedEffect(Cloud.signedIn) { if (Cloud.signedIn) AdminMessages.fetch() }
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
    app.sakina.reader.ui.SCard {
        app.sakina.reader.ui.SectionLabel("Аккаунт и облако")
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


/** Обязательный вход: полноэкранный, закрыть нельзя. Данные с телефона при входе сливаются с облаком. */
@Composable
fun AuthGate() {
    var register by remember { mutableStateOf(true) }
    var mail by remember { mutableStateOf("") }
    var pass by remember { mutableStateOf("") }
    var error by remember { mutableStateOf<String?>(null) }
    var info by remember { mutableStateOf<String?>(null) }
    val busy = Cloud.busy
    Box(Modifier.fillMaxSize().background(MaterialTheme.colorScheme.background).statusBarsPadding().imePadding(), contentAlignment = Alignment.Center) {
        Column(Modifier.widthIn(max = 460.dp).padding(24.dp).verticalScroll(rememberScrollState()), verticalArrangement = Arrangement.spacedBy(10.dp), horizontalAlignment = Alignment.CenterHorizontally) {
            Text("سكينة", style = MaterialTheme.typography.displayMedium.copy(fontFamily = app.sakina.reader.ui.CalligraphyFont), color = MaterialTheme.colorScheme.primary)
            Text(if (register) "Создайте аккаунт" else "Вход в аккаунт", style = MaterialTheme.typography.headlineSmall)
            Text(
                if (register) "Аккаунт нужен, чтобы всё ваше сохранялось: закладки, избранное, задачи, зикры и настройки. Они появятся на любом вашем телефоне." else "Войдите: данные из облака объединятся с теми, что уже на телефоне, ничего не потеряется.",
                style = MaterialTheme.typography.bodyMedium, color = MaterialTheme.colorScheme.onSurfaceVariant,
            )
            OutlinedTextField(mail, { mail = it; error = null }, label = { Text("Почта") }, singleLine = true, keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Email), modifier = Modifier.fillMaxWidth())
            OutlinedTextField(pass, { pass = it; error = null }, label = { Text("Пароль (от 6 символов)") }, singleLine = true, visualTransformation = PasswordVisualTransformation(), keyboardOptions = KeyboardOptions(keyboardType = KeyboardType.Password), modifier = Modifier.fillMaxWidth())
            error?.let { Text(it, color = MaterialTheme.colorScheme.error, style = MaterialTheme.typography.bodySmall) }
            info?.let { Text(it, color = MaterialTheme.colorScheme.primary, style = MaterialTheme.typography.bodySmall) }
            if (busy) LinearProgressIndicator(Modifier.fillMaxWidth())
            Button({
                error = null
                val cb: (String?) -> Unit = { e -> error = e }
                if (register) Cloud.register(mail, pass, cb) else Cloud.login(mail, pass, cb)
            }, enabled = !busy && mail.contains("@") && pass.length >= 6, modifier = Modifier.fillMaxWidth()) { Text(if (register) "Создать аккаунт" else "Войти") }
            TextButton({ register = !register; error = null; info = null }) { Text(if (register) "Уже есть аккаунт? Войти" else "Нет аккаунта? Создать") }
            if (!register) TextButton({ Cloud.resetPassword(mail) { info = if (it == null) "Письмо для смены пароля отправлено" else null; error = it } }) { Text("Забыли пароль?") }
            Text("Мы сохраняем почту, облачную копию ваших данных и простую статистику: какие разделы открываются. Тексты поиска и заметок в статистику не попадают.", style = MaterialTheme.typography.labelSmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
        }
    }
}
