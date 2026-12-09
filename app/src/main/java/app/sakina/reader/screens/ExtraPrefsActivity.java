package app.sakina.reader.screens;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDialogFragment;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.dialogs.DialogMushaf;
import app.sakina.reader.settings.SettingsFonts;

public class ExtraPrefsActivity extends AppCompatActivity {
    public static final String PREF_SHOW_OTHER = "shower_pref";
    public static final String[] imenaSHORT = {"Араб.", "Смысл", "Тафсир"};
    private int arabInCentre;
    AppCompatDialogFragment dlgMushaf;
    private ThemeFontsConfig fonts_thems;
    private boolean isClickWord;
    private boolean isPrefChanges;
    private boolean isQFormat;
    private boolean isShareWhatSee;
    LinearLayout linLayBt;
    SharedPreferences sPref;
    private String prishol_Ot = "pref_Quran_Zubri";
    View.OnClickListener bottomClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            Intent intent = new Intent();
            ExtraPrefsActivity.this.isPrefChanges = true;
            switch (view.getId()) {
                case R.id.bt_background_pref /* 2131296343 */:
                    intent.setClass(ExtraPrefsActivity.this, ColorChooserActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, ExtraPrefsActivity.PREF_SHOW_OTHER);
                    intent.putExtra("newColorView", QuickBackgroundActivity.KEY_FON);
                    ExtraPrefsActivity.this.startActivity(intent);
                    ExtraPrefsActivity.this.isPrefChanges = false;
                    ExtraPrefsActivity.this.finish();
                    break;
                case R.id.bt_choose_ar /* 2131296345 */:
                    ExtraPrefsActivity.this.showDialogMushaf("Choose_Quran_text");
                    break;
                case R.id.bt_choose_tfs /* 2131296348 */:
                    ExtraPrefsActivity.this.showDialogMushaf("Choose_Tafsir");
                    break;
                case R.id.bt_choose_trans /* 2131296349 */:
                    ExtraPrefsActivity.this.showDialogMushaf("Choose_Perevod");
                    break;
                case R.id.bt_day_night /* 2131296351 */:
                    ExtraPrefsActivity.this.fonts_thems.dayNightSwitch(false);
                    break;
                case R.id.bt_fonts_pref /* 2131296352 */:
                    intent.setClass(ExtraPrefsActivity.this, QuickFontsActivity.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, ExtraPrefsActivity.PREF_SHOW_OTHER);
                    intent.putExtra(QuickFontsActivity.TITLES_SHORT, ExtraPrefsActivity.imenaSHORT);
                    intent.putExtra(QuickFontsActivity.TITLES_FULL, SurahListScreen.imenaFULL);
                    ExtraPrefsActivity.this.startActivity(intent);
                    ExtraPrefsActivity.this.isPrefChanges = false;
                    ExtraPrefsActivity.this.finish();
                    break;
                case R.id.bt_reset_prefs /* 2131296355 */:
                    SharedPreferences.Editor edit = ExtraPrefsActivity.this.sPref.edit();
                    edit.clear().commit();
                    ShowOther.setDefaultPrefsValue(edit);
                    break;
            }
        }
    };

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        requestWindowFeature(1);
        setContentView(R.layout.show_other_pref);
        this.sPref = getSharedPreferences(PREF_SHOW_OTHER, 0);
        sPrefLoad();
        this.fonts_thems = new ThemeFontsConfig(this, PREF_SHOW_OTHER);
        this.linLayBt = (LinearLayout) findViewById(R.id.linAllTextsButtoms);
        ImageView imageView = (ImageView) findViewById(R.id.bt_choose_ar);
        imageView.setOnClickListener(this.bottomClickListener);
        imageView.setVisibility(8);
        ((ImageView) findViewById(R.id.bt_choose_trans)).setOnClickListener(this.bottomClickListener);
        ((ImageView) findViewById(R.id.bt_choose_tfs)).setOnClickListener(this.bottomClickListener);
        ((ImageView) findViewById(R.id.bt_fonts_pref)).setOnClickListener(this.bottomClickListener);
        ((ImageView) findViewById(R.id.bt_background_pref)).setOnClickListener(this.bottomClickListener);
        ((ImageView) findViewById(R.id.bt_day_night)).setOnClickListener(this.bottomClickListener);
        ((ImageView) findViewById(R.id.bt_reset_prefs)).setOnClickListener(this.bottomClickListener);
        this.dlgMushaf = new DialogMushaf();
    }

    public void sPrefLoad() {
        this.isShareWhatSee = this.sPref.getBoolean("showOtherShareDefualt", false);
        this.isQFormat = this.sPref.getBoolean("ArabReshapeChb", false);
        this.arabInCentre = this.sPref.getInt(SettingsFonts.POSITION_KEY_ARAB, 1);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
    }

    public void showDialogMushaf(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, PREF_SHOW_OTHER);
        bundle.putString(DialogMushaf.TEXT_CHANGE_VER, str);
        this.dlgMushaf.setArguments(bundle);
        this.dlgMushaf.show(getSupportFragmentManager(), "dlgMushaf");
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref onSaveInstanceState");
    }

    @Override
    protected void onRestart() {
        super.onRestart();
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref: onRestart()");
    }

    @Override
    protected void onStart() {
        super.onStart();
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref: onStart()");
    }

    @Override
    public void onBackPressed() {
        super.onBackPressed();
    }

    @Override
    protected void onResume() {
        super.onResume();
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref onResume()");
    }

    @Override
    protected void onPause() {
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref: onPause()");
        super.onPause();
    }

    @Override
    protected void onStop() {
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref onSTOP");
        super.onStop();
    }

    @Override
    protected void onDestroy() {
        AppLog.d(BookmarksDb.LOG_TAG, "Show_other_pref onDestroy");
        super.onDestroy();
    }

    void refreshShowOther(boolean z) {
        if (z) {
            this.sPref.edit().putBoolean("some_changes", !this.sPref.getBoolean("some_changes", true)).apply();
        }
    }
}
