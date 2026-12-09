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

    fun scheduleAll(context: Context, prefs: Prefs) {
        set(context, READING, prefs.remindReading, prefs.readingHour)
        set(context, MORNING, prefs.remindMorning, 6)
        set(context, EVENING, prefs.remindEvening, 17)
    }

    fun show(context: Context, kind: Int) {
        val (title, text) = when (kind) {
            READING -> "Время читать" to "Откройте Коран — даже несколько аятов приближают к цели дня."
            MORNING -> "Утренние азкары" to "Начните день с поминания Аллаха."
            else -> "Вечерние азкары" to "Завершите день словами поминания."
        }
        val open = PendingIntent.getActivity(
            context, kind, Intent(context, MainActivity::class.java), PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT,
        )
        val n = NotificationCompat.Builder(context, CHANNEL)
            .setSmallIcon(android.R.drawable.ic_popup_reminder)
            .setContentTitle(title).setContentText(text)
            .setContentIntent(open).setAutoCancel(true).build()
        try { context.getSystemService(NotificationManager::class.java).notify(kind, n) } catch (_: SecurityException) { }
    }
}

class ReminderReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        Reminders.show(context, intent.getIntExtra("kind", Reminders.READING))
        Reminders.scheduleAll(context, (context.applicationContext as SakinaApp).container.prefs)
    }
}

class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        Reminders.scheduleAll(context, (context.applicationContext as SakinaApp).container.prefs)
    }
}
