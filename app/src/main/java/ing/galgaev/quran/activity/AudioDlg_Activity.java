package ing.galgaev.quran.activity;

import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.fragment.app.FragmentManager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QuranChteciListChooseAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.common.PlayQuran_Visual;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.dialog.DialogSelectAudioTranslate;
import ing.galgaev.quran.dialog.DialogSoundFX;
import ing.galgaev.quran.dialog.DialogSoundPWRFX;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.menu.MenuF_Audio;
import ing.galgaev.quran.menu.MenuMAIN;
import ing.galgaev.quran.menu.MenuSoundActivity;
import ing.galgaev.quran.menu.MenuSoundFragment_Audio;
import ing.galgaev.quran.objects.ChtecObj;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class AudioDlg_Activity extends AppCompatActivity implements View.OnClickListener {
    public static final String AUTO_INTERVAL_CHTEC = "Dynamic_chtec";
    public static final int[] CHTECI_WORDS_INDX = {1, 2, 3, 9, 10, 11, 12, 17, 18, 23, 24, 28, 30, 31, 41, 42, 43, 44, 45, 59, 60};
    public static final int DEFAULT_BEZiNTRVL_INDX = 17;
    public static final String DEFAULT_CHTEC_BEZiNTRVL = "nasser_bin_ali_alqatami";
    public static final String DEFAULT_CHTEC_INTERVAL = "Alafasy_128kbps";
    public static final int DEFAULT_INTERVAL_INDX = 17;
    public static final String IS_BEZiNTERVAL_MODE = "Bez_intervalnoe_chtenie";
    public static final String IZBRANNIE_CHTECI = "stars_interval";
    public static final String PLAYER_CHTEC_MODE = "mp_chtec_mode";
    public static final String PLAY_AFTER_NEXT_SURA = "GoToNextSura";
    public static final String PLAY_RANDOM_STARS = "StarDynamChtec";
    public static final int QIRAAT_DEFAULT = 1;
    public static final String QIRAAT_QURAN_VER = "Qiraat";
    public static final int QIRAAT_WARSH = 6;
    public static final String QIRAAT_WARSH_CHTEC_HADDAD = "ahmad_al_haddad";
    public static final String SELECTED_CHTEC_BEZiNTRVL = "SelectedChtecBezintrvl";
    public static final String SELECTED_CHTEC_BEZiNTRVL_INDX = "Indx_Chtec_Bezintrvl";
    public static final String SELECTED_CHTEC_INTERVAL = "SelectedChtecInterval";
    public static final String SELECTED_CHTEC_INTRVL_INDX = "Indx_Chtec_Interval";
    public static final String SELECTED_TEXT_TRANSLATE = "SelectedTRANSLATE";
    public static final String SELECTED_TEXT_TRANSLATE_TAFSIR = "SelectedTRANSLATE_Tafsir";
    public static final String SHOW_STARS = "is_chteci_sorting";
    public static final String STARTS_BEZiNTRVL = "stars_bez_interval";
    public static final String TEXT_TRANSLATE_NEW = "ru_new_ver";
    public static final String TEXT_TRANSLATE_OLD = "ru_old_ver";
    public static final String TEXT_TRANS_TAFSIR_NEW = "ru_tafsir_new_ver";
    public static final String TEXT_TRANS_TAFSIR_OLD = "ru_tafsir_old_ver";
    public static final String VERSION_BASMALLA = "basmaLlah_ver";
    private static final String WHAT_PLAYER_PREF = "otKogoPrishel";
    QuranChteciListChooseAdapter adapter;
    private ImageView btEffects;
    private ImageView btInterval;
    private ImageView btMpChtechMode;
    private ImageView btMpTranslate;
    private ImageView btSettings;
    private ImageView btSort;
    private ImageView btVolume;
    private int child_ID;
    private String chtecKorana_adr;
    DialogSoundFX dlgFX;
    DialogSoundPWRFX dlgPowerFX;
    DialogSelectAudioTranslate dlgTransDictor;
    DialogSoundVolume dlgVolume;
    FragmentManager fragManager;
    private int group_ID;
    private int indx_Cthec;
    private boolean isBez_interval;
    private boolean isDynamic_chtec;
    private boolean isMushafWords;
    private boolean isShowOnlyStar;
    private boolean isStarDynamChtech;
    ListView lvMain;
    private int mpPlayerChtecMode;
    private int nomerAyaInt;
    private int nomerSuriInt;
    private String prishol_Ot;
    private SharedPreferences sPref;
    ArrayList<Integer> wordsChteciIndx;
    private final int MP_ONE_CHTEC = 1;
    private final int MP_STARS_RANDOM = 2;
    private final int MP_AI_RANDOM = 3;

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        getWindow().setBackgroundDrawable(new ColorDrawable(0));
        this.fragManager = getSupportFragmentManager();
        this.dlgVolume = new DialogSoundVolume();
        this.dlgFX = new DialogSoundFX();
        this.dlgTransDictor = new DialogSelectAudioTranslate();
        setContentView(R.layout.chtec_listview_star_main);
        FrameLayout frameLayout = (FrameLayout) findViewById(R.id.FL_back);
        this.prishol_Ot = getIntent().getStringExtra("otKogoPrishel");
        Log.d(DB_GBookmarks.LOG_TAG, "AudioDlg_Activity prishol_Ot " + this.prishol_Ot);
        this.sPref = getSharedPreferences(this.prishol_Ot, 0);
        loadSpref();
        this.btInterval = (ImageView) findViewById(R.id.mp_Interval);
        this.btInterval.setOnClickListener(this);
        this.btMpTranslate = (ImageView) findViewById(R.id.mp_chooseTranslates);
        this.btMpTranslate.setOnClickListener(this);
        this.btMpTranslate.setVisibility(8);
        this.btSort = (ImageView) findViewById(R.id.mp_Sort);
        this.btSort.setOnClickListener(this);
        this.btMpChtechMode = (ImageView) findViewById(R.id.mp_randomStars);
        this.btMpChtechMode.setOnClickListener(this);
        this.btSettings = (ImageView) findViewById(R.id.mp_settings);
        this.btSettings.setOnClickListener(this);
        this.btVolume = (ImageView) findViewById(R.id.mp_volume);
        this.btVolume.setOnClickListener(this);
        this.btVolume.setVisibility(8);
        this.btEffects = (ImageView) findViewById(R.id.mp_fx);
        this.btEffects.setOnClickListener(this);
        this.btEffects.setVisibility(8);
        String str = this.prishol_Ot;
        if (str == null || str.equals(PlayQuran_ListMiX.PREF_AUDIO_LISTMiX)) {
            frameLayout.setBackgroundResource(R.color.windowBackground);
        } else if (this.prishol_Ot.equals(PlayQuran_Visual.QURAN_VISUAL_PLAYER_PREF)) {
            frameLayout.setBackgroundResource(R.color.aslan_theme_color_trsprnt_50);
        } else if (this.prishol_Ot.equals("pref_Quran_Zubri") | this.prishol_Ot.equals(Quran_Groups_Content_Activity.QURAN_GROUPS)) {
            this.btEffects.setVisibility(0);
            this.dlgPowerFX = new DialogSoundPWRFX();
            frameLayout.setBackgroundResource(R.color.windowBackground);
            this.btInterval.setVisibility(8);
            if (this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN.key).contains(DialogMushaf.Mushaf.QW_WORDS.name())) {
                this.isMushafWords = true;
                this.wordsChteciIndx = createWordsChteciList();
                this.btMpChtechMode.setVisibility(8);
                findViewById(R.id.tvMpWBW).setVisibility(0);
            }
        }
        if (this.isBez_interval) {
            this.btInterval.setImageResource(R.drawable.ic_menu_mp_interval_bez_white_24dp);
            this.btInterval.setBackgroundResource(R.drawable.mp_back_bezinterval);
            this.btVolume.setVisibility(0);
            this.btEffects.setVisibility(0);
            this.btMpTranslate.setVisibility(0);
        }
        if (this.isShowOnlyStar) {
            this.btSort.setImageResource(R.drawable.ic_menu_star_full_white_24dp);
        }
        if (this.mpPlayerChtecMode == 2) {
            this.btMpChtechMode.setImageResource(R.drawable.ic_menu_mp_chtec_play_stars_white_24dp);
        }
        if (this.mpPlayerChtecMode == 3) {
            this.btMpChtechMode.setImageResource(R.drawable.ic_menu_mp_chtec_play_robot_white_24dp);
        }
        this.lvMain = (ListView) findViewById(R.id.lv_Chteci);
        this.lvMain.setChoiceMode(1);
        ArrayList<ChtecObj> makeChteciSpisok = makeChteciSpisok(this.isShowOnlyStar);
        if (this.isShowOnlyStar && makeChteciSpisok.size() == 1) {
            new VaiToast(this, "У вас нет ★ чтецов, отключаю ☆ сортировку, пока вы их не добавите", 17, 0);
            makeChteciSpisok = makeChteciSpisok(false);
        }
        this.adapter = new QuranChteciListChooseAdapter(this, this.sPref, this.isBez_interval, makeChteciSpisok, this.prishol_Ot);
        this.lvMain.setAdapter((ListAdapter) this.adapter);
        this.lvMain.setSelection(this.indx_Cthec);
    }

    public static ArrayList<Integer> createWordsChteciList() {
        ArrayList<Integer> arrayList = new ArrayList<>();
        int i = 0;
        while (true) {
            int[] iArr = CHTECI_WORDS_INDX;
            if (i >= iArr.length) {
                return arrayList;
            }
            arrayList.add(Integer.valueOf(iArr[i]));
            i++;
        }
    }

    private void loadSpref() {
        this.isShowOnlyStar = this.sPref.getBoolean(SHOW_STARS, false);
        this.isBez_interval = this.sPref.getBoolean(IS_BEZiNTERVAL_MODE, true);
        this.mpPlayerChtecMode = this.sPref.getInt(PLAYER_CHTEC_MODE, 1);
        if (this.isBez_interval) {
            Log.d(DB_GBookmarks.LOG_TAG, "Безинтервальный режим Загрузка");
            this.chtecKorana_adr = this.sPref.getString(SELECTED_CHTEC_BEZiNTRVL, DEFAULT_CHTEC_BEZiNTRVL);
            this.isDynamic_chtec = false;
        } else {
            Log.d(DB_GBookmarks.LOG_TAG, "Интервальный режим");
            this.chtecKorana_adr = this.sPref.getString(SELECTED_CHTEC_INTERVAL, DEFAULT_CHTEC_INTERVAL);
            this.isDynamic_chtec = this.sPref.getBoolean(AUTO_INTERVAL_CHTEC, false);
            this.isStarDynamChtech = this.sPref.getBoolean(PLAY_RANDOM_STARS, false);
        }
    }

    private ArrayList<ChtecObj> makeChteciSpisok(boolean z) {
        int i;
        int i2;
        Set<String> stringSet;
        String str;
        String str2;
        if (this.isBez_interval) {
            i = R.array.chteci_timings_title_lv;
            i2 = R.array.chteci_value_bezinterval;
            stringSet = this.sPref.getStringSet(STARTS_BEZiNTRVL, new LinkedHashSet());
            this.indx_Cthec = this.sPref.getInt(SELECTED_CHTEC_BEZiNTRVL_INDX, 15);
        } else {
            i = R.array.chteci_title_lv;
            i2 = R.array.chteci_value;
            boolean z2 = this.isMushafWords;
            stringSet = this.sPref.getStringSet(IZBRANNIE_CHTECI, new LinkedHashSet());
            this.indx_Cthec = this.sPref.getInt(SELECTED_CHTEC_INTRVL_INDX, 17);
        }
        String[] stringArray = getResources().getStringArray(i);
        String[] stringArray2 = getResources().getStringArray(i2);
        ArrayList<ChtecObj> arrayList = new ArrayList<>();
        int length = stringArray.length;
        String[] stringArray3 = getResources().getStringArray(R.array.chteci_incomplete_timings_title_lv);
        String[] stringArray4 = getResources().getStringArray(R.array.chteci_incomplete_value_bezinterval);
        if (this.isBez_interval) {
            length += stringArray3.length;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Количество чтецов =  " + stringArray.length);
        int i3 = 0;
        while (i3 < length) {
            if (i3 < stringArray.length) {
                str = stringArray[i3];
                str2 = stringArray2[i3];
            } else {
                str = stringArray3[i3 - stringArray.length];
                str2 = stringArray4[i3 - stringArray.length];
            }
            ChtecObj chtecObj = new ChtecObj();
            chtecObj.setValue(str2);
            chtecObj.setTitle(str);
            chtecObj.setIndxPos(i3);
            if (stringSet.contains(String.valueOf(i3))) {
                chtecObj.setSelected(true);
            }
            if (this.isMushafWords && this.wordsChteciIndx.contains(Integer.valueOf(i3)) && z && chtecObj.isSelected()) {
                arrayList.add(chtecObj);
            } else if (!z && this.isMushafWords && this.wordsChteciIndx.contains(Integer.valueOf(i3))) {
                arrayList.add(chtecObj);
            }
            if (!this.isMushafWords) {
                if (z) {
                    if (chtecObj.isSelected() | (i3 == this.indx_Cthec)) {
                        arrayList.add(chtecObj);
                    }
                }
                if (!z) {
                    arrayList.add(chtecObj);
                }
            }
            i3++;
        }
        return arrayList;
    }

    private void interval() {
        this.isBez_interval = !this.isBez_interval;
        if (this.isBez_interval) {
            this.btInterval.setImageResource(R.drawable.ic_menu_mp_interval_bez_white_24dp);
            this.btInterval.setBackgroundResource(R.drawable.mp_back_bezinterval);
            saveStateInPref(IS_BEZiNTERVAL_MODE, true);
            setChanges("<b>Безинтервальный</b> режим<br/><small>(доступны Смыслы, Тафсир)");
            this.btVolume.setVisibility(0);
            this.btEffects.setVisibility(0);
            this.btMpTranslate.setVisibility(0);
            mpSimpleMode(false);
            this.lvMain.setSelection(this.indx_Cthec);
            return;
        }
        this.btInterval.setImageResource(R.drawable.ic_menu_mp_interval_white_24dp);
        this.btInterval.setBackgroundResource(R.drawable.mp_back_interval);
        saveStateInPref(IS_BEZiNTERVAL_MODE, false);
        setChanges("<b>Интервальный</b> режим<br/><small>(Больше чтецов)");
        this.btVolume.setVisibility(8);
        this.btEffects.setVisibility(8);
        this.btMpTranslate.setVisibility(8);
        mpSimpleMode(false);
        this.lvMain.setSelection(this.indx_Cthec);
    }

    private void showStars() {
        this.isShowOnlyStar = !this.isShowOnlyStar;
        if (this.isShowOnlyStar) {
            this.btSort.setImageResource(R.drawable.ic_menu_star_full_white_24dp);
            saveStateInPref(SHOW_STARS, true);
            setChanges("<small>Список</small><br/><b>ИЗБРАННЫЕ");
        } else {
            this.btSort.setImageResource(R.drawable.ic_menu_star_white_24dp);
            saveStateInPref(SHOW_STARS, false);
            setChanges("<small>Список</small><br/><b>ВСЕ</b>");
        }
    }

    void setChanges(String str) {
        this.adapter.refreshAdapter(this.isBez_interval, makeChteciSpisok(this.isShowOnlyStar));
        new VaiToast(this, str, 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    private void shuffle() {
        int i = this.isBez_interval ? 2 : 3;
        this.mpPlayerChtecMode++;
        if (this.mpPlayerChtecMode > i) {
            this.mpPlayerChtecMode = 1;
        }
        int i2 = this.mpPlayerChtecMode;
        if (i2 == 1) {
            mpSimpleMode();
        } else if (i2 == 2) {
            mpStarsMode();
        } else if (i2 == 3) {
            mpAutoMode();
        }
    }

    private void mpStarsMode() {
        this.mpPlayerChtecMode = 2;
        SharedPreferences.Editor edit = this.sPref.edit();
        this.btMpChtechMode.setImageResource(R.drawable.ic_menu_mp_chtec_play_stars_white_24dp);
        edit.putBoolean(PLAY_RANDOM_STARS, true);
        edit.putBoolean(AUTO_INTERVAL_CHTEC, false);
        edit.putInt(PLAYER_CHTEC_MODE, 2);
        edit.commit();
        new VaiToast(this, "<small>Плеер</small><br/><b>\"Избранные\"<br/></b>случайный порядок<br/><i>ваших чтецов", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    private void mpAutoMode() {
        this.mpPlayerChtecMode = 3;
        SharedPreferences.Editor edit = this.sPref.edit();
        this.btMpChtechMode.setImageResource(R.drawable.ic_menu_mp_chtec_play_robot_white_24dp);
        saveStateInPref(PLAY_RANDOM_STARS, false);
        saveStateInPref(AUTO_INTERVAL_CHTEC, true);
        edit.putInt(PLAYER_CHTEC_MODE, 3);
        edit.commit();
        new VaiToast(this, "<small>Плеер</small><br/><b>\"АВТО\"</b><br/>(подбор чтецов)", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    private void mpSimpleMode() {
        mpSimpleMode(true);
    }

    private void mpSimpleMode(boolean z) {
        this.mpPlayerChtecMode = 1;
        SharedPreferences.Editor edit = this.sPref.edit();
        this.btMpChtechMode.setImageResource(R.drawable.ic_menu_mp_chtec_play_simple_white_24dp);
        edit.putBoolean(PLAY_RANDOM_STARS, false);
        edit.putBoolean(AUTO_INTERVAL_CHTEC, false);
        edit.putInt(PLAYER_CHTEC_MODE, 1);
        edit.commit();
        if (z) {
            new VaiToast(this, "<small>Плеер</small><br/><b>Выбранный чтец</b><br/><small>(только Один)", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
        }
    }

    private void saveStateInPref(String str, boolean z) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putBoolean(str, z);
        edit.commit();
    }

    private void settings() {
        if (this.prishol_Ot.equals(Quran_Groups_Content_Activity.QURAN_GROUPS)) {
            return;
        }
        Intent intent = new Intent();
        if (this.prishol_Ot.equals(PlayQuran_Visual.QURAN_VISUAL_PLAYER_PREF)) {
            intent.setClass(this, MenuSoundActivity.class);
            intent.putExtra(":android:show_fragment", MenuSoundFragment_Audio.class.getName());
            intent.putExtra(":android:no_headers", true);
        }
        if (this.prishol_Ot.equals(PlayQuran_ListMiX.PREF_AUDIO_LISTMiX)) {
            intent.setClass(this, MenuMAIN.class);
            intent.putExtra(":android:show_fragment", MenuF_Audio.class.getName());
            intent.putExtra(":android:no_headers", true);
        }
        if (this.prishol_Ot.equals("pref_Quran_Zubri")) {
            intent.setClass(this, quran_zubri_pref.class);
        }
        startActivity(intent);
        finish();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.mp_Interval /* 2131296720 */:
                interval();
                break;
            case R.id.mp_Sort /* 2131296721 */:
                showStars();
                break;
            case R.id.mp_chooseTranslates /* 2131296725 */:
                showDialogTranslateVer();
                break;
            case R.id.mp_fx /* 2131296727 */:
                if (this.prishol_Ot.equals("pref_Quran_Zubri") | this.prishol_Ot.equals(Quran_Groups_Content_Activity.QURAN_GROUPS)) {
                    openPowerFXdialog();
                    break;
                } else {
                    showFXdialogAfterPermission();
                    break;
                }
            case R.id.mp_randomStars /* 2131296739 */:
                shuffle();
                break;
            case R.id.mp_settings /* 2131296745 */:
                settings();
                break;
            case R.id.mp_volume /* 2131296749 */:
                Bundle bundle = new Bundle();
                bundle.putString("otKogoPrishel", this.prishol_Ot);
                this.dlgVolume.setArguments(bundle);
                this.dlgVolume.show(this.fragManager, "dlgVolume");
                break;
        }
    }

    public static void switchAudioTranslate(Context context, String str) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(str, 0);
        String str2 = TEXT_TRANSLATE_OLD;
        boolean equals = sharedPreferences.getString(SELECTED_TEXT_TRANSLATE, TEXT_TRANSLATE_OLD).equals(TEXT_TRANSLATE_OLD);
        SharedPreferences.Editor edit = sharedPreferences.edit();
        if (equals) {
            str2 = TEXT_TRANSLATE_NEW;
        }
        edit.putString(SELECTED_TEXT_TRANSLATE, str2);
        edit.apply();
        new VaiToast(context, equals ? "Смыслы. oзвучка 2016 г. - Халяф Джафаров" : "Смыслы. озвучка 2005 г.", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    public void showDialogTranslateVer() {
        Bundle bundle = new Bundle();
        bundle.putString(DialogMushaf.AUDIO_PREF_KEY, this.prishol_Ot);
        this.dlgTransDictor.setArguments(bundle);
        this.dlgTransDictor.show(getSupportFragmentManager(), "dlgTransDictor");
    }

    private void openFXdialog() {
        Bundle bundle = new Bundle();
        bundle.putString("otKogoPrishel", this.prishol_Ot);
        this.dlgFX.setArguments(bundle);
        this.dlgFX.show(this.fragManager, "dlgFX");
    }

    private void openPowerFXdialog() {
        Intent intent = new Intent();
        intent.setClass(this, DialogSoundPWRFX.class);
        intent.putExtra("otKogoPrishel", this.prishol_Ot);
        startActivity(intent);
    }

    void showFXdialogAfterPermission() {
        if (Build.VERSION.SDK_INT >= 23) {
            if (checkCallingOrSelfPermission("android.permission.RECORD_AUDIO") == 0) {
                openFXdialog();
                return;
            } else {
                Toast.makeText(getApplicationContext(), "Аудио эффекты - нужны права на микрофон", 1).show();
                requestPermissions(new String[]{"android.permission.RECORD_AUDIO"}, 101);
                return;
            }
        }
        openFXdialog();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 101) {
            if (iArr[0] == 0) {
                openFXdialog();
            } else {
                Toast.makeText(getApplicationContext(), "Нет прав на микрофон, Аудио эффекты не мог быть задействованы", 0).show();
            }
        }
    }
}
