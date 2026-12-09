package ing.galgaev.quran.menu;

import android.content.Intent;
import android.os.Bundle;
import android.os.Environment;
import android.preference.CheckBoxPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.download.Frag_box_Download;
import java.io.File;

/* loaded from: classes.dex */
public class MenuF_Visibility extends PreferenceFragment {
    public static final String ARAB_VIS = "ArabVisibilityChb";
    public static final String PNG_AYA_VIS = "PNGVisibilityChb";
    public static final String TAFSIR_VIS = "TransVisibilityChb";
    static final String TAG = "myLogs";
    public static final String TRANSLATE_VIS = "PerevodVisibilityChb";
    CheckBoxPreference checkboxPref_Arabik;
    CheckBoxPreference checkboxPref_PNG;
    CheckBoxPreference checkboxPref_Pervod;

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref1_visibility);
        this.checkboxPref_Arabik = (CheckBoxPreference) getPreferenceManager().findPreference(ARAB_VIS);
        this.checkboxPref_Pervod = (CheckBoxPreference) getPreferenceManager().findPreference(TRANSLATE_VIS);
        this.checkboxPref_PNG = (CheckBoxPreference) getPreferenceManager().findPreference(PNG_AYA_VIS);
        this.checkboxPref_Arabik.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Visibility.1
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (!MenuF_Visibility.this.checkboxPref_Arabik.isChecked()) {
                    MenuF_Visibility.this.checkboxPref_Pervod.setChecked(true);
                    MenuF_Visibility.this.checkboxPref_Pervod.setEnabled(false);
                } else {
                    MenuF_Visibility.this.checkboxPref_Pervod.setEnabled(true);
                }
                return true;
            }
        });
        this.checkboxPref_Pervod.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Visibility.2
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (!MenuF_Visibility.this.checkboxPref_Pervod.isChecked()) {
                    MenuF_Visibility.this.checkboxPref_Arabik.setChecked(true);
                    MenuF_Visibility.this.checkboxPref_Arabik.setEnabled(false);
                } else {
                    MenuF_Visibility.this.checkboxPref_Arabik.setEnabled(true);
                }
                return true;
            }
        });
        this.checkboxPref_PNG.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Visibility.3
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (!MenuF_Visibility.this.checkboxPref_PNG.isChecked()) {
                    return true;
                }
                if (new File(Environment.getExternalStorageDirectory().getPath() + "/vaiQuran/png/70_22.png").exists()) {
                    return true;
                }
                MenuF_Visibility.this.checkboxPref_PNG.setChecked(false);
                Intent intent = new Intent();
                intent.setClass(MenuF_Visibility.this.getActivity(), Frag_box_Download.class).putExtra("openFrag", 2);
                MenuF_Visibility.this.startActivity(intent);
                return true;
            }
        });
    }
}
