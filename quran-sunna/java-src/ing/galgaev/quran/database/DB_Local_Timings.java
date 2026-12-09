package ing.galgaev.quran.database;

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
import ing.galgaev.quran.intrface.UnzipSteps;
import java.io.BufferedReader;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* loaded from: classes.dex */
public class DB_Local_Timings {
    public static final String COLUMN_AYA = "aya";
    public static final String COLUMN_AYA_AND = " AND aya = ";
    public static final String COLUMN_ENG = "angler";
    public static final String COLUMN_ID = "_id";
    public static final String COLUMN_KALAMA = "kalyama";
    public static final String COLUMN_KALAMA_AND = " AND kalyama = ";
    public static final String COLUMN_OAZ = "dosha";
    public static final String COLUMN_OVLA = "ovla";
    public static final String COLUMN_RU = "g1askhe";
    public static final String COLUMN_SURA = "sura";
    public static final String COLUMN_SURA_RAVNO = "sura = ";
    public static final String COLUMN_TIME = "val";
    public static final String DB_NAME = "dosh.ha";
    public static final String DB_TABLE = "kalyama";
    public static final String DB_TABLE_DOSH_OAZ = "doshoz";
    public static final String DB_TABLE_DOSH_OVLA = "doshovla";
    public static final String DB_TABLE_ENG = "doshang";
    public static final String DB_TABLE_RU = "doshgaski";
    private static final int DB_VERSION = 2;
    public static final String TAG_ID = "tag_id";
    static final String UNDERSCORE = "_";
    private final Context ctx;
    private final DB_FileHelper db_fileCop;
    private final String db_path;
    private final String db_path_and_base;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    static final String[] CHTECI_WORDS_DB = {"C5", "C6", "C6", "C8", "C8", "C3", "C3", "C4", "C4", "C7", "C7", "C9", "C9", "C1", "C10", "C10", "C11", "C2", "C2", "C12", "C12"};
    static Map<Integer, String> chtec_time_in_db = new HashMap();
    StringBuilder stringMapKey = new StringBuilder();
    StringBuilder selection = new StringBuilder();
    String[] columns = {"_id"};

    static {
        for (int i = 0; i < AudioDlg_Activity.CHTECI_WORDS_INDX.length; i++) {
            chtec_time_in_db.put(Integer.valueOf(AudioDlg_Activity.CHTECI_WORDS_INDX[i]), CHTECI_WORDS_DB[i]);
        }
    }

    public DB_Local_Timings(Context context) {
        this.ctx = context;
        this.db_fileCop = new DB_FileHelper(context);
        this.db_path_and_base = context.getDatabasePath(DB_NAME).toString();
        this.db_path = context.getDatabasePath(DB_NAME).getPath();
    }

