package app.sakina.reader.core;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import app.sakina.reader.ReaderApp;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.MemorizeScreen;
import app.sakina.reader.MushafPageScreen;
import app.sakina.reader.ImmersiveScreen;

public class StartQuranMode {
    public static final String LAST_QURAN_MODE_KEY = "last_QuranMode";
    public static final String MAIN_QURAN_MODE_PREF_NAME = "main_Quran_Mode";
    public static final String QURAN_MODE_STRING_MEMOR = "pref_Quran_Zubri";
    public static final String QURAN_MODE_STRING_PAGE = "pref_QuranPapper";
    public static final String QURAN_MODE_STRING_PLAYER = "pref_Quran_Visual";
    public static final String QURAN_MODE_STRING_READ = "app.sakina.reader_preferences";
    public static final String QURAN_SILKA_IZ_KNIG = "silka";
    public static final String SHARED_COMM_PREF = "app.sakina.reader_preferences";
    public static final String WHAT_QURAN_KEY = "otKogoPrishel";
    private SharedPreferences sPref;
    private SharedPreferences sPrefInLocalMode;
    private String selected_Mode;

    public StartQuranMode(Context context, int i, int i2, boolean z) {
        getPrefs(context);
        startQuranModeActivity(context, i, i2, z);
    }

    public StartQuranMode(Context context, int i, int i2) {
        getPrefs(context);
        startQuranModeActivity(context, i, i2, false);
    }

    private void getPrefs(Context context) {
        this.sPref = context.getSharedPreferences("app.sakina.reader_preferences", 0);
        this.selected_Mode = this.sPref.getString(MAIN_QURAN_MODE_PREF_NAME, "app.sakina.reader_preferences");
        String str = this.selected_Mode;
        if (str == null || str.isEmpty()) {
            this.selected_Mode = "app.sakina.reader_preferences";
        }
        this.sPrefInLocalMode = context.getSharedPreferences(this.selected_Mode, 0);
    }

    public void startQuranModeActivity(Context context, int i, int i2, boolean z) {
        Intent intent = new Intent();
        intent.setClass(context, SurahListScreen.class);
        intent.putExtra("nomerAya", i2);
        intent.putExtra("nomerSuri", i);
        if (this.selected_Mode.equals("app.sakina.reader_preferences")) {
            if ((((Activity) context).getApplication() instanceof ReaderApp) && getMyApp(context).listMiX != null) {
                ((ReaderApp) context.getApplicationContext()).listMiX.someEvent(i, 0);
            } else {
                intent.setClass(context, SurahListScreen.class);
                intent.putExtra(QURAN_SILKA_IZ_KNIG, z);
                returnToLastAya(intent, i, z);
            }
        } else if (this.selected_Mode.equals("pref_Quran_Zubri")) {
            intent.setClass(context, MemorizeScreen.class);
            returnToLastAya(intent, i, z);
        } else if (this.selected_Mode.equals("pref_Quran_Visual")) {
            intent.setClass(context, ImmersiveScreen.class);
            returnToLastAya(intent, i, z);
        } else if (this.selected_Mode.equals("pref_QuranPapper")) {
            intent.setClass(context, MushafPageScreen.class);
            returnToLastAya(intent, i, z);
        }
        context.startActivity(intent);
    }

    private ReaderApp getMyApp(Context context) {
        return (ReaderApp) ((Activity) context).getApplication();
    }

    private void returnToLastAya(Intent intent, int i, boolean z) {
        if (this.sPrefInLocalMode.getInt("lastSura", 1) != i || z) {
            return;
        }
        intent.putExtra("nomerAya", this.sPrefInLocalMode.getInt("lastAya", 1));
    }
}
