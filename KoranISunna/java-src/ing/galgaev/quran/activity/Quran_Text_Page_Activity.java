package ing.galgaev.quran.activity;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Typeface;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.CubeOutTransformer;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.QTxtPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.FingerDirection;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_ListMiX;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.UtilsQPage;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.saview.VaiToast;

/* loaded from: classes.dex */
public class Quran_Text_Page_Activity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, PlayQuran_ListMiX.AudioLink {
    public static final String DIRECTION_TXT_PAGE = "Quran_direction";
    public static final String MODE_TXT_PAGE = "Quran_txt_mode";
    public static final String PAGE_NUM = "page";
    public static final String PREF_TXT_PAGE = "pref_txtpageQuran";
    private AppBarLayout appBar;
    CollapsingToolbarLayout collapsingToolbarLayout;
    private CoordinatorLayout coordinLay;
    private UtilsQPage digQPage;
    int isMovingDetectCount;
    private boolean isQuranDirection;
    private boolean isTxtListMode;
    private TextView mTitle;
    private ViewPager mViewPager;
    private int nomerAya;
    private int nomerSuri;
    private QTxtPageObjectAdapter pageAdapter;
    private PlayQuran_ListMiX playerHelper;
    String prishol_Ot;
    int propuskTochChangeFontSize;
    SharedPreferences sPref;
    float start_X;
    float start_Y;
    private Toolbar toolbar;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабcкий", "Перeвoд", ""};

    private void crutimDownActions() {
    }

