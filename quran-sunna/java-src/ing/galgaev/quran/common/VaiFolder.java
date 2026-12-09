package ing.galgaev.quran.common;

import android.content.Context;
import android.os.Environment;
import android.widget.Toast;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.menu.MenuF_Audio;
import java.io.File;

/* loaded from: classes.dex */
public class VaiFolder {
    static final String DEFAULT_PATH = "defaultPlace";
    private static final String PFEF_COMMMON = "ing.galgaev.quran_preferences";

    public static String getPath_vaiQuran(Context context) {
        Context applicationContext = context.getApplicationContext();
        String string = applicationContext.getSharedPreferences("ing.galgaev.quran_preferences", 0).getString(MenuF_Audio.DATA_PATH, DEFAULT_PATH);
        if (string.equals(DEFAULT_PATH)) {
            if (!Environment.getExternalStorageState().equals("mounted")) {
                Toast.makeText(applicationContext, "SD недоступен", 1).show();
                return null;
            }
            string = Environment.getExternalStorageDirectory().getPath() + MenuF_Audio.VAI_FOLDER;
            File file = new File(string);
            if (!file.exists()) {
                Log.d(DB_GBookmarks.LOG_TAG, "создаем путь  --- " + file);
                file.mkdirs();
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, "-----------getPath_vaiQuran путь ======== " + string);
        return string;
    }
}
