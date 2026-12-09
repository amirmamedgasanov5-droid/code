package ing.galgaev.quran.activity;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.Widget;
import ing.galgaev.quran.adapters.CommonPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.FABS_Common;
import ing.galgaev.quran.common.FingerDirection;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.RU_TTS;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;

/* loaded from: classes.dex */
public class Common_Page_Activity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, View.OnClickListener {
    public static final String COMMON = "pref_Common";
    static final String SALAVAT = "(са́лля Лла́ху ‘але́йхи ва са́ллям)";
    static final String SALAVAT_RU = "да благословит его Аллах и приветствует, ";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    CollapsingToolbarLayout collapsingToolbarLayout;
    private CoordinatorLayout coordinatorLayout;
    private FABS_Common fabs;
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
    RU_TTS tts;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабский", "Перевод", ""};

    @Override // android.view.View.OnClickListener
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
            edit.putString(PrefFastBack.KEY_FON, "back_24");
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.apply();
        }
    }

    private String getText() {
        ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag(CommonPageObjectAdapter.TAG_NAME_START + this.mViewPager.getCurrentItem());
        this.textFromPage = new StringBuilder();
        String replace = getTextFromPage(viewGroup).replaceAll("[\\p{InArabic}]", "").replace(SALAVAT, SALAVAT_RU).replace("◢", "").replace("▲", "").replace("#", "");
        if (!this.tts.isYandexTTS()) {
            replace = replace.replace(" т.п.", " тому подобное ").replace(" т.д.", " так далее ").replace(" пр.", " прочее ").replace(" г. ", " год ").replace(" г.х. ", " год хиджры ").replace(" др. ", " другое ").replace(" см. ", " смотри ").replace("хадис", "Ха дис").replace("№", " номер ").replace("(", ".").replace(")", ",").replace("Господом", "Госпа дам").replace("XI", "11").replace("IX", "9").replace("X", "10").replace("VIII", "8").replace("VII", "7").replace("VI", Widget.WG_HIJRA).replace("IV", Widget.WG_AZKAR_STAR).replace("V", Widget.WG_NAMES).replace("III", Widget.WG_ULYAMA).replace("II", Widget.WG_QURAN_STARS).replace("I", Widget.WG_QURAN).replace("[", ",").replace("]", ".").replace("«", "").replace("»", ".");
        }
        Log.d(DB_GBookmarks.LOG_TAG, replace.length() + "     " + replace);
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

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        setContentView(R.layout.common_main_pager_appcombat);
        this.collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        this.coordinatorLayout = (CoordinatorLayout) findViewById(R.id.coordinator_layout);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(this.toolbar);
        this.fabs = new FABS_Common(this);
        this.fonts_thems = new ThemeFontsConfig(this, COMMON);
        this.sPref = getSharedPreferences(COMMON, 0);
        setBarNight(this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false));
        perviiPuskCheck();
        this.tts = new RU_TTS(this, COMMON);
        Intent intent = getIntent();
        int intExtra = intent.getIntExtra("page", 0);
        this.pageAdapter = new CommonPageObjectAdapter(this, getResources().getStringArray(intent.getIntExtra("id_res_names", 0)));
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(intExtra);
        this.imenaSytanic = getResources().getStringArray(intent.getIntExtra("glavi", 0));
        this.collapsingToolbarLayout.setTitle(this.imenaSytanic[intExtra]);
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Common_Page_Activity.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Common_Page_Activity.this.collapsingToolbarLayout.setTitle(Common_Page_Activity.this.imenaSytanic[i]);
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

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.common, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_day_night /* 2131296548 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, COMMON);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, PrefFastFonts.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, COMMON);
                intent2.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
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

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        if (str.equals(RU_TTS.PREF_KEY_TTS_VER)) {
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

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0040, code lost:
    
        if (r7 != 2) goto L38;
     */
    @Override // android.app.Activity, android.view.Window.Callback
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public boolean dispatchTouchEvent(android.view.MotionEvent r7) {
        /*
            r6 = this;
            float r0 = r7.getY()
            r6.y = r0
            float r0 = r7.getX()
            r6.x = r0
            int r0 = r7.getAction()
            int r1 = r7.getPointerCount()
            r2 = 2
            r3 = 0
            r4 = 1
            if (r1 == r2) goto L68
            androidx.coordinatorlayout.widget.CoordinatorLayout r1 = r6.coordinatorLayout
            r1.dispatchTouchEvent(r7)
            if (r0 == 0) goto L5f
            if (r0 == r4) goto L5c
            if (r0 == r2) goto L26
            goto L9f
        L26:
            float r7 = r6.start_Y
            float r0 = r6.y
            float r1 = r6.start_X
            float r5 = r6.x
            ing.galgaev.quran.common.FingerDirection r7 = ing.galgaev.quran.common.FingerDirection.get(r7, r0, r1, r5)
            if (r7 == 0) goto L9f
            int[] r0 = ing.galgaev.quran.activity.Common_Page_Activity.AnonymousClass2.$SwitchMap$ing$galgaev$quran$common$FingerDirection
            int r7 = r7.ordinal()
            r7 = r0[r7]
            r0 = 1112014848(0x42480000, float:50.0)
            if (r7 == r4) goto L43
            if (r7 == r2) goto L4f
            goto L9f
        L43:
            float r7 = r6.start_Y
            float r7 = r7 - r0
            float r1 = r6.y
            int r7 = (r7 > r1 ? 1 : (r7 == r1 ? 0 : -1))
            if (r7 <= 0) goto L4f
            r6.crutimUpActions()
        L4f:
            float r7 = r6.start_Y
            float r7 = r7 + r0
            float r0 = r6.y
            int r7 = (r7 > r0 ? 1 : (r7 == r0 ? 0 : -1))
            if (r7 >= 0) goto L9f
            r6.crutimDownActions()
            goto L9f
        L5c:
            r6.isMovingDetectCount = r3
            goto L9f
        L5f:
            float r7 = r6.y
            r6.start_Y = r7
            float r7 = r6.x
            r6.start_X = r7
            goto L9f
        L68:
            if (r1 != r2) goto L9f
            int r1 = r6.isMovingDetectCount
            int r1 = r1 + r4
            r6.isMovingDetectCount = r1
            r5 = 23
            if (r1 >= r5) goto L74
            return r3
        L74:
            int r1 = r6.propuskTochChangeFontSize
            int r1 = r1 + r4
            r6.propuskTochChangeFontSize = r1
            int r1 = r6.propuskTochChangeFontSize
            if (r1 <= r4) goto L80
            r6.propuskTochChangeFontSize = r3
            return r3
        L80:
            r1 = r0 & 8
            int r1 = r7.findPointerIndex(r1)
            if (r0 != r2) goto L9f
            r0 = -1
            if (r1 == r0) goto L9f
            float r0 = r7.getY(r3)     // Catch: java.lang.IllegalArgumentException -> L98
            float r7 = r7.getY(r4)     // Catch: java.lang.IllegalArgumentException -> L98
            float r0 = r0 - r7
            r6.fontSizeChange(r0)     // Catch: java.lang.IllegalArgumentException -> L98
            goto L9f
        L98:
            java.lang.String r7 = "myLogs"
            java.lang.String r0 = ", IllegalArgumentException"
            ing.galgaev.quran.common.Log.d(r7, r0)
        L9f:
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.activity.Common_Page_Activity.dispatchTouchEvent(android.view.MotionEvent):boolean");
    }

    /* renamed from: ing.galgaev.quran.activity.Common_Page_Activity$2, reason: invalid class name */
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

    private void crutimUpActions() {
        Log.d(DB_GBookmarks.LOG_TAG, "идем UP - листаем вверх  ");
        this.fabs.scrollClose();
    }

    private void crutimDownActions() {
        Log.d(DB_GBookmarks.LOG_TAG, "идем Down - листаем вниз ");
        this.fabs.scrollShow();
    }

    private void fontSizeChange(float f) {
        this.pageAdapter.fontSizeTwoFingers(f);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        this.sPref.unregisterOnSharedPreferenceChangeListener(this);
        this.tts.kill_TTS();
    }
}
