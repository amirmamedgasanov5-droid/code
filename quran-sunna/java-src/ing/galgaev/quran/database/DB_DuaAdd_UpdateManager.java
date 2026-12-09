package ing.galgaev.quran.database;

import android.content.ContentValues;
import android.database.sqlite.SQLiteDatabase;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ModelDua;

/* loaded from: classes.dex */
public class DB_DuaAdd_UpdateManager {
    SQLiteDatabase database;

    DB_DuaAdd_UpdateManager(SQLiteDatabase sQLiteDatabase) {
        this.database = sQLiteDatabase;
    }

    public void dua(ModelDua modelDua) {
        title(modelDua.getTimeStamp(), modelDua.getTitle());
        arabic(modelDua.getTimeStamp(), modelDua.getArabic());
        perevod(modelDua.getTimeStamp(), modelDua.getPerevod());
        trans(modelDua.getTimeStamp(), modelDua.getTransliteration());
        comment(modelDua.getTimeStamp(), modelDua.getComment());
        date(modelDua.getTimeStamp(), modelDua.getDate());
        priority(modelDua.getTimeStamp(), modelDua.getPriority());
        status(modelDua.getTimeStamp(), modelDua.getStatus());
    }

    public void title(long j, String str) {
        update("title", j, str);
    }

    public void arabic(long j, String str) {
        update(DB_Dua_Add.DUA_COL_ARABIC, j, str);
    }

    public void perevod(long j, String str) {
        update(DB_Dua_Add.DUA_COL_PERVOD, j, str);
    }

    public void trans(long j, String str) {
        update(DB_Dua_Add.DUA_COL_TRANSLITERATION, j, str);
    }

    public void comment(long j, String str) {
        update("comment", j, str);
    }

    public void date(long j, long j2) {
        update(DB_Dua_Add.DUA_COL_DATE, j, j2);
    }

    public void priority(long j, int i) {
        update("color", j, i);
    }

    public void status(long j, int i) {
        update(DB_Dua_Add.DUA_COL_STATUS, j, i);
    }

    private void update(String str, long j, String str2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(str, str2);
        int update = this.database.update(DB_Dua_Add.DUA_TABLE, contentValues, "dua_time_stamp = " + j, null);
        Log.d(Log.MY_LOGS, j + " - timeStamp  Изменить ДУА № " + update);
    }

    private void update(String str, long j, long j2) {
        ContentValues contentValues = new ContentValues();
        contentValues.put(str, Long.valueOf(j2));
        this.database.update(DB_Dua_Add.DUA_TABLE, contentValues, "dua_time_stamp = " + j, null);
    }
}
