package app.sakina.reader.settings;

import android.content.SharedPreferences;
import android.os.Bundle;
import android.preference.CheckBoxPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.preference.PreferenceManager;
import app.sakina.reader.R;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.pages.QuranFragment;

public class SettingsTheme extends PreferenceFragment {
    CheckBoxPreference cbDynamicTheme;
    CheckBoxPreference cbNightRead;
    ThemeFontsConfig fontsConf;
    ListPreference listFon;
    ListPreference listQuranMode;
    ListPreference listTheme;
    Boolean nightReadON;
    SharedPreferences sp_Menu;

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref5_theme);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.fontsConf = new ThemeFontsConfig(getActivity());
        this.nightReadON = Boolean.valueOf(this.sp_Menu.getBoolean("nightReadON", false));
        this.cbDynamicTheme = (CheckBoxPreference) getPreferenceManager().findPreference("dynamicTheme");
        this.cbNightRead = (CheckBoxPreference) getPreferenceManager().findPreference(ThemeFontsConfig.KEY_NIGHT_MODE);
        this.listTheme = (ListPreference) getPreferenceManager().findPreference("theme_listmix");
        this.listFon = (ListPreference) getPreferenceManager().findPreference(QuickBackgroundActivity.KEY_FON);
        this.listQuranMode = (ListPreference) getPreferenceManager().findPreference(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME);
        this.cbDynamicTheme.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (SettingsTheme.this.cbDynamicTheme.isChecked()) {
                    SettingsTheme.this.cbNightRead.setChecked(false);
                }
                SettingsTheme.this.nightReadON = false;
                SettingsTheme.this.switchDayNight();
                return true;
            }
        });
        this.cbNightRead.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (SettingsTheme.this.cbNightRead.isChecked()) {
                    SettingsTheme.this.cbDynamicTheme.setChecked(false);
                    SettingsTheme.this.nightReadON = true;
                } else {
                    SettingsTheme.this.nightReadON = false;
                }
                SettingsTheme.this.switchDayNight();
                return false;
            }
        });
        this.listFon.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                if (!SettingsTheme.this.cbNightRead.isChecked()) {
                    return true;
                }
                SettingsTheme.this.cbNightRead.setChecked(false);
                SettingsTheme.this.nightReadON = false;
                SettingsTheme.this.switchDayNight();
                return true;
            }
        });
        this.listTheme.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SettingsTheme.this.fontsConf.chageTheme(Integer.parseInt(obj.toString()));
                return true;
            }
        });
        this.listQuranMode.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                int findIndexOfValue = SettingsTheme.this.listQuranMode.findIndexOfValue(obj.toString());
                if (findIndexOfValue == 0) {
                    SettingsTheme.this.setMainQuranMode("app.sakina.reader_preferences");
                    return false;
                }
                if (findIndexOfValue == 1) {
                    SettingsTheme.this.setMainQuranMode("pref_Quran_Zubri");
                    return false;
                }
                if (findIndexOfValue == 2) {
                    SettingsTheme.this.setMainQuranMode("pref_Quran_Visual");
                    return false;
                }
                if (findIndexOfValue != 3) {
                    return false;
                }
                SettingsTheme.this.setMainQuranMode("pref_QuranPapper");
                return false;
            }
        });
    }

    public void setMainQuranMode(String str) {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putString(StartQuranMode.MAIN_QURAN_MODE_PREF_NAME, str);
        edit.putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, getActivity().getSharedPreferences(str, 0).getInt("lastSura", 1));
        edit.apply();
    }

    public void switchDayNight() {
        if (this.nightReadON.booleanValue()) {
            this.fontsConf.setNIGHT();
        } else {
            this.fontsConf.setDAY();
        }
    }
}
