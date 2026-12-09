package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.app.AppCompatDialogFragment;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.menu.MenuF_Fonts;

/* loaded from: classes.dex */
public class Show_other_pref extends AppCompatActivity {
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
    View.OnClickListener bottomClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Show_other_pref.1
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Intent intent = new Intent();
            Show_other_pref.this.isPrefChanges = true;
            switch (view.getId()) {
                case R.id.bt_background_pref /* 2131296343 */:
                    intent.setClass(Show_other_pref.this, PrefColorChoose.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, Show_other_pref.PREF_SHOW_OTHER);
                    intent.putExtra("newColorView", PrefFastBack.KEY_FON);
                    Show_other_pref.this.startActivity(intent);
                    Show_other_pref.this.isPrefChanges = false;
                    Show_other_pref.this.finish();
                    break;
                case R.id.bt_choose_ar /* 2131296345 */:
                    Show_other_pref.this.showDialogMushaf("Choose_Quran_text");
                    break;
                case R.id.bt_choose_tfs /* 2131296348 */:
                    Show_other_pref.this.showDialogMushaf("Choose_Tafsir");
                    break;
                case R.id.bt_choose_trans /* 2131296349 */:
                    Show_other_pref.this.showDialogMushaf("Choose_Perevod");
                    break;
                case R.id.bt_day_night /* 2131296351 */:
                    Show_other_pref.this.fonts_thems.dayNightSwitch(false);
                    break;
                case R.id.bt_fonts_pref /* 2131296352 */:
                    intent.setClass(Show_other_pref.this, PrefFastFonts.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, Show_other_pref.PREF_SHOW_OTHER);
                    intent.putExtra(PrefFastFonts.TITLES_SHORT, Show_other_pref.imenaSHORT);
                    intent.putExtra(PrefFastFonts.TITLES_FULL, Q_ListMiX.imenaFULL);
                    Show_other_pref.this.startActivity(intent);
                    Show_other_pref.this.isPrefChanges = false;
                    Show_other_pref.this.finish();
                    break;
                case R.id.bt_reset_prefs /* 2131296355 */:
                    SharedPreferences.Editor edit = Show_other_pref.this.sPref.edit();
                    edit.clear().commit();
                    ShowOther.setDefaultPrefsValue(edit);
                    break;
            }
        }
    };

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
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
        this.arabInCentre = this.sPref.getInt(MenuF_Fonts.POSITION_KEY_ARAB, 1);
        this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
    }

    public void showDialogMushaf(String str) {
        Bundle bundle = new Bundle();
        bundle.putString(StartQuranMode.WHAT_QURAN_KEY, PREF_SHOW_OTHER);
        bundle.putString(DialogMushaf.TEXT_CHANGE_VER, str);
        this.dlgMushaf.setArguments(bundle);
        this.dlgMushaf.show(getSupportFragmentManager(), "dlgMushaf");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref onSaveInstanceState");
    }

    @Override // android.app.Activity
    protected void onRestart() {
        super.onRestart();
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref: onRestart()");
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        super.onStart();
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref: onStart()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref onResume()");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref: onPause()");
        super.onPause();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref onSTOP");
        super.onStop();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        Log.d(DB_GBookmarks.LOG_TAG, "Show_other_pref onDestroy");
        super.onDestroy();
    }

    void refreshShowOther(boolean z) {
        if (z) {
            this.sPref.edit().putBoolean("some_changes", !this.sPref.getBoolean("some_changes", true)).apply();
        }
    }
}
