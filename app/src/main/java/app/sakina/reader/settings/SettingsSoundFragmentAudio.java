package app.sakina.reader.settings;

import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.preference.CheckBoxPreference;
import android.preference.ListPreference;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.preference.PreferenceManager;
import android.preference.SwitchPreference;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.dialogs.DialogSoundEffects;
import app.sakina.reader.dialogs.DialogSoundVolume;
import app.sakina.reader.services.PageImageService;
import java.io.File;

public class SettingsSoundFragmentAudio extends PreferenceFragment {
    public static String PREF_AUDIO = "pref_Quran_VisualPlayer";
    CheckBoxPreference Audio_Quran;
    CheckBoxPreference Audio_Translate;
    SwitchPreference Bez_intervalnoe_chtenie;
    CheckBoxPreference Dynamic_chtec;
    ListPreference ListChteciKorana;
    ListPreference ListStoragePlace;
    CheckBoxPreference Star_DynamChtech;
    boolean bez_interval;
    CheckBoxPreference reverb_Quran;
    CheckBoxPreference reverb_inEND_Quran;
    private SharedPreferences sCommonPref;
    SharedPreferences sPref;
    CheckBoxPreference volume_SAWin;
    CheckBoxPreference volume_SoftIn;
    String[] pathsEntries = {"Папка vaiQuran", "Внутренняя память", "Съемный носитель", "Дополнительное хранилище 1", "Дополнительное хранилище 2", "Дополнительное хранилище 3", "Дополнительное хранилище 4", "Дополнительное хранилище 5", "Дополнительное место 6", "Дополнительное место 7"};
    String[] paths = null;
    boolean isDontSave = false;

    @Override
    public void onResume() {
        super.onResume();
    }

