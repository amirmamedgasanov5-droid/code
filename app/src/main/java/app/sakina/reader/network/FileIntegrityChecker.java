package app.sakina.reader.network;

import android.content.Context;
import android.content.SharedPreferences;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;

public class FileIntegrityChecker {
    public static final String HASH_PREF_NAME = "pref_Hash";
    private SharedPreferences sPref;

    public FileIntegrityChecker(Context context) {
        this.sPref = context.getSharedPreferences(HASH_PREF_NAME, 0);
    }

    public void deleteDatafromPref_FileRecovered(String str) {
        AppLog.d(BookmarksDb.LOG_TAG, "MyFileChecker Удаляем инфромацию о битости файла " + str);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.remove(str.hashCode() + "");
        edit.commit();
    }

    public void saveHashBrokenFile(String str, long j) {
        AppLog.d(BookmarksDb.LOG_TAG, "MyFileChecker Записываем битый файл " + str);
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putLong(str.hashCode() + "", j);
        edit.commit();
    }

    public long checkHashFile(String str) {
        AppLog.d(BookmarksDb.LOG_TAG, "MyFileChecker Проверяем на битость файл " + str);
        return this.sPref.getLong(str.hashCode() + "", -1L);
    }
}
