package ing.galgaev.quran.database;

import android.content.Context;
import android.database.Cursor;
import android.database.CursorIndexOutOfBoundsException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Handler;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.saview.VaiToast;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;

/* loaded from: classes.dex */
public class DB_Local_Text {
    public static final String COLUMN_AYA_INNER = "aya";
    public static final String COLUMN_AYA_QA = "c1ayah";
    public static final String COLUMN_PRIMARY_QA = "c3primary";
    public static final String COLUMN_SURA_INNER = "sura";
    public static final String COLUMN_SURA_QA = "c0sura";
    public static final String COLUMN_TEXT_INNER = "text";
    public static final String COLUMN_TEXT_QA = "c2text";
    public static final String DB_NAME_KASIR_RU = "tafkasir.ha";
    public static final String DB_NAME_SAADI_RU = "asaaditaf.ha";
    private static final String DB_TABLE_INNER = "tafsir";
    private static final String DB_TABLE_QA = "verses_content";
    private static final int DB_VERSION = 1;
    private final DB_FileHelper db_fileCop;
    private String db_name;
    private String db_path;
    private String db_path_and_base;
    private final int[] kol_aya_v_surah;
    private final Context mCtx;
    private SQLiteDatabase mDB;
    private DBHelper mDBHelper;
    private String db_table = DB_TABLE_INNER;
    private String column_sura = "sura";
    private String column_aya = "aya";
    private String column_text = "text";
    private boolean isLocaleDB = true;

    public DB_Local_Text(Context context) {
        this.mCtx = context;
        this.db_fileCop = new DB_FileHelper(context);
        this.kol_aya_v_surah = context.getResources().getIntArray(R.array.kol_ayatov);
    }