    @Override
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return super.onCreateView(layoutInflater, viewGroup, bundle);
    }

    @Override
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        startDialogAfterTime();
    }

    public void startDialogAfterTime() {
        new Handler().postDelayed(new Runnable() {
            @Override
            public void run() {
                if (SettingsSoundFragmentAudio.this.bez_interval) {
                    SettingsSoundFragmentAudio.this.bezInterval();
                } else {
                    SettingsSoundFragmentAudio.this.interval();
                }
            }
        }, 1000L);
    }

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getPreferenceManager().setSharedPreferencesName(PREF_AUDIO);
        addPreferencesFromResource(R.xml.pref3_audio);
        this.sPref = getActivity().getSharedPreferences(PREF_AUDIO, 0);
        this.sCommonPref = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.Bez_intervalnoe_chtenie = (SwitchPreference) getPreferenceManager().findPreference(AudioDialogActivity.IS_BEZiNTERVAL_MODE);
        this.Audio_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.QURAN_ON_AUDIO);
        this.Audio_Translate = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.TRANSLATE_ON_AUDIO);
        this.Star_DynamChtech = (CheckBoxPreference) getPreferenceManager().findPreference(AudioDialogActivity.PLAY_RANDOM_STARS);
        this.Dynamic_chtec = (CheckBoxPreference) getPreferenceManager().findPreference(AudioDialogActivity.AUTO_INTERVAL_CHTEC);
        this.volume_SAWin = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.VOLUME_SAW_IN);
        this.volume_SoftIn = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.VOLUME_SOFT_IN);
        this.reverb_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_ALL);
        this.reverb_inEND_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_END);
        this.ListStoragePlace = (ListPreference) getPreferenceManager().findPreference("DataStorage_List");
        setValuesStorageList();
        this.ListChteciKorana = (ListPreference) getPreferenceManager().findPreference("UniversalList_Chteci");
        this.bez_interval = this.sPref.getBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, true);
        this.volume_SAWin.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsSoundFragmentAudio.this.volume_SoftIn.isChecked() || !SettingsSoundFragmentAudio.this.volume_SAWin.isChecked()) {
                    return true;
                }
                SettingsSoundFragmentAudio.this.volume_SoftIn.setChecked(false);
                return true;
            }
        });
        this.volume_SoftIn.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsSoundFragmentAudio.this.volume_SAWin.isChecked() || !SettingsSoundFragmentAudio.this.volume_SoftIn.isChecked()) {
                    return true;
                }
                SettingsSoundFragmentAudio.this.volume_SAWin.setChecked(false);
                return true;
            }
        });
        this.reverb_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SettingsSoundFragmentAudio.this.reverb_inEND_Quran.setChecked(false);
                return true;
            }
        });
        this.reverb_inEND_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SettingsSoundFragmentAudio.this.reverb_Quran.setChecked(false);
                return true;
            }
        });
        this.Star_DynamChtech.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sPref.edit();
                edit.putInt(AudioDialogActivity.PLAYER_CHTEC_MODE, SettingsSoundFragmentAudio.this.Star_DynamChtech.isChecked() ? 2 : 1);
                SettingsSoundFragmentAudio.this.Dynamic_chtec.setChecked(false);
                edit.apply();
                return true;
            }
        });
        this.Dynamic_chtec.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if ((!SettingsSoundFragmentAudio.this.bez_interval) & SettingsSoundFragmentAudio.this.Dynamic_chtec.isChecked()) {
                    SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sPref.edit();
                    edit.putInt(AudioDialogActivity.PLAYER_CHTEC_MODE, 3);
                    edit.apply();
                }
                SettingsSoundFragmentAudio.this.Star_DynamChtech.setChecked(false);
                return true;
            }
        });
        this.Audio_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sPref.edit();
                if ((!SettingsSoundFragmentAudio.this.Audio_Quran.isChecked()) & (!SettingsSoundFragmentAudio.this.Audio_Translate.isChecked())) {
                    SettingsSoundFragmentAudio.this.Audio_Translate.setChecked(true);
                    edit.putBoolean("Audio_Translate_Buff", true);
                }
                if (SettingsSoundFragmentAudio.this.bez_interval) {
                    edit.putBoolean("Audio_Quran_Buff", SettingsSoundFragmentAudio.this.Audio_Quran.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Audio_Translate.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sPref.edit();
                if ((!SettingsSoundFragmentAudio.this.Audio_Translate.isChecked()) & (!SettingsSoundFragmentAudio.this.Audio_Quran.isChecked())) {
                    SettingsSoundFragmentAudio.this.Audio_Quran.setChecked(true);
                    edit.putBoolean("Audio_Quran_Buff", true);
                }
                if (SettingsSoundFragmentAudio.this.bez_interval) {
                    edit.putBoolean("Audio_Translate_Buff", SettingsSoundFragmentAudio.this.Audio_Translate.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Bez_intervalnoe_chtenie.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                if (SettingsSoundFragmentAudio.this.Bez_intervalnoe_chtenie.isChecked()) {
                    SettingsSoundFragmentAudio.this.interval();
                    return true;
                }
                SettingsSoundFragmentAudio.this.bezInterval();
                return true;
            }
        });
        this.ListChteciKorana.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sPref.edit();
                int findIndexOfValue = SettingsSoundFragmentAudio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                if (findIndexOfValue != -1) {
                    edit.putString(SettingsSoundFragmentAudio.this.bez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL : AudioDialogActivity.SELECTED_CHTEC_INTERVAL, obj.toString());
                    edit.putInt(SettingsSoundFragmentAudio.this.bez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX : AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, findIndexOfValue);
                }
                edit.apply();
                return true;
            }
        });
        this.ListStoragePlace.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = SettingsSoundFragmentAudio.this.sCommonPref.edit();
                if (!SettingsSoundFragmentAudio.this.isDontSave) {
                    SettingsSoundFragmentAudio.this.getActivity().getResources().getStringArray(R.array.Synchron_Audio_list_value);
                    SettingsSoundFragmentAudio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                    SettingsSoundFragmentAudio.this.ListStoragePlace.setSummary(obj.toString());
                    AppLog.d(BookmarksDb.LOG_TAG, "----newValue.toString() ======== " + obj.toString());
                    edit.putString("DataStorage_Path", obj.toString());
                } else {
                    edit.putString("DataStorage_Path", Environment.getExternalStorageDirectory().getPath() + "/vaiQuran/");
                }
                edit.apply();
                return true;
            }
        });
    }

    private void setValuesStorageList() {
        String[] strArr;
        String str = Environment.getExternalStorageDirectory().getPath() + "/vaiQuran/";
        try {
            int i = 0;
            if (Build.VERSION.SDK_INT >= 19) {
                File[] externalFilesDirs = getActivity().getExternalFilesDirs(null);
                this.paths = new String[externalFilesDirs.length + 1];
                this.paths[0] = str;
                strArr = new String[externalFilesDirs.length + 1];
                strArr[0] = this.pathsEntries[0];
                while (i < externalFilesDirs.length) {
                    int i2 = i + 1;
                    this.paths[i2] = externalFilesDirs[i].getAbsolutePath() + PageImageService.IN_DIR;
                    strArr[i2] = this.pathsEntries[i2];
                    i = i2;
                }
            } else {
                this.paths = new String[2];
                this.paths[0] = str;
                this.paths[1] = getActivity().getExternalFilesDir(null).getPath() + PageImageService.IN_DIR;
                strArr = new String[]{this.pathsEntries[0] + "", this.pathsEntries[1]};
            }
            this.ListStoragePlace.setEntryValues(this.paths);
            this.ListStoragePlace.setEntries(strArr);
            String string = this.sCommonPref.getString("DataStorage_Path", "Папка .../vaiQuran/");
            this.ListStoragePlace.setValue(string);
            this.ListStoragePlace.setSummary("Путь: " + string);
        } catch (NullPointerException unused) {
            this.isDontSave = true;
        }
    }

    public void interval() {
        SharedPreferences.Editor edit = this.sPref.edit();
        this.bez_interval = false;
        String string = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
        this.ListChteciKorana.setEntryValues(R.array.chteci_value);
        this.ListChteciKorana.setEntries(R.array.chteci_title_lv);
        this.ListChteciKorana.setValue(string);
        edit.apply();
    }

    public void bezInterval() {
        SharedPreferences.Editor edit = this.sPref.edit();
        this.bez_interval = true;
        String string = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL, AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL);
        this.ListChteciKorana.setEntryValues(R.array.chteci_value_bezinterval);
        this.ListChteciKorana.setEntries(R.array.chteci_timings_title_lv);
        this.ListChteciKorana.setValue(string);
        edit.apply();
    }
}
