package ing.galgaev.quran.database;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ModelTask;
import java.io.File;
import java.util.Calendar;

/* loaded from: classes.dex */
public class DB_Reminder extends SQLiteOpenHelper {
    public static final String DATABASE_NAME = "reminder_notif";
    public static final int DATABASE_VERSION = 1;
    public static final String SELECTION_LIKE_TITLE = "rmd_title LIKE ?";
    public static final String SELECTION_REPEAT_MODE = "rmd_repeat = ?";
    public static final String SELECTION_STATUS = "rmd_status = ?";
    public static final String SELECTION_TIME_STAMP = "rmd_time_stamp = ?";
    public static final String TASKS_TABLE = "reminders_table";
    private static final String TASKS_TABLE_CREATE_SCRIPT = "CREATE TABLE reminders_table (_id INTEGER PRIMARY KEY AUTOINCREMENT, rmd_title TEXT NOT NULL, rmd_date LONG, rmd_type INTEGER, rmd_action INTEGER, rmd_minutes_plus INTEGER, rmd_repeat INTEGER, rmd_days_in_week INTEGER, rmd_priority INTEGER, rmd_status INTEGER, rmd_link TEXT, rmd_prefs INTEGER, rmd_time_stamp LONG);";
    public static final String TASK_ACTION_COLUMN = "rmd_action";
    public static final String TASK_COLOR_PRIORITY_COLUMN = "rmd_priority";
    public static final String TASK_DATE_COLUMN = "rmd_date";
    public static final String TASK_LINK_COLUMN = "rmd_link";
    public static final String TASK_PLUS_MINUTES_EVERYDAY_COLUMN = "rmd_minutes_plus";
    public static final String TASK_PREFERENCES_COLUMN = "rmd_prefs";
    public static final String TASK_REPEAT_DAYS_WEEK_COLUMN = "rmd_days_in_week";
    public static final String TASK_REPEAT_MODE_COLUMN = "rmd_repeat";
    public static final String TASK_STATUS_COLUMN = "rmd_status";
    public static final String TASK_TIME_STAMP_COLUMN = "rmd_time_stamp";
    public static final String TASK_TITLE_COLUMN = "rmd_title";
    public static final String TASK_TYPE_COLUMN = "rmd_type";
    private DB_Reminder_QueryManager queryManager;
    private DB_Reminder_UpdateManager updateManager;

    public DB_Reminder(Context context) {
        super(context, context.getDatabasePath(DATABASE_NAME).getPath(), (SQLiteDatabase.CursorFactory) null, 1);
        this.queryManager = new DB_Reminder_QueryManager(getReadableDatabase());
        this.updateManager = new DB_Reminder_UpdateManager(getWritableDatabase());
    }

