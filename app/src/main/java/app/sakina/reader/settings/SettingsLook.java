package app.sakina.reader.settings;

import android.os.Bundle;
import android.preference.PreferenceFragment;
import app.sakina.reader.R;

/** Appearance options: palette, animations, density. Applied by ReaderApp on every screen start. */
public class SettingsLook extends PreferenceFragment {
    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref_look);
    }
}
