package ing.galgaev.quran.database;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.ArabicNormalizer;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.GramFromdb;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class DB_Corpus {
    public static final String COLUMN_AR1 = "ar1";
    public static final String COLUMN_AR2 = "ar2";
    public static final String COLUMN_AR3 = "ar3";
    public static final String COLUMN_AR4 = "ar4";
    public static final String COLUMN_AR5 = "ar5";
    public static final String COLUMN_AYAH = "ayah";
    public static final String COLUMN_COUNT = "count";
    public static final String COLUMN_ID = "id";
    public static final String COLUMN_LEMMA = "lemma";
    public static final String COLUMN_POS1 = "pos1";
    public static final String COLUMN_POS2 = "pos2";
    public static final String COLUMN_POS3 = "pos3";
    public static final String COLUMN_POS4 = "pos4";
    public static final String COLUMN_POS5 = "pos5";
    public static final String COLUMN_ROOT_AR = "root_ar";
    public static final String COLUMN_SURAH = "surah";
    public static final String COLUMN_VERB_TYPE = "verb_type";
    public static final String COLUMN_VERF_FORM = "verf_form";
    public static final String COLUMN_WORD = "word";
    private static final String DB_NAME = "corpus.ha";
    private static final String DB_PATH = "/data/data/ing.galgaev.quran/databases/";
    private static final String DB_TABLE_MAIN = "corpus";
    public static final String DB_TABLE_VERBS_FORMS = "verbs_with_six_forms";
    private static final int DB_VERSION = 9;
    public static final String VF_COLUMN_ACTIVE_PARTICIPLE = "active_participle";
    public static final String VF_COLUMN_IMPERATIVE = "imperative";
    public static final String VF_COLUMN_IMPERFECT = "imperfect";
    public static final String VF_COLUMN_PASSIVE_PARTICIPLE = "passive_participle";
    public static final String VF_COLUMN_PERFECT = "perfect";
    public static final String VF_COLUMN_ROOT = "root";
    public static final String VF_COLUMN_VERBAL_NOUN = "verbal_noun";
    public static final String VF_COLUMN_VERB_TYPE = "verb_type";
    private final Context ctx;
    private final DB_FileHelper db_fileCop;
    private final String db_path;
    private final String db_path_and_base;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    ArabicNormalizer cutAR = new ArabicNormalizer();
    StringBuilder allForOneWord = new StringBuilder();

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

    public DB_Corpus(Context context) {
        this.ctx = context;
        this.db_fileCop = new DB_FileHelper(context);
        this.db_path_and_base = context.getDatabasePath(DB_NAME).toString();
        this.db_path = this.db_path_and_base.replace(DB_NAME, "");
    }

    public void open() {
        Log.d(DB_GBookmarks.LOG_TAG, "База Словарь адрес " + this.db_path_and_base);
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 9);
        this.mDB = this.mDBHelper.getReadableDatabase();
    }

    public void close() {
        DBHelper dBHelper = this.mDBHelper;
        if (dBHelper != null) {
            dBHelper.close();
        }
    }

    public synchronized String getWord(int i, int i2, int i3) {
        this.allForOneWord.delete(0, Integer.MAX_VALUE);
        Cursor oneWord = getOneWord(i, i2, i3);
        oneWord.getInt(oneWord.getColumnIndex(COLUMN_COUNT));
        Log.d(DB_GBookmarks.LOG_TAG, "Cursor c =  " + oneWord);
        if (oneWord != null && oneWord.getCount() >= 1) {
            oneWord.moveToFirst();
            do {
                StringBuilder sb = this.allForOneWord;
                sb.append("<font color=\"#ade6ac\"><big>");
                sb.append(oneWord.getString(3));
                sb.append("</big></font><br>");
                sb.append(oneWord.getString(2));
                sb.append("<br>");
            } while (oneWord.moveToNext());
            oneWord.close();
        }
        return this.allForOneWord.toString();
    }

    public Cursor getOneSura(int i) {
        try {
            return this.mDB.query(DB_TABLE_MAIN, null, "surah = " + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneAya(int i, int i2) {
        try {
            return this.mDB.query(DB_TABLE_MAIN, null, "surah = " + i + " AND ayah = " + i2, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getOneWord(int i, int i2, int i3) {
        try {
            return this.mDB.query(DB_TABLE_MAIN, null, "surah = " + i + " AND ayah = " + i2 + " AND word = " + i3, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public List<GramFromdb> getGrammarAyaArray(int i, int i2) {
        Cursor oneAya = getOneAya(i, i2);
        Log.d(DB_GBookmarks.LOG_TAG, "-!!!- Cursor  = " + oneAya);
        ArrayList arrayList = new ArrayList();
        if (oneAya != null && oneAya.getCount() >= 1) {
            oneAya.moveToFirst();
            do {
                GramFromdb gramFromdb = new GramFromdb();
                int i3 = oneAya.getInt(oneAya.getColumnIndex(COLUMN_COUNT));
                gramFromdb.setCont(i3);
                setFilds(oneAya, gramFromdb, i3);
                gramFromdb.setnSura(oneAya.getInt(oneAya.getColumnIndex(COLUMN_SURAH)));
                gramFromdb.setnAya(oneAya.getInt(oneAya.getColumnIndex("ayah")));
                gramFromdb.setnWord(oneAya.getInt(oneAya.getColumnIndex("word")));
                gramFromdb.setRoot_ar(oneAya.getString(oneAya.getColumnIndex(COLUMN_ROOT_AR)));
                gramFromdb.setLemma(oneAya.getString(oneAya.getColumnIndex(COLUMN_LEMMA)));
                gramFromdb.setVerb_type(oneAya.getString(oneAya.getColumnIndex("verb_type")));
                gramFromdb.setVerf_form(oneAya.getString(oneAya.getColumnIndex(COLUMN_VERF_FORM)));
                arrayList.add(gramFromdb);
            } while (oneAya.moveToNext());
            oneAya.close();
        }
        return arrayList;
    }

    private void setFilds(Cursor cursor, GramFromdb gramFromdb, int i) {
        gramFromdb.setAr1(cursor.getString(cursor.getColumnIndex(COLUMN_AR1)));
        gramFromdb.setPos1(cursor.getString(cursor.getColumnIndex(COLUMN_POS1)));
        if (i != 2) {
            if (i != 3) {
                if (i != 4) {
                    if (i != 5) {
                        return;
                    }
                    gramFromdb.setAr5(cursor.getString(cursor.getColumnIndex(COLUMN_AR5)));
                    gramFromdb.setPos5(cursor.getString(cursor.getColumnIndex(COLUMN_POS5)));
                }
                gramFromdb.setAr4(cursor.getString(cursor.getColumnIndex(COLUMN_AR4)));
                gramFromdb.setPos4(cursor.getString(cursor.getColumnIndex(COLUMN_POS4)));
            }
            gramFromdb.setAr3(cursor.getString(cursor.getColumnIndex(COLUMN_AR3)));
            gramFromdb.setPos3(cursor.getString(cursor.getColumnIndex(COLUMN_POS3)));
        }
        gramFromdb.setAr2(cursor.getString(cursor.getColumnIndex(COLUMN_AR2)));
        gramFromdb.setPos2(cursor.getString(cursor.getColumnIndex(COLUMN_POS2)));
    }

    public void checkAndOpen() {
        Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ БАЗУ  DOSH");
        if (this.db_fileCop.checkDataBase(this.db_path_and_base)) {
            open();
            return;
        }
        this.mDBHelper = new DBHelper(this.ctx, this.db_path_and_base, null, 9);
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
