package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.media.AudioManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.text.Html;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.text.style.ForegroundColorSpan;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import androidx.appcompat.app.AppCompatActivity;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.Quran_Groups_Content_Activity;
import ing.galgaev.quran.activity.ShowOtherWords;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.dialog.DialogSoundPWRFX;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.intrface.PlayerSyncUiFace;
import ing.galgaev.quran.intrface.PlayerZubriFace;
import ing.galgaev.quran.intrface.PlayerZubriPanelFace;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Stars_Child;
import ing.galgaev.quran.objects.Stars_Group;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.Timer;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class PlayQuran_Zubri implements SeekBar.OnSeekBarChangeListener, DownloadSteps, PlayerZubriFace {
    static final String D0 = "0";
    static final String D00 = "00";
    public static final String DEF_ZUBRI_CHTEC = "Husary_Muallim_128kbps";
    public static final int DEF_ZUBRI_CHTEC_INDX = 31;
    public static final int INFINITY = 99999;
    static final String IN_DIR = "/";
    public static final String KEY_LAST_CHTEC = "Last_SelectedChtecInterval";
    public static final String KEY_LAST_CHTEC_INDX = "Last_Indx_Chtec_Interval";
    static final String MP3 = ".mp3";
    static final int MP_MODE_NEXT = 0;
    static final int MP_MODE_REPEAT = 1;
    static final int MP_MODE_TOCH_LV = 2;
    static final int MP_STATE_FIRST = 0;
    static final String N_AYA = "nomerAya";
    static final String N_SLOVO = "nomerSlova";
    static final String N_SURA = "nomerSuri";
    static final String PACKAGENAME = "ing.galgaev.quran";
    static final int PAUSE = 3;
    static final int PLAY = 1;
    static final int PREPARE = 4;
    static final String RES_ARRAY = "array";
    public static final String RES_WORDS_RU = DialogMushaf.Mushaf.QW_WORDS_TRANS.key;
    static final String RES_WORDS_TJVD = DialogMushaf.Mushaf.QW_WORDS_TJVD.key;
    static final int STOP = 2;
    static final String STRING_EMPTY = "";
    public static final String STRING_H_TAB = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
    public static final String STRING_TAB = "    ";
    public static final int WORDS_MUSHAF_AND_TRANS = 3;
    public static final int WORDS_MUSHAF_SIMPLE = 1;
    public static final int WORDS_MUSHAF_TAJVID = 2;
    static String vaiQURANdir;
    private boolean Podkrashivat_chitaemoe;
    final String QURAN_ZUBRI;
    final String RES_WORDS;
    final String UNDERSCORE;
    PlayerSyncUiFace adapter;
    private List<ArrayList<Counter_Obj>> allZakladkiPagesRepeat;
    private Thread audioThread;
    private int ayaTimeDuration;
    int btModeBackResID;
    private ImageView btMode_Cycle;
    private ImageView btMode_Sequence;
    private ImageView btMode_Toch;
    ImageView btPlayPause;
    ImageView btRange;
    ImageView btStop;
    String chtecKorana_adr;
    private boolean chtecaNeMenyali;
    String[] chteci_random;
    String[] chteci_values;
    private int colorArabic;
    private int counterQuantity;
    int[] counterValues;
    private Context ctx;
    Runnable currentWordPositionMP;
    DB_Local_Timings db;
    MyFileChecker fileChecker;
    Timer firsTimer;
    private ArrayList<Stars_Group> groupsList;
    private boolean iSledovatZaChtec;
    int ic_pause_res_id;
    int ic_play_res_id;
    private int indx_Cthec;
    int inxWord;
    private boolean isAddTab;
    private boolean isAndroidSelectChtec;
    private boolean isClickWord;
    private boolean isEveryWord;
    private boolean isOfflineDecode;
    private boolean isStarDynamChtech;
    private boolean isStopNextWordPotok;
    private boolean isStoppedCheckStatus;
    private boolean isZakladkiPlay;
    private SeekBar karetkaAya;
    private boolean karetkaIsVisible;
    int kolAyatov;
    String[] lastWords;
    LinearLayout loading_panel;
    Handler mHandler;
    int mPlayerMODE;
    private int mPlayerSTATE;
    Runnable mRunCheckStatus;
    String[] modeTitle;
    private Runnable move_SeekBarThread;
    ProgressBar myProgressBar;
    private int nextAya;
    private int numInListLAST;
    View.OnClickListener onPlayPauseClickListener;
    View.OnClickListener onRangeClickListener;
    View.OnClickListener onStopClickListener;
    View.OnClickListener oneMP_Mode_Change_ClickListener;
    private int pageZakladNum;
    private int playingNowPosInRun;
    private int posAya;
    private int posSura;
    private Runnable postSetGreyThread;
    private float prBufferEndPercent;
    private long prDurationSeconds;
    private boolean prIsEOF;
    private boolean prIsPlaying;
    private long prLastDurationSeconds;
    private boolean prLastPlaying;
    private long prLastPositionSeconds;
    private int prLastSecondaryProgress;
    private int prLastSeekProgress;
    private float prPositionPercent;
    private long prPositionSeconds;
    private float prSlowdownTempo;
    DownloadInetFile predvaritDownloadPotok;
    private Thread pwrPlayerThread;
    private ArrayList<Counter_Obj> quranCounterArray;
    private ArrayList<Counter_Obj> quranRecycleCounterArray;
    int rCycle;
    int rFull;
    int rMushaf;
    int rPanClose;
    int rPlayPause;
    int rQuantity;
    int rRange;
    int rRightPanel;
    int rSeek;
    int rSequence;
    int rSettings;
    int rStop;
    int rToch;
    Resources res;
    private String resNameRoot;
    private boolean restoredNow;
    SharedPreferences sPref;
    Spinner spinQuantity;
    AdapterView.OnItemSelectedListener spinQuantityListner;
    Set<String> stars_chteci;
    private Runnable start_SeekBarThread;
    private Map<String, Integer> timingMap;
    TextView tvStatus;
    String[] words;
    int wordsMushafVer;
    PlayerZubriPanelFace zzFace;

    private native void pwrPlayerCleanup();

    private native int pwrPlayerDurationMs();

    /* JADX INFO: Access modifiers changed from: private */
    public native boolean pwrPlayerIsPlaying();

    private native void pwrPlayerOnBackground();

    private native void pwrPlayerOnForeground();

    private native void pwrPlayerOpen(String str);

    private native void pwrPlayerOpenOffline(String str, float f);

    private native void pwrPlayerPause();

    private native void pwrPlayerPlayPause();

    private native int pwrPlayerPositionMs();

    private native float pwrPlayerPositionPercent();

    private native void pwrPlayerSeek(float f);

    private native void pwrPlayerSetPosition(double d, boolean z, boolean z2);

    private native void pwrPlayerSetTempFolder(String str);

    private native void pwrPlayerStartAudio(int i, int i2);

    /* JADX INFO: Access modifiers changed from: private */
    public native void pwrPlayerUpdateStatus();

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    public void playOneWord(int i, int i2, int i3) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PlayQuran_Zubri(AppCompatActivity appCompatActivity, PlayerSyncUiFace playerSyncUiFace, int i, ArrayList<Counter_Obj> arrayList) {
        this.isZakladkiPlay = false;
        this.posAya = -1;
        this.QURAN_ZUBRI = "pref_Quran_Zubri";
        this.counterQuantity = 99999;
        this.mPlayerSTATE = 2;
        this.mPlayerMODE = 0;
        this.mHandler = new Handler();
        this.prBufferEndPercent = 0.0f;
        this.prDurationSeconds = 0L;
        this.prLastDurationSeconds = 0L;
        this.prPositionSeconds = 0L;
        this.prLastPositionSeconds = -1L;
        this.prPositionPercent = 0.0f;
        this.prLastSeekProgress = -1;
        this.prLastSecondaryProgress = -1;
        this.prLastPlaying = false;
        this.prIsPlaying = false;
        this.prIsEOF = false;
        this.prSlowdownTempo = 1.0f;
        this.isStoppedCheckStatus = false;
        this.mRunCheckStatus = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.3
            @Override // java.lang.Runnable
            public void run() {
                while (!PlayQuran_Zubri.this.isStoppedCheckStatus) {
                    PlayQuran_Zubri.this.checkSPowered();
                }
            }
        };
        this.move_SeekBarThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.5
            @Override // java.lang.Runnable
            public void run() {
                if (PlayQuran_Zubri.this.pwrPlayerIsPlaying()) {
                    PlayQuran_Zubri.this.karetkaAya.setProgress(PlayQuran_Zubri.this.getCurrentPlayerPosition());
                    PlayQuran_Zubri.this.mHandler.postDelayed(this, 70L);
                }
            }
        };
        this.start_SeekBarThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.6
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.ayaTimeDuration = playQuran_Zubri.getDuration();
                PlayQuran_Zubri.this.karetkaAya.setMax(PlayQuran_Zubri.this.ayaTimeDuration);
            }
        };
        this.currentWordPositionMP = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.9
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.playingNowPosInRun = -1;
                if (PlayQuran_Zubri.this.mPlayerSTATE == 1) {
                    PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                    playQuran_Zubri.playingNowPosInRun = playQuran_Zubri.getCurrentPlayerPosition();
                    int wordTime = PlayQuran_Zubri.this.getWordTime();
                    if (wordTime == -1) {
                        return;
                    }
                    if (PlayQuran_Zubri.this.playingNowPosInRun > wordTime) {
                        ((Activity) PlayQuran_Zubri.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.9.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PlayQuran_Zubri.this.adapter.setWordIndx(PlayQuran_Zubri.this.posAya, PlayQuran_Zubri.this.inxWord);
                                PlayQuran_Zubri.this.changeWordColor(PlayQuran_Zubri.this.posAya - 1, PlayQuran_Zubri.this.inxWord);
                                PlayQuran_Zubri.this.inxWord++;
                            }
                        });
                    }
                    if (!PlayQuran_Zubri.this.isStopNextWordPotok) {
                        try {
                            TimeUnit.MILLISECONDS.sleep(33L);
                            if (PlayQuran_Zubri.this.isStopNextWordPotok) {
                                return;
                            }
                            PlayQuran_Zubri.this.audioThread = new Thread(PlayQuran_Zubri.this.currentWordPositionMP);
                            PlayQuran_Zubri.this.audioThread.start();
                            return;
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                            Log.d("thread", "ОШИБКА");
                            return;
                        }
                    }
                    Log.d("thread", "СТОП ПОТОК  isStopNextWordPotok");
                    return;
                }
                Log.d("thread", "СТОП ПОТОК mediaPlayer == null");
            }
        };
        this.UNDERSCORE = "_";
        this.RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
        this.postSetGreyThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.13
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.setGreyBackAllListItems();
                PlayQuran_Zubri.this.coloringListItem(r0.posAya - 1);
            }
        };
        this.onPlayPauseClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Log.d(DB_GBookmarks.LOG_TAG, "onClick posAya: " + PlayQuran_Zubri.this.posAya);
                int i2 = PlayQuran_Zubri.this.mPlayerSTATE;
                if (i2 == 1) {
                    PlayQuran_Zubri.this.mediaPlayer_Pause();
                    PlayQuran_Zubri.this.statePause();
                    return;
                }
                if (i2 != 2) {
                    if (i2 != 3) {
                        return;
                    }
                    if (!PlayQuran_Zubri.this.pwrPlayerIsPlaying()) {
                        PlayQuran_Zubri.this.mediaPlayer_Start();
                        PlayQuran_Zubri.this.seekBarStart();
                    }
                    PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                    playQuran_Zubri.scrolLV(playQuran_Zubri.posAya - 1);
                    PlayQuran_Zubri.this.statePlay();
                    PlayQuran_Zubri.this.setPanelNormal();
                    return;
                }
                PlayQuran_Zubri.this.posAya = 1;
                if (PlayQuran_Zubri.this.mPlayerMODE != 2) {
                    int findNextCounter = PlayQuran_Zubri.this.findNextCounter(1);
                    if (findNextCounter != -1) {
                        PlayQuran_Zubri.this.setGreyBackAllListItems();
                        PlayQuran_Zubri.this.posAya = findNextCounter;
                        Log.d(DB_GBookmarks.LOG_TAG, "first Bottom  Play posAya: " + PlayQuran_Zubri.this.posAya);
                        PlayQuran_Zubri playQuran_Zubri2 = PlayQuran_Zubri.this;
                        playQuran_Zubri2.playLOGIC(playQuran_Zubri2.posAya);
                        PlayQuran_Zubri.this.setPanelNormal();
                        return;
                    }
                    PlayQuran_Zubri.this.stateStop();
                    new VaiToast(PlayQuran_Zubri.this.ctx, "Ничего не выбрано", 17, 0);
                    return;
                }
                new VaiToast(PlayQuran_Zubri.this.ctx, "Нажмите на Аят", 17, 0);
            }
        };
        this.onStopClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.setStopPlayer();
            }
        };
        this.onRangeClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.24
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.showSelectRange();
            }
        };
        this.ic_play_res_id = R.drawable.ic_mp_play2_white_24dp;
        this.ic_pause_res_id = R.drawable.ic_mp_pause2_white_24dp;
        this.btModeBackResID = R.drawable.mp_zubri_mode_back;
        this.oneMP_Mode_Change_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.29
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                switch (view.getId()) {
                    case R.id.mp_mode_cycle /* 2131296728 */:
                    case R.id.mp_mode_cycleSEC /* 2131296729 */:
                        PlayQuran_Zubri.this.stopAction();
                        PlayQuran_Zubri.this.setZubriModeCycle();
                        PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                        playQuran_Zubri.showToast(playQuran_Zubri.modeTitle[1]);
                        break;
                    case R.id.mp_mode_sequence /* 2131296730 */:
                    case R.id.mp_mode_sequenceSEC /* 2131296731 */:
                        PlayQuran_Zubri.this.setZubriModeSequence();
                        PlayQuran_Zubri playQuran_Zubri2 = PlayQuran_Zubri.this;
                        playQuran_Zubri2.showToast(playQuran_Zubri2.modeTitle[0]);
                        break;
                    case R.id.mp_mode_toch /* 2131296732 */:
                    case R.id.mp_mode_tochSEC /* 2131296733 */:
                        PlayQuran_Zubri.this.setZubriModeToch();
                        PlayQuran_Zubri playQuran_Zubri3 = PlayQuran_Zubri.this;
                        playQuran_Zubri3.showToast(playQuran_Zubri3.modeTitle[2]);
                        break;
                }
            }
        };
        this.counterValues = new int[]{1, 3, 5, 10, 25, 99999};
        this.spinQuantityListner = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.31
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                Log.d(DB_GBookmarks.LOG_TAG, " spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner  ");
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.counterQuantity = playQuran_Zubri.counterValues[i2];
                if ((PlayQuran_Zubri.this.mPlayerMODE == 1) && (i2 == 5)) {
                    new VaiToast(PlayQuran_Zubri.this.ctx, "Режим повторения - без \"Бесконечности\"", 17, 0);
                    PlayQuran_Zubri.this.spinQuantity.setSelection(4);
                }
            }
        };
        this.isZakladkiPlay = false;
        this.ctx = appCompatActivity;
        this.res = this.ctx.getResources();
        this.zzFace = (PlayerZubriPanelFace) appCompatActivity;
        this.allZakladkiPagesRepeat = new ArrayList();
        this.allZakladkiPagesRepeat.add(arrayList);
        this.quranCounterArray = arrayList;
        cloneCounterList();
        obnulitVseRecycleCounterArray();
        this.adapter = playerSyncUiFace;
        vaiQURANdir = VaiFolder.getPath_vaiQuran(this.ctx);
        this.fileChecker = new MyFileChecker(this.ctx);
        this.kolAyatov = arrayList.size();
        this.chteci_random = this.ctx.getResources().getStringArray(R.array.chteci_random_read);
        this.chteci_values = this.ctx.getResources().getStringArray(R.array.chteci_value);
        this.modeTitle = this.ctx.getResources().getStringArray(R.array.zubri_mode_title);
        this.posSura = i;
        this.sPref = this.ctx.getSharedPreferences("pref_Quran_Zubri", 0);
        firstPrefLoad();
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuranZubriFromSD Создан");
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PlayQuran_Zubri(AppCompatActivity appCompatActivity, PlayerSyncUiFace playerSyncUiFace, ArrayList<Stars_Group> arrayList, int i, List<ArrayList<Counter_Obj>> list) {
        this.isZakladkiPlay = false;
        this.posAya = -1;
        this.QURAN_ZUBRI = "pref_Quran_Zubri";
        this.counterQuantity = 99999;
        this.mPlayerSTATE = 2;
        this.mPlayerMODE = 0;
        this.mHandler = new Handler();
        this.prBufferEndPercent = 0.0f;
        this.prDurationSeconds = 0L;
        this.prLastDurationSeconds = 0L;
        this.prPositionSeconds = 0L;
        this.prLastPositionSeconds = -1L;
        this.prPositionPercent = 0.0f;
        this.prLastSeekProgress = -1;
        this.prLastSecondaryProgress = -1;
        this.prLastPlaying = false;
        this.prIsPlaying = false;
        this.prIsEOF = false;
        this.prSlowdownTempo = 1.0f;
        this.isStoppedCheckStatus = false;
        this.mRunCheckStatus = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.3
            @Override // java.lang.Runnable
            public void run() {
                while (!PlayQuran_Zubri.this.isStoppedCheckStatus) {
                    PlayQuran_Zubri.this.checkSPowered();
                }
            }
        };
        this.move_SeekBarThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.5
            @Override // java.lang.Runnable
            public void run() {
                if (PlayQuran_Zubri.this.pwrPlayerIsPlaying()) {
                    PlayQuran_Zubri.this.karetkaAya.setProgress(PlayQuran_Zubri.this.getCurrentPlayerPosition());
                    PlayQuran_Zubri.this.mHandler.postDelayed(this, 70L);
                }
            }
        };
        this.start_SeekBarThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.6
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.ayaTimeDuration = playQuran_Zubri.getDuration();
                PlayQuran_Zubri.this.karetkaAya.setMax(PlayQuran_Zubri.this.ayaTimeDuration);
            }
        };
        this.currentWordPositionMP = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.9
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.playingNowPosInRun = -1;
                if (PlayQuran_Zubri.this.mPlayerSTATE == 1) {
                    PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                    playQuran_Zubri.playingNowPosInRun = playQuran_Zubri.getCurrentPlayerPosition();
                    int wordTime = PlayQuran_Zubri.this.getWordTime();
                    if (wordTime == -1) {
                        return;
                    }
                    if (PlayQuran_Zubri.this.playingNowPosInRun > wordTime) {
                        ((Activity) PlayQuran_Zubri.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.9.1
                            @Override // java.lang.Runnable
                            public void run() {
                                PlayQuran_Zubri.this.adapter.setWordIndx(PlayQuran_Zubri.this.posAya, PlayQuran_Zubri.this.inxWord);
                                PlayQuran_Zubri.this.changeWordColor(PlayQuran_Zubri.this.posAya - 1, PlayQuran_Zubri.this.inxWord);
                                PlayQuran_Zubri.this.inxWord++;
                            }
                        });
                    }
                    if (!PlayQuran_Zubri.this.isStopNextWordPotok) {
                        try {
                            TimeUnit.MILLISECONDS.sleep(33L);
                            if (PlayQuran_Zubri.this.isStopNextWordPotok) {
                                return;
                            }
                            PlayQuran_Zubri.this.audioThread = new Thread(PlayQuran_Zubri.this.currentWordPositionMP);
                            PlayQuran_Zubri.this.audioThread.start();
                            return;
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                            Log.d("thread", "ОШИБКА");
                            return;
                        }
                    }
                    Log.d("thread", "СТОП ПОТОК  isStopNextWordPotok");
                    return;
                }
                Log.d("thread", "СТОП ПОТОК mediaPlayer == null");
            }
        };
        this.UNDERSCORE = "_";
        this.RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
        this.postSetGreyThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.13
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.setGreyBackAllListItems();
                PlayQuran_Zubri.this.coloringListItem(r0.posAya - 1);
            }
        };
        this.onPlayPauseClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Log.d(DB_GBookmarks.LOG_TAG, "onClick posAya: " + PlayQuran_Zubri.this.posAya);
                int i2 = PlayQuran_Zubri.this.mPlayerSTATE;
                if (i2 == 1) {
                    PlayQuran_Zubri.this.mediaPlayer_Pause();
                    PlayQuran_Zubri.this.statePause();
                    return;
                }
                if (i2 != 2) {
                    if (i2 != 3) {
                        return;
                    }
                    if (!PlayQuran_Zubri.this.pwrPlayerIsPlaying()) {
                        PlayQuran_Zubri.this.mediaPlayer_Start();
                        PlayQuran_Zubri.this.seekBarStart();
                    }
                    PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                    playQuran_Zubri.scrolLV(playQuran_Zubri.posAya - 1);
                    PlayQuran_Zubri.this.statePlay();
                    PlayQuran_Zubri.this.setPanelNormal();
                    return;
                }
                PlayQuran_Zubri.this.posAya = 1;
                if (PlayQuran_Zubri.this.mPlayerMODE != 2) {
                    int findNextCounter = PlayQuran_Zubri.this.findNextCounter(1);
                    if (findNextCounter != -1) {
                        PlayQuran_Zubri.this.setGreyBackAllListItems();
                        PlayQuran_Zubri.this.posAya = findNextCounter;
                        Log.d(DB_GBookmarks.LOG_TAG, "first Bottom  Play posAya: " + PlayQuran_Zubri.this.posAya);
                        PlayQuran_Zubri playQuran_Zubri2 = PlayQuran_Zubri.this;
                        playQuran_Zubri2.playLOGIC(playQuran_Zubri2.posAya);
                        PlayQuran_Zubri.this.setPanelNormal();
                        return;
                    }
                    PlayQuran_Zubri.this.stateStop();
                    new VaiToast(PlayQuran_Zubri.this.ctx, "Ничего не выбрано", 17, 0);
                    return;
                }
                new VaiToast(PlayQuran_Zubri.this.ctx, "Нажмите на Аят", 17, 0);
            }
        };
        this.onStopClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.setStopPlayer();
            }
        };
        this.onRangeClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.24
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.showSelectRange();
            }
        };
        this.ic_play_res_id = R.drawable.ic_mp_play2_white_24dp;
        this.ic_pause_res_id = R.drawable.ic_mp_pause2_white_24dp;
        this.btModeBackResID = R.drawable.mp_zubri_mode_back;
        this.oneMP_Mode_Change_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.29
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                switch (view.getId()) {
                    case R.id.mp_mode_cycle /* 2131296728 */:
                    case R.id.mp_mode_cycleSEC /* 2131296729 */:
                        PlayQuran_Zubri.this.stopAction();
                        PlayQuran_Zubri.this.setZubriModeCycle();
                        PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                        playQuran_Zubri.showToast(playQuran_Zubri.modeTitle[1]);
                        break;
                    case R.id.mp_mode_sequence /* 2131296730 */:
                    case R.id.mp_mode_sequenceSEC /* 2131296731 */:
                        PlayQuran_Zubri.this.setZubriModeSequence();
                        PlayQuran_Zubri playQuran_Zubri2 = PlayQuran_Zubri.this;
                        playQuran_Zubri2.showToast(playQuran_Zubri2.modeTitle[0]);
                        break;
                    case R.id.mp_mode_toch /* 2131296732 */:
                    case R.id.mp_mode_tochSEC /* 2131296733 */:
                        PlayQuran_Zubri.this.setZubriModeToch();
                        PlayQuran_Zubri playQuran_Zubri3 = PlayQuran_Zubri.this;
                        playQuran_Zubri3.showToast(playQuran_Zubri3.modeTitle[2]);
                        break;
                }
            }
        };
        this.counterValues = new int[]{1, 3, 5, 10, 25, 99999};
        this.spinQuantityListner = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.31
            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onNothingSelected(AdapterView<?> adapterView) {
            }

            @Override // android.widget.AdapterView.OnItemSelectedListener
            public void onItemSelected(AdapterView<?> adapterView, View view, int i2, long j) {
                Log.d(DB_GBookmarks.LOG_TAG, " spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner spinQuantityListner  ");
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.counterQuantity = playQuran_Zubri.counterValues[i2];
                if ((PlayQuran_Zubri.this.mPlayerMODE == 1) && (i2 == 5)) {
                    new VaiToast(PlayQuran_Zubri.this.ctx, "Режим повторения - без \"Бесконечности\"", 17, 0);
                    PlayQuran_Zubri.this.spinQuantity.setSelection(4);
                }
            }
        };
        this.isZakladkiPlay = true;
        this.allZakladkiPagesRepeat = list;
        this.zzFace = (PlayerZubriPanelFace) appCompatActivity;
        this.adapter = playerSyncUiFace;
        this.quranCounterArray = this.allZakladkiPagesRepeat.get(i);
        cloneCounterList();
        obnulitVseRecycleCounterArray();
        this.groupsList = arrayList;
        this.pageZakladNum = i;
        this.ctx = appCompatActivity;
        vaiQURANdir = VaiFolder.getPath_vaiQuran(this.ctx);
        this.fileChecker = new MyFileChecker(this.ctx);
        this.kolAyatov = arrayList.get(i).getSpisokChildov().size();
        this.chteci_random = this.ctx.getResources().getStringArray(R.array.chteci_random_read);
        this.chteci_values = this.ctx.getResources().getStringArray(R.array.chteci_value);
        this.modeTitle = this.ctx.getResources().getStringArray(R.array.zubri_mode_title);
        this.sPref = this.ctx.getSharedPreferences(Quran_Groups_Content_Activity.QURAN_GROUPS, 0);
        firstPrefLoad();
    }

    private void firstPrefLoad() {
        sPrefLoad();
        initPlayerPanel();
        setZubriModeSequence();
        killMainServicePlayer();
        alterNativePlayerInit();
    }

    private void cloneCounterList() {
        this.quranRecycleCounterArray = new ArrayList<>();
        Iterator<Counter_Obj> it = this.quranCounterArray.iterator();
        while (it.hasNext()) {
            Counter_Obj next = it.next();
            Counter_Obj counter_Obj = new Counter_Obj();
            counter_Obj.setCounter(next.getCounter());
            this.quranRecycleCounterArray.add(counter_Obj);
        }
    }

    private void restoreCounterList() {
        this.quranCounterArray = new ArrayList<>();
        Iterator<Counter_Obj> it = this.quranRecycleCounterArray.iterator();
        while (it.hasNext()) {
            Counter_Obj next = it.next();
            Counter_Obj counter_Obj = new Counter_Obj();
            counter_Obj.setCounter(next.getCounter());
            this.quranCounterArray.add(counter_Obj);
        }
        this.allZakladkiPagesRepeat.remove(this.pageZakladNum);
        this.allZakladkiPagesRepeat.add(this.pageZakladNum, this.quranCounterArray);
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.1
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.adapter.restoreCounter(PlayQuran_Zubri.this.allZakladkiPagesRepeat);
            }
        });
    }

    private void killMainServicePlayer() {
        if (((MyApp) this.ctx.getApplicationContext()).playerSD_Quran != null) {
            Log.d(DB_GBookmarks.LOG_TAG, "MAIN playerSD_Quran!=null");
            ((MyApp) this.ctx.getApplicationContext()).playerSD_Quran.killPlayer();
        }
    }

    public void setNewCounterList(ArrayList<Counter_Obj> arrayList) {
        this.posAya = 1;
        this.quranCounterArray = arrayList;
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setNewGroupsZakladki(ArrayList<Stars_Group> arrayList, List<ArrayList<Counter_Obj>> list) {
        this.posAya--;
        this.groupsList = arrayList;
        this.allZakladkiPagesRepeat = list;
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setPagerPos(int i) {
        this.pageZakladNum = i;
        this.kolAyatov = this.groupsList.get(i).getSpisokChildov().size();
        if (this.isZakladkiPlay) {
            this.posAya = 1;
            this.quranCounterArray = this.allZakladkiPagesRepeat.get(i);
        }
    }

    private void alterNativePlayerInit() {
        String str;
        String str2 = null;
        if (Build.VERSION.SDK_INT >= 17) {
            AudioManager audioManager = (AudioManager) this.ctx.getSystemService("audio");
            str2 = audioManager.getProperty("android.media.property.OUTPUT_SAMPLE_RATE");
            str = audioManager.getProperty("android.media.property.OUTPUT_FRAMES_PER_BUFFER");
        } else {
            str = null;
        }
        if (str2 == null) {
            str2 = "44100";
        }
        if (str == null) {
            str = "512";
        }
        System.loadLibrary("Player");
        pwrPlayerStartAudio(Integer.parseInt(str2), Integer.parseInt(str));
        Runnable runnable = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.2
            @Override // java.lang.Runnable
            public void run() {
                try {
                    TimeUnit.MILLISECONDS.sleep(2000L);
                    PlayQuran_Zubri.this.pwrPlayerUpdateStatus();
                    TimeUnit.MILLISECONDS.sleep(200L);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.pwrPlayerThread = new Thread(playQuran_Zubri.mRunCheckStatus);
                PlayQuran_Zubri.this.pwrPlayerThread.start();
            }
        };
        DialogSoundPWRFX.getPWR_Pref(this.sPref);
        this.pwrPlayerThread = new Thread(runnable);
        this.pwrPlayerThread.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkSPowered() {
        pwrPlayerUpdateStatus();
        completion();
        try {
            TimeUnit.MILLISECONDS.sleep(50L);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    private int[] getOneZakladkaNums(int i) {
        List<Stars_Child> spisokChildov = this.groupsList.get(this.pageZakladNum).getSpisokChildov();
        int i2 = i - 1;
        if (spisokChildov.size() <= i2) {
            return new int[]{-1, -1};
        }
        Stars_Child stars_Child = spisokChildov.get(i2);
        this.posSura = stars_Child.getSuraNum();
        return new int[]{stars_Child.getSuraNum(), stars_Child.getAyaNum()};
    }

    private void completion() {
        if (this.prIsEOF && this.mPlayerSTATE == 1 && !this.prIsPlaying) {
            Log.d(DB_GBookmarks.LOG_TAG, "► ♪ ♫ completion prIsEOF");
            this.mPlayerSTATE = 2;
            seekBarReset();
            odinaRazProzvushal(this.posAya - 1);
            if (this.chtecaNeMenyali) {
                if (this.predvaritDownloadPotok == null) {
                    logicNextPlay();
                }
            } else {
                logicNextPlay();
                this.chtecaNeMenyali = true;
            }
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void listItemClicked(int i, int i2) {
        this.posSura = i;
        Log.d(DB_GBookmarks.LOG_TAG, "listItemClicked: " + i2);
        if (this.mPlayerMODE != 2) {
            uvelichitCounter(i2);
            if (this.mPlayerMODE == 1) {
                uvelichitRecycleCounter(i2);
            }
        }
        if (this.mPlayerMODE == 2) {
            this.posAya = i2 + 1;
            if (this.numInListLAST != i2) {
                obnulitVseCounterArray();
                refreshAllCountersUI();
                stopAction();
                uvelichitCounter(i2);
                playAYA(i, this.posAya);
                setPanelNormal();
            } else if (this.mPlayerSTATE != 2) {
                if (pwrPlayerIsPlaying()) {
                    mediaPlayer_Pause();
                    statePause();
                } else if (!pwrPlayerIsPlaying()) {
                    mediaPlayer_Start();
                    statePlay();
                    seekBarStart();
                }
            } else {
                setGreyBackAllListItems();
                uvelichitCounter(i2);
                playAYA(i, this.posAya);
                setPanelNormal();
            }
            this.numInListLAST = i2;
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void listItemLongClicked(int i, int i2) {
        this.quranCounterArray.get(i2).setCounter(0);
        if (this.mPlayerMODE == 1) {
            this.quranRecycleCounterArray.get(i2).setCounter(0);
        }
        changeVisualCounter(i2);
        if (findNextCounter(1) == -1) {
            Log.d(DB_GBookmarks.LOG_TAG, "---findNextCounter: ");
            stopAction();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPanelFull() {
        if (this.karetkaIsVisible) {
            this.karetkaAya.setVisibility(4);
        }
        this.zzFace.setPanelFull();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPanelNormal() {
        if (this.karetkaIsVisible) {
            this.karetkaAya.setVisibility(0);
        }
        this.zzFace.setPanelNormal();
        this.zzFace.hideCustAppBar();
    }

    private void setPanelHidden() {
        this.zzFace.setPanelHidden();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showSelectRange() {
        this.zzFace.showDialogRange();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setRange(int i, int i2, int i3) {
        this.posSura = i;
        stopAction();
        obnulitVseCounterArray();
        if (this.quranCounterArray.size() < i3) {
            i3 = this.quranCounterArray.size();
            ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.4
                @Override // java.lang.Runnable
                public void run() {
                    new VaiToast(PlayQuran_Zubri.this.ctx, "В этом списке " + PlayQuran_Zubri.this.quranCounterArray.size() + " Аята", 17, 0);
                }
            });
        }
        while (i2 <= i3) {
            this.quranCounterArray.get(i2 - 1).setCounter(this.counterQuantity);
            i2++;
        }
        cloneCounterList();
        refreshAllCountersUI();
    }

    private boolean downloadAnd_PlayAYA(int i, int i2) {
        DownloadInetFile downloadInetFile;
        boolean z;
        if (fileExist(i, i2)) {
            downloadInetFile = null;
            z = false;
        } else {
            setGreyBackAllListItems();
            downloadInetFile = AyaDownloading(i, i2);
            z = true;
        }
        killTimer();
        return downloadInetFile != null || z;
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
        if (pwrPlayerIsPlaying()) {
            this.mHandler.removeCallbacks(this.move_SeekBarThread);
        }
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
        this.isStopNextWordPotok = true;
        if ((this.mPlayerSTATE == 3) || (this.mPlayerSTATE == 1)) {
            pwrPlayerSetPosition(seekBar.getProgress(), false, false);
            if (this.mPlayerSTATE == 3) {
                mediaPlayer_Start();
            } else {
                everywordTreah_Start();
            }
            this.mHandler.postDelayed(this.move_SeekBarThread, 100L);
            statePlay();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getCurrentPlayerPosition() {
        return pwrPlayerPositionMs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getDuration() {
        return pwrPlayerDurationMs();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void seekBarStart() {
        if (this.karetkaIsVisible) {
            this.mHandler.postDelayed(this.start_SeekBarThread, 200L);
            this.mHandler.postDelayed(this.move_SeekBarThread, 300L);
        }
    }

    private void seekBarReset() {
        if (this.karetkaIsVisible) {
            ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.7
                @Override // java.lang.Runnable
                public void run() {
                    PlayQuran_Zubri.this.mHandler.removeCallbacks(PlayQuran_Zubri.this.move_SeekBarThread);
                    PlayQuran_Zubri.this.karetkaAya.setProgress(0);
                }
            });
        }
    }

    protected void playAYA(int i, int i2) {
        this.mPlayerSTATE = 4;
        playAYA_superPWR(i, i2);
    }

    protected void playAYA_superPWR(int i, final int i2) {
        int size;
        this.posAya = i2;
        if (this.isZakladkiPlay) {
            int[] oneZakladkaNums = getOneZakladkaNums(this.posAya);
            int i3 = oneZakladkaNums[0];
            i2 = oneZakladkaNums[1];
            i = i3;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "playAYA - " + ayaMakeUri(i, i2));
        if (downloadAnd_PlayAYA(i, i2)) {
            return;
        }
        if (this.isOfflineDecode) {
            DialogSoundPWRFX.pwrPlayerSetTempo(1.0f);
            pwrPlayerOpenOffline(ayaMakeUri(i, i2).getPath(), this.prSlowdownTempo);
        } else {
            pwrPlayerOpen(ayaMakeUri(i, i2).getPath());
            DialogSoundPWRFX.pwrPlayerSetTempo(this.prSlowdownTempo);
        }
        pwrPlayerPlayPause();
        this.isStopNextWordPotok = true;
        this.mPlayerSTATE = 1;
        if (this.isZakladkiPlay) {
            seekBarStart();
            statePlay();
        }
        Log.d(DB_GBookmarks.LOG_TAG, isWordsChtec(this.indx_Cthec) + " <<<<<<<<<<<<<<<<<<< Индекс чтеца " + this.indx_Cthec);
        if (this.isStarDynamChtech && isWordsChtec(this.indx_Cthec)) {
            Log.d(DB_GBookmarks.LOG_TAG, " <<<<<<<<<<<<<<<<<<< Обновляем базу тайминга слов");
            getWordsTimesOneSuraFromDB();
        }
        startThreadEverywordEnd();
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.8
            @Override // java.lang.Runnable
            public void run() {
                Log.d(DB_GBookmarks.LOG_TAG, "1111 PLAY Длинна  - " + PlayQuran_Zubri.this.getDuration() + " dur field " + PlayQuran_Zubri.this.prDurationSeconds);
                PlayQuran_Zubri.this.seekBarStart();
                PlayQuran_Zubri.this.adapter.setPlayingAyaNow(i2);
                PlayQuran_Zubri.this.coloringListItem(i2 + (-1));
                PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                playQuran_Zubri.lastWords = playQuran_Zubri.words;
                PlayQuran_Zubri.this.statePlay();
                if (PlayQuran_Zubri.this.iSledovatZaChtec) {
                    PlayQuran_Zubri.this.scrolLV(r0.posAya - 1);
                }
            }
        });
        if (this.isAndroidSelectChtec) {
            this.isEveryWord = false;
            int nextInt = new Random().nextInt(this.chteci_random.length);
            this.chtecKorana_adr = this.chteci_random[nextInt];
            Log.d(DB_GBookmarks.LOG_TAG, nextInt + "???Random " + this.chtecKorana_adr);
        }
        if (this.isStarDynamChtech && (size = this.stars_chteci.size()) > 1) {
            int nextInt2 = new Random().nextInt(size);
            this.indx_Cthec = Integer.valueOf(((String[]) this.stars_chteci.toArray(new String[size]))[nextInt2]).intValue();
            this.chtecKorana_adr = this.chteci_values[this.indx_Cthec];
            Log.d(DB_GBookmarks.LOG_TAG, nextInt2 + "??? isStarDynamChtech " + this.chtecKorana_adr);
        }
        this.predvaritDownloadPotok = null;
        this.nextAya = findNextCounter(this.posAya + 1);
        Log.d(DB_GBookmarks.LOG_TAG, this.posAya + " ---DO nextAya--- = " + this.nextAya);
        if (this.isZakladkiPlay) {
            if ((this.nextAya <= this.kolAyatov) & (this.nextAya > 0)) {
                int[] oneZakladkaNums2 = getOneZakladkaNums(this.nextAya);
                int i4 = oneZakladkaNums2[0];
                this.nextAya = oneZakladkaNums2[1];
                i = i4;
            } else {
                this.nextAya = -1;
            }
        }
        Log.d(DB_GBookmarks.LOG_TAG, i2 + " ---POSLE nextAya--- = " + this.nextAya);
        if ((!(this.nextAya <= this.kolAyatov) || !(this.nextAya > 0)) || fileExist(i, this.nextAya)) {
            return;
        }
        this.predvaritDownloadPotok = AyaDownloading(i, this.nextAya);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mediaPlayer_Start() {
        Log.d("thread", "mediaPlayer_Start");
        Thread thread = this.audioThread;
        if (thread != null) {
            thread.interrupt();
        }
        playerStart();
        startThreadEverywordEnd();
    }

    private void everywordTreah_Start() {
        Log.d("thread", "mediaPlayer_Start");
        Thread thread = this.audioThread;
        if (thread != null) {
            thread.interrupt();
        }
        startThreadEverywordEnd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mediaPlayer_Pause() {
        this.isStopNextWordPotok = true;
        playerPause();
    }

    private void playerStart() {
        pwrPlayerPlayPause();
    }

    private void playerPause() {
        pwrPlayerPlayPause();
    }

    private boolean isWordsChtec(int i) {
        for (int i2 : AudioDlg_Activity.CHTECI_WORDS_INDX) {
            if (i2 == i) {
                return true;
            }
        }
        return false;
    }

    private void startThreadEverywordEnd() {
        Log.d("thread", "startThreadEverywordEnd");
        if (this.isEveryWord && isWordsChtec(this.indx_Cthec)) {
            this.audioThread = new Thread(this.currentWordPositionMP);
            this.isStopNextWordPotok = false;
            this.words = getWords(this.posAya);
            this.inxWord = 0;
            this.audioThread.start();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeWordColor(int i, int i2) {
        int i3 = this.wordsMushafVer;
        this.adapter.changeWordColor(i, i2, (i3 == 1 || i3 == 2) ? collectAyaSpaned(this.words, this.posAya, i2) : null);
    }

    public SpannableStringBuilder collectAyaSpaned(String[] strArr, int i, int i2) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        for (int i3 = 0; i3 < strArr.length; i3++) {
            int i4 = this.wordsMushafVer;
            SpannableString spannableString = (i4 == 2 || i4 == 1) ? new SpannableString(Html.fromHtml(strArr[i3])) : null;
            if (i3 == i2) {
                spannableString.setSpan(new ForegroundColorSpan(-16776961), 0, spannableString.length(), 33);
            } else {
                spannableString.setSpan(new VaiSpan(i, i3, this.colorArabic, false), 0, spannableString.length(), 16711680);
            }
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) "    ");
        }
        return spannableStringBuilder;
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public boolean isPlayingNow() {
        return this.prIsPlaying;
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setNewValueTempo(float f) {
        this.prSlowdownTempo = f;
    }

    private class VaiSpan extends ClickableSpan {
        final int color;
        boolean isNowRead;
        final int nAya;
        final int nWord;

        public VaiSpan(int i, int i2, int i3, boolean z) {
            this.isNowRead = false;
            this.nAya = i;
            this.nWord = i2;
            this.color = i3;
            this.isNowRead = z;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            Log.d(DB_GBookmarks.LOG_TAG, "PlayQuran_Zubri word click " + PlayQuran_Zubri.this.RES_WORDS + this.nAya + "_" + this.nWord);
            PlayQuran_Zubri.this.startWordAct(this.nAya, this.nWord);
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setUnderlineText(false);
            if (this.isNowRead) {
                if (PlayQuran_Zubri.this.wordsMushafVer != 2) {
                    textPaint.setColor(this.color);
                    return;
                } else {
                    textPaint.bgColor = 1625807554;
                    return;
                }
            }
            textPaint.setColor(this.color);
        }
    }

    void startWordAct(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(this.ctx, ShowOtherWords.class);
        intent.putExtra(N_SURA, this.posSura);
        intent.putExtra(N_AYA, i);
        intent.putExtra(N_SLOVO, i2);
        this.ctx.startActivity(intent);
    }

    private String[] getWords(int i) {
        return this.res.getStringArray(this.res.getIdentifier(this.resNameRoot + this.posSura + "_" + i, "array", "ing.galgaev.quran"));
    }

    private void getWordsTimesOneSuraFromDB() {
        this.db = new DB_Local_Timings(this.ctx);
        this.db.checkAndOpen();
        try {
            this.timingMap = this.db.getTimingArray(this.posSura, this.indx_Cthec);
        } catch (IllegalStateException e) {
            Log.d(DB_GBookmarks.LOG_TAG, "База " + e.getMessage());
        }
    }

    public int getWordTime() {
        if (this.words.length == this.inxWord) {
            this.isStopNextWordPotok = true;
            this.inxWord = 0;
            return -1;
        }
        try {
            return this.timingMap.get(this.posSura + "_" + this.posAya + "_" + (this.inxWord + 1)).intValue();
        } catch (NullPointerException unused) {
            return -1;
        }
    }

    private boolean fileExist(int i, int i2) {
        File file = new File(vaiQURANdir + make_adress(i, i2));
        if (!file.exists()) {
            this.fileChecker.deleteDatafromPref_FileRecovered(vaiQURANdir + make_adress(i, i2));
            Log.d(DB_GBookmarks.LOG_TAG, "НЕТУ файла" + file);
            return false;
        }
        if (!fileSizeFull(file, i, i2)) {
            Log.d(DB_GBookmarks.LOG_TAG, "РАЗМЕР неправильный файла");
            return false;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean fileSizeFull(File file, int i, int i2) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_adress(i, i2)) <= -1) {
            return true;
        }
        Log.d(DB_GBookmarks.LOG_TAG, make_adress(i, i2) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
        return false;
    }

    private DownloadInetFile AyaDownloading(int i, final int i2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            String str = Quran_Audio_Service.URL_EVERYAYA_INK + make_adress(i, i2);
            Log.d(DB_GBookmarks.LOG_TAG, "Запускаю AsyncTask для скачивания " + str);
            chtecKorana_DIR();
            DownloadInetFile downloadInetFile = new DownloadInetFile(this.ctx, vaiQURANdir + make_adress(i, i2), false);
            downloadInetFile.setDownloadListner(this);
            downloadInetFile.execute(str);
            return downloadInetFile;
        }
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.10
            @Override // java.lang.Runnable
            public void run() {
                new VaiToast(PlayQuran_Zubri.this.ctx, "Аят " + i2 + " (чтец ... ) нет на SD\nи нет Интернета (скачать)", 17, 0);
                PlayQuran_Zubri.this.stateStop();
            }
        });
        return null;
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onDowloadComplite(Integer num) {
        this.loading_panel.setVisibility(8);
        this.predvaritDownloadPotok = null;
        if ((num.intValue() == 200) | (num.intValue() == 206)) {
            if (this.mPlayerSTATE != 1) {
                Log.d(DB_GBookmarks.LOG_TAG, "Запустить скаченный файл: сура " + this.posSura + " аят " + this.posAya);
                if (this.mPlayerMODE == 0) {
                    playAYA(this.posSura, this.posAya);
                    return;
                } else {
                    playAYA(this.posSura, this.posAya);
                    return;
                }
            }
            return;
        }
        if (num.intValue() == 404) {
            showToast("Такого Аята(данного чтеца) нет на сервере");
            return;
        }
        if (((num.intValue() != 404) & (num.intValue() != 200)) && (num.intValue() != 206)) {
            showToast("Ошибка соединения - " + num);
        }
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onProgress(Long... lArr) {
        this.myProgressBar.setProgress((int) lArr[0].longValue());
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onStart() {
        loadingPanelInit("Загружаю Аудио");
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onCancelled() {
        this.loading_panel.setVisibility(8);
    }

    void loadingPanelInit(final String str) {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.11
            @Override // java.lang.Runnable
            public void run() {
                if (PlayQuran_Zubri.this.loading_panel == null) {
                    PlayQuran_Zubri playQuran_Zubri = PlayQuran_Zubri.this;
                    playQuran_Zubri.loading_panel = (LinearLayout) ((Activity) playQuran_Zubri.ctx).findViewById(R.id.linLay_loading_panel);
                    PlayQuran_Zubri playQuran_Zubri2 = PlayQuran_Zubri.this;
                    playQuran_Zubri2.myProgressBar = (ProgressBar) ((Activity) playQuran_Zubri2.ctx).findViewById(R.id.progressBarLoading);
                    PlayQuran_Zubri playQuran_Zubri3 = PlayQuran_Zubri.this;
                    playQuran_Zubri3.tvStatus = (TextView) ((Activity) playQuran_Zubri3.ctx).findViewById(R.id.tv_statusLoading);
                }
                PlayQuran_Zubri.this.loading_panel.setVisibility(0);
                PlayQuran_Zubri.this.tvStatus.setText(str);
                PlayQuran_Zubri.this.myProgressBar.setProgress(0);
            }
        });
    }

    private void logicNextPlay() {
        if (this.mPlayerMODE == 0) {
            this.posAya++;
        }
        playLOGIC(this.posAya);
        Log.d(DB_GBookmarks.LOG_TAG, "logicNextPlay posAya: " + this.posAya);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playLOGIC(int i) {
        int i2;
        int i3 = i - 1;
        Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC index " + i3);
        int i4 = 0;
        if (i3 < this.kolAyatov) {
            i2 = this.quranCounterArray.get(i3).getCounter();
        } else {
            i3 = 0;
            i2 = 0;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC index Повторения " + i2);
        if (i2 > 0) {
            playAYA(this.posSura, i);
            return;
        }
        int i5 = this.mPlayerMODE;
        if (i5 == 2) {
            stateStop();
            return;
        }
        if (i5 != 2) {
            while (i3 < this.kolAyatov) {
                i4++;
                if (this.quranCounterArray.get(i3).getCounter() > 0) {
                    playAYA(this.posSura, i3 + 1);
                    return;
                }
                int i6 = this.kolAyatov;
                if (i4 == i6) {
                    Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC прошел всё - Стоп цикл");
                    if (this.mPlayerMODE == 1) {
                        restoreCounterList();
                        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.12
                            @Override // java.lang.Runnable
                            public void run() {
                                PlayQuran_Zubri.this.playLOGIC(1);
                            }
                        });
                        return;
                    } else {
                        stateStop();
                        return;
                    }
                }
                if (i3 == i6 - 1) {
                    playLOGIC(1);
                    return;
                }
                i3++;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int findNextCounter(int i) {
        for (int i2 = i - 1; i2 < this.kolAyatov; i2++) {
            if (this.quranCounterArray.get(i2).getCounter() > 0) {
                return i2 + 1;
            }
        }
        return -1;
    }

    private void odinaRazProzvushal(int i) {
        if (this.quranCounterArray.size() == 0) {
            stopAction();
            return;
        }
        int counter = this.quranCounterArray.get(i).getCounter();
        if ((counter < 99999) & (counter > 0)) {
            counter--;
            this.quranCounterArray.get(i).setCounter(counter);
        }
        if (counter < 99999) {
            changeVisualCounter(i);
        }
        removeColorListItem(i);
    }

    private void uvelichitCounter(int i) {
        int counter = this.quranCounterArray.get(i).getCounter();
        if (counter < 99999) {
            int i2 = counter + this.counterQuantity;
            r2 = ((i2 < 99999 ? 1 : 0) & (i2 > 100 ? 1 : 0)) != 0 ? this.counterQuantity : i2;
        }
        this.quranCounterArray.get(i).setCounter(r2);
        changeVisualCounter(i);
    }

    private void uvelichitRecycleCounter(int i) {
        int counter = this.quranRecycleCounterArray.get(i).getCounter();
        if (counter < 99999) {
            int i2 = counter + this.counterQuantity;
            r2 = ((i2 < 99999 ? 1 : 0) & (i2 > 100 ? 1 : 0)) != 0 ? this.counterQuantity : i2;
        }
        this.quranRecycleCounterArray.get(i).setCounter(r2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void coloringListItem(int i) {
        this.adapter.coloringListItem(i);
    }

    private void removeColorListItem(int i) {
        int i2;
        this.adapter.removeColorListItem(i, (this.isEveryWord && this.words != null && ((i2 = this.wordsMushafVer) == 1 || i2 == 2)) ? collectAyaSpaned(getWords(i + 1), i, -1) : null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setGreyBackAllListItems() {
        this.adapter.setGreyBackAllListItems();
    }

    private void changeVisualCounter(int i) {
        this.adapter.changeVisualCounter(i);
    }

    private void refreshAllCountersUI() {
        this.adapter.refreshAllCountersUI();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void scrolLV(int i) {
        this.adapter.scrolLV(i);
    }

    private void obnulitVseCounterArray() {
        for (int i = 0; i < this.quranCounterArray.size(); i++) {
            if (this.quranCounterArray.get(i).getCounter() > 0) {
                this.quranCounterArray.get(i).setCounter(0);
            }
        }
    }

    private void obnulitVseRecycleCounterArray() {
        for (int i = 0; i < this.quranRecycleCounterArray.size(); i++) {
            if (this.quranRecycleCounterArray.get(i).getCounter() > 0) {
                this.quranRecycleCounterArray.get(i).setCounter(0);
            }
        }
    }

    private void initPlayerPanel() {
        if (this.sPref.getBoolean(Q_Naizust.SECOND_MPANEL, false)) {
            setSecondPlayer();
        } else {
            setFirstPlayer();
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setSecondPlayer() {
        this.rFull = R.id.mp_size_panel;
        this.rPlayPause = R.id.mp_play_pauseSEC;
        this.rStop = R.id.mp_stopSEC;
        this.rRange = R.id.mp_rangeSEC;
        this.rSettings = R.id.mp_audio_settingSEC;
        this.rMushaf = R.id.iv_mushafSEC;
        this.rSequence = R.id.mp_mode_sequenceSEC;
        this.rCycle = R.id.mp_mode_cycleSEC;
        this.rToch = R.id.mp_mode_tochSEC;
        this.rQuantity = R.id.spinnerQuantitySEC;
        this.rSeek = R.id.seekBarZubri;
        this.rPanClose = R.id.mp_close_panel;
        this.rRightPanel = R.id.mp_right_panel;
        Bottoms();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setFirstPlayer() {
        this.rSeek = R.id.seekBarZubri;
        this.rPlayPause = R.id.mp_play_pause;
        this.rStop = R.id.mp_stop;
        this.rRange = R.id.mp_range;
        this.rSettings = R.id.mp_audio_setting;
        this.rMushaf = R.id.iv_mushaf;
        this.rSequence = R.id.mp_mode_sequence;
        this.rCycle = R.id.mp_mode_cycle;
        this.rToch = R.id.mp_mode_toch;
        this.rQuantity = R.id.spinnerQuantity;
        this.rFull = R.id.mp_size_panel;
        this.rPanClose = R.id.mp_close_panel;
        this.rRightPanel = R.id.mp_right_panel;
        Bottoms();
    }

    private void Bottoms() {
        Log.d(DB_GBookmarks.LOG_TAG, "Кнопкииииии");
        this.karetkaAya = (SeekBar) ((Activity) this.ctx).findViewById(this.rSeek);
        if (this.karetkaIsVisible) {
            this.karetkaAya.setOnSeekBarChangeListener(this);
        } else {
            this.karetkaAya.setVisibility(4);
        }
        this.btPlayPause = (ImageView) ((Activity) this.ctx).findViewById(this.rPlayPause);
        this.btPlayPause.setOnClickListener(this.onPlayPauseClickListener);
        this.btStop = (ImageView) ((Activity) this.ctx).findViewById(this.rStop);
        this.btStop.setOnClickListener(this.onStopClickListener);
        this.btRange = (ImageView) ((Activity) this.ctx).findViewById(this.rRange);
        this.btRange.setOnClickListener(this.onRangeClickListener);
        ((ImageView) ((Activity) this.ctx).findViewById(this.rSettings)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.14
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.zzFace.showChteciMenu();
            }
        });
        if (!this.isZakladkiPlay) {
            final RelativeLayout relativeLayout = (RelativeLayout) ((Activity) this.ctx).findViewById(R.id.sec_panel_other_part);
            ImageView imageView = (ImageView) ((Activity) this.ctx).findViewById(this.rFull);
            if (imageView != null) {
                imageView.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.15
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        relativeLayout.setVisibility(relativeLayout.getVisibility() == 0 ? 8 : 0);
                    }
                });
            }
            SeekBar seekBar = (SeekBar) ((Activity) this.ctx).findViewById(R.id.sbTempo);
            if (seekBar != null) {
                seekBar.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.16
                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onStartTrackingTouch(SeekBar seekBar2) {
                    }

                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onStopTrackingTouch(SeekBar seekBar2) {
                    }

                    @Override // android.widget.SeekBar.OnSeekBarChangeListener
                    public void onProgressChanged(SeekBar seekBar2, int i, boolean z) {
                        float f = 1.0f - (i * 0.01f);
                        SharedPreferences.Editor edit = PlayQuran_Zubri.this.sPref.edit();
                        edit.putFloat(DialogSoundPWRFX.KEY_TEMPO, f);
                        edit.apply();
                        DialogSoundPWRFX.pwrPlayerSetTempo(f);
                    }
                });
            }
        }
        ((ImageView) ((Activity) this.ctx).findViewById(this.rMushaf)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.zzFace.showDialogMushaf("Choose_Quran_text");
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(this.rPanClose)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.18
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.zzFace.setPanel_Down();
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(this.rRightPanel)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.19
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.zzFace.showRightPanel();
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(R.id.mp_fx)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.20
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri.this.zzFace.showPowerFXdialog();
            }
        });
        this.btMode_Sequence = (ImageView) ((Activity) this.ctx).findViewById(this.rSequence);
        this.btMode_Sequence.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.btMode_Cycle = (ImageView) ((Activity) this.ctx).findViewById(this.rCycle);
        this.btMode_Cycle.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.btMode_Toch = (ImageView) ((Activity) this.ctx).findViewById(this.rToch);
        this.btMode_Toch.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.spinQuantity = (Spinner) ((Activity) this.ctx).findViewById(this.rQuantity);
        Context context = this.ctx;
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.spinner_style, context.getResources().getStringArray(R.array.zubri_quantity_title));
        arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.spinQuantity.setAdapter((SpinnerAdapter) arrayAdapter);
        this.spinQuantity.setOnItemSelectedListener(this.spinQuantityListner);
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setStopPlayer() {
        stopAction();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopAction() {
        this.isStopNextWordPotok = true;
        this.adapter.setPlayingAyaNow(-1);
        obnulitVseCounterArray();
        obnulitVseRecycleCounterArray();
        releaseMP();
        stateStop();
        Log.d(DB_GBookmarks.LOG_TAG, " stopAction " + this.posAya);
        resetAllListUI();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void restoreStatePlayQuran(Context context, PlayerSyncUiFace playerSyncUiFace) {
        this.ctx = context;
        playerSyncUiFace.restoreCounter(this.allZakladkiPagesRepeat);
        Object obj = this.ctx;
        this.adapter = (PlayerSyncUiFace) obj;
        this.zzFace = (PlayerZubriPanelFace) obj;
        this.restoredNow = true;
        int i = this.counterQuantity;
        initPlayerPanel();
        if (isPlayingNow()) {
            statePlay();
            seekBarStart();
            this.mHandler.postDelayed(this.postSetGreyThread, 200L);
        } else {
            stateStop();
        }
        restoreBottoms(i);
    }

    private void restoreBottoms(final int i) {
        this.mHandler.postDelayed(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.23
            @Override // java.lang.Runnable
            public void run() {
                int i2 = i;
                PlayQuran_Zubri.this.setModeIconBack();
                Log.d(DB_GBookmarks.LOG_TAG, "!!!!!!!!!!!!!!!!!!!!!!!!! " + PlayQuran_Zubri.this.counterQuantity);
                if (i2 > 5) {
                    i2 = 6;
                }
                PlayQuran_Zubri.this.spinQuantity.setSelection(i2 - 1);
            }
        }, 300L);
    }

    private void resetAllListUI() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.25
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.adapter.setPlayingAyaNow(-1);
                PlayQuran_Zubri.this.adapter.notifyDataSetChanged();
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void stateStop() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.26
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.btPlayPause.setImageResource(PlayQuran_Zubri.this.ic_play_res_id);
                PlayQuran_Zubri.this.mPlayerSTATE = 2;
                Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: STOP (icon Play)");
                PlayQuran_Zubri.this.karetkaAya.setProgress(0);
                PlayQuran_Zubri.this.adapter.wordBoxClear();
                if (PlayQuran_Zubri.this.mPlayerMODE != 2) {
                    PlayQuran_Zubri.this.setPanelFull();
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePlay() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.27
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.btPlayPause.setImageResource(PlayQuran_Zubri.this.ic_pause_res_id);
                PlayQuran_Zubri.this.mPlayerSTATE = 1;
            }
        });
        Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: PLAY (icon Pause)");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePause() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.28
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri.this.btPlayPause.setImageResource(PlayQuran_Zubri.this.ic_play_res_id);
                PlayQuran_Zubri.this.mPlayerSTATE = 3;
            }
        });
        Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: PLAY (icon Pause)");
    }

    public void releaseMP() {
        pwrPlayerPause();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void destroyPlayer() {
        statePause();
        this.isStopNextWordPotok = true;
        obnulitVseCounterArray();
        this.mHandler.removeCallbacks(this.mRunCheckStatus);
        pwrPlayerCleanup();
        this.isStoppedCheckStatus = true;
        killTimer();
        this.sPref.edit().putFloat(DialogSoundPWRFX.KEY_TEMPO, 1.0f).apply();
    }

    private void killTimer() {
        Timer timer = this.firsTimer;
        if (timer != null) {
            timer.cancel();
            this.firsTimer.purge();
            this.firsTimer = null;
            Log.d(DB_GBookmarks.LOG_TAG, "Таймер есть - обнуляем");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeCycle() {
        resetModeBottoms();
        Log.d(DB_GBookmarks.LOG_TAG, "setZubriModeCycle НАСТРОЙКИ ПЛЕЕРА");
        this.mPlayerMODE = 1;
        this.spinQuantity.setSelection(2);
        resetZubriValues();
        setModeIconBack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeSequence() {
        resetModeBottoms();
        Log.d(DB_GBookmarks.LOG_TAG, "setZubriModeSequence НАСТРОЙКИ ПЛЕЕРА");
        this.mPlayerMODE = 0;
        this.spinQuantity.setSelection(5);
        setModeIconBack();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeToch() {
        resetModeBottoms();
        Log.d(DB_GBookmarks.LOG_TAG, "setZubriModeToch НАСТРОЙКИ ПЛЕЕРА");
        this.mPlayerMODE = 2;
        this.spinQuantity.setSelection(0);
        resetZubriValues();
        setModeIconBack();
    }

    private void resetModeBottoms() {
        this.btMode_Sequence.setBackgroundResource(0);
        this.btMode_Cycle.setBackgroundResource(0);
        this.btMode_Toch.setBackgroundResource(0);
    }

    private void resetZubriValues() {
        if (this.restoredNow) {
            return;
        }
        stopAction();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setModeIconBack() {
        int i = this.mPlayerMODE;
        if (i == 0) {
            this.btMode_Sequence.setBackgroundResource(this.btModeBackResID);
        } else if (i == 1) {
            this.btMode_Cycle.setBackgroundResource(this.btModeBackResID);
        } else if (i == 2) {
            this.btMode_Toch.setBackgroundResource(this.btModeBackResID);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showToast(final String str) {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri.30
            @Override // java.lang.Runnable
            public void run() {
                new VaiToast(PlayQuran_Zubri.this.ctx, str, 80, 100, 0);
            }
        });
    }

    Uri ayaMakeUri(int i, int i2) {
        return Uri.fromFile(new File(vaiQURANdir + make_adress(i, i2)));
    }

    private String make_adress(int i, int i2) {
        String valueOf;
        String str = null;
        if ((i > 9) && (i <= 99)) {
            valueOf = "0" + i;
        } else if (i <= 9) {
            valueOf = "00" + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        if ((i2 <= 99) && (i2 > 9)) {
            str = "0" + i2;
        } else if (i2 > 99) {
            str = String.valueOf(i2);
        } else if (i2 <= 9) {
            str = "00" + i2;
        }
        return this.chtecKorana_adr + "/" + valueOf + str + MP3;
    }

    private void chtecKorana_DIR() {
        File file = new File(vaiQURANdir, this.chtecKorana_adr);
        if (file.exists()) {
            return;
        }
        file.mkdirs();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void sPrefLoad() {
        Log.d(DB_GBookmarks.LOG_TAG, "ОБНОВИЛ НАСТРОЙКИ ПЛЕЕРА");
        this.resNameRoot = this.sPref.getBoolean("WordsTajweedChb", true) ? RES_WORDS_TJVD : this.RES_WORDS;
        this.chtecKorana_adr = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
        this.indx_Cthec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17);
        this.karetkaIsVisible = this.sPref.getBoolean("karetkaAyaTime", true);
        this.isOfflineDecode = this.sPref.getBoolean("offlineDecode", false);
        this.chtecaNeMenyali = this.sPref.getBoolean("ChtecaNeMenyali", true);
        this.isAndroidSelectChtec = this.sPref.getBoolean(AudioDlg_Activity.AUTO_INTERVAL_CHTEC, false);
        this.iSledovatZaChtec = this.sPref.getBoolean("Sledovat_chtec", true);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.stars_chteci = this.sPref.getStringSet(AudioDlg_Activity.IZBRANNIE_CHTECI, new LinkedHashSet());
        this.isStarDynamChtech = this.sPref.getBoolean(AudioDlg_Activity.PLAY_RANDOM_STARS, false);
        String string = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key);
        this.isEveryWord = false;
        if (string.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.isEveryWord = true;
            this.wordsMushafVer = 1;
            if (string.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.wordsMushafVer = 2;
            } else if (string.contains(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
                this.wordsMushafVer = 3;
            }
            this.isAddTab = this.sPref.getBoolean("Razdelyat_slova_probelami", true);
            this.isClickWord = this.sPref.getBoolean("Clickable_Word", true);
            getWordsTimesOneSuraFromDB();
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void karetkaVisible_ON_OFF() {
        this.karetkaAya.setVisibility(this.karetkaIsVisible ? 0 : 4);
    }
}
