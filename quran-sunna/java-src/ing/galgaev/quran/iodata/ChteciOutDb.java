package ing.galgaev.quran.iodata;

import android.content.ContentValues;
import android.content.Context;
import android.content.res.Resources;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class ChteciOutDb {
    static final String ARRAY = "array";
    private static final String BASE_TABLE_NAME = "kalyama";
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_AYA_AND = " AND aya = ";
    public static final String COLUMN_ID = "_id";
    public static final String COLUMN_KALAMA = "kalyama";
    public static final String COLUMN_KALAMA_AND = " AND kalyama = ";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_SURA_RAVNO = "sura = ";
    public static final String COLUMN_TIME = "val";
    private static final String DB_NAME = "dosh.ha";
    private static final String DB_PATH = "/data/data/ing.galgaev.quran/databases/";
    private static final int DB_VERSION = 1;
    private static final String KEY_AYA = "ayah";
    private static final String KEY_SURA = "surah";
    static final String PACKAGE = "ing.galgaev.quran";
    static final String RES_WORDS = "s";
    public static final String TAG_ID = "tag_id";
    static final String UNDERSCORE = "_";
    Context ctx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    public static final String[] TABLES_CHTECI = {"C1", "C2", "C3", "C4", "C5", "C6", "C7", "C8", "C9", "C10", "C11", "C12"};
    public static final String[] FILES_CHTECI = {"Husary_Muallim_128kbps", "Mohammad_al_Tablaway_128kbps", "Abu_Bakr_Ash-Shaatree_128kbps", AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL, "Abdul_Basit_Mujawwad_128kbps", "Abdul_Basit_Murattal_64kbps", "Hani_Rifai_192kbps", "Abdurrahmaan_As-Sudais_192kbps", "Husary_64kbps", "Minshawy_Mujawwad_192kbps", "Minshawy_Murattal_128kbps", "Saood_ash-Shuraym_128kbps"};
    private String chtec = FILES_CHTECI[3];
    StringBuilder selection = new StringBuilder();
    String[] columns = {"_id"};

    public ChteciOutDb(Context context) {
        this.ctx = context;
        start();
    }

    private void start() {
        File file = new File("/data/data/ing.galgaev.quran/databases/dosh.ha");
        if (file.exists()) {
            file.delete();
            Log.d(DB_GBookmarks.LOG_TAG, "Удалил пред. базу");
        }
        openDB();
        zapolnitChtec();
    }

    private void zapolnitChtec() {
        for (int i = 0; i < FILES_CHTECI.length; i++) {
            try {
                this.chtec = FILES_CHTECI[i];
                JSONArray sortingJson = sortingJson(loadJSONFromAsset());
                for (int i2 = 0; i2 < sortingJson.length(); i2++) {
                    JSONObject jSONObject = sortingJson.getJSONObject(i2);
                    Log.d(DB_GBookmarks.LOG_TAG, "Создаю ... " + this.chtec + jSONObject.getInt("surah") + "_" + jSONObject.getInt("ayah"));
                    try {
                        JSONArray jSONArray = jSONObject.getJSONArray("segments");
                        int i3 = 0;
                        while (i3 < jSONArray.length()) {
                            JSONArray jSONArray2 = jSONArray.getJSONArray(i3);
                            ContentValues contentValues = new ContentValues();
                            i3++;
                            contentValues.put("tag_id", Integer.valueOf(getBookmarkID(jSONObject.getInt("surah"), jSONObject.getInt("ayah"), i3)));
                            contentValues.put("val", Integer.valueOf(jSONArray2.getInt(2)));
                            this.mDB.insert(TABLES_CHTECI[i], null, contentValues);
                        }
                    } catch (JSONException unused) {
                    }
                }
            } catch (JSONException e) {
                e.printStackTrace();
            }
        }
        this.mDB.setTransactionSuccessful();
        this.mDB.endTransaction();
        try {
            copyDataBase();
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    public int getBookmarkID(int i, int i2, int i3) {
        this.selection.delete(0, Integer.MAX_VALUE);
        StringBuilder sb = this.selection;
        sb.append("sura = ");
        sb.append(i);
        sb.append(" AND aya = ");
        sb.append(i2);
        sb.append(" AND kalyama = ");
        sb.append(i3);
        Cursor cursor = null;
        try {
            cursor = this.mDB.query("kalyama", this.columns, this.selection.toString(), null, null, null, null);
            int i4 = (cursor == null || !cursor.moveToFirst()) ? -1 : cursor.getInt(0);
            if (i4 == -1) {
                Log.d(DB_GBookmarks.LOG_TAG, "запрос ошибка!!! " + this.selection.toString());
            }
            return i4;
        } finally {
            if (cursor != null) {
                cursor.close();
            }
        }
    }

    public String loadJSONFromAsset() {
        try {
            InputStream open = this.ctx.getAssets().open(this.chtec + ".json");
            byte[] bArr = new byte[open.available()];
            open.read(bArr);
            open.close();
            return new String(bArr, "UTF-8");
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    private JSONArray sortingJson(String str) {
        JSONArray jSONArray = new JSONArray();
        ArrayList arrayList = new ArrayList();
        try {
            JSONArray jSONArray2 = new JSONArray(str);
            for (int i = 0; i < jSONArray2.length(); i++) {
                arrayList.add(jSONArray2.getJSONObject(i));
            }
            Collections.sort(arrayList, new Comparator<JSONObject>() { // from class: ing.galgaev.quran.iodata.ChteciOutDb.1
                @Override // java.util.Comparator
                public int compare(JSONObject jSONObject, JSONObject jSONObject2) {
                    int i2;
                    try {
                        int compareTo = Integer.valueOf(((Integer) jSONObject.get("surah")).intValue()).compareTo(Integer.valueOf(((Integer) jSONObject2.get("surah")).intValue()));
                        if (compareTo != 0) {
                            return compareTo;
                        }
                        try {
                            return Integer.valueOf(((Integer) jSONObject.get("ayah")).intValue()).compareTo(Integer.valueOf(((Integer) jSONObject2.get("ayah")).intValue()));
                        } catch (JSONException unused) {
                            i2 = compareTo;
                            Log.d(DB_GBookmarks.LOG_TAG, "ошибка fff");
                            return i2;
                        }
                    } catch (JSONException unused2) {
                        i2 = 0;
                    }
                }
            });
            for (int i2 = 0; i2 < jSONArray2.length(); i2++) {
                jSONArray.put(arrayList.get(i2));
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        return jSONArray;
    }

    private void copyDataBase() throws IOException {
        FileInputStream fileInputStream = new FileInputStream("/data/data/ing.galgaev.quran/databases/dosh.ha");
        FileOutputStream fileOutputStream = new FileOutputStream(VaiFolder.getPath_vaiQuran(this.ctx) + "dosh.ha");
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
        Log.d(DB_GBookmarks.LOG_TAG, "База адрес /data/data/ing.galgaev.quran/databases/dosh.ha");
        this.mDBHelper = new DBHelper(this.ctx, "/data/data/ing.galgaev.quran/databases/dosh.ha", null, 1);
        this.mDB = this.mDBHelper.getWritableDatabase();
        this.mDB.beginTransaction();
        this.mDB.setLockingEnabled(false);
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
            sQLiteDatabase.execSQL("CREATE TABLE kalyama (_id INTEGER PRIMARY KEY AUTOINCREMENT, sura INTEGER NOT NULL, aya INTEGER NOT NULL, kalyama INTEGER NOT NULL);");
            int[] intArray = ChteciOutDb.this.ctx.getResources().getIntArray(R.array.kol_ayatov);
            for (int i = 0; i < 114; i++) {
                int i2 = intArray[i];
                int i3 = 0;
                while (i3 < i2) {
                    Resources resources = ChteciOutDb.this.ctx.getResources();
                    StringBuilder sb = new StringBuilder();
                    sb.append("s");
                    int i4 = i + 1;
                    sb.append(i4);
                    sb.append("_");
                    i3++;
                    sb.append(i3);
                    String[] stringArray = ChteciOutDb.this.ctx.getResources().getStringArray(resources.getIdentifier(sb.toString(), "array", "ing.galgaev.quran"));
                    int i5 = 0;
                    while (i5 < stringArray.length) {
                        ContentValues contentValues = new ContentValues();
                        contentValues.put("sura", Integer.valueOf(i4));
                        contentValues.put("aya", Integer.valueOf(i3));
                        i5++;
                        contentValues.put("kalyama", Integer.valueOf(i5));
                        sQLiteDatabase.insert("kalyama", null, contentValues);
                    }
                }
            }
            Log.d(DB_GBookmarks.LOG_TAG, "База Таблицы Для таймингов Чтецов");
            for (int i6 = 0; i6 < ChteciOutDb.TABLES_CHTECI.length; i6++) {
                sQLiteDatabase.execSQL("CREATE TABLE " + ChteciOutDb.TABLES_CHTECI[i6] + " (tag_id INTEGER NOT NULL, val INTEGER NOT NULL);");
            }
            sQLiteDatabase.execSQL("CREATE TABLE doshovla (tag_id INTEGER NOT NULL, ovla TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE doshoz (tag_id INTEGER NOT NULL, dosha TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE doshang (tag_id INTEGER NOT NULL, angler TEXT);");
            sQLiteDatabase.execSQL("CREATE TABLE doshgaski (tag_id INTEGER NOT NULL, g1askhe TEXT);");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public synchronized void close() {
            if (ChteciOutDb.this.mDB != null) {
                ChteciOutDb.this.mDB.close();
            }
            super.close();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
