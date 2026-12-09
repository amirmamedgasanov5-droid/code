package app.sakina.reader.settings;

import android.preference.PreferenceActivity;
import app.sakina.reader.R;
import java.util.List;

public class SettingsSoundActivity extends PreferenceActivity {
    @Override
    public void onBuildHeaders(List<PreferenceActivity.Header> list) {
        loadHeadersFromResource(R.xml.pref_head, list);
    }

    @Override
    protected boolean isValidFragment(String str) {
        return SettingsVisibility.class.getName().equals(str) || SettingsSoundFragmentAudio.class.getName().equals(str);
    }
}
