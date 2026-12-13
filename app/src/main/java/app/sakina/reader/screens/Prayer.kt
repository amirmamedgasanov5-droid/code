@file:OptIn(androidx.compose.foundation.layout.ExperimentalLayoutApi::class, androidx.compose.material3.ExperimentalMaterial3Api::class)

package app.sakina.reader.screens

import app.sakina.reader.ui.IosScaffold

import android.Manifest
import android.app.AlarmManager
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import androidx.activity.compose.rememberLauncherForActivityResult
import androidx.activity.result.contract.ActivityResultContracts
import androidx.compose.foundation.Canvas
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.*
import androidx.compose.foundation.rememberScrollState
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.verticalScroll
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.*
import androidx.compose.material3.*
import androidx.compose.runtime.*
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.draw.rotate
import androidx.compose.ui.geometry.Offset
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.Path
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.platform.LocalLifecycleOwner
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.core.content.ContextCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleEventObserver
import androidx.navigation.NavController
import app.sakina.reader.AppContainer
import app.sakina.reader.Reminders
import app.sakina.reader.data.*
import app.sakina.reader.ui.*
import app.sakina.reader.ui.Text
import java.time.LocalDate

// -------------------------------------------------------------------------------------------------
// Permission / reliability state
// -------------------------------------------------------------------------------------------------

class NotifyHealth(val notifications: Boolean, val exact: Boolean, val battery: Boolean, val channel: Boolean) {
    val ok get() = notifications && exact && battery && channel
}

fun notifyHealth(ctx: Context): NotifyHealth {
    val nm = ctx.getSystemService(NotificationManager::class.java)
    val notif = (Build.VERSION.SDK_INT < 33 || ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) == PackageManager.PERMISSION_GRANTED) && nm.areNotificationsEnabled()
    val exact = Build.VERSION.SDK_INT < 31 || ctx.getSystemService(AlarmManager::class.java).canScheduleExactAlarms()
    val battery = ctx.getSystemService(PowerManager::class.java).isIgnoringBatteryOptimizations(ctx.packageName)
    val ch = nm.getNotificationChannel("reminders")?.importance?.let { it != NotificationManager.IMPORTANCE_NONE } ?: true
    return NotifyHealth(notif, exact, battery, ch)
}

@Composable
private fun rememberHealth(): State<NotifyHealth> {
    val ctx = LocalContext.current
    val health = remember { mutableStateOf(notifyHealth(ctx)) }
    val owner = LocalLifecycleOwner.current
    DisposableEffect(owner) {
        val o = LifecycleEventObserver { _, e -> if (e == Lifecycle.Event.ON_RESUME) health.value = notifyHealth(ctx) }
        owner.lifecycle.addObserver(o); onDispose { owner.lifecycle.removeObserver(o) }
    }
    return health
}

@Composable
fun NotifyBanner(nav: NavController) {
    val h by rememberHealth()
    if (h.ok) return
    SCard(onClick = { nav.navigate("permissions") }) {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(Icons.Rounded.NotificationsActive, null, tint = MaterialTheme.colorScheme.primary)
            Column(Modifier.padding(start = 12.dp).weight(1f)) {
                Text("Настроить уведомления", fontWeight = FontWeight.SemiBold)
                Text("Чтобы напоминания приходили вовремя, нужно разрешить несколько вещей.", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            Icon(Icons.Rounded.ChevronRight, null)
        }
    }
}

@Composable
fun PermissionsScreen(c: AppContainer, nav: NavController) {
    val ctx = LocalContext.current
    val h by rememberHealth()
    val askNotif = rememberLauncherForActivityResult(ActivityResultContracts.RequestPermission()) { }
    fun open(i: Intent) { runCatching { ctx.startActivity(i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)) }.onFailure { runCatching { ctx.startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${ctx.packageName}")).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)) } } }
    IosScaffold(containerColor = MaterialTheme.colorScheme.background, topBar = { TopBar("Уведомления без ограничений", onBack = { nav.popBackStack() }) }) { pad ->
        Column(Modifier.padding(pad).fillMaxSize().verticalScroll(rememberScrollState()).padding(16.dp), verticalArrangement = Arrangement.spacedBy(12.dp)) {
            Text("Чтобы напоминания приходили всегда — даже когда приложение закрыто и телефон «спит» — разрешите всё ниже. Статус обновляется, когда вы возвращаетесь на этот экран.", color = MaterialTheme.colorScheme.onSurfaceVariant)
            Item("Показ уведомлений", "Без этого разрешения приложение не сможет ничего показать.", h.notifications, "Разрешить") {
                if (Build.VERSION.SDK_INT >= 33 && ContextCompat.checkSelfPermission(ctx, Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED) askNotif.launch(Manifest.permission.POST_NOTIFICATIONS)
                else open(Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, ctx.packageName))
            }
            Item("Канал «Напоминания» включён", "Канал не должен быть выключен в настройках уведомлений.", h.channel, "Открыть") {
                open(Intent(Settings.ACTION_CHANNEL_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, ctx.packageName).putExtra(Settings.EXTRA_CHANNEL_ID, "reminders"))
            }
            if (Build.VERSION.SDK_INT >= 31) Item("Точные будильники", "Нужны, чтобы напоминание пришло ровно в назначенную минуту, а не «примерно».", h.exact, "Разрешить") {
                open(Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, Uri.parse("package:${ctx.packageName}")))
            }
            Item("Без ограничений батареи", "Выберите «Без ограничений» (или «Не оптимизировать»), чтобы система не усыпляла приложение и не пропускала уведомления.", h.battery, "Отключить экономию") {
                open(Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, Uri.parse("package:${ctx.packageName}")))
            }
            SCard {
                Text("Автозапуск и фоновая работа", fontWeight = FontWeight.SemiBold)
                Text("На некоторых телефонах (Xiaomi, Huawei, Oppo, Vivo, Samsung) есть ещё отдельные настройки. Проверить их программно нельзя — откройте настройки приложения и разрешите «Автозапуск» и «Работа в фоне», а в списке недавних приложений закрепите Сакину (замок).", style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
                Spacer(Modifier.height(8.dp))
                FilledTonalButton({ open(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:${ctx.packageName}"))) }) { Text("Настройки приложения") }
            }
            if (h.ok) Text("Всё настроено. Уведомления должны приходить вовремя.", color = MaterialTheme.colorScheme.primary, fontWeight = FontWeight.SemiBold)
        }
    }
}

@Composable
private fun Item(title: String, hint: String, ok: Boolean, action: String, onClick: () -> Unit) {
    SCard {
        Row(verticalAlignment = Alignment.CenterVertically) {
            Icon(if (ok) Icons.Rounded.CheckCircle else Icons.Rounded.ErrorOutline, null, tint = if (ok) MaterialTheme.colorScheme.primary else Color(0xFFD14B4B))
            Column(Modifier.padding(start = 12.dp).weight(1f)) {
                Text(title, fontWeight = FontWeight.SemiBold)
                Text(hint, style = MaterialTheme.typography.bodySmall, color = MaterialTheme.colorScheme.onSurfaceVariant)
            }
            if (!ok) Button(onClick) { Text(action) }
        }
    }
}

