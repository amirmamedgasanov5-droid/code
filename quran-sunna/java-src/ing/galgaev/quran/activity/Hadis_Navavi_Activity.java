package ing.galgaev.quran.activity;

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
import ing.galgaev.quran.R;
import ing.galgaev.quran.adapters.HadisNavaviPageObjectAdapter;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.FABS_Common;
import ing.galgaev.quran.common.FingerDirection;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PrefStarsCommon;
import ing.galgaev.quran.common.SharingCommon;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.ThemeFontsConfig;
import ing.galgaev.quran.dialog.ReminderAddingTaskDialogFragment;
import ing.galgaev.quran.service.BonusPlayerService;

/* loaded from: classes.dex */
public class Hadis_Navavi_Activity extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener, SeekBar.OnSeekBarChangeListener, View.OnClickListener {
    static final String BROADCAST_ACTION = "ing.galgaev.quran.common.PlayBonusAudio";
    public static final String BR_RESULT = "result";
    public static final String BR_STATUS = "status";
    public static final String HADISI = "pref_SorokHadisov";
    private static final String KEY_SAVE_PAGE_NUM = "start_page_pos";
    static boolean isPlayerStarted;
    BroadcastReceiver br;
    int curentPagePos;
    private FABS_Common fabs;
    private ThemeFontsConfig fonts_thems;
    Intent intentBind;
    int isMovingDetectCount;
    private ImageView ivPlay;
    private ImageView ivPlayerKill;
    private ImageView ivRepeat;
    private LinearLayout loadingPanel;
    private ViewPager mViewPager;
    private HadisNavaviPageObjectAdapter pageAdapter;
    RelativeLayout playerPanel;
    private SeekBar playerSeekBar;
    BonusPlayerService playerService;
    private ProgressBar progressDownloadBar;
    int propuskTochChangeFontSize;
    private RelativeLayout rl_main;
    ServiceConnection sConn;
    SharedPreferences sPref;
    StringBuilder shareHadisBuild;
    PrefStarsCommon starsConf;
    float start_X;
    float start_Y;
    float x;
    float y;
    public static final String[] imenaSHORT = {"Араб.", "Рус.", ""};
    public static final String[] imenaFULL = {"Арабский", "Перевод", ""};
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    boolean bound = false;
    private boolean isBottomEnable = true;
    int[] adr40HadisovContent = {R.array.hadis_navavi_content1, R.array.hadis_navavi_content2, R.array.hadis_navavi_content3, R.array.hadis_navavi_content4, R.array.hadis_navavi_content5, R.array.hadis_navavi_content6, R.array.hadis_navavi_content7, R.array.hadis_navavi_content8, R.array.hadis_navavi_content9, R.array.hadis_navavi_content10, R.array.hadis_navavi_content11, R.array.hadis_navavi_content12, R.array.hadis_navavi_content13, R.array.hadis_navavi_content14, R.array.hadis_navavi_content15, R.array.hadis_navavi_content16, R.array.hadis_navavi_content17, R.array.hadis_navavi_content18, R.array.hadis_navavi_content19, R.array.hadis_navavi_content20, R.array.hadis_navavi_content21, R.array.hadis_navavi_content22, R.array.hadis_navavi_content23, R.array.hadis_navavi_content24, R.array.hadis_navavi_content25, R.array.hadis_navavi_content26, R.array.hadis_navavi_content27, R.array.hadis_navavi_content28, R.array.hadis_navavi_content29, R.array.hadis_navavi_content30, R.array.hadis_navavi_content31, R.array.hadis_navavi_content32, R.array.hadis_navavi_content33, R.array.hadis_navavi_content34, R.array.hadis_navavi_content35, R.array.hadis_navavi_content36, R.array.hadis_navavi_content37, R.array.hadis_navavi_content38, R.array.hadis_navavi_content39, R.array.hadis_navavi_content40, R.array.hadis_navavi_content41, R.array.hadis_navavi_content42};

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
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
                this.pageAdapter.playNewPos(new int[]{this.mViewPager.getCurrentItem() + 1});
                break;
        }
    }

    private void perviiPuskCheck() {
        if (this.sPref.getInt("perviipusk", 0) == 0) {
            SharedPreferences.Editor edit = this.sPref.edit();
            edit.putInt("perviipusk", 1);
            edit.putString(PrefFastBack.KEY_FON, HadisNavaviPageObjectAdapter.DEF_BACKGROUND);
            edit.putBoolean(ThemeFontsConfig.KEY_NIGHT_MODE, false);
            edit.apply();
        }
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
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
        this.starsConf = new PrefStarsCommon(this, HADISI);
        this.fonts_thems = new ThemeFontsConfig(this, HADISI);
        this.fabs = new FABS_Common(this);
        this.curentPagePos = getIntent().getIntExtra("page", 0);
        this.pageAdapter = new HadisNavaviPageObjectAdapter(this, this.adr40HadisovContent);
        this.mViewPager = (ViewPager) findViewById(R.id.common_pager);
        this.mViewPager.setAdapter(this.pageAdapter);
        this.mViewPager.setCurrentItem(this.curentPagePos);
        this.mViewPager.addOnPageChangeListener(new ViewPager.OnPageChangeListener() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.1
            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrollStateChanged(int i) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageScrolled(int i, float f, int i2) {
            }

            @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
            public void onPageSelected(int i) {
                Hadis_Navavi_Activity.this.curentPagePos = i;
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
        this.ivPlayerKill.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Hadis_Navavi_Activity.this.startService(new Intent(Hadis_Navavi_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "stop"));
            }
        });
        this.ivPlay.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Hadis_Navavi_Activity.this.pageAdapter.playNewPos(new int[]{Hadis_Navavi_Activity.this.mViewPager.getCurrentItem() + 1, 1});
            }
        });
        this.ivRepeat.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Hadis_Navavi_Activity.this.startService(new Intent(Hadis_Navavi_Activity.this, (Class<?>) BonusPlayerService.class).putExtra(BonusPlayerService.PLAYER_ACTION, "repeat"));
            }
        });
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.hadis, menu);
        return super.onCreateOptionsMenu(menu);
    }

    @Override // android.app.Activity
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
                intent.setClass(this, PrefFastBack.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, HADISI);
                startActivity(intent);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                Intent intent2 = new Intent();
                intent2.setClass(this, PrefFastFonts.class);
                intent2.putExtra(StartQuranMode.WHAT_QURAN_KEY, HADISI);
                intent2.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
                intent2.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
                startActivity(intent2);
                break;
            case R.id.item_share_content /* 2131296583 */:
                ViewGroup viewGroup = (ViewGroup) this.mViewPager.findViewWithTag("myPage" + this.mViewPager.getCurrentItem());
                this.shareHadisBuild = new StringBuilder();
                String replace = getTextFromPager(viewGroup).replace("◢", "").replace("▲", "");
                SharingCommon.share(this, "40 Хадисов Ан-Навави", replace, "Хадис");
                Log.d(DB_GBookmarks.LOG_TAG, replace);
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
        Intent intent = new Intent(this, (Class<?>) ReminderAdd_One_Activity.class);
        intent.putExtra("title", "Хадис");
        intent.putExtra(ReminderAddingTaskDialogFragment.TYPE_KEY, 3);
        intent.putExtra("link", i + "");
        startActivity(intent);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "Krepost onSharedPreferenceChanged  key = " + str);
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

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        Log.d(DB_GBookmarks.LOG_TAG, "onSaveInstanceState");
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        savePagerPosition(this.curentPagePos);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        unBindService();
    }

    private void savePagerPosition(int i) {
        SharedPreferences.Editor edit = this.sPref.edit();
        edit.putInt(KEY_SAVE_PAGE_NUM, i);
        edit.apply();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        killPlayer();
        super.onBackPressed();
    }

    private void bindServicePlayer() {
        this.intentBind = new Intent("ing.galgaev.quran.service.BonusPlayerService");
        this.sConn = new ServiceConnection() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.5
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                Log.d(DB_GBookmarks.LOG_TAG, "Hadis_Activity onServiceConnected!!");
                Hadis_Navavi_Activity hadis_Navavi_Activity = Hadis_Navavi_Activity.this;
                hadis_Navavi_Activity.bound = true;
                hadis_Navavi_Activity.playerService = ((BonusPlayerService.MyBinder) iBinder).getService();
                Hadis_Navavi_Activity.this.playerService.refreshPlayerData();
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                Log.d(DB_GBookmarks.LOG_TAG, "Hadis_Activity onServiceDisconnected!!");
                Hadis_Navavi_Activity.this.bound = false;
            }
        };
        bindService(new Intent(this, (Class<?>) BonusPlayerService.class), this.sConn, 0);
    }

    public void killPlayer() {
        Log.d(DB_GBookmarks.LOG_TAG, "Hadis_Activity - K I L L play");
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
        this.br = new BroadcastReceiver() { // from class: ing.galgaev.quran.activity.Hadis_Navavi_Activity.6
            @Override // android.content.BroadcastReceiver
            public void onReceive(Context context, Intent intent) {
                int intExtra = intent.getIntExtra("status", 0);
                int longExtra = (int) intent.getLongExtra("result", 0L);
                if (intExtra == 100) {
                    Hadis_Navavi_Activity.this.statePlay();
                }
                if (intExtra == 101) {
                    Hadis_Navavi_Activity.this.playerSeekBar.setMax(longExtra);
                }
                if (intExtra == 205) {
                    Hadis_Navavi_Activity.this.isBottomEnable = true;
                    Hadis_Navavi_Activity.this.loadingPanel.setVisibility(8);
                    Hadis_Navavi_Activity.this.pageAdapter.playNewPos(new int[]{longExtra, 1});
                }
                if (intExtra == 200) {
                    Hadis_Navavi_Activity.this.isBottomEnable = false;
                    Hadis_Navavi_Activity.this.loadingPanel.setVisibility(0);
                }
                if (intExtra == 201) {
                    Log.d(DB_GBookmarks.LOG_TAG, "Загружено на " + longExtra);
                    Hadis_Navavi_Activity.this.progressDownloadBar.setProgress(longExtra);
                }
                if (intExtra == 102) {
                    Hadis_Navavi_Activity.this.playerSeekBar.setProgress(longExtra);
                }
                if (intExtra == 190) {
                    Hadis_Navavi_Activity.this.statePause();
                }
                if (intExtra == 199) {
                    Hadis_Navavi_Activity.this.playerPanel.setVisibility(8);
                    Hadis_Navavi_Activity.this.killPlayer();
                }
                if (intExtra == 151) {
                    Hadis_Navavi_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_on_white_24dp);
                }
                if (intExtra == 150) {
                    Hadis_Navavi_Activity.this.ivRepeat.setImageResource(R.drawable.ic_menu_mp_repeat_white_24dp);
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
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.playerService.setNewAudioPos(seekBar.getProgress());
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
            android.widget.RelativeLayout r1 = r6.rl_main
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
            int[] r0 = ing.galgaev.quran.activity.Hadis_Navavi_Activity.AnonymousClass7.$SwitchMap$ing$galgaev$quran$common$FingerDirection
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
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.activity.Hadis_Navavi_Activity.dispatchTouchEvent(android.view.MotionEvent):boolean");
    }

    /* renamed from: ing.galgaev.quran.activity.Hadis_Navavi_Activity$7, reason: invalid class name */
    static /* synthetic */ class AnonymousClass7 {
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
}
