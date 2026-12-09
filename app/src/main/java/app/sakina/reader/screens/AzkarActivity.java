package app.sakina.reader.screens;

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
import app.sakina.reader.R;
import app.sakina.reader.adapters.AzkarPageObjectAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.FabController;
import app.sakina.reader.core.FingerDirection;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.dialogs.ReminderAddingTaskDialogFragment;
import app.sakina.reader.network.DownloadBoxFragment;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.widgets.ToastBar;
import app.sakina.reader.services.ExtraPlayerService;

public class AzkarActivity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, AppBarLayout.OnOffsetChangedListener, View.OnClickListener, SeekBar.OnSeekBarChangeListener {
    static final String BROADCAST_ACTION = "app.sakina.reader.core.PlayBonusAudio";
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
    private FabController fabs;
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
    private AzkarPageObjectAdapter krepostAdapter;
    private LinearLayout loadingPanel;
    private ViewPager mViewPager;
    private Menu menu;
    MenuItem menuSalhash;
    RelativeLayout playerPanel;
    private SeekBar playerSeekBar;
    ExtraPlayerService playerService;
    private ProgressBar progressDownloadBar;
    int propuskTochChangeFontSize;
    ServiceConnection sConn;
    SharedPreferences sPref;
    StringBuilder shareAzkarBuild;
    PreferenceFavoritesCommon starsConf;
    float start_X;
    float start_Y;
    private Toolbar toolbar;
    Vibrator vibrator;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", "Трансл."};
    public static final String[] imenaFULL = {"Арабский", "Перевод", "Транслитера́ция"};
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    boolean isPlayerAlive = false;
    private boolean isBottomEnable = true;
    boolean bound = false;

    @Override
    public void onOffsetChanged(AppBarLayout appBarLayout, int i) {
    }

