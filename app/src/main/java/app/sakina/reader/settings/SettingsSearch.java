package app.sakina.reader.settings;

import android.content.Intent;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import app.sakina.reader.R;
import app.sakina.reader.screens.SingleBoxFragment;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.search.QuranSearchAll;
import java.util.Iterator;

public class SettingsSearch extends PreferenceFragment {
    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref4_search);
        Iterator<String> it = QuranSearchAll.prefLoadFindInText(getActivity()).iterator();
        String str = "";
        while (it.hasNext()) {
            str = str + getActivity().getString(DialogMushaf.Mushaf.getByKey(it.next()).tit_id) + ", ";
        }
        Preference findPreference = findPreference("pref_select_bottom_text");
        findPreference.setSummary(str);
        findPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                Intent intent = new Intent();
                intent.setClass(SettingsSearch.this.getActivity(), SingleBoxFragment.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QuranSearchAll.SEARCH_MODEL);
                intent.putExtra("fragShow", "fragSelectText");
                SettingsSearch.this.startActivity(intent);
                return true;
            }
        });
    }
}
