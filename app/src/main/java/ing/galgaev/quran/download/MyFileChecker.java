package ing.galgaev.quran.download;

import android.content.Context;
import android.content.SharedPreferences;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class MyFileChecker {
    public static final String HASH_PREF_NAME = "pref_Hash";
    private SharedPreferences sPref;

    public MyFileChecker(Context context) {
        this.sPref = context.getSharedPreferences(HASH_PREF_NAME, 0);
    }

    public void deleteDatafromPref_FileRecovered(String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "MyFileChecker Удаляем инфромацию о битости файла " + str);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.remove(str.hashCode() + "");
        edit.commit();
    }

    public void saveHashBrokenFile(String str, long j) {
        Log.d(DB_GBookmarks.LOG_TAG, "MyFileChecker Записываем битый файл " + str);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putLong(str.hashCode() + "", j);
        edit.commit();
    }

    public long checkHashFile(String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "MyFileChecker Проверяем на битость файл " + str);
        return this.sPref.getLong(str.hashCode() + "", -1L);
    }
}
