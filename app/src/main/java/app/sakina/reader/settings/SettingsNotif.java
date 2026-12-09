package app.sakina.reader.settings;

import android.os.Bundle;
import android.preference.PreferenceFragment;
import app.sakina.reader.R;

public class SettingsNotif extends PreferenceFragment {
    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref6_notif_widget);
    }
}
