package ing.galgaev.quran.menu;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.preference.Preference;
import android.preference.PreferenceFragment;
import android.preference.PreferenceManager;
import android.preference.SwitchPreference;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;

/* loaded from: classes.dex */
public class MenuF_Fonts extends PreferenceFragment {
    public static final String COLOR_KEY_ARAB = "colorFont_arab";
    public static final String COLOR_KEY_ONEOF = "colorFont_";
    public static final String COLOR_KEY_PEREVOD = "colorFont_Perevod";
    public static final String COLOR_KEY_TAFSIR = "colorFont_Tafsir";
    public static final int FONT_DEFAULT_INDENT_VALUE = 30;
    public static final String FONT_KEY_ARAB = "ChooseFont_Arab";
    public static final String FONT_KEY_INDENT_GROUP = "indent_text_group";
    public static String FONT_KEY_NUMERATOR = "ChooseFont_Numerator";
    public static final String FONT_KEY_PEREVOD = "ChooseFont_Perevod";
    public static final String FONT_KEY_TAFSIR = "ChooseFont_Tafsir";
    public static final String INTERVAL_KEY_ARAB = "sizeInterval_arab";
    public static final String INTERVAL_KEY_PEREVOD = "sizeInterval_Perevod";
    public static final String INTERVAL_KEY_TAFSIR = "sizeInterval_Tafsir";
    public static final String POSITION_KEY_ARAB = "ArabCentre";
    public static final String POSITION_KEY_PEREVOD = "PerevodCentre";
    public static final String POSITION_KEY_TAFSIR = "TransCentre";
    public static String Q_FONT_1 = "fonts/Quran_1.ttf";
    public static String Q_FONT_10 = "fonts/Quran_10.ttf";
    public static String Q_FONT_11 = "fonts/Quran_11.ttf";
    public static String Q_FONT_12 = "fonts/Quran_12.ttf";
    public static String Q_FONT_13 = "fonts/Quran_13.ttf";
    public static String Q_FONT_2 = "fonts/Quran_2.ttf";
    public static String Q_FONT_3 = "fonts/Quran_3.ttf";
    public static String Q_FONT_4 = "fonts/Quran_4.ttf";
    public static String Q_FONT_5 = "fonts/Quran_5.ttf";
    public static String Q_FONT_6 = "fonts/Quran_6.ttf";
    public static String Q_FONT_7 = "fonts/Quran_7.ttf";
    public static String Q_FONT_8 = "fonts/Quran_8.ttf";
    public static String Q_FONT_9 = "fonts/Quran_9.ttf";
    public static String Q_FONT_EMPTY = "";
    public static String Q_FONT_NN = "fonts/Quran_";
    public static String RU_FONT_1 = "fonts/Ru_1.ttf";
    public static String RU_FONT_10 = "fonts/Ru_10.ttf";
    public static String RU_FONT_11 = "fonts/Ru_11.ttf";
    public static String RU_FONT_12 = "fonts/Ru_12.ttf";
    public static String RU_FONT_13 = "fonts/Ru_13.ttf";
    public static String RU_FONT_14 = "fonts/Ru_14.ttf";
    public static String RU_FONT_15 = "fonts/Ru_15.ttf";
    public static String RU_FONT_16 = "fonts/Ru_16.ttf";
    public static String RU_FONT_17 = "fonts/Ru_17.ttf";
    public static String RU_FONT_18 = "fonts/Ru_18.ttf";
    public static String RU_FONT_19 = "fonts/Ru_19.ttf";
    public static String RU_FONT_2 = "fonts/Ru_2.ttf";
    public static String RU_FONT_20 = "fonts/Ru_20.ttf";
    public static String RU_FONT_21 = "fonts/Ru_21.ttf";
    public static String RU_FONT_22 = "fonts/Ru_22.ttf";
    public static String RU_FONT_23 = "fonts/Ru_23.ttf";
    public static String RU_FONT_24 = "fonts/Ru_24.ttf";
    public static String RU_FONT_25 = "fonts/Ru_25.ttf";
    public static String RU_FONT_3 = "fonts/Ru_3.ttf";
    public static String RU_FONT_4 = "fonts/Ru_4.ttf";
    public static String RU_FONT_5 = "fonts/Ru_5.ttf";
    public static String RU_FONT_6 = "fonts/Ru_6.ttf";
    public static String RU_FONT_7 = "fonts/Ru_7.ttf";
    public static String RU_FONT_8 = "fonts/Ru_8.ttf";
    public static String RU_FONT_9 = "fonts/Ru_9.ttf";
    public static String RU_FONT_NN = "fonts/Ru_";
    public static final String SIZE_KEY_ARAB = "sizeFont_arab";
    public static final String SIZE_KEY_PEREVOD = "sizeFont_Perevod";
    public static final String SIZE_KEY_TAFSIR = "sizeFont_Tafsir";
    public static final String TYPEFONT_KEY_ARAB = "typeFont_Arab";
    public static final String TYPEFONT_KEY_PEREVOD = "typeFont_Perevod";
    public static final String TYPEFONT_KEY_TAFSIR = "typeFont_Tafsir";
    private SwitchPreference centreArab;
    private SwitchPreference centrePerevod;
    private SwitchPreference centreTafsir;
    private SharedPreferences sp_Menu;

