package ing.galgaev.quran.database;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.objects.ModelDua;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes.dex */
public class DB_DuaAdd_QueryManager {
    private SQLiteDatabase database;

    DB_DuaAdd_QueryManager(SQLiteDatabase sQLiteDatabase) {
        this.database = sQLiteDatabase;
    }

    public ModelDua getDua(long j) {
        Cursor query = this.database.query(DB_Dua_Add.DUA_TABLE, null, DB_Dua_Add.SELECTION_TIME_STAMP, new String[]{Long.toString(j)}, null, null, null);
        ModelDua modelDua = query.moveToFirst() ? new ModelDua(query.getString(query.getColumnIndex("title")), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_ARABIC)), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_PERVOD)), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_TRANSLITERATION)), query.getString(query.getColumnIndex("comment")), query.getLong(query.getColumnIndex(DB_Dua_Add.DUA_COL_DATE)), query.getInt(query.getColumnIndex("color")), query.getInt(query.getColumnIndex(DB_Dua_Add.DUA_COL_STATUS)), j) : null;
        query.close();
        return modelDua;
    }

    public List<ModelDua> getAllDua(String str, String[] strArr, String str2) {
        ArrayList arrayList = new ArrayList();
        Cursor query = this.database.query(DB_Dua_Add.DUA_TABLE, null, str, strArr, null, null, str2);
        Log.d(Log.MY_LOGS, "Количество дуа " + query.getCount());
        if (query.moveToFirst()) {
            do {
                arrayList.add(new ModelDua(query.getString(query.getColumnIndex("title")), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_ARABIC)), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_PERVOD)), query.getString(query.getColumnIndex(DB_Dua_Add.DUA_COL_TRANSLITERATION)), query.getString(query.getColumnIndex("comment")), query.getLong(query.getColumnIndex(DB_Dua_Add.DUA_COL_DATE)), query.getInt(query.getColumnIndex("color")), query.getInt(query.getColumnIndex(DB_Dua_Add.DUA_COL_STATUS)), query.getLong(query.getColumnIndex(DB_Dua_Add.DUA_TIME_STAMP_COLUMN))));
            } while (query.moveToNext());
        }
        query.close();
        return arrayList;
    }
}
