package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import androidx.fragment.app.FragmentActivity;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.menu.MenuF_Visibility;
import ing.galgaev.quran.saview.VaiToast;
import java.io.File;

/* loaded from: classes.dex */
public class quran_zubri_pref extends FragmentActivity {
    public static final String HIDE_SOME_BT = "hide_bottoms";
    String PNG_file_path;
    private boolean Podkrashivat_chitaemoe;
    private int arabInCentre;
    CheckBox checkCentre;
    CheckBox checkClickWord;
    CheckBox checkDisplay;
    CheckBox checkFollow;
    private CheckBox checkKaretka;
    CheckBox checkMark;
    CheckBox checkPwrOffline;
    CheckBox checkSuperpower;
    CheckBox checkTxtFormating;
    CheckBox checkWordsTadjweed;
    private boolean displayKeepOn;
    private boolean iSledovat_chtec;
    private boolean isClickWord;
    private boolean isQFormat;
    private boolean isSuperPwrOffline;
    private boolean isSuperpowered;
    private boolean isTadjwid;
    private boolean karetkaVisible;
    SharedPreferences sPref;
    private String prishol_Ot = "pref_Quran_Zubri";
    View.OnClickListener checkClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.activity.quran_zubri_pref.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            SharedPreferences.Editor edit = quran_zubri_pref.this.sPref.edit();
            switch (view.getId()) {
                case R.id.cbCentreText /* 2131296402 */:
                    edit.putInt(MenuF_Fonts.POSITION_KEY_ARAB, quran_zubri_pref.this.checkCentre.isChecked() ? 1 : 0);
                    break;
                case R.id.cbClickWord /* 2131296403 */:
                    edit.putBoolean("Clickable_Word", quran_zubri_pref.this.checkClickWord.isChecked());
                    break;
                case R.id.cbDisplay /* 2131296404 */:
                    edit.putBoolean("ScreenOnAlways", quran_zubri_pref.this.checkDisplay.isChecked());
                    break;
                case R.id.cbFollowMan /* 2131296406 */:
                    edit.putBoolean("Sledovat_chtec", quran_zubri_pref.this.checkFollow.isChecked());
                    break;
                case R.id.cbKaretka /* 2131296407 */:
                    edit.putBoolean("karetkaAyaTime", quran_zubri_pref.this.checkKaretka.isChecked());
                    break;
                case R.id.cbMarkingText /* 2131296408 */:
                    edit.putBoolean("Podkrashivat_za_chtecom", quran_zubri_pref.this.checkMark.isChecked());
                    break;
                case R.id.cbSuperpowered /* 2131296413 */:
                    edit.putBoolean("PWR_Player_ON", quran_zubri_pref.this.checkSuperpower.isChecked());
                    new VaiToast(quran_zubri_pref.this, "Выйдите и войдите вновь в режим Заучить ", 17, 0);
                    break;
                case R.id.cbSuperpwrOffline /* 2131296414 */:
                    edit.putBoolean("offlineDecode", quran_zubri_pref.this.checkPwrOffline.isChecked());
                    break;
                case R.id.cbTextFormating /* 2131296415 */:
                    edit.putBoolean("ArabReshapeChb", quran_zubri_pref.this.checkTxtFormating.isChecked());
                    break;
                case R.id.cbWordsTajweed /* 2131296417 */:
                    edit.putBoolean("WordsTajweedChb", quran_zubri_pref.this.checkWordsTadjweed.isChecked());
                    break;
            }
            edit.commit();
        }
    };
    View.OnClickListener otherClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.activity.quran_zubri_pref.2
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Intent intent = new Intent();
            switch (view.getId()) {
                case R.id.bt_choose_fon /* 2131296346 */:
                    intent.setClass(quran_zubri_pref.this, PrefFastBack.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, quran_zubri_pref.this.prishol_Ot);
                    break;
                case R.id.bt_choose_pref_text /* 2131296347 */:
                    intent.setClass(quran_zubri_pref.this, PrefFastFonts.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, quran_zubri_pref.this.prishol_Ot);
                    intent.putExtra(PrefFastFonts.TITLES_SHORT, Q_Naizust.imenaSHORT);
                    intent.putExtra(PrefFastFonts.TITLES_FULL, Q_Naizust.imenaFULL);
                    break;
            }
            quran_zubri_pref.this.startActivity(intent);
            quran_zubri_pref.this.finish();
        }
    };

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        setContentView(R.layout.quran_zubri_pref);
        this.sPref = getSharedPreferences(this.prishol_Ot, 0);
        int i = this.sPref.getInt("perviipusk", 0);
        this.PNG_file_path = VaiFolder.getPath_vaiQuran(this) + "png/70_22.png";
        if (i == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean(MenuF_Visibility.TRANSLATE_VIS, false);
            edit.putInt("perviipusk", 1);
            edit.commit();
        }
        sPrefLoad();
        this.checkTxtFormating = (CheckBox) findViewById(R.id.cbTextFormating);
        this.checkTxtFormating.setOnClickListener(this.checkClickListener);
        this.checkTxtFormating.setChecked(this.isQFormat);
        this.checkWordsTadjweed = (CheckBox) findViewById(R.id.cbWordsTajweed);
        this.checkWordsTadjweed.setOnClickListener(this.checkClickListener);
        this.checkWordsTadjweed.setChecked(this.isTadjwid);
        this.checkCentre = (CheckBox) findViewById(R.id.cbCentreText);
        this.checkCentre.setOnClickListener(this.checkClickListener);
        this.checkCentre.setChecked(this.arabInCentre == 1);
        this.checkMark = (CheckBox) findViewById(R.id.cbMarkingText);
        this.checkMark.setOnClickListener(this.checkClickListener);
        this.checkMark.setChecked(this.Podkrashivat_chitaemoe);
        this.checkFollow = (CheckBox) findViewById(R.id.cbFollowMan);
        this.checkFollow.setOnClickListener(this.checkClickListener);
        this.checkFollow.setChecked(this.iSledovat_chtec);
        this.checkSuperpower = (CheckBox) findViewById(R.id.cbSuperpowered);
        this.checkSuperpower.setOnClickListener(this.checkClickListener);
        this.checkSuperpower.setChecked(this.isSuperpowered);
        this.checkPwrOffline = (CheckBox) findViewById(R.id.cbSuperpwrOffline);
        this.checkPwrOffline.setOnClickListener(this.checkClickListener);
        this.checkPwrOffline.setChecked(this.isSuperPwrOffline);
        this.checkPwrOffline.setVisibility(8);
        this.checkDisplay = (CheckBox) findViewById(R.id.cbDisplay);
        this.checkDisplay.setOnClickListener(this.checkClickListener);
        this.checkDisplay.setChecked(this.displayKeepOn);
        this.checkKaretka = (CheckBox) findViewById(R.id.cbKaretka);
        this.checkKaretka.setOnClickListener(this.checkClickListener);
        this.checkKaretka.setChecked(this.karetkaVisible);
        this.checkClickWord = (CheckBox) findViewById(R.id.cbClickWord);
        this.checkClickWord.setOnClickListener(this.checkClickListener);
        this.checkClickWord.setChecked(this.isClickWord);
        Button button = (Button) findViewById(R.id.bt_choose_pref_text);
        Button button2 = (Button) findViewById(R.id.bt_choose_fon);
        if (getIntent().getBooleanExtra(HIDE_SOME_BT, false)) {
            button.setVisibility(8);
            button2.setVisibility(8);
        } else {
            button.setOnClickListener(this.otherClickListener);
            button2.setOnClickListener(this.otherClickListener);
        }
        button2.setOnClickListener(this.otherClickListener);
    }

    public void sPrefLoad() {
        this.isSuperpowered = this.sPref.getBoolean("PWR_Player_ON", true);
        this.isSuperPwrOffline = this.sPref.getBoolean("offlineDecode", false);
        this.isTadjwid = this.sPref.getBoolean("WordsTajweedChb", true);
        this.isQFormat = this.sPref.getBoolean("ArabReshapeChb", false);
        this.iSledovat_chtec = this.sPref.getBoolean("Sledovat_chtec", true);
        this.Podkrashivat_chitaemoe = this.sPref.getBoolean("Podkrashivat_za_chtecom", true);
        this.displayKeepOn = this.sPref.getBoolean("ScreenOnAlways", false);
        this.karetkaVisible = this.sPref.getBoolean("karetkaAyaTime", true);
        this.arabInCentre = this.sPref.getInt(MenuF_Fonts.POSITION_KEY_ARAB, 1);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
    }

    private boolean exists_PNG_path() {
        return new File(this.PNG_file_path).exists();
    }
}
