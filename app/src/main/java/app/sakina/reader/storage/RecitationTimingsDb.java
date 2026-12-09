package app.sakina.reader.storage;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import java.util.ArrayList;
import java.util.List;

public class RecitationTimingsDb {
    public static final String COLUMN_AYA = "ayah";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TIME = "time";
    private static final String DB_TABLE = "timings";
    private static final int DB_VERSION = 1;
    private String DB_NAME;
    private String DB_PATH;
    private final Context ctx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;

    public RecitationTimingsDb(Context context) {
        this.ctx = context;
    }

    public void open(String str) {
        this.DB_PATH = str;
        this.mDBHelper = new DBHelper(this.ctx, this.DB_PATH, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public List<Integer> getTimingArray(int i) {
        Cursor oneSura = getOneSura(i);
        ArrayList arrayList = new ArrayList();
        if (oneSura != null) {
            oneSura.moveToFirst();
            do {
                arrayList.add(Integer.valueOf(oneSura.getInt(0)));
            } while (oneSura.moveToNext());
            oneSura.close();
        }
        return arrayList;
    }

    public Cursor getOneSura(int i) {
        try {
            return this.mDB.query(DB_TABLE, new String[]{COLUMN_TIME}, "sura =" + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    private class DBHelper extends SQLiteOpenHelper {
        private void download_DB() {
        }

        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            download_DB();
            AppLog.d(BookmarksDb.LOG_TAG, "База СОЗДАНИЕ");
        }

        @Override
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            AppLog.d(BookmarksDb.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
