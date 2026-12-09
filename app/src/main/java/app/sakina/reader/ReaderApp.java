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
}