    public void open() {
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

    public void checkAndOpen() {
        if (this.db_fileCop.checkDataBase(this.db_path_and_base)) {
            open();
            return;
        }
        if (this.isLocaleDB) {
            Log.d(DB_GBookmarks.LOG_TAG, "СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ СОЗДАТЬ }{ A");
            this.mDBHelper = new DBHelper(this.mCtx, this.db_path_and_base, null, 1);
            try {
                this.mDB = this.mDBHelper.getReadableDatabase();
                try {
                    this.mDB.close();
                    this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, null);
                    return;
                } catch (IOException e) {
                    e.printStackTrace();
                    new VaiToast(this.mCtx, "Ошибка: данные повреждены");
                    return;
                }
            } catch (Throwable th) {
                try {
                    this.mDB.close();
                    this.db_fileCop.copyDataBase(DB_FileHelper.DBs_ZIP, this.db_path, true, null);
                } catch (IOException e2) {
                    e2.printStackTrace();
                    new VaiToast(this.mCtx, "Ошибка: данные повреждены");
                }
                throw th;
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, "!!!!!!!!!!!!! Внешная база проблема чтения, лучше загрузить снова?");
    }

    public Cursor getOneSura(int i) {
        try {
            return this.mDB.query(this.db_table, new String[]{this.column_sura, this.column_aya, this.column_text}, this.column_sura + " = " + i, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public Cursor getAllMushaf() {
        try {
            return this.mDB.query(this.db_table, new String[]{this.column_sura, this.column_aya, this.column_text}, null, null, null, null, null);
        } catch (Exception unused) {
            return null;
        }
    }

    public String[] getSuraArStringByNameDB(String str, int i) {
        beginWork(str);
        return getSuraStringArray(i);
    }

    public String[][] getMushafAllStringByNameDB(String str) {
        beginWork(str);
        return getMushafArray();
    }

    private void beginWork(String str) {
        close();
        setDB_Attribute(str);
        checkAndOpen();
    }

    private void dbExits() {
        if (new File(this.db_path_and_base).exists()) {
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Выбранная база Ошибка, скидываю настройку на ру_ассади");
        setDB_StructureLocale(DB_NAME_SAADI_RU);
    }

    private void setDB_Attribute(String str) {
        if (str.equals("") | DB_NAME_SAADI_RU.equals(str) | DialogMushaf.Mushaf.T_SAADI_RU.key.equals(str)) {
            setDB_StructureLocale(DB_NAME_SAADI_RU);
        } else if (str.equals(DB_NAME_KASIR_RU) | str.equals(DialogMushaf.Mushaf.T_KASIR_RU.key)) {
            setDB_StructureLocale(DB_NAME_KASIR_RU);
        } else {
            setDB_StructureQuranAndroidApp(str);
        }
    }

    private void setDB_StructureLocale(String str) {
        this.isLocaleDB = true;
        this.db_name = str;
        this.db_path = this.mCtx.getDatabasePath(str).getPath();
        Log.d(DB_GBookmarks.LOG_TAG, "Путь БАЗЫ " + this.db_path);
        this.db_path_and_base = this.mCtx.getDatabasePath(str).toString();
        Log.d(DB_GBookmarks.LOG_TAG, "Адрес БАЗЫ " + this.db_path_and_base);
        this.db_table = DB_TABLE_INNER;
        this.column_sura = "sura";
        this.column_aya = "aya";
        this.column_text = "text";
    }

    private void setDB_StructureQuranAndroidApp(String str) {
        this.isLocaleDB = false;
        this.db_name = str;
        this.db_path = VaiFolder.getPath_vaiQuran(this.mCtx) + DialogMushaf.DB_TXT_FOLDER;
        this.db_path_and_base = this.db_path + str;
        this.db_table = DB_TABLE_QA;
        this.column_sura = COLUMN_SURA_QA;
        this.column_aya = COLUMN_AYA_QA;
        this.column_text = COLUMN_TEXT_QA;
    }

    public Cursor setDB_StructureAcademyApp(String str) {
        this.isLocaleDB = false;
        this.db_name = str;
        this.db_path = VaiFolder.getPath_vaiQuran(this.mCtx) + DialogMushaf.DB_TXT_FOLDER;
        this.db_path_and_base = this.db_path + str;
        checkAndOpen();
        return this.mDB.query("words", new String[]{DB_Corpus.COLUMN_SURAH, "ayah", "word_number", "text"}, null, null, null, null, null);
    }

    public String[] getSuraStringArray(int i) {
        try {
            Cursor oneSura = getOneSura(i);
            oneSura.moveToFirst();
            String[] strArr = new String[this.kol_aya_v_surah[i - 1]];
            int i2 = 0;
            while (!oneSura.isAfterLast()) {
                strArr[i2] = oneSura.getString(2);
                oneSura.moveToNext();
                i2++;
            }
            oneSura.close();
            return strArr;
        } catch (NullPointerException e) {
            StringWriter stringWriter = new StringWriter();
            try {
                stringWriter.append((CharSequence) (this.db_name + " Ошибка базы: " + e.getMessage()));
            } catch (IOException e2) {
                e2.printStackTrace();
            }
            e.printStackTrace(new PrintWriter(stringWriter));
            errorDataMsg("Ошибка: доступа к данным! " + this.db_name);
            return zatichka(i);
        }
    }

    private String[] zatichka(int i) {
        return this.mCtx.getResources().getStringArray(this.mCtx.getResources().getIdentifier(DialogMushaf.Mushaf.P_ADEL.key + i, "array", "ing.galgaev.quran"));
    }

    public String[][] getMushafArray() {
        String[][] strArr = new String[114][];
        try {
            Cursor allMushaf = getAllMushaf();
            allMushaf.moveToFirst();
            for (int i = 0; i < 114; i++) {
                int i2 = this.kol_aya_v_surah[i];
                strArr[i] = new String[i2];
                for (int i3 = 0; i3 < i2; i3++) {
                    strArr[i][i3] = allMushaf.getString(2);
                    allMushaf.moveToNext();
                }
            }
            allMushaf.close();
            return strArr;
        } catch (CursorIndexOutOfBoundsException e) {
            e.printStackTrace();
            new Exception("Ошибка базы: " + this.db_name, e).printStackTrace();
            return (String[][]) null;
        } catch (NullPointerException e2) {
            StringWriter stringWriter = new StringWriter();
            try {
                stringWriter.append((CharSequence) (this.db_name + " Ошибка базы: " + e2.getMessage()));
            } catch (IOException e3) {
                e3.printStackTrace();
            }
            e2.printStackTrace(new PrintWriter(stringWriter));
            errorDataMsg("Ошибка: чтения данных!");
            return (String[][]) null;
        }
    }

    public String[][] getMushafByOneSura() {
        try {
            String[][] strArr = new String[114][];
            int i = 0;
            while (i < 114) {
                strArr[i] = new String[this.kol_aya_v_surah[i]];
                int i2 = i + 1;
                Cursor oneSura = getOneSura(i2);
                oneSura.moveToFirst();
                int i3 = 0;
                while (!oneSura.isAfterLast()) {
                    strArr[i][i3] = oneSura.getString(2);
                    oneSura.moveToNext();
                    i3++;
                }
                oneSura.close();
                i = i2;
            }
            return strArr;
        } catch (CursorIndexOutOfBoundsException e) {
            e.printStackTrace();
            new Exception("Ошибка базы: " + this.db_name, e).printStackTrace();
            return (String[][]) null;
        } catch (NullPointerException e2) {
            e2.printStackTrace();
            new Exception("Ошибка базы: " + this.db_name, e2).printStackTrace();
            errorDataMsg("Ошибка: нет прав доступа к чтению данных!");
            return (String[][]) null;
        }
    }

    private void errorDataMsg(final String str) {
        new Handler(this.mCtx.getMainLooper()).post(new Runnable() { // from class: ing.galgaev.quran.database.DB_Local_Text.1
            @Override // java.lang.Runnable
            public void run() {
                new VaiToast(DB_Local_Text.this.mCtx, str, 80, -200, 0);
            }
        });
    }

    private class DBHelper extends SQLiteOpenHelper {
        public DBHelper(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i) {
            super(context, str, cursorFactory, i);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onCreate(SQLiteDatabase sQLiteDatabase) {
            Log.d(DB_GBookmarks.LOG_TAG, "База СОЗДАНИЕ - ОШИБКА Не Надо СОЗДАВАТЬ, Надо взять из Архива" + sQLiteDatabase.getPath());
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public synchronized void close() {
            if (DB_Local_Text.this.mDB != null) {
                DB_Local_Text.this.mDB.close();
            }
            super.close();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
            Log.d(DB_GBookmarks.LOG_TAG, "База ОБНОВЛЕНИЕ");
        }
    }
}
