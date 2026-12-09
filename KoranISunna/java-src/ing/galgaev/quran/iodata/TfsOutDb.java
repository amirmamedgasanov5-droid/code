package ing.galgaev.quran.iodata;

import android.content.ContentValues;
import android.content.Context;
import android.content.res.Resources;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/* loaded from: classes.dex */
public class TfsOutDb {
    static final String ARRAY = "array";
    private static final String BASE_TABLE_NAME = "tafsir";
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_ID = "_id";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TEXT = "text";
    private static final String DB_NAME = "tafkasir.db";
    private static final String DB_PATH = "/data/data/ing.galgaev.quran/databases/";
    private static final int DB_VERSION = 1;
    static final String PACKAGE = "ing.galgaev.quran";
    static final String RES_TEXT = "tafkasir_ru";
    static final String UNDERSCORE = "_";
    Context ctx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;

    public TfsOutDb(Context context) {
        this.ctx = context;
        start();
    }

    private void start() {
        new File("/data/data/ing.galgaev.quran/databases/tafkasir.db");
        openDB();
    }

    private void copyDataBase() throws IOException {
        Log.d(DB_GBookmarks.LOG_TAG, "База copyDataBase /data/data/ing.galgaev.quran/databases/tafkasir.db");
        FileInputStream fileInputStream = new FileInputStream("/data/data/ing.galgaev.quran/databases/tafkasir.db");
        FileOutputStream fileOutputStream = new FileOutputStream(VaiFolder.getPath_vaiQuran(this.ctx) + DB_NAME);
        byte[] bArr = new byte[1024];
        while (true) {
            int read = fileInputStream.read(bArr);
            if (read > 0) {
                fileOutputStream.write(bArr, 0, read);
            } else {
                fileOutputStream.flush();
                fileOutputStream.close();
                fileInputStream.close();
                return;
            }
        }
    }

    public void openDB() {
        Log.d(DB_GBookmarks.LOG_TAG, "База адрес /data/data/ing.galgaev.quran/databases/tafkasir.db");
        this.mDBHelper = new DBHelper(this.ctx, "/data/data/ing.galgaev.quran/databases/tafkasir.db", null, 1);
        this.mDB = this.mDBHelper.getWritableDatabase();
        try {
            copyDataBase();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ");
            sQLiteDatabase.execSQL("CREATE TABLE tafsir (_id INTEGER PRIMARY KEY AUTOINCREMENT, sura INTEGER NOT NULL, aya INTEGER NOT NULL, text TEXT);");
            int[] intArray = TfsOutDb.this.ctx.getResources().getIntArray(R.array.kol_ayatov);
            int i = 0;
            while (i < 114) {
                Resources resources = TfsOutDb.this.ctx.getResources();
                StringBuilder sb = new StringBuilder();
                sb.append(TfsOutDb.RES_TEXT);
                int i2 = i + 1;
                sb.append(i2);
                String[] stringArray = TfsOutDb.this.ctx.getResources().getStringArray(resources.getIdentifier(sb.toString(), "array", "ing.galgaev.quran"));
                int i3 = 0;
                while (i3 < intArray[i]) {
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("sura", Integer.valueOf(i2));
                    int i4 = i3 + 1;
                    contentValues.put("aya", Integer.valueOf(i4));
                    contentValues.put("text", stringArray[i3]);
                    sQLiteDatabase.insert(TfsOutDb.BASE_TABLE_NAME, null, contentValues);
                    i3 = i4;
                }
                i = i2;
            }
            Log.d(DB_GBookmarks.LOG_TAG, "База Таблицы Для таймингов Чтецов");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public synchronized void close() {
            if (TfsOutDb.this.mDB != null) {
                TfsOutDb.this.mDB.close();
            }
            super.close();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
