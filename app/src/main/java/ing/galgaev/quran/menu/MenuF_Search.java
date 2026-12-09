package ing.galgaev.quran.menu;

import android.content.Intent;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Frag_One_Box;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.find.QSearchAll;
import java.util.Iterator;

/* loaded from: classes.dex */
public class MenuF_Search extends PreferenceFragment {
    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref4_search);
        Iterator<String> it = QSearchAll.prefLoadFindInText(getActivity()).iterator();
        String str = "";
        while (it.hasNext()) {
            str = str + getActivity().getString(DialogMushaf.Mushaf.getByKey(it.next()).tit_id) + ", ";
        }
        Preference findPreference = findPreference("pref_select_bottom_text");
        findPreference.setSummary(str);
        findPreference.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Search.1
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                Intent intent = new Intent();
                intent.setClass(MenuF_Search.this.getActivity(), Frag_One_Box.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, QSearchAll.SEARCH_MODEL);
                intent.putExtra("fragShow", "fragSelectText");
                MenuF_Search.this.startActivity(intent);
                return true;
            }
        });
    }
}
