package app.sakina.reader.screens

import androidx.compose.foundation.clickable
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.data.Cloud
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import com.google.firebase.firestore.FirebaseFirestore
import com.google.firebase.firestore.Query

/** Письма из облака: одно сообщение «всем» или конкретному человеку, показывается при входе один раз. */
object AdminMessages {
    fun fetch() {
        val uid = Cloud.uid() ?: return
        FirebaseFirestore.getInstance().collection("messages").whereIn("to", listOf("all", uid)).limit(30).get().addOnSuccessListener { q ->
            val d = q.documents.maxByOrNull { it.getTimestamp("createdAt")?.seconds ?: 0L } ?: return@addOnSuccessListener
            val ctx = Cloud.app
            if (Broadcast.seen(ctx, d.id) || Broadcast.pending != null) return@addOnSuccessListener
            Broadcast.pending = Announcement(d.id, d.getString("title") ?: "", d.getString("body") ?: "", d.getString("effect") ?: "salute")
        }
    }
}

private class Prof(val uid: String, val email: String, val firstSeen: Long, val lastSeen: Long, val sessions: Int, val ver: String, val device: String, val lastRoute: String, val stats: Map<String, Int>)

private fun ago(t: Long): String {
    if (t <= 0) return "—"
    val m = (System.currentTimeMillis() - t) / 60000
    return when { m < 2 -> "только что"; m < 60 -> "$m мин назад"; m < 48 * 60 -> "${m / 60} ч назад"; else -> "${m / 1440} дн назад" }
}

private val NAMES = mapOf("reader" to "Чтение суры", "azkar" to "Азкары", "names" to "Имена Аллаха", "name" to "Имя", "tasks" to "Задачи", "mushaf" to "Мусхаф", "search" to "Поиск", "home" to "Главная", "settings" to "Настройки", "bookmarks" to "Закладки", "tasbih" to "Тасбих", "wisdom" to "Мудрость", "guide" to "Путеводитель", "alphabet" to "Алфавит", "people" to "Люди", "prophet" to "Пророки", "immersive" to "Погружение")
private fun nice(k: String): String { val b = k.substringBefore('_'); val n = NAMES[b] ?: b; return if (k.contains('_')) n + " №" + k.substringAfter('_') else n }

