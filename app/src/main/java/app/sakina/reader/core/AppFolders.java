package app.sakina.reader.core;

import android.content.Context;
import android.os.Environment;
import android.widget.Toast;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.settings.SettingsAudio;
import java.io.File;

public class AppFolders {
    static final String DEFAULT_PATH = "defaultPlace";
    private static final String PFEF_COMMMON = "app.sakina.reader_preferences";

    public static String getPath_vaiQuran(Context context) {
        Context applicationContext = context.getApplicationContext();
        String string = applicationContext.getSharedPreferences("app.sakina.reader_preferences", 0).getString(SettingsAudio.DATA_PATH, DEFAULT_PATH);
        if (string.equals(DEFAULT_PATH)) {
            if (!Environment.getExternalStorageState().equals("mounted")) {
                Toast.makeText(applicationContext, "SD недоступен", 1).show();
                return null;
            }
            string = Environment.getExternalStorageDirectory().getPath() + SettingsAudio.VAI_FOLDER;
            File file = new File(string);
            if (!file.exists()) {
                AppLog.d(BookmarksDb.LOG_TAG, "создаем путь  --- " + file);
                file.mkdirs();
            }
        }
        AppLog.d(BookmarksDb.LOG_TAG, "-----------getPath_vaiQuran путь ======== " + string);
        return string;
    }
}
