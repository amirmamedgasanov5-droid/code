package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.adapters.QuranTextPageObjectAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.FingerDirection;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.ListRecitationController;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.UtilsQuranPage;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.widgets.ToastBar;

public class TextPageActivity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, ListRecitationController.AudioLink {
    public static final String DIRECTION_TXT_PAGE = "Quran_direction";
    public static final String MODE_TXT_PAGE = "Quran_txt_mode";
    public static final String PAGE_NUM = "page";
    public static final String PREF_TXT_PAGE = "pref_txtpageQuran";
    private AppBarLayout appBar;
    CollapsingToolbarLayout collapsingToolbarLayout;
    private CoordinatorLayout coordinLay;
    private UtilsQuranPage digQPage;
    int isMovingDetectCount;
    private boolean isQuranDirection;
    private boolean isTxtListMode;
    private TextView mTitle;
    private ViewPager mViewPager;
    private int nomerAya;
    private int nomerSuri;
    private QuranTextPageObjectAdapter pageAdapter;
    private ListRecitationController playerHelper;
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

    @Override
    public void audioBottom_Next(int i) {
    }

    @Override
    public void audioBottom_Previous(int i) {
    }

    @Override
    public void audioError(int i) {
    }

    int reverseNumPager(int i) {
        return (i - 605) * (-1);
    }

    @Override
    protected void onStart() {
        this.playerHelper.bindServicePlayer();
        super.onStart();
    }

    @Override
    protected void onStop() {
        this.playerHelper.unBindService();
        super.onStop();
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
    }

    @Override
    protected void onPause() {
        super.onPause();
    }

    @Override
    protected void onResume() {
        super.onResume();
    }

    @Override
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
        this.mTitle.setTypeface(Typeface.createFromAsset(getAssets(), SettingsFonts.RU_FONT_13), 1);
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
        } else if (this.prishol_Ot.equals("app.sakina.reader_preferences")) {
            this.isTxtListMode = false;
        }
        this.digQPage = new UtilsQuranPage(this);
        if (intExtra != -1) {
            int[] startSuraAyaOnPage = this.digQPage.getStartSuraAyaOnPage(intExtra);
            this.nomerSuri = startSuraAyaOnPage[0];
            this.nomerAya = startSuraAyaOnPage[1];
        } else {
            this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
            this.nomerAya = intent.getIntExtra("nomerAya", 1);
        }
        AppLog.d(BookmarksDb.LOG_TAG, " OnCreate nomerSuri = " + this.nomerSuri + " nomerAya = " + this.nomerAya);
        this.playerHelper = new ListRecitationController(this, this.nomerSuri, this.nomerAya, this);
        this.pageAdapter = new QuranTextPageObjectAdapter(this, this.playerHelper, this.prishol_Ot);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(getPagePos_OPEN(intExtra));
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader"));
        this.collapsingToolbarLayout.setTitle(getPageName(intExtra));
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrollStateChanged(int i) {
            }

            @Override
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override
            public void onPageSelected(int i) {
                TextPageActivity.this.mTitle.setText(TextPageActivity.this.getPageName(i));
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

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.quran_txt_page, menu);
        menu.findItem(R.id.item_quran_direction).setChecked(this.isQuranDirection);
        menu.findItem(R.id.item_text_mode).setChecked(this.isTxtListMode);
        return super.onCreateOptionsMenu(menu);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, QuickBackgroundActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_TXT_PAGE);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, QuickFontsActivity.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, PREF_TXT_PAGE);
                intent2.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_quran_direction /* 2131296579 */:
                this.isQuranDirection = !this.sPref.getBoolean(DIRECTION_TXT_PAGE, true);
                menuItem.setChecked(this.isQuranDirection);
                this.sPref.edit().putBoolean(DIRECTION_TXT_PAGE, this.isQuranDirection).apply();
                int reverseNumPager = reverseNumPager(this.mViewPager.getCurrentItem()) - 2;
                if (!this.isQuranDirection) {
                    new ToastBar(this, "Листание направо (привычное)", 17, 0, 1);
                } else {
                    new ToastBar(this, "Листание налево (Коран)", 17, 0, 1);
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
        this.pageAdapter = new QuranTextPageObjectAdapter(this, this.playerHelper, this.prishol_Ot);
        this.pageAdapter.setMode(this.isTxtListMode);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(i);
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        refreshAdapterLite();
        if (str.equals(QuickBackgroundActivity.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(QuickBackgroundActivity.KEY_FON, "back_24"), "drawable", "app.sakina.reader"));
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

    @Override
    public void audioNextStep(int i, int i2, int i3) {
        AppLog.d(AppLog.MY_LOGS, "verTXT " + i + " playerPosSura " + i2 + " playerPosAya " + i3);
        this.pageAdapter.playingNow(checkOnPageSuraAya(i2, i3), i2, i3);
        this.appBar.setExpanded(false, true);
    }

    @Override
    public void audioStop(int i, int i2) {
        this.pageAdapter.playingNow(checkOnPageSuraAya(i, i2), i, -1);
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

    private void fontSizeChange(float f) {
        this.pageAdapter.fontSizeTwoFingers(f);
    }
}
