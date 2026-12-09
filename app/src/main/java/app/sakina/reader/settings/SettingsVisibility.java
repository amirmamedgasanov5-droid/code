package app.sakina.reader.settings;

import android.content.Intent;
import android.os.Bundle;
import android.os.Environment;
import android.preference.CheckBoxPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import app.sakina.reader.R;
import app.sakina.reader.network.DownloadBoxFragment;
import java.io.File;

public class SettingsVisibility extends PreferenceFragment {
    public static final String ARAB_VIS = "ArabVisibilityChb";
    public static final String PNG_AYA_VIS = "PNGVisibilityChb";
    public static final String TAFSIR_VIS = "TransVisibilityChb";
    static final String TAG = "myLogs";
    public static final String TRANSLATE_VIS = "PerevodVisibilityChb";
    CheckBoxPreference checkboxPref_Arabik;
    CheckBoxPreference checkboxPref_PNG;
    CheckBoxPreference checkboxPref_Pervod;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref1_visibility);
        this.checkboxPref_Arabik = (CheckBoxPreference) getPreferenceManager().findPreference(ARAB_VIS);
        this.checkboxPref_Pervod = (CheckBoxPreference) getPreferenceManager().findPreference(TRANSLATE_VIS);
        this.checkboxPref_PNG = (CheckBoxPreference) getPreferenceManager().findPreference(PNG_AYA_VIS);
        this.checkboxPref_Arabik.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsVisibility.this.checkboxPref_Arabik.isChecked()) {
                    SettingsVisibility.this.checkboxPref_Pervod.setChecked(true);
                    SettingsVisibility.this.checkboxPref_Pervod.setEnabled(false);
                } else {
                    SettingsVisibility.this.checkboxPref_Pervod.setEnabled(true);
                }
                return true;
            }
        });
        this.checkboxPref_Pervod.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsVisibility.this.checkboxPref_Pervod.isChecked()) {
                    SettingsVisibility.this.checkboxPref_Arabik.setChecked(true);
                    SettingsVisibility.this.checkboxPref_Arabik.setEnabled(false);
                } else {
                    SettingsVisibility.this.checkboxPref_Arabik.setEnabled(true);
                }
                return true;
            }
        });
        this.checkboxPref_PNG.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsVisibility.this.checkboxPref_PNG.isChecked()) {
                    return true;
                }
                if (new File(Environment.getExternalStorageDirectory().getPath() + "/vaiQuran/png/70_22.png").exists()) {
                    return true;
                }
                SettingsVisibility.this.checkboxPref_PNG.setChecked(false);
                Intent intent = new Intent();
                intent.setClass(SettingsVisibility.this.getActivity(), DownloadBoxFragment.class).putExtra("openFrag", 2);
                SettingsVisibility.this.startActivity(intent);
                return true;
            }
        });
    }
}
