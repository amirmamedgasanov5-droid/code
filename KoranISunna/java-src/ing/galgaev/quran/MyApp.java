package ing.galgaev.quran;

import android.app.Application;
import androidx.appcompat.app.AppCompatDelegate;
import com.google.android.gms.common.GooglePlayServicesNotAvailableException;
import com.google.android.gms.common.GooglePlayServicesRepairableException;
import com.google.android.gms.security.ProviderInstaller;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.PlayerZubriFace;
import ing.galgaev.quran.service.BonusPlayerService;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.security.KeyManagementException;
import java.security.NoSuchAlgorithmException;
import javax.net.ssl.SSLContext;

/* loaded from: classes.dex */
public class MyApp extends Application {
    public Q_ListMiX listMiX;
    public BonusPlayerService playerSD_Others;
    public Quran_Audio_Service playerSD_Quran;
    public PlayerZubriFace player_Zubri;
    public Q_VisualAya visualAya;

    static {
        AppCompatDelegate.setCompatVectorFromResourcesEnabled(true);
    }

    @Override // android.app.Application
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

    @Override // android.app.Application
    public void onTerminate() {
        Log.d(DB_GBookmarks.LOG_TAG, " Application   ----------- onTerminate()======== ");
        super.onTerminate();
    }
}
