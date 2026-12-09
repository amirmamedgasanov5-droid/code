package ing.galgaev.quran.menu;

import android.preference.PreferenceActivity;
import ing.galgaev.quran.R;
import java.util.List;

/* loaded from: classes.dex */
public class MenuSoundActivity extends PreferenceActivity {
    @Override // android.preference.PreferenceActivity
    public void onBuildHeaders(List<PreferenceActivity.Header> list) {
        loadHeadersFromResource(R.xml.pref_head, list);
    }

    @Override // android.preference.PreferenceActivity
    protected boolean isValidFragment(String str) {
        return MenuF_Visibility.class.getName().equals(str) || MenuSoundFragment_Audio.class.getName().equals(str);
    }
}