    public static Typeface changeShrift(Context context, SharedPreferences sharedPreferences, String str, String str2) {
        String string = sharedPreferences.getString(str, str2);
        if (string == null) {
            return null;
        }
        if (string.equals(Q_FONT_EMPTY)) {
            return Typeface.DEFAULT;
        }
        return Typeface.createFromAsset(context.getAssets(), string);
    }

    @Override // android.preference.PreferenceFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        addPreferencesFromResource(R.xml.pref2_fonts);
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(getActivity());
        this.centreArab = (SwitchPreference) getPreferenceManager().findPreference("ArabCentreBOOLEAN");
        this.centrePerevod = (SwitchPreference) getPreferenceManager().findPreference("PerevodCentreBOOLEAN");
        this.centreTafsir = (SwitchPreference) getPreferenceManager().findPreference("TransCentreBOOLEAN");
        findPreference("ResetTextPref_buttom").setOnPreferenceClickListener(new Preference.OnPreferenceClickListener() { // from class: ing.galgaev.quran.menu.MenuF_Fonts.1
            @Override // android.preference.Preference.OnPreferenceClickListener
            public boolean onPreferenceClick(Preference preference) {
                SharedPreferences.Editor edit = PreferenceManager.getDefaultSharedPreferences(MenuF_Fonts.this.getActivity()).edit();
                edit.putString(MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
                edit.putInt(MenuF_Fonts.SIZE_KEY_ARAB, 23);
                edit.putInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 15);
                edit.putBoolean("ArabReshapeChb", false);
                edit.putString(MenuF_Fonts.FONT_KEY_PEREVOD, "");
                edit.putInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 16);
                edit.putInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 10);
                edit.putString(MenuF_Fonts.FONT_KEY_TAFSIR, "");
                edit.putInt(MenuF_Fonts.SIZE_KEY_TAFSIR, 17);
                edit.putInt(MenuF_Fonts.INTERVAL_KEY_TAFSIR, 10);
                edit.apply();
                MenuF_Fonts.this.setPreferenceScreen(null);
                MenuF_Fonts.this.addPreferencesFromResource(R.xml.pref2_fonts);
                Log.d(DB_GBookmarks.LOG_TAG, "Нажали на  ");
                return true;
            }
        });
        this.centreArab.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Fonts.2
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Fonts.this.sp_Menu.edit();
                if (MenuF_Fonts.this.centreArab.isChecked()) {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_ARAB, 0);
                } else {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_ARAB, 1);
                }
                edit.apply();
                return true;
            }
        });
        this.centrePerevod.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Fonts.3
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Fonts.this.sp_Menu.edit();
                if (MenuF_Fonts.this.centrePerevod.isChecked()) {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_PEREVOD, 0);
                } else {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_PEREVOD, 1);
                }
                edit.apply();
                return true;
            }
        });
        this.centreTafsir.setOnPreferenceChangeListener(new Preference.OnPreferenceChangeListener() { // from class: ing.galgaev.quran.menu.MenuF_Fonts.4
            @Override // android.preference.Preference.OnPreferenceChangeListener
            public boolean onPreferenceChange(Preference preference, Object obj) {
                SharedPreferences.Editor edit = MenuF_Fonts.this.sp_Menu.edit();
                if (MenuF_Fonts.this.centreTafsir.isChecked()) {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_TAFSIR, 0);
                } else {
                    edit.putInt(MenuF_Fonts.POSITION_KEY_TAFSIR, 1);
                }
                edit.apply();
                return true;
            }
        });
    }
}
