package app.sakina.reader.settings;

import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import app.sakina.reader.R;
import app.sakina.reader.screens.ArticlePageActivity;
import app.sakina.reader.screens.NawawiHadithActivity;
import app.sakina.reader.screens.NamesActivity;
import app.sakina.reader.screens.ExtraPrefsActivity;
import app.sakina.reader.core.ListRecitationController;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.services.ExtraPlayerService;

public class SettingsHidden extends PreferenceFragment {
    String[] allPrefs = {"app.sakina.reader_preferences", ListRecitationController.PREF_AUDIO_LISTMiX, "pref_Quran_Visual", "pref_QuranPapper", "pref_Quran_Zubri", ArticlePageActivity.COMMON, ExtraPrefsActivity.PREF_SHOW_OTHER, "pref_Krepost", NamesActivity.NAMES, NawawiHadithActivity.HADISI};

    @Override
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref99_hidden);
        findPreference("pref_delete_all").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public final boolean onPreferenceClick(Preference preference) {
                return SettingsHidden.this.lambda$onCreate$0$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_read").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public final boolean onPreferenceClick(Preference preference) {
                return SettingsHidden.this.lambda$onCreate$1$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_player").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public final boolean onPreferenceClick(Preference preference) {
                return SettingsHidden.this.lambda$onCreate$2$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_page").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public final boolean onPreferenceClick(Preference preference) {
                return SettingsHidden.this.lambda$onCreate$3$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_zubri").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() {
            @Override
            public final boolean onPreferenceClick(Preference preference) {
                return SettingsHidden.this.lambda$onCreate$4$MenuF_Hidden(preference);
            }
        });
    }

    public /* synthetic */ boolean lambda$onCreate$0$MenuF_Hidden(Preference preference) {
        deleteAllsPrefs();
        return true;
    }

    public /* synthetic */ boolean lambda$onCreate$1$MenuF_Hidden(Preference preference) {
        deleteSPref("app.sakina.reader_preferences");
        return true;
    }

    public /* synthetic */ boolean lambda$onCreate$2$MenuF_Hidden(Preference preference) {
        deleteSPref("pref_Quran_Visual");
        return true;
    }

    public /* synthetic */ boolean lambda$onCreate$3$MenuF_Hidden(Preference preference) {
        deleteSPref("pref_QuranPapper");
        return true;
    }

    public /* synthetic */ boolean lambda$onCreate$4$MenuF_Hidden(Preference preference) {
        deleteSPref("pref_Quran_Zubri");
        return true;
    }

    void deleteAllsPrefs() {
        for (String str : this.allPrefs) {
            deleteSPref(str);
        }
        new ToastBar(getActivity(), "Все настрйки сброшены", 80, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
    }

    void deleteSPref(String str) {
        getActivity().getSharedPreferences(str, 0).edit().clear().apply();
    }
}
