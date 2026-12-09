package app.sakina.reader.core;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.preference.PreferenceManager;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import app.sakina.reader.R;
import app.sakina.reader.screens.QuickBackgroundActivity;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.network.DownloadBoxFragment;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.services.ExtraPlayerService;
import java.io.File;
import java.util.ArrayList;

public class ThemeFontsConfig {
    public static final int DAY_FONT_COLOR = -13487566;
    public static final String KEY_NIGHT_MODE = "nightRead";
    public static final int NIGH_FONT_COLOR = -5855578;
    public static final int NIGH_FONT_COLOR_PEREVOD = -6710887;
    private static final String SKEY_DAY = "_day";
    private static final String SKEY_NIGHT = "_night";
    Context ctx;
    boolean nightRead;
    SharedPreferences sp_Menu;
    boolean isResDrawBack = true;
    private int[] theme_0 = {1, 0, 23, 12, R.color.font_0, 1, 2, 1, -1, 1, 16, 10, R.color.font_0, 0, 1, -1, 0, 16, 10, R.color.font_0, 0, 1, -1, 3, 15, R.color.black_trsprnt_40, 0, 0, 10, 0, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] theme_1 = {2, 0, 30, 10, R.color.font_7, 1, 4, 0, -1, 1, 18, 10, R.color.font_1, 0, 1, 2, 0, 20, 10, R.color.font_11, 0, 1, 11, 1, 17, R.color.black_trsprnt_60, 2, 2, 0, 1, R.color.font_7, R.color.transparent, R.color.transparent, 1};
    private int[] theme_2 = {11, 0, 33, 9, R.color.font_10, 1, 3, 0, 15, 0, 24, 10, R.color.font_9, 1, 1, 3, 0, 24, 10, R.color.font_10, 0, 1, 21, 0, 17, R.color.font_10, 2, 0, 30, 9, R.color.dividerC_def, R.color.transparent, R.color.transparent, 1};
    private int[] theme_3 = {8, 0, 30, 10, R.color.font_0, 1, 5, 0, 23, 1, 16, 12, R.color.font_0, 0, 1, 23, 0, 16, 11, R.color.font_0, 0, 1, -1, 3, 13, R.color.dividerC_def, 0, 0, 40, 42, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] theme_4 = {8, 0, 28, 13, R.color.font_0, 1, 5, 0, 1, 1, 14, 12, R.color.font_7, 0, 2, -1, 0, 16, 9, R.color.font_0, 0, -1, -1, 0, 10, R.color.font_0, 1, 0, 0, 43, R.color.transparent, R.color.transparent, R.color.transparent, 1};
    private int[] theme_5 = {8, 0, 30, 10, R.color.font_0, 0, 8, 0, 3, 1, 20, 9, R.color.font_7, 0, 1, 6, 0, 22, 8, R.color.font_6, 0, 1, 14, 1, 15, R.color.font_7, 1, 1, 15, 8, R.color.font_17, R.color.font_17, R.color.font_17, 10};
    private int[] theme_6 = {10, 0, 40, 11, R.color.font_39, 1, 3, 0, -1, 1, 16, 10, R.color.font_10, 0, -1, 18, 0, 28, 11, R.color.font_10, 0, 1, 15, 0, 19, R.color.font_12, 2, 0, 0, 30, R.color.font_10, R.color.transparent, R.color.transparent, 3};
    private int[] theme_7 = {9, 0, 23, 15, R.color.font_0, 1, 1, 0, 18, 1, 16, 12, R.color.font_0, 0, 1, 6, 1, 16, 10, R.color.font_0, 0, 1, 11, 3, 13, R.color.black_trsprnt_20, 2, 0, 7, 28, R.color.transparent, R.color.transparent, R.color.siren, 2};
    private int[] theme_8 = {4, 0, 45, 11, R.color.font_7, 0, 1, 0, 2, 0, 24, 11, R.color.font_3, 0, 1, 3, 0, 24, 10, R.color.font_0, 0, 1, 15, 3, 15, R.color.andryBlue, 1, 0, 0, 5, R.color.gold, R.color.transparent, R.color.transparent, 1};
    private int[] theme_9 = {8, 0, 34, 10, R.color.font_15, 1, 8, 0, 20, 1, 32, 7, R.color.font_13, 0, 1, 6, 0, 22, 11, R.color.font_3, 0, 1, 19, 3, 18, R.color.font_16, 2, 0, 17, 3, R.color.gold, R.color.transparent, R.color.transparent, 1};
    private int[] theme_10 = {11, 0, 30, 10, R.color.font_10, 1, 2, 0, 6, 1, 17, 10, R.color.font_6, 0, 1, 3, 0, 22, 9, R.color.font_9, 0, 1, 16, 0, 20, R.color.font_0, 0, 0, 10, 12, R.color.font_0, R.color.font_0, R.color.font_0, 0};
    private int[] theme_11 = {2, 0, 25, 10, R.color.font_0, 1, 4, 0, 17, 0, 19, 11, R.color.font_0, 1, 1, -1, 0, 16, 10, R.color.font_0, 0, 1, 21, 1, 18, R.color.font_0, 0, 0, 60, 6, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] theme_12 = {8, 0, 23, 13, R.color.white, 1, 2, 0, -1, 1, 16, 10, R.color.white, 0, -1, 2, 0, 16, 10, R.color.white, 0, -1, 10, 3, 14, R.color.grey, 1, 1, 0, 40, R.color.transparent, R.color.transparent, R.color.transparent, 1};
    private int[] theme_13 = {11, 0, 24, 10, R.color.font_0, 0, 3, 1, 25, 1, 14, 10, R.color.font_0, 0, 0, 5, 0, 16, 10, R.color.font_0, 0, 0, -1, 0, 10, R.color.font_0, 1, 0, 0, 18, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] theme_14 = {10, 0, 29, 11, R.color.font_0, 0, 3, 0, 5, 1, 15, 11, R.color.font_0, 0, 1, 5, 0, 15, 10, R.color.font_0, 0, 1, -1, 0, 10, R.color.font_0, 2, 0, 5, 22, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] theme_15 = {11, 0, 30, 10, R.color.font_10, 0, 2, 1, 1, 1, 21, 12, R.color.font_7, 0, -1, -1, 0, 22, 11, R.color.font_0, 0, 2, 4, 3, 16, R.color.font_0, 1, 0, 0, 27, R.color.dv_brown_half_50, R.color.transparent, R.color.transparent, 1};
    ArrayList<int[]> theme_ArrayLsit = new ArrayList<>();
    private int[] themeZubri_Z = {8, 0, 26, 10, R.color.font_0, 1, 5, 0, -1, 1, 15, 10, R.color.font_0, 0, -1, -1, 0, 11, 10, R.color.font_0, 0, -1, -1, 3, 15, R.color.black_trsprnt_40, 0, 0, 0, 15, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] themeZubri_0 = {8, 0, 23, 13, R.color.font_0, 0, 8, 1, -1, 1, 11, 10, R.color.font_0, 0, 1, -1, 0, 13, 10, R.color.font_0, 0, -1, -1, 3, 15, R.color.black_trsprnt_40, 0, 0, 0, 0, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] themeZubri_1 = {2, 0, 30, 10, R.color.font_7, 1, 8, 0, -1, 1, 12, 10, R.color.font_1, 0, 2, 2, 0, 20, 10, R.color.font_11, 0, -1, 11, 1, 17, R.color.black_trsprnt_60, 2, 2, 0, 1, R.color.font_7, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_2 = {10, 0, 33, 13, R.color.font_10, 1, 3, 0, 15, 0, 24, 10, R.color.font_9, 1, -1, 3, 0, 24, 10, R.color.font_10, 0, -1, 21, 0, 17, R.color.font_10, 2, 0, 0, 9, R.color.dividerC_def, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_4 = {11, 0, 24, 10, R.color.font_10, 0, 6, 1, 1, 1, 14, 12, R.color.font_7, 0, -1, -1, 0, 16, 9, R.color.font_0, 0, -1, 4, 3, 14, R.color.font_0, 1, 0, 0, 9, R.color.dv_brown_half_50, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_5 = {8, 0, 28, 10, R.color.font_16, 0, 7, 0, 3, 1, 20, 9, R.color.font_7, 0, -1, 6, 0, 22, 8, R.color.font_6, 0, -1, 14, 1, 15, R.color.font_7, 1, 1, 0, 8, R.color.font_17, R.color.font_17, R.color.font_17, 10};
    private int[] themeZubri_6 = {3, 0, 40, 11, R.color.font_39, 1, 7, 0, -1, 1, 16, 10, R.color.font_10, 0, -1, 18, 0, 28, 11, R.color.font_10, 0, -1, 15, 0, 19, R.color.font_12, 2, 0, 0, 30, R.color.font_10, R.color.transparent, R.color.transparent, 3};
    private int[] themeZubri_7 = {12, 0, 23, 15, R.color.font_0, 1, 1, 0, 18, 1, 16, 12, R.color.font_0, 0, -1, 6, 1, 16, 10, R.color.font_0, 0, -1, 11, 3, 13, R.color.black_trsprnt_20, 2, 0, 0, 28, R.color.transparent, R.color.transparent, R.color.siren, 2};
    private int[] themeZubri_8 = {3, 0, 45, 11, R.color.font_7, 0, 1, 0, 2, 0, 24, 11, R.color.font_3, 0, -1, 3, 0, 24, 10, R.color.font_0, 0, -1, 15, 3, 15, R.color.andryBlue, 1, 0, 0, 5, R.color.gold, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_9 = {3, 0, 34, 10, R.color.font_15, 1, 1, 0, 20, 1, 32, 7, R.color.font_13, 0, -1, 6, 0, 22, 11, R.color.font_3, 0, -1, 19, 3, 18, R.color.font_16, 2, 0, 0, 3, R.color.gold, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_10 = {13, 0, 30, 10, R.color.font_10, 1, 2, 0, 6, 1, 17, 10, R.color.font_6, 0, -1, 3, 0, 22, 9, R.color.font_9, 0, -1, 16, 0, 20, R.color.font_0, 0, 0, 0, 12, R.color.font_0, R.color.font_0, R.color.font_0, 0};
    private int[] themeZubri_11 = {5, 0, 25, 10, R.color.font_0, 0, 2, 0, 17, 0, 19, 11, R.color.font_0, 1, -1, -1, 0, 16, 10, R.color.font_0, 0, -1, 21, 1, 18, R.color.font_0, 0, 0, 0, 6, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] themeZubri_12 = {13, 0, 23, 13, R.color.white, 1, 2, 0, -1, 1, 16, 10, R.color.white, 0, -1, 2, 0, 16, 10, R.color.white, 0, -1, 10, 3, 14, R.color.grey, 1, 1, 0, 40, R.color.transparent, R.color.transparent, R.color.transparent, 1};
    private int[] themeZubri_13 = {11, 0, 24, 10, R.color.font_0, 0, 3, 1, 25, 1, 14, 10, R.color.font_0, 0, -1, 5, 0, 16, 10, R.color.font_0, 0, -1, -1, 0, 10, R.color.font_0, 1, 0, 0, 18, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] themeZubri_14 = {10, 0, 29, 11, R.color.font_0, 0, 3, 0, 5, 1, 15, 11, R.color.font_0, 0, -1, 5, 0, 15, 10, R.color.font_0, 0, -1, -1, 0, 10, R.color.font_0, 2, 0, 0, 22, R.color.dividerC_def, R.color.dividerC_LR, R.color.dividerC_LR, 1};
    private int[] themeZubri_15 = {11, 0, 30, 10, R.color.font_10, 0, 2, 1, 1, 1, 21, 12, R.color.font_7, 0, -1, -1, 0, 22, 11, R.color.font_0, 0, -1, 4, 3, 16, R.color.font_0, 1, 0, 0, 27, R.color.dv_brown_half_50, R.color.transparent, R.color.transparent, 1};

    private boolean setBoolean(int i) {
        return i == 1;
    }

    public ThemeFontsConfig(Context context) {
        this.ctx = context;
        this.sp_Menu = PreferenceManager.getDefaultSharedPreferences(context);
        makeThemelist();
    }

    public ThemeFontsConfig(Context context, String str) {
        this.ctx = context;
        this.sp_Menu = context.getSharedPreferences(str, 0);
        if (str.equals("pref_Quran_Zubri")) {
            makeThemelist_Zubri();
        } else {
            makeThemelist();
        }
    }

    public void quranImagesSwitch() {
        boolean z = this.sp_Menu.getBoolean(SettingsVisibility.PNG_AYA_VIS, false);
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        if (z) {
            edit.putBoolean(SettingsVisibility.PNG_AYA_VIS, false);
            showToast("Изображения отключены");
        } else {
            if (!new File(AppFolders.getPath_vaiQuran(this.ctx) + "png/70_22.png").exists()) {
                Intent intent = new Intent();
                intent.setClass(this.ctx, DownloadBoxFragment.class).putExtra("openFrag", 2);
                this.ctx.startActivity(intent);
            } else {
                edit.putBoolean(SettingsVisibility.PNG_AYA_VIS, true);
                showToast("Изображения Включены");
            }
        }
        edit.apply();
    }

    public void dayNightSwitch() {
        dayNightSwitch(true);
    }

    public void dayNightSwitch(boolean z) {
        this.isResDrawBack = z;
        this.nightRead = this.sp_Menu.getBoolean(KEY_NIGHT_MODE, false);
        if (this.nightRead) {
            setDAY();
        } else {
            setNIGHT();
        }
    }

    public void setNIGHT() {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putBoolean("Group_Loading", true);
        edit.apply();
        edit.putBoolean(KEY_NIGHT_MODE, true);
        edit.putBoolean("dynamicTheme", false);
        saveFontsFonToBuffer(edit, SKEY_DAY);
        int i = this.sp_Menu.getInt("Buf_colorFont_arab_night", NIGH_FONT_COLOR);
        int i2 = this.sp_Menu.getInt("Buf_colorFont_Perevod_night", NIGH_FONT_COLOR_PEREVOD);
        int i3 = this.sp_Menu.getInt("Buf_colorFont_Trans_night", NIGH_FONT_COLOR);
        int i4 = this.sp_Menu.getInt("Buf_colorFont_Numerator_night", NIGH_FONT_COLOR);
        if (this.isResDrawBack) {
            edit.putString(QuickBackgroundActivity.KEY_FON, this.sp_Menu.getString("Buf_fon_listmix_night", "listmix_back_night"));
        } else {
            edit.putInt(QuickBackgroundActivity.KEY_FON, this.sp_Menu.getInt("Buf_fon_listmix_night", QuickBackgroundActivity.NIGHT_BACK_COLOR));
        }
        edit.putInt(SettingsFonts.COLOR_KEY_ARAB, i);
        edit.putInt(SettingsFonts.COLOR_KEY_PEREVOD, i2);
        edit.putInt(SettingsFonts.COLOR_KEY_TAFSIR, i3);
        edit.putInt("colorFont_Numerator", i4);
        edit.apply();
        edit.putBoolean("Group_Loading", false);
        edit.apply();
    }

    private void showToast(String str) {
        new ToastBar(this.ctx, str, 80, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
    }

    public void setDAY() {
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putBoolean("Group_Loading", true);
        edit.apply();
        edit.putBoolean(KEY_NIGHT_MODE, false);
        saveFontsFonToBuffer(edit, SKEY_NIGHT);
        edit.putBoolean("dynamicTheme", this.sp_Menu.getBoolean("Buf_dynamicTheme_day", false));
        int i = this.sp_Menu.getInt("Buf_colorFont_arab_day", DAY_FONT_COLOR);
        int i2 = this.sp_Menu.getInt("Buf_colorFont_Perevod_day", DAY_FONT_COLOR);
        int i3 = this.sp_Menu.getInt("Buf_colorFont_Trans_day", DAY_FONT_COLOR);
        int i4 = this.sp_Menu.getInt("Buf_colorFont_Numerator_day", DAY_FONT_COLOR);
        if (this.isResDrawBack) {
            edit.putString(QuickBackgroundActivity.KEY_FON, this.sp_Menu.getString("Buf_fon_listmix_day", "back_0"));
        } else {
            edit.putInt(QuickBackgroundActivity.KEY_FON, this.sp_Menu.getInt("Buf_fon_listmix_day", QuickBackgroundActivity.DAY_BACK_COLOR));
        }
        edit.putInt(SettingsFonts.COLOR_KEY_ARAB, i);
        edit.putInt(SettingsFonts.COLOR_KEY_PEREVOD, i2);
        edit.putInt(SettingsFonts.COLOR_KEY_TAFSIR, i3);
        edit.putInt("colorFont_Numerator", i4);
        edit.apply();
        edit.putBoolean("Group_Loading", false);
        edit.apply();
    }

    private void saveFontsFonToBuffer(SharedPreferences.Editor editor, String str) {
        int i = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_ARAB, DAY_FONT_COLOR);
        int i2 = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_PEREVOD, DAY_FONT_COLOR);
        int i3 = this.sp_Menu.getInt(SettingsFonts.COLOR_KEY_TAFSIR, DAY_FONT_COLOR);
        int i4 = this.sp_Menu.getInt("colorFont_Numerator", DAY_FONT_COLOR);
        editor.putInt("Buf_colorFont_arab" + str, i);
        editor.putInt("Buf_colorFont_Perevod" + str, i2);
        editor.putInt("Buf_colorFont_Trans" + str, i3);
        editor.putInt("Buf_colorFont_Numerator" + str, i4);
        if (this.isResDrawBack) {
            editor.putString("Buf_fon_listmix" + str, this.sp_Menu.getString(QuickBackgroundActivity.KEY_FON, "back_0"));
        } else {
            editor.putInt("Buf_fon_listmix" + str, this.sp_Menu.getInt(QuickBackgroundActivity.KEY_FON, ViewCompat.MEASURED_STATE_MASK));
        }
        editor.putBoolean("Buf_dynamicTheme" + str, this.sp_Menu.getBoolean("dynamicTheme", false));
    }

    public void chageTheme(int i) {
        int[] iArr = this.theme_ArrayLsit.get(i);
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putBoolean("Group_Loading", true);
        edit.apply();
        edit.putBoolean(KEY_NIGHT_MODE, false);
        edit.putString(SettingsFonts.FONT_KEY_ARAB, "fonts/Quran_" + iArr[0] + ".ttf");
        edit.putInt(SettingsFonts.TYPEFONT_KEY_ARAB, iArr[1]);
        edit.putInt(SettingsFonts.SIZE_KEY_ARAB, iArr[2]);
        edit.putInt(SettingsFonts.INTERVAL_KEY_ARAB, iArr[3]);
        edit.putInt(SettingsFonts.COLOR_KEY_ARAB, ContextCompat.getColor(this.ctx, iArr[4]));
        inCentre("Arab", iArr[5], edit);
        mushafQuran(iArr[6], edit);
        edit.putBoolean("ArabReshapeChb", iArr[7] == 1);
        edit.putString(SettingsFonts.FONT_KEY_PEREVOD, opredilSysFontRU(iArr[8]));
        edit.putInt(SettingsFonts.TYPEFONT_KEY_PEREVOD, iArr[9]);
        edit.putInt(SettingsFonts.SIZE_KEY_PEREVOD, iArr[10]);
        edit.putInt(SettingsFonts.INTERVAL_KEY_PEREVOD, iArr[11]);
        edit.putInt(SettingsFonts.COLOR_KEY_PEREVOD, ContextCompat.getColor(this.ctx, iArr[12]));
        inCentre("Perevod", iArr[13], edit);
        smislPerevod(iArr[14], edit);
        edit.putString(SettingsFonts.FONT_KEY_TAFSIR, opredilSysFontRU(iArr[15]));
        edit.putInt(SettingsFonts.TYPEFONT_KEY_TAFSIR, iArr[16]);
        edit.putInt(SettingsFonts.SIZE_KEY_TAFSIR, iArr[17]);
        edit.putInt(SettingsFonts.INTERVAL_KEY_TAFSIR, iArr[18]);
        edit.putInt(SettingsFonts.COLOR_KEY_TAFSIR, ContextCompat.getColor(this.ctx, iArr[19]));
        inCentre("Trans", iArr[20], edit);
        tafsir(iArr[21], edit);
        edit.putString(SettingsFonts.FONT_KEY_NUMERATOR, FontNumerator(iArr[22]));
        edit.putInt("typeFont_Numerator", iArr[23]);
        edit.putInt("sizeFont_Numerator", iArr[24]);
        edit.putInt("colorFont_Numerator", ContextCompat.getColor(this.ctx, iArr[25]));
        edit.putInt("NumeratorCentre", iArr[26]);
        edit.putBoolean("Style_Number_Arabic", setBoolean(iArr[27]));
        edit.putInt(SettingsFonts.FONT_KEY_INDENT_GROUP, iArr[28]);
        edit.putString(QuickBackgroundActivity.KEY_FON, "back_" + iArr[29]);
        edit.putInt("colorDividerCentr", ContextCompat.getColor(this.ctx, iArr[30]));
        edit.putInt("colorDividerLeft", ContextCompat.getColor(this.ctx, iArr[31]));
        edit.putInt("colorDividerRight", ContextCompat.getColor(this.ctx, iArr[32]));
        edit.putInt("heightDivider", iArr[33]);
        edit.putInt("number_theme", i);
        edit.apply();
        edit.putBoolean("Group_Loading", false);
        edit.apply();
    }

    private void inCentre(String str, int i, SharedPreferences.Editor editor) {
        editor.putInt(str + "Centre", i);
        editor.putBoolean(str + "CentreBOOLEAN", i == 1);
    }

    private String opredilSysFontRU(int i) {
        if (i < 0) {
            return "";
        }
        return "fonts/Ru_" + i + ".ttf";
    }

    private String FontNumerator(int i) {
        if (i > 100) {
            return "fonts/Quran_" + (i - 100) + ".ttf";
        }
        if (!(i < 100) || !(i > 0)) {
            return "";
        }
        return "fonts/Ru_" + i + ".ttf";
    }

    private void mushafQuran(int i, SharedPreferences.Editor editor) {
        if (i == 0) {
            return;
        }
        if (i == -1) {
            editor.putBoolean(SettingsVisibility.ARAB_VIS, false);
            return;
        }
        String str = null;
        if (i == 1) {
            str = DialogMushaf.Mushaf.Q_UTHMAN.key;
        } else if (i == 2) {
            str = DialogMushaf.Mushaf.Q_UTHMAN_ME.key;
        } else if (i == 3) {
            str = DialogMushaf.Mushaf.Q_SIMPLE_EXCH.key;
        } else if (i == 4) {
            str = DialogMushaf.Mushaf.Q_TURKI.key;
        } else if (i == 5) {
            str = DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key;
        } else if (i == 6) {
            str = DialogMushaf.Mushaf.QW_WORDS.key;
            DialogMushaf.setDefWordChtec(this.ctx, this.sp_Menu, editor);
        } else if (i == 7) {
            str = DialogMushaf.Mushaf.QW_WORDS_TJVD.key;
            DialogMushaf.setDefWordChtec(this.ctx, this.sp_Menu, editor);
        } else if (i == 8) {
            str = DialogMushaf.Mushaf.QW_WORDS_TRANS.key;
            DialogMushaf.setDefWordChtec(this.ctx, this.sp_Menu, editor);
        }
        editor.putBoolean(SettingsVisibility.ARAB_VIS, true);
        editor.putString("Choose_Quran_text", str);
    }

    private void smislPerevod(int i, SharedPreferences.Editor editor) {
        if (i == 0) {
            return;
        }
        if (i == -1) {
            editor.putBoolean(SettingsVisibility.TRANSLATE_VIS, false);
            return;
        }
        String str = null;
        if (i == 1) {
            str = DialogMushaf.Mushaf.P_KULIEV_OLD.key;
        } else if (i == 2) {
            str = DialogMushaf.Mushaf.P_ADEL.key;
        } else if (i == 3) {
            str = DialogMushaf.Mushaf.P_KULIEV_OLD.key;
        }
        editor.putBoolean(SettingsVisibility.TRANSLATE_VIS, true);
        editor.putString("Choose_Perevod", str);
    }

    private void tafsir(int i, SharedPreferences.Editor editor) {
        if (i == 0) {
            return;
        }
        if (i == -1) {
            editor.putBoolean(SettingsVisibility.TAFSIR_VIS, false);
            return;
        }
        String str = i == 1 ? DialogMushaf.Mushaf.T_SAADI_RU.key : null;
        if (i == 2) {
            str = DialogMushaf.Mushaf.T_SAADI_AR.key;
        }
        editor.putBoolean(SettingsVisibility.TAFSIR_VIS, true);
        editor.putString("Choose_Tafsir", str);
    }

    private void makeThemelist() {
        this.theme_ArrayLsit.add(this.theme_0);
        this.theme_ArrayLsit.add(this.theme_1);
        this.theme_ArrayLsit.add(this.theme_2);
        this.theme_ArrayLsit.add(this.theme_3);
        this.theme_ArrayLsit.add(this.theme_4);
        this.theme_ArrayLsit.add(this.theme_5);
        this.theme_ArrayLsit.add(this.theme_6);
        this.theme_ArrayLsit.add(this.theme_7);
        this.theme_ArrayLsit.add(this.theme_8);
        this.theme_ArrayLsit.add(this.theme_9);
        this.theme_ArrayLsit.add(this.theme_10);
        this.theme_ArrayLsit.add(this.theme_11);
        this.theme_ArrayLsit.add(this.theme_12);
        this.theme_ArrayLsit.add(this.theme_13);
        this.theme_ArrayLsit.add(this.theme_14);
        this.theme_ArrayLsit.add(this.theme_15);
    }

    private void makeThemelist_Zubri() {
        this.theme_ArrayLsit.add(this.themeZubri_Z);
        this.theme_ArrayLsit.add(this.themeZubri_0);
        this.theme_ArrayLsit.add(this.themeZubri_1);
        this.theme_ArrayLsit.add(this.themeZubri_2);
        this.theme_ArrayLsit.add(this.themeZubri_4);
        this.theme_ArrayLsit.add(this.themeZubri_5);
        this.theme_ArrayLsit.add(this.themeZubri_6);
        this.theme_ArrayLsit.add(this.themeZubri_7);
        this.theme_ArrayLsit.add(this.themeZubri_8);
        this.theme_ArrayLsit.add(this.themeZubri_9);
        this.theme_ArrayLsit.add(this.themeZubri_10);
        this.theme_ArrayLsit.add(this.themeZubri_11);
        this.theme_ArrayLsit.add(this.themeZubri_12);
        this.theme_ArrayLsit.add(this.themeZubri_13);
        this.theme_ArrayLsit.add(this.themeZubri_14);
        this.theme_ArrayLsit.add(this.themeZubri_15);
    }
}
