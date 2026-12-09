package app.sakina.reader.screens;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.content.ContextCompat;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.CubeOutTransformer;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import app.sakina.reader.R;
import app.sakina.reader.ReminderWidget;
import app.sakina.reader.adapters.CommonPageObjectAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.FabController;
import app.sakina.reader.core.FingerDirection;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.RussianSpeech;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;

public class ArticlePageActivity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, View.OnClickListener {
    public static final String COMMON = "pref_Common";
    static final String SALAVAT = "(са́лля Лла́ху ‘але́йхи ва са́ллям)";
    static final String SALAVAT_RU = "да благословит его Аллах и приветствует, ";
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    CollapsingToolbarLayout collapsingToolbarLayout;
    private CoordinatorLayout coordinatorLayout;
    private FabController fabs;
    private ThemeFontsConfig fonts_thems;
    String[] imenaSytanic;
    int isMovingDetectCount;
    private ViewPager mViewPager;
    private CommonPageObjectAdapter pageAdapter;
    int propuskTochChangeFontSize;
    SharedPreferences sPref;
    float start_X;
    float start_Y;
    private StringBuilder textFromPage;
    private Toolbar toolbar;
    RussianSpeech tts;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабский", "Перевод", ""};

    @Override
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                shareApp();
                break;
            case R.id.fab_2 /* 2131296488 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.fab_3 /* 2131296489 */:
                this.tts.speech(getText(), 0);
                break;
        }
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(QuickBackgroundActivity.KEY_FON, "back_24");
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.apply();
        }
    }

    private String getText() {
        ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag(CommonPageObjectAdapter.TAG_NAME_START + this.mViewPager.getCurrentItem());
        this.textFromPage = new StringBuilder();
        String replace = getTextFromPage(viewGroup).replaceAll("[\\p{InArabic}]", "").replace(SALAVAT, SALAVAT_RU).replace("◢", "").replace("▲", "").replace("#", "");
        if (!this.tts.isYandexTTS()) {
            replace = replace.replace(" т.п.", " тому подобное ").replace(" т.д.", " так далее ").replace(" пр.", " прочее ").replace(" г. ", " год ").replace(" г.х. ", " год хиджры ").replace(" др. ", " другое ").replace(" см. ", " смотри ").replace("хадис", "Ха дис").replace("№", " номер ").replace("(", ".").replace(")", ",").replace("Господом", "Госпа дам").replace("XI", "11").replace("IX", "9").replace("X", "10").replace("VIII", "8").replace("VII", "7").replace("VI", ReminderWidget.WG_HIJRA).replace("IV", ReminderWidget.WG_AZKAR_STAR).replace("V", ReminderWidget.WG_NAMES).replace("III", ReminderWidget.WG_ULYAMA).replace("II", ReminderWidget.WG_QURAN_STARS).replace("I", ReminderWidget.WG_QURAN).replace("[", ",").replace("]", ".").replace("«", "").replace("»", ".");
        }
        AppLog.d(BookmarksDb.LOG_TAG, replace.length() + "     " + replace);
        return replace;
    }

    public String getTextFromPage(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                if (textView.getId() != R.id.tvArabicAyaName) {
                    if (textView.getId() == R.id.zagolovok) {
                        String charSequence = textView.getText().toString();
                        if (charSequence.indexOf(":") != -1) {
                            this.textFromPage.append(("Сура," + charSequence + ". .").replace(":", " аят ").replace(" - ", "."));
                        }
                    } else if (textView.getId() != R.id.tvAyaNum) {
                        this.textFromPage.append(textView.getText().toString() + "\n \n");
                    }
                }
            } else if (childAt instanceof ViewGroup) {
                getTextFromPage((ViewGroup) childAt);
            }
        }
        return this.textFromPage.toString();
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        setContentView(R.layout.common_main_pager_appcombat);
        this.collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        this.coordinatorLayout = (CoordinatorLayout) findViewById(R.id.coordinator_layout);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(this.toolbar);
        this.fabs = new FabController(this);
        this.fonts_thems = new ThemeFontsConfig(this, COMMON);
        this.sPref = getSharedPreferences(COMMON, 0);
        setBarNight(this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false));
        perviiPuskCheck();
        this.tts = new RussianSpeech(this, COMMON);
        Intent intent = getIntent();
        int intExtra = intent.getIntExtra("page", 0);
        this.pageAdapter = new CommonPageObjectAdapter(this, getResources().getStringArray(intent.getIntExtra("id_res_names", 0)));
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(intExtra);
        this.imenaSytanic = getResources().getStringArray(intent.getIntExtra("glavi", 0));
        this.collapsingToolbarLayout.setTitle(this.imenaSytanic[intExtra]);
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrollStateChanged(int i) {
            }

            @Override
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override
            public void onPageSelected(int i) {
                ArticlePageActivity.this.collapsingToolbarLayout.setTitle(ArticlePageActivity.this.imenaSytanic[i]);
            }
        });
        this.mViewPager.setPageTransformer(true, new CubeOutTransformer());
        this.sPref.registerOnSharedPreferenceChangeListener(this);
    }

    private void setBarNight(boolean z) {
        if (!z || Build.VERSION.SDK_INT < 21) {
            return;
        }
        getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.black));
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.common, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_day_night /* 2131296548 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, QuickBackgroundActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, COMMON);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, QuickFontsActivity.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, COMMON);
                intent2.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_sec_tts /* 2131296581 */:
                this.tts.switch_TTS();
                break;
            case R.id.item_share_prog /* 2131296584 */:
                shareApp();
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void shareApp() {
        SharingCommon.shareAPP(this);
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        if (str.equals(RussianSpeech.PREF_KEY_TTS_VER)) {
            this.tts.reload();
            return;
        }
        if (str.equals(ThemeFontsConfig.KEY_NIGHT_MODE) && sharedPreferences.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
            setBarNight(true);
        }
        this.pageAdapter.changeVISIBILITY();
        int currentItem = this.mViewPager.getCurrentItem();
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }


    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] switchOnFingerDirection = new int[FingerDirection.values().length];

        static {
            try {
                switchOnFingerDirection[FingerDirection.UP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                switchOnFingerDirection[FingerDirection.DOWN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private void crutimUpActions() {
        AppLog.d(BookmarksDb.LOG_TAG, "идем UP - листаем вверх  ");
        this.fabs.scrollClose();
    }

    private void crutimDownActions() {
        AppLog.d(BookmarksDb.LOG_TAG, "идем Down - листаем вниз ");
        this.fabs.scrollShow();
    }

    private void fontSizeChange(float f) {
        this.pageAdapter.fontSizeTwoFingers(f);
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
        this.tts.kill_TTS();
    }
}
