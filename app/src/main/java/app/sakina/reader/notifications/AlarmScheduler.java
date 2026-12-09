package app.sakina.reader.notifications;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Bundle;
import android.os.SystemClock;
import androidx.core.app.NotificationCompat;
import app.sakina.reader.BootReceiver;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.ModelTask;
import java.util.Calendar;

public class AlarmScheduler {
    public static int ALARM_TYPE_ELAPSED = 101;
    public static int ALARM_TYPE_RTC = 100;
    public static final String KEY_COLOR = "color";
    public static final String KEY_ID_TIME = "time_stamp";
    public static final String KEY_IMPORTANCE = "importance";
    public static final String KEY_LIGHTS = "lights_indicator";
    public static final String KEY_LINK = "link";
    public static final String KEY_TITLE = "title";
    public static final String KEY_TYPE = "type";
    public static final String KEY_VIBRATION = "vibration";
    private final String REMINDER_TYPE = "MyReminderType";

    public static void setAlarmTaskReminder(Context context, ModelTask modelTask) {
        Intent intent = new Intent(context, (Class<?>) AlarmReceiver.class);
        intent.putExtra("title", modelTask.getTitle());
        intent.putExtra(KEY_TYPE, modelTask.getType());
        intent.putExtra("color", modelTask.getPriorityColor());
        intent.putExtra(KEY_IMPORTANCE, modelTask.getPriorityColor());
        intent.putExtra("link", modelTask.getLink());
        intent.putExtra(KEY_ID_TIME, modelTask.getTimeStamp());
        intent.putExtra(KEY_IMPORTANCE, NotificationLoader.getTrueBitPosInRange(modelTask.getPreferences(), 0, 5));
        intent.putExtra(KEY_VIBRATION, NotificationLoader.getBitInPos(modelTask.getPreferences(), 7));
        intent.putExtra(KEY_LIGHTS, NotificationLoader.getBitInPos(modelTask.getPreferences(), 8));
        PendingIntent broadcast = PendingIntent.getBroadcast(context.getApplicationContext(), (int) modelTask.getTimeStamp(), intent, 134217728);
        AppLog.d(BookmarksDb.LOG_TAG, "  AlarmReceiver SET " + modelTask.getTimeStamp() + " - " + ((int) modelTask.getTimeStamp()));
        AlarmManager alarmManager = (AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM);
        if (modelTask.getRepeatMode() == 0) {
            alarmManager.setInexactRepeating(0, getActualTime(modelTask), 86400000L, broadcast);
        } else if (modelTask.getRepeatMode() == 1) {
            alarmManager.setInexactRepeating(0, getActualTime(modelTask), 604800000L, broadcast);
        } else if (modelTask.getRepeatMode() == 2) {
            alarmManager.set(0, modelTask.getDate(), broadcast);
        }
    }

    private static long getActualTime(ModelTask modelTask) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(modelTask.getDate());
        AppLog.d(AppLog.MY_LOGS, "ДО Год " + calendar2.get(1) + " месяц " + calendar2.get(2) + " День " + calendar2.get(5) + " время " + calendar2.get(11) + ":" + calendar2.get(12));
        calendar2.set(1, calendar.get(1));
        calendar2.set(2, calendar.get(2));
        calendar2.set(5, calendar.get(5));
        if (modelTask.getRepeatMode() == 1) {
            AppLog.d(AppLog.MY_LOGS, "День недели пор.номер " + modelTask.getBuffWeekDay());
            calendar2.set(7, modelTask.getBuffWeekDay());
            if (calendar2.before(calendar)) {
                calendar2.add(3, 1);
            }
        } else if (calendar2.before(calendar)) {
            calendar2.add(5, 1);
        }
        AppLog.d(AppLog.MY_LOGS, "ПОСЛЕ Год " + calendar2.get(1) + " месяц " + calendar2.get(2) + " День " + calendar2.get(5) + " время " + calendar2.get(11) + ":" + calendar2.get(12));
        return calendar2.getTimeInMillis();
    }

    public static void removeAlarmTaskReminder(Context context, long j) {
        int i = (int) j;
        PendingIntent broadcast = PendingIntent.getBroadcast(context, i, new Intent(context, (Class<?>) AlarmReceiver.class), 134217728);
        AppLog.d(BookmarksDb.LOG_TAG, "removeAlarmTaskReminder " + j + " cut int " + i);
        ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).cancel(broadcast);
    }

    public static void cancelReminder(Context context, Class<?> cls, int i) {
        PendingIntent broadcast = PendingIntent.getBroadcast(context, i, new Intent(context, cls), 134217728);
        ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).cancel(broadcast);
        broadcast.cancel();
    }

    public void oneAlarm(Context context, Class<?> cls, Bundle bundle, int i) {
        Intent intent = new Intent(context, cls);
        intent.putExtra("MyReminderType", bundle);
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 0, intent, 134217728);
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(System.currentTimeMillis());
        calendar.add(13, i);
        ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).set(0, calendar.getTimeInMillis(), broadcast);
    }

    public static void scheduleRepeatingRTCNotification(Context context, String str, String str2) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(System.currentTimeMillis());
        calendar.set(11, Integer.getInteger(str, 8).intValue(), Integer.getInteger(str2, 0).intValue());
        ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).setInexactRepeating(0, calendar.getTimeInMillis(), 86400000L, PendingIntent.getBroadcast(context, ALARM_TYPE_RTC, new Intent(context, (Class<?>) AlarmReceiver.class), 134217728));
    }

    public static void scheduleRepeatingElapsedNotification(Context context) {
        ((AlarmManager) context.getSystemService(NotificationCompat.CATEGORY_ALARM)).setInexactRepeating(3, SystemClock.elapsedRealtime() + 900000, 900000L, PendingIntent.getBroadcast(context, ALARM_TYPE_ELAPSED, new Intent(context, (Class<?>) AlarmReceiver.class), 134217728));
    }

    public static void enableBootReceiver(Context context) {
        context.getPackageManager().setComponentEnabledSetting(new ComponentName(context, (Class<?>) BootReceiver.class), 1, 1);
    }

    public static void disableBootReceiver(Context context) {
        context.getPackageManager().setComponentEnabledSetting(new ComponentName(context, (Class<?>) BootReceiver.class), 2, 1);
    }
}