    public void open() {
        Log.d(DB_GBookmarks.LOG_TAG, "Открыть База адрес " + this.db_path_and_base);
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 2);
        this.mDB = this.mDBHelper.getReadableDatabase();
    }

    public void update() {
        Log.d(DB_GBookmarks.LOG_TAG, "Модификация База адрес " + this.db_path_and_base);
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 2);
        this.mDB = this.mDBHelper.getWritableDatabase();
        this.mDB.beginTransaction();
        this.mDB.setLockingEnabled(false);
    }

    public void addDataInNewTable() {
        update();
        Resources resources = this.ctx.getResources();
        int[] intArray = resources.getIntArray(R.array.kol_ayatov);
        for (int i = 0; i < 114; i++) {
            int i2 = intArray[i];
            int i3 = 0;
            while (i3 < i2) {
                StringBuilder sb = new StringBuilder();
                sb.append("S_WordsTrans");
                int i4 = i + 1;
                sb.append(i4);
                sb.append("_");
                i3++;
                sb.append(i3);
                String[] stringArray = resources.getStringArray(resources.getIdentifier(sb.toString(), "array", "ing.galgaev.quran"));
                Log.d(DB_GBookmarks.LOG_TAG, String.format("Cура %d,  Аят %d,  Слово %d, Время %s ", Integer.valueOf(i4), Integer.valueOf(i3), 1, stringArray[0]));
                int i5 = 0;
                while (i5 < stringArray.length) {
                    ContentValues contentValues = new ContentValues();
                    int i6 = i5 + 1;
                    contentValues.put("tag_id", Integer.valueOf(getBookmarkID(i4, i3, i6)));
                    contentValues.put(COLUMN_RU, stringArray[i5]);
                    this.mDB.insert(DB_TABLE_RU, null, contentValues);
                    i5 = i6;
                }
            }
        }
        endWrite();
        try {
            copyDB_AfterUpdate();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void updateFromCSV_DataInWordsTable() {
        update();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(this.ctx.getAssets().open("quran_words_ru.csv")));
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                int indexOf = readLine.indexOf(",");
                String substring = readLine.substring(indexOf + 1);
                String[] split = readLine.substring(0, indexOf).split(":");
                ContentValues contentValues = new ContentValues();
                contentValues.put(COLUMN_RU, substring);
                this.selection.delete(0, Integer.MAX_VALUE);
                StringBuilder sb = this.selection;
                sb.append("sura = ");
                sb.append(split[0]);
                sb.append(" AND aya = ");
                sb.append(split[1]);
                sb.append(" AND kalyama = ");
                sb.append(split[2]);
                int i = -1;
                Cursor cursor = null;
                try {
                    Cursor query = this.mDB.query("kalyama", this.columns, this.selection.toString(), null, null, null, null);
                    if (query != null) {
                        try {
                            if (query.moveToFirst()) {
                                i = query.getInt(0);
                            }
                        } catch (Throwable th) {
                            th = th;
                            cursor = query;
                            if (cursor != null) {
                                cursor.close();
                            }
                            throw th;
                        }
                    }
                    if (query != null) {
                        query.close();
                    }
                    Log.d(DB_GBookmarks.LOG_TAG, "-!!!- id row  = " + i);
                    this.mDB.update(DB_TABLE_RU, contentValues, "tag_id = " + i, null);
                } catch (Throwable th2) {
                    th = th2;
                }
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        endWrite();
        try {
            copyDB_AfterUpdate();
        } catch (IOException e2) {
            e2.printStackTrace();
        }
    }

    public void updateFromDB_DataInWordsTable() {
        Cursor cursor;
        update();
        Cursor dB_StructureAcademyApp = new DB_Local_Text(this.ctx).setDB_StructureAcademyApp("quran_words_ing.db");
        if (dB_StructureAcademyApp.moveToFirst()) {
            int i = 0;
            do {
                i++;
                this.selection.delete(0, Integer.MAX_VALUE);
                StringBuilder sb = this.selection;
                sb.append("sura = ");
                sb.append(dB_StructureAcademyApp.getInt(0));
                sb.append(" AND aya = ");
                sb.append(dB_StructureAcademyApp.getInt(1));
                sb.append(" AND kalyama = ");
                sb.append(dB_StructureAcademyApp.getInt(2));
                int i2 = -1;
                try {
                    cursor = this.mDB.query("kalyama", this.columns, this.selection.toString(), null, null, null, null);
                    if (cursor != null) {
                        try {
                            if (cursor.moveToFirst()) {
                                i2 = cursor.getInt(0);
                            }
                        } catch (Throwable th) {
                            th = th;
                            if (cursor != null) {
                                cursor.close();
                            }
                            throw th;
                        }
                    }
                    ContentValues contentValues = new ContentValues();
                    contentValues.put("tag_id", Integer.valueOf(i2));
                    contentValues.put(COLUMN_ENG, dB_StructureAcademyApp.getString(3));
                    this.mDB.insert(DB_TABLE_ENG, null, contentValues);
                    if (cursor != null) {
                        cursor.close();
                    }
                    if (i > 1000) {
                        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- save text  = " + dB_StructureAcademyApp.getString(3));
                        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- id row  = " + i2);
                        i = 0;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    cursor = null;
                }
            } while (dB_StructureAcademyApp.moveToNext());
        }
        dB_StructureAcademyApp.close();
        endWrite();
        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- Запись Базы Окончена окончена ");
        try {
            copyDB_AfterUpdate();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void copyDB_AfterUpdate() throws IOException {
        FileInputStream fileInputStream = new FileInputStream(this.db_path_and_base);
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

    public long addRow(String str, ContentValues contentValues) {
        return this.mDB.insert(str, null, contentValues);
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public Cursor getAllData() {
        return this.mDB.query("kalyama", null, null, null, null, null, null);
    }

    public Map<String, Integer> getTimingArray(int i, int i2) {
        Cursor oneSuraTimes = getOneSuraTimes(i, i2);
        HashMap hashMap = new HashMap();
        if (oneSuraTimes != null && oneSuraTimes.getCount() >= 1) {
            oneSuraTimes.moveToFirst();
            do {
                this.stringMapKey.delete(0, 12);
                StringBuilder sb = this.stringMapKey;
                sb.append(oneSuraTimes.getInt(0));
                sb.append("_");
                sb.append(oneSuraTimes.getInt(1));
                sb.append("_");
                sb.append(oneSuraTimes.getInt(2));
                hashMap.put(this.stringMapKey.toString(), Integer.valueOf(oneSuraTimes.getInt(3)));
            } while (oneSuraTimes.moveToNext());
            oneSuraTimes.close();
        }
        return hashMap;
    }

    public Map<String, String> getDoshSuraArray(int i, String str, String str2) {
        Cursor oneSuraCursor = getOneSuraCursor(i, str, str2);
        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- Cursor  = " + oneSuraCursor);
        HashMap hashMap = new HashMap();
        if (oneSuraCursor != null && oneSuraCursor.getCount() >= 1) {
            oneSuraCursor.moveToFirst();
            do {
                this.stringMapKey.delete(0, Integer.MAX_VALUE);
                StringBuilder sb = this.stringMapKey;
                sb.append(oneSuraCursor.getInt(0));
                sb.append("_");
                sb.append(oneSuraCursor.getInt(1));
                sb.append("_");
                sb.append(oneSuraCursor.getInt(2));
                hashMap.put(this.stringMapKey.toString(), oneSuraCursor.getString(3));
            } while (oneSuraCursor.moveToNext());
            oneSuraCursor.close();
        }
        return hashMap;
    }

    public List<String> getDoshSuraAyaArray(int i, int i2, String str, String str2) {
        Cursor oneSuraAyaCursor = getOneSuraAyaCursor(i, i2, str, str2);
        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- Cursor  = " + oneSuraAyaCursor);
        ArrayList arrayList = new ArrayList();
        if (oneSuraAyaCursor != null && oneSuraAyaCursor.getCount() >= 1) {
            oneSuraAyaCursor.moveToFirst();
            Log.d(DB_GBookmarks.LOG_TAG, oneSuraAyaCursor.getInt(0) + "_" + oneSuraAyaCursor.getInt(1) + "_" + oneSuraAyaCursor.getInt(2) + " время = " + oneSuraAyaCursor.getInt(3));
            do {
                arrayList.add(oneSuraAyaCursor.getString(3));
            } while (oneSuraAyaCursor.moveToNext());
            oneSuraAyaCursor.close();
        }
        return arrayList;
    }

    public Cursor getOneSura(int i) {
        try {
            return this.mDB.query("kalyama", new String[]{"_id", "sura", "aya", "kalyama", "val"}, "_id = 1 AND sura = " + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneSuraTimes(int i, int i2) {
        try {
            String str = "sura = " + i;
            Log.d(DB_GBookmarks.LOG_TAG, i2 + " Чтец лежит в таблице " + chtec_time_in_db.get(Integer.valueOf(i2)));
            return this.mDB.query(chtec_time_in_db.get(Integer.valueOf(i2)) + " LEFT JOIN kalyama ON _id = tag_id", new String[]{"sura", "aya", "kalyama", "val"}, str, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneSuraCursor(int i, String str, String str2) {
        try {
            return this.mDB.query(str + " LEFT JOIN kalyama ON _id = tag_id", new String[]{"sura", "aya", "kalyama", str2}, "sura = " + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneSuraAyaCursor(int i, int i2, String str, String str2) {
        try {
            try {
                return this.mDB.query(str + " LEFT JOIN kalyama ON _id = tag_id", new String[]{"sura", "aya", "kalyama", str2}, "sura = " + i + " AND aya = " + i2, null, null, null, null);
            } catch (Exception unused) {
                return null;
            }
        } catch (Exception unused2) {
            return null;
        }
    }

    public void checkAndOpen() {
        checkAndOpen(null);
    }

    public void checkAndOpen(UnzipSteps unzipSteps) {
        if (this.db_fileCop.checkDataBase(this.db_path_and_base)) {
            open();
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ }{ A");
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 2);
        try {
            this.mDB = this.mDBHelper.getReadableDatabase();
            try {
                this.mDB.close();
                this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, unzipSteps);
            } catch (IOException e) {
                e.printStackTrace();
                throw new Error("Error copying database");
            }
        } catch (Throwable th) {
            try {
                this.mDB.close();
                this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, unzipSteps);
                throw th;
            } catch (IOException e2) {
                e2.printStackTrace();
                throw new Error("Error copying database");
            }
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

    public void endWrite() {
        this.mDB.setTransactionSuccessful();
        this.mDB.endTransaction();
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ - onCreate(SQLiteDatabase db)");
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public synchronized void close() {
            if (DB_Local_Timings.this.mDB != null) {
                DB_Local_Timings.this.mDB.close();
            }
            super.close();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "------------------------------База ОБНОВЛЕНИЕ");
            if (i == 1 && i2 == 2) {
                sQLiteDatabase.execSQL("CREATE TABLE doshgaski (tag_id INTEGER NOT NULL, g1askhe TEXT);");
                try {
                    DB_Local_Timings.this.copyDB_AfterUpdate();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
        }
    }
}
