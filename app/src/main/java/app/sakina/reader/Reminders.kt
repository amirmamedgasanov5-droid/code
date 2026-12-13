package app.sakina.reader

import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import androidx.core.app.NotificationCompat
import app.sakina.reader.data.Prefs
import java.util.Calendar

/** Daily notifications: reading time, morning and evening remembrance. */
object Reminders {
    private const val CHANNEL = "reminders"
    const val READING = 1
    const val MORNING = 2
    const val EVENING = 3
    const val SAKIN_NIGHT = 4
    const val CAL_EVE = 10
    const val CAL_MORN = 11

    fun createChannel(context: Context) {
        val m = context.getSystemService(NotificationManager::class.java)
        m.createNotificationChannel(NotificationChannel(CHANNEL, "Напоминания", NotificationManager.IMPORTANCE_DEFAULT))
    }

    private fun intent(context: Context, kind: Int): PendingIntent =
        PendingIntent.getBroadcast(
            context, kind, Intent(context, ReminderReceiver::class.java).putExtra("kind", kind),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    private fun next(hour: Int): Long {
        val c = Calendar.getInstance()
        c.set(Calendar.HOUR_OF_DAY, hour); c.set(Calendar.MINUTE, 0); c.set(Calendar.SECOND, 0)
        if (c.timeInMillis <= System.currentTimeMillis()) c.add(Calendar.DAY_OF_YEAR, 1)
        return c.timeInMillis
    }

    private fun set(context: Context, kind: Int, enabled: Boolean, hour: Int) {
        val am = context.getSystemService(AlarmManager::class.java)
        val pi = intent(context, kind)
        if (enabled) am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, next(hour), pi) else am.cancel(pi)
    }

    private fun taskIntent(context: Context, t: app.sakina.reader.data.Task): PendingIntent =
        PendingIntent.getBroadcast(
            context, (t.id % 1_000_000_000L).toInt() + 100,
            Intent(context, ReminderReceiver::class.java).putExtra("task", t.title).putExtra("taskId", t.id),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

    fun scheduleTask(context: Context, t: app.sakina.reader.data.Task) {
        if (t.time <= System.currentTimeMillis()) return
        context.getSystemService(AlarmManager::class.java).setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, t.time, taskIntent(context, t))
    }

    fun cancelTask(context: Context, t: app.sakina.reader.data.Task) {
        context.getSystemService(AlarmManager::class.java).cancel(taskIntent(context, t))
    }

    fun showTask(context: Context, id: Long, text: String) {
        val open = PendingIntent.getActivity(context, 7, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT)
        val n = NotificationCompat.Builder(context, CHANNEL)
            .setSmallIcon(android.R.drawable.ic_popup_reminder)
            .setContentTitle("Напоминание").setContentText(text)
            .setStyle(NotificationCompat.BigTextStyle().bigText(text))
            .setContentIntent(open).setAutoCancel(true).build()
        try { context.getSystemService(NotificationManager::class.java).notify((id % 1_000_000L).toInt() + 100, n) } catch (_: SecurityException) { }
    }

    fun scheduleAll(context: Context, prefs: Prefs) {
        set(context, READING, prefs.remindReading, prefs.readingHour)
        set(context, MORNING, prefs.remindMorning, 6)
        set(context, EVENING, prefs.remindEvening, 17)
        set(context, SAKIN_NIGHT, prefs.remindReading, 21)
        val cal = prefs.intOf("cal_remind", 1) == 1
        set(context, CAL_EVE, cal, 18)
        set(context, CAL_MORN, cal, 8)
    }

    fun show(context: Context, kind: Int, prefs: Prefs) {
        val (title, text) = when (kind) {
            READING, SAKIN_NIGHT -> {
                if (Sakin.readToday(prefs)) return
                if (kind == SAKIN_NIGHT && prefs.streak() == 0) return
                "Сакин" to (if (kind == SAKIN_NIGHT) Sakin.message(prefs, kotlin.random.Random(System.nanoTime())).let { if (Sakin.isEvening()) it else "Неужели вы забыли? Прочитайте хотя бы один аят." } else Sakin.message(prefs, kotlin.random.Random(System.nanoTime())))
            }
            MORNING -> "Утренние азкары" to "Начните день с поминания Аллаха."
            EVENING -> "Вечерние азкары" to "Завершите день словами поминания."
            else -> {
                val adj = prefs.intOf("hijri_adj", 0)
                val today = java.time.LocalDate.now()
                val d = if (kind == CAL_EVE) today.plusDays(1) else today
                val showMinor = prefs.intOf("cal_minor", 0) == 1
                val ev = app.sakina.reader.data.HijriCal.events(d, adj).filter {
                    it.kind == app.sakina.reader.data.HijriCal.SUNNA || it.kind == app.sakina.reader.data.HijriCal.HOLIDAY ||
                        it.kind == app.sakina.reader.data.HijriCal.WAJIB && d.let { _ -> it.title.startsWith("Начало") } ||
                        it.kind == app.sakina.reader.data.HijriCal.REMINDER && it.title == "Пятница" ||
                        it.kind == app.sakina.reader.data.HijriCal.MINOR && showMinor
                }
                if (ev.isEmpty()) return
                val day = if (kind == CAL_EVE) "Завтра" else "Сегодня"
                val e = ev.first()
                val extra = if (e.kind == app.sakina.reader.data.HijriCal.SUNNA && kind == CAL_EVE) " Не забудьте намерение на пост." else ""
                val tail = if (e.title == "Пятница") " Прочитайте суру аль-Кахф." else ""
                "$day: ${e.title}" to (e.note + extra + tail)
            }
        }
        val face = android.graphics.BitmapFactory.decodeResource(context.resources, if (kind == SAKIN_NIGHT) R.drawable.sakin_sad else R.drawable.sakin_happy)
        val open = PendingIntent.getActivity(
            context, kind, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val n = NotificationCompat.Builder(context, CHANNEL)
            .setSmallIcon(android.R.drawable.ic_popup_reminder)
            .setLargeIcon(face)
            .setContentTitle(title).setContentText(text)
            .setStyle(NotificationCompat.BigTextStyle().bigText(text))
            .setContentIntent(open).setAutoCancel(true).build()
        try { context.getSystemService(NotificationManager::class.java).notify(kind, n) } catch (_: SecurityException) { }
    }
}

class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val c = (context.applicationContext as SakinaApp).container
        val task = intent.getStringExtra("task")
        if (task != null) { Reminders.showTask(context, intent.getLongExtra("taskId", 0), task); return }
        Reminders.show(context, intent.getIntExtra("kind", Reminders.READING), c.prefs)
        SakinWidget.refresh(context)
        Reminders.scheduleAll(context, c.prefs)
    }
}

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val c = (context.applicationContext as SakinaApp).container
        Reminders.scheduleAll(context, c.prefs)
        c.tasks.rescheduleAll()
    }
}
