package app.sakina.reader.settings;

import android.preference.PreferenceActivity;
import app.sakina.reader.R;
import java.util.List;

public class SettingsMain extends PreferenceActivity {
    @Override
    public void onBuildHeaders(List<PreferenceActivity.Header> list) {
        loadHeadersFromResource(R.xml.pref_head, list);
    }

    @Override
    protected boolean isValidFragment(String str) {
        return SettingsLook.class.getName().equals(str) || SettingsVisibility.class.getName().equals(str) || SettingsFonts.class.getName().equals(str) || SettingsAudio.class.getName().equals(str) || SettingsSearch.class.getName().equals(str) || SettingsTheme.class.getName().equals(str) || SettingsAbout.class.getName().equals(str) || SettingsHidden.class.getName().equals(str);
    }
}
