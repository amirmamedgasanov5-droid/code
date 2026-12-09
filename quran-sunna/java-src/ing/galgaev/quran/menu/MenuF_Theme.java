package ing.galgaev.quran.menu;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.CheckBoxPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.preference.PreferenceManager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.PrefFastBack;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.tab_frags.QuranFragment;

/* loaded from: classes.dex */
public class MenuF_Theme extends PreferenceFragment {
    CheckBoxPreference cbDynamicTheme;
    CheckBoxPreference cbNightRead;
    ThemeFontsConfig fontsConf;
    ListPreference listFon;
    ListPreference listQuranMode;
    ListPreference listTheme;
    Boolean nightReadON;
    SharedPreferences sp_Menu;

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref5_theme);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.fontsConf = new ThemeFontsConfig(getActivity());
        this.nightReadON = Boolean.valueOf(this.sp_Menu.getBoolean("nightReadON", false));
        this.cbDynamicTheme = (CheckBoxPreference) getPreferenceManager().findPreference("dynamicTheme");
        this.cbNightRead = (CheckBoxPreference) getPreferenceManager().findPreference(ThemeFontsConfig.KEY_NIGHT_MODE);
        this.listTheme = (ListPreference) getPreferenceManager().findPreference("theme_listmix");
        this.listFon = (ListPreference) getPreferenceManager().findPreference(PrefFastBack.KEY_FON);
        this.listQuranMode = (ListPreference) getPreferenceManager().findPreference(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME);
        this.cbDynamicTheme.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Theme.1
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (MenuF_Theme.this.cbDynamicTheme.isChecked()) {
                    MenuF_Theme.this.cbNightRead.setChecked(false);
                }
                MenuF_Theme.this.nightReadON = false;
                MenuF_Theme.this.switchDayNight();
                return true;
            }
        });
        this.cbNightRead.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Theme.2
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (MenuF_Theme.this.cbNightRead.isChecked()) {
                    MenuF_Theme.this.cbDynamicTheme.setChecked(false);
                    MenuF_Theme.this.nightReadON = true;
                } else {
                    MenuF_Theme.this.nightReadON = false;
                }
                MenuF_Theme.this.switchDayNight();
                return false;
            }
        });
        this.listFon.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Theme.3
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                if (!MenuF_Theme.this.cbNightRead.isChecked()) {
                    return true;
                }
                MenuF_Theme.this.cbNightRead.setChecked(false);
                MenuF_Theme.this.nightReadON = false;
                MenuF_Theme.this.switchDayNight();
                return true;
            }
        });
        this.listTheme.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Theme.4
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                MenuF_Theme.this.fontsConf.chageTheme(Integer.parseInt(obj.toString()));
                return true;
            }
        });
        this.listQuranMode.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Theme.5
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                int findIndexOfValue = MenuF_Theme.this.listQuranMode.findIndexOfValue(obj.toString());
                if (findIndexOfValue == 0) {
                    MenuF_Theme.this.setMainQuranMode("ing.galgaev.quran_preferences");
                    return false;
                }
                if (findIndexOfValue == 1) {
                    MenuF_Theme.this.setMainQuranMode("pref_Quran_Zubri");
                    return false;
                }
                if (findIndexOfValue == 2) {
                    MenuF_Theme.this.setMainQuranMode("pref_Quran_Visual");
                    return false;
                }
                if (findIndexOfValue != 3) {
                    return false;
                }
                MenuF_Theme.this.setMainQuranMode("pref_QuranPapper");
                return false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setMainQuranMode(String str) {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putString(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME, str);
        edit.putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, getActivity().getSharedPreferences(str, 0).getInt("lastSura", 1));
        edit.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void switchDayNight() {
        if (this.nightReadON.booleanValue()) {
            this.fontsConf.setNIGHT();
        } else {
            this.fontsConf.setDAY();
        }
    }
}