    public static void deleteBaseFile(Context context) {
        File file = new File(context.getDatabasePath(DATABASE_NAME).getPath());
        if (file.exists()) {
            Log.d(DB_GBookmarks.LOG_TAG, "DB_Reminder.DATABASE  Delete ");
            file.delete();
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL(TASKS_TABLE_CREATE_SCRIPT);
        setDefualtTask(sQLiteDatabase);
        Log.d(Log.MY_LOGS, "Создал базу напоминаний ");
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        sQLiteDatabase.execSQL("DROP TABLE reminders_table");
        onCreate(sQLiteDatabase);
    }

    public void saveTask(ModelTask modelTask) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(TASK_TITLE_COLUMN, modelTask.getTitle());
        contentValues.put(TASK_TYPE_COLUMN, Integer.valueOf(modelTask.getType()));
        contentValues.put(TASK_ACTION_COLUMN, Integer.valueOf(modelTask.getAction()));
        contentValues.put(TASK_REPEAT_MODE_COLUMN, Integer.valueOf(modelTask.getRepeatMode()));
        contentValues.put(TASK_REPEAT_DAYS_WEEK_COLUMN, Integer.valueOf(modelTask.getIntDaysWeek()));
        contentValues.put(TASK_PLUS_MINUTES_EVERYDAY_COLUMN, Integer.valueOf(modelTask.getMinutesPlus()));
        contentValues.put(TASK_LINK_COLUMN, modelTask.getLink());
        contentValues.put(TASK_DATE_COLUMN, Long.valueOf(modelTask.getDate()));
        contentValues.put(TASK_STATUS_COLUMN, Integer.valueOf(modelTask.getStatus()));
        contentValues.put(TASK_COLOR_PRIORITY_COLUMN, Integer.valueOf(modelTask.getPriority()));
        contentValues.put(TASK_PREFERENCES_COLUMN, Integer.valueOf(modelTask.getPreferences()));
        contentValues.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(modelTask.getTimeStamp()));
        getWritableDatabase().insert(TASKS_TABLE, null, contentValues);
    }

    public DB_Reminder_QueryManager query() {
        return this.queryManager;
    }

    public DB_Reminder_UpdateManager update() {
        return this.updateManager;
    }

    public void removeTask(long j) {
        getWritableDatabase().delete(TASKS_TABLE, SELECTION_TIME_STAMP, new String[]{Long.toString(j)});
    }

    private void setDefualtTask(SQLiteDatabase sQLiteDatabase) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, 10);
        calendar.set(12, 0);
        calendar.set(13, 0);
        ContentValues contentValues = new ContentValues();
        contentValues.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues.put(TASK_TYPE_COLUMN, (Integer) 0);
        contentValues.put(TASK_TITLE_COLUMN, "Каждая буква награда");
        contentValues.put(TASK_LINK_COLUMN, ModelTask.LINK_RANDOM);
        contentValues.put(TASK_REPEAT_MODE_COLUMN, (Integer) 0);
        contentValues.put(TASK_STATUS_COLUMN, (Integer) 1);
        contentValues.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 5);
        contentValues.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues);
        calendar.set(11, 18);
        ContentValues contentValues2 = new ContentValues();
        contentValues2.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues2.put(TASK_TYPE_COLUMN, (Integer) 0);
        contentValues2.put(TASK_TITLE_COLUMN, "Прочти хотя бы аят");
        contentValues2.put(TASK_LINK_COLUMN, ModelTask.LINK_RANDOM);
        contentValues2.put(TASK_REPEAT_MODE_COLUMN, (Integer) 0);
        contentValues2.put(TASK_STATUS_COLUMN, (Integer) 1);
        contentValues2.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues2.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 5);
        contentValues2.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues2);
        calendar.set(11, 10);
        calendar.set(12, 45);
        ContentValues contentValues3 = new ContentValues();
        contentValues3.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues3.put(TASK_TYPE_COLUMN, (Integer) 0);
        contentValues3.put(TASK_TITLE_COLUMN, "Сегодня Джума");
        contentValues3.put(TASK_LINK_COLUMN, "62,8");
        contentValues3.put(TASK_REPEAT_MODE_COLUMN, (Integer) 1);
        contentValues3.put(TASK_REPEAT_DAYS_WEEK_COLUMN, (Integer) 32);
        contentValues3.put(TASK_STATUS_COLUMN, (Integer) 2);
        contentValues3.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues3.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 5);
        contentValues3.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues3);
        calendar.set(11, 7);
        calendar.set(12, 30);
        ContentValues contentValues4 = new ContentValues();
        contentValues4.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues4.put(TASK_TYPE_COLUMN, (Integer) 1);
        contentValues4.put(TASK_TITLE_COLUMN, "День для поста?");
        contentValues4.put(TASK_LINK_COLUMN, "186");
        contentValues4.put(TASK_REPEAT_MODE_COLUMN, (Integer) 1);
        contentValues4.put(TASK_REPEAT_DAYS_WEEK_COLUMN, (Integer) 18);
        contentValues4.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues4.put(TASK_STATUS_COLUMN, (Integer) 2);
        contentValues4.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 1);
        contentValues4.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues4);
        calendar.set(11, 6);
        calendar.set(12, 0);
        ContentValues contentValues5 = new ContentValues();
        contentValues5.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues5.put(TASK_TITLE_COLUMN, "Утреннее поминание");
        contentValues5.put(TASK_TYPE_COLUMN, (Integer) 1);
        contentValues5.put(TASK_LINK_COLUMN, "74");
        contentValues5.put(TASK_REPEAT_MODE_COLUMN, (Integer) 0);
        contentValues5.put(TASK_STATUS_COLUMN, (Integer) 2);
        contentValues5.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues5.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 1);
        contentValues5.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues5);
        calendar.set(11, 15);
        calendar.set(12, 0);
        ContentValues contentValues6 = new ContentValues();
        contentValues6.put(TASK_TIME_STAMP_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        contentValues6.put(TASK_TITLE_COLUMN, "Вечернее поминание");
        contentValues6.put(TASK_TYPE_COLUMN, (Integer) 1);
        contentValues6.put(TASK_LINK_COLUMN, "74");
        contentValues6.put(TASK_REPEAT_MODE_COLUMN, (Integer) 0);
        contentValues6.put(TASK_STATUS_COLUMN, (Integer) 2);
        contentValues6.put(TASK_PREFERENCES_COLUMN, (Integer) 400);
        contentValues6.put(TASK_COLOR_PRIORITY_COLUMN, (Integer) 1);
        contentValues6.put(TASK_DATE_COLUMN, Long.valueOf(calendar.getTimeInMillis()));
        sQLiteDatabase.insert(TASKS_TABLE, null, contentValues6);
    }
}
