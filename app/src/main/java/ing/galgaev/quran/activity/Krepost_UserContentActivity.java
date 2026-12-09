package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.os.Vibrator;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.RotateUpTransformer;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.KrepostUserPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.FABS_Common;
import ing.galgaev.quran.common.FingerDirection;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class Krepost_UserContentActivity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, View.OnClickListener {
    private static final int IC_SHOW_STARS_OFF = 17301621;
    private static final int IC_SHOW_STARS_ON = 17301620;
    public static final String PREF_ADD_DUA = "pref_addua";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    int[] chetkiPage;
    private CoordinatorLayout coordinLay;
    int curentPagePos;
    private FABS_Common fabs;
    ThemeFontsConfig fonts_thems;
    String[] glavi;
    String[] imenaResKreposti;
    private int isMovingDetectCount;
    private boolean isShowOnlyStars;
    private KrepostUserPageObjectAdapter krepostAdapter;
    private ViewPager mViewPager;
    private Menu menu;
    RelativeLayout playerPanel;
    int propuskTochChangeFontSize;
    SharedPreferences sPref;
    StringBuilder shareAzkarBuild;
    PrefStarsCommon starsConf;
    float start_X;
    float start_Y;
    private Toolbar toolbar;
    Vibrator vibrator;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", "Трансл."};
    public static final String[] imenaFULL = {"Арабский", "Перевод", "Транслитера́ция"};

    private void fontSizeChange(float f) {
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        getWindow().addFlags(128);
        this.vibrator = (Vibrator) getSystemService("vibrator");
        setContentView(R.layout.krepost_base);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(this.toolbar);
        this.playerPanel = (RelativeLayout) findViewById(R.id.player_panel);
        this.playerPanel.setVisibility(8);
        if (bundle != null && bundle.containsKey("OnlyStars")) {
            this.isShowOnlyStars = bundle.getBoolean("OnlyStars");
        }
        this.fabs = new FABS_Common(this);
        this.fonts_thems = new ThemeFontsConfig(this, PREF_ADD_DUA);
        this.sPref = getSharedPreferences(PREF_ADD_DUA, 0);
        ((Button) findViewById(R.id.bt_salhash)).setVisibility(8);
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran"));
        this.curentPagePos = getIntent().getIntExtra("page", 0);
        this.starsConf = new PrefStarsCommon(this, PREF_ADD_DUA);
        this.glavi = getResources().getStringArray(R.array.krepost_chapters_short);
        this.chetkiPage = getResources().getIntArray(R.array.krepost_chetki);
        this.imenaResKreposti = getResources().getStringArray(R.array.krepost_string_array_adr_name);
        setupStandartPager();
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        savePagerPosition(this.curentPagePos);
    }

    private void setupStandartPager() {
        this.krepostAdapter = new KrepostUserPageObjectAdapter(this, this.isShowOnlyStars);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        this.mViewPager.setPageTransformer(true, new RotateUpTransformer());
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Krepost_UserContentActivity.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Krepost_UserContentActivity.this.curentPagePos = i;
            }
        });
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.krepost_user, menu);
        MenuItem findItem = menu.findItem(R.id.item_prefer_show_only_stars);
        findItem.setChecked(this.isShowOnlyStars);
        if (this.isShowOnlyStars) {
            findItem.setIcon(17301620);
        }
        this.menu = menu;
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        int itemId = menuItem.getItemId();
        if (itemId == R.id.item_reminder) {
            startActivity(new Intent(this, (Class<?>) ReminderAll_List_Activity.class));
        } else if (itemId == R.id.item_share_prog) {
            shareApp();
        } else {
            switch (itemId) {
                case R.id.item_prefer_back /* 2131296575 */:
                    if (this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
                        this.fonts_thems.dayNightSwitch();
                    }
                    Intent intent = new Intent();
                    intent.setClass(this, PrefFastBack.class);
                    intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_ADD_DUA);
                    startActivity(intent);
                    break;
                case R.id.item_prefer_show_only_stars /* 2131296576 */:
                    if (!this.isShowOnlyStars) {
                        savePagerPosition(this.mViewPager.getCurrentItem());
                    }
                    this.isShowOnlyStars = !this.isShowOnlyStars;
                    if (this.isShowOnlyStars) {
                        if (this.starsConf.getStarCorrectedNum(0) == -1) {
                            this.isShowOnlyStars = false;
                            new VaiToast(this, "У вас нет Закладок", 48, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
                            menuItem.setIcon(17301621);
                        } else {
                            new VaiToast(this, "Только избранные Закладки", 48, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
                            menuItem.setIcon(17301620);
                        }
                    } else {
                        menuItem.setIcon(17301621);
                    }
                    menuItem.setChecked(this.isShowOnlyStars);
                    refreshAdapterData();
                    break;
                case R.id.item_prefer_text /* 2131296577 */:
                    Intent intent2 = new Intent();
                    intent2.setClass(this, PrefFastFonts.class);
                    intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_ADD_DUA);
                    intent2.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                    intent2.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                    startActivity(intent2);
                    break;
            }
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void shareApp() {
        SharingCommon.shareAPP(this);
    }

    private void refreshAdapterData() {
        this.krepostAdapter = new KrepostUserPageObjectAdapter(this, this.isShowOnlyStars);
        this.mViewPager.setAdapter(this.krepostAdapter);
        if (this.isShowOnlyStars) {
            return;
        }
        this.mViewPager.setCurrentItem(this.curentPagePos);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        Log.d(DB_GBookmarks.LOG_TAG, "onSaveInstanceState");
        bundle.putBoolean("OnlyStars", this.isShowOnlyStars);
        super.onSaveInstanceState(bundle);
    }

    private void shareAskar() {
        ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag("myPage" + this.mViewPager.getCurrentItem());
        this.shareAzkarBuild = new StringBuilder();
        SharingCommon.share(this, "Азкар", getShareTextFromPager(viewGroup).replace("◢", "").replace("▲", ""), "Поделиться - Азкар");
    }

    public String getShareTextFromPager(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                TextView textView = (TextView) childAt;
                if (textView.getId() == R.id.zagolovok) {
                    if (textView.getVisibility() == 0) {
                        this.shareAzkarBuild.append(textView.getText().toString().toUpperCase() + "\n \n");
                    }
                } else {
                    this.shareAzkarBuild.append(textView.getText().toString() + "\n \n");
                }
            } else if (childAt instanceof ViewGroup) {
                getShareTextFromPager((ViewGroup) childAt);
            }
        }
        return this.shareAzkarBuild.toString();
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (str.equals("start_page_pos")) {
            return;
        }
        if (str.equals(PrefFastBack.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(PrefFastBack.KEY_FON, "back_9"), "drawable", "ing.galgaev.quran"));
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "PREF_ADD_DUA onSharedPreferenceChanged  key = " + str);
        if (str.equals(PrefFastBack.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(PrefFastBack.KEY_FON, "back_9"), "drawable", "ing.galgaev.quran"));
        }
        this.krepostAdapter.changeVISIBILITY();
        int currentItem = this.mViewPager.getCurrentItem();
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        super.onBackPressed();
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        savePagerPosition(this.curentPagePos);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    private void crutimUpActions() {
        this.fabs.scrollClose();
    }

    private void crutimDownActions() {
        this.fabs.scrollShow();
    }

    private void savePagerPosition(int i) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt("start_page_pos", i);
        edit.commit();
    }


    /* renamed from: ing.galgaev.quran.activity.Krepost_UserContentActivity$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$ing$galgaev$quran$common$FingerDirection = new int[FingerDirection.values().length];

        static {
            try {
                $SwitchMap$ing$galgaev$quran$common$FingerDirection[FingerDirection.UP.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$ing$galgaev$quran$common$FingerDirection[FingerDirection.DOWN.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int i;
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                int currentItem = this.mViewPager.getCurrentItem();
                if (this.isShowOnlyStars) {
                    i = this.starsConf.getStarCorrectedNum(currentItem);
                    if (i == -1) {
                        this.isShowOnlyStars = false;
                        this.krepostAdapter = new KrepostUserPageObjectAdapter(this, this.isShowOnlyStars);
                        this.mViewPager.setAdapter(this.krepostAdapter);
                        break;
                    }
                } else {
                    i = currentItem;
                }
                this.starsConf.addOrRemoveStar(i);
                if (this.isShowOnlyStars) {
                    refreshAdapterData();
                    this.mViewPager.setCurrentItem(currentItem);
                    break;
                }
                break;
            case R.id.fab_2 /* 2131296488 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.fab_3 /* 2131296489 */:
                shareAskar();
                break;
        }
    }
}
