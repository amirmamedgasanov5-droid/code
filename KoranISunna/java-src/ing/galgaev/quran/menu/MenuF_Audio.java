package ing.galgaev.quran.menu;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.dialog.DialogSoundFX;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.File;

/* loaded from: classes.dex */
public class MenuF_Audio extends PreferenceFragment {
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

    @Override // android.app.Fragment
    public void onResume() {
        super.onResume();
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        return super.onCreateView(layoutInflater, viewGroup, bundle);
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        startDialogAfterTime();
    }

    public void startDialogAfterTime() {
        new Handler().postDelayed(new Runnable() { // from class: ing.galgaev.quran.menu.MenuF_Audio.1
            @Override // java.lang.Runnable
            public void run() {
                if (MenuF_Audio.this.bez_interval) {
                    MenuF_Audio.this.bezInterval();
                } else {
                    MenuF_Audio.this.interval();
                }
            }
        }, 1000L);
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getPreferenceManager().setSharedPreferencesName(PREF_AUDIO);
        addPreferencesFromResource(R.xml.pref3_audio);
        this.sPref = getActivity().getSharedPreferences(PREF_AUDIO, 0);
        this.sCommonPref = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.Bez_intervalnoe_chtenie = (SwitchPreference) getPreferenceManager().findPreference(AudioDlg_Activity.IS_BEZiNTERVAL_MODE);
        this.Audio_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.QURAN_ON_AUDIO);
        this.Audio_Translate = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.TRANSLATE_ON_AUDIO);
        this.Star_DynamChtech = (CheckBoxPreference) getPreferenceManager().findPreference(AudioDlg_Activity.PLAY_RANDOM_STARS);
        this.Dynamic_chtec = (CheckBoxPreference) getPreferenceManager().findPreference(AudioDlg_Activity.AUTO_INTERVAL_CHTEC);
        this.volume_SAWin = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.VOLUME_SAW_IN);
        this.volume_SoftIn = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundVolume.VOLUME_SOFT_IN);
        this.reverb_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL);
        this.reverb_inEND_Quran = (CheckBoxPreference) getPreferenceManager().findPreference(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END);
        this.ListStoragePlace = (ListPreference) getPreferenceManager().findPreference("DataStorage_List");
        setValuesStorageList();
        this.ListChteciKorana = (ListPreference) getPreferenceManager().findPreference("UniversalList_Chteci");
        this.ListSyncTime = (ListPreference) getPreferenceManager().findPreference("synchron_Audio");
        this.bez_interval = this.sPref.getBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, true);
        ((CheckBoxPreference) getPreferenceManager().findPreference("PWR_Player_ON")).setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.2
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                MenuF_Audio.this.getActivity().getSharedPreferences("pref_Quran_Zubri", 0).edit().putBoolean("PWR_Player_ON", !r4.getBoolean("PWR_Player_ON", true)).apply();
                return true;
            }
        });
        this.volume_SAWin.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.3
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (!MenuF_Audio.this.volume_SoftIn.isChecked() || !MenuF_Audio.this.volume_SAWin.isChecked()) {
                    return true;
                }
                MenuF_Audio.this.volume_SoftIn.setChecked(false);
                return true;
            }
        });
        this.volume_SoftIn.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.4
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if (!MenuF_Audio.this.volume_SAWin.isChecked() || !MenuF_Audio.this.volume_SoftIn.isChecked()) {
                    return true;
                }
                MenuF_Audio.this.volume_SAWin.setChecked(false);
                return true;
            }
        });
        this.reverb_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.5
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                MenuF_Audio.this.reverb_inEND_Quran.setChecked(false);
                return true;
            }
        });
        this.reverb_inEND_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.6
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                MenuF_Audio.this.reverb_Quran.setChecked(false);
                return true;
            }
        });
        this.Star_DynamChtech.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.7
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = MenuF_Audio.this.sPref.edit();
                edit.putInt(AudioDlg_Activity.PLAYER_CHTEC_MODE, MenuF_Audio.this.Star_DynamChtech.isChecked() ? 2 : 1);
                MenuF_Audio.this.Dynamic_chtec.setChecked(false);
                edit.apply();
                return true;
            }
        });
        this.Dynamic_chtec.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.8
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                if ((!MenuF_Audio.this.bez_interval) & MenuF_Audio.this.Dynamic_chtec.isChecked()) {
                    SharedPreferences.Editor edit = MenuF_Audio.this.sPref.edit();
                    edit.putInt(AudioDlg_Activity.PLAYER_CHTEC_MODE, 3);
                    edit.apply();
                }
                MenuF_Audio.this.Star_DynamChtech.setChecked(false);
                return true;
            }
        });
        this.Audio_Quran.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.9
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = MenuF_Audio.this.sPref.edit();
                if ((!MenuF_Audio.this.Audio_Quran.isChecked()) & (!MenuF_Audio.this.Audio_Translate.isChecked())) {
                    MenuF_Audio.this.Audio_Translate.setChecked(true);
                    edit.putBoolean("Audio_Translate_Buff", true);
                }
                if (MenuF_Audio.this.bez_interval) {
                    edit.putBoolean("Audio_Quran_Buff", MenuF_Audio.this.Audio_Quran.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Audio_Translate.setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.10
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = MenuF_Audio.this.sPref.edit();
                if ((!MenuF_Audio.this.Audio_Translate.isChecked()) & (!MenuF_Audio.this.Audio_Quran.isChecked())) {
                    MenuF_Audio.this.Audio_Quran.setChecked(true);
                    edit.putBoolean("Audio_Quran_Buff", true);
                }
                if (MenuF_Audio.this.bez_interval) {
                    edit.putBoolean("Audio_Translate_Buff", MenuF_Audio.this.Audio_Translate.isChecked());
                }
                edit.apply();
                return true;
            }
        });
        this.Bez_intervalnoe_chtenie.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.11
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                if (MenuF_Audio.this.Bez_intervalnoe_chtenie.isChecked()) {
                    MenuF_Audio.this.interval();
                    return true;
                }
                MenuF_Audio.this.bezInterval();
                return true;
            }
        });
        this.ListChteciKorana.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.12
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Audio.this.sPref.edit();
                int findIndexOfValue = MenuF_Audio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                if (findIndexOfValue != -1) {
                    edit.putString(MenuF_Audio.this.bez_interval ? AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL : AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, obj.toString());
                    edit.putInt(MenuF_Audio.this.bez_interval ? AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL_INDX : AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, findIndexOfValue);
                }
                edit.apply();
                return true;
            }
        });
        this.ListSyncTime.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.13
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Audio.this.getActivity().getSharedPreferences("pref_Quran_Visual", 0).edit();
                MenuF_Audio.this.ListSyncTime.findIndexOfValue(obj.toString());
                edit.putString("synchron_Audio", obj.toString());
                edit.apply();
                return true;
            }
        });
        this.ListStoragePlace.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Audio.14
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Audio.this.sCommonPref.edit();
                if (!MenuF_Audio.this.isDontSave) {
                    MenuF_Audio.this.getActivity().getResources().getStringArray(R.array.Synchron_Audio_list_value);
                    MenuF_Audio.this.ListChteciKorana.findIndexOfValue(obj.toString());
                    MenuF_Audio.this.ListStoragePlace.setSummary(obj.toString());
                    Log.d(DB_GBookmarks.LOG_TAG, "----newValue.toString() ======== " + obj.toString());
                    edit.putString(MenuF_Audio.DATA_PATH, obj.toString());
                } else {
                    edit.putString(MenuF_Audio.DATA_PATH, Environment.getExternalStorageDirectory().getPath() + MenuF_Audio.VAI_FOLDER);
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
                    this.paths[i2] = externalFilesDirs[i].getAbsolutePath() + PNG_Paper_Service.IN_DIR;
                    strArr[i2] = this.pathsEntries[i2];
                    i = i2;
                }
            } else {
                this.paths = new String[2];
                this.paths[0] = str;
                this.paths[1] = getActivity().getExternalFilesDir(null).getPath() + PNG_Paper_Service.IN_DIR;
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

    /* JADX INFO: Access modifiers changed from: private */
    public void interval() {
        SharedPreferences.Editor edit = this.sPref.edit();
        this.bez_interval = false;
        String string = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
        this.ListChteciKorana.setEntryValues(R.array.chteci_value);
        this.ListChteciKorana.setEntries(R.array.chteci_title_lv);
        this.ListChteciKorana.setValue(string);
        edit.apply();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void bezInterval() {
        SharedPreferences.Editor edit = this.sPref.edit();
        this.bez_interval = true;
        String string = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL);
        this.ListChteciKorana.setEntryValues(R.array.chteci_value_bezinterval);
        this.ListChteciKorana.setEntries(R.array.chteci_timings_title_lv);
        this.ListChteciKorana.setValue(string);
        edit.apply();
    }
}
