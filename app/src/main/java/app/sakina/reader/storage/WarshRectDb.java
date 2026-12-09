package app.sakina.reader.storage;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.graphics.RectF;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import java.io.IOException;

public class WarshRectDb {
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_BOTTOM = "bottom";
    public static final String COLUMN_LEFT = "left";
    public static final String COLUMN_PAGE = "page";
    public static final String COLUMN_RIGHT = "right";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TOP = "top";
    private static final String DB_NAME = "rectMushaf6.db";
    private static final String DB_PATH = "/data/data/app.sakina.reader/databases/";
    private static final String DB_TABLE = "rect";
    private static final int DB_VERSION = 1;
    private final DbFileHelper db_fileCop;
    private String db_path;
    private String db_path_and_base;
    private Context mCtx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;

    public WarshRectDb(Context context) {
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

    public Cursor getAllRectForPage(int i) {
        try {
            return this.mDB.query(DB_TABLE, new String[]{"page", "sura", "aya", "left", "top", "right", "bottom"}, "page =" + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public void updateRect(RectF rectF, int i) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("left", Float.valueOf(rectF.left));
        contentValues.put("top", Float.valueOf(rectF.top));
        contentValues.put("right", Float.valueOf(rectF.right));
        contentValues.put("bottom", Float.valueOf(rectF.bottom));
        this.mDB.update(DB_TABLE, contentValues, "rowid = " + i, null);
    }

    public Cursor getRectForAyah(int i, int i2, int i3) {
        try {
            return this.mDB.query(DB_TABLE, new String[]{"rowid", "left", "top", "right", "bottom"}, "page = " + i + " AND sura = " + i2 + " AND aya = " + i3, null, null, null, null);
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
            if (WarshRectDb.this.mDB != null) {
                WarshRectDb.this.mDB.close();
            }
            super.close();
        }

        @Override
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            AppLog.d(BookmarksDb.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
