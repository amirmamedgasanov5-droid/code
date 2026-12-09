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

public class SettingsAudio extends PreferenceFragment {
    public static String DATA_PATH = "DataStorage_Path";
    public static String PREF_AUDIO = "audio_nastr";
    public static String VAI_FOLDER = "/vaiQuran/";
    CheckBoxPreference Audio_Quran;
    CheckBoxPreference Audio_Translate;
    SwitchPreference Bez_intervalnoe_chtenie;
    CheckBoxPreference Dynamic_chtec;
    ListPreference ListChteciKorana;
    ListPreference ListStoragePlace;
    ListPreference ListSyncTime;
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
                if (SettingsAudio.this.bez_interval) {
                    SettingsAudio.this.bezInterval();
                } else {
                    SettingsAudio.this.interval();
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
        this.ListSyncTime = (ListPreference) getPreferenceManager().findPreference("synchron_Audio");
        this.bez_interval = this.sPref.getBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, true);
        ((CheckBoxPreference) getPreferenceManager().findPreference("PWR_Player_ON")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                android.content.SharedPreferences zubriPrefs = SettingsAudio.this.getActivity().getSharedPreferences("pref_Quran_Zubri", 0);
                zubriPrefs.edit().putBoolean("PWR_Player_ON", !zubriPrefs.getBoolean("PWR_Player_ON", true)).apply();
                return true;
            }
        });
        this.volume_SAWin.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsAudio.this.volume_SoftIn.isChecked() || !SettingsAudio.this.volume_SAWin.isChecked()) {
                    return true;
                }
                SettingsAudio.this.volume_SoftIn.setChecked(false);
                return true;
            }
        });
        this.volume_SoftIn.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if (!SettingsAudio.this.volume_SAWin.isChecked() || !SettingsAudio.this.volume_SoftIn.isChecked()) {
                    return true;
                }
                SettingsAudio.this.volume_SAWin.setChecked(false);
                return true;
            }
        });
        this.reverb_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SettingsAudio.this.reverb_inEND_Quran.setChecked(false);
                return true;
            }
        });
        this.reverb_inEND_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SettingsAudio.this.reverb_Quran.setChecked(false);
                return true;
            }
        });
        this.Star_DynamChtech.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsAudio.this.sPref.edit();
                edit.putInt(AudioDialogActivity.PLAYER_CHTEC_MODE, SettingsAudio.this.Star_DynamChtech.isChecked() ? 2 : 1);
                SettingsAudio.this.Dynamic_chtec.setChecked(false);
                edit.apply();
                return true;
            }
        });
        this.Dynamic_chtec.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                if ((!SettingsAudio.this.bez_interval) & SettingsAudio.this.Dynamic_chtec.isChecked()) {
                    SharedPreferences.Editor edit = SettingsAudio.this.sPref.edit();
                    edit.putInt(AudioDialogActivity.PLAYER_CHTEC_MODE, 3);
                    edit.apply();
                }
                SettingsAudio.this.Star_DynamChtech.setChecked(false);
                return true;
            }
        });
        this.Audio_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsAudio.this.sPref.edit();
                if ((!SettingsAudio.this.Audio_Quran.isChecked()) & (!SettingsAudio.this.Audio_Translate.isChecked())) {
                    SettingsAudio.this.Audio_Translate.setChecked(true);
                    edit.putBoolean("Audio_Translate_Buff", true);
                }
                if (SettingsAudio.this.bez_interval) {
                    edit.putBoolean("Audio_Quran_Buff", SettingsAudio.this.Audio_Quran.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Audio_Translate.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = SettingsAudio.this.sPref.edit();
                if ((!SettingsAudio.this.Audio_Translate.isChecked()) & (!SettingsAudio.this.Audio_Quran.isChecked())) {
                    SettingsAudio.this.Audio_Quran.setChecked(true);
                    edit.putBoolean("Audio_Quran_Buff", true);
                }
                if (SettingsAudio.this.bez_interval) {
                    edit.putBoolean("Audio_Translate_Buff", SettingsAudio.this.Audio_Translate.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Bez_intervalnoe_chtenie.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                if (SettingsAudio.this.Bez_intervalnoe_chtenie.isChecked()) {
                    SettingsAudio.this.interval();
                    return true;
                }
                SettingsAudio.this.bezInterval();
                return true;
            }
        });
        this.ListChteciKorana.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = SettingsAudio.this.sPref.edit();
                int findIndexOfValue = SettingsAudio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                if (findIndexOfValue != -1) {
                    edit.putString(SettingsAudio.this.bez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL : AudioDialogActivity.SELECTED_CHTEC_INTERVAL, obj.toString());
                    edit.putInt(SettingsAudio.this.bez_interval ? AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX : AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, findIndexOfValue);
                }
                edit.apply();
                return true;
            }
        });
        this.ListSyncTime.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = SettingsAudio.this.getActivity().getSharedPreferences("pref_Quran_Visual", 0).edit();
                SettingsAudio.this.ListSyncTime.findIndexOfValue(obj.toString());
                edit.putString("synchron_Audio", obj.toString());
                edit.apply();
                return true;
            }
        });
        this.ListStoragePlace.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() {
            @Override
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = SettingsAudio.this.sCommonPref.edit();
                if (!SettingsAudio.this.isDontSave) {
                    SettingsAudio.this.getActivity().getResources().getStringArray(R.array.Synchron_Audio_list_value);
                    SettingsAudio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                    SettingsAudio.this.ListStoragePlace.setSummary(obj.toString());
                    AppLog.d(BookmarksDb.LOG_TAG, "----newValue.toString() ======== " + obj.toString());
                    edit.putString(SettingsAudio.DATA_PATH, obj.toString());
                } else {
                    edit.putString(SettingsAudio.DATA_PATH, Environment.getExternalStorageDirectory().getPath() + SettingsAudio.VAI_FOLDER);
                }
                edit.apply();
                return true;
            }
        });
    }

    private void setValuesStorageList() {
        String[] strArr;
        String str = Environment.getExternalStorageDirectory().getPath() + VAI_FOLDER;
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
            String string = this.sCommonPref.getString(DATA_PATH, "Папка .../vaiQuran/");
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
