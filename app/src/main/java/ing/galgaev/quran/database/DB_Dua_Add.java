package ing.galgaev.quran.database;

import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ModelDua;

/* loaded from: classes.dex */
public class DB_Dua_Add extends SQLiteOpenHelper {
    public static final String DATABASE_NAME = "user_dua";
    public static final int DATABASE_VERSION = 1;
    public static final String DUA_COL_ARABIC = "arabic";
    public static final String DUA_COL_COLOR = "color";
    public static final String DUA_COL_COMMENT = "comment";
    public static final String DUA_COL_DATE = "date";
    public static final String DUA_COL_PERVOD = "translit";
    public static final String DUA_COL_STATUS = "dua_status";
    public static final String DUA_COL_TITLE = "title";
    public static final String DUA_COL_TRANSLITERATION = "transliteration";
    public static final String DUA_TABLE = "dua_table";
    public static final String DUA_TIME_STAMP_COLUMN = "dua_time_stamp";
    public static final String SELECTION_LIKE_TITLE = "title LIKE ?";
    public static final String SELECTION_STATUS = "dua_status = ?";
    public static final String SELECTION_TIME_STAMP = "dua_time_stamp = ?";
    private static final String TASKS_TABLE_CREATE_SCRIPT = "CREATE TABLE dua_table (_id INTEGER PRIMARY KEY AUTOINCREMENT, title TEXT NOT NULL, translit TEXT NOT NULL, arabic TEXT NOT NULL, transliteration TEXT NOT NULL, comment TEXT NOT NULL, date LONG, color INTEGER, dua_status INTEGER, dua_time_stamp LONG);";
    private DB_DuaAdd_QueryManager queryManager;
    private DB_DuaAdd_UpdateManager updateManager;

    public DB_Dua_Add(Context context) {
        super(context, DATABASE_NAME, (SQLiteDatabase.CursorFactory) null, 1);
        this.queryManager = new DB_DuaAdd_QueryManager(getReadableDatabase());
        this.updateManager = new DB_DuaAdd_UpdateManager(getWritableDatabase());
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        sQLiteDatabase.execSQL(TASKS_TABLE_CREATE_SCRIPT);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        sQLiteDatabase.execSQL("DROP TABLE dua_table");
        onCreate(sQLiteDatabase);
    }

    public void saveDua(ModelDua modelDua) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("title", modelDua.getTitle());
        contentValues.put(DUA_COL_ARABIC, modelDua.getArabic());
        contentValues.put(DUA_COL_PERVOD, modelDua.getPerevod());
        contentValues.put(DUA_COL_TRANSLITERATION, modelDua.getTransliteration());
        contentValues.put("comment", modelDua.getComment());
        contentValues.put(DUA_COL_DATE, Long.valueOf(modelDua.getDate()));
        contentValues.put("color", Integer.valueOf(modelDua.getPriority()));
        contentValues.put(DUA_COL_STATUS, Integer.valueOf(modelDua.getStatus()));
        contentValues.put(DUA_TIME_STAMP_COLUMN, Long.valueOf(modelDua.getTimeStamp()));
        Log.d(Log.MY_LOGS, " - TimeStamp()" + modelDua.getTimeStamp());
        long insert = getWritableDatabase().insert(DUA_TABLE, null, contentValues);
        Log.d(Log.MY_LOGS, insert + " - Новое ДУА" + insert);
    }

    public DB_DuaAdd_QueryManager query() {
        return this.queryManager;
    }

    public DB_DuaAdd_UpdateManager update() {
        return this.updateManager;
    }

    public void removeDua(long j) {
        getWritableDatabase().delete(DUA_TABLE, SELECTION_TIME_STAMP, new String[]{Long.toString(j)});
    }
}