/** Консоль администратора: пользователи, активность, письма. Доступна только подтверждённой почте администратора. */
@Composable
fun AdminConsoleScreen(c: AppContainer, nav: NavController) {
    val ctx = androidx.compose.ui.platform.LocalContext.current
    var users by remember { mutableStateOf<List<Prof>?>(null) }
    var err by remember { mutableStateOf<String?>(null) }
    var sel by remember { mutableStateOf<Prof?>(null) }
    var target by remember { mutableStateOf<Prof?>(null) }
    var title by remember { mutableStateOf("") }
    var body by remember { mutableStateOf("") }
    var effect by remember { mutableStateOf("salute") }
    var note by remember { mutableStateOf<String?>(null) }
    var mailNote by remember { mutableStateOf<String?>(null) }
    fun load() {
        err = null
        FirebaseFirestore.getInstance().collection("profiles").orderBy("lastSeen", Query.Direction.DESCENDING).limit(1000).get()
            .addOnSuccessListener { q ->
                users = q.documents.map { d ->
                    @Suppress("UNCHECKED_CAST") val st = (d.get("stats") as? Map<String, Any?>)?.mapNotNull { (k, v) -> (v as? Number)?.toInt()?.let { k to it } }?.toMap() ?: emptyMap()
                    Prof(d.id, d.getString("email") ?: "", d.getLong("firstSeen") ?: 0L, d.getTimestamp("lastSeen")?.toDate()?.time ?: 0L, (d.getLong("sessions") ?: 0L).toInt(), d.getString("ver") ?: "", d.getString("device") ?: "", d.getString("lastRoute") ?: "", st)
                }
            }.addOnFailureListener { err = "Не удалось загрузить: ${it.message?.take(100)}. Проверьте, что правила Firestore из firebase/firestore.rules опубликованы." }
    }
    LaunchedEffect(Cloud.isAdmin) { if (Cloud.isAdmin) load() }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Консоль администратора", onBack = { nav.popBackStack() }) }) { pad ->
        LazyColumn(Modifier.padding(pad), contentPadding = PaddingValues(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            if (!Cloud.isAdmin) {
                item {
                    SCard {
                        Text("Облачная консоль", style = MaterialTheme.typography.titleMedium)
                        Spacer(Modifier.height(6.dp))
                        if (Cloud.signedIn && Cloud.email.equals(Cloud.ADMIN_EMAIL, true)) {
                            Text("Ваша почта ${Cloud.email} ещё не подтверждена. Нажмите «Отправить письмо», откройте ссылку в нём, потом «Я подтвердил».", color = MaterialTheme.colorScheme.onSurfaceVariant)
                            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                OutlinedButton({ Cloud.sendVerification { mailNote = it ?: "Письмо отправлено" } }) { Text("Отправить письмо") }
                                Button({ Cloud.refreshVerified { mailNote = if (it) "Готово" else "Пока не подтверждена" } }) { Text("Я подтвердил") }
                            }
                            mailNote?.let { Text(it, style = MaterialTheme.typography.bodySmall) }
                        } else Text("Консоль открывается только для администратора, вошедшего по своей почте.", color = MaterialTheme.colorScheme.onSurfaceVariant)
                    }
                }
            } else {
                val us = users
                if (err != null) item { SCard { Text(err!!, color = MaterialTheme.colorScheme.error); OutlinedButton({ load() }) { Text("Повторить") } } }
                if (us == null && err == null) item { LinearProgressIndicator(Modifier.fillMaxWidth()) }
                if (us != null) {
                    val now = System.currentTimeMillis()
                    item {
                        SCard {
                            Text("Сводка", style = MaterialTheme.typography.titleMedium)
                            Spacer(Modifier.height(6.dp))
                            Text("Всего: ${us.size}\nЗаходили за сутки: ${us.count { now - it.lastSeen < 86_400_000L }}\nЗа 7 дней: ${us.count { now - it.lastSeen < 7 * 86_400_000L }}\nНовых за 7 дней: ${us.count { now - it.firstSeen < 7 * 86_400_000L }}\nВсего запусков: ${us.sumOf { it.sessions }}")
                            Spacer(Modifier.height(6.dp))
                            OutlinedButton({ users = null; load() }) { Text("Обновить") }
                        }
                    }
                    item {
                        val agg = HashMap<String, Int>()
                        us.forEach { u -> u.stats.forEach { (k, v) -> agg[k] = (agg[k] ?: 0) + v } }
                        val top = agg.entries.sortedByDescending { it.value }.take(15)
                        SCard {
                            Text("Что читают чаще всего", style = MaterialTheme.typography.titleMedium)
                            Spacer(Modifier.height(6.dp))
                            top.forEach { (k, v) -> Text("${nice(k)}: $v", style = MaterialTheme.typography.bodyMedium) }
                        }
                    }
                    item {
                        SCard {
                            Text(if (target == null) "Письмо всем" else "Письмо: ${target!!.email}", style = MaterialTheme.typography.titleMedium)
                            Spacer(Modifier.height(8.dp))
                            OutlinedTextField(title, { title = it }, Modifier.fillMaxWidth(), label = { Text("Заголовок / поздравление") }, singleLine = true)
                            Spacer(Modifier.height(8.dp))
                            OutlinedTextField(body, { body = it }, Modifier.fillMaxWidth(), label = { Text("Текст") }, minLines = 4)
                            Spacer(Modifier.height(8.dp))
                            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                listOf("salute" to "Салют", "confetti" to "Конфетти", "none" to "Без эффекта").forEach { (k, n) -> Pill(n, effect == k) { effect = k } }
                            }
                            Spacer(Modifier.height(8.dp))
                            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                                OutlinedButton({ Broadcast.pending = Announcement("preview", title.trim(), body.trim(), effect) }, enabled = title.isNotBlank() || body.isNotBlank()) { Text("Предпросмотр") }
                                Button({
                                    FirebaseFirestore.getInstance().collection("messages").add(mapOf("to" to (target?.uid ?: "all"), "title" to title.trim(), "body" to body.trim(), "effect" to effect, "createdAt" to com.google.firebase.firestore.FieldValue.serverTimestamp()))
                                        .addOnSuccessListener { note = "Отправлено: появится при следующем запуске приложения"; title = ""; body = "" }
                                        .addOnFailureListener { note = "Не отправилось: ${it.message?.take(80)}" }
                                }, enabled = title.isNotBlank() || body.isNotBlank()) { Text(if (target == null) "Отправить всем" else "Отправить ему") }
                                if (target != null) TextButton({ target = null }) { Text("Всем") }
                            }
                            note?.let { Text(it, style = MaterialTheme.typography.bodySmall) }
                        }
                    }
                    item { Text("Пользователи (${us.size})", style = MaterialTheme.typography.titleMedium) }
                    items(us) { u ->
                        SCard(onClick = { sel = u }) {
                            Text(u.email.ifBlank { u.uid.take(8) }, style = MaterialTheme.typography.titleSmall)
                            Text("Заходил: ${ago(u.lastSeen)} · запусков: ${u.sessions} · ${u.device}", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                        }
                    }
                }
            }
            item { OutlinedButton({ nav.navigate("adminCode") }, Modifier.fillMaxWidth()) { Text("Письмо-код без облака") } }
            item { TextButton({ Broadcast.lock(ctx); nav.popBackStack() }) { Text("Закрыть") } }
        }
    }
    sel?.let { u ->
        AlertDialog(
            onDismissRequest = { sel = null },
            title = { Text(u.email.ifBlank { u.uid }) },
            text = {
                androidx.compose.foundation.lazy.LazyColumn {
                    item {
                        Text("Первый вход: ${java.text.SimpleDateFormat("dd.MM.yyyy HH:mm", java.util.Locale.getDefault()).format(java.util.Date(u.firstSeen))}\nПоследний: ${ago(u.lastSeen)}\nЗапусков: ${u.sessions}\nВерсия: ${u.ver}\nУстройство: ${u.device}\nПоследний экран: ${nice(u.lastRoute)}\n\nОткрывал:", style = MaterialTheme.typography.bodySmall)
                    }
                    items(u.stats.entries.sortedByDescending { it.value }.take(40).toList()) { e -> Text("${nice(e.key)}: ${e.value}", style = MaterialTheme.typography.bodySmall) }
                }
            },
            confirmButton = { TextButton({ target = u; sel = null }) { Text("Написать ему") } },
            dismissButton = { TextButton({ sel = null }) { Text("Закрыть") } },
        )
    }
}
