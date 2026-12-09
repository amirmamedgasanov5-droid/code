package ing.galgaev.quran.activity;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Vibrator;
import android.view.Display;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.content.ContextCompat;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.RotateUpTransformer;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.snackbar.Snackbar;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.KrepostPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.FABS_Common;
import ing.galgaev.quran.common.FingerDirection;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment;
import ing.galgaev.quran.download.Frag_box_Download;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class Krepost_Activity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, AppBarLayout.OnOffsetChangedListener, View.OnClickListener, SeekBar.OnSeekBarChangeListener {
    static final String BROADCAST_ACTION = "ing.galgaev.quran.common.PlayBonusAudio";
    public static final String BR_RESULT = "result";
    public static final String BR_STATUS = "status";
    private static final int IC_SHOW_STARS_OFF = 2131231223;
    private static final int IC_SHOW_STARS_ON = 2131231224;
    private static final String KEY_SAVE_PAGE_NUM = "start_page_pos";
    public static final String KREPOST = "pref_Krepost";
    private AppBarLayout appBarLayout;
    BroadcastReceiver br;
    private Button bt_Salhash;
    int chetkiCount;
    private int chetkiCountState;
    int[] chetkiPage;
    private CoordinatorLayout coordinLay;
    int curentPagePos;
    private int disHeight;
    private int disWidth;
    private FABS_Common fabs;
    ThemeFontsConfig fonts_thems;
    Intent intentBind;
    private boolean isAudioOn;
    private boolean isChetkiVisible;
    private boolean isMoving;
    int isMovingDetectCount;
    private boolean isSalhashON;
    boolean isShowOnlyFavorite;
    private boolean isShowPlayerPanel;
    private ImageView ivPlay;
    private ImageView ivPlayerKill;
    private ImageView ivRepeat;
    private KrepostPageObjectAdapter krepostAdapter;
    private LinearLayout loadingPanel;
    private ViewPager mViewPager;
    private Menu menu;
    MenuItem menuSalhash;
    RelativeLayout playerPanel;
    private SeekBar playerSeekBar;
    BonusPlayerService playerService;
    private ProgressBar progressDownloadBar;
    int propuskTochChangeFontSize;
    ServiceConnection sConn;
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
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    boolean isPlayerAlive = false;
    private boolean isBottomEnable = true;
    boolean bound = false;

    @Override // com.google.android.material.appbar.AppBarLayout.OnOffsetChangedListener, com.google.android.material.appbar.AppBarLayout.BaseOnOffsetChangedListener
    public void onOffsetChanged(AppBarLayout appBarLayout, int i) {
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(PrefFastBack.KEY_FON, KrepostPageObjectAdapter.DEF_BACKGROUND);
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.commit();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        getWindow().addFlags(128);
        this.vibrator = (Vibrator) getSystemService("vibrator");
        setContentView(R.layout.krepost_base);
        this.coordinLay = (CoordinatorLayout) findViewById(R.id.CoordBaseLayout);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.app_bar);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(this.toolbar);
        if (bundle != null) {
            if (bundle.containsKey("OnlyStars")) {
                this.isShowOnlyFavorite = bundle.getBoolean("OnlyStars");
            }
            if (bundle.containsKey("SalhashCount")) {
                this.chetkiCountState = bundle.getInt("SalhashCount");
                Log.d(DB_GBookmarks.LOG_TAG, "chetkiCount chetkiCount chetkiCount chetkiCount chetkiCount     " + this.chetkiCount);
            }
        }
        this.fabs = new FABS_Common(this);
        salhashButtonInit();
        this.fonts_thems = new ThemeFontsConfig(this, "pref_Krepost");
        this.sPref = getSharedPreferences("pref_Krepost", 0);
        setBarNight(this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false));
        perviiPuskCheck();
        this.starsConf = new PrefStarsCommon(this, "pref_Krepost");
        this.isSalhashON = this.sPref.getBoolean("salhashON", false);
        this.isAudioOn = this.sPref.getBoolean("audioON", true);
        this.isShowPlayerPanel = this.sPref.getBoolean("mediaPanelON", true);
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(PrefFastBack.KEY_FON, "back_9"), "drawable", "ing.galgaev.quran"));
        this.curentPagePos = getIntent().getIntExtra("page", 0);
        this.chetkiPage = getResources().getIntArray(R.array.krepost_chetki);
        this.bt_Salhash.setVisibility(4);
        this.isChetkiVisible = false;
        setupStandartPager();
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        savePagerPosition(this.curentPagePos);
        playerPanel();
        bindServicePlayer();
        Broadcast_Connection();
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        this.disWidth = point.x;
        this.disHeight = point.y;
    }

    private void setBarNight(boolean z) {
        if (!z || Build.VERSION.SDK_INT < 21) {
            return;
        }
        getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.black));
    }

    private void salhashButtonInit() {
        this.bt_Salhash = (Button) findViewById(R.id.bt_salhash);
        this.bt_Salhash.setOnTouchListener(new View.OnTouchListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.1
            @Override // android.view.View.OnTouchListener
            public boolean onTouch(View view, MotionEvent motionEvent) {
                int action = motionEvent.getAction();
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
                if (view.getId() != R.id.bt_salhash) {
                    return false;
                }
                if (action == 0) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ACTION_DOWN");
                    if (Krepost_Activity.this.isMoving) {
                        view.setLayoutParams(layoutParams);
                    }
                } else if (action == 1) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ACTION_UP");
                    if (!Krepost_Activity.this.isMoving) {
                        Button button = Krepost_Activity.this.bt_Salhash;
                        StringBuilder sb = new StringBuilder();
                        Krepost_Activity krepost_Activity = Krepost_Activity.this;
                        int i = krepost_Activity.chetkiCount - 1;
                        krepost_Activity.chetkiCount = i;
                        sb.append(i);
                        sb.append("");
                        button.setText(sb.toString());
                        if (Krepost_Activity.this.chetkiCount == 0) {
                            Krepost_Activity.this.vibrator.vibrate(300L);
                            Krepost_Activity.this.mViewPager.setCurrentItem(Krepost_Activity.this.curentPagePos + 1);
                        }
                    }
                    if (Krepost_Activity.this.isMoving) {
                        layoutParams.bottomMargin = (Krepost_Activity.this.disHeight - ((int) motionEvent.getRawY())) - (view.getHeight() / 2);
                        layoutParams.rightMargin = (Krepost_Activity.this.disWidth - ((int) motionEvent.getRawX())) - (view.getWidth() / 2);
                        view.setLayoutParams(layoutParams);
                        Krepost_Activity.this.isMoving = false;
                    }
                    Krepost_Activity.this.isMovingDetectCount = 0;
                } else if (action == 2) {
                    Log.d(DB_GBookmarks.LOG_TAG, "ACTION_MOVE");
                    Krepost_Activity.this.isMovingDetectCount++;
                    Log.d(DB_GBookmarks.LOG_TAG, "isMovingDetectCount" + Krepost_Activity.this.isMovingDetectCount);
                    if (Krepost_Activity.this.isMovingDetectCount > 15) {
                        if (Krepost_Activity.this.isMovingDetectCount < 17) {
                            Krepost_Activity.this.vibrator.vibrate(50L);
                        }
                        Krepost_Activity.this.isMoving = true;
                        layoutParams.bottomMargin = (Krepost_Activity.this.disHeight - ((int) motionEvent.getRawY())) - (view.getHeight() / 2);
                        layoutParams.rightMargin = (Krepost_Activity.this.disWidth - ((int) motionEvent.getRawX())) - (view.getWidth() / 2);
                        view.setLayoutParams(layoutParams);
                    }
                }
                return true;
            }
        });
    }

    private void playerPanel() {
        this.playerPanel = (RelativeLayout) findViewById(R.id.player_panel);
        this.playerPanel.setVisibility(8);
        this.loadingPanel = (LinearLayout) findViewById(R.id.linLay_loading_panel);
        this.progressDownloadBar = (ProgressBar) findViewById(R.id.progressBarLoading);
        this.playerSeekBar = (SeekBar) findViewById(R.id.seekBar);
        this.playerSeekBar.setOnSeekBarChangeListener(this);
        this.ivPlay = (ImageView) findViewById(R.id.ivPlay);
        this.ivRepeat = (ImageView) findViewById(R.id.ivRepeat);
        this.ivPlayerKill = (ImageView) findViewById(R.id.ivKill);
        this.ivPlayerKill.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Krepost_Activity.this.startService(new Intent(Krepost_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "stop"));
                Krepost_Activity.this.killPlayer();
                Krepost_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
            }
        });
        this.ivPlay.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Krepost_Activity.this.krepostAdapter.playNewPos(new int[]{Krepost_Activity.this.mViewPager.getCurrentItem() + 1, 1});
            }
        });
        this.ivRepeat.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Krepost_Activity.this.startService(new Intent(Krepost_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "repeat"));
            }
        });
    }

    private void snackBarShow(View view) {
        Snackbar.make(view, "Message is deleted", 0).setAction("UNDO", new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view2) {
                Snackbar.make(view2, "Message is restored!", -1).show();
            }
        }).show();
    }

    private void setupStandartPager() {
        this.krepostAdapter = new KrepostPageObjectAdapter(this, this.isShowOnlyFavorite);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        this.mViewPager.setPageTransformer(true, new RotateUpTransformer());
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Krepost_Activity.6
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Krepost_Activity krepost_Activity = Krepost_Activity.this;
                krepost_Activity.curentPagePos = i;
                krepost_Activity.salhashLogic(i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void salhashLogic(int i) {
        Log.d(DB_GBookmarks.LOG_TAG, "salhashLogic");
        if (this.isSalhashON) {
            int i2 = this.chetkiCountState;
            if (i2 > 0) {
                this.chetkiCount = i2;
                this.chetkiCountState = -1;
            } else {
                this.chetkiCount = this.chetkiPage[i];
            }
            int i3 = this.chetkiCount;
            if (i3 == -1) {
                hideChetki();
            } else {
                showChetki(i3);
            }
        }
    }

    private void showChetki(int i) {
        if (!this.isChetkiVisible) {
            this.bt_Salhash.setVisibility(0);
            this.isChetkiVisible = true;
        }
        this.bt_Salhash.setText(i + "");
    }

    private void hideChetki() {
        if (this.isChetkiVisible) {
            this.bt_Salhash.setVisibility(4);
            this.isChetkiVisible = false;
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.krepost, menu);
        MenuItem findItem = menu.findItem(R.id.item_prefer_show_only_stars);
        findItem.setChecked(this.isShowOnlyFavorite);
        this.menuSalhash = menu.findItem(R.id.item_on_of_salhash);
        this.menuSalhash.setChecked(this.isSalhashON);
        menu.findItem(R.id.item_on_of_player_panel).setChecked(this.isShowPlayerPanel);
        menu.findItem(R.id.item_on_of_audio).setChecked(this.isAudioOn);
        if (this.isShowOnlyFavorite) {
            findItem.setIcon(R.drawable.ic_showed_favorite);
        }
        this.menu = menu;
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_change_audio_pack /* 2131296545 */:
                if (this.bound) {
                    Log.d(DB_GBookmarks.LOG_TAG, "Krepost_Activity  bound service item_change_audio_pack!!");
                    startService(new Intent(this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "stop"));
                    killPlayer();
                }
                int i = this.sPref.getInt("AudioPackNum", 1) == 1 ? 2 : 1;
                SharedPreferences.Editor edit = this.sPref.edit();
                edit.putInt("AudioPackNum", i);
                edit.commit();
                this.krepostAdapter.zagruz();
                new VaiToast(this, "Чтец " + i, 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
                break;
            case R.id.item_download_all_pack /* 2131296553 */:
                Intent intent = new Intent();
                intent.setClass(this, Frag_box_Download.class);
                intent.putExtra("openFrag", 4);
                intent.putExtra("version", this.sPref.getInt("AudioPackNum", 1));
                startActivity(intent);
                break;
            case R.id.item_on_of_audio /* 2131296568 */:
                this.isAudioOn = !this.sPref.getBoolean("audioON", true);
                menuItem.setChecked(this.isAudioOn);
                this.sPref.edit().putBoolean("audioON", this.isAudioOn).commit();
                break;
            case R.id.item_on_of_player_panel /* 2131296569 */:
                this.isShowPlayerPanel = !this.sPref.getBoolean("mediaPanelON", true);
                menuItem.setChecked(this.isShowPlayerPanel);
                this.sPref.edit().putBoolean("mediaPanelON", this.isShowPlayerPanel).commit();
                this.playerPanel.setVisibility(this.isShowPlayerPanel ? 4 : 8);
                break;
            case R.id.item_on_of_salhash /* 2131296570 */:
                this.isSalhashON = !this.sPref.getBoolean("salhashON", false);
                menuItem.setChecked(this.isSalhashON);
                this.sPref.edit().putBoolean("salhashON", this.isSalhashON).commit();
                this.bt_Salhash.setVisibility(4);
                this.isChetkiVisible = false;
                salhashLogic(this.curentPagePos);
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                if (this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
                    this.fonts_thems.dayNightSwitch();
                }
                Intent intent2 = new Intent();
                intent2.setClass(this, PrefFastBack.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Krepost");
                startActivity(intent2);
                break;
            case R.id.item_prefer_show_only_stars /* 2131296576 */:
                if (!this.isShowOnlyFavorite) {
                    savePagerPosition(this.mViewPager.getCurrentItem());
                }
                this.isShowOnlyFavorite = !this.isShowOnlyFavorite;
                if (this.isShowOnlyFavorite) {
                    if (this.starsConf.getStarCorrectedNum(0) == -1) {
                        this.isShowOnlyFavorite = false;
                        new VaiToast(this, "У вас нет Закладок", 48, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
                        menuItem.setIcon(R.drawable.ic_show_favorite);
                    } else {
                        new VaiToast(this, "Только избранные Закладки", 48, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
                        menuItem.setIcon(R.drawable.ic_showed_favorite);
                    }
                } else {
                    menuItem.setIcon(R.drawable.ic_show_favorite);
                }
                menuItem.setChecked(this.isShowOnlyFavorite);
                refreshAdapterData();
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent3 = new Intent();
                intent3.setClass(this, PrefFastFonts.class);
                intent3.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Krepost");
                intent3.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent3.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                startActivity(intent3);
                break;
            case R.id.item_reminder /* 2131296580 */:
                Intent intent4 = new Intent(this, (Class<?>) ReminderAdd_One_Activity.class);
                intent4.putExtra("title", this.krepostAdapter.makeTitle(this.mViewPager.getCurrentItem()));
                intent4.putExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 1);
                intent4.putExtra("link", this.mViewPager.getCurrentItem() + "");
                startActivity(intent4);
                break;
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void refreshAdapterData() {
        this.krepostAdapter = new KrepostPageObjectAdapter(this, this.isShowOnlyFavorite);
        this.mViewPager.setAdapter(this.krepostAdapter);
        if (this.isShowOnlyFavorite) {
            return;
        }
        this.mViewPager.setCurrentItem(this.curentPagePos);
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
        if (str.equals(KEY_SAVE_PAGE_NUM)) {
            return;
        }
        if (str.contains(MenuF_Fonts.COLOR_KEY_ONEOF)) {
            Log.d(DB_GBookmarks.LOG_TAG, "Изменили цвет  key = " + str);
            this.krepostAdapter.changeVISIBILITY();
            this.krepostAdapter.notifyDataSetChanged();
            return;
        }
        if (str.equals(PrefFastBack.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(PrefFastBack.KEY_FON, "back_9"), "drawable", "ing.galgaev.quran"));
        }
        if (str.equals(ThemeFontsConfig.KEY_NIGHT_MODE) && sharedPreferences.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
            setBarNight(true);
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        this.krepostAdapter.changeVISIBILITY();
        int currentItem = this.mViewPager.getCurrentItem();
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        killPlayer();
        super.onBackPressed();
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        this.appBarLayout.addOnOffsetChangedListener((AppBarLayout.OnOffsetChangedListener) this);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        Log.d(DB_GBookmarks.LOG_TAG, "onSaveInstanceState");
        bundle.putBoolean("OnlyStars", this.isShowOnlyFavorite);
        bundle.putInt("SalhashCount", this.chetkiCount);
        Log.d(DB_GBookmarks.LOG_TAG, "chetkiCount chetkiCount chetkiCount chetkiCount onSaveInstanceState     " + this.chetkiCount);
        super.onSaveInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        this.appBarLayout.removeOnOffsetChangedListener((AppBarLayout.OnOffsetChangedListener) this);
        savePagerPosition(this.curentPagePos);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        unBindService();
        unregisterReceiver(this.br);
    }

    private void savePagerPosition(int i) {
        if (this.isShowOnlyFavorite) {
            return;
        }
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(KEY_SAVE_PAGE_NUM, i);
        edit.commit();
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        int i;
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                int currentItem = this.mViewPager.getCurrentItem();
                if (this.isShowOnlyFavorite) {
                    i = this.starsConf.getStarCorrectedNum(currentItem);
                    if (i == -1) {
                        this.isShowOnlyFavorite = false;
                        this.krepostAdapter = new KrepostPageObjectAdapter(this, this.isShowOnlyFavorite);
                        this.mViewPager.setAdapter(this.krepostAdapter);
                        break;
                    }
                } else {
                    i = currentItem;
                }
                this.starsConf.addOrRemoveStar(i);
                if (this.isShowOnlyFavorite) {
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

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
        this.playerService.audioPosStartChange();
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.playerService.setNewAudioPos(seekBar.getProgress());
        Log.d(DB_GBookmarks.LOG_TAG, "onStopTrackingTouch");
    }

    private void bindServicePlayer() {
        this.intentBind = new Intent("ing.galgaev.quran.service.BonusPlayerService");
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.activity.Krepost_Activity.7
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "Krepost_Activity onServiceConnected!!");
                Krepost_Activity krepost_Activity = Krepost_Activity.this;
                krepost_Activity.bound = true;
                krepost_Activity.playerService = ((BonusPlayerService.MyBinder) iBinder).getService();
                Krepost_Activity.this.playerService.refreshPlayerData();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "Krepost_Activity onServiceDisconnected!!");
                Krepost_Activity.this.bound = false;
            }
        };
        bindService(new Intent(this, (Class<?>) BonusPlayerService.class), this.sConn, 0);
    }

    private void Broadcast_Connection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.activity.Krepost_Activity.8
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int longExtra = (int) intent.getLongExtra("result", 0L);
                if (intExtra == 100) {
                    Krepost_Activity.this.statePlay();
                }
                if (intExtra == 101) {
                    Krepost_Activity.this.playerSeekBar.setMax(longExtra);
                }
                if (intExtra == 205) {
                    Krepost_Activity.this.isBottomEnable = true;
                    Krepost_Activity.this.loadingPanel.setVisibility(8);
                    Krepost_Activity.this.krepostAdapter.playNewPos(new int[]{longExtra, 1});
                }
                if (intExtra == 200) {
                    Krepost_Activity.this.isBottomEnable = false;
                    Krepost_Activity.this.loadingPanel.setVisibility(0);
                }
                if (intExtra == 201) {
                    Log.d(DB_GBookmarks.LOG_TAG, "Загружено на " + longExtra);
                    Krepost_Activity.this.progressDownloadBar.setProgress(longExtra);
                }
                if (intExtra == 102) {
                    Log.d(DB_GBookmarks.LOG_TAG, " bound " + Krepost_Activity.this.bound + " isPlayerAlive " + Krepost_Activity.this.isPlayerAlive);
                    Krepost_Activity.this.playerSeekBar.setProgress(longExtra);
                }
                if (intExtra == 190) {
                    Krepost_Activity.this.statePause();
                }
                if (intExtra == 199) {
                    Krepost_Activity.this.playerPanel.setVisibility(8);
                    Krepost_Activity krepost_Activity = Krepost_Activity.this;
                    krepost_Activity.isPlayerAlive = false;
                    krepost_Activity.killPlayer();
                }
                if (intExtra == 151) {
                    Krepost_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_on_white_24dp);
                }
                if (intExtra == 150) {
                    Krepost_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
                }
            }
        };
        registerReceiver(this.br, new IntentFilter(BROADCAST_ACTION));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePause() {
        this.ivPlay.setImageResource(android.R.drawable.ic_media_play);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePlay() {
        if (this.isShowPlayerPanel) {
            this.ivPlay.setImageResource(android.R.drawable.ic_media_pause);
            this.playerPanel.setVisibility(0);
        }
        this.isPlayerAlive = true;
        if (this.bound) {
            return;
        }
        bindServicePlayer();
    }

    public void killPlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "Names_Activity - unBindService K I L L play");
        unBindService();
    }

    private void unBindService() {
        if (this.bound) {
            unbindService(this.sConn);
            this.bound = false;
        }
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
            int[] r0 = ing.galgaev.quran.activity.Krepost_Activity.AnonymousClass9.$SwitchMap$ing$galgaev$quran$common$FingerDirection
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
            java.lang.String r7 = "myLogs"
            java.lang.String r0 = ", IllegalArgumentException"
            ing.galgaev.quran.common.Log.d(r7, r0)
        L9f:
            return r4
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.activity.Krepost_Activity.dispatchTouchEvent(android.view.MotionEvent):boolean");
    }

    /* renamed from: ing.galgaev.quran.activity.Krepost_Activity$9, reason: invalid class name */
    static /* synthetic */ class AnonymousClass9 {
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
        this.fabs.scrollClose();
    }

    private void crutimDownActions() {
        this.fabs.scrollShow();
    }

    private void fontSizeChange(float f) {
        this.krepostAdapter.fontSizeTwoFingers(f);
    }
}
