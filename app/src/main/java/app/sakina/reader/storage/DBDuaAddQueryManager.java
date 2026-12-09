package app.sakina.reader.storage;

import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.ModelDua;
import java.util.ArrayList;
import java.util.List;

public class DBDuaAddQueryManager {
    private SQLiteDatabase database;

    DBDuaAddQueryManager(SQLiteDatabase sQLiteDatabase) {
        this.database = sQLiteDatabase;
    }

    public ModelDua getDua(long j) {
        Cursor query = this.database.query(UserDuaDb.DUA_TABLE, null, UserDuaDb.SELECTION_TIME_STAMP, new String[]{Long.toString(j)}, null, null, null);
        ModelDua modelDua = query.moveToFirst() ? new ModelDua(query.getString(query.getColumnIndex("title")), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_ARABIC)), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_PERVOD)), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_TRANSLITERATION)), query.getString(query.getColumnIndex("comment")), query.getLong(query.getColumnIndex(UserDuaDb.DUA_COL_DATE)), query.getInt(query.getColumnIndex("color")), query.getInt(query.getColumnIndex(UserDuaDb.DUA_COL_STATUS)), j) : null;
        query.close();
        return modelDua;
    }

    public List<ModelDua> getAllDua(String str, String[] strArr, String str2) {
        ArrayList arrayList = new ArrayList();
        Cursor query = this.database.query(UserDuaDb.DUA_TABLE, null, str, strArr, null, null, str2);
        AppLog.d(AppLog.MY_LOGS, "Количество дуа " + query.getCount());
        if (query.moveToFirst()) {
            do {
                arrayList.add(new ModelDua(query.getString(query.getColumnIndex("title")), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_ARABIC)), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_PERVOD)), query.getString(query.getColumnIndex(UserDuaDb.DUA_COL_TRANSLITERATION)), query.getString(query.getColumnIndex("comment")), query.getLong(query.getColumnIndex(UserDuaDb.DUA_COL_DATE)), query.getInt(query.getColumnIndex("color")), query.getInt(query.getColumnIndex(UserDuaDb.DUA_COL_STATUS)), query.getLong(query.getColumnIndex(UserDuaDb.DUA_TIME_STAMP_COLUMN))));
            } while (query.moveToNext());
        }
        query.close();
        return arrayList;
    }
}
