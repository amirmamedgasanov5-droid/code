package app.sakina.reader.screens;

import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Bundle;
import android.os.IBinder;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import androidx.viewpager.widget.ViewPager;
import com.ToxicBakery.viewpager.transforms.TabletTransformer;
import app.sakina.reader.R;
import app.sakina.reader.adapters.HadithNawawiPageObjectAdapter;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.FabController;
import app.sakina.reader.core.FingerDirection;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PreferenceFavoritesCommon;
import app.sakina.reader.core.SharingCommon;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.ThemeFontsConfig;
import app.sakina.reader.dialogs.ReminderAddingTaskDialogFragment;
import app.sakina.reader.services.ExtraPlayerService;

public class NawawiHadithActivity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, SeekBar.OnSeekBarChangeListener, View.OnClickListener {
    static final String BROADCAST_ACTION = "app.sakina.reader.core.PlayBonusAudio";
    public static final String BR_RESULT = "result";
    public static final String BR_STATUS = "status";
    public static final String HADISI = "pref_SorokHadisov";
    private static final String KEY_SAVE_PAGE_NUM = "start_page_pos";
    static boolean isPlayerStarted;
    BroadcastReceiver br;
    int curentPagePos;
    private FabController fabs;
    private ThemeFontsConfig fonts_thems;
    Intent intentBind;
    int isMovingDetectCount;
    private ImageView ivPlay;
    private ImageView ivPlayerKill;
    private ImageView ivRepeat;
    private LinearLayout loadingPanel;
    private ViewPager mViewPager;
    private HadithNawawiPageObjectAdapter pageAdapter;
    RelativeLayout playerPanel;
    private SeekBar playerSeekBar;
    ExtraPlayerService playerService;
    private ProgressBar progressDownloadBar;
    int propuskTochChangeFontSize;
    private RelativeLayout rl_main;
    ServiceConnection sConn;
    SharedPreferences sPref;
    StringBuilder shareHadisBuild;
    PreferenceFavoritesCommon starsConf;
    float start_X;
    float start_Y;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабский", "Перевод", ""};
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    boolean bound = false;
    private boolean isBottomEnable = true;
    int[] adr40HadisovContent = {R.array.hadis_navavi_content1, R.array.hadis_navavi_content2, R.array.hadis_navavi_content3, R.array.hadis_navavi_content4, R.array.hadis_navavi_content5, R.array.hadis_navavi_content6, R.array.hadis_navavi_content7, R.array.hadis_navavi_content8, R.array.hadis_navavi_content9, R.array.hadis_navavi_content10, R.array.hadis_navavi_content11, R.array.hadis_navavi_content12, R.array.hadis_navavi_content13, R.array.hadis_navavi_content14, R.array.hadis_navavi_content15, R.array.hadis_navavi_content16, R.array.hadis_navavi_content17, R.array.hadis_navavi_content18, R.array.hadis_navavi_content19, R.array.hadis_navavi_content20, R.array.hadis_navavi_content21, R.array.hadis_navavi_content22, R.array.hadis_navavi_content23, R.array.hadis_navavi_content24, R.array.hadis_navavi_content25, R.array.hadis_navavi_content26, R.array.hadis_navavi_content27, R.array.hadis_navavi_content28, R.array.hadis_navavi_content29, R.array.hadis_navavi_content30, R.array.hadis_navavi_content31, R.array.hadis_navavi_content32, R.array.hadis_navavi_content33, R.array.hadis_navavi_content34, R.array.hadis_navavi_content35, R.array.hadis_navavi_content36, R.array.hadis_navavi_content37, R.array.hadis_navavi_content38, R.array.hadis_navavi_content39, R.array.hadis_navavi_content40, R.array.hadis_navavi_content41, R.array.hadis_navavi_content42};

    @Override
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    @Override
    public void onStartTrackingTouch(SeekBar seekBar) {
    }

