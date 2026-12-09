package ing.galgaev.quran.menu;

import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.Common_Page_Activity;
import ing.galgaev.quran.activity.Hadis_Navavi_Activity;
import ing.galgaev.quran.activity.Names_Activity;
import ing.galgaev.quran.activity.Show_other_pref;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class MenuF_Hidden extends PreferenceFragment {
    String[] allPrefs = {"ing.galgaev.quran_preferences", PlayQuran_ListMiX.PREF_AUDIO_LISTMiX, "pref_Quran_Visual", "pref_QuranPapper", "pref_Quran_Zubri", Common_Page_Activity.COMMON, Show_other_pref.PREF_SHOW_OTHER, "pref_Krepost", Names_Activity.NAMES, Hadis_Navavi_Activity.HADISI};

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref99_hidden);
        findPreference("pref_delete_all").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.-$$Lambda$MenuF_Hidden$hQzvGyfKqB4_m94cO3AdNopLC3o
            @Override // android.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return MenuF_Hidden.this.lambda$onCreate$0$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_read").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.-$$Lambda$MenuF_Hidden$Ak06K-grcY0Ei9fHUC_uW365w1A
            @Override // android.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return MenuF_Hidden.this.lambda$onCreate$1$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_player").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.-$$Lambda$MenuF_Hidden$YWTjWpELIfUkb0bjgTNy0nVN0-s
            @Override // android.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return MenuF_Hidden.this.lambda$onCreate$2$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_page").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.-$$Lambda$MenuF_Hidden$owa5jaq_qCjbcoc3ciuJA1m6e0I
            @Override // android.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return MenuF_Hidden.this.lambda$onCreate$3$MenuF_Hidden(preference);
            }
        });
        findPreference("pref_delete_zubri").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.-$$Lambda$MenuF_Hidden$cd5xEhXdB42AMLRYgvzAHAeGwfU
            @Override // android.preference.Preference.OnPreferenceClickListener
            public final boolean onPreferenceClick(Preference preference) {
                return MenuF_Hidden.this.lambda$onCreate$4$MenuF_Hidden(preference);
            }
        });
    }

    public /* synthetic */ boolean lambda$onCreate$0$MenuF_Hidden(Preference preference) {
        deleteAllsPrefs();
        return true;
    }

    public /* synthetic */ boolean lambda$onCreate$1$MenuF_Hidden(Preference preference) {
        deleteSPref("ing.galgaev.quran_preferences");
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
        new VaiToast(getActivity(), "Все настрйки сброшены", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
    }

    void deleteSPref(String str) {
        getActivity().getSharedPreferences(str, 0).edit().clear().apply();
    }
}
