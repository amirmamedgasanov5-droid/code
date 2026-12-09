package app.sakina.reader.storage;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.ModelTask;
import java.util.ArrayList;
import java.util.List;

public class DBReminderQueryManager {
    private SQLiteDatabase database;

    DBReminderQueryManager(SQLiteDatabase sQLiteDatabase) {
        this.database = sQLiteDatabase;
    }

    public ModelTask getTask(long j) {
        ModelTask modelTask;
        Cursor query = this.database.query(ReminderDb.TASKS_TABLE, null, ReminderDb.SELECTION_TIME_STAMP, new String[]{Long.toString(j)}, null, null, null);
        if (query.moveToFirst()) {
            String string = query.getString(query.getColumnIndex(ReminderDb.TASK_TITLE_COLUMN));
            int i = query.getInt(query.getColumnIndex(ReminderDb.TASK_TYPE_COLUMN));
            int i2 = query.getInt(query.getColumnIndex(ReminderDb.TASK_ACTION_COLUMN));
            String string2 = query.getString(query.getColumnIndex(ReminderDb.TASK_LINK_COLUMN));
            int i3 = query.getInt(query.getColumnIndex(ReminderDb.TASK_REPEAT_MODE_COLUMN));
            int i4 = query.getInt(query.getColumnIndex(ReminderDb.TASK_PLUS_MINUTES_EVERYDAY_COLUMN));
            int i5 = query.getInt(query.getColumnIndex(ReminderDb.TASK_REPEAT_DAYS_WEEK_COLUMN));
            long j2 = query.getLong(query.getColumnIndex(ReminderDb.TASK_DATE_COLUMN));
            int i6 = query.getInt(query.getColumnIndex(ReminderDb.TASK_COLOR_PRIORITY_COLUMN));
            int i7 = query.getInt(query.getColumnIndex(ReminderDb.TASK_STATUS_COLUMN));
            int i8 = query.getInt(query.getColumnIndex(ReminderDb.TASK_PREFERENCES_COLUMN));
            AppLog.d(AppLog.MY_LOGS, j + " Чтение  int НеделиДни " + i5);
            modelTask = new ModelTask(string, i, i2, i3, i4, i5, j2, i6, i7, j, string2, i8);
        } else {
            modelTask = null;
        }
        query.close();
        return modelTask;
    }

    public List<ModelTask> getTasks() {
        return getTasks(null, null, null);
    }

    public List<ModelTask> getTasks(String str, String[] strArr, String str2) {
        ArrayList arrayList = new ArrayList();
        Cursor query = this.database.query(ReminderDb.TASKS_TABLE, null, str, strArr, null, null, str2);
        if (query.moveToFirst()) {
            do {
                arrayList.add(new ModelTask(query.getString(query.getColumnIndex(ReminderDb.TASK_TITLE_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_TYPE_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_ACTION_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_REPEAT_MODE_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_PLUS_MINUTES_EVERYDAY_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_REPEAT_DAYS_WEEK_COLUMN)), query.getLong(query.getColumnIndex(ReminderDb.TASK_DATE_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_COLOR_PRIORITY_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_STATUS_COLUMN)), query.getLong(query.getColumnIndex(ReminderDb.TASK_TIME_STAMP_COLUMN)), query.getString(query.getColumnIndex(ReminderDb.TASK_LINK_COLUMN)), query.getInt(query.getColumnIndex(ReminderDb.TASK_PREFERENCES_COLUMN))));
            } while (query.moveToNext());
        }
        query.close();
        return arrayList;
    }
}
