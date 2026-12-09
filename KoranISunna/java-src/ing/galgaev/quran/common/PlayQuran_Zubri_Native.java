package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Handler;
import android.text.Html;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.style.ClickableSpan;
import android.view.View;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.RelativeLayout;
import android.widget.SeekBar;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_Naizust;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.ShowOtherWords;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Local_Timings;
import ing.galgaev.quran.dialog.DialogMushaf;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.intrface.PlayerSyncUiFace;
import ing.galgaev.quran.intrface.PlayerZubriFace;
import ing.galgaev.quran.intrface.PlayerZubriPanelFace;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.objects.Counter_Obj;
import ing.galgaev.quran.objects.Stars_Group;
import ing.galgaev.quran.saview.VaiToast;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class PlayQuran_Zubri_Native implements SeekBar.OnSeekBarChangeListener, DownloadSteps, PlayerZubriFace {
    static final String D0 = "0";
    static final String D00 = "00";
    public static final String DEF_ZUBRI_CHTEC = "Husary_Muallim_128kbps";
    public static final int DEF_ZUBRI_CHTEC_INDX = 31;
    static final String IN_DIR = "/";
    public static final String KEY_LAST_CHTEC = "Last_SelectedChtecInterval";
    public static final String KEY_LAST_CHTEC_INDX = "Last_Indx_Chtec_Interval";
    static final String MP3 = ".mp3";
    static final int MP_MODE_NEXT = 0;
    static final int MP_MODE_REPEAT = 1;
    static final int MP_MODE_TOCH_LV = 2;
    static final int MP_STATE_FIRST = 0;
    static final String PACKAGENAME = "ing.galgaev.quran";
    static final int PAUSE = 3;
    static final int PLAY = 1;
    static final String RES_ARRAY = "array";
    public static final String RES_WORDS_RU = "ru_words_";
    static final String RES_WORDS_TJVD = "st";
    static final int STOP = 2;
    static final String STRING_EMPTY = "";
    public static final String STRING_H_TAB = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;";
    public static final String STRING_TAB = "    ";
    static final int WORDS_MUSHAF_AND_TRANS = 3;
    static final int WORDS_MUSHAF_SIMPLE = 1;
    static final int WORDS_MUSHAF_TAJVID = 2;
    static String vaiQURANdir;
    private boolean Dynamic_chtec;
    private boolean Podkrashivat_chitaemoe;
    private boolean Sledovat_chtec;
    PlayerSyncUiFace adapter;
    private Thread audioThread;
    private int ayaTimeDuration;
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
    private Context ctx;
    DB_Local_Timings db;
    MyFileChecker fileChecker;
    Timer firsTimer;
    private int indx_Cthec;
    int inxWord;
    private boolean isAddTab;
    private boolean isClickWord;
    private boolean isEveryWord;
    private boolean isStarDynamChtech;
    private boolean isStopNextWordPotok;
    private SeekBar karetkaAya;
    private boolean karetkaIsVisible;
    int kolAyatov;
    private int lastPlayPos;
    private int lastPosElement;
    LinearLayout loading_panel;
    ListView lvFrag;
    View mainView;
    MediaPlayer mediaPlayer;
    MediaPlayer mediaPrepareNextAya;
    String[] modeTitle;
    ProgressBar myProgressBar;
    private int nextAya;
    private int numInListLAST;
    private int playingNowPosInRun;
    private int posSura;
    DownloadInetFile predvaritDownloadPotok;
    ArrayList<Counter_Obj> quranCounterArray;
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
    private boolean restoredNow;
    SharedPreferences sPref;
    Spinner spinQuantity;
    Set<String> stars;
    private Map<String, Integer> timingMap;
    TextView tvStatus;
    RelativeLayout wordBoxOld;
    String[] words;
    int wordsMushafVer;
    PlayerZubriPanelFace zzFace;
    private int posAya = -1;
    final String QURAN_ZUBRI = "pref_Quran_Zubri";
    final int INFINITY = 99999;
    private int counterQuantity = 99999;
    private boolean knopkaRabotaet = false;
    private int mPlayerSTATE = 2;
    int mPlayerMODE = 0;
    Handler mHandler = new Handler();
    private Runnable moveSeekBarThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.2
        @Override // java.lang.Runnable
        public void run() {
            if (PlayQuran_Zubri_Native.this.mediaPlayer == null || !PlayQuran_Zubri_Native.this.mediaPlayer.isPlaying()) {
                return;
            }
            PlayQuran_Zubri_Native.this.karetkaAya.setProgress(PlayQuran_Zubri_Native.this.mediaPlayer.getCurrentPosition());
            PlayQuran_Zubri_Native.this.mHandler.postDelayed(this, 70L);
        }
    };
    Runnable currentWordPositionMP = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.3
        @Override // java.lang.Runnable
        public void run() {
            PlayQuran_Zubri_Native.this.playingNowPosInRun = -1;
            if (PlayQuran_Zubri_Native.this.mediaPlayer != null) {
                try {
                    PlayQuran_Zubri_Native.this.playingNowPosInRun = PlayQuran_Zubri_Native.this.mediaPlayer.getCurrentPosition();
                } catch (IllegalStateException e) {
                    e.printStackTrace();
                }
                int wordTime = PlayQuran_Zubri_Native.this.getWordTime();
                if (wordTime == -1) {
                    return;
                }
                if (PlayQuran_Zubri_Native.this.playingNowPosInRun > wordTime) {
                    PlayQuran_Zubri_Native.this.adapter.setWordIndx(PlayQuran_Zubri_Native.this.posAya, PlayQuran_Zubri_Native.this.inxWord);
                    ((Activity) PlayQuran_Zubri_Native.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.3.1
                        @Override // java.lang.Runnable
                        public void run() {
                            PlayQuran_Zubri_Native.this.changeWordColor(PlayQuran_Zubri_Native.this.posAya - 1, PlayQuran_Zubri_Native.this.inxWord);
                            PlayQuran_Zubri_Native.this.inxWord++;
                        }
                    });
                }
                PlayQuran_Zubri_Native playQuran_Zubri_Native = PlayQuran_Zubri_Native.this;
                playQuran_Zubri_Native.lastPlayPos = playQuran_Zubri_Native.playingNowPosInRun;
                try {
                    if (!PlayQuran_Zubri_Native.this.isStopNextWordPotok) {
                        TimeUnit.MILLISECONDS.sleep(30L);
                    } else {
                        Log.d("thread", "СТОП ПОТОК  isStopNextWordPotok");
                    }
                    if (PlayQuran_Zubri_Native.this.isStopNextWordPotok) {
                        return;
                    }
                    PlayQuran_Zubri_Native.this.audioThread = new Thread(PlayQuran_Zubri_Native.this.currentWordPositionMP);
                    PlayQuran_Zubri_Native.this.audioThread.start();
                } catch (InterruptedException e2) {
                    e2.printStackTrace();
                    Log.d("thread", "ОШИБКА");
                }
            }
        }
    };
    final String UNDERSCORE = "_";
    final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.4
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            PlayQuran_Zubri_Native.this.seekBarReset();
            PlayQuran_Zubri_Native.this.releaseMP();
            PlayQuran_Zubri_Native playQuran_Zubri_Native = PlayQuran_Zubri_Native.this;
            playQuran_Zubri_Native.odinaRazProzvushal(playQuran_Zubri_Native.posAya - 1);
            if (PlayQuran_Zubri_Native.this.chtecaNeMenyali) {
                if (PlayQuran_Zubri_Native.this.predvaritDownloadPotok == null) {
                    PlayQuran_Zubri_Native.this.logicNextPlay();
                    return;
                }
                Timer timer = new Timer();
                PlayQuran_Zubri_Native playQuran_Zubri_Native2 = PlayQuran_Zubri_Native.this;
                timer.schedule(playQuran_Zubri_Native2.new MyTimerTask(timer, playQuran_Zubri_Native2.predvaritDownloadPotok, PlayQuran_Zubri_Native.this.nextAya), 500L, 1000L);
                return;
            }
            PlayQuran_Zubri_Native playQuran_Zubri_Native3 = PlayQuran_Zubri_Native.this;
            playQuran_Zubri_Native3.mediaPrepareNextAya = null;
            playQuran_Zubri_Native3.logicNextPlay();
            PlayQuran_Zubri_Native.this.chtecaNeMenyali = true;
        }
    };
    private Runnable postSetGreyThread = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.6
        @Override // java.lang.Runnable
        public void run() {
            PlayQuran_Zubri_Native.this.setGreyBackAllListItems();
            PlayQuran_Zubri_Native.this.coloringListItem(r0.posAya - 1);
        }
    };
    View.OnClickListener onPlayPauseClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.12
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Log.d(DB_GBookmarks.LOG_TAG, "onClick posAya: " + PlayQuran_Zubri_Native.this.posAya);
            int i = PlayQuran_Zubri_Native.this.mPlayerSTATE;
            if (i == 1) {
                if (PlayQuran_Zubri_Native.this.mediaPlayer != null) {
                    PlayQuran_Zubri_Native.this.mediaPlayer_Pause();
                    PlayQuran_Zubri_Native.this.statePause();
                    return;
                }
                return;
            }
            if (i == 2) {
                PlayQuran_Zubri_Native.this.posAya = 1;
                if (PlayQuran_Zubri_Native.this.knopkaRabotaet) {
                    PlayQuran_Zubri_Native.this.setGreyBackAllListItems();
                    PlayQuran_Zubri_Native.this.firstPlayBottom();
                    PlayQuran_Zubri_Native.this.setPanelNormal();
                    return;
                } else if (PlayQuran_Zubri_Native.this.mPlayerMODE != 2) {
                    new VaiToast(PlayQuran_Zubri_Native.this.ctx, "Ничего не выбрано", 17, 0);
                    return;
                } else {
                    PlayQuran_Zubri_Native.this.stateStop();
                    new VaiToast(PlayQuran_Zubri_Native.this.ctx, "Нажмите на Аят", 17, 0);
                    return;
                }
            }
            if (i == 3 && PlayQuran_Zubri_Native.this.mediaPlayer != null) {
                if (!PlayQuran_Zubri_Native.this.mediaPlayer.isPlaying()) {
                    PlayQuran_Zubri_Native.this.mediaPlayer_Start();
                    PlayQuran_Zubri_Native.this.seekBarStart();
                }
                PlayQuran_Zubri_Native playQuran_Zubri_Native = PlayQuran_Zubri_Native.this;
                playQuran_Zubri_Native.scrolLV(playQuran_Zubri_Native.posAya - 1);
                PlayQuran_Zubri_Native.this.statePlay();
                PlayQuran_Zubri_Native.this.setPanelNormal();
            }
        }
    };
    View.OnClickListener onStopClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.13
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            PlayQuran_Zubri_Native.this.setStopPlayer();
        }
    };
    View.OnClickListener onRangeClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.14
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            PlayQuran_Zubri_Native.this.showSelectRange();
        }
    };
    int ic_play_res_id = R.drawable.ic_mp_play2_white_24dp;
    int ic_pause_res_id = R.drawable.ic_mp_pause2_white_24dp;
    int btModeBackResID = R.drawable.mp_zubri_mode_back;
    View.OnClickListener oneMP_Mode_Change_ClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.17
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            switch (view.getId()) {
                case R.id.mp_mode_cycle /* 2131296728 */:
                case R.id.mp_mode_cycleSEC /* 2131296729 */:
                    PlayQuran_Zubri_Native.this.stopAction();
                    PlayQuran_Zubri_Native.this.setZubriModeCycle();
                    PlayQuran_Zubri_Native playQuran_Zubri_Native = PlayQuran_Zubri_Native.this;
                    playQuran_Zubri_Native.showToast(playQuran_Zubri_Native.modeTitle[1]);
                    break;
                case R.id.mp_mode_sequence /* 2131296730 */:
                case R.id.mp_mode_sequenceSEC /* 2131296731 */:
                    PlayQuran_Zubri_Native.this.setZubriModeSequence();
                    PlayQuran_Zubri_Native playQuran_Zubri_Native2 = PlayQuran_Zubri_Native.this;
                    playQuran_Zubri_Native2.showToast(playQuran_Zubri_Native2.modeTitle[0]);
                    break;
                case R.id.mp_mode_toch /* 2131296732 */:
                case R.id.mp_mode_tochSEC /* 2131296733 */:
                    PlayQuran_Zubri_Native.this.setZubriModeToch();
                    PlayQuran_Zubri_Native playQuran_Zubri_Native3 = PlayQuran_Zubri_Native.this;
                    playQuran_Zubri_Native3.showToast(playQuran_Zubri_Native3.modeTitle[2]);
                    break;
            }
        }
    };
    AdapterView.OnItemSelectedListener spinQuantityListner = new AdapterView.OnItemSelectedListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.18
        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onNothingSelected(AdapterView<?> adapterView) {
        }

        @Override // android.widget.AdapterView.OnItemSelectedListener
        public void onItemSelected(AdapterView<?> adapterView, View view, int i, long j) {
            PlayQuran_Zubri_Native.this.counterQuantity = i + 1;
            if (i == 5) {
                PlayQuran_Zubri_Native.this.counterQuantity = 99999;
            }
            if ((i == 5) && (PlayQuran_Zubri_Native.this.mPlayerMODE == 1)) {
                new VaiToast(PlayQuran_Zubri_Native.this.ctx, "Режим повторения - без \"Бесконечности\"", 17, 0);
                PlayQuran_Zubri_Native.this.spinQuantity.setSelection(4);
            }
        }
    };
    private List<ArrayList<Counter_Obj>> allZakladkiPagesRepeat = new ArrayList();

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onProgressChanged(SeekBar seekBar, int i, boolean z) {
    }

    public void playOneWord(int i, int i2, int i3) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setNewGroupsZakladki(ArrayList<Stars_Group> arrayList, List<ArrayList<Counter_Obj>> list) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setNewValueTempo(float f) {
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void setPagerPos(int i) {
    }

    /* JADX WARN: Multi-variable type inference failed */
    public PlayQuran_Zubri_Native(AppCompatActivity appCompatActivity, PlayerSyncUiFace playerSyncUiFace, int i, ArrayList<Counter_Obj> arrayList) {
        this.ctx = appCompatActivity;
        this.zzFace = (PlayerZubriPanelFace) appCompatActivity;
        this.quranCounterArray = arrayList;
        this.allZakladkiPagesRepeat.add(arrayList);
        this.adapter = playerSyncUiFace;
        vaiQURANdir = VaiFolder.getPath_vaiQuran(this.ctx);
        this.fileChecker = new MyFileChecker(this.ctx);
        this.kolAyatov = arrayList.size();
        this.chteci_random = this.ctx.getResources().getStringArray(R.array.chteci_random_read);
        this.chteci_values = this.ctx.getResources().getStringArray(R.array.chteci_value);
        this.modeTitle = this.ctx.getResources().getStringArray(R.array.zubri_mode_title);
        this.posSura = i;
        sPrefLoad();
        if (((MyApp) this.ctx.getApplicationContext()).playerSD_Quran != null) {
            Log.d(DB_GBookmarks.LOG_TAG, "MAIN playerSD_Quran!=null");
            ((MyApp) this.ctx.getApplicationContext()).playerSD_Quran.killPlayer();
        }
        Log.d(DB_GBookmarks.LOG_TAG, "PlayQuranZubriFromSD Создан");
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void listItemClicked(int i, int i2) {
        this.posSura = i;
        this.knopkaRabotaet = true;
        if (this.mPlayerMODE != 2) {
            uvelichitCounter(i2);
        }
        if (this.mPlayerMODE == 2) {
            this.posAya = i2 + 1;
            releasePrepareNextAya();
            if (this.numInListLAST != i2) {
                obnulitVseCounterArray();
                refreshAllCountersUI();
                stopAction();
                uvelichitCounter(i2);
                playAYA(this.posAya);
                statePlay();
            } else {
                MediaPlayer mediaPlayer = this.mediaPlayer;
                if (mediaPlayer != null) {
                    if (mediaPlayer.isPlaying()) {
                        mediaPlayer_Pause();
                        statePause();
                    } else if (!this.mediaPlayer.isPlaying()) {
                        mediaPlayer_Start();
                        statePlay();
                        seekBarStart();
                    }
                } else {
                    setGreyBackAllListItems();
                    uvelichitCounter(i2);
                    playAYA(this.posAya);
                }
            }
            this.numInListLAST = i2;
        }
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void listItemLongClicked(int i, int i2) {
        releasePrepareNextAya();
        this.quranCounterArray.get(i2).setCounter(0);
        changeVisualCounter(i2);
        if (findNextCounter(1) == -1) {
            Log.d(DB_GBookmarks.LOG_TAG, "---findNextCounter: ");
            stopAction();
        }
    }

    private void setPanelFull() {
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
        this.knopkaRabotaet = true;
        obnulitVseCounterArray();
        if (this.quranCounterArray.size() < i3) {
            i3 = this.quranCounterArray.size();
            ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.1
                @Override // java.lang.Runnable
                public void run() {
                    new VaiToast(PlayQuran_Zubri_Native.this.ctx, "В этой Суре " + PlayQuran_Zubri_Native.this.quranCounterArray.size() + " Аятов", 17, 0);
                }
            });
        }
        while (i2 <= i3) {
            this.quranCounterArray.get(i2 - 1).setCounter(this.counterQuantity);
            i2++;
        }
        refreshAllCountersUI();
    }

    private boolean downloadAnd_PlayAYA(int i) {
        DownloadInetFile downloadInetFile;
        boolean z;
        if (fileExist(i)) {
            downloadInetFile = null;
            z = false;
        } else {
            setGreyBackAllListItems();
            downloadInetFile = AyaDownloading(this.posSura, i);
            z = true;
        }
        killTimer();
        if (downloadInetFile == null) {
            return z;
        }
        this.firsTimer = new Timer();
        this.firsTimer.schedule(new MyTimerTask(this.firsTimer, downloadInetFile, i), 1000L, 500L);
        return true;
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStartTrackingTouch(SeekBar seekBar) {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null || !mediaPlayer.isPlaying()) {
            return;
        }
        this.mHandler.removeCallbacks(this.moveSeekBarThread);
    }

    @Override // android.widget.SeekBar.OnSeekBarChangeListener
    public void onStopTrackingTouch(SeekBar seekBar) {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            if (mediaPlayer.isPlaying() || (this.mPlayerSTATE == 3)) {
                this.mediaPlayer.seekTo(seekBar.getProgress());
                mediaPlayer_Start();
                this.mHandler.postDelayed(this.moveSeekBarThread, 100L);
                statePlay();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void seekBarStart() {
        if (this.karetkaIsVisible) {
            this.ayaTimeDuration = this.mediaPlayer.getDuration();
            this.karetkaAya.setMax(this.ayaTimeDuration);
            this.mHandler.postDelayed(this.moveSeekBarThread, 100L);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void seekBarReset() {
        if (this.karetkaIsVisible) {
            this.mHandler.removeCallbacks(this.moveSeekBarThread);
            this.karetkaAya.setProgress(0);
        }
    }

    protected void playAYA(int i) {
        int size;
        Log.d(DB_GBookmarks.LOG_TAG, "playAYA - " + ayaMakeUri(this.posSura, i));
        this.posAya = i;
        if (downloadAnd_PlayAYA(i)) {
            return;
        }
        try {
            if (this.mediaPrepareNextAya == null) {
                Log.d(DB_GBookmarks.LOG_TAG, "+&+&+& Приготовил файл на месте");
                this.mediaPlayer = new MediaPlayer();
                this.mediaPlayer.setAudioStreamType(3);
                this.mediaPlayer.setDataSource(this.ctx, ayaMakeUri(this.posSura, i));
                this.mediaPlayer.prepare();
                mediaPlayer_Start();
            } else {
                Log.d(DB_GBookmarks.LOG_TAG, "*&*&*& Файл Заготовка");
                this.mediaPrepareNextAya.start();
                this.mediaPlayer = this.mediaPrepareNextAya;
                this.mediaPrepareNextAya = null;
            }
            seekBarStart();
            this.adapter.setPlayingAyaNow(i);
            if (this.Podkrashivat_chitaemoe) {
                coloringListItem(i - 1);
            }
            statePlay();
            if (this.Sledovat_chtec) {
                scrolLV(this.posAya - 1);
            }
            if (this.Dynamic_chtec && !this.isEveryWord) {
                int nextInt = new Random().nextInt(this.chteci_random.length);
                this.chtecKorana_adr = this.chteci_random[nextInt];
                Log.d(DB_GBookmarks.LOG_TAG, nextInt + "???Random " + this.chtecKorana_adr);
            }
            if (this.isStarDynamChtech && !this.isEveryWord && (size = this.stars.size()) > 1) {
                int nextInt2 = new Random().nextInt(size);
                this.chtecKorana_adr = this.chteci_values[Integer.valueOf(((String[]) this.stars.toArray(new String[size]))[nextInt2]).intValue()];
                Log.d(DB_GBookmarks.LOG_TAG, nextInt2 + "??? isStarDynamChtech " + this.chtecKorana_adr);
            }
            this.nextAya = findNextCounter(i + 1);
            Log.d(DB_GBookmarks.LOG_TAG, "---nextAya--- = " + this.nextAya);
            this.predvaritDownloadPotok = null;
            this.mediaPrepareNextAya = null;
            if ((this.nextAya <= this.kolAyatov) & (this.nextAya > 0)) {
                if (!fileExist(this.nextAya)) {
                    this.predvaritDownloadPotok = AyaDownloading(this.posSura, this.nextAya);
                } else if (this.mPlayerMODE == 0) {
                    prepareNextAyaFile(this.posSura, this.nextAya);
                }
            }
            Log.d(DB_GBookmarks.LOG_TAG, "---predvaritDownloadPotok = " + this.predvaritDownloadPotok);
            this.mediaPlayer.setOnCompletionListener(this.onCompletionListener);
        } catch (IOException unused) {
            Log.d(DB_GBookmarks.LOG_TAG, "---Ошибка Обращения к файлу");
        } catch (IllegalArgumentException unused2) {
            Log.d(DB_GBookmarks.LOG_TAG, "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            Log.d(DB_GBookmarks.LOG_TAG, "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            Log.d(DB_GBookmarks.LOG_TAG, "URI cannot be accessed, permissed needed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mediaPlayer_Start() {
        Thread thread = this.audioThread;
        if (thread != null) {
            thread.interrupt();
        }
        this.mediaPlayer.start();
        startThreadEverywordEnd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mediaPlayer_Pause() {
        this.isStopNextWordPotok = true;
        this.mediaPlayer.pause();
    }

    private void startThreadEverywordEnd() {
        if (this.isEveryWord) {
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

    private SpannableStringBuilder collectAyaSpaned(String[] strArr, int i, int i2) {
        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
        for (int i3 = 0; i3 < strArr.length; i3++) {
            SpannableString spannableString = null;
            int i4 = this.wordsMushafVer;
            if (i4 == 2) {
                spannableString = new SpannableString(Html.fromHtml(strArr[i3]));
            } else if (i4 == 1) {
                spannableString = new SpannableString(strArr[i3]);
            }
            if (i3 == i2) {
                spannableString.setSpan(new VaiSpan(i, i3, -16776961), 0, spannableString.length(), 33);
            } else {
                spannableString.setSpan(new VaiSpan(i, i3, this.colorArabic), 0, spannableString.length(), 16711680);
            }
            spannableStringBuilder.append((CharSequence) spannableString);
            spannableStringBuilder.append((CharSequence) "    ");
        }
        return spannableStringBuilder;
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public boolean isPlayingNow() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        return mediaPlayer != null && mediaPlayer.isPlaying();
    }

    private class VaiSpan extends ClickableSpan {
        final int color;
        final int nAya;
        final int nWord;

        public VaiSpan(int i, int i2, int i3) {
            this.nAya = i;
            this.nWord = i2;
            this.color = i3;
        }

        @Override // android.text.style.ClickableSpan
        public void onClick(View view) {
            PlayQuran_Zubri_Native.this.startWordAct(this.nAya, this.nWord);
        }

        @Override // android.text.style.ClickableSpan, android.text.style.CharacterStyle
        public void updateDrawState(TextPaint textPaint) {
            super.updateDrawState(textPaint);
            textPaint.setUnderlineText(false);
            textPaint.setColor(this.color);
        }
    }

    void startWordAct(int i, int i2) {
        Intent intent = new Intent();
        intent.setClass(this.ctx, ShowOtherWords.class);
        intent.putExtra("nomerSuri", this.posSura);
        intent.putExtra("nomerAya", i);
        intent.putExtra("nomerSlova", i2);
        this.ctx.startActivity(intent);
    }

    private String[] getWords(int i) {
        int identifier;
        Resources resources = this.ctx.getResources();
        int i2 = this.wordsMushafVer;
        if (i2 == 1 || i2 == 3) {
            identifier = resources.getIdentifier(this.RES_WORDS + this.posSura + "_" + i, "array", "ing.galgaev.quran");
        } else {
            identifier = 0;
        }
        if (this.wordsMushafVer == 2) {
            identifier = resources.getIdentifier(RES_WORDS_TJVD + this.posSura + "_" + i, "array", "ing.galgaev.quran");
        }
        return resources.getStringArray(identifier);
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

    private void prepareNextAyaFile(int i, int i2) {
        this.mediaPrepareNextAya = new MediaPlayer();
        this.mediaPrepareNextAya.setAudioStreamType(3);
        try {
            this.mediaPrepareNextAya.setDataSource(this.ctx, ayaMakeUri(i, i2));
            this.mediaPrepareNextAya.prepare();
        } catch (IOException e) {
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            e2.printStackTrace();
        } catch (IllegalStateException e3) {
            e3.printStackTrace();
        } catch (SecurityException e4) {
            e4.printStackTrace();
        }
    }

    private boolean fileExist(int i) {
        File file = new File(vaiQURANdir + make_adress(this.posSura, i));
        if (!file.exists()) {
            this.fileChecker.deleteDatafromPref_FileRecovered(vaiQURANdir + make_adress(this.posSura, i));
            return false;
        }
        if (!fileSizeFull(file, i)) {
            return false;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean fileSizeFull(File file, int i) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_adress(this.posSura, i)) <= -1) {
            return true;
        }
        Log.d(DB_GBookmarks.LOG_TAG, make_adress(this.posSura, i) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
        return false;
    }

    private DownloadInetFile AyaDownloading(int i, final int i2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            String str = Quran_Audio_Service.URL_EVERYAYA_INK + make_adress(i, i2);
            Log.d(DB_GBookmarks.LOG_TAG, "Запускаю AsyncTask для скачивания " + str);
            chtecKorana_DIR();
            DownloadInetFile downloadInetFile = new DownloadInetFile(this.ctx, vaiQURANdir + make_adress(i, i2));
            downloadInetFile.setDownloadListner(this);
            downloadInetFile.execute(str);
            return downloadInetFile;
        }
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.5
            @Override // java.lang.Runnable
            public void run() {
                new VaiToast(PlayQuran_Zubri_Native.this.ctx, "Аят " + i2 + " (чтец ... ) нет на SD\nи нет Интернета (скачать)", 17, 0);
                PlayQuran_Zubri_Native.this.stateStop();
            }
        });
        return null;
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onDowloadComplite(Integer num) {
        this.loading_panel.setVisibility(8);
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

    void loadingPanelInit(String str) {
        if (this.loading_panel == null) {
            this.loading_panel = (LinearLayout) ((Activity) this.ctx).findViewById(R.id.linLay_loading_panel);
            this.myProgressBar = (ProgressBar) ((Activity) this.ctx).findViewById(R.id.progressBarLoading);
            this.tvStatus = (TextView) ((Activity) this.ctx).findViewById(R.id.tv_statusLoading);
        }
        this.loading_panel.setVisibility(0);
        this.tvStatus.setText(str);
        this.myProgressBar.setProgress(0);
    }

    class MyTimerTask extends TimerTask {
        int ayaPlayAfterDownloding;
        DownloadInetFile taskDownloading;
        Timer timer;

        MyTimerTask(Timer timer, DownloadInetFile downloadInetFile, int i) {
            this.timer = timer;
            this.taskDownloading = downloadInetFile;
            this.ayaPlayAfterDownloding = i;
        }

        @Override // java.util.TimerTask, java.lang.Runnable
        public void run() {
            final int i;
            Log.d(DB_GBookmarks.LOG_TAG, " состояние ЗАДАЧИ(загрузка с инета) " + this.taskDownloading.getStatus().toString());
            if (this.taskDownloading.getStatus().toString() == "FINISHED") {
                try {
                    i = this.taskDownloading.get().intValue();
                } catch (InterruptedException e) {
                    e.printStackTrace();
                    i = 0;
                    Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i + " номер аята " + PlayQuran_Zubri_Native.this.posAya);
                    ((Activity) PlayQuran_Zubri_Native.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.MyTimerTask.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if ((i == 200) | (i == 206)) {
                                if (PlayQuran_Zubri_Native.this.mPlayerMODE != 0) {
                                    PlayQuran_Zubri_Native.this.playAYA(PlayQuran_Zubri_Native.this.posAya);
                                    return;
                                } else {
                                    PlayQuran_Zubri_Native.this.playAYA(MyTimerTask.this.ayaPlayAfterDownloding);
                                    return;
                                }
                            }
                            int i2 = i;
                            if (i2 == 404) {
                                Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Такого Аята(данного чтеца) нет на сервере", 1).show();
                                return;
                            }
                            if (((i2 != 404) & (i != 200)) && (i != 206)) {
                                Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Ошибка соединения - " + i, 1).show();
                            }
                        }
                    });
                    this.timer.cancel();
                    this.timer.purge();
                } catch (ExecutionException e2) {
                    e2.printStackTrace();
                    i = 0;
                    Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i + " номер аята " + PlayQuran_Zubri_Native.this.posAya);
                    ((Activity) PlayQuran_Zubri_Native.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.MyTimerTask.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if ((i == 200) | (i == 206)) {
                                if (PlayQuran_Zubri_Native.this.mPlayerMODE != 0) {
                                    PlayQuran_Zubri_Native.this.playAYA(PlayQuran_Zubri_Native.this.posAya);
                                    return;
                                } else {
                                    PlayQuran_Zubri_Native.this.playAYA(MyTimerTask.this.ayaPlayAfterDownloding);
                                    return;
                                }
                            }
                            int i2 = i;
                            if (i2 == 404) {
                                Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Такого Аята(данного чтеца) нет на сервере", 1).show();
                                return;
                            }
                            if (((i2 != 404) & (i != 200)) && (i != 206)) {
                                Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Ошибка соединения - " + i, 1).show();
                            }
                        }
                    });
                    this.timer.cancel();
                    this.timer.purge();
                }
                Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i + " номер аята " + PlayQuran_Zubri_Native.this.posAya);
                ((Activity) PlayQuran_Zubri_Native.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.MyTimerTask.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if ((i == 200) | (i == 206)) {
                            if (PlayQuran_Zubri_Native.this.mPlayerMODE != 0) {
                                PlayQuran_Zubri_Native.this.playAYA(PlayQuran_Zubri_Native.this.posAya);
                                return;
                            } else {
                                PlayQuran_Zubri_Native.this.playAYA(MyTimerTask.this.ayaPlayAfterDownloding);
                                return;
                            }
                        }
                        int i2 = i;
                        if (i2 == 404) {
                            Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Такого Аята(данного чтеца) нет на сервере", 1).show();
                            return;
                        }
                        if (((i2 != 404) & (i != 200)) && (i != 206)) {
                            Toast.makeText(PlayQuran_Zubri_Native.this.ctx, "Ошибка соединения - " + i, 1).show();
                        }
                    }
                });
                this.timer.cancel();
                this.timer.purge();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void logicNextPlay() {
        if (this.mPlayerMODE == 0) {
            this.posAya++;
        }
        playLOGIC(this.posAya);
        Log.d(DB_GBookmarks.LOG_TAG, "logicNextPlay posAya: " + this.posAya);
    }

    private void playLOGIC(int i) {
        int i2;
        int i3 = i - 1;
        Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC index " + i3);
        if (i3 < this.kolAyatov) {
            i2 = this.quranCounterArray.get(i3).getCounter();
        } else {
            i3 = 0;
            i2 = 0;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC index Повторения " + i2);
        if (i2 > 0) {
            playAYA(i);
            return;
        }
        int i4 = this.mPlayerMODE;
        if (i4 == 2) {
            this.knopkaRabotaet = false;
            stateStop();
            return;
        }
        if (i4 != 2) {
            int i5 = 0;
            while (i3 < this.kolAyatov) {
                i5++;
                if (this.quranCounterArray.get(i3).getCounter() > 0) {
                    playAYA(i3 + 1);
                    return;
                }
                int i6 = this.kolAyatov;
                if (i5 == i6) {
                    Log.d(DB_GBookmarks.LOG_TAG, "playLOGIC прошел всё - Стоп цикл");
                    this.knopkaRabotaet = false;
                    stateStop();
                    return;
                } else {
                    if (i3 == i6 - 1) {
                        playLOGIC(1);
                        return;
                    }
                    i3++;
                }
            }
        }
    }

    private int findNextCounter(int i) {
        for (int i2 = i - 1; i2 < this.kolAyatov; i2++) {
            if (this.quranCounterArray.get(i2).getCounter() > 0) {
                return i2 + 1;
            }
        }
        return -1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void odinaRazProzvushal(int i) {
        int counter = this.quranCounterArray.get(i).getCounter();
        if ((counter < 99999) & (counter > 0)) {
            counter--;
            this.quranCounterArray.get(i).setCounter(counter);
        }
        if (counter < 99999) {
            changeVisualCounter(i);
        }
        if (this.Podkrashivat_chitaemoe) {
            removeColorListItem(i);
        }
    }

    private void uvelichitCounter(int i) {
        int counter = this.quranCounterArray.get(i).getCounter();
        if (counter < 99999) {
            int i2 = counter + this.counterQuantity;
            r2 = ((i2 < 99999 ? 1 : 0) & (i2 > 33 ? 1 : 0)) != 0 ? this.counterQuantity : i2;
        } else {
            releasePrepareNextAya();
        }
        this.quranCounterArray.get(i).setCounter(r2);
        changeVisualCounter(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void coloringListItem(int i) {
        this.adapter.coloringListItem(i);
        this.lastPosElement = i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setGreyBackAllListItems() {
        this.adapter.setGreyBackAllListItems();
    }

    private void removeColorListItem(int i) {
        int i2;
        this.adapter.removeColorListItem(i, (this.isEveryWord && this.words != null && ((i2 = this.wordsMushafVer) == 1 || i2 == 2)) ? collectAyaSpaned(getWords(this.lastPosElement + 1), i, -1) : null);
    }

    private void changeVisualCounter(int i) {
        this.adapter.changeVisualCounter(i);
    }

    private void refreshAllCountersUI() {
        this.adapter.refreshAllCountersUI();
    }

    private void setCounterInTextView(TextView textView, int i) {
        int counter = this.quranCounterArray.get(i).getCounter();
        if (counter > 0) {
            textView.setVisibility(0);
            if (counter >= 99999) {
                textView.setText("∞");
                return;
            }
            textView.setText(counter + "");
            return;
        }
        textView.setVisibility(8);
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
        setZubriModeSequence();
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
        setZubriModeSequence();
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
        ((ImageView) ((Activity) this.ctx).findViewById(this.rSettings)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(PlayQuran_Zubri_Native.this.ctx, AudioDlg_Activity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Zubri");
                PlayQuran_Zubri_Native.this.ctx.startActivity(intent);
            }
        });
        final RelativeLayout relativeLayout = (RelativeLayout) ((Activity) this.ctx).findViewById(R.id.sec_panel_other_part);
        ((ImageView) ((Activity) this.ctx).findViewById(this.rFull)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                relativeLayout.setVisibility(relativeLayout.getVisibility() == 0 ? 8 : 0);
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(this.rMushaf)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri_Native.this.zzFace.showDialogMushaf("Choose_Quran_text");
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(this.rPanClose)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri_Native.this.zzFace.setPanel_Down();
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(this.rRightPanel)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                PlayQuran_Zubri_Native.this.zzFace.showRightPanel();
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(R.id.mp_fx)).setVisibility(8);
        this.btMode_Sequence = (ImageView) ((Activity) this.ctx).findViewById(this.rSequence);
        this.btMode_Sequence.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.btMode_Sequence.setBackgroundResource(this.btModeBackResID);
        this.btMode_Cycle = (ImageView) ((Activity) this.ctx).findViewById(this.rCycle);
        this.btMode_Cycle.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.btMode_Toch = (ImageView) ((Activity) this.ctx).findViewById(this.rToch);
        this.btMode_Toch.setOnClickListener(this.oneMP_Mode_Change_ClickListener);
        this.spinQuantity = (Spinner) ((Activity) this.ctx).findViewById(this.rQuantity);
        Context context = this.ctx;
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.spinner_style, context.getResources().getStringArray(R.array.zubri_quantity_title));
        arrayAdapter.setDropDownViewResource(android.R.layout.simple_spinner_dropdown_item);
        this.spinQuantity.setAdapter((SpinnerAdapter) arrayAdapter);
        this.spinQuantity.setSelection(5);
        this.spinQuantity.setOnItemSelectedListener(this.spinQuantityListner);
        ((SeekBar) ((Activity) this.ctx).findViewById(R.id.sbTempo)).setVisibility(8);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void restoreStatePlayQuran(Context context, PlayerSyncUiFace playerSyncUiFace) {
        this.ctx = context;
        this.adapter = (PlayerSyncUiFace) context;
        this.zzFace = (PlayerZubriPanelFace) context;
        playerSyncUiFace.restoreCounter(this.allZakladkiPagesRepeat);
        this.adapter = playerSyncUiFace;
        this.restoredNow = true;
        this.lvFrag = (ListView) ((Activity) context).findViewById(R.id.lvMain);
        Bottoms();
        if (isPlayingNow()) {
            statePlay();
            seekBarStart();
            this.mHandler.postDelayed(this.postSetGreyThread, 200L);
            return;
        }
        stateStop();
    }

    void firstPlayBottom() {
        this.mediaPrepareNextAya = null;
        for (int i = 0; i < this.kolAyatov; i++) {
            if (this.quranCounterArray.get(i).getCounter() > 0) {
                this.posAya = i + 1;
                playLOGIC(this.posAya);
                Log.d(DB_GBookmarks.LOG_TAG, "firstPlayBottom posAya: " + this.posAya);
                return;
            }
        }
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
        this.knopkaRabotaet = false;
        releaseMP();
        stateStop();
        Log.d(DB_GBookmarks.LOG_TAG, " stopAction " + this.posAya);
        resetAllListUI();
    }

    private void resetAllListUI() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.15
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Zubri_Native.this.adapter.setPlayingAyaNow(-1);
                PlayQuran_Zubri_Native.this.adapter.notifyDataSetChanged();
            }
        });
    }

    private void bottomStateUIpotok(final int i) {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Zubri_Native.16
            @Override // java.lang.Runnable
            public void run() {
                if (i == 2) {
                    PlayQuran_Zubri_Native.this.stateStop();
                }
                if (i == 1) {
                    PlayQuran_Zubri_Native.this.statePlay();
                }
            }
        });
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void stateStop() {
        this.btPlayPause.setImageResource(this.ic_play_res_id);
        this.mPlayerSTATE = 2;
        Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: STOP (icon Play)");
        this.karetkaAya.setProgress(0);
        RelativeLayout relativeLayout = this.wordBoxOld;
        if (relativeLayout != null) {
            relativeLayout.setBackgroundResource(0);
        }
        setPanelFull();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePlay() {
        this.btPlayPause.setImageResource(this.ic_pause_res_id);
        this.mPlayerSTATE = 1;
        Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: PLAY (icon Pause)");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void statePause() {
        this.btPlayPause.setImageResource(this.ic_play_res_id);
        this.mPlayerSTATE = 3;
        Log.d(DB_GBookmarks.LOG_TAG, "Bottom state: PLAY (icon Pause)");
    }

    public void releaseMP() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.reset();
                this.mediaPlayer.release();
                this.mediaPlayer = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        releasePrepareNextAya();
    }

    @Override // ing.galgaev.quran.intrface.PlayerZubriFace
    public void destroyPlayer() {
        this.isStopNextWordPotok = true;
        killTimer();
        releaseMP();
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

    public void releasePrepareNextAya() {
        MediaPlayer mediaPlayer = this.mediaPrepareNextAya;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.reset();
                this.mediaPrepareNextAya.release();
                this.mediaPrepareNextAya = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeCycle() {
        resetModeBottoms();
        this.mPlayerMODE = 1;
        this.spinQuantity.setSelection(2);
        resetZubriValues();
        this.btMode_Cycle.setBackgroundResource(this.btModeBackResID);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeSequence() {
        resetModeBottoms();
        this.mPlayerMODE = 0;
        this.spinQuantity.setSelection(5);
        this.btMode_Sequence.setBackgroundResource(this.btModeBackResID);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setZubriModeToch() {
        resetModeBottoms();
        this.mPlayerMODE = 2;
        this.spinQuantity.setSelection(0);
        resetZubriValues();
        this.btMode_Toch.setBackgroundResource(this.btModeBackResID);
    }

    private void resetModeBottoms() {
        this.btMode_Sequence.setBackgroundResource(0);
        this.btMode_Cycle.setBackgroundResource(0);
        this.btMode_Toch.setBackgroundResource(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showToast(String str) {
        new VaiToast(this.ctx, str, 80, 100, 0);
    }

    private void resetZubriValues() {
        if (this.restoredNow) {
            return;
        }
        releasePrepareNextAya();
        stopAction();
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
        this.sPref = this.ctx.getSharedPreferences("pref_Quran_Zubri", 0);
        this.chtecKorana_adr = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
        this.indx_Cthec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17);
        this.karetkaIsVisible = this.sPref.getBoolean("karetkaAyaTime", true);
        this.chtecaNeMenyali = this.sPref.getBoolean("ChtecaNeMenyali", true);
        this.Dynamic_chtec = this.sPref.getBoolean(AudioDlg_Activity.AUTO_INTERVAL_CHTEC, false);
        this.Sledovat_chtec = this.sPref.getBoolean("Sledovat_chtec", true);
        this.Podkrashivat_chitaemoe = this.sPref.getBoolean("Podkrashivat_za_chtecom", true);
        this.colorArabic = this.sPref.getInt(MenuF_Fonts.COLOR_KEY_ARAB, ThemeFontsConfig.DAY_FONT_COLOR);
        this.stars = this.sPref.getStringSet(AudioDlg_Activity.IZBRANNIE_CHTECI, new LinkedHashSet());
        this.isStarDynamChtech = this.sPref.getBoolean(AudioDlg_Activity.PLAY_RANDOM_STARS, false);
        if (this.sPref.getBoolean(Q_Naizust.SECOND_MPANEL, false)) {
            setSecondPlayer();
        } else {
            setFirstPlayer();
        }
        String string = this.sPref.getString("Choose_Quran_text", DialogMushaf.Mushaf.Q_UTHMAN_TJVD.key);
        this.isEveryWord = false;
        if (string.contains(DialogMushaf.Mushaf.QW_WORDS.key)) {
            this.isEveryWord = true;
            this.wordsMushafVer = 1;
            if (string.equals(DialogMushaf.Mushaf.QW_WORDS_TJVD.key)) {
                this.wordsMushafVer = 2;
            } else if (string.equals(DialogMushaf.Mushaf.QW_WORDS_TRANS.key)) {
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
