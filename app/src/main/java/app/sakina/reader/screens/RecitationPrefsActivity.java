package app.sakina.reader.screens;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import androidx.fragment.app.FragmentActivity;
import app.sakina.reader.MemorizeScreen;
import app.sakina.reader.R;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.settings.SettingsVisibility;
import app.sakina.reader.widgets.ToastBar;
import java.io.File;

public class RecitationPrefsActivity extends FragmentActivity {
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
    View.OnClickListener checkClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            SharedPreferences.Editor edit = RecitationPrefsActivity.this.sPref.edit();
            switch (view.getId()) {
                case R.id.w_634 /* 2131296402 */:
                    edit.putInt(SettingsFonts.POSITION_KEY_ARAB, RecitationPrefsActivity.this.checkCentre.isChecked() ? 1 : 0);
                    break;
                case R.id.w_5e6 /* 2131296403 */:
                    edit.putBoolean("Clickable_Word", RecitationPrefsActivity.this.checkClickWord.isChecked());
                    break;
                case R.id.w_76a /* 2131296404 */:
                    edit.putBoolean("ScreenOnAlways", RecitationPrefsActivity.this.checkDisplay.isChecked());
                    break;
                case R.id.w_71b /* 2131296406 */:
                    edit.putBoolean("Sledovat_chtec", RecitationPrefsActivity.this.checkFollow.isChecked());
                    break;
                case R.id.w_7f2 /* 2131296407 */:
                    edit.putBoolean("karetkaAyaTime", RecitationPrefsActivity.this.checkKaretka.isChecked());
                    break;
                case R.id.w_709 /* 2131296408 */:
                    edit.putBoolean("Podkrashivat_za_chtecom", RecitationPrefsActivity.this.checkMark.isChecked());
                    break;
                case R.id.w_630 /* 2131296413 */:
                    edit.putBoolean("PWR_Player_ON", RecitationPrefsActivity.this.checkSuperpower.isChecked());
                    new ToastBar(RecitationPrefsActivity.this, "Выйдите и войдите вновь в режим Заучить ", 17, 0);
                    break;
                case R.id.w_70c /* 2131296414 */:
                    edit.putBoolean("offlineDecode", RecitationPrefsActivity.this.checkPwrOffline.isChecked());
                    break;
                case R.id.w_57e /* 2131296415 */:
                    edit.putBoolean("ArabReshapeChb", RecitationPrefsActivity.this.checkTxtFormating.isChecked());
                    break;
                case R.id.w_62a /* 2131296417 */:
                    edit.putBoolean("WordsTajweedChb", RecitationPrefsActivity.this.checkWordsTadjweed.isChecked());
                    break;
            }
            edit.commit();
        }
    };
    View.OnClickListener otherClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            Intent intent = new Intent();
            switch (view.getId()) {
                case R.id.w_6fd /* 2131296346 */:
                    intent.setClass(RecitationPrefsActivity.this, QuickBackgroundActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, RecitationPrefsActivity.this.prishol_Ot);
                    break;
                case R.id.w_58e /* 2131296347 */:
                    intent.setClass(RecitationPrefsActivity.this, QuickFontsActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, RecitationPrefsActivity.this.prishol_Ot);
                    intent.putExtra(QuickFontsActivity.TITLES_SHORT, MemorizeScreen.imenaSHORT);
                    intent.putExtra(QuickFontsActivity.TITLES_FULL, MemorizeScreen.imenaFULL);
                    break;
            }
            RecitationPrefsActivity.this.startActivity(intent);
            RecitationPrefsActivity.this.finish();
        }
    };

    @Override
    protected void onResume() {
        super.onResume();
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        setContentView(R.layout.ui_5a2);
        this.sPref = getSharedPreferences(this.prishol_Ot, 0);
        int i = this.sPref.getInt("perviipusk", 0);
        this.PNG_file_path = AppFolders.getPath_vaiQuran(this) + "png/70_22.png";
        if (i == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putBoolean(SettingsVisibility.TRANSLATE_VIS, false);
            edit.putInt("perviipusk", 1);
            edit.commit();
        }
        sPrefLoad();
        this.checkTxtFormating = (CheckBox) findViewById(R.id.w_57e);
        this.checkTxtFormating.setOnClickListener(this.checkClickListener);
        this.checkTxtFormating.setChecked(this.isQFormat);
        this.checkWordsTadjweed = (CheckBox) findViewById(R.id.w_62a);
        this.checkWordsTadjweed.setOnClickListener(this.checkClickListener);
        this.checkWordsTadjweed.setChecked(this.isTadjwid);
        this.checkCentre = (CheckBox) findViewById(R.id.w_634);
        this.checkCentre.setOnClickListener(this.checkClickListener);
        this.checkCentre.setChecked(this.arabInCentre == 1);
        this.checkMark = (CheckBox) findViewById(R.id.w_709);
        this.checkMark.setOnClickListener(this.checkClickListener);
        this.checkMark.setChecked(this.Podkrashivat_chitaemoe);
        this.checkFollow = (CheckBox) findViewById(R.id.w_71b);
        this.checkFollow.setOnClickListener(this.checkClickListener);
        this.checkFollow.setChecked(this.iSledovat_chtec);
        this.checkSuperpower = (CheckBox) findViewById(R.id.w_630);
        this.checkSuperpower.setOnClickListener(this.checkClickListener);
        this.checkSuperpower.setChecked(this.isSuperpowered);
        this.checkPwrOffline = (CheckBox) findViewById(R.id.w_70c);
        this.checkPwrOffline.setOnClickListener(this.checkClickListener);
        this.checkPwrOffline.setChecked(this.isSuperPwrOffline);
        this.checkPwrOffline.setVisibility(8);
        this.checkDisplay = (CheckBox) findViewById(R.id.w_76a);
        this.checkDisplay.setOnClickListener(this.checkClickListener);
        this.checkDisplay.setChecked(this.displayKeepOn);
        this.checkKaretka = (CheckBox) findViewById(R.id.w_7f2);
        this.checkKaretka.setOnClickListener(this.checkClickListener);
        this.checkKaretka.setChecked(this.karetkaVisible);
        this.checkClickWord = (CheckBox) findViewById(R.id.w_5e6);
        this.checkClickWord.setOnClickListener(this.checkClickListener);
        this.checkClickWord.setChecked(this.isClickWord);
        Button button = (Button) findViewById(R.id.w_58e);
        Button button2 = (Button) findViewById(R.id.w_6fd);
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
        this.arabInCentre = this.sPref.getInt(SettingsFonts.POSITION_KEY_ARAB, 1);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
    }

    private boolean exists_PNG_path() {
        return new File(this.PNG_file_path).exists();
    }
}
