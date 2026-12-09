package app.sakina.reader.storage;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import java.io.IOException;

public class PageLayoutDb {
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_ID = "_id";
    public static final String COLUMN_IMG = "img";
    public static final String COLUMN_SAFHA = "safha";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TXT = "txt";
    public static final String COLUMN_X = "x";
    public static final String COLUMN_Y = "y";
    private static final String DB_CREATE = "create table amaken_hafs(_id integer primary key autoincrement, img integer, txt text);";
    private static final String DB_NAME = "vay.ayt";
    private static final String DB_PATH = "/data/data/app.sakina.reader/databases/";
    private static final String DB_TABLE = "amaken_hafs";
    private static final int DB_VERSION = 1;
    private final DbFileHelper db_fileCop;
    private String db_path;
    private String db_path_and_base;
    private Context mCtx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;

    public PageLayoutDb(Context context) {
        this.mCtx = context;
        this.db_fileCop = new DbFileHelper(context);
        this.db_path_and_base = context.getDatabasePath(DB_NAME).toString();
        this.db_path = this.db_path_and_base.replace(DB_NAME, "");
        checkAndOpen();
    }

    private void test() {
        this.mDBHelper = new DBHelper(this.mCtx, DB_NAME, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
        this.db_path_and_base = this.mDB.getPath();
        AppLog.d(BookmarksDb.LOG_TAG, "База адрес constructure " + this.db_path_and_base);
        this.mDB.close();
    }

    private void open() {
        AppLog.d(BookmarksDb.LOG_TAG, "База адрес " + this.db_path_and_base);
        this.mDBHelper = new DBHelper(this.mCtx, this.db_path_and_base, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public Cursor getAllData() {
        return this.mDB.query(DB_TABLE, null, null, null, null, null, null);
    }

    public Cursor getAllSura(int i) {
        try {
            return this.mDB.query(DB_TABLE, new String[]{"sura", "aya", COLUMN_SAFHA}, "sura =" + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getAyahPage(int i, int i2) {
        try {
            return this.mDB.query(DB_TABLE, new String[]{COLUMN_SAFHA}, "sura = " + i + " AND aya = " + i2, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public void checkAndOpen() {
        if (this.db_fileCop.checkDataBase(this.db_path_and_base)) {
            AppLog.d(BookmarksDb.LOG_TAG, "БАЗА СУЩЕСТВУЕТ - " + this.db_path_and_base);
            open();
            return;
        }
        this.mDBHelper = new DBHelper(this.mCtx, this.db_path_and_base, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
        try {
            this.mDB.close();
            AppLog.d(BookmarksDb.LOG_TAG, "КОПИРУЮ БАЗУ - " + this.db_path_and_base);
            this.db_fileCop.copyDataBase(DB_NAME, this.db_path, null);
        } catch (IOException unused) {
            throw new Error("Error copying database");
        }
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            AppLog.d(BookmarksDb.LOG_TAG, "База СОЗДАНИЕ");
        }

        @Override
        public void onOpen(SQLiteDatabase sQLiteDatabase) {
            super.onOpen(sQLiteDatabase);
            sQLiteDatabase.disableWriteAheadLogging();
        }

        @Override
        public synchronized void close() {
            if (PageLayoutDb.this.mDB != null) {
                PageLayoutDb.this.mDB.close();
            }
            super.close();
        }

        @Override
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            AppLog.d(BookmarksDb.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
