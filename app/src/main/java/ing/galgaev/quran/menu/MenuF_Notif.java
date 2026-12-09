package ing.galgaev.quran.menu;

import android.os.Bundle;
import android.preference.PreferenceFragment;
import ing.galgaev.quran.R;

/* loaded from: classes.dex */
public class MenuF_Notif extends PreferenceFragment {
    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref6_notif_widget);
    }
}