    @Override
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(QuickBackgroundActivity.KEY_FON, AzkarPageObjectAdapter.DEF_BACKGROUND);
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.commit();
        }
    }

    @Override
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
                AppLog.d(BookmarksDb.LOG_TAG, "chetkiCount chetkiCount chetkiCount chetkiCount chetkiCount     " + this.chetkiCount);
            }
        }
        this.fabs = new FabController(this);
        salhashButtonInit();
        this.fonts_thems = new ThemeFontsConfig(this, "pref_Krepost");
        this.sPref = getSharedPreferences("pref_Krepost", 0);
        setBarNight(this.sPref.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false));
        perviiPuskCheck();
        this.starsConf = new PreferenceFavoritesCommon(this, "pref_Krepost");
        this.isSalhashON = this.sPref.getBoolean("salhashON", false);
        this.isAudioOn = this.sPref.getBoolean("audioON", true);
        this.isShowPlayerPanel = this.sPref.getBoolean("mediaPanelON", true);
        this.coordinLay.setBackgroundResource(getResources().getIdentifier(this.sPref.getString(QuickBackgroundActivity.KEY_FON, "back_9"), "drawable", "app.sakina.reader"));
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
        this.bt_Salhash.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View view, MotionEvent motionEvent) {
                int action = motionEvent.getAction();
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) view.getLayoutParams();
                if (view.getId() != R.id.bt_salhash) {
                    return false;
                }
                if (action == 0) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ACTION_DOWN");
                    if (AzkarActivity.this.isMoving) {
                        view.setLayoutParams(layoutParams);
                    }
                } else if (action == 1) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ACTION_UP");
                    if (!AzkarActivity.this.isMoving) {
                        Button button = AzkarActivity.this.bt_Salhash;
                        StringBuilder sb = new StringBuilder();
                        AzkarActivity krepost_Activity = AzkarActivity.this;
                        int i = krepost_Activity.chetkiCount - 1;
                        krepost_Activity.chetkiCount = i;
                        sb.append(i);
                        sb.append("");
                        button.setText(sb.toString());
                        if (AzkarActivity.this.chetkiCount == 0) {
                            AzkarActivity.this.vibrator.vibrate(300L);
                            AzkarActivity.this.mViewPager.setCurrentItem(AzkarActivity.this.curentPagePos + 1);
                        }
                    }
                    if (AzkarActivity.this.isMoving) {
                        layoutParams.bottomMargin = (AzkarActivity.this.disHeight - ((int) motionEvent.getRawY())) - (view.getHeight() / 2);
                        layoutParams.rightMargin = (AzkarActivity.this.disWidth - ((int) motionEvent.getRawX())) - (view.getWidth() / 2);
                        view.setLayoutParams(layoutParams);
                        AzkarActivity.this.isMoving = false;
                    }
                    AzkarActivity.this.isMovingDetectCount = 0;
                } else if (action == 2) {
                    AppLog.d(BookmarksDb.LOG_TAG, "ACTION_MOVE");
                    AzkarActivity.this.isMovingDetectCount++;
                    AppLog.d(BookmarksDb.LOG_TAG, "isMovingDetectCount" + AzkarActivity.this.isMovingDetectCount);
                    if (AzkarActivity.this.isMovingDetectCount > 15) {
                        if (AzkarActivity.this.isMovingDetectCount < 17) {
                            AzkarActivity.this.vibrator.vibrate(50L);
                        }
                        AzkarActivity.this.isMoving = true;
                        layoutParams.bottomMargin = (AzkarActivity.this.disHeight - ((int) motionEvent.getRawY())) - (view.getHeight() / 2);
                        layoutParams.rightMargin = (AzkarActivity.this.disWidth - ((int) motionEvent.getRawX())) - (view.getWidth() / 2);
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
        this.ivPlayerKill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                AzkarActivity.this.startService(new Intent(AzkarActivity.this, (Class<?>) ExtraPlayerService.class).putExtra(ExtraPlayerService.PLAYER_ACTION, "stop"));
                AzkarActivity.this.killPlayer();
                AzkarActivity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
            }
        });
        this.ivPlay.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                AzkarActivity.this.krepostAdapter.playNewPos(new int[]{AzkarActivity.this.mViewPager.getCurrentItem() + 1, 1});
            }
        });
        this.ivRepeat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                AzkarActivity.this.startService(new Intent(AzkarActivity.this, (Class<?>) ExtraPlayerService.class).putExtra(ExtraPlayerService.PLAYER_ACTION, "repeat"));
            }
        });
    }

    private void snackBarShow(View view) {
        Snackbar.make(view, "Message is deleted", 0).setAction("UNDO", new View.OnClickListener() {
            @Override
            public void onClick(View view2) {
                Snackbar.make(view2, "Message is restored!", -1).show();
            }
        }).show();
    }

    private void setupStandartPager() {
        this.krepostAdapter = new AzkarPageObjectAdapter(this, this.isShowOnlyFavorite);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        this.mViewPager.setPageTransformer(true, new RotateUpTransformer());
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrollStateChanged(int i) {
            }

            @Override
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override
            public void onPageSelected(int i) {
                AzkarActivity krepost_Activity = AzkarActivity.this;
                krepost_Activity.curentPagePos = i;
                krepost_Activity.salhashLogic(i);
            }
        });
    }

    public void salhashLogic(int i) {
        AppLog.d(BookmarksDb.LOG_TAG, "salhashLogic");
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

    @Override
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

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_change_audio_pack /* 2131296545 */:
                if (this.bound) {
                    AppLog.d(BookmarksDb.LOG_TAG, "Krepost_Activity  bound service item_change_audio_pack!!");
                    startService(new Intent(this, (Class<?>) ExtraPlayerService.class).putExtra(ExtraPlayerService.PLAYER_ACTION, "stop"));
                    killPlayer();
                }
                int i = this.sPref.getInt("AudioPackNum", 1) == 1 ? 2 : 1;
                SharedPreferences.Editor edit = this.sPref.edit();
                edit.putInt("AudioPackNum", i);
                edit.commit();
                this.krepostAdapter.zagruz();
                new ToastBar(this, "Чтец " + i, 80, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
                break;
            case R.id.item_download_all_pack /* 2131296553 */:
                Intent intent = new Intent();
                intent.setClass(this, DownloadBoxFragment.class);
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
                intent2.setClass(this, QuickBackgroundActivity.class);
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
                        new ToastBar(this, "У вас нет Закладок", 48, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
                        menuItem.setIcon(R.drawable.ic_show_favorite);
                    } else {
                        new ToastBar(this, "Только избранные Закладки", 48, ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS);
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
                intent3.setClass(this, QuickFontsActivity.class);
                intent3.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Krepost");
                intent3.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
                intent3.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
                startActivity(intent3);
                break;
            case R.id.item_reminder /* 2131296580 */:
                Intent intent4 = new Intent(this, (Class<?>) ReminderAddOneActivity.class);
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
        this.krepostAdapter = new AzkarPageObjectAdapter(this, this.isShowOnlyFavorite);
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

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        if (str.equals(KEY_SAVE_PAGE_NUM)) {
            return;
        }
        if (str.contains(SettingsFonts.COLOR_KEY_ONEOF)) {
            AppLog.d(BookmarksDb.LOG_TAG, "Изменили цвет  key = " + str);
            this.krepostAdapter.changeVISIBILITY();
            this.krepostAdapter.notifyDataSetChanged();
            return;
        }
        if (str.equals(QuickBackgroundActivity.KEY_FON)) {
            this.coordinLay.setBackgroundResource(getResources().getIdentifier(sharedPreferences.getString(QuickBackgroundActivity.KEY_FON, "back_9"), "drawable", "app.sakina.reader"));
        }
        if (str.equals(ThemeFontsConfig.KEY_NIGHT_MODE) && sharedPreferences.getBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false)) {
            setBarNight(true);
        }
        if (sharedPreferences.getBoolean("Group_Loading", false)) {
            return;
        }
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        this.krepostAdapter.changeVISIBILITY();
        int currentItem = this.mViewPager.getCurrentItem();
        this.mViewPager.setAdapter(this.krepostAdapter);
        this.mViewPager.setCurrentItem(currentItem);
    }

    @Override
    public void onBackPressed() {
        killPlayer();
        super.onBackPressed();
    }

    @Override
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override
    protected void onResume() {
        super.onResume();
        this.appBarLayout.addOnOffsetChangedListener((AppBarLayout.OnOffsetChangedListener) this);
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        AppLog.d(BookmarksDb.LOG_TAG, "onSaveInstanceState");
        bundle.putBoolean("OnlyStars", this.isShowOnlyFavorite);
        bundle.putInt("SalhashCount", this.chetkiCount);
        AppLog.d(BookmarksDb.LOG_TAG, "chetkiCount chetkiCount chetkiCount chetkiCount onSaveInstanceState     " + this.chetkiCount);
        super.onSaveInstanceState(bundle);
    }

    @Override
    protected void onPause() {
        super.onPause();
        this.appBarLayout.removeOnOffsetChangedListener((AppBarLayout.OnOffsetChangedListener) this);
        savePagerPosition(this.curentPagePos);
    }

    @Override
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

    @Override
    public void onClick(View view) {
        int i;
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                int currentItem = this.mViewPager.getCurrentItem();
                if (this.isShowOnlyFavorite) {
                    i = this.starsConf.getStarCorrectedNum(currentItem);
                    if (i == -1) {
                        this.isShowOnlyFavorite = false;
                        this.krepostAdapter = new AzkarPageObjectAdapter(this, this.isShowOnlyFavorite);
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

    @Override
    public void onStartTrackingTouch(SeekBar seekBar) {
        this.playerService.audioPosStartChange();
    }

    @Override
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.playerService.setNewAudioPos(seekBar.getProgress());
        AppLog.d(BookmarksDb.LOG_TAG, "onStopTrackingTouch");
    }

    private void bindServicePlayer() {
        this.intentBind = new Intent("app.sakina.reader.services.ExtraPlayerService");
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "Krepost_Activity onServiceConnected!!");
                AzkarActivity krepost_Activity = AzkarActivity.this;
                krepost_Activity.bound = true;
                krepost_Activity.playerService = ((ExtraPlayerService.MyBinder) iBinder).getService();
                AzkarActivity.this.playerService.refreshPlayerData();
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "Krepost_Activity onServiceDisconnected!!");
                AzkarActivity.this.bound = false;
            }
        };
        bindService(new Intent(this, (Class<?>) ExtraPlayerService.class), this.sConn, 0);
    }

    private void Broadcast_Connection() {
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int longExtra = (int) intent.getLongExtra("result", 0L);
                if (intExtra == 100) {
                    AzkarActivity.this.statePlay();
                }
                if (intExtra == 101) {
                    AzkarActivity.this.playerSeekBar.setMax(longExtra);
                }
                if (intExtra == 205) {
                    AzkarActivity.this.isBottomEnable = true;
                    AzkarActivity.this.loadingPanel.setVisibility(8);
                    AzkarActivity.this.krepostAdapter.playNewPos(new int[]{longExtra, 1});
                }
                if (intExtra == 200) {
                    AzkarActivity.this.isBottomEnable = false;
                    AzkarActivity.this.loadingPanel.setVisibility(0);
                }
                if (intExtra == 201) {
                    AppLog.d(BookmarksDb.LOG_TAG, "Загружено на " + longExtra);
                    AzkarActivity.this.progressDownloadBar.setProgress(longExtra);
                }
                if (intExtra == 102) {
                    AppLog.d(BookmarksDb.LOG_TAG, " bound " + AzkarActivity.this.bound + " isPlayerAlive " + AzkarActivity.this.isPlayerAlive);
                    AzkarActivity.this.playerSeekBar.setProgress(longExtra);
                }
                if (intExtra == 190) {
                    AzkarActivity.this.statePause();
                }
                if (intExtra == 199) {
                    AzkarActivity.this.playerPanel.setVisibility(8);
                    AzkarActivity krepost_Activity = AzkarActivity.this;
                    krepost_Activity.isPlayerAlive = false;
                    krepost_Activity.killPlayer();
                }
                if (intExtra == 151) {
                    AzkarActivity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_on_white_24dp);
                }
                if (intExtra == 150) {
                    AzkarActivity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
                }
            }
        };
        registerReceiver(this.br, new IntentFilter(BROADCAST_ACTION));
    }

    public void statePause() {
        this.ivPlay.setImageResource(android.R.drawable.ic_media_play);
    }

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
        AppLog.d(BookmarksDb.LOG_TAG, "Names_Activity - unBindService K I L L play");
        unBindService();
    }

    private void unBindService() {
        if (this.bound) {
            unbindService(this.sConn);
            this.bound = false;
        }
    }


    static /* synthetic */ class AnonymousClass9 {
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
        this.fabs.scrollClose();
    }

    private void crutimDownActions() {
        this.fabs.scrollShow();
    }

    private void fontSizeChange(float f) {
        this.krepostAdapter.fontSizeTwoFingers(f);
    }
}