    @Override
    public void onClick(View view) {
        switch (view.getId()) {
            case R.id.fab_1 /* 2131296487 */:
                this.starsConf.addOrRemoveStar(this.mViewPager.getCurrentItem());
                break;
            case R.id.fab_2 /* 2131296488 */:
                this.fonts_thems.dayNightSwitch();
                break;
            case R.id.fab_3 /* 2131296489 */:
                this.pageAdapter.playNewPos(new int[]{this.mViewPager.getCurrentItem() + 1});
                break;
        }
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(QuickBackgroundActivity.KEY_FON, HadithNawawiPageObjectAdapter.DEF_BACKGROUND);
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.apply();
        }
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getWindow().setFlags(1024, 1024);
        getWindow().getDecorView().setSystemUiVisibility(1280);
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setStatusBarColor(0);
        }
        setContentView(R.layout.hadis_main_pager);
        this.rl_main = (RelativeLayout) findViewById(R.id.rl_main);
        this.sPref = getSharedPreferences(HADISI, 0);
        perviiPuskCheck();
        this.starsConf = new PreferenceFavoritesCommon(this, HADISI);
        this.fonts_thems = new ThemeFontsConfig(this, HADISI);
        this.fabs = new FabController(this);
        this.curentPagePos = getIntent().getIntExtra("page", 0);
        this.pageAdapter = new HadithNawawiPageObjectAdapter(this, this.adr40HadisovContent);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() {
            @Override
            public void onPageScrollStateChanged(int i) {
            }

            @Override
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override
            public void onPageSelected(int i) {
                NawawiHadithActivity.this.curentPagePos = i;
            }
        });
        this.mViewPager.setPageTransformer(true, new TabletTransformer());
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        savePagerPosition(this.curentPagePos);
        playetPanel();
        bindServicePlayer();
        Broadcast_Connection();
    }

    private void playetPanel() {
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
                NawawiHadithActivity.this.startService(new Intent(NawawiHadithActivity.this, (Class<?>) ExtraPlayerService.class).putExtra(ExtraPlayerService.PLAYER_ACTION, "stop"));
            }
        });
        this.ivPlay.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                NawawiHadithActivity.this.pageAdapter.playNewPos(new int[]{NawawiHadithActivity.this.mViewPager.getCurrentItem() + 1, 1});
            }
        });
        this.ivRepeat.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                NawawiHadithActivity.this.startService(new Intent(NawawiHadithActivity.this, (Class<?>) ExtraPlayerService.class).putExtra(ExtraPlayerService.PLAYER_ACTION, "repeat"));
            }
        });
    }

    @Override
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.hadis, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        switch (menuItem.getItemId()) {
            case R.id.item_add_reminder /* 2131296540 */:
                sddReminder(this.mViewPager.getCurrentItem());
                break;
            case R.id.item_add_star /* 2131296542 */:
                this.starsConf.addOrRemoveStar(this.mViewPager.getCurrentItem());
                break;
            case R.id.item_prefer_back /* 2131296575 */:
                Intent intent = new Intent();
                intent.setClass(this, QuickBackgroundActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, HADISI);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, QuickFontsActivity.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, HADISI);
                intent2.putExtra(QuickFontsActivity.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(QuickFontsActivity.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_share_content /* 2131296583 */:
                ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag("myPage" + this.mViewPager.getCurrentItem());
                this.shareHadisBuild = new StringBuilder();
                String replace = getTextFromPager(viewGroup).replace("◢", "").replace("▲", "");
                SharingCommon.share(this, "40 Хадисов Ан-Навави", replace, "Хадис");
                AppLog.d(BookmarksDb.LOG_TAG, replace);
                break;
            case R.id.item_share_prog /* 2131296584 */:
                SharingCommon.shareAPP(this);
                break;
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public String getTextFromPager(ViewGroup viewGroup) {
        int childCount = viewGroup.getChildCount();
        for (int i = 0; i < childCount; i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof TextView) {
                this.shareHadisBuild.append(((TextView) childAt).getText().toString() + "\n \n");
            } else if (childAt instanceof ViewGroup) {
                getTextFromPager((ViewGroup) childAt);
            }
        }
        return this.shareHadisBuild.toString();
    }

    private void sddReminder(int i) {
        Intent intent = new Intent(this, (Class<?>) ReminderAddOneActivity.class);
        intent.putExtra("title", "Хадис");
        intent.putExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 3);
        intent.putExtra("link", i + "");
        startActivity(intent);
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d(BookmarksDb.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
        if (str.equals(KEY_SAVE_PAGE_NUM)) {
            return;
        }
        this.pageAdapter.changeVISIBILITY();
        if (this.pageAdapter != null) {
            int currentItem = this.mViewPager.getCurrentItem();
            this.mViewPager.setAdapter(this.pageAdapter);
            this.mViewPager.setCurrentItem(currentItem);
        }
    }

    @Override
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override
    protected void onResume() {
        super.onResume();
    }

    @Override
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        AppLog.d(BookmarksDb.LOG_TAG, "onSaveInstanceState");
    }

    @Override
    protected void onPause() {
        super.onPause();
        savePagerPosition(this.curentPagePos);
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        unBindService();
    }

    private void savePagerPosition(int i) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(KEY_SAVE_PAGE_NUM, i);
        edit.apply();
    }

    @Override
    public void onBackPressed() {
        killPlayer();
        super.onBackPressed();
    }

    private void bindServicePlayer() {
        this.intentBind = new Intent("app.sakina.reader.services.ExtraPlayerService");
        this.sConn = new ServiceConnection() {
            @Override
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                AppLog.d(BookmarksDb.LOG_TAG, "Hadis_Activity onServiceConnected!!");
                NawawiHadithActivity hadis_Navavi_Activity = NawawiHadithActivity.this;
                hadis_Navavi_Activity.bound = true;
                hadis_Navavi_Activity.playerService = ((ExtraPlayerService.MyBinder) iBinder).getService();
                NawawiHadithActivity.this.playerService.refreshPlayerData();
            }

            @Override
            public void onServiceDisconnected(ComponentName componentName) {
                AppLog.d(BookmarksDb.LOG_TAG, "Hadis_Activity onServiceDisconnected!!");
                NawawiHadithActivity.this.bound = false;
            }
        };
        bindService(new Intent(this, (Class<?>) ExtraPlayerService.class), this.sConn, 0);
    }

    public void killPlayer() {
        AppLog.d(BookmarksDb.LOG_TAG, "Hadis_Activity - K I L L play");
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

    private void Broadcast_Connection() {
        this.br = new BroadcastReceiver() {
            @Override
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int longExtra = (int) intent.getLongExtra("result", 0L);
                if (intExtra == 100) {
                    NawawiHadithActivity.this.statePlay();
                }
                if (intExtra == 101) {
                    NawawiHadithActivity.this.playerSeekBar.setMax(longExtra);
                }
                if (intExtra == 205) {
                    NawawiHadithActivity.this.isBottomEnable = true;
                    NawawiHadithActivity.this.loadingPanel.setVisibility(8);
                    NawawiHadithActivity.this.pageAdapter.playNewPos(new int[]{longExtra, 1});
                }
                if (intExtra == 200) {
                    NawawiHadithActivity.this.isBottomEnable = false;
                    NawawiHadithActivity.this.loadingPanel.setVisibility(0);
                }
                if (intExtra == 201) {
                    AppLog.d(BookmarksDb.LOG_TAG, "Загружено на " + longExtra);
                    NawawiHadithActivity.this.progressDownloadBar.setProgress(longExtra);
                }
                if (intExtra == 102) {
                    NawawiHadithActivity.this.playerSeekBar.setProgress(longExtra);
                }
                if (intExtra == 190) {
                    NawawiHadithActivity.this.statePause();
                }
                if (intExtra == 199) {
                    NawawiHadithActivity.this.playerPanel.setVisibility(8);
                    NawawiHadithActivity.this.killPlayer();
                }
                if (intExtra == 151) {
                    NawawiHadithActivity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_on_white_24dp);
                }
                if (intExtra == 150) {
                    NawawiHadithActivity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
                }
            }
        };
        registerReceiver(this.br, new IntentFilter(BROADCAST_ACTION));
    }

    public void statePause() {
        this.ivPlay.setImageResource(android.R.drawable.ic_media_play);
    }

    public void statePlay() {
        this.ivPlay.setImageResource(android.R.drawable.ic_media_pause);
        this.playerPanel.setVisibility(0);
    }

    @Override
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.playerService.setNewAudioPos(seekBar.getProgress());
    }


    static /* synthetic */ class AnonymousClass7 {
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
}
