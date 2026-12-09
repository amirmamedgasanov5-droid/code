package ing.galgaev.quran.database;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.ArabicNormalizer;
import ing.galgaev.quran.common.Log;
import java.io.IOException;

/* loaded from: classes.dex */
public class DB_Doshlorg {
    public static final String COLUMN_ID = "id";
    public static final String COLUMN_LETTERS = "letters";
    public static final String COLUMN_LONG_WORDS = "long_words";
    public static final String COLUMN_MEANING = "meaning";
    public static final String COLUMN_OTHER = "other";
    public static final String COLUMN_PLURAL_LETTERS = "plural_letters";
    public static final String COLUMN_ROOT = "root";
    public static final String COLUMN_SHORT_MEAN = "short_meaning";
    public static final String COLUMN_SHORT_WORDS = "short_words";
    public static final String COLUMN_WORD = "word";
    private static final String DB_NAME = "dosherse.ha";
    private static final String DB_TABLE = "words";
    private static final int DB_VERSION = 1;
    private final Context ctx;
    DB_FileHelper db_fileCop;
    private String db_path;
    private String db_path_and_base;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    ArabicNormalizer cutAR = new ArabicNormalizer();
    String[] columns = {"word", COLUMN_LETTERS, COLUMN_MEANING};
    StringBuilder allForOneWord = new StringBuilder();

    public DB_Doshlorg(Context context) {
        this.ctx = context;
        this.db_fileCop = new DB_FileHelper(context);
        this.db_path_and_base = context.getDatabasePath(DB_NAME).toString();
        this.db_path = context.getDatabasePath(DB_NAME).getPath();
    }

    private void open() {
        Log.d(DB_GBookmarks.LOG_TAG, "База Словарь адрес " + this.db_path);
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 1);
        this.mDB = this.mDBHelper.getReadableDatabase();
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public synchronized String getWordDicTrans(String str, String str2) {
        Cursor allVariant;
        this.allForOneWord.delete(0, Integer.MAX_VALUE);
        if (str2.equals("root")) {
            allVariant = getRoot(str);
        } else if (str2.equals(COLUMN_LETTERS) && str != null) {
            allVariant = getLetter(str);
        } else {
            allVariant = getAllVariant(str);
        }
        Log.d(DB_GBookmarks.LOG_TAG, "--→ dbase" + str);
        if (allVariant != null && allVariant.getCount() >= 1) {
            allVariant.moveToFirst();
            do {
                StringBuilder sb = this.allForOneWord;
                sb.append("<font color=\"#ade6ac\"><big>");
                sb.append(allVariant.getString(0));
                sb.append("</big></font><br>");
                sb.append(allVariant.getString(2));
                sb.append("<br>");
            } while (allVariant.moveToNext());
            allVariant.close();
        }
        return this.allForOneWord.toString();
    }

    public Cursor getRoot(String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Ищем  getRoot  " + str);
        try {
            return this.mDB.query(DB_TABLE, this.columns, "word = '" + str + "' OR root= '" + str + "' OR " + COLUMN_LETTERS + " = '" + this.cutAR.normalize(str) + "' OR " + COLUMN_LETTERS + " = '" + str + "'", null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getLetter(String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Ищем  getLetter  " + str);
        String str2 = "word = '" + str + "' OR " + COLUMN_LETTERS + " = '" + str + "' OR root = '" + str + "'";
        try {
            Log.d(DB_GBookmarks.LOG_TAG, "Ищем COLUMN_LETTERS " + str);
            return this.mDB.query(DB_TABLE, this.columns, str2, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getAllVariant(String str) {
        try {
            Log.d(DB_GBookmarks.LOG_TAG, "getAllVariant COLUMN_ROOT" + str);
            String str2 = "root= '" + str + "'";
            String str3 = "root= '" + this.cutAR.normalize(str) + "'";
            String str4 = "letters= '" + this.cutAR.normalize(str) + "'";
            String str5 = "word= '" + str + "'";
            String str6 = "word= '" + this.cutAR.normalize(str) + "'";
            return this.mDB.query(DB_TABLE, this.columns, str2 + " OR " + str3 + " OR " + str4 + " OR " + str5 + " OR " + str6, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneAyaRaw(String str) {
        try {
            return this.mDB.rawQuery("SELECT * FROM words WHERE letters = '" + str + "'", null);
        } catch (Exception unused) {
            return null;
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
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }

    public void checkAndOpen() {
        Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ БАЗУ  DOSH");
        if (this.db_fileCop.checkDataBase(this.db_path_and_base)) {
            open();
            return;
        }
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 1);
        try {
            this.mDB = this.mDBHelper.getReadableDatabase();
            try {
                this.mDB.close();
                this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, null);
            } catch (IOException unused) {
                throw new Error("Error copying database");
            }
        } catch (Throwable th) {
            try {
                this.mDB.close();
                this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, null);
                throw th;
            } catch (IOException unused2) {
                throw new Error("Error copying database");
            }
        }
    }
}
