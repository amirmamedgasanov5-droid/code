package ing.galgaev.quran.database;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.graphics.RectF;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import java.io.IOException;

/* loaded from: classes.dex */
public class DB_RectForWarshMushaf {
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_BOTTOM = "bottom";
    public static final String COLUMN_LEFT = "left";
    public static final String COLUMN_PAGE = "page";
    public static final String COLUMN_RIGHT = "right";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_TOP = "top";
    private static final String DB_NAME = "rectMushaf6.db";
    private static final String DB_PATH = "/data/data/ing.galgaev.quran/databases/";
    private static final String DB_TABLE = "rect";
    private static final int DB_VERSION = 1;
    private final DB_FileHelper db_fileCop;
    private String db_path;
    private String db_path_and_base;
    private Context mCtx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;

    public DB_RectForWarshMushaf(Context context) {
        this.mCtx = context;
        this.db_fileCop = new DB_FileHelper(context);
        this.db_path_and_base = context.getDatabasePath(DB_NAME).toString();
        this.db_path = this.db_path_and_base.replace(DB_NAME, "");
        checkAndOpen();
    }

    private void test() {
        this.mDBHelper = new DBHelper(this.mCtx, DB_NAME, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
        this.db_path_and_base = this.mDB.getPath();
        Log.d(DB_GBookmarks.LOG_TAG, "База адрес constructure " + this.db_path_and_base);
        this.mDB.close();
    }

    private void open() {
        Log.d(DB_GBookmarks.LOG_TAG, "База адрес " + this.db_path_and_base);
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
            Log.d(DB_GBookmarks.LOG_TAG, "БАЗА СУЩЕСТВУЕТ - " + this.db_path_and_base);
            open();
            return;
        }
        this.mDBHelper = new DBHelper(this.mCtx, this.db_path_and_base, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
        try {
            this.mDB.close();
            Log.d(DB_GBookmarks.LOG_TAG, "КОПИРУЮ БАЗУ - " + this.db_path_and_base);
            this.db_fileCop.copyDataBase(DB_NAME, this.db_path, null);
        } catch (IOException unused) {
            throw new Error("Error copying database");
        }
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onOpen(SQLiteDatabase sQLiteDatabase) {
            super.onOpen(sQLiteDatabase);
            sQLiteDatabase.disableWriteAheadLogging();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public synchronized void close() {
            if (DB_RectForWarshMushaf.this.mDB != null) {
                DB_RectForWarshMushaf.this.mDB.close();
            }
            super.close();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
