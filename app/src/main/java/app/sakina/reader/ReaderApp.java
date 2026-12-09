package app.sakina.reader;

import android.app.Application;
import androidx.appcompat.app.AppCompatDelegate;
import com.google.android.gms.common.GooglePlayServicesNotAvailableException;
import com.google.android.gms.common.GooglePlayServicesRepairableException;
import com.google.android.gms.security.ProviderInstaller;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.PlayerFace;
import app.sakina.reader.services.ExtraPlayerService;
import app.sakina.reader.services.RecitationService;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import javax.net.ssl.SSLContext;

public class ReaderApp extends Application {
    public SurahListScreen listMiX;
    public ExtraPlayerService playerSD_Others;
    public RecitationService playerSD_Quran;
    public PlayerFace player_Zubri;
    public ImmersiveScreen visualAya;

    static {
        AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
    }

    @Override
    public final void onCreate() {
        super.onCreate();
        registerActivityLifecycleCallbacks(new LookApplier());
        try {
            ProviderInstaller.installIfNeeded(getApplicationContext());
            SSLContext sSLContext = SSLContext.getInstance("TLSv1.2");
            sSLContext.init(null, null, null);
            sSLContext.createSSLEngine().setEnabledProtocols(new String[]{"TLSv1.2"});
        } catch (GooglePlayServicesNotAvailableException | GooglePlayServicesRepairableException | KeyManagementException | NoSuchAlgorithmException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void onTerminate() {
        AppLog.d(BookmarksDb.LOG_TAG, " Application   ----------- onTerminate()======== ");
        super.onTerminate();
    }

    /** Applies the user-chosen palette, motion and scale to each screen before it inflates. */
    private static final class LookApplier implements ActivityLifecycleCallbacks {
        @Override
        public void onActivityCreated(android.app.Activity activity, android.os.Bundle bundle) {
            android.content.SharedPreferences p = android.preference.PreferenceManager.getDefaultSharedPreferences(activity);
            String palette = p.getString("look_palette", "plum");
            int style = 0;
            if ("ocean".equals(palette)) style = R.style.PaletteOcean;
            else if ("forest".equals(palette)) style = R.style.PaletteForest;
            else if ("sand".equals(palette)) style = R.style.PaletteSand;
            if (style != 0 && p.getInt("main_theme_night_guard", 0) == 0) activity.getTheme().applyStyle(style, true);
            if (!p.getBoolean("look_anim", true)) activity.getWindow().setWindowAnimations(0);
            int scale = p.getInt("look_scale", 100);
            if (scale != 100) {
                android.content.res.Configuration c = new android.content.res.Configuration(activity.getResources().getConfiguration());
                c.fontScale = scale / 100f;
                activity.getResources().updateConfiguration(c, activity.getResources().getDisplayMetrics());
            }
        }
        @Override public void onActivityStarted(android.app.Activity a) { }
        private long resumedAt;
        @Override public void onActivityResumed(android.app.Activity a) { resumedAt = System.currentTimeMillis(); }
        @Override public void onActivityPaused(android.app.Activity a) {
            if (resumedAt > 0) {
                app.sakina.reader.core.ReadingStats.add(android.preference.PreferenceManager.getDefaultSharedPreferences(a), (System.currentTimeMillis() - resumedAt) / 1000);
                resumedAt = 0;
            }
        }
        @Override public void onActivityStopped(android.app.Activity a) { }
        @Override public void onActivitySaveInstanceState(android.app.Activity a, android.os.Bundle b) { }
        @Override public void onActivityDestroyed(android.app.Activity a) { }
    }
}