    private void crutimUpActions() {
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioBottom_Next(int i) {
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioBottom_Previous(int i) {
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioError(int i) {
    }

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        this.playerHelper.bindServicePlayer();
        super.onStart();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        this.playerHelper.unBindService();
        super.onStop();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        setContentView(R.layout.quran_main_pager_appcombat);
        this.appBar = (AppBarLayout) findViewById(R.id.app_bar);
        this.collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        this.mTitle = (TextView) this.toolbar.findViewById(R.id.toolbar_title);
        setSupportActionBar(this.toolbar);
        this.mTitle.setTypeface(Typeface.createFromAsset(getAssets(), MenuF_Fonts.RU_FONT_13), 1);
        this.sPref = getSharedPreferences(PREF_TXT_PAGE, 0);
        this.isQuranDirection = this.sPref.getBoolean(DIRECTION_TXT_PAGE, true);
        Intent intent = getIntent();
        int intExtra = intent.getIntExtra("page", -1);
        this.prishol_Ot = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        if (this.prishol_Ot == null) {
            this.prishol_Ot = "";
        }
        if (this.prishol_Ot.equals("pref_QuranPapper")) {
            this.isTxtListMode = true;
        } else if (this.prishol_Ot.equals("ing.galgaev.quran_preferences")) {
            this.isTxtListMode = false;
        }
        this.digQPage = new UtilsQPage(this);
        if (intExtra != -1) {
            int[] startSuraAyaOnPage = this.digQPage.getStartSuraAyaOnPage(intExtra);
            this.nomerSuri = startSuraAyaOnPage[0];
            this.nomerAya = startSuraAyaOnPage[1];
        } else {
            this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
            this.nomerAya = intent.getIntExtra("nomerAya", 1);
        }
        Log.d(DB_GBookmarks.LOG_TAG, " OnCreate nomerSuri = " + this.nomerSuri + " nomerAya = " + this.nomerAya);
        this.playerHelper = new PlayQuran_ListMiX(this, this.nomerSuri, this.nomerAya, this);
        this.pageAdapter = new QTxtPageObjectAdapter(this, this.playerHelper, this.prishol_Ot);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(getPagePos_OPEN(intExtra));
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran"));
        this.collapsingToolbarLayout.setTitle(getPageName(intExtra));
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Quran_Text_Page_Activity.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Quran_Text_Page_Activity.this.mTitle.setText(Quran_Text_Page_Activity.this.getPageName(i));
            }
        });
        this.mTitle.setText("cтр. " + this.digQPage.reverseNumPager(intExtra));
        this.mViewPager.setPageTransformer(true, new CubeOutTransformer());
        this.sPref.registerOnSharedPreferenceChangeListener(this);
    }

    private int getPagePos_OPEN(int i) {
        return !this.isQuranDirection ? reverseNumPager(i) - 2 : i;
    }

    private int getPagePos(int i) {
        return this.isQuranDirection ? reverseNumPager(i) : i;
    }

    public String getPageName(int i) {
        return "cтр. " + getPagePos(i + 1);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.quran_txt_page, menu);
        menu.findItem(R.id.item_quran_direction).setChecked(this.isQuranDirection);
        menu.findItem(R.id.item_text_mode).setChecked(this.isTxtListMode);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_TXT_PAGE);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, PrefFastFonts.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_TXT_PAGE);
                intent2.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_quran_direction /* 2131296579 */:
                this.isQuranDirection = !this.sPref.getBoolean(DIRECTION_TXT_PAGE, true);
                menuItem.setChecked(this.isQuranDirection);
                this.sPref.edit().putBoolean(DIRECTION_TXT_PAGE, this.isQuranDirection).apply();
                int reverseNumPager = reverseNumPager(this.mViewPager.getCurrentItem()) - 2;
                if (!this.isQuranDirection) {
                    new VaiToast(this, "Листание направо (привычное)", 17, 0, 1);
                } else {
                    new VaiToast(this, "Листание налево (Коран)", 17, 0, 1);
                }
                refreshAdapterData(reverseNumPager);
                break;
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
            case R.id.item_text_mode /* 2131296606 */:
                this.isTxtListMode = !this.isTxtListMode;
                menuItem.setChecked(this.isTxtListMode);
                refreshAdapterLite();
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void refreshAdapterData(int i) {
        this.pageAdapter = new QTxtPageObjectAdapter(this, this.playerHelper, this.prishol_Ot);
        this.pageAdapter.setMode(this.isTxtListMode);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(i);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        refreshAdapterLite();
        if (str.equals(PrefFastBack.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(PrefFastBack.KEY_FON, "back_24"), "drawable", "ing.galgaev.quran"));
        }
    }

    private void refreshAdapterLite() {
        int currentItem = this.mViewPager.getCurrentItem();
        this.pageAdapter.setMode(this.isTxtListMode);
        this.pageAdapter.changeVISIBILITY();
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }

    private int checkOnPageSuraAya(int i, int i2) {
        int pageNumBySuraAya = this.digQPage.getPageNumBySuraAya(i, i2);
        return this.isQuranDirection ? this.digQPage.reverseNumPager(pageNumBySuraAya) : pageNumBySuraAya - 1;
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioNextStep(int i, int i2, int i3) {
        Log.d(Log.MY_LOGS, "verTXT " + i + " playerPosSura " + i2 + " playerPosAya " + i3);
        this.pageAdapter.playingNow(checkOnPageSuraAya(i2, i3), i2, i3);
        this.appBar.setExpanded(false, true);
    }

    @Override // ing.galgaev.quran.common.PlayQuran_ListMiX.AudioLink
    public void audioStop(int i, int i2) {
        this.pageAdapter.playingNow(checkOnPageSuraAya(i, i2), i, -1);
    }

    /* JADX WARN: Code restructure failed: missing block: B:30:0x0040, code lost:
    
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
            r3 = 1
            r4 = 0
            if (r1 == r2) goto L68
            androidx.coordinatorlayout.widget.CoordinatorLayout r1 = r6.coordinLay     // Catch: java.lang.IllegalArgumentException -> L1e
            r1.dispatchTouchEvent(r7)     // Catch: java.lang.IllegalArgumentException -> L1e
        L1e:
            if (r0 == 0) goto L5f
            if (r0 == r3) goto L5c
            if (r0 == r2) goto L26
            goto L9f
        L26:
            float r7 = r6.start_Y
            float r0 = r6.y
            float r1 = r6.start_X
            float r5 = r6.x
            ing.galgaev.quran.common.FingerDirection r7 = ing.galgaev.quran.common.FingerDirection.get(r7, r0, r1, r5)
            if (r7 == 0) goto L9f
            int[] r0 = ing.galgaev.quran.activity.Quran_Text_Page_Activity.AnonymousClass2.$SwitchMap$ing$galgaev$quran$common$FingerDirection
            int r7 = r7.ordinal()
            r7 = r0[r7]
            r0 = 1112014848(0x42480000, float:50.0)
            if (r7 == r3) goto L43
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
            r6.isMovingDetectCount = r4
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
            int r1 = r1 + r3
            r6.isMovingDetectCount = r1
            r5 = 23
            if (r1 >= r5) goto L74
            return r4
        L74:
            int r1 = r6.propuskTochChangeFontSize
            int r1 = r1 + r3
            r6.propuskTochChangeFontSize = r1
            int r1 = r6.propuskTochChangeFontSize
            if (r1 <= r3) goto L80
            r6.propuskTochChangeFontSize = r4
            return r4
        L80:
            r1 = r0 & 8
            int r1 = r7.findPointerIndex(r1)
            if (r0 != r2) goto L9f
            r0 = -1
            if (r1 == r0) goto L9f
            float r0 = r7.getY(r4)     // Catch: java.lang.IllegalArgumentException -> L98
            float r7 = r7.getY(r3)     // Catch: java.lang.IllegalArgumentException -> L98
            float r0 = r0 - r7
            r6.fontSizeChange(r0)     // Catch: java.lang.IllegalArgumentException -> L98
            goto L9f
        L98:
            java.lang.String r7 = ing.galgaev.quran.common.Log.MY_LOGS
            java.lang.String r0 = ", IllegalArgumentException"
            ing.galgaev.quran.common.Log.d(r7, r0)
        L9f:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.activity.Quran_Text_Page_Activity.dispatchTouchEvent(android.view.MotionEvent):boolean");
    }

    /* renamed from: ing.galgaev.quran.activity.Quran_Text_Page_Activity$2, reason: invalid class name */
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

    private void fontSizeChange(float f) {
        this.pageAdapter.fontSizeTwoFingers(f);
    }
}
