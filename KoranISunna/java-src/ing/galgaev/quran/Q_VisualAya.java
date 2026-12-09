package ing.galgaev.quran;

import android.content.ContentResolver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.media.MediaMetadataRetriever;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.StrictMode;
import android.preference.PreferenceManager;
import android.text.Html;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.KeyCharacterMap;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.WindowManager;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.MediaController;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextSwitcher;
import android.widget.TextView;
import android.widget.Toast;
import android.widget.ViewSwitcher;
import androidx.appcompat.app.ActionBar;
import androidx.appcompat.app.AlertDialog;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.content.ContextCompat;
import androidx.core.view.GravityCompat;
import androidx.drawerlayout.widget.DrawerLayout;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import com.mta.tehreer.unicode.Script;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.BookmarkDlg_Activity;
import ing.galgaev.quran.activity.HelpVisual;
import ing.galgaev.quran.activity.PrefFastFonts;
import ing.galgaev.quran.adapters.QuranChapterRecyclerAdapter;
import ing.galgaev.quran.adapters.VisualLeftPanelRecycleAdapter;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Visual;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Panel_Construction;
import ing.galgaev.quran.saview.SAnimator;
import ing.galgaev.quran.saview.SaVideoView;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.BonusPlayerService;
import ing.galgaev.quran.tab_frags.QuranFragment;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Random;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class Q_VisualAya extends AppCompatActivity implements SharedPreferences.OnSharedPreferenceChangeListener {
    private static final String AUDIO_RYAD_VOL = "audio_back_vol";
    static String[] Arabic = null;
    static String[] GlavniiText = null;
    static final String LOG = "myLogs";
    static final String PAC = "ing.galgaev.quran";
    public static final String QURAN_VISUAL_PREF = "pref_Quran_Visual";
    private static final int REQUEST_EXTERNAL_STORAGE_RESULT = 3;
    static String[] RUS;
    private ActionBar actionBar;
    Animation animIN;
    Animation animOUT;
    private int audioBackgroundValVolume;
    int basarTxt;
    private boolean bez_interval;
    private ContentResolver cResolver;
    private int disHeight;
    private int disWidth;
    Handler h;
    float intervalArabic;
    float intervalPerevod;
    float intervalTafsir;
    float intervalTexta;
    public boolean isActivityResumed;
    private boolean isNiceReadMode;
    private boolean isVideoFonON;
    private String kakoiText;
    int[] kol_ayatov;
    LinearLayout loading_panel;
    public DrawerLayout mBokovoiLayout;
    Content mContent;
    private Menu menu;
    private MediaPlayer mpSoundBack;
    ProgressBar myProgressBar;
    private boolean needShowMenuWhenReturn;
    int nomerAya;
    int nomerSuri;
    private String perevodResName;
    PlayQuran_Visual playerSD;
    public RecyclerView recyclerview;
    int rzmArabic;
    int rzmNum;
    int rzmPerevod;
    int rzmTafsir;
    int rzmTexta;
    private boolean samiiPerviiPusk;
    private Typeface shriftArabic;
    private Typeface shriftNum;
    private Typeface shriftPerevod;
    private Typeface shriftTafsir;
    private Typeface shriftTexta;
    int[] snamePix;
    SharedPreferences sp_Menu;
    private String suraResName;
    TextView tS;
    TextView tvStatus;
    private String txtFon;
    private String videoFon;
    SaVideoView videoView;
    private Window window;
    public static final String[] imenaSHORT = {Panel_Construction.BOOK_QURAN, "Рус.", ""};
    public static final String[] imenaFULL = {"", "Смысловой перевод", ""};
    static final String[] BACK_SOUND_NOISE = {"w_first", "w_bunker", "w_forest", "w_hard", "w_hi", "w_voi"};
    private String BACK_AVI_URL = "https://www.quran.ink/backmv/";
    private String BACK_SOUND_URL = "https://www.quran.ink/backsnd/";
    private int CHOOSE_FILE_REQUEST = 555;
    private int RECORD_REQUEST = 101;
    private int videoBackRolikVer = -1;
    final String videoAdrBegin = "android.resource://ing.galgaev.quran/";
    int[] videoArray = {R.raw.lake, -1};
    final String VIDEO_FON_RANDOM = "Random";
    final String VIDEO_FON_NONE = "Stop";
    final String VIDEO_FON_RES_1 = "local 1";
    final String VIDEO_FILE_iNET_KEY = ".ryd";
    final String VIDEO_FON_SKY = "sky.ryd";
    final String VIDEO_FON_SUN = "cosmo_sun.ryd";
    final String VIDEO_FON_EARTH = "cosmo_earth.ryd";
    final String VIDEO_FON_LAVA = "lava.ryd";
    final String VIDEO_FON_VULKAN = "vulkan.ryd";
    final String VIDEO_FON_BLACK_SKY = "blacksky.ryd";
    final String VIDEO_FON_ICE = "icesevsiyan.ryd";
    final String VIDEO_FON_SKYWAVES = "skywaves.ryd";
    final String VIDEO_FON_MEKKA_ONLINE = "https://m.youtube.com/watch?v=U4ZZoB_AB64&itct=CA4QpDAYASITCNvTrPbkgNkCFcgKmwodm3sK0UjxmvOWw9mJ864B&client=mv-google&hl=ru&gl=KZ";
    final String VIDEO_FON_USER = "user_select_file";
    String[] videoPolka = {"local 1", "sky.ryd", "cosmo_sun.ryd", "cosmo_earth.ryd", "lava.ryd", "vulkan.ryd", "blacksky.ryd", "icesevsiyan.ryd", "skywaves.ryd"};
    MediaPlayer.OnCompletionListener myVideoViewCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.Q_VisualAya.4
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Q_VisualAya.this.videoView.start();
        }
    };
    MediaPlayer.OnPreparedListener PreparedListener = new MediaPlayer.OnPreparedListener() { // from class: ing.galgaev.quran.Q_VisualAya.5
        @Override // android.media.MediaPlayer.OnPreparedListener
        public void onPrepared(MediaPlayer mediaPlayer) {
            try {
                if (mediaPlayer.isPlaying()) {
                    mediaPlayer.stop();
                    mediaPlayer.release();
                    mediaPlayer = new MediaPlayer();
                }
                mediaPlayer.setVolume(0.0f, 0.0f);
                mediaPlayer.setLooping(false);
                mediaPlayer.seekTo(Q_VisualAya.this.getRandomInt(mediaPlayer.getDuration()));
                mediaPlayer.start();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    };
    final String PREF_2LINES = "isColorBrightnessLinesOn";
    final String TXT_BACK_NONE = "txt_background_none";
    final String TXT_BACK_TRANSLUCENT = "txt_background_translucent";
    final String TXT_BACK_STOKE = "txt_background_stoke";
    final String TXT_BACK_SIMPLE_BLACK = "txt_background_simple_black";
    String currentTextBackground = "txt_background_none";
    String[] TXT_BACK_massive = {"txt_background_none", "txt_background_translucent", "txt_background_stoke", "txt_background_simple_black"};
    Runnable waitingUIrefresh = new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.11
        @Override // java.lang.Runnable
        public void run() {
            Uri uri;
            RelativeLayout relativeLayout = Q_VisualAya.this.mContent.relLayoutText;
            Bitmap createBitmap = Bitmap.createBitmap(relativeLayout.getWidth(), relativeLayout.getHeight(), Bitmap.Config.RGB_565);
            relativeLayout.draw(new Canvas(createBitmap));
            try {
                File file = new File(VaiFolder.getPath_vaiQuran(Q_VisualAya.this), "share_image.png");
                file.getParentFile().mkdirs();
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                createBitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
                fileOutputStream.close();
                uri = Uri.fromFile(file);
            } catch (IOException e) {
                e.printStackTrace();
                uri = null;
            }
            Intent intent = new Intent();
            intent.setAction("android.intent.action.SEND");
            intent.putExtra("android.intent.extra.TEXT", KoranResInst.getInstance(Q_VisualAya.this).getSursTitles_Transliteration()[Q_VisualAya.this.nomerSuri - 1] + " : " + Q_VisualAya.this.nomerAya);
            intent.putExtra("android.intent.extra.STREAM", uri);
            intent.setType("image/*");
            StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
            Q_VisualAya.this.startActivity(Intent.createChooser(intent, "Поделиться - Скриншот"));
            if ((!Q_VisualAya.this.mContent.isAnimationOn_StopAya) && (!Q_VisualAya.this.mContent.isAnimationDemoON)) {
                Q_VisualAya.this.mContent.relLayoutText.removeView(Q_VisualAya.this.tS);
            }
        }
    };
    boolean nazhalOdinRaz = false;

    public void clickedPause() {
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity, androidx.core.app.ActivityCompat.OnRequestPermissionsResultCallback
    public void onRequestPermissionsResult(int i, String[] strArr, int[] iArr) {
        if (i == 3) {
            if (iArr[0] == 0) {
                return;
            }
            Toast.makeText(getApplicationContext(), "Нет разрешения на сохранение файла, Аудио не может быть загружено", 0).show();
            return;
        }
        super.onRequestPermissionsResult(i, strArr, iArr);
    }

    private void checkPermissonsForPlay() {
        if (Build.VERSION.SDK_INT < 23 || ContextCompat.checkSelfPermission(this, "android.permission.WRITE_EXTERNAL_STORAGE") == 0) {
            return;
        }
        if (shouldShowRequestPermissionRationale("android.permission.WRITE_EXTERNAL_STORAGE")) {
            Toast.makeText(getApplicationContext(), "Требуется разрешение на запись", 0).show();
        }
        requestPermissions(new String[]{"android.permission.WRITE_EXTERNAL_STORAGE"}, 3);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.snamePix = QuranChapterRecyclerAdapter.SNAME_WHITE_ADR;
        ((MyApp) getApplication()).visualAya = this;
        supportRequestWindowFeature(9);
        getWindow().addFlags(128);
        if (Build.VERSION.SDK_INT >= 21) {
            getWindow().setNavigationBarColor(ContextCompat.getColor(this, R.color.black_trsprnt_50));
        }
        this.actionBar = getSupportActionBar();
        this.actionBar.setBackgroundDrawable(new ColorDrawable(Color.parseColor("#80000000")));
        this.actionBar.setDisplayHomeAsUpEnabled(true);
        setContentView(R.layout.quran_visual_base);
        this.cResolver = getContentResolver();
        this.window = getWindow();
        Display defaultDisplay = getWindowManager().getDefaultDisplay();
        Point point = new Point();
        defaultDisplay.getSize(point);
        this.disWidth = point.x;
        this.disHeight = point.y;
        Log.d("myLogs", "Q_VisualAya disWidth  " + this.disWidth);
        Log.d("myLogs", "Q_VisualAya disHeight  " + this.disHeight);
        this.sp_Menu = getSharedPreferences("pref_Quran_Visual", 0);
        perviiPuskCheck();
        this.sp_Menu.registerOnSharedPreferenceChangeListener(this);
        this.animIN = AnimationUtils.loadAnimation(this, R.anim.aya_from_alpha);
        this.animOUT = AnimationUtils.loadAnimation(this, R.anim.aya_to_alpha);
        Intent intent = getIntent();
        this.nomerSuri = intent.getIntExtra("nomerSuri", 1);
        this.nomerAya = intent.getIntExtra("nomerAya", 0);
        int intExtra = intent.getIntExtra("nomerAyaEND", -1);
        String stringExtra = intent.getStringExtra("chtecQurana");
        this.videoBackRolikVer = intent.getIntExtra("rolikBackVer", -1);
        this.kol_ayatov = KoranResInst.getInstance(this).getKol_aya_v_surah();
        zagruz();
        getSuraFromResourcesToString();
        kakoiTextVibran_RU_AR();
        checkPermissonsForPlay();
        LinearLayout linearLayout = (LinearLayout) findViewById(R.id.linLay_management_panel);
        SeekBar seekBar = (SeekBar) findViewById(R.id.seekbar);
        TextView textView = (TextView) findViewById(R.id.tvSeekNum);
        LinearLayout linearLayout2 = (LinearLayout) findViewById(R.id.linLay_player_panel);
        this.mContent = (Content) findViewById(R.id.content);
        this.mContent.init(linearLayout, seekBar, textView, intExtra != -1);
        bokovayaPanel();
        if (this.playerSD == null) {
            if (intExtra == -1) {
                this.nomerAya++;
                this.playerSD = new PlayQuran_Visual(this, this.nomerSuri, this.nomerAya, this.mContent);
                setBackTextSwitcher(this.txtFon);
                setVideoBackground(this.videoFon);
            } else {
                this.isNiceReadMode = true;
                this.actionBar.setDisplayHomeAsUpEnabled(false);
                niceReadVideoClipInit();
                this.h = new Handler();
                this.h.postDelayed(new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.1
                    @Override // java.lang.Runnable
                    public void run() {
                        Q_VisualAya.this.randomDynColorTextPrefer();
                        Q_VisualAya.this.hideUi();
                    }
                }, 500L);
                this.playerSD = new PlayQuran_Visual(this, this.nomerSuri, this.nomerAya, intExtra, stringExtra, this.mContent);
                linearLayout2.setVisibility(8);
                seekBar.setVisibility(8);
                setBrightness(200);
            }
        }
        this.mContent.setData(this.nomerSuri, this.nomerAya, this.kol_ayatov, this.playerSD);
        float[] fArr = new float[3];
        Color.RGBToHSV(Color.red(this.basarTxt), Color.green(this.basarTxt), Color.blue(this.basarTxt), fArr);
        this.mContent.hsvColor = fArr;
        polozhenieUIPaneliUpravleniyaPlayera(linearLayout);
    }

    private void bokovayaPanel() {
        this.mBokovoiLayout = (DrawerLayout) findViewById(R.id.drawer_layout);
        leftPanel();
    }

    private void leftPanel() {
        this.recyclerview = (RecyclerView) findViewById(R.id.right_drawer_recycle);
        int i = 0;
        this.recyclerview.setLayoutManager(new LinearLayoutManager(this, 1, false));
        ArrayList arrayList = new ArrayList();
        arrayList.add(new VisualLeftPanelRecycleAdapter.Item(0, "Остальное"));
        arrayList.add(new VisualLeftPanelRecycleAdapter.Item(Panel_Construction.QURAN_FONT_SETUP, R.drawable.ic_menu_text_settings_white_24dp));
        arrayList.add(new VisualLeftPanelRecycleAdapter.Item(Panel_Construction.CALLIGRAPH, R.drawable.ic_menu_theme_white_24dp));
        arrayList.add(new VisualLeftPanelRecycleAdapter.Item(Panel_Construction.BOOKMARKS, R.drawable.ic_menu_bookmarks_white_24dp));
        arrayList.add(new VisualLeftPanelRecycleAdapter.Item(0, "Суры"));
        String[] sursTitles_Transliteration = KoranResInst.getInstance(this).getSursTitles_Transliteration();
        while (i < 114) {
            StringBuilder sb = new StringBuilder();
            int i2 = i + 1;
            sb.append(i2);
            sb.append(UtilsTime.PROBEL);
            sb.append(sursTitles_Transliteration[i]);
            arrayList.add(new VisualLeftPanelRecycleAdapter.Item(sb.toString(), this.snamePix[i]));
            i = i2;
        }
        this.recyclerview.setAdapter(new VisualLeftPanelRecycleAdapter(this, arrayList));
    }

    private void polozhenieUIPaneliUpravleniyaPlayera(LinearLayout linearLayout) {
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -2);
        layoutParams.setMargins(0, 0, 0, getNavBarHeight(this));
        layoutParams.gravity = 81;
        linearLayout.setLayoutParams(layoutParams);
    }

    private int getNavBarHeightSize() {
        int identifier;
        Rect rect = new Rect();
        Resources resources = getResources();
        getWindow().getDecorView().getWindowVisibleDisplayFrame(rect);
        DisplayMetrics displayMetrics = resources.getDisplayMetrics();
        int i = displayMetrics.heightPixels;
        int i2 = rect.bottom;
        int i3 = displayMetrics.widthPixels;
        int i4 = rect.right;
        if (!hasSoftNavBar(resources) || (identifier = resources.getIdentifier("navigation_bar_height_landscape", "dimen", "android")) <= 0) {
            return 0;
        }
        return resources.getDimensionPixelSize(identifier);
    }

    public int getNavBarHeight(Context context) {
        int identifier;
        if (!hasSoftKeys()) {
            return 0;
        }
        Resources resources = getResources();
        int i = getResources().getConfiguration().orientation;
        if (isTablet(context)) {
            identifier = resources.getIdentifier(i != 1 ? "navigation_bar_height_landscape" : "navigation_bar_height", "dimen", "android");
        } else {
            identifier = resources.getIdentifier(i != 1 ? "navigation_bar_width" : "navigation_bar_height", "dimen", "android");
        }
        if (identifier > 0) {
            return getResources().getDimensionPixelSize(identifier);
        }
        return 0;
    }

    private boolean isTablet(Context context) {
        return (context.getResources().getConfiguration().screenLayout & 15) >= 3;
    }

    public boolean hasSoftNavBar(Resources resources) {
        int identifier = resources.getIdentifier("config_showNavigationBar", "bool", "android");
        return identifier > 0 && resources.getBoolean(identifier);
    }

    public boolean hasSoftKeys() {
        if (Build.VERSION.SDK_INT >= 17) {
            Display defaultDisplay = getWindowManager().getDefaultDisplay();
            DisplayMetrics displayMetrics = new DisplayMetrics();
            defaultDisplay.getRealMetrics(displayMetrics);
            int i = displayMetrics.heightPixels;
            int i2 = displayMetrics.widthPixels;
            DisplayMetrics displayMetrics2 = new DisplayMetrics();
            defaultDisplay.getMetrics(displayMetrics2);
            int i3 = displayMetrics2.heightPixels;
            if (i2 - displayMetrics2.widthPixels > 0 || i - i3 > 0) {
                return true;
            }
        } else {
            boolean hasPermanentMenuKey = ViewConfiguration.get(this).hasPermanentMenuKey();
            boolean deviceHasKey = KeyCharacterMap.deviceHasKey(4);
            if (!hasPermanentMenuKey && !deviceHasKey) {
                return true;
            }
        }
        return false;
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(int i, int i2, Intent intent) {
        super.onActivityResult(i, i2, intent);
        if ((i == this.CHOOSE_FILE_REQUEST) & (i2 == -1)) {
            Uri data = intent.getData();
            if (this.videoView == null) {
                this.videoView = (SaVideoView) findViewById(R.id.videoView);
            }
            this.videoView.setVisibility(0);
            this.videoView.setClipResolution(getClipResolution(data));
            this.videoView.setVideoURI(data);
            this.videoView.setOnCompletionListener(this.myVideoViewCompletionListener);
            this.videoView.setOnPreparedListener(this.PreparedListener);
            this.mContent.textSetShadow(-872415232, true);
        }
        if (i == this.RECORD_REQUEST && i2 == -1 && Build.VERSION.SDK_INT >= 21) {
            this.playerSD.startScreenRecord(i, i2, intent);
        }
    }

    public void niceReadVideoClipInit() {
        int i = this.videoBackRolikVer;
        if (i != -1 && i == 0) {
            setVideoBackground("Random");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean setVideoBackground(String str) {
        final String str2 = str;
        this.videoFon = str2;
        this.isVideoFonON = true;
        Uri uri = null;
        if (str2.equals("Stop")) {
            SaVideoView saVideoView = this.videoView;
            if (saVideoView != null) {
                saVideoView.stopPlayback();
                this.videoView.setVisibility(8);
                this.videoView = null;
                this.mContent.textSetShadow(-872415232, false);
                this.isVideoFonON = false;
            }
            return false;
        }
        final String path_vaiQuran = VaiFolder.getPath_vaiQuran(this);
        final String str3 = this.BACK_AVI_URL;
        if (str2.equals("Random")) {
            String[] strArr = this.TXT_BACK_massive;
            setBackTextSwitcher(strArr[getRandomInt(strArr.length)]);
            String[] strArr2 = this.videoPolka;
            str2 = strArr2[getRandomInt(strArr2.length)];
        }
        if (str2.contains(".ryd")) {
            if (str2.equals("cosmo_sun.ryd")) {
                path_vaiQuran = path_vaiQuran + "cosmo_sun.ryd";
                str3 = str3 + "cosmo_sun.ryd";
            } else if (str2.equals("cosmo_earth.ryd")) {
                path_vaiQuran = path_vaiQuran + "cosmo_earth.ryd";
                str3 = str3 + "cosmo_earth.ryd";
            } else if (str2.equals("sky.ryd")) {
                path_vaiQuran = path_vaiQuran + "sky.ryd";
                str3 = str3 + "sky.ryd";
            } else if (str2.equals("lava.ryd")) {
                path_vaiQuran = path_vaiQuran + "lava.ryd";
                str3 = str3 + "lava.ryd";
            } else if (str2.equals("vulkan.ryd")) {
                path_vaiQuran = path_vaiQuran + "vulkan.ryd";
                str3 = str3 + "vulkan.ryd";
            } else if (str2.equals("blacksky.ryd")) {
                path_vaiQuran = path_vaiQuran + "blacksky.ryd";
                str3 = this.BACK_AVI_URL + "blacksky.ryd";
            } else if (str2.equals("icesevsiyan.ryd")) {
                path_vaiQuran = path_vaiQuran + "icesevsiyan.ryd";
                str3 = this.BACK_AVI_URL + "icesevsiyan.ryd";
            } else if (str2.equals("skywaves.ryd")) {
                path_vaiQuran = path_vaiQuran + "skywaves.ryd";
                str3 = this.BACK_AVI_URL + "skywaves.ryd";
            }
            File file = new File(path_vaiQuran);
            MyFileChecker myFileChecker = new MyFileChecker(this);
            if ((!file.exists()) | (myFileChecker.checkHashFile(path_vaiQuran) > -1)) {
                if (!file.exists()) {
                    myFileChecker.deleteDatafromPref_FileRecovered(path_vaiQuran);
                }
                if (this.isNiceReadMode) {
                    return false;
                }
                Log.d("myLogs", " Q_VisualAya ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ  ");
                new AlertDialog.Builder(this).setTitle("Файл отсутствует").setMessage("Загрузить видеоряд?").setPositiveButton(R.string.yes, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.Q_VisualAya.3
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        DownloadInetFile downloadInetFile = new DownloadInetFile(Q_VisualAya.this, path_vaiQuran, false);
                        downloadInetFile.setDownloadListner(new DownloadSteps() { // from class: ing.galgaev.quran.Q_VisualAya.3.1
                            @Override // ing.galgaev.quran.intrface.DownloadSteps
                            public void onDowloadComplite(Integer num) {
                                Q_VisualAya.this.setVideoBackground(str2);
                                Q_VisualAya.this.loading_panel.setVisibility(8);
                            }

                            @Override // ing.galgaev.quran.intrface.DownloadSteps
                            public void onProgress(Long... lArr) {
                                Q_VisualAya.this.myProgressBar.setProgress((int) lArr[0].longValue());
                            }

                            @Override // ing.galgaev.quran.intrface.DownloadSteps
                            public void onStart() {
                                Q_VisualAya.this.loadingPanelInit("Загружаю Видеоряд");
                            }

                            @Override // ing.galgaev.quran.intrface.DownloadSteps
                            public void onCancelled() {
                                Q_VisualAya.this.loading_panel.setVisibility(8);
                                Q_VisualAya.this.showVaiToast("Отмена загрузки");
                            }
                        });
                        downloadInetFile.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, str3);
                    }
                }).setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.Q_VisualAya.2
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                    }
                }).setIcon(android.R.drawable.ic_dialog_alert).show();
                return false;
            }
            if (file.exists()) {
                uri = Uri.fromFile(file);
            }
        } else if (str2.equals("local 1")) {
            uri = Uri.parse("android.resource://ing.galgaev.quran/" + this.videoArray[0]);
        } else if (str2.equals("https://m.youtube.com/watch?v=U4ZZoB_AB64&itct=CA4QpDAYASITCNvTrPbkgNkCFcgKmwodm3sK0UjxmvOWw9mJ864B&client=mv-google&hl=ru&gl=KZ")) {
            MediaController mediaController = new MediaController(this);
            mediaController.setAnchorView(this.videoView);
            uri = Uri.parse("https://manifest.googlevideo.com/api/manifest/hls_variant/expire/1517375619/go/1/id/U4ZZoB_AB64.1/maudio/1/playlist_type/DVR/ipbits/0/sparams/ei%2Cgcr%2Cgo%2Chfr%2Cid%2Cip%2Cipbits%2Citag%2Cmaudio%2Cplaylist_type%2Cratebypass%2Crequiressl%2Csource%2Ctx%2Ctxs%2Cexpire/source/yt_live_broadcast/txs/9474456%2C9474457%2C9474458%2C9474459%2C9474460%2C9474461%2C9474462%2C9474463/itag/0/ratebypass/yes/keepalive/yes/dover/10/requiressl/yes/key/yt6/ip/37.150.146.120/tx/9474456/ei/IvxwWvPXOYPUdeTSuPgH/hfr/1/signature/5ACCEC5FB21407D2E6BCB8B40FFE73D372F6BE62.8ADDC08673EE7BFE6D28988E2AC76E9E20FED4BE/gcr/kz/file/index.m3u8");
            this.videoView.setMediaController(mediaController);
        }
        int[] clipResolution = getClipResolution(uri);
        if (this.videoView == null) {
            this.videoView = (SaVideoView) findViewById(R.id.videoView);
        }
        this.videoView.setClipResolution(clipResolution);
        this.videoView.setVisibility(0);
        this.videoView.setVideoURI(uri);
        this.videoView.setOnCompletionListener(this.myVideoViewCompletionListener);
        if (str2.contains(".ryd")) {
            this.videoView.setOnPreparedListener(this.PreparedListener);
        } else {
            this.videoView.start();
        }
        this.mContent.textSetShadow(-872415232, true);
        return true;
    }

    private int[] getClipResolution(Uri uri) {
        Log.d(Log.MY_LOGS, "путь к новому клипу  → " + uri);
        int i = this.disHeight;
        int i2 = this.disWidth;
        try {
            MediaMetadataRetriever mediaMetadataRetriever = new MediaMetadataRetriever();
            mediaMetadataRetriever.setDataSource(this, uri);
            Bitmap frameAtTime = mediaMetadataRetriever.getFrameAtTime();
            i = frameAtTime.getHeight();
            i2 = frameAtTime.getWidth();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return new int[]{i2, i};
    }

    void loadingPanelInit(String str) {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) findViewById(R.id.linLay_loading_panel);
            this.myProgressBar = (ProgressBar) findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) findViewById(R.id.tv_statusLoading);
        }
        this.loading_panel.setVisibility(0);
        this.tvStatus.setText(str);
        this.myProgressBar.setProgress(0);
    }

    private void downloawdingInProcess() {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) findViewById(R.id.linLay_loading_panel);
            this.loading_panel.setVisibility(0);
            this.myProgressBar = (ProgressBar) findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) findViewById(R.id.tv_statusLoading);
            this.tvStatus.setText("Загрузка продолжается");
        }
    }

    public void randomDynColorTextPrefer() {
        if (getRandomBoolean()) {
            MenuItem findItem = this.menu.findItem(R.id.item_dyn_color);
            if (findItem != null) {
                findItem.setChecked(true);
            }
            Content content = this.mContent;
            content.isDynColor = true;
            content.nowSaturation = (getRandomInt(4) / 10.0f) + 0.2f;
            this.mContent.changeTextColorRealTime(getRandomInt(360));
        }
    }

    private boolean getRandomBoolean() {
        return new Random().nextBoolean();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getRandomInt(int i) {
        return new Random().nextInt(i);
    }

    private void perviiPuskCheck() {
        if (this.sp_Menu.getInt("perviipusk3", 0) == 0) {
            SharedPreferences.Editor edit = this.sp_Menu.edit();
            edit.putInt("perviipusk3", 1);
            edit.putInt(MenuF_Fonts.SIZE_KEY_ARAB, 40);
            edit.putInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 12);
            edit.putInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 40);
            edit.putInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 12);
            edit.putString(MenuF_Fonts.FONT_KEY_PEREVOD, MenuF_Fonts.RU_FONT_16);
            edit.putString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD);
            edit.apply();
            this.samiiPerviiPusk = true;
        }
    }

    private void listMixPlayerKill() {
        if (((MyApp) getApplication()).playerSD_Others != null) {
            Log.d("myLogs", "Q_VisualAya MAIN playerSD_common!=null");
            ((MyApp) getApplication()).playerSD_Others.killServiceBonusPlayer();
        }
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        this.menu = menu;
        getMenuInflater().inflate(R.menu.player, menu);
        MenuItem findItem = menu.findItem(R.id.item_text_settings_2lines);
        boolean z = this.sp_Menu.getBoolean("isColorBrightnessLinesOn", true);
        findItem.setChecked(z);
        Content content = this.mContent;
        if (content != null) {
            content.isTextUIChangesON = z;
        }
        return super.onCreateOptionsMenu(menu);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startAudioBack(final String str) {
        final String str2 = VaiFolder.getPath_vaiQuran(this) + "backSound/" + str + ".mp3";
        if (!new File(str2).exists()) {
            File file = new File(VaiFolder.getPath_vaiQuran(this) + "backSound/");
            if (!file.exists()) {
                file.mkdir();
            }
            Log.d("myLogs", " Q_VisualAya ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ ЗАГРУЗИТЬ  ");
            final String str3 = this.BACK_SOUND_URL + str + ".mp3";
            new AlertDialog.Builder(this).setTitle("Файл отсутствует").setMessage("Загрузить?").setPositiveButton(R.string.yes, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.Q_VisualAya.7
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    DownloadInetFile downloadInetFile = new DownloadInetFile(Q_VisualAya.this, str2, false);
                    downloadInetFile.setDownloadListner(new DownloadSteps() { // from class: ing.galgaev.quran.Q_VisualAya.7.1
                        @Override // ing.galgaev.quran.intrface.DownloadSteps
                        public void onDowloadComplite(Integer num) {
                            Q_VisualAya.this.loading_panel.setVisibility(8);
                            Q_VisualAya.this.startAudioBack(str);
                        }

                        @Override // ing.galgaev.quran.intrface.DownloadSteps
                        public void onProgress(Long... lArr) {
                            Q_VisualAya.this.myProgressBar.setProgress((int) lArr[0].longValue());
                        }

                        @Override // ing.galgaev.quran.intrface.DownloadSteps
                        public void onStart() {
                            Q_VisualAya.this.loadingPanelInit("Загружаю Аудиоряд");
                        }

                        @Override // ing.galgaev.quran.intrface.DownloadSteps
                        public void onCancelled() {
                            Q_VisualAya.this.loading_panel.setVisibility(8);
                            Q_VisualAya.this.showVaiToast("Отмена загрузки");
                        }
                    });
                    downloadInetFile.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, str3);
                }
            }).setNegativeButton(R.string.cancel, new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.Q_VisualAya.6
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                }
            }).setIcon(android.R.drawable.ic_dialog_alert).show();
            return;
        }
        killSoundBack();
        this.mpSoundBack = new MediaPlayer();
        this.mpSoundBack.setAudioStreamType(3);
        try {
            this.mpSoundBack.setDataSource(this, Uri.parse(str2));
            this.mpSoundBack.prepare();
            float f = this.audioBackgroundValVolume / 100.0f;
            this.mpSoundBack.setVolume(f, f);
            this.mpSoundBack.start();
            this.mpSoundBack.setLooping(true);
            this.mpSoundBack.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.Q_VisualAya.8
                @Override // android.media.MediaPlayer.OnCompletionListener
                public void onCompletion(MediaPlayer mediaPlayer) {
                }
            });
        } catch (IOException e) {
            e.printStackTrace();
            killSoundBack();
        }
    }

    public void ShowDialog() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        SeekBar seekBar = new SeekBar(this);
        seekBar.setMax(100);
        seekBar.setProgress(this.audioBackgroundValVolume);
        builder.setIcon(android.R.drawable.ic_btn_speak_now);
        builder.setTitle("Уровень громкости");
        builder.setView(seekBar);
        seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.Q_VisualAya.9
            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStartTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onStopTrackingTouch(SeekBar seekBar2) {
            }

            @Override // android.widget.SeekBar.OnSeekBarChangeListener
            public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                float f = i / 100.0f;
                Log.d("myLogs", "vol " + f);
                if (Q_VisualAya.this.mpSoundBack != null) {
                    Q_VisualAya.this.mpSoundBack.setVolume(f, f);
                }
                Q_VisualAya.this.sp_Menu.edit().putInt(Q_VisualAya.AUDIO_RYAD_VOL, i).apply();
                Q_VisualAya.this.audioBackgroundValVolume = i;
            }
        });
        builder.setPositiveButton("OK", new DialogInterface.OnClickListener() { // from class: ing.galgaev.quran.Q_VisualAya.10
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                dialogInterface.dismiss();
            }
        });
        builder.create();
        builder.show();
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        Intent intent = new Intent();
        int itemId = menuItem.getItemId();
        switch (itemId) {
            case android.R.id.home:
                intent.setClass(this, Q_ListMiX.class);
                intent.putExtra("nomerSuri", this.nomerSuri);
                intent.putExtra("nomerAya", this.nomerAya - 1);
                startActivity(intent);
                break;
            case R.id.item_left_panel /* 2131296562 */:
                this.mBokovoiLayout.openDrawer(GravityCompat.START);
                break;
            case R.id.item_prefer_text /* 2131296577 */:
                startChangePrefText();
                break;
            case R.id.item_share_audio /* 2131296582 */:
                shareAudio();
                break;
            case R.id.item_sound_back_prefs /* 2131296591 */:
                ShowDialog();
                break;
            default:
                switch (itemId) {
                    case R.id.item_dyn_color /* 2131296554 */:
                        this.mContent.isDynColor = !r0.isDynColor;
                        menuItem.setChecked(this.mContent.isDynColor);
                        if (this.mContent.isDynColor) {
                            this.mContent.nowSaturation = 0.2f;
                        }
                        this.mContent.changeTextColorRealTime(getRandomInt(360));
                        break;
                    case R.id.item_exit /* 2131296555 */:
                        finish();
                        break;
                    default:
                        switch (itemId) {
                            case R.id.item_share_screenshot /* 2131296585 */:
                                sharePic();
                                break;
                            case R.id.item_show_help /* 2131296586 */:
                                showHelp();
                                break;
                            default:
                                switch (itemId) {
                                    case R.id.item_sound_background_none /* 2131296593 */:
                                        killSoundBack();
                                        break;
                                    case R.id.item_sound_background_wind /* 2131296594 */:
                                        startAudioBack(BACK_SOUND_NOISE[0]);
                                        break;
                                    case R.id.item_sound_background_wind1 /* 2131296595 */:
                                        startAudioBack(BACK_SOUND_NOISE[1]);
                                        break;
                                    case R.id.item_sound_background_wind2 /* 2131296596 */:
                                        startAudioBack(BACK_SOUND_NOISE[2]);
                                        break;
                                    case R.id.item_sound_background_wind3 /* 2131296597 */:
                                        startAudioBack(BACK_SOUND_NOISE[3]);
                                        break;
                                    case R.id.item_sound_background_wind4 /* 2131296598 */:
                                        startAudioBack(BACK_SOUND_NOISE[4]);
                                        break;
                                    case R.id.item_sound_background_wind5 /* 2131296599 */:
                                        startAudioBack(BACK_SOUND_NOISE[5]);
                                        break;
                                    default:
                                        switch (itemId) {
                                            case R.id.item_text_back_none /* 2131296602 */:
                                                setBackTextSwitcher("txt_background_none");
                                                break;
                                            case R.id.item_text_back_simple /* 2131296603 */:
                                                setBackTextSwitcher("txt_background_simple_black");
                                                break;
                                            case R.id.item_text_back_stoke /* 2131296604 */:
                                                setBackTextSwitcher("txt_background_stoke");
                                                break;
                                            case R.id.item_text_back_translucent /* 2131296605 */:
                                                setBackTextSwitcher("txt_background_translucent");
                                                break;
                                            default:
                                                switch (itemId) {
                                                    case R.id.item_text_save_color /* 2131296607 */:
                                                        SharedPreferences.Editor edit = this.sp_Menu.edit();
                                                        edit.putInt(MenuF_Fonts.COLOR_KEY_ARAB, Color.HSVToColor(this.mContent.hsvColor));
                                                        edit.putString("video_back", this.videoFon);
                                                        edit.putString("txt_back", this.txtFon);
                                                        edit.apply();
                                                        showVaiToast("Сохранены настройки По Умолчанию");
                                                        break;
                                                    case R.id.item_text_settings_2lines /* 2131296608 */:
                                                        boolean z = !this.sp_Menu.getBoolean("isColorBrightnessLinesOn", true);
                                                        this.mContent.isTextUIChangesON = z;
                                                        menuItem.setChecked(z);
                                                        SharedPreferences.Editor edit2 = this.sp_Menu.edit();
                                                        edit2.putBoolean("isColorBrightnessLinesOn", z);
                                                        edit2.apply();
                                                        StringBuilder sb = new StringBuilder();
                                                        sb.append("Настройки Цвет и Интенсивность <BR>");
                                                        sb.append(z ? "<b>Включены" : "<b>Отключены");
                                                        showVaiToast(sb.toString());
                                                        break;
                                                    default:
                                                        switch (itemId) {
                                                            case R.id.item_video_background_Userfile /* 2131296613 */:
                                                                Intent intent2 = new Intent("android.intent.action.GET_CONTENT");
                                                                intent2.addCategory("android.intent.category.OPENABLE");
                                                                intent2.setType("video/*");
                                                                startActivityForResult(intent2, this.CHOOSE_FILE_REQUEST);
                                                                break;
                                                            case R.id.item_video_background_lake /* 2131296614 */:
                                                                menuItem.setChecked(setVideoBackground("local 1"));
                                                                break;
                                                            case R.id.item_video_background_none /* 2131296615 */:
                                                                menuItem.setChecked(setVideoBackground("Stop"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_blacksky /* 2131296616 */:
                                                                menuItem.setChecked(setVideoBackground("blacksky.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_cosmoearth /* 2131296617 */:
                                                                menuItem.setChecked(setVideoBackground("cosmo_earth.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_cosmosun /* 2131296618 */:
                                                                menuItem.setChecked(setVideoBackground("cosmo_sun.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_icesiyan /* 2131296619 */:
                                                                menuItem.setChecked(setVideoBackground("icesevsiyan.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_lava /* 2131296620 */:
                                                                menuItem.setChecked(setVideoBackground("lava.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_sky /* 2131296621 */:
                                                                menuItem.setChecked(setVideoBackground("sky.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_skywaves /* 2131296622 */:
                                                                menuItem.setChecked(setVideoBackground("skywaves.ryd"));
                                                                break;
                                                            case R.id.item_video_background_vaiQuran_vulkan /* 2131296623 */:
                                                                menuItem.setChecked(setVideoBackground("vulkan.ryd"));
                                                                break;
                                                        }
                                                }
                                        }
                                }
                        }
                }
        }
        return super.onOptionsItemSelected(menuItem);
    }

    public void startBookmarks() {
        Intent intent = new Intent();
        intent.setClass(this, BookmarkDlg_Activity.class);
        intent.putExtra("nomerSuri", this.nomerSuri);
        intent.putExtra("nomerAya", this.nomerAya);
        startActivity(intent);
    }

    public void startChangePrefText() {
        if (this.mContent.isAnimationOn_StopAya | this.mContent.isAnimationDemoON) {
            Toast.makeText(this, "Настройки для текста", 0).show();
            return;
        }
        this.needShowMenuWhenReturn = true;
        Intent intent = new Intent();
        intent.setClass(this, PrefFastFonts.class);
        intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Visual");
        intent.putExtra(PrefFastFonts.TITLES_SHORT, imenaSHORT);
        intent.putExtra(PrefFastFonts.TITLES_FULL, imenaFULL);
        startActivity(intent);
        this.mContent.hideSystemUi();
    }

    public void startCaligraph() {
        removeTxtBackground();
        this.mContent.animCalligraphyDemo();
    }

    void showVaiToast(String str) {
        new VaiToast(this, str, 80, BonusPlayerService.PLAYER_REPEAT_OFF_STATUS, 0);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    private void setBackTextSwitcher(String str) {
        char c;
        this.currentTextBackground = str;
        switch (str.hashCode()) {
            case -985825836:
                if (str.equals("txt_background_simple_black")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case -660511834:
                if (str.equals("txt_background_stoke")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case -573653897:
                if (str.equals("txt_background_translucent")) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -437102630:
                if (str.equals("txt_background_none")) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        if (c == 0) {
            setBackTextSwitcherValues(R.drawable.visual_palyer_text_back_none, 60, 0, 60, 0);
        } else if (c == 1) {
            setBackTextSwitcherValues(R.drawable.visual_palyer_text_transcular_line, 0, 0, 0, 0);
        } else if (c == 2) {
            setBackTextSwitcherValues(R.drawable.visual_palyer_text_back_stoke, 60, 20, 60, 20);
        } else if (c == 3) {
            setBackTextSwitcherValues(R.drawable.visual_palyer_text_back_simpblack, 60, 40, 60, 40);
        }
        this.txtFon = str;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeTxtBackground() {
        if (this.currentTextBackground != "txt_background_none") {
            setBackTextSwitcherValues(R.drawable.visual_palyer_text_back_none, 60, 0, 60, 0);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void returnTxtBackground() {
        String str = this.currentTextBackground;
        if (str != "txt_background_none") {
            setBackTextSwitcher(str);
        }
    }

    private void setBackTextSwitcherValues(int i, int i2, int i3, int i4, int i5) {
        if (Build.VERSION.SDK_INT >= 16) {
            this.mContent.lpText.setMargins(i2, i3, i4, i5);
            this.mContent.mTextSwitch.setBackgroundResource(i);
        }
    }

    private void shareAudio() {
        Uri ayaUri = this.playerSD.getAyaUri();
        if (ayaUri != null) {
            Log.d("myLogs", ayaUri.toString());
            String str = KoranResInst.getInstance(this).getSursTitles_Transliteration()[this.nomerSuri - 1] + " : " + this.nomerAya + "\n" + this.playerSD.getImyaChteca();
            Intent intent = new Intent("android.intent.action.SEND");
            intent.setType("audio/*");
            intent.putExtra("android.intent.extra.STREAM", ayaUri);
            intent.putExtra("android.intent.extra.TEXT", str);
            StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
            startActivity(Intent.createChooser(intent, "Поделиться - Аудио Коран " + (this.playerSD.getPlayingAya() + 1)));
            return;
        }
        Toast.makeText(this, "Аят " + this.nomerAya + " (аудио) этого чтеца нет на SD", 0).show();
    }

    private void sharePic() {
        if ((!this.mContent.isAnimationOn_StopAya) & (!this.mContent.isAnimationDemoON)) {
            this.tS = new TextView(getBaseContext());
            this.tS.setTextColor(-986896);
            this.tS.setTextSize(14.0f);
            this.tS.setText(KoranResInst.getInstance(this).getSursTitles_Transliteration()[this.nomerSuri - 1] + " : " + this.nomerAya);
            this.tS.setTypeface(Typeface.createFromAsset(getAssets(), MenuF_Fonts.RU_FONT_15), 1);
            RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
            layoutParams.addRule(11);
            layoutParams.addRule(12);
            layoutParams.rightMargin = 120;
            this.mContent.relLayoutText.addView(this.tS, layoutParams);
        }
        this.mContent.relLayoutText.postDelayed(this.waitingUIrefresh, 200L);
    }

    public void changeVisaulAya(int i, int i2) {
        Log.d("myLogs", "Q_VisualAya changeVisaulAya");
        this.nomerSuri = i;
        this.nomerAya = i2;
        getSuraFromResourcesToString();
        kakoiTextVibran_RU_AR();
        this.mContent.setData(this.nomerSuri, this.nomerAya, this.kol_ayatov, this.playerSD);
    }

    void saveLastSuraAyaNum(int i, int i2) {
        if (this.isNiceReadMode) {
            return;
        }
        Log.d("myLogs", "Q_VisualAya saveSuraAyaNum");
        SharedPreferences.Editor edit = this.sp_Menu.edit();
        edit.putInt("lastSura", i);
        edit.putInt("lastAya", i2);
        edit.apply();
        PreferenceManager.getDefaultSharedPreferences(this).edit().putString(StartQuranMode.LAST_QURAN_MODE_KEY, "pref_Quran_Visual").putInt(QuranFragment.LAST_SURA_QURAN_MODE_KEY, i).apply();
    }

    public void perehodSura(int i, int i2) {
        if (this.playerSD.isPlaying()) {
            this.playerSD.setNewPOSITION(i, i2);
        }
        changeVisaulAya(i, i2);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onNewIntent(Intent intent) {
        Log.d("myLogs", " Q_VisualAya onNewIntent(Intent intent) ");
        int intExtra = intent.getIntExtra("nomerSuri", 1);
        int intExtra2 = intent.getIntExtra("nomerAya", 0) + 1;
        this.playerSD.resumePlayerSD(intExtra, intExtra2);
        changeVisaulAya(intExtra, intExtra2);
        super.onNewIntent(intent);
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStart() {
        Log.d("myLogs", "Q_VisualAya onStart()");
        super.onStart();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        Log.d("myLogs", "Q_VisualAya onResume()");
        this.isActivityResumed = true;
        listMixPlayerKill();
        if (this.needShowMenuWhenReturn) {
            this.mContent.setNavVisibility(true);
            this.needShowMenuWhenReturn = false;
        }
        this.playerSD.resumePlayerSD(this.nomerSuri, this.nomerAya);
        ((MyApp) getApplication()).visualAya = this;
        super.onResume();
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        Log.d("myLogs", "Q_VisualAya onPause()");
        saveLastSuraAyaNum(this.nomerSuri, this.nomerAya);
        super.onPause();
    }

    @Override // android.app.Activity
    protected void onRestart() {
        Log.d("myLogs", "Q_VisualAya onRestart()");
        super.onRestart();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onStop() {
        Log.d("myLogs", "Q_VisualAya onStop()");
        this.isActivityResumed = false;
        super.onStop();
    }

    @Override // androidx.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        Log.d("myLogs", "Q_VisualAya onDestroy()");
        this.playerSD.destroyPlayer();
        getSharedPreferences("pref_Quran_Visual", 0).unregisterOnSharedPreferenceChangeListener(this);
        killSoundBack();
        super.onDestroy();
    }

    private void killSoundBack() {
        MediaPlayer mediaPlayer = this.mpSoundBack;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.reset();
                this.mpSoundBack.release();
                this.mpSoundBack = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (this.nazhalOdinRaz) {
            ((MyApp) getApplication()).visualAya = null;
            super.onBackPressed();
            return;
        }
        this.nazhalOdinRaz = true;
        new Handler().postDelayed(new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.12
            @Override // java.lang.Runnable
            public void run() {
                Q_VisualAya.this.nazhalOdinRaz = false;
            }
        }, 2000L);
        if (this.mContent.nowMenuIsVisible) {
            this.mContent.hideSystemUi();
        }
    }

    public void clickedPlay() {
        this.mContent.clickedPlay();
        this.mContent.setNavVisibility(false);
    }

    public void playerEnd() {
        this.mContent.playerEnd();
    }

    public void newAyaPlayer(int i) {
        this.nomerAya = i;
        this.mContent.newAyaPos(i);
    }

    public static class Content extends ScrollView implements View.OnSystemUiVisibilityChangeListener, View.OnClickListener, ViewSwitcher.ViewFactory, SeekBar.OnSeekBarChangeListener, View.OnTouchListener {
        SAnimator anim;
        Runnable chekAndRunScroller;
        private int childHeight;
        private Thread colorThread;
        Context ctx;
        float defSaturation;
        Handler handlerAutoScroll;
        float[] hsvColor;
        private boolean isAnimationDemoON;
        private boolean isAnimationOn_StopAya;
        boolean isClipNiceMode;
        public boolean isDynColor;
        boolean isNavigationHide;
        public boolean isTextUIChangesON;
        RelativeLayout.LayoutParams lpText;
        int mAyaNumAudio;
        int mAyaNumText;
        int mBaseSystemUiVisibility;
        int[] mKolAya;
        int mLastSystemUiVis;
        Runnable mNavHider;
        boolean mNavVisible;
        LinearLayout mPlayerBts;
        PlayQuran_Visual mPlayerSD;
        SeekBar mSeekView;
        int mSuraNum;
        TextSwitcher mTextSwitch;
        TextView mTvSeekView;
        int nomerAyaCont;
        int nomerSuriCont;
        int nowColor;
        private boolean nowMenuIsVisible;
        private float nowSaturation;
        private float nowValue;
        RelativeLayout relLayoutText;
        Q_VisualAya rootClass;
        int scrollChetchik;
        Runnable scrolling;
        Animation shakeanimation;
        Typeface tfKaligraf;
        private ScrollView thisScrollView;
        private int vremyAyta;
        private int waitStartScroll;

        private int setUiVisibilityKitKat(boolean z) {
            return !z ? 3847 : 1792;
        }

        private int setUiVisibilityOld(boolean z) {
            return !z ? 1285 : 1280;
        }

        public Content(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
            this.isTextUIChangesON = true;
            this.isNavigationHide = false;
            this.isClipNiceMode = false;
            this.mBaseSystemUiVisibility = 1280;
            this.handlerAutoScroll = new Handler();
            this.mNavHider = new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.Content.1
                @Override // java.lang.Runnable
                public void run() {
                    Content.this.setNavVisibility(false);
                }
            };
            this.isAnimationOn_StopAya = false;
            this.isAnimationDemoON = false;
            this.waitStartScroll = 1000;
            this.nowColor = 179;
            this.defSaturation = 0.85f;
            float f = this.defSaturation;
            this.nowSaturation = f;
            this.nowValue = 1.0f;
            this.hsvColor = new float[]{174.0f, f, 1.0f};
            this.chekAndRunScroller = new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.Content.3
                @Override // java.lang.Runnable
                public void run() {
                    if (Content.this.rootClass.isActivityResumed && Content.this.canScroll()) {
                        Log.d("myLogs", "Q_VisualAya ***********Скролится ");
                        Content content = Content.this;
                        content.scrollChetchik = 0;
                        int i = content.mPlayerSD.mediaPlayerState;
                        Content.this.mPlayerSD.getClass();
                        if (i == 1) {
                            Content content2 = Content.this;
                            content2.vremyAyta = content2.mPlayerSD.getDurationAya();
                            Content.this.handlerAutoScroll.post(Content.this.scrolling);
                        }
                    }
                }
            };
            this.scrolling = new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.Content.4
                @Override // java.lang.Runnable
                public void run() {
                    if (Content.this.rootClass.isActivityResumed) {
                        int ayaCurrentPos = Content.this.mPlayerSD.getAyaCurrentPos();
                        Log.d("myLogs", ((ayaCurrentPos * 100) / Content.this.vremyAyta) + " % прозвучал  |Высота View - " + Content.this.childHeight + " |Длина Аята - " + Content.this.vremyAyta);
                        Content content = Content.this;
                        content.scrollChetchik = content.scrollChetchik + 1;
                        StringBuilder sb = new StringBuilder();
                        sb.append("Q_VisualAya Chetchik Медота ");
                        sb.append(Content.this.scrollChetchik);
                        Log.d("myLogs", sb.toString());
                        Content.this.scrollBy(0, 1);
                        if (ayaCurrentPos < Content.this.vremyAyta) {
                            Log.d("myLogs", "Q_VisualAya Ждем милисек  " + ((Content.this.vremyAyta - Content.this.waitStartScroll) / (Content.this.childHeight - Content.this.rootClass.disHeight)));
                            if (Content.this.rootClass.isActivityResumed) {
                                Content.this.handlerAutoScroll.postDelayed(Content.this.scrolling, r0 - 3);
                            }
                        }
                    }
                }
            };
            this.ctx = context;
            this.rootClass = (Q_VisualAya) this.ctx;
            this.thisScrollView = this;
            napolnitel();
            setOnSystemUiVisibilityChangeListener(this);
            this.tfKaligraf = Typeface.createFromAsset(this.ctx.getAssets(), "fonts/Islamic.ttf");
        }

        public void init(LinearLayout linearLayout, SeekBar seekBar, TextView textView, boolean z) {
            this.mSeekView = seekBar;
            this.mTvSeekView = textView;
            this.mPlayerBts = linearLayout;
            this.isNavigationHide = z;
            this.isClipNiceMode = z;
            setNavVisibility(true);
        }

        private void napolnitel() {
            setVerticalScrollBarEnabled(false);
            setFillViewport(true);
            this.relLayoutText = new RelativeLayout(this.ctx);
            this.relLayoutText.setOnTouchListener(this);
            Animation loadAnimation = AnimationUtils.loadAnimation(this.ctx, android.R.anim.fade_in);
            Animation loadAnimation2 = AnimationUtils.loadAnimation(this.ctx, android.R.anim.fade_out);
            this.shakeanimation = AnimationUtils.loadAnimation(this.ctx, R.anim.shake);
            this.mTextSwitch = new TextSwitcher(this.ctx);
            this.mTextSwitch.setFactory(this);
            this.mTextSwitch.setInAnimation(loadAnimation);
            this.mTextSwitch.setOutAnimation(loadAnimation2);
            this.anim = new SAnimator(this.ctx, this.mTextSwitch);
            this.mTextSwitch.setMeasureAllChildren(false);
            this.mTextSwitch.setClickable(false);
            this.mTextSwitch.setTag(1);
            this.lpText = new RelativeLayout.LayoutParams(-1, -2);
            this.lpText.addRule(13, -1);
            this.lpText.setMargins(60, 0, 60, 0);
            this.relLayoutText.addView(this.mTextSwitch, this.lpText);
            addView(this.relLayoutText, new FrameLayout.LayoutParams(-1, -2));
        }

        @Override // android.widget.ViewSwitcher.ViewFactory
        public View makeView() {
            TextView textView = new TextView(this.ctx);
            textView.setGravity(1);
            Log.d("myLogs", "Q_VisualAya rootClass.rzmPerevod " + this.rootClass.rzmPerevod);
            return textView;
        }

        void setData(int i, int i2, int[] iArr, PlayQuran_Visual playQuran_Visual) {
            this.mSuraNum = i;
            this.mAyaNumText = i2;
            this.mAyaNumAudio = i2;
            this.mKolAya = iArr;
            this.mPlayerSD = playQuran_Visual;
            viewFirstSetData();
        }

        private void viewFirstSetData() {
            this.mSeekView.setMax(this.mKolAya[this.mSuraNum - 1] - 1);
            this.mSeekView.setOnSeekBarChangeListener(this);
            newAyaPos(this.mAyaNumAudio);
            changeTextPref();
        }

        public void changeTextPref() {
            setTextPrefs((TextView) this.mTextSwitch.getChildAt(0));
            setTextPrefs((TextView) this.mTextSwitch.getChildAt(1));
        }

        public void textLanguageChanged() {
            try {
                this.mTextSwitch.setText("");
                Log.d("myLogs", "Q_VisualAya " + Q_VisualAya.GlavniiText[this.mAyaNumText - 1]);
                this.mTextSwitch.setText(Html.fromHtml(Q_VisualAya.GlavniiText[this.mAyaNumText + (-1)]));
            } catch (ArrayIndexOutOfBoundsException unused) {
                Toast.makeText(this.ctx.getApplicationContext(), "error 311", 0).show();
            }
        }

        private void setTextPrefs(TextView textView) {
            textView.setTextSize(this.rootClass.rzmTexta);
            textView.setTypeface(this.rootClass.shriftTexta);
            textView.setTextColor(this.rootClass.basarTxt);
            textView.setLineSpacing(0.0f, this.rootClass.intervalTexta);
        }

        void clickedPlay() {
            this.mTextSwitch.startAnimation(this.shakeanimation);
        }

        void playerEnd() {
            removeANIMationData();
            this.mTextSwitch.setText("");
            this.mTextSwitch.setText("i");
            gotovimCaligraph(170);
            this.isAnimationOn_StopAya = true;
            this.anim.stopSuraAnimation();
            this.rootClass.removeTxtBackground();
        }

        private void gotovimCaligraph(int i) {
            TextView textView = (TextView) this.mTextSwitch.getChildAt(0);
            textView.setTypeface(this.tfKaligraf);
            float f = i;
            textView.setTextSize(f);
            textView.setLineSpacing(0.0f, 1.0f);
            TextView textView2 = (TextView) this.mTextSwitch.getChildAt(1);
            textView2.setTypeface(this.tfKaligraf);
            textView2.setTextSize(f);
            textView2.setLineSpacing(0.0f, 1.0f);
        }

        void removeANIMationData() {
            if (this.isAnimationOn_StopAya || this.isAnimationDemoON) {
                Log.d("myLogs", "Q_VisualAya Anamtion TURN OFF ");
                this.anim.removeAnimListeners();
                changeTextPref();
                this.isAnimationOn_StopAya = false;
                this.isAnimationDemoON = false;
                this.rootClass.returnTxtBackground();
            }
        }

        void animCalligraphyDemo() {
            removeANIMationData();
            this.mTextSwitch.setText("");
            this.mTextSwitch.setText(this.anim.caligAr[new Random().nextInt(69)]);
            gotovimCaligraph(Script.MAKASAR);
            this.anim.caligraphyDemo();
            this.isAnimationDemoON = true;
        }

        void hideSystemUi() {
            getHandler().postDelayed(this.mNavHider, 200L);
        }

        private String replaceSpace(String str) {
            return str.replace("&nbsp;&nbsp; ", "\u200c");
        }

        private void setBaseTEXT(int i) {
            try {
                this.mTextSwitch.setText(Html.fromHtml(replaceSpace(Q_VisualAya.GlavniiText[i])));
            } catch (ArrayIndexOutOfBoundsException e) {
                e.printStackTrace();
                this.mTextSwitch.setText(Html.fromHtml(replaceSpace(Q_VisualAya.GlavniiText[1])));
            }
        }

        private void newAYA_TEXTpos(int i) {
            Log.d("myLogs", "*** Q_VisualAya newAYA_TEXTpos " + i);
            this.handlerAutoScroll.removeCallbacks(this.scrolling);
            this.mAyaNumText = i;
            setBaseTEXT(i + (-1));
            synchTextAudio(i);
            this.rootClass.actionBar.setTitle(Html.fromHtml(makeTitleText(i)));
            if (this.mAyaNumText == this.mAyaNumAudio) {
                scrollTo(0, 0);
                Log.d("myLogs", "* Q_VisualAya mAyaNumText==mAyaNumAudio " + i);
                postDelayed(this.chekAndRunScroller, (long) this.waitStartScroll);
            }
            removeANIMationData();
        }

        private void synchTextAudio(int i) {
            Log.d("myLogs", " Q_VisualAya  synchTextAudio");
            int i2 = this.mPlayerSD.mediaPlayerState;
            this.mPlayerSD.getClass();
            if (i2 != 0 || this.isClipNiceMode) {
                return;
            }
            Log.d("myLogs", " Q_VisualAya  synchTextAudio  if !mPlayerSD.mpIsPlaying() & !mPlayerSD.mpIsPausing() ");
            this.mAyaNumAudio = i;
            this.mPlayerSD.setNewPOSITION(this.mSuraNum, i);
            this.mSeekView.setProgress(i - 1);
            this.rootClass.nomerAya = i;
        }

        void newAyaPos(int i) {
            Log.d("myLogs", "*** Q_VisualAya newAyaPos ");
            this.mAyaNumAudio = i;
            this.mSeekView.setProgress(i - 1);
            if (this.isAnimationDemoON) {
                return;
            }
            newAYA_TEXTpos(i);
        }

        String makeTitleText(int i) {
            if (this.mAyaNumAudio == this.mAyaNumText) {
                return KoranResInst.getInstance(this.ctx).getSursTitles_Transliteration()[this.mSuraNum - 1] + " : <font color=\"#7FCAC3\"><u>" + i + "</u></font> / " + this.mKolAya[this.mSuraNum - 1];
            }
            return KoranResInst.getInstance(this.ctx).getSursTitles_Transliteration()[this.mSuraNum - 1] + " : " + this.mAyaNumAudio + " - аудио | <font color=\"#7FCAC3\"><u>" + this.mAyaNumText + "</u></font> - текст";
        }

        @Override // android.view.View.OnSystemUiVisibilityChangeListener
        public void onSystemUiVisibilityChange(int i) {
            Log.d("myLogs", " Q_VisualAya onSystemUiVisibilityChange ");
            int i2 = this.mLastSystemUiVis ^ i;
            this.mLastSystemUiVis = i;
            if ((i2 & 1) == 0 || (i & 1) != 0) {
                return;
            }
            setNavVisibility(true);
        }

        @Override // android.view.View
        protected void onWindowVisibilityChanged(int i) {
            super.onWindowVisibilityChanged(i);
            if (this.rootClass.samiiPerviiPusk) {
                this.rootClass.showHelp();
                this.rootClass.samiiPerviiPusk = false;
            }
            Log.d("myLogs", "Q_VisualAya ** onWindowVisibilityChanged ");
        }

        @Override // android.view.View
        protected void onScrollChanged(int i, int i2, int i3, int i4) {
            super.onScrollChanged(i, i2, i3, i4);
            setNavVisibility(false);
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            int intValue = ((Integer) view.getTag()).intValue();
            if (intValue == 1) {
                setNavVisibility((getSystemUiVisibility() & 1) != 0);
                return;
            }
            if (intValue != 2) {
                return;
            }
            Intent intent = new Intent();
            intent.setClass(this.ctx, Q_ListMiX.class);
            intent.putExtra("nomerSuri", this.mSuraNum);
            intent.putExtra("nomerAya", this.mAyaNumText - 1);
            this.ctx.startActivity(intent);
        }

        void setBaseSystemUiVisibility(int i) {
            this.mBaseSystemUiVisibility = i;
        }

        public void setNavVisibility(boolean z) {
            int uiVisibilityOld;
            Handler handler;
            this.nowMenuIsVisible = z;
            if (Build.VERSION.SDK_INT >= 19) {
                uiVisibilityOld = setUiVisibilityKitKat(z);
            } else {
                uiVisibilityOld = setUiVisibilityOld(z);
            }
            if (((uiVisibilityOld == getSystemUiVisibility()) || z) && (handler = getHandler()) != null) {
                handler.removeCallbacks(this.mNavHider);
            }
            setSystemUiVisibility(uiVisibilityOld);
            this.mPlayerBts.setVisibility(z ? 0 : 4);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
            Log.d("myLogs", "Q_VisualAya onProgressChanged ");
            this.mTvSeekView.setText((i + 1) + "");
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStartTrackingTouch(SeekBar seekBar) {
            Log.d("myLogs", "Q_VisualAya onStartTrackingTouch ");
            this.mTvSeekView.setVisibility(0);
        }

        @Override // android.widget.SeekBar.OnSeekBarChangeListener
        public void onStopTrackingTouch(SeekBar seekBar) {
            this.mTvSeekView.setVisibility(8);
            Log.d("myLogs", "Q_VisualAya onStopTrackingTouch ");
            int progress = seekBar.getProgress() + 1;
            this.mAyaNumText = progress;
            this.mAyaNumAudio = progress;
            setBaseTEXT(seekBar.getProgress());
            this.rootClass.actionBar.setTitle(Html.fromHtml(makeTitleText(seekBar.getProgress() + 1)));
            this.mPlayerSD.setNewPOSITION(this.mSuraNum, seekBar.getProgress() + 1);
            this.rootClass.nomerAya = seekBar.getProgress() + 1;
            removeANIMationData();
        }

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            this.handlerAutoScroll.removeCallbacks(this.scrolling);
            float rawX = motionEvent.getRawX();
            float rawY = motionEvent.getRawY();
            int i = this.rootClass.disWidth;
            int i2 = this.rootClass.disHeight;
            int action = motionEvent.getAction();
            if (action != 0) {
                if (action == 1) {
                    int i3 = i2 / 4;
                    float f = i3;
                    if ((rawY > f) & (rawY < ((float) ((i2 * 3) / 4)))) {
                        if (rawX < i / 4) {
                            if (!this.isClipNiceMode) {
                                int i4 = this.mAyaNumText;
                                if (i4 - 1 > 0) {
                                    newAYA_TEXTpos(i4 - 1);
                                }
                            }
                        }
                        if (rawX > (i * 3) / 4) {
                            if (!this.isClipNiceMode) {
                                int i5 = this.mAyaNumText + 1;
                                if (this.mKolAya[this.mSuraNum - 1] >= i5) {
                                    newAYA_TEXTpos(i5);
                                }
                            }
                        }
                    }
                    if ((rawX < ((float) ((i * 2) / 3))) & (rawX > ((float) (i / 3)))) {
                        if ((rawY > f) & (rawY < ((float) ((i2 / 2) + i3)))) {
                            int systemUiVisibility = getSystemUiVisibility();
                            if (!this.isNavigationHide) {
                                setNavVisibility((systemUiVisibility & 1) != 0);
                            } else {
                                setNavVisibility((systemUiVisibility & 2) != 0);
                            }
                        }
                    }
                } else if (action == 2) {
                    if (((!this.isDynColor) & this.isTextUIChangesON) && rawY < i2 / 4) {
                        this.nowColor = (int) ((rawX / i) * 360.0f);
                        this.hsvColor = new float[]{this.nowColor, this.nowSaturation, this.nowValue};
                        textSetColor(this.hsvColor);
                    }
                    if (this.isTextUIChangesON && rawY > (i2 * 3) / 4) {
                        float f2 = (i * 1) / 4;
                        float f3 = (i * 3) / 4;
                        if ((rawX > f2) && (rawX < f3)) {
                            this.rootClass.setBrightness((int) (((rawX - f2) / (i - (r13 / 2))) * 255.0f));
                            textSetColor(new float[]{this.nowColor, this.defSaturation, 1.0f});
                            this.nowSaturation = this.defSaturation;
                            this.nowValue = 1.0f;
                        } else {
                            if (rawX > f3) {
                                float f4 = this.defSaturation;
                                this.nowSaturation = f4 - (((rawX - f3) / f2) * f4);
                                Log.d("myLogs", "Q_VisualAya nowSaturation " + this.nowSaturation);
                                this.hsvColor = new float[]{(float) this.nowColor, this.nowSaturation, 1.0f};
                                textSetColor(this.hsvColor);
                                this.nowValue = 1.0f;
                            }
                            if (rawX < f2) {
                                this.nowValue = rawX / f2;
                                Log.d("myLogs", "Q_VisualAya nowValue " + this.nowValue);
                                this.hsvColor = new float[]{(float) this.nowColor, this.defSaturation, this.nowValue};
                                textSetColor(this.hsvColor);
                                this.nowSaturation = this.defSaturation;
                            }
                        }
                    }
                }
            }
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void textSetShadow(int i, boolean z) {
            if (z) {
                ((TextView) this.mTextSwitch.getChildAt(0)).setShadowLayer(1.0f, 1.0f, 1.0f, i);
                ((TextView) this.mTextSwitch.getChildAt(1)).setShadowLayer(1.0f, 1.0f, 1.0f, i);
            } else {
                ((TextView) this.mTextSwitch.getChildAt(0)).setShadowLayer(0.0f, 0.0f, 0.0f, 0);
                ((TextView) this.mTextSwitch.getChildAt(1)).setShadowLayer(0.0f, 0.0f, 0.0f, 0);
            }
        }

        private void textSetColor(float[] fArr) {
            textSetColor(Color.HSVToColor(fArr));
        }

        private void textSetColor(int i) {
            ((TextView) this.mTextSwitch.getChildAt(0)).setTextColor(i);
            ((TextView) this.mTextSwitch.getChildAt(1)).setTextColor(i);
        }

        public void changeTextColorRealTime(final int i) {
            Log.d("myLogs", "Q_VisualAya***********changeTextColorRealTime ");
            if (this.isDynColor) {
                this.colorThread = new Thread(new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.Content.2
                    private int colorNewRealTime;
                    int colorValue;

                    {
                        this.colorValue = i;
                    }

                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            for (int i2 = this.colorValue; i2 <= 360; i2++) {
                                if (!Content.this.rootClass.isActivityResumed) {
                                    Content.this.colorThread.interrupt();
                                    return;
                                }
                                this.colorNewRealTime = Color.HSVToColor(new float[]{i2, Content.this.nowSaturation, Content.this.nowValue});
                                Content.this.nowColor = i2;
                                TimeUnit.MILLISECONDS.sleep(250L);
                                Content.this.rootClass.runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.Q_VisualAya.Content.2.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        ((TextView) Content.this.mTextSwitch.getChildAt(0)).setTextColor(AnonymousClass2.this.colorNewRealTime);
                                        ((TextView) Content.this.mTextSwitch.getChildAt(1)).setTextColor(AnonymousClass2.this.colorNewRealTime);
                                    }
                                });
                            }
                            Content.this.changeTextColorRealTime(0);
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                });
                this.colorThread.start();
            } else {
                this.colorThread.interrupt();
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean canScroll() {
            View childAt = getChildAt(0);
            if (childAt == null) {
                return false;
            }
            this.childHeight = childAt.getHeight();
            return getHeight() < (this.childHeight + getPaddingTop()) + getPaddingBottom();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBrightness(int i) {
        StringBuilder sb = new StringBuilder();
        sb.append("Q_VisualAya яркость ");
        float f = i / 255.0f;
        sb.append(f);
        Log.d("myLogs", sb.toString());
        WindowManager.LayoutParams attributes = this.window.getAttributes();
        attributes.screenBrightness = f;
        this.window.setAttributes(attributes);
    }

    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d("myLogs", "Q_VisualAya Настройки поменялись " + str);
        if ((str.equals("lastSura") | str.equals("lastAya")) || str.equals(AUDIO_RYAD_VOL)) {
            return;
        }
        zagruz();
        if ((!this.mContent.isAnimationOn_StopAya) && (!this.mContent.isAnimationDemoON)) {
            kakoiTextVibran_RU_AR();
            this.mContent.textLanguageChanged();
            this.mContent.changeTextPref();
        }
    }

    void kakoiTextVibran_RU_AR() {
        if (this.kakoiText.equals(MenuF_Fonts.FONT_KEY_ARAB)) {
            GlavniiText = Arabic;
            this.rzmTexta = this.rzmArabic;
            this.shriftTexta = this.shriftArabic;
            this.intervalTexta = this.intervalArabic;
            return;
        }
        if (this.kakoiText.equals(MenuF_Fonts.FONT_KEY_PEREVOD)) {
            GlavniiText = RUS;
            this.rzmTexta = this.rzmPerevod;
            this.shriftTexta = this.shriftPerevod;
            this.intervalTexta = this.intervalPerevod;
        }
    }

    void zagruz() {
        Log.d("myLogs", "Q_VisualAya zagruz()");
        this.kakoiText = this.sp_Menu.getString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD);
        this.suraResName = this.sp_Menu.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_SIMPLE_EXCH.key);
        this.perevodResName = this.sp_Menu.getString("Choose_Perevod", DialogMushaf.Mushaf.P_KULIEV_OLD.key);
        this.bez_interval = this.sp_Menu.getBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
        this.rzmArabic = this.sp_Menu.getInt(MenuF_Fonts.SIZE_KEY_ARAB, 40);
        this.rzmPerevod = this.sp_Menu.getInt(MenuF_Fonts.SIZE_KEY_PEREVOD, 40);
        this.rzmNum = this.sp_Menu.getInt("sizeFont_Numerator", 30);
        this.basarTxt = this.sp_Menu.getInt(MenuF_Fonts.COLOR_KEY_ARAB, -983045);
        this.videoFon = this.sp_Menu.getString("video_back", "Stop");
        this.txtFon = this.sp_Menu.getString("txt_back", "txt_background_none");
        this.audioBackgroundValVolume = this.sp_Menu.getInt(AUDIO_RYAD_VOL, 15);
        this.intervalArabic = this.sp_Menu.getInt(MenuF_Fonts.INTERVAL_KEY_ARAB, 12) / 10.0f;
        this.intervalPerevod = this.sp_Menu.getInt(MenuF_Fonts.INTERVAL_KEY_PEREVOD, 13) / 10.0f;
        this.shriftArabic = MenuF_Fonts.changeShrift(this, this.sp_Menu, MenuF_Fonts.FONT_KEY_ARAB, MenuF_Fonts.Q_FONT_1);
        this.shriftPerevod = MenuF_Fonts.changeShrift(this, this.sp_Menu, MenuF_Fonts.FONT_KEY_PEREVOD, null);
        this.shriftNum = MenuF_Fonts.changeShrift(this, this.sp_Menu, MenuF_Fonts.FONT_KEY_NUMERATOR, null);
    }

    void getSuraFromResourcesToString() {
        int identifier = getResources().getIdentifier(this.suraResName + this.nomerSuri, "array", "ing.galgaev.quran");
        RUS = getResources().getStringArray(getResources().getIdentifier(this.perevodResName + this.nomerSuri, "array", "ing.galgaev.quran"));
        Arabic = getResources().getStringArray(identifier);
    }

    public void showHelp() {
        this.needShowMenuWhenReturn = true;
        Intent intent = new Intent();
        intent.setClass(this, HelpVisual.class);
        startActivity(intent);
        hideUi();
    }

    public void hideUi() {
        this.mContent.hideSystemUi();
    }
}
