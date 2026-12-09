package ing.galgaev.quran.activity;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import androidx.appcompat.app.ActionBarDrawerToggle;
import androidx.appcompat.app.AppCompatActivity;
import androidx.appcompat.widget.Toolbar;
import androidx.core.content.ContextCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.viewpager.widget.ViewPager;
import com.google.android.material.appbar.AppBarLayout;
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.NamesPageObjectAdapter;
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
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class Names_Activity extends AppCompatActivity implements View.OnClickListener, SharedPreferences.OnSharedPreferenceChangeListener, SeekBar.OnSeekBarChangeListener {
    static final String BROADCAST_ACTION = "ing.galgaev.quran.common.PlayBonusAudio";
    public static final String BR_RESULT = "result";
    public static final String BR_STATUS = "status";
    private static final String KEY_SAVE_PAGE_NUM = "start_page_pos";
    static final String MP3 = ".mp3";
    public static final String NAMES = "pref_Names";
    static final String adrBegin = "https://www.quran.ink/mp3/imena_sharh/sharh/";
    static boolean isPlayerStarted;
    private AppBarLayout appBarLayout;
    BroadcastReceiver br;
    String[] count;
    int curentPagePos;
    private DrawerLayout drawer_layout;
    private FABS_Common fabs;
    private ThemeFontsConfig fonts_thems;
    Intent intentBind;
    int isMovingDetectCount;
    private ImageView ivPlay;
    private ImageView ivPlayerKill;
    private ImageView ivRepeat;
    private LinearLayout loadingPanel;
    DrawerLayout mBokovoiLayout;
    private ViewPager mViewPager;
    String[] names;
    private NamesPageObjectAdapter namesAdapter;
    String[] namesArabic;
    String[] namesRussia;
    String[] namesTrascript;
    int playNowPage;
    RelativeLayout playerPanel;
    private SeekBar playerSeekBar;
    BonusPlayerService playerService;
    private ProgressBar progressDownloadBar;
    int propuskTochChangeFontSize;
    String[] rank;
    ServiceConnection sConn;
    private SharedPreferences sPref;
    PrefStarsCommon starsConf;
    float start_X;
    float start_Y;
    ActionBarDrawerToggle toggle;
    private Toolbar toolbar;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабский", "Перевод", ""};
    boolean isPlayerAlive = false;
    private boolean isBottomEnable = true;
    int[] namesInOnePage_resid = {R.array.names_dev_1, R.array.names_dev_2, R.array.names_dev_3, R.array.names_dev_4, R.array.names_dev_5, R.array.names_dev_6, R.array.names_dev_7, R.array.names_dev_8, R.array.names_dev_9, R.array.names_dev_10, R.array.names_dev_11, R.array.names_dev_12, R.array.names_dev_13, R.array.names_dev_14, R.array.names_dev_15, R.array.names_dev_16, R.array.names_dev_17, R.array.names_dev_18, R.array.names_dev_19, R.array.names_dev_20, R.array.names_dev_21, R.array.names_dev_22, R.array.names_dev_23, R.array.names_dev_24, R.array.names_dev_25, R.array.names_dev_26, R.array.names_dev_27, R.array.names_dev_28, R.array.names_dev_29, R.array.names_dev_30, R.array.names_dev_31, R.array.names_dev_32, R.array.names_dev_33, R.array.names_dev_34, R.array.names_dev_35, R.array.names_dev_36, R.array.names_dev_37, R.array.names_dev_38, R.array.names_dev_39, R.array.names_dev_40, R.array.names_dev_41, R.array.names_dev_42, R.array.names_dev_43, R.array.names_dev_44, R.array.names_dev_45, R.array.names_dev_46, R.array.names_dev_47, R.array.names_dev_48, R.array.names_dev_49, R.array.names_dev_50, R.array.names_dev_51, R.array.names_dev_52, R.array.names_dev_53, R.array.names_dev_54, R.array.names_dev_55, R.array.names_dev_56, R.array.names_dev_57, R.array.names_dev_58, R.array.names_dev_59, R.array.names_dev_60, R.array.names_dev_61, R.array.names_dev_62, R.array.names_dev_63, R.array.names_dev_64, R.array.names_dev_65};
    boolean bound = false;
    String[] inetADR = {"1-4.mp3", "5-7.mp3", "8.mp3", "9.mp3", "10.mp3", "11.mp3", "12.mp3", "13-14.mp3", "15.mp3", "16-21.mp3", "22.mp3", "23.mp3", "24.mp3", "25-27.mp3", "28.mp3", "29.mp3", "30.mp3", "31.mp3", "32.mp3", "33.mp3", "34.mp3", "35.mp3", "36-37.mp3", "38-39.mp3", "40-41.mp3", "42.mp3", "43.mp3", "44.mp3", "45.mp3", "46-47.mp3", "48-49.mp3", "50-54.mp3", "55.mp3", "56-57.mp3", "58-59.mp3", "60.mp3", "61.mp3", "62.mp3", "63-65.mp3", "66-67.mp3", "68.mp3", "69-72.mp3", "73.mp3", "74.mp3", "75.mp3", "76.mp3", "77.mp3", "78.mp3", "79.mp3", "80.mp3", "81.mp3", "82.mp3", "83.mp3", "84.mp3", "85.mp3", "86-87.mp3", "88.mp3", "89-91.mp3", "92-93.mp3", "94.mp3", "95.mp3", "96.mp3", "97.mp3", "98.mp3", "99.mp3"};

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(PrefFastBack.KEY_FON, NamesPageObjectAdapter.DEF_BACKGROUND);
            edit.putInt(MenuF_Fonts.FONT_KEY_INDENT_GROUP, 15);
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.apply();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.aslan_theme_color));
        }
        setContentView(R.layout.names_base);
        this.drawer_layout = (DrawerLayout) findViewById(R.id.drawer_layout);
        this.appBarLayout = (AppBarLayout) findViewById(R.id.app_bar);
        this.toolbar = (Toolbar) findViewById(R.id.toolbar);
        setSupportActionBar(this.toolbar);
        this.sPref = getSharedPreferences(NAMES, 0);
        perviiPuskCheck();
        this.starsConf = new PrefStarsCommon(this, NAMES);
        this.fonts_thems = new ThemeFontsConfig(this, NAMES);
        this.curentPagePos = getIntent().getIntExtra("page", 0);
        Resources resources = getResources();
        this.namesArabic = resources.getStringArray(R.array.namesofGod_arabic);
        this.namesRussia = resources.getStringArray(R.array.namesofGod_rus);
        this.namesTrascript = resources.getStringArray(R.array.namesofGod_transcript);
        this.namesAdapter = new NamesPageObjectAdapter(this, this.namesInOnePage_resid, this.namesArabic, this.namesRussia, this.namesTrascript);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.namesAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        slushaemPager(this.mViewPager);
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        savePagerPosition(this.curentPagePos);
        this.playerPanel = (RelativeLayout) findViewById(R.id.player_panel);
        this.playerPanel.setVisibility(8);
        this.loadingPanel = (LinearLayout) findViewById(R.id.linLay_loading_panel);
        this.progressDownloadBar = (ProgressBar) findViewById(R.id.progressBarLoading);
        this.playerSeekBar = (SeekBar) findViewById(R.id.seekBar);
        this.playerSeekBar.setOnSeekBarChangeListener(this);
        this.ivPlay = (ImageView) findViewById(R.id.ivPlay);
        this.ivRepeat = (ImageView) findViewById(R.id.ivRepeat);
        this.ivPlayerKill = (ImageView) findViewById(R.id.ivKill);
        this.ivPlayerKill.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Names_Activity.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Names_Activity.this.startService(new Intent(Names_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "stop"));
            }
        });
        this.ivPlay.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Names_Activity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Names_Activity.this.actionPlayButtom();
            }
        });
        this.ivRepeat.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Names_Activity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Names_Activity.this.startService(new Intent(Names_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "repeat"));
            }
        });
        this.fabs = new FABS_Common(this);
        bindServicePlayer();
        Broadcast_Connection();
    }

    private void bokovayaPanel() {
        this.mBokovoiLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        this.toggle = new ActionBarDrawerToggle(this, this.mBokovoiLayout, this.toolbar, R.string.drawer_open, R.string.drawer_close) { // from class: ing.galgaev.quran.activity.Names_Activity.4
            @Override // androidx.appcompat.app.ActionBarDrawerToggle, androidx.drawerlayout.widget.DrawerLayout.DrawerListener
            public void onDrawerClosed(View view) {
            }

            @Override // androidx.appcompat.app.ActionBarDrawerToggle, androidx.drawerlayout.widget.DrawerLayout.DrawerListener
            public void onDrawerOpened(View view) {
            }
        };
        this.toggle.syncState();
    }

    private void slushaemPager(ViewPager viewPager) {
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Names_Activity.5
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Names_Activity.this.curentPagePos = i;
            }
        });
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.names, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        Intent intent = new Intent();
        switch (menuItem.getItemId()) {
            case R.id.item_add_reminder /* 2131296540 */:
                sddReminder(this.mViewPager.getCurrentItem());
                break;
            case R.id.item_download_all_audio /* 2131296551 */:
                intent.setClass(this, Frag_box_Download.class);
                intent.putExtra("openFrag", 4);
                intent.putExtra("version", 3);
                startActivity(intent);
                break;
            case R.id.item_names_from_assaadi /* 2131296566 */:
                intent.setClass(this, Common_Page_Activity.class);
                intent.putExtra("page", 0);
                intent.putExtra("glavi", R.array.tolkovanie_names_chap);
                intent.putExtra("id_res_names", R.array.tolkovanie_names_res_cont_names);
                startActivity(intent);
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, NAMES);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                intent.setClass(this, PrefFastFonts.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, NAMES);
                intent.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                startActivity(intent);
                break;
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    private void sddReminder(int i) {
        Intent intent = new Intent(this, (Class<?>) ReminderAdd_One_Activity.class);
        intent.putExtra("title", Panel_Construction.BOOK_NAMES);
        intent.putExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 2);
        intent.putExtra("link", i + "");
        startActivity(intent);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        killPlayer();
        super.onBackPressed();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        unBindService();
        unregisterReceiver(this.br);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Names onSharedPreferenceChanged  key = " + str);
        if (str.equals(KEY_SAVE_PAGE_NUM)) {
            return;
        }
        this.namesAdapter.changeVISIBILITY();
        int currentItem = this.mViewPager.getCurrentItem();
        this.mViewPager.setAdapter(this.namesAdapter);
        this.mViewPager.setCurrentItem(currentItem);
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

    private void savePagerPosition(int i) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(KEY_SAVE_PAGE_NUM, i);
        edit.commit();
    }

    private void Broadcast_Connection() {
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.activity.Names_Activity.6
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int longExtra = (int) intent.getLongExtra("result", 0L);
                if (intExtra == 100) {
                    Names_Activity.this.statePlay();
                }
                if (intExtra == 101) {
                    Names_Activity.this.playerSeekBar.setMax(longExtra);
                }
                if (intExtra == 205) {
                    Names_Activity.this.isBottomEnable = true;
                    Names_Activity.this.loadingPanel.setVisibility(8);
                    Names_Activity.this.playNewPos(new int[]{longExtra, 0});
                }
                if (intExtra == 200) {
                    Names_Activity.this.isBottomEnable = false;
                    Names_Activity.this.loadingPanel.setVisibility(0);
                }
                if (intExtra == 201) {
                    Log.d(DB_GBookmarks.LOG_TAG, "Загружено на " + longExtra);
                    Names_Activity.this.progressDownloadBar.setProgress(longExtra);
                }
                if (intExtra == 102) {
                    Names_Activity.this.playerSeekBar.setProgress(longExtra);
                }
                if (intExtra == 190) {
                    Names_Activity.this.statePause();
                }
                if (intExtra == 199) {
                    Names_Activity.this.playerPanel.setVisibility(8);
                    Names_Activity names_Activity = Names_Activity.this;
                    names_Activity.isPlayerAlive = false;
                    names_Activity.killPlayer();
                }
                if (intExtra == 151) {
                    Names_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_on_white_24dp);
                }
                if (intExtra == 150) {
                    Names_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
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
        this.ivPlay.setImageResource(android.R.drawable.ic_media_pause);
        this.playerPanel.setVisibility(0);
        this.isPlayerAlive = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void actionPlayButtom() {
        playNewPos(new int[]{this.mViewPager.getCurrentItem(), 0});
        this.playerPanel.setVisibility(0);
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
        this.playerService.audioPosStartChange();
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.playerService.setNewAudioPos(seekBar.getProgress());
    }

    private void bindServicePlayer() {
        this.intentBind = new Intent("ing.galgaev.quran.service.BonusPlayerService");
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.activity.Names_Activity.7
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "Names_Activity onServiceConnected!!");
                Names_Activity names_Activity = Names_Activity.this;
                names_Activity.bound = true;
                names_Activity.playerService = ((BonusPlayerService.MyBinder) iBinder).getService();
                Names_Activity.this.playerService.refreshPlayerData();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "Names_Activity onServiceDisconnected!!");
                Names_Activity.this.bound = false;
            }
        };
        bindService(new Intent(this, (Class<?>) BonusPlayerService.class), this.sConn, 0);
    }

    public void playNewPos(int[] iArr) {
        if (!this.isBottomEnable) {
            new VaiToast(this, "Идет Загрузка", 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS);
            return;
        }
        isPlayerStarted = true;
        int i = iArr[0];
        String str = (i + 1) + MP3;
        startService(new Intent(this, (Class<?>) BonusPlayerService.class).putExtra("posData", iArr).putExtra("localPath", "Names/sharh").putExtra("fileName", str).putExtra("inetURL", "https://www.quran.ink/mp3/imena_sharh/sharh/" + this.inetADR[i]).putExtra("title", Panel_Construction.BOOK_NAMES).putExtra("summary", this.namesAdapter.getPageNames(this.mViewPager.getCurrentItem())));
    }

    public void killPlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "Names_Activity - K I L L play");
        isPlayerStarted = false;
        unBindService();
    }

    private void unBindService() {
        isPlayerStarted = false;
        if (this.bound) {
            unbindService(this.sConn);
            this.bound = false;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                this.starsConf.addOrRemoveStar(this.mViewPager.getCurrentItem());
                break;
            case R.id.fab_2 /* 2131296488 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.fab_3 /* 2131296489 */:
                actionPlayButtom();
                break;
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
            androidx.drawerlayout.widget.DrawerLayout r1 = r6.drawer_layout     // Catch: java.lang.IllegalArgumentException -> L1e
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
            int[] r0 = ing.galgaev.quran.activity.Names_Activity.AnonymousClass8.$SwitchMap$ing$galgaev$quran$common$FingerDirection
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
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.activity.Names_Activity.dispatchTouchEvent(android.view.MotionEvent):boolean");
    }

    /* renamed from: ing.galgaev.quran.activity.Names_Activity$8, reason: invalid class name */
    static /* synthetic */ class AnonymousClass8 {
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
        this.namesAdapter.fontSizeTwoFingers(f);
    }
}
