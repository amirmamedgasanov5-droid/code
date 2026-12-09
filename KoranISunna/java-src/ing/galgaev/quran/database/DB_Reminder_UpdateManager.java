package ing.galgaev.quran.database;

import android.content.ContentValues;
import android.database.sqlite.SQLiteDatabase;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ModelTask;

/* loaded from: classes.dex */
public class DB_Reminder_UpdateManager {
    SQLiteDatabase database;

    DB_Reminder_UpdateManager(SQLiteDatabase sQLiteDatabase) {
        this.database = sQLiteDatabase;
    }

    public void title(long j, String str) {
        update(DB_Reminder.TASK_TITLE_COLUMN, j, str);
    }

    public void link(long j, String str) {
        update(DB_Reminder.TASK_LINK_COLUMN, j, str);
    }

    public void type(long j, int i) {
        update(DB_Reminder.TASK_TYPE_COLUMN, j, i);
    }

    public void action(long j, int i) {
        update(DB_Reminder.TASK_ACTION_COLUMN, j, i);
    }

    public void repeatMode(long j, int i) {
        update(DB_Reminder.TASK_REPEAT_MODE_COLUMN, j, i);
    }

    public void plusMinutes(long j, int i) {
        update(DB_Reminder.TASK_PLUS_MINUTES_EVERYDAY_COLUMN, j, i);
    }

    public void repeatDaysInWeek(long j, int i) {
        Log.d(Log.MY_LOGS, j + " Запись Новый int НеделиДни " + i);
        update(DB_Reminder.TASK_REPEAT_DAYS_WEEK_COLUMN, j, (long) i);
    }

    public void date(long j, long j2) {
        update(DB_Reminder.TASK_DATE_COLUMN, j, j2);
    }

    public void priority(long j, int i) {
        update(DB_Reminder.TASK_COLOR_PRIORITY_COLUMN, j, i);
    }

    public void status(long j, int i) {
        update(DB_Reminder.TASK_STATUS_COLUMN, j, i);
    }

    public void preferences(long j, int i) {
        update(DB_Reminder.TASK_PREFERENCES_COLUMN, j, i);
    }

    public void task(ModelTask modelTask) {
        title(modelTask.getTimeStamp(), modelTask.getTitle());
        link(modelTask.getTimeStamp(), modelTask.getLink());
        type(modelTask.getTimeStamp(), modelTask.getType());
        action(modelTask.getTimeStamp(), modelTask.getAction());
        plusMinutes(modelTask.getTimeStamp(), modelTask.getMinutesPlus());
        repeatMode(modelTask.getTimeStamp(), modelTask.getRepeatMode());
        repeatDaysInWeek(modelTask.getTimeStamp(), modelTask.getIntDaysWeek());
        date(modelTask.getTimeStamp(), modelTask.getDate());
        priority(modelTask.getTimeStamp(), modelTask.getPriority());
        status(modelTask.getTimeStamp(), modelTask.getStatus());
        preferences(modelTask.getTimeStamp(), modelTask.getPreferences());
    }

    private void update(String str, long j, String str2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(str, str2);
        this.database.update(DB_Reminder.TASKS_TABLE, contentValues, "rmd_time_stamp = " + j, null);
    }

    private void update(String str, long j, long j2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(str, Long.valueOf(j2));
        this.database.update(DB_Reminder.TASKS_TABLE, contentValues, "rmd_time_stamp = " + j, null);
    }
}
