package ing.galgaev.quran.service;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.media.AudioManager;
import android.media.MediaPlayer;
import android.media.audiofx.EnvironmentalReverb;
import android.media.audiofx.Equalizer;
import android.media.audiofx.Virtualizer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Binder;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.IBinder;
import android.support.v4.media.MediaBrowserCompat;
import android.support.v4.media.session.MediaSessionCompat;
import android.support.v4.media.session.PlaybackStateCompat;
import android.text.TextUtils;
import android.widget.RemoteViews;
import android.widget.Toast;
import androidx.appcompat.app.AppCompatActivity;
import androidx.core.app.ActivityCompat;
import androidx.core.app.NotificationCompat;
import androidx.core.app.NotificationManagerCompat;
import androidx.core.content.ContextCompat;
import androidx.media.MediaBrowserServiceCompat;
import androidx.media.app.NotificationCompat;
import androidx.media.session.MediaButtonReceiver;
import ing.galgaev.quran.MyApp;
import ing.galgaev.quran.Q_ListMiX;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.activity.VaiMessage;
import ing.galgaev.quran.common.KoranResInst;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.PlayQuran_Constant;
import ing.galgaev.quran.common.PlayQuran_Visual;
import ing.galgaev.quran.common.StartQuranMode;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.database.DB_Timings;
import ing.galgaev.quran.dialog.DialogSoundFX;
import ing.galgaev.quran.dialog.DialogSoundVolume;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.menu.MenuF_Audio;
import ing.galgaev.quran.objects.Panel_Construction;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Random;
import java.util.Set;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class Quran_Audio_Service extends MediaBrowserServiceCompat implements SharedPreferences.OnSharedPreferenceChangeListener, AudioManager.OnAudioFocusChangeListener, DownloadSteps {
    static final String ARRAY = "array";
    public static final int AUDIO_NONE_CHOOSE = 0;
    public static final int AUDIO_QURAN = 1;
    public static final int AUDIO_TAFSIR = 3;
    public static final int AUDIO_TRANSLATE = 2;
    public static final String BROADCAST_ACTION = "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST";
    public static final String BR_RESULT = "result";
    public static final String BR_RESULT_TWO = "result_2";
    public static final String BR_STATUS = "status";
    public static final String BR_TXT_MESSAGE = "message";
    static final String CHANEL_ID = "Player_Chanel";
    public static final String CHTEC_NONE_NAME = "reciter_inx_not_exist";
    static final String D0 = "0";
    static final String D00 = "00";
    static String DB_URL_BEGIN = "http://android.quran.com/data/databases/audio//";
    public static final String DIR_RU_NEW_SMISLI = "russianew_quran_mp3";
    public static final String DIR_RU_NEW_TAFSIR = "tafsir_saadi_new";
    public static final String DIR_RU_OLD_SMISLI = "russian_quran_mp3";
    public static final String DIR_RU_OLD_TAFSIR = "tafsir_saadi";
    private static final String EMPTY_MESSAGE = "EMPTY";
    static final String IN_DIR = "/";
    public static final int LOADING_END = 702;
    public static final int LOADING_PROGRESS = 701;
    public static final int LOADING_START = 700;
    static final String LOG_TAG = "myLogs";
    static final String MP3 = ".mp3";
    public static final int MP_AUTO_NEXT_SURA = 21;
    public static final int MP_CHANGE_POZ = 20;
    public static final int MP_CHTEC_ERROR = 22;
    public static final String MP_CURRENT_TEXT_VER = "MP_TEXT_PLAYING";
    public static final int MP_NICE_READ_MODE = 500;
    public static final int MP_PUSH_BACK = 5;
    public static final int MP_PUSH_NEXT = 4;
    public static final int MP_PUSH_PAUSE_PLAY = 7;
    public static final int MP_PUSH_STOP = 6;
    public static final String MP_ROLIK_CHTEC = "nice_read_Chtec";
    public static final String MP_ROLIK_END_AYA = "nice_read_aya_end";
    public static final String MP_SET_NEW_STATE = "MP_NEW_STATE";
    public static final int MP_STATE_END = 9;
    public static final int MP_STATE_PAUSING = 2;
    public static final int MP_STATE_PLAYING = 1;
    public static final int MP_STATE_PREPARING = 3;
    public static final int MP_TURN_OFF = 101;
    public static final int MP_TURN_ON_OR_NEWPOS = 100;
    public static final int MP_UI_HIDE_PLAY_PANEL = 12;
    public static final int MP_UI_NEXT_STEP = 11;
    static final String PACKAGE = "ing.galgaev.quran";
    public static final String PLAYER_ACTION = "ing.galgaev.quran.service.Quran_Audio_Service";
    private static final int REQUEST_CODE_MAIN = 0;
    private static final int REQUEST_CODE_PAUSE = 2;
    private static final int REQUEST_CODE_PREVIOUS = 1;
    private static final int REQUEST_CODE_RESUME = 5;
    private static final int REQUEST_CODE_SKIP = 3;
    private static final int REQUEST_CODE_STOP = 4;
    public static final String URL_BEZINT_QURANICAUDIO = "https://download.quranicaudio.com/quran/";
    public static final String URL_EVERYAYA_INK = "https://www.quran.ink/oaz/aya/";
    public static final String URL_NEW_TAFSIR = "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi_new/";
    public static final String URL_OLD_TAFSIR = "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi/";
    public static final String URL_QURAN_BEZINT_INK = "https://www.quran.ink/oaz/bezint/";
    public static final String URL_TRANS_MUSULMANIN_COM = "http://s2.musulmanin.com/quran-rus/quran-rus/";
    public static final String URL_TRANS_OLD_JUZE = "http://u10657ikd.ha002.t.justns.ru/mp3/quran/russian_quran_mp3/";
    static String vaiQURANdir;
    AudioManager am;
    Context appContext;
    Thread audioThread;
    int chetTimeShojdenii_NowPos_lastPos;
    String chtecKorana_papk;
    private Context ctx;
    EnvironmentalReverb eReverbALL;
    EnvironmentalReverb eReverbEND;
    MyFileChecker fileChecker;
    DownloadInetFile firstDownload;
    Handler handler;
    int indx_Cthec;
    private Intent intentBroadcast;
    boolean intervalChanged;
    private boolean isAutoChtecIntervalMode;
    private boolean isFirtsSAWvolIn;
    boolean isFocusLoss;
    private boolean isGoToNextSura;
    boolean isLocalSwitchToSimpleMode;
    private boolean isReverbBindSession;
    private boolean isReverbQuranALL;
    private boolean isReverbQuranEND;
    private boolean isReverbTranslate;
    private boolean isSAWvolumeIn;
    private boolean isSoftVolume_IN;
    private boolean isSomeChanged_bezInterval;
    private boolean isStarDynamChtech;
    private boolean isStopAudioPotok;
    private boolean isWaitSeeking;

    /* renamed from: isСanceledThreads, reason: contains not printable characters */
    private boolean f5isanceledThreads;
    int[] kol_ayatov;
    PlayQuran_Constant konst;
    String lastBezIntervalQuranChtec;
    int lastJuzeNum;
    int lastPlayPos;
    String lastTafsirFileName;
    private NotificationChannel mChannel;
    private Equalizer mEqualizer;
    private MediaSessionCompat mMediaSessionCompat;
    private NotificationCompat.Builder mNotificationBuilder;
    private int mNotificationColor;
    private Bitmap mNotificationIcon;
    private NotificationManager mNotificationManager;
    private NotificationCompat.Builder mPausedNotificationBuilder;
    private PlaybackStateCompat.Builder mStateBuilder;
    MediaPlayer mediaPlayer;
    public MediaPlayer mediaPlayerQURAN;
    public MediaPlayer mediaPlayerTafsir;
    MediaPlayer mediaPlayerToRelease;
    public MediaPlayer mediaPlayerTranslate;
    MediaPlayer mediaPrepareNextAya;
    Notification nBuilder;
    PendingIntent nextIntent;
    PendingIntent pause_play_Intent;
    PendingIntent pi;
    int playingNowPosInRun;
    private int posAya;
    private int posSura;
    DownloadInetFile predvaritDownload;
    PendingIntent previousIntent;
    private int qiraatQuranVer;
    Virtualizer rusVirtualizer;
    private int rvbFx_Decay;
    private int rvbFx_Density;
    private int rvbFx_Diffusion;
    private int rvbFx_Filtr;
    private int rvbFx_Room;
    private int rvbFx_delay_reflect;
    private int rvbFx_delay_reverb;
    private float rvbFx_level;
    private int rvbFx_lvl_reflect;
    private int rvbFx_lvl_reverb;
    SharedPreferences sPref;
    SharedPreferences sPrefPaper;
    PendingIntent settingsIntent;
    Thread softReverbOutThread;
    float soundVolume;
    Set<String> stars;
    int startId;
    PendingIntent stopIntent;
    private String[] sur_names_rus;
    Virtualizer tafVirtualizer;
    private Equalizer tafsEqualizer;
    DB_Timings timeDB;
    Timer timerDownloading;
    private int[] timesPerevod;
    private int[] timesTafsir;
    List<Integer> timingList;
    private Equalizer transEqualizer;
    private String translateTextVer;
    private int verBasmalla;
    Virtualizer virtualizerQuran;
    Thread volUpper;
    float volumeIST_CURVE;
    private float volumePerevod;
    private float volumeQuran;
    private float volumeTafsir;
    private String whatPlayer;
    DownloadInetFile zagruzPotok;
    MyBinder binder = new MyBinder();
    private boolean chtecaNEmenyali = true;
    private int mediaPlayerState = 1;
    boolean bez_interval = true;
    Boolean play_Quran = true;
    Boolean play_Translate = true;
    Boolean play_Tafsir = false;
    private int chek_first_request_to_different_audio = 1;
    private int timeCorrection = 0;
    private int audioTextPlayer = 0;
    private boolean isNotifError = false;
    private boolean isNiceReadMode = false;
    private String transTafsirTextVer = "";
    private BroadcastReceiver mNoisyReceiver = new BroadcastReceiver() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            Quran_Audio_Service.this.mpSetPause();
        }
    };
    boolean isToldBismillah = false;
    int[] bismiLlah = {R.raw.basmallah, R.raw.basmallah2, R.raw.basmallah3, R.raw.basmallah4, R.raw.basmallah5, R.raw.basmallah6, R.raw.basmallah7, R.raw.basmallah};
    Runnable currentAudioPositionMP = new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.4
        @Override // java.lang.Runnable
        public void run() {
            Quran_Audio_Service quran_Audio_Service = Quran_Audio_Service.this;
            quran_Audio_Service.playingNowPosInRun = -1;
            if (quran_Audio_Service.mediaPlayer == null) {
                Quran_Audio_Service.this.releaseBezintervalBufferMp();
                Quran_Audio_Service.this.state_PAUSE();
                Log.d("myLogs", "Прерываем  - Runnable currentAudioPos - ставим state_PAUSE()playingNowPos " + Quran_Audio_Service.this.playingNowPosInRun);
                return;
            }
            Quran_Audio_Service quran_Audio_Service2 = Quran_Audio_Service.this;
            quran_Audio_Service2.playingNowPosInRun = quran_Audio_Service2.mediaPlayer.getCurrentPosition();
            Quran_Audio_Service quran_Audio_Service3 = Quran_Audio_Service.this;
            int ayaTime = quran_Audio_Service3.getAyaTime(quran_Audio_Service3.posAya, true);
            if (Quran_Audio_Service.this.playingNowPosInRun >= Quran_Audio_Service.this.timeCorrection + ayaTime) {
                if (ayaTime == -100) {
                    Quran_Audio_Service.this.releaseBezintervalBufferMp();
                    Quran_Audio_Service.this.state_PAUSE();
                    return;
                }
                if (Quran_Audio_Service.this.isNiceReadMode && Quran_Audio_Service.this.niceReadQuranMPend()) {
                    return;
                }
                if (ayaTime == -5) {
                    Log.d("myLogs", Quran_Audio_Service.this.messWhatTextNow() + " == TIMING_SWITCH_FILE");
                    Quran_Audio_Service.this.mediaPlayer.setOnCompletionListener(Quran_Audio_Service.this.onCompletionWithTimerListener);
                    return;
                }
                if (ayaTime == -11) {
                    Quran_Audio_Service.this.mediaPlayer.setOnCompletionListener(Quran_Audio_Service.this.onCompletionQuran);
                    return;
                } else if (!Quran_Audio_Service.this.playNEXT()) {
                    return;
                }
            } else if (Quran_Audio_Service.this.playingNowPosInRun == Quran_Audio_Service.this.lastPlayPos) {
                Quran_Audio_Service.this.chetTimeShojdenii_NowPos_lastPos++;
                if (Quran_Audio_Service.this.chetTimeShojdenii_NowPos_lastPos > 20) {
                    Log.d("myLogs", "ПРЕДОХРАНИТЕЛЬ ОТ (Вечного) ХЭНДЛЕРА");
                    Quran_Audio_Service.this.releaseBezintervalBufferMp();
                    Quran_Audio_Service.this.state_PAUSE();
                    Quran_Audio_Service.this.chetTimeShojdenii_NowPos_lastPos = 0;
                    return;
                }
                if (Quran_Audio_Service.this.chetTimeShojdenii_NowPos_lastPos > 7 && Quran_Audio_Service.this.playingNowPosInRun >= (ayaTime + Quran_Audio_Service.this.timeCorrection) - 350) {
                    Log.d("myLogs", "(getAyaTime(posAya) - 350) ВОЗМОЖНО ПОСЛЕДНИЙ АЯТ");
                    Quran_Audio_Service quran_Audio_Service4 = Quran_Audio_Service.this;
                    quran_Audio_Service4.chetTimeShojdenii_NowPos_lastPos = 0;
                    if (!quran_Audio_Service4.playNEXT()) {
                        return;
                    }
                }
            } else {
                Quran_Audio_Service.this.chetTimeShojdenii_NowPos_lastPos = 0;
            }
            Quran_Audio_Service quran_Audio_Service5 = Quran_Audio_Service.this;
            quran_Audio_Service5.lastPlayPos = quran_Audio_Service5.playingNowPosInRun;
            try {
                if (!Quran_Audio_Service.this.isStopAudioPotok) {
                    TimeUnit.MILLISECONDS.sleep(51L);
                }
                if (Quran_Audio_Service.this.isStopAudioPotok) {
                    return;
                }
                Quran_Audio_Service.this.audioThread = new Thread(Quran_Audio_Service.this.currentAudioPositionMP);
                Quran_Audio_Service.this.audioThread.start();
            } catch (IllegalThreadStateException e) {
                e.printStackTrace();
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
        }
    };
    private int skolkoTextovOdnogoLV_Proigrano = 0;
    private int skolkoTextovOdnogoLV_Proigrano_someChanged = 0;
    Runnable volumeInSoftTime = new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.5
        @Override // java.lang.Runnable
        public void run() {
            try {
                if (Quran_Audio_Service.this.mediaPlayer != null) {
                    Quran_Audio_Service.this.mediaPlayer.setVolume(Quran_Audio_Service.this.soundVolume, Quran_Audio_Service.this.soundVolume);
                    try {
                        if (Quran_Audio_Service.this.mediaPlayer != null) {
                            if (Quran_Audio_Service.this.mediaPlayer.isPlaying() & (Quran_Audio_Service.this.soundVolume < Quran_Audio_Service.this.getMaxVolume())) {
                                TimeUnit.MILLISECONDS.sleep(200L);
                                Quran_Audio_Service.this.volUpper = new Thread(Quran_Audio_Service.this.volumeInSoftTime);
                                Quran_Audio_Service.this.volUpper.start();
                            }
                        }
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    Quran_Audio_Service.this.soundVolume += Quran_Audio_Service.this.volumeIST_CURVE;
                    Quran_Audio_Service.this.volumeIST_CURVE = 0.1f;
                }
            } catch (IllegalStateException unused) {
                Log.d("myLogs", "Ошбика состояния ПЛЕЕРА ");
            }
        }
    };
    final int TIMING_ERROR_WRONG_INDX = -11;
    final int TIME_ERROR = -100;
    final int TIMING_SWITCH_FILE = -5;
    private int stopLastAyaRolik = -1;
    private MediaPlayer.OnCompletionListener onCompletionWithTimerListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.8
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Log.d("myLogs", "MediaPlayer onCompletionWithTimerListener");
            Quran_Audio_Service.this.releaseBezintervalBufferMp();
            if (Quran_Audio_Service.this.nextStepCount()) {
                Quran_Audio_Service.this.startFirstPlay();
            }
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionQuran = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.9
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Log.d("myLogs", "MediaPlayer onCompletionQuran");
            Quran_Audio_Service.this.playNEXT();
            Quran_Audio_Service.this.startThreadWait_OneAya_End();
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.10
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Quran_Audio_Service quran_Audio_Service = Quran_Audio_Service.this;
            quran_Audio_Service.mediaPlayerToRelease = quran_Audio_Service.mediaPlayer;
            Quran_Audio_Service quran_Audio_Service2 = Quran_Audio_Service.this;
            quran_Audio_Service2.mediaPlayer = null;
            if (quran_Audio_Service2.posAya >= Quran_Audio_Service.this.kol_ayatov[Quran_Audio_Service.this.posSura - 1]) {
                Quran_Audio_Service.this.posAya = 1;
                Quran_Audio_Service.this.state_PAUSE();
                Quran_Audio_Service.this.releaseOldMP();
                Quran_Audio_Service.this.vSendBroadcast(500, 9);
                return;
            }
            Quran_Audio_Service.access$308(Quran_Audio_Service.this);
            if (!Quran_Audio_Service.this.chtecaNEmenyali) {
                Quran_Audio_Service.this.startFirstPlay();
                Quran_Audio_Service.this.chtecaNEmenyali = true;
            } else if (Quran_Audio_Service.this.predvaritDownload != null) {
                Quran_Audio_Service.this.state_PREPARING();
                Timer timer = new Timer();
                Quran_Audio_Service quran_Audio_Service3 = Quran_Audio_Service.this;
                timer.schedule(quran_Audio_Service3.new MyTimerTask(timer, quran_Audio_Service3.predvaritDownload), 500L, 1000L);
            } else {
                Quran_Audio_Service.this.playNOW();
            }
            Quran_Audio_Service.this.releaseOldMP();
        }
    };
    int rever = -9000;
    final int NOTIFICATION_ID = 4;
    CharSequence name = "Коран и Сунна";

    public static class AudioUpdateIntent {
        public static final String AYAH = "ayah";
        public static final String INTENT_NAME = "com.quran.labs.androidquran.audio.AudioUpdate";
        public static final int PAUSED = 2;
        public static final int PLAYING = 1;
        public static final String REPEAT_COUNT = "repeat_count";
        public static final String REQUEST = "request";
        public static final String STATUS = "status";
        public static final int STOPPED = 0;
        public static final String SURA = "sura";
    }

    private void p________() {
    }

    private void p_________() {
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onStart() {
    }

    static /* synthetic */ int access$308(Quran_Audio_Service quran_Audio_Service) {
        int i = quran_Audio_Service.posAya;
        quran_Audio_Service.posAya = i + 1;
        return i;
    }

    public class MyBinder extends Binder {
        public MyBinder() {
        }

        public Quran_Audio_Service getService() {
            return Quran_Audio_Service.this;
        }
    }

    @Override // androidx.media.MediaBrowserServiceCompat, android.app.Service
    public void onCreate() {
        super.onCreate();
        Log.d("myLogs", "Quran_Audio_Service onCreate");
        Log.d("myLogs", "Quran_Audio_Service Создали ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
        if (((MyApp) getApplication()).playerSD_Quran != null) {
            ((MyApp) getApplication()).playerSD_Quran.killPlayer();
        }
        this.handler = new Handler();
        this.ctx = this;
        this.fileChecker = new MyFileChecker(this.ctx);
        this.konst = new PlayQuran_Constant(this);
        this.kol_ayatov = KoranResInst.getInstance(this.ctx).getKol_aya_v_surah();
        vaiQURANdir = VaiFolder.getPath_vaiQuran(this.ctx);
        if (vaiQURANdir == null) {
            stop();
        }
        if (getExternalStorageFiles() == null) {
            showToast("Не могу проиграть - Нет Прав Доступа");
            return;
        }
        this.sur_names_rus = getResources().getStringArray(R.array.Suri_names_perevod);
        this.intentBroadcast = new Intent("ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST");
        this.am = (AudioManager) getSystemService("audio");
        includeMediaSession();
        initNoisyReceiver();
        if (Build.VERSION.SDK_INT >= 26) {
            ((NotificationManager) getSystemService("notification")).createNotificationChannel(new NotificationChannel(CHANEL_ID, "Коран и Сунна", 1));
            startForeground(4, new NotificationCompat.Builder(this, CHANEL_ID).setContentTitle("").setContentText("").setSmallIcon(R.drawable.ic_stat_icon_notif).setWhen(System.currentTimeMillis()).build());
        }
        ((MyApp) getApplication()).playerSD_Quran = this;
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        this.startId = i2;
        Log.d("myLogs", "Quran_Audio_Service onStartCommand startId = " + i2);
        int intExtra = intent.getIntExtra("MP_NEW_STATE", -1);
        Log.d("myLogs", "Quran_Audio_Service onStartCommand() newState " + intExtra);
        if (intExtra == -1) {
            return 2;
        }
        if (((MyApp) getApplication()).playerSD_Others != null) {
            Log.d("myLogs", "Quran_Audio_Service MAIN playerSD_common!=null");
            ((MyApp) getApplication()).playerSD_Others.killServiceBonusPlayer();
        }
        if (intExtra == 500) {
            Log.d("myLogs", "Quran_Audio_Service MP_NICE_READ_MODE");
            this.isNiceReadMode = true;
            this.posSura = intent.getIntExtra("posSura", -1);
            this.posAya = intent.getIntExtra("posAya", -1);
            this.stopLastAyaRolik = intent.getIntExtra("nice_read_aya_end", -1);
            this.chtecKorana_papk = intent.getStringExtra("nice_read_Chtec");
            this.indx_Cthec = this.konst.getChtecIndex(this.bez_interval, this.chtecKorana_papk);
            this.bez_interval = true;
            sPrefLoadNiceRead();
            Log.d("myLogs", "Чтец " + this.chtecKorana_papk + " Индекс " + this.indx_Cthec);
            startFirstPlay();
        }
        if (intExtra == 100) {
            Log.d("myLogs", "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS");
            this.posSura = intent.getIntExtra("posSura", -1);
            this.posAya = intent.getIntExtra("posAya", -1);
            getNewPref(intent);
            if (this.mediaPlayer == null) {
                Log.d("myLogs", "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS mediaPlayer == null  НАСТРОЙКИ = " + this.whatPlayer);
                this.mNotificationManager = (NotificationManager) getSystemService("notification");
                setUpAsForeground();
                startFirstPlay();
            } else {
                PlayNewPOSITION(this.posSura, this.posAya);
            }
        }
        if (intExtra == 20) {
            Log.d("myLogs", "Quran_Audio_Service MP_CHANGE_POZ");
            getNewPref(intent);
            setNewPOZPlay(intent.getIntExtra("posSura", -1), intent.getIntExtra("posAya", -1));
        }
        if (intExtra == 7) {
            Log.d("myLogs", "Quran_Audio_Service MP_PUSH_PAUSE_PLAY");
            setMpPlayPause();
        }
        if (intExtra == 4) {
            setMpNext();
        }
        if (intExtra == 5) {
            setMpBack();
        }
        if (intExtra != 6) {
            return 2;
        }
        Log.d("myLogs", "Quran_Audio_Service MP_PUSH_STOP");
        killPlayer();
        return 2;
    }

    private void getNewPref(Intent intent) {
        String stringExtra = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        Log.d("myLogs", "WHAT_PLAYER_PREF " + stringExtra);
        String str = this.whatPlayer;
        if (str != null && !str.equals(stringExtra)) {
            this.sPref.unregisterOnSharedPreferenceChangeListener(this);
            this.isSomeChanged_bezInterval = true;
            this.chtecaNEmenyali = false;
        }
        this.whatPlayer = stringExtra;
        this.sPref = getSharedPreferences(stringExtra, 0);
        this.sPref.registerOnSharedPreferenceChangeListener(this);
        sPrefLoad();
    }

    private boolean successfullyRetrievedAudioFocus() {
        try {
            return this.am.requestAudioFocus(this, 3, 1) == 1;
        } catch (NullPointerException e) {
            e.printStackTrace();
            return false;
        }
    }

    void includeMediaSession() {
        this.mMediaSessionCompat = new MediaSessionCompat(getApplicationContext(), "QuranSunnaApp", new ComponentName(this, (Class<?>) MediaButtonReceiver.class), null);
        this.mMediaSessionCompat.setFlags(3);
        this.mStateBuilder = new PlaybackStateCompat.Builder().setActions(567L);
        this.mMediaSessionCompat.setPlaybackState(this.mStateBuilder.build());
        this.mMediaSessionCompat.setCallback(new MySessionCallback());
        setSessionToken(this.mMediaSessionCompat.getSessionToken());
        this.mMediaSessionCompat.setActive(true);
    }

    private void initNoisyReceiver() {
        registerReceiver(this.mNoisyReceiver, new IntentFilter("android.media.AUDIO_BECOMING_NOISY"));
    }

    private void setMediaPlaybackState(int i) {
        PlaybackStateCompat.Builder builder = new PlaybackStateCompat.Builder();
        if (i == 3) {
            builder.setActions(514L);
        } else {
            builder.setActions(516L);
        }
        builder.setState(i, -1L, 0.0f);
        this.mMediaSessionCompat.setPlaybackState(builder.build());
    }

    private class MySessionCallback extends MediaSessionCompat.Callback {
        private MySessionCallback() {
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onPlay() {
            Log.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onPlay");
            Quran_Audio_Service.this.setMpPlayPause();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onRewind() {
            Quran_Audio_Service.this.setMpBack();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onSkipToNext() {
            Log.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onSkipToNext");
            Quran_Audio_Service.this.setMpNext();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onSkipToPrevious() {
            Log.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onSkipToPrevious");
            Quran_Audio_Service.this.setMpBack();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onPause() {
            Log.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onPause");
            Quran_Audio_Service.this.setMpPlayPause();
        }

        @Override // android.support.v4.media.session.MediaSessionCompat.Callback
        public void onStop() {
            Log.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onStop");
            Quran_Audio_Service.this.setMpStop();
        }
    }

    @Override // android.media.AudioManager.OnAudioFocusChangeListener
    public void onAudioFocusChange(int i) {
        Log.d("myLogs", "Quran_Audio_Service Аудио ФОКУС изменился " + i);
        if (i != -3) {
            if (i == -2) {
                if ((this.mediaPlayer != null) & (this.mediaPlayerState == 1)) {
                    this.isFocusLoss = true;
                }
                mpSetPause();
            } else if (i == -1) {
                if ((this.mediaPlayer != null) & (this.mediaPlayerState == 1)) {
                    this.isFocusLoss = true;
                }
                mpSetPause();
            } else {
                if (i != 1) {
                    return;
                }
                if ((this.isFocusLoss & (this.mediaPlayer != null)) && (this.mediaPlayerState == 2)) {
                    this.isFocusLoss = false;
                    mpSetPlay();
                }
            }
        }
    }

    @Override // androidx.media.MediaBrowserServiceCompat, android.app.Service
    public IBinder onBind(Intent intent) {
        Log.d("myLogs", "Quran_Audio_Service onBind()");
        return this.binder;
    }

    @Override // androidx.media.MediaBrowserServiceCompat
    public MediaBrowserServiceCompat.BrowserRoot onGetRoot(String str, int i, Bundle bundle) {
        if (TextUtils.equals(str, getPackageName())) {
            return new MediaBrowserServiceCompat.BrowserRoot(getString(R.string.app_name), null);
        }
        return null;
    }

    @Override // androidx.media.MediaBrowserServiceCompat
    public void onLoadChildren(String str, MediaBrowserServiceCompat.Result<List<MediaBrowserCompat.MediaItem>> result) {
        result.sendResult(null);
    }

    @Override // android.app.Service
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        Log.d("myLogs", "Quran_Audio_Service onRebind");
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        Log.d("myLogs", "MyService onUnbind");
        return true;
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        SharedPreferences sharedPreferences = this.sPref;
        if (sharedPreferences != null) {
            sharedPreferences.unregisterOnSharedPreferenceChangeListener(this);
        }
        AudioManager audioManager = this.am;
        if (audioManager != null) {
            audioManager.abandonAudioFocus(this);
        }
        try {
            unregisterReceiver(this.mNoisyReceiver);
            this.mMediaSessionCompat.release();
            NotificationManagerCompat.from(this).cancel(1);
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        }
        ((MyApp) getApplication()).playerSD_Quran = null;
        Log.d("myLogs", "Quran_Audio_Service onDestroy");
    }

    void stop() {
        Log.d("myLogs", "Quran_Audio_Service MyRun#" + this.startId + " end, stopSelfResult(" + this.startId + ") = " + stopSelfResult(this.startId));
        stopSelfResult(this.startId);
    }

    public File[] getExternalStorageFiles() {
        File externalStorageDirectory;
        if (ContextCompat.checkSelfPermission(this.ctx, "android.permission.READ_EXTERNAL_STORAGE") != 0 || (externalStorageDirectory = Environment.getExternalStorageDirectory()) == null) {
            return null;
        }
        return externalStorageDirectory.listFiles();
    }

    public void requestMultiplePermissions() {
        ActivityCompat.requestPermissions((AppCompatActivity) this.ctx, new String[]{"android.permission.READ_EXTERNAL_STORAGE", "android.permission.RECORD_AUDIO"}, 200);
    }

    private void ktoBudetIgratPervim() {
        this.skolkoTextovOdnogoLV_Proigrano_someChanged = 0;
        if ((this.audioTextPlayer == 0) & this.bez_interval) {
            Log.d("myLogs", "First ktoBudetIgratPervim() audioTextPlayer == AUDIO_NONE_CHOOSE");
            if (this.play_Quran.booleanValue()) {
                this.audioTextPlayer = 1;
                return;
            } else if (this.play_Translate.booleanValue()) {
                this.audioTextPlayer = 2;
                return;
            } else {
                if (this.play_Tafsir.booleanValue()) {
                    this.audioTextPlayer = 3;
                    return;
                }
                return;
            }
        }
        Log.d("myLogs", "First ktoBudetIgratPervim() audioTextPlayer == " + this.audioTextPlayer);
    }

    private boolean bismillah() {
        if (!(this.bez_interval & this.play_Quran.booleanValue() & (this.audioTextPlayer != 1)) && this.audioTextPlayer != 3 && !this.isNiceReadMode) {
            if (((this.posAya == 1) & (this.posSura != 1) & (this.posSura != 9)) && !this.isToldBismillah) {
                this.isToldBismillah = true;
                releaseBezintervalBufferMp();
                if (this.verBasmalla == 0) {
                    this.verBasmalla = new Random().nextInt(this.bismiLlah.length - 1);
                }
                Log.d("myLogs", "verBasmalla " + this.verBasmalla);
                this.mediaPlayer = MediaPlayer.create(this.ctx, this.bismiLlah[this.verBasmalla]);
                this.mediaPlayer.start();
                this.mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.2
                    @Override // android.media.MediaPlayer.OnCompletionListener
                    public void onCompletion(MediaPlayer mediaPlayer) {
                        Quran_Audio_Service.this.releaseNowPlayMP();
                        Quran_Audio_Service.this.startFirstPlay();
                    }
                });
                return true;
            }
            this.isToldBismillah = false;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startFirstPlay() {
        if (this.isNiceReadMode || successfullyRetrievedAudioFocus()) {
            Log.d("myLogs", "---                 ---ПЕРВЫЙ пуск ПРОИГРЫВАТЕЛЯ");
            MediaPlayer mediaPlayer = this.mediaPrepareNextAya;
            if (mediaPlayer != null) {
                mediaPlayer.reset();
                this.mediaPrepareNextAya.release();
                this.mediaPrepareNextAya = null;
            }
            state_PREPARING();
            ktoBudetIgratPervim();
            loadTimingsArrays();
            if (bismillah()) {
                return;
            }
            this.lastJuzeNum = this.konst.juze_number(this.posSura, this.posAya);
            this.lastTafsirFileName = getTafsirMp3FileName(this.posSura, this.posAya);
            if (!fileExist(this.posAya)) {
                this.firstDownload = fileDownloading(this.posSura, this.posAya);
                if (this.firstDownload != null) {
                    timerDownloadKill();
                    Timer timer = new Timer();
                    timer.schedule(new MyTimerTask(timer, this.firstDownload), 1000L, 500L);
                    return;
                }
                return;
            }
            playNOW();
        }
    }

    private void loadTimingsArrays() {
        String str;
        String str2 = this.translateTextVer;
        if (str2 == null) {
            return;
        }
        if (str2.equals(AudioDlg_Activity.TEXT_TRANSLATE_OLD)) {
            str = this.konst.ru_timings_Names_massive[this.posSura - 1];
        } else {
            str = this.konst.ru_new_timings_Names_massive[this.posSura - 1];
        }
        this.timesPerevod = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier(str, "array", "ing.galgaev.quran"));
        int identifier = this.transTafsirTextVer.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_NEW) ? this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_new_timings_Names_massive[this.posSura - 1], "array", "ing.galgaev.quran") : 0;
        if (this.transTafsirTextVer.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD)) {
            identifier = this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_timings_Names_massive[this.posSura - 1], "array", "ing.galgaev.quran");
        }
        try {
            this.timesTafsir = this.ctx.getResources().getIntArray(identifier);
        } catch (Resources.NotFoundException unused) {
            this.transTafsirTextVer = AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD;
            this.timesTafsir = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_timings_Names_massive[this.posSura - 1], "array", "ing.galgaev.quran"));
            Intent intent = new Intent();
            intent.setClass(this, VaiMessage.class);
            intent.setFlags(268435456);
            intent.putExtra(CHTEC_NONE_NAME, AudioDlg_Activity.TEXT_TRANS_TAFSIR_NEW);
            startActivity(intent);
        }
    }

    private void startOneObject() {
        Log.d("myLogs", "---Обновляем Один ОБЪЕКТ ПРОИГРЫВАТЕЛЯ");
        stopThread();
        state_PREPARING();
        if (!fileExist(this.posAya)) {
            this.firstDownload = fileDownloading(this.posSura, this.posAya);
            if (this.firstDownload != null) {
                timerDownloadKill();
                Timer timer = new Timer();
                timer.schedule(new MyTimerTask(timer, this.firstDownload), 1000L, 500L);
                return;
            }
            return;
        }
        playNOW();
    }

    public void playNOW() {
        Log.d("myLogs", " playNOW() логика: \"Файлы\" или Тайминги Play");
        if (this.bez_interval) {
            int i = this.audioTextPlayer;
            if (i == 1) {
                List<Integer> list = this.timingList;
                if (list != null) {
                    list.clear();
                    this.timingList = null;
                }
                checkSuraDBdata();
                return;
            }
            if (i == 2) {
                playSURA();
                return;
            } else {
                if (i == 3) {
                    playSURA();
                    return;
                }
                return;
            }
        }
        playAYA();
    }

    private void checkSuraDBdata() {
        Log.d("myLogs", "checkSuraDBdata() " + this.chtecKorana_papk);
        if (checkTimingsOnRes()) {
            return;
        }
        File file = new File(dbPathMaker(this.chtecKorana_papk));
        if (file.exists()) {
            this.timeDB = new DB_Timings(this.ctx);
            this.timeDB.open(file.toString());
            try {
                this.timingList = this.timeDB.getTimingArray(this.posSura);
                playSURA();
                return;
            } catch (IllegalStateException unused) {
                releaseBezintervalBufferMp();
                state_PAUSE();
                return;
            }
        }
        fileDownloading(-1, -1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean checkTimingsOnRes() {
        getActualChtec();
        int i = this.indx_Cthec;
        PlayQuran_Constant playQuran_Constant = this.konst;
        if (!(i > 22) && !(this.indx_Cthec == -1)) {
            return false;
        }
        this.timingList = new ArrayList();
        String str = this.chtecKorana_papk;
        if (str.contains("yamani")) {
            str = "yamani";
        }
        if (this.chtecKorana_papk.contains("rolik/")) {
            str = this.chtecKorana_papk.replace("rolik/", "");
        }
        try {
            for (int i2 : getResources().getIntArray(getResources().getIdentifier(str + this.posSura, "array", "ing.galgaev.quran"))) {
                this.timingList.add(Integer.valueOf(i2));
            }
            playSURA();
            return true;
        } catch (Resources.NotFoundException unused) {
            Intent intent = new Intent();
            intent.setClass(this, VaiMessage.class);
            intent.setFlags(268435456);
            intent.putExtra(CHTEC_NONE_NAME, str);
            startActivity(intent);
            vSendBroadcast(22, -1);
            setMpStop();
            return true;
        }
    }

    private void playSURA() {
        try {
            Log.d("myLogs", "()playSURA() ГОТОВИМ Всю СУРУ на месте Play");
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setWakeMode(getApplicationContext(), 1);
            this.mediaPlayer.setAudioStreamType(3);
            Log.d("myLogs", "playSURA() " + makeURI(this.posSura, this.posAya));
            this.mediaPlayer.setDataSource(this.ctx, makeURI(this.posSura, this.posAya));
            this.mediaPlayer.prepare();
            this.mediaPlayer.setVolume(0.0f, 0.0f);
            this.f5isanceledThreads = false;
            if (this.isWaitSeeking) {
                new Thread(new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.3
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            int ayaTime = Quran_Audio_Service.this.getAyaTime(Quran_Audio_Service.this.posAya - 1);
                            int i = 100;
                            while (true) {
                                if (!Quran_Audio_Service.this.f5isanceledThreads) {
                                    Quran_Audio_Service.this.mediaPlayer.seekTo(ayaTime);
                                    if (Quran_Audio_Service.this.mediaPlayer != null) {
                                        Quran_Audio_Service.this.mediaPlayer.start();
                                    }
                                    TimeUnit.MILLISECONDS.sleep(i);
                                    i += 100;
                                    if (i == 1600) {
                                        Quran_Audio_Service.this.showToast(Quran_Audio_Service.this.messWhatTextNow() + " - не могу воспроизвести Аят, возмжно битый файл");
                                        Quran_Audio_Service.this.killPlayer();
                                        break;
                                    }
                                    if (Quran_Audio_Service.this.mediaPlayer == null || Quran_Audio_Service.this.mediaPlayer.getCurrentPosition() > ayaTime) {
                                        break;
                                    }
                                } else {
                                    break;
                                }
                            }
                            Quran_Audio_Service.this.lets_GO();
                        } catch (InterruptedException e) {
                            e.printStackTrace();
                        }
                    }
                }).start();
            } else {
                lets_GO();
            }
            this.mMediaSessionCompat.setActive(true);
        } catch (IOException e) {
            Log.d("myLogs", "---IO Error occured");
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            Log.d("myLogs", "You might not set the URI correctly!");
            e2.printStackTrace();
        } catch (IllegalStateException e3) {
            Log.d("myLogs", "Media Player is not in correct state");
            e3.printStackTrace();
        } catch (NullPointerException e4) {
            Log.d("myLogs", "--- NullPointerException");
            e4.printStackTrace();
        } catch (SecurityException e5) {
            Log.d("myLogs", "URI cannot be accessed, permissed needed");
            e5.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lets_GO() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null) {
            return;
        }
        if ((!this.isSoftVolume_IN) | (!this.isFirtsSAWvolIn)) {
            mediaPlayer.setVolume(getMaxVolume(), getMaxVolume());
        }
        Log.d("postDelayed", "взял это число из базы " + getAyaTime(this.posAya - 1));
        this.mediaPlayer.seekTo(getAyaTime(this.posAya + (-1)));
        this.mediaPlayer.start();
        homeplace_MediaPlayer_Objects();
        audioFX_Once();
        state_PLAY();
        visualChangesLV(this.posSura, this.posAya);
        startThreadWait_OneAya_End();
        updateNotification();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startThreadWait_OneAya_End() {
        this.isStopAudioPotok = false;
        this.audioThread = new Thread(this.currentAudioPositionMP);
        this.audioThread.start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean playNEXT() {
        Log.d("myLogs", "/n - - _ _ - - _ _ playNEXT()");
        int kolichestvo_Vosproizvodimogo_AudioTexta = kolichestvo_Vosproizvodimogo_AudioTexta();
        if (juzeChanged() | tafsirFileChanged()) {
            Log.d("myLogs", "juzeChanged() | tafsirFileChanged()");
            nextStepCount();
            releaseBezintervalBufferMp();
            startFirstPlay();
            return false;
        }
        if (this.isSomeChanged_bezInterval) {
            Log.d("myLogs", "isSomeChanged_bezInterval например Чтеца поменяли");
            this.skolkoTextovOdnogoLV_Proigrano_someChanged = this.skolkoTextovOdnogoLV_Proigrano_someChanged + 1 + this.skolkoTextovOdnogoLV_Proigrano;
            if (this.skolkoTextovOdnogoLV_Proigrano_someChanged >= kolichestvo_Vosproizvodimogo_AudioTexta) {
                Log.d("myLogs", this.posAya + " : " + this.skolkoTextovOdnogoLV_Proigrano_someChanged + " PLAYED");
                this.skolkoTextovOdnogoLV_Proigrano_someChanged = 0;
                this.isSomeChanged_bezInterval = false;
                nextStepCount();
                releaseBezintervalBufferMp();
                startFirstPlay();
                return false;
            }
        }
        if (kolichestvo_Vosproizvodimogo_AudioTexta == 2) {
            if (this.play_Tafsir.booleanValue() & (this.audioTextPlayer != 3)) {
                int tafsirTime = getTafsirTime(this.posAya, true);
                Log.d("myLogs", "Тафсир включать или нет ?!?! " + tafsirTime);
                if ((tafsirTime == -7) | (tafsirTime == 0)) {
                    Log.d("myLogs", "Не нужно запускать ТАФСИР простая логика ");
                    this.skolkoTextovOdnogoLV_Proigrano = 0;
                    this.isLocalSwitchToSimpleMode = true;
                    EnvironmentalReverb environmentalReverb = this.eReverbEND;
                    if (environmentalReverb != null) {
                        environmentalReverb.release();
                        this.eReverbEND = null;
                        Log.d("myLogs", "Убираем эхо включенное при старте  ");
                    }
                    kolichestvo_Vosproizvodimogo_AudioTexta = 1;
                }
            }
        }
        if (kolichestvo_Vosproizvodimogo_AudioTexta == 1) {
            Log.d("myLogs", "ПРОСТАЯ ЛОГИКА(Одно АУДИО) - Включен ОДИН Аудио ТЕКСТ");
            if (!nextStepCount() || starsChtechi()) {
                return false;
            }
            visualChangesLV(this.posSura, this.posAya);
        } else {
            if (this.mediaPlayer == null) {
                return false;
            }
            beforeSwitch_Pause();
            Log.d("myLogs", "pause() " + this.audioTextPlayer + UtilsTime.PROBEL + messWhatTextNow() + "Аят № " + this.posAya);
            this.skolkoTextovOdnogoLV_Proigrano = this.skolkoTextovOdnogoLV_Proigrano + 1;
            if (this.skolkoTextovOdnogoLV_Proigrano == kolichestvo_Vosproizvodimogo_AudioTexta) {
                Log.d("myLogs", "Аят " + this.posAya + " : " + this.skolkoTextovOdnogoLV_Proigrano + " PLAYED");
                this.skolkoTextovOdnogoLV_Proigrano = 0;
                if (!nextStepCount()) {
                    return false;
                }
            }
            updateNotification();
            object_MP_audioTextPlayer_Switcher();
            Log.d("myLogs", "object_MP_audioTextPlayer_Switcher текст переключен на № " + this.audioTextPlayer + "  " + messWhatTextNow());
            int i = this.chek_first_request_to_different_audio;
            if (i < kolichestvo_Vosproizvodimogo_AudioTexta) {
                this.chek_first_request_to_different_audio = i + 1;
                Log.d("myLogs", " СЛОЖНЫЕ первые ЗАПРОСЫ " + this.chek_first_request_to_different_audio + " (равные кол.текста) отправляем в startFirstPlay()");
                startFirstPlay();
                return false;
            }
            if (starsChtechi()) {
                return false;
            }
            seekToNextAudioPos();
            visualChangesLV(this.posSura, this.posAya);
        }
        return true;
    }

    private void beforeSwitch_Pause() {
        if (this.play_Quran.booleanValue() & (this.audioTextPlayer == 1)) {
            if (this.isReverbQuranEND | this.isReverbQuranALL) {
                this.mediaPlayerQURAN.setVolume(0.0f, 0.0f);
                if ((this.eReverbALL != null) | (this.eReverbEND != null)) {
                    this.mediaPlayerQURAN.setAuxEffectSendLevel(0.0f);
                }
                Log.d("myLogs", "→→→→beforeSwitch_Pause START AUDIO_QURAN   ");
                return;
            }
            this.mediaPlayerQURAN.pause();
            return;
        }
        this.mediaPlayer.pause();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean nextStepCount() {
        Log.d("myLogs", "nextStepCount()");
        int i = this.kol_ayatov[this.posSura - 1];
        int i2 = this.posAya;
        if (i >= i2 + 1) {
            this.posAya = i2 + 1;
            Log.d("myLogs", "nextStepCount " + this.posAya);
            return true;
        }
        releaseBezintervalBufferMp();
        state_END();
        Log.d("myLogs", "nextStepCount()  в суре нет аята " + (this.posAya + 1));
        this.posAya = 1;
        if (!this.isGoToNextSura) {
            return false;
        }
        switchToNextSURA();
        return false;
    }

    private void switchToNextSURA() {
        int i = this.posSura;
        if (i < 114) {
            this.posSura = i + 1;
            Log.d("myLogs", "След. сура " + this.posSura);
            vSendBroadcast(21, this.posSura);
            startFirstPlay();
        }
    }

    private void object_MP_audioTextPlayer_Switcher() {
        if (this.play_Quran.booleanValue() && (this.audioTextPlayer == 1)) {
            if (this.play_Translate.booleanValue()) {
                this.audioTextPlayer = 2;
                this.mediaPlayer = this.mediaPlayerTranslate;
                return;
            } else {
                if (this.play_Tafsir.booleanValue()) {
                    this.audioTextPlayer = 3;
                    this.mediaPlayer = this.mediaPlayerTafsir;
                    return;
                }
                return;
            }
        }
        if (this.play_Translate.booleanValue() && (this.audioTextPlayer == 2)) {
            if (this.play_Tafsir.booleanValue()) {
                this.audioTextPlayer = 3;
                this.mediaPlayer = this.mediaPlayerTafsir;
                return;
            } else {
                if (this.play_Quran.booleanValue()) {
                    this.audioTextPlayer = 1;
                    this.mediaPlayer = this.mediaPlayerQURAN;
                    return;
                }
                return;
            }
        }
        if (this.play_Tafsir.booleanValue() && (this.audioTextPlayer == 3)) {
            if (this.play_Quran.booleanValue()) {
                this.audioTextPlayer = 1;
                this.mediaPlayer = this.mediaPlayerQURAN;
            } else if (this.play_Translate.booleanValue()) {
                this.audioTextPlayer = 2;
                this.mediaPlayer = this.mediaPlayerTranslate;
            }
        }
    }

    private void seekToNextAudioPos() {
        Log.d("myLogs", "*!*!*!*seekToNextAudioPos()");
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null) {
            return;
        }
        try {
            if (this.isSAWvolumeIn) {
                mediaPlayer.setVolume(getMaxVolume(), getMaxVolume());
            }
            if (this.isSoftVolume_IN) {
                this.mediaPlayer.setVolume(0.0f, 0.0f);
            }
            this.mediaPlayer.seekTo(getAyaTime(this.posAya - 1));
            this.mediaPlayer.start();
            audioFX_Cycle();
        } catch (IllegalArgumentException unused) {
            Log.d("myLogs", "seekToNewAudioTextPos IllegalArgumentException");
        } catch (IllegalStateException unused2) {
            Log.d("myLogs", "seekToNewAudioTextPos IllegalStateException");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getMaxVolume() {
        int i = this.audioTextPlayer;
        if (i == 1) {
            return this.volumeQuran;
        }
        if (i == 2) {
            return this.volumePerevod;
        }
        if (i == 3) {
            return this.volumeTafsir;
        }
        return 1.0f;
    }

    private void audioFX_Cycle() {
        if (this.stopLastAyaRolik == this.posAya) {
            reverbationIn_Aya_END(this.mediaPlayer, true);
        }
        if (this.isNiceReadMode) {
            return;
        }
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null || mediaPlayer.isPlaying()) {
            Log.d("myLogs", " audioFX_Cycle()");
            if (this.audioTextPlayer == 1) {
                boolean z = this.isReverbQuranALL;
                if (z) {
                    reverbation_ALL_Aya(this.mediaPlayerQURAN, z);
                }
                if (this.isReverbQuranEND && kolichestvo_Vosproizvodimogo_AudioTexta() > 1) {
                    reverbationIn_Aya_END(this.mediaPlayerQURAN, this.isReverbQuranEND);
                }
            }
            softVolume_IN();
        }
    }

    private void audioFX_Once() {
        if (this.isNiceReadMode) {
            return;
        }
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null || mediaPlayer.isPlaying()) {
            if (this.isSAWvolumeIn) {
                this.isFirtsSAWvolIn = true;
            }
            audioFX_Cycle();
            int i = this.audioTextPlayer;
            if (i == 1) {
                setEqualizerFX(DialogSoundFX.FX_EQUALIZER_ON_OFF_QURAN);
                setVirtualizationFX(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_QUARN);
            } else if (i == 2) {
                setEqualizerFX(DialogSoundFX.FX_EQUALIZER_ON_OFF_TRANSLATE);
                setVirtualizationFX(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TRANSLATE);
            } else if (i == 3) {
                setEqualizerFX(DialogSoundFX.FX_EQUALIZER_ON_OFF_TAFSIR);
                setVirtualizationFX(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TAFSIR);
            }
        }
    }

    private void softVolume_IN() {
        if (this.isSoftVolume_IN || this.isFirtsSAWvolIn) {
            this.soundVolume = getMaxVolume() * 0.3f;
            this.volumeIST_CURVE = getMaxVolume() * 0.3f;
            this.volUpper = new Thread(this.volumeInSoftTime);
            this.volUpper.start();
            this.isFirtsSAWvolIn = false;
        }
    }

    private void homeplace_MediaPlayer_Objects() {
        if (this.chek_first_request_to_different_audio <= kolichestvo_Vosproizvodimogo_AudioTexta()) {
            if (this.play_Quran.booleanValue() & (this.audioTextPlayer == 1)) {
                this.mediaPlayerQURAN = this.mediaPlayer;
            }
            if (this.play_Translate.booleanValue() & (this.audioTextPlayer == 2)) {
                this.mediaPlayerTranslate = this.mediaPlayer;
            }
            if (this.play_Tafsir.booleanValue() && (this.audioTextPlayer == 3)) {
                this.mediaPlayerTafsir = this.mediaPlayer;
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getAyaTime(int i) {
        return getAyaTime(i, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getAyaTime(int i, boolean z) {
        if (i < 0) {
            i = 0;
        }
        try {
            if (this.audioTextPlayer == 1) {
                if (this.kol_ayatov[this.posSura - 1] == i && this.indx_Cthec == 13 && this.posSura == 1) {
                    showToast("Ошибка плеера - 504");
                    Log.d("myLogs", "getAyaTime() !!!!!!!!!!!!!!!!!!!!ERROR Override!!!!!!!!!!!!!!!!!!!!!!!!");
                    return -11;
                }
                if (this.timingList != null && this.timingList.size() != 0) {
                    return this.timingList.get(i).intValue();
                }
                showToast("Ошибка плеера - 505");
                return -100;
            }
            if (this.audioTextPlayer == 2) {
                return getTranslateTime(i);
            }
            if (this.audioTextPlayer == 3) {
                return getTafsirTime(i, z);
            }
            return 0;
        } catch (ArrayIndexOutOfBoundsException e) {
            e.printStackTrace();
            releaseBezintervalBufferMp();
            startFirstPlay();
            return 0;
        } catch (IndexOutOfBoundsException e2) {
            e2.printStackTrace();
            releaseBezintervalBufferMp();
            startFirstPlay();
            return 0;
        }
    }

    private int getTranslateTime(int i) {
        return this.timesPerevod[i];
    }

    private int getTafsirTime(int i, boolean z) {
        if (z) {
            int i2 = (i * 2) - 1;
            if (i2 < 0) {
                i2 = 0;
            }
            return this.timesTafsir[i2];
        }
        return this.timesTafsir[i * 2];
    }

    private int kolichestvo_Vosproizvodimogo_AudioTexta() {
        int i = this.play_Quran.booleanValue() ? 1 : 0;
        if (this.play_Translate.booleanValue()) {
            i++;
        }
        return this.play_Tafsir.booleanValue() ? i + 1 : i;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean niceReadQuranMPend() {
        Log.d("myLogs", "nice Read Quran Clip stop stopLastAyaRolik = " + this.stopLastAyaRolik + " posAya = " + this.posAya);
        if (this.stopLastAyaRolik - 1 == this.posAya) {
            reverbationIn_NiceRaed_END(this.mediaPlayer, true);
        }
        if (this.stopLastAyaRolik != this.posAya) {
            return false;
        }
        this.mediaPlayer.setVolume(0.0f, 0.0f);
        this.mediaPlayer.setAuxEffectSendLevel(0.0f);
        this.handler.postDelayed(new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.6
            @Override // java.lang.Runnable
            public void run() {
                Log.d("myLogs", "MP_TURN_OFF");
                Quran_Audio_Service.this.vSendBroadcast(500, 101);
                Quran_Audio_Service.this.killPlayer();
            }
        }, 7600L);
        this.handler.postDelayed(new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.7
            @Override // java.lang.Runnable
            public void run() {
                Log.d("myLogs", "MP_STATE_END");
                Quran_Audio_Service.this.vSendBroadcast(500, 9);
            }
        }, 4600L);
        return true;
    }

    private void playAYA() {
        int size;
        Log.d("myLogs", "ВОСПРОИЗВЕСТИ " + makeURI(this.posSura, this.posAya));
        try {
            if (this.mediaPrepareNextAya == null) {
                Log.d("myLogs", "Приготовил файл на месте Play");
                this.mediaPlayer = new MediaPlayer();
                this.mediaPlayer.setAudioStreamType(3);
                this.mediaPlayer.setDataSource(this.ctx, makeURI(this.posSura, this.posAya));
                this.mediaPlayer.prepare();
                this.mediaPlayer.start();
            } else {
                Log.d("myLogs", "Файл Заготовка Play");
                this.mediaPrepareNextAya.start();
                this.mediaPlayer = this.mediaPrepareNextAya;
                this.mediaPrepareNextAya = null;
            }
            state_PLAY();
            visualChangesLV(this.posSura, this.posAya);
            if (this.isAutoChtecIntervalMode) {
                this.chtecKorana_papk = this.konst.chteci_random[new Random().nextInt(this.konst.chteci_random.length)];
            }
            if (this.isStarDynamChtech && (size = this.stars.size()) > 1) {
                this.chtecKorana_papk = this.konst.chteci_values[Integer.valueOf(((String[]) this.stars.toArray(new String[size]))[new Random().nextInt(size)]).intValue()];
            }
            this.predvaritDownload = null;
            this.mediaPrepareNextAya = null;
            int i = this.posAya + 1;
            if (i <= this.kol_ayatov[this.posSura - 1]) {
                if (!fileExist(i)) {
                    this.predvaritDownload = fileDownloading(this.posSura, i);
                } else {
                    prepareNextAyaFile(this.posSura, i);
                }
            }
            this.mediaPlayer.setOnCompletionListener(this.onCompletionListener);
        } catch (IOException unused) {
            Log.d("myLogs", "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            Log.d("myLogs", "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            Log.d("myLogs", "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            Log.d("myLogs", "URI cannot be accessed, permissed needed");
        }
    }

    private void prepareNextAyaFile(int i, int i2) {
        this.mediaPrepareNextAya = new MediaPlayer();
        this.mediaPrepareNextAya.setAudioStreamType(3);
        try {
            this.mediaPrepareNextAya.setDataSource(this.ctx, makeURI(i, i2));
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

    private DownloadInetFile fileDownloading(int i, int i2) {
        String str;
        String str2;
        Boolean valueOf = Boolean.valueOf((i2 == -1) & (i == -1));
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            if (valueOf.booleanValue()) {
                String str3 = this.konst.chteci_DB_names[this.indx_Cthec] + ".zip";
                str2 = DB_URL_BEGIN + str3;
                this.zagruzPotok = new DownloadInetFile(this.ctx, vaiQURANdir + this.chtecKorana_papk + "/" + str3, true);
                Log.d("myLogs", "База Данных");
            } else {
                String generateURL = generateURL(i, i2);
                chtecKorana_DIR();
                Log.d("myLogs", "$$$$$$$$$$$$$$$$$$$$  Адрес " + vaiQURANdir + make_mp3_adress(i, i2));
                this.zagruzPotok = new DownloadInetFile(this.ctx, vaiQURANdir + make_mp3_adress(i, i2), false);
                str2 = generateURL;
            }
            Log.d("myLogs", "Запускаю AsyncTask для скачивания " + str2);
            this.zagruzPotok.setDownloadListner(this);
            this.zagruzPotok.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, str2);
            vSendBroadcastWithMessage(700, makeLoadMsg(valueOf.booleanValue()));
            return this.zagruzPotok;
        }
        if (valueOf.booleanValue()) {
            str = "Не могу скачать файл, нужен Интернет";
        } else {
            str = "Аят " + i2 + " (чтец ... ) нет на SD\nи нет Интернета (скачать)";
        }
        showToast(str);
        state_PAUSE();
        return null;
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onDowloadComplite(Integer num) {
        vSendBroadcast(702, -1);
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onProgress(Long... lArr) {
        vSendBroadcast(701, (int) lArr[0].longValue());
    }

    @Override // ing.galgaev.quran.intrface.DownloadSteps
    public void onCancelled() {
        vSendBroadcast(702, -1);
    }

    private String makeLoadMsg(boolean z) {
        if (z) {
            return "Дополнительный Файл";
        }
        return "Загружаю аудио " + messWhatTextNow();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String messWhatTextNow() {
        int i = this.audioTextPlayer;
        return i == 1 ? Panel_Construction.BOOK_QURAN : i == 2 ? "Смыслы" : i == 3 ? "Толкование" : "";
    }

    private class MyTimerTask extends TimerTask {
        String msg = Quran_Audio_Service.EMPTY_MESSAGE;
        DownloadInetFile taskDownloading;

        MyTimerTask(Timer timer, DownloadInetFile downloadInetFile) {
            Quran_Audio_Service.this.timerDownloading = timer;
            this.taskDownloading = downloadInetFile;
        }

        /* JADX WARN: Removed duplicated region for block: B:11:0x0066  */
        /* JADX WARN: Removed duplicated region for block: B:14:0x006e  */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0129  */
        /* JADX WARN: Removed duplicated region for block: B:21:0x0075  */
        /* JADX WARN: Removed duplicated region for block: B:41:0x0068  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x0061  */
        /* JADX WARN: Removed duplicated region for block: B:8:0x005f  */
        @Override // java.util.TimerTask, java.lang.Runnable
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public void run() {
            /*
                Method dump skipped, instructions count: 315
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.service.Quran_Audio_Service.MyTimerTask.run():void");
        }
    }

    private boolean fileExist(int i) {
        File file = new File(vaiQURANdir + make_mp3_adress(this.posSura, i));
        if (!file.exists()) {
            this.fileChecker.deleteDatafromPref_FileRecovered(vaiQURANdir + make_mp3_adress(this.posSura, i));
            return false;
        }
        if (!fileSizeFull(file, i)) {
            return false;
        }
        Log.d("myLogs", "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean fileSizeFull(File file, int i) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_mp3_adress(this.posSura, i)) <= -1) {
            return true;
        }
        Log.d("myLogs", make_mp3_adress(this.posSura, i) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
        return false;
    }

    private Uri makeURI(int i, int i2) {
        return Uri.fromFile(new File(vaiQURANdir + make_mp3_adress(i, i2)));
    }

    public String getImyaChteca() {
        return this.konst.getImyaChteca(this.bez_interval, this.indx_Cthec);
    }

    public Uri getAyaUri() {
        if (fileExist(this.posAya)) {
            return makeURI(this.posSura, this.posAya);
        }
        return null;
    }

    void stopThread() {
        this.f5isanceledThreads = true;
        if (this.bez_interval) {
            Log.d("myLogs", "stopThread()");
            this.isStopAudioPotok = true;
            this.chetTimeShojdenii_NowPos_lastPos = 0;
        }
    }

    void setMpBack() {
        if ((!(this.mediaPlayer == null) && !(this.mediaPlayerState == 3)) && this.posAya > 0) {
            releaseBezintervalBufferMp();
            this.posAya--;
            startFirstPlay();
        }
    }

    public void setMpStop() {
        NotificationManager notificationManager = this.mNotificationManager;
        if (notificationManager != null) {
            notificationManager.cancel(4);
        }
        timerDownloadKill();
        releaseBezintervalBufferMp();
        stopDownloadTask();
        vSendBroadcast(6, -1);
        stop();
    }

    void setMpNext() {
        if ((this.mediaPlayer == null) || (this.mediaPlayerState == 3)) {
            return;
        }
        releaseBezintervalBufferMp();
        this.posAya++;
        if (this.posAya > this.kol_ayatov[this.posSura - 1]) {
            this.posAya = 1;
        }
        startFirstPlay();
    }

    void setMpPlayPause() {
        Log.d("myLogs", "set Mp Play Pause()");
        int i = this.mediaPlayerState;
        if (i == 1) {
            mpSetPause();
        } else if (i == 2) {
            mpSetPlay();
        } else {
            if (i != 3) {
                return;
            }
            showToast("...");
        }
    }

    private void mpSetPlay() {
        if (this.isSomeChanged_bezInterval) {
            this.isSomeChanged_bezInterval = false;
            releaseBezintervalBufferMp();
            startFirstPlay();
            return;
        }
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            if (mediaPlayer.isPlaying()) {
                return;
            }
            this.mediaPlayer.start();
            state_PLAY();
            if (this.bez_interval) {
                startThreadWait_OneAya_End();
                return;
            }
            return;
        }
        startFirstPlay();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void mpSetPause() {
        if (this.mediaPlayer != null) {
            pauseNotification();
            if (this.mediaPlayer.isPlaying()) {
                this.mediaPlayer.pause();
                state_PAUSE();
            }
            if (this.bez_interval) {
                stopThread();
            }
        }
    }

    private void stopDownloadTask() {
        DownloadInetFile downloadInetFile = this.zagruzPotok;
        if (downloadInetFile != null) {
            downloadInetFile.cancel(false);
        }
    }

    private void state_PLAY() {
        Log.d("myLogs", "state_PLAY");
        if (this.mediaPlayerState != 1) {
            this.mediaPlayerState = 1;
            vSendBroadcast(1, -1);
            updateNotification();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PAUSE() {
        Log.d("myLogs", "state_PAUSE");
        this.mediaPlayerState = 2;
        vSendBroadcast(2, -1);
        pauseNotification();
    }

    private void state_END() {
        Log.d("myLogs", "state_END");
        this.mediaPlayerState = 2;
        vSendBroadcast(9, -1);
        pauseNotification();
    }

    public void vSendBroadcast(int i, int i2) {
        Intent intent = this.intentBroadcast;
        if (intent != null) {
            intent.putExtra("status", i);
            this.intentBroadcast.putExtra("result", i2);
            sendBroadcast(this.intentBroadcast);
        }
    }

    public void vSendBroadcastWithMessage(int i, String str) {
        Intent intent = this.intentBroadcast;
        if (intent != null) {
            intent.putExtra("status", i);
            this.intentBroadcast.putExtra("message", str);
            sendBroadcast(this.intentBroadcast);
        }
    }

    private void visualChangesLV(int i, int i2) {
        this.intentBroadcast.putExtra("status", 11);
        this.intentBroadcast.putExtra("result", i2);
        this.intentBroadcast.putExtra(BR_RESULT_TWO, i);
        this.intentBroadcast.putExtra("MP_TEXT_PLAYING", this.bez_interval ? this.audioTextPlayer : 1);
        sendBroadcast(this.intentBroadcast);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PREPARING() {
        state_PLAY();
        this.mediaPlayerState = 3;
    }

    public void PlayNewPOSITION(int i, int i2) {
        Log.d("myLogs", "PlayNewPOSITION()");
        if (this.bez_interval) {
            releaseBezintervalBufferMp();
        } else {
            releaseNowPlayMP();
        }
        this.posSura = i;
        this.posAya = i2;
        sPrefLoad();
        startFirstPlay();
    }

    public void timerDownloadKill() {
        if (this.timerDownloading != null) {
            Log.d("myLogs", "timerDownloadKill() timerDownloading  есть - обнуляем");
            this.timerDownloading.cancel();
            this.timerDownloading.purge();
            this.timerDownloading = null;
        }
    }

    public void releaseNowPlayMP() {
        this.mMediaSessionCompat.setActive(false);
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
    }

    public void releaseOldMP() {
        Log.d("myLogs", "--- Интервальный режим Очищаем ресурсы отыгранного аята Перед след.");
        MediaPlayer mediaPlayer = this.mediaPlayerToRelease;
        if (mediaPlayer != null) {
            try {
                mediaPlayer.reset();
                this.mediaPlayerToRelease.release();
                this.mediaPlayerToRelease = null;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    public void killPlayer() {
        vSendBroadcast(6, -1);
        timerDownloadKill();
        releaseBezintervalBufferMp();
        releaseOldMP();
        stopDownloadTask();
        releaseMPresource(this.mediaPrepareNextAya);
        this.mediaPrepareNextAya = null;
        stop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void releaseBezintervalBufferMp() {
        MediaSessionCompat mediaSessionCompat = this.mMediaSessionCompat;
        if (mediaSessionCompat != null) {
            mediaSessionCompat.setActive(false);
        }
        stopThread();
        removeAudioFX();
        Log.d("myLogs", "releaseBezintervalBufferMp() ");
        releaseMPresource(this.mediaPlayerQURAN);
        this.mediaPlayerQURAN = null;
        releaseMPresource(this.mediaPlayerTranslate);
        this.mediaPlayerTranslate = null;
        releaseMPresource(this.mediaPlayerTafsir);
        this.mediaPlayerTafsir = null;
        releaseMPresource(this.mediaPlayer);
        this.mediaPlayer = null;
        this.audioTextPlayer = 0;
        this.chek_first_request_to_different_audio = 1;
        this.skolkoTextovOdnogoLV_Proigrano = 0;
        DB_Timings dB_Timings = this.timeDB;
        if (dB_Timings != null) {
            dB_Timings.close();
        }
    }

    private void removeAudioFX() {
        if (this.isReverbQuranEND & (this.softReverbOutThread != null)) {
            this.softReverbOutThread.interrupt();
        }
        EnvironmentalReverb environmentalReverb = this.eReverbALL;
        if (environmentalReverb != null) {
            environmentalReverb.release();
            this.eReverbALL = null;
        }
        EnvironmentalReverb environmentalReverb2 = this.eReverbEND;
        if (environmentalReverb2 != null) {
            environmentalReverb2.release();
            this.eReverbEND = null;
        }
    }

    private void releaseMPresource(MediaPlayer mediaPlayer) {
        if (mediaPlayer != null) {
            try {
                mediaPlayer.stop();
                mediaPlayer.reset();
                mediaPlayer.release();
            } catch (IllegalArgumentException unused) {
                Log.d("myLogs", "releaseMPresource IllegalArgumentException");
            } catch (IllegalStateException unused2) {
                Log.d("myLogs", "releaseMPresource IllegalStateException");
            } catch (SecurityException unused3) {
                Log.d("myLogs", "releaseMPresource SecurityException");
            }
        }
    }

    public void setNewPOZPlay(int i, int i2) {
        Log.d("myLogs", "Quran Audio Service setNewPOZPlay");
        this.chtecaNEmenyali = false;
        if (this.posSura != i) {
            this.posSura = i;
            this.posAya = i2;
            Log.d("myLogs", "resumePlayer Аят " + i2);
            bez_intervalResumePlayer();
        }
    }

    private void resumePanel() {
        if (this.mediaPlayer == null) {
            vSendBroadcast(12, -1);
        }
    }

    private void bez_intervalResumePlayer() {
        if (this.bez_interval) {
            this.posAya++;
            Log.d("myLogs", "bez_intervalResumePlayer()");
            stopThread();
            timerDownloadKill();
            this.chek_first_request_to_different_audio = 1;
            this.audioTextPlayer = 0;
            MediaPlayer mediaPlayer = this.mediaPlayer;
            if (mediaPlayer == null || !mediaPlayer.isPlaying()) {
                return;
            }
            releaseBezintervalBufferMp();
            this.mediaPlayer = null;
            startFirstPlay();
        }
    }

    public void someChanged() {
        Log.d("myLogs", " → ПЛЕЕР -  someChanged() - ОБНОВЛЯЕМ ПОЛЯ  ");
        removeAudioFX();
        sPrefLoad();
        this.chtecaNEmenyali = false;
        this.isSomeChanged_bezInterval = true;
    }

    public void pathFolderChanged() {
        Log.d("myLogs", "ПЛЕЕР ListMiX Изменили место Хранения файлов");
        vaiQURANdir = VaiFolder.getPath_vaiQuran(this.ctx);
    }

    public void setNewVolumeQuran(float f) {
        this.volumeQuran = f;
        if (this.audioTextPlayer == 1) {
            this.mediaPlayer.setVolume(f, f);
        }
    }

    public void setNewVolumeTafsir(float f) {
        this.volumeTafsir = f;
        if (this.audioTextPlayer == 3) {
            this.mediaPlayer.setVolume(f, f);
        }
    }

    public void setNewVolumePerevod(float f) {
        this.volumePerevod = f;
        if (this.audioTextPlayer == 2) {
            this.mediaPlayer.setVolume(f, f);
        }
    }

    private void chtecKorana_DIR() {
        File file = new File(vaiQURANdir, this.chtecKorana_papk);
        if (file.exists()) {
            return;
        }
        file.mkdirs();
    }

    private boolean juzeChanged() {
        if (this.audioTextPlayer != 2) {
            return false;
        }
        int juze_number = this.konst.juze_number(this.posSura, this.posAya + 1);
        if (this.lastJuzeNum == juze_number) {
            this.lastJuzeNum = juze_number;
            return false;
        }
        Log.d("myLogs", (this.posAya + 1) + "juzeChanged - - " + juze_number);
        this.lastJuzeNum = juze_number;
        return true;
    }

    private String juze_mp3_adress(int i, int i2) {
        String str;
        int juze_number = this.konst.juze_number(i, i2);
        if (juze_number < 10) {
            str = "0" + juze_number;
        } else {
            str = "" + juze_number;
        }
        return "juz" + str + MP3;
    }

    private boolean tafsirFileChanged() {
        if (this.audioTextPlayer != 3) {
            return false;
        }
        String tafsirMp3FileName = getTafsirMp3FileName(this.posSura, this.posAya + 1);
        if (tafsirMp3FileName.equals(this.lastTafsirFileName)) {
            this.lastTafsirFileName = tafsirMp3FileName;
            return false;
        }
        Log.d("myLogs", (this.posAya + 1) + "tafsirChanged - - " + tafsirMp3FileName);
        this.lastTafsirFileName = tafsirMp3FileName;
        return true;
    }

    private String getTafsirMp3FileName(int i, int i2) {
        if (this.transTafsirTextVer.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD)) {
            return tafsir_mp3_adress(i, i2);
        }
        return tafsir_new_mp3_adress(i, i2);
    }

    private String tafsir_mp3_adress(int i, int i2) {
        if ((i < 60) & (i > 1)) {
            String tafsirFile_number = this.konst.tafsirFile_number(i, i2);
            PlayQuran_Constant playQuran_Constant = this.konst;
            if (tafsirFile_number.equals(PlayQuran_Constant.SIMPLE_ADR)) {
                return xxx_or_yyyxxx_mp3_file(i, i2);
            }
            return tafsirFile_number + MP3;
        }
        return xxx_or_yyyxxx_mp3_file(i, i2);
    }

    private String tafsir_new_mp3_adress(int i, int i2) {
        if ((i < 60) & (i > 1)) {
            PlayQuran_Constant playQuran_Constant = this.konst;
            String tafsir_NEW_File_number = PlayQuran_Constant.tafsir_NEW_File_number(i, i2);
            PlayQuran_Constant playQuran_Constant2 = this.konst;
            if (tafsir_NEW_File_number.equals(PlayQuran_Constant.SIMPLE_ADR)) {
                return xxx_or_yyyxxx_mp3_file(i, i2);
            }
            return tafsir_NEW_File_number + MP3;
        }
        return xxx_or_yyyxxx_mp3_file(i, i2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String make_mp3_adress(int i, int i2) {
        String str;
        boolean z = this.bez_interval;
        if (z) {
            int i3 = this.audioTextPlayer;
            if (i3 == 1) {
                if (this.isNiceReadMode) {
                    return this.chtecKorana_papk + "/" + xxx_or_yyyxxx_mp3_file(i, i2);
                }
                if (this.isStarDynamChtech) {
                    this.chtecKorana_papk = this.lastBezIntervalQuranChtec;
                } else {
                    this.chtecKorana_papk = getActualChtec();
                }
                str = this.chtecKorana_papk + "/" + xxx_or_yyyxxx_mp3_file(i, i2);
            } else if (i3 != 2) {
                if (i3 == 3) {
                    if (this.transTafsirTextVer.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD)) {
                        this.chtecKorana_papk = DIR_RU_OLD_TAFSIR;
                        str = "tafsir_saadi/" + tafsir_mp3_adress(i, i2);
                    } else {
                        this.chtecKorana_papk = DIR_RU_NEW_TAFSIR;
                        str = "tafsir_saadi_new/" + tafsir_new_mp3_adress(i, i2);
                    }
                }
                str = null;
            } else if (this.translateTextVer.equals(AudioDlg_Activity.TEXT_TRANSLATE_OLD)) {
                this.chtecKorana_papk = DIR_RU_OLD_SMISLI;
                str = "russian_quran_mp3/" + juze_mp3_adress(i, i2);
            } else {
                this.chtecKorana_papk = DIR_RU_NEW_SMISLI;
                str = "russianew_quran_mp3/" + xxx_or_yyyxxx_mp3_file(i, i2);
            }
        } else {
            if ((!z) | (this.audioTextPlayer == 1)) {
                str = this.chtecKorana_papk + "/" + xxx_or_yyyxxx_mp3_file(i, i2);
            }
            str = null;
        }
        Log.d("myLogs", "******* chtecSwitcher - - " + str);
        return str;
    }

    private String getActualChtec() {
        if (this.qiraatQuranVer == 6) {
            this.kol_ayatov = KoranResInst.getInstance(this.ctx).getKol_aya_v_surah_mushaf6();
            this.bez_interval = true;
            this.isGoToNextSura = true;
            this.isStarDynamChtech = false;
            this.isAutoChtecIntervalMode = false;
            this.chtecKorana_papk = AudioDlg_Activity.QIRAAT_WARSH_CHTEC_HADDAD;
            this.indx_Cthec = 26;
            this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
            this.play_Translate = false;
            this.play_Tafsir = false;
            return AudioDlg_Activity.QIRAAT_WARSH_CHTEC_HADDAD;
        }
        return this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL);
    }

    private String xxx_or_yyyxxx_mp3_file(int i, int i2) {
        String valueOf;
        String str = null;
        if ((i > 9) && (i <= 99)) {
            valueOf = "0" + i;
        } else if (i <= 9) {
            valueOf = "00" + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        if (this.bez_interval) {
            str = "";
        } else {
            if ((i2 <= 99) && (i2 > 9)) {
                str = "0" + i2;
            } else if (i2 > 99) {
                str = String.valueOf(i2);
            } else if (i2 <= 9) {
                str = "00" + i2;
            }
        }
        return valueOf + str + MP3;
    }

    private boolean starsChtechi() {
        int size;
        if (((!this.isStarDynamChtech) || (this.audioTextPlayer != 1)) || (size = this.stars.size()) < 2) {
            return false;
        }
        int intValue = Integer.valueOf(((String[]) this.stars.toArray(new String[size]))[new Random().nextInt(size)]).intValue();
        String str = this.konst.chteci_values_bezinterval[intValue];
        if (str.equals(this.lastBezIntervalQuranChtec)) {
            return false;
        }
        this.indx_Cthec = intValue;
        this.chtecKorana_papk = str;
        this.lastBezIntervalQuranChtec = str;
        stopThread();
        releaseMPresource(this.mediaPlayerQURAN);
        this.mediaPlayerQURAN = null;
        startOneObject();
        return true;
    }

    private String dbPathMaker(String str) {
        String str2 = vaiQURANdir + str + "/" + this.konst.chteci_DB_names[this.indx_Cthec] + ".db";
        Log.d("myLogs", "Адрес базы Данных - " + str2);
        return str2;
    }

    private String generateURL(int i, int i2) {
        Log.d("myLogs", "generateURL()");
        if (this.bez_interval) {
            int i3 = this.audioTextPlayer;
            if (i3 == 1) {
                String str = URL_BEZINT_QURANICAUDIO + make_mp3_adress(i, i2);
                if (this.chtecKorana_papk.equals(AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL)) {
                    str = URL_QURAN_BEZINT_INK + make_mp3_adress(i, i2);
                }
                int i4 = this.indx_Cthec;
                PlayQuran_Constant playQuran_Constant = this.konst;
                if (!(this.indx_Cthec == -1) && !(i4 > 23)) {
                    return str;
                }
                return URL_QURAN_BEZINT_INK + make_mp3_adress(i, i2);
            }
            if (i3 == 2) {
                if (this.translateTextVer.equals(AudioDlg_Activity.TEXT_TRANSLATE_OLD)) {
                    return URL_TRANS_OLD_JUZE + juze_mp3_adress(i, i2);
                }
                return URL_TRANS_MUSULMANIN_COM + xxx_or_yyyxxx_mp3_file(i, i2);
            }
            if (i3 != 3) {
                return null;
            }
            if (this.transTafsirTextVer.equals(AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD)) {
                String str2 = URL_OLD_TAFSIR + tafsir_mp3_adress(i, i2);
                if (i != 15) {
                    return str2;
                }
                return URL_NEW_TAFSIR + tafsir_mp3_adress(i, i2);
            }
            return URL_NEW_TAFSIR + tafsir_new_mp3_adress(i, i2);
        }
        return URL_EVERYAYA_INK + make_mp3_adress(i, i2);
    }

    private void setVirtualizationFX(String str) {
        char c;
        int hashCode = str.hashCode();
        if (hashCode == -1708616343) {
            if (str.equals(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TRANSLATE)) {
                c = 1;
            }
            c = 65535;
        } else if (hashCode != -168135576) {
            if (hashCode == 2070622486 && str.equals(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_QUARN)) {
                c = 0;
            }
            c = 65535;
        } else {
            if (str.equals(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TAFSIR)) {
                c = 2;
            }
            c = 65535;
        }
        if (c == 0) {
            if (this.sPref.getBoolean(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_QUARN, false) & this.play_Quran.booleanValue()) {
                int i = this.sPref.getInt(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_QURAN, DialogSoundFX.VRTL_DEF_VALUES[0]);
                MediaPlayer mediaPlayer = this.mediaPlayerQURAN;
                if (mediaPlayer != null) {
                    this.virtualizerQuran = new Virtualizer(0, mediaPlayer.getAudioSessionId());
                    this.virtualizerQuran.setEnabled(true);
                    this.virtualizerQuran.setStrength((short) i);
                    return;
                }
                return;
            }
            Virtualizer virtualizer = this.virtualizerQuran;
            if (virtualizer != null) {
                virtualizer.release();
                this.virtualizerQuran = null;
                return;
            }
            return;
        }
        if (c == 1) {
            if (this.sPref.getBoolean(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TRANSLATE, false) & this.play_Translate.booleanValue()) {
                int i2 = this.sPref.getInt(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TRANSLATE, DialogSoundFX.VRTL_DEF_VALUES[0]);
                MediaPlayer mediaPlayer2 = this.mediaPlayerTranslate;
                if (mediaPlayer2 != null) {
                    this.rusVirtualizer = new Virtualizer(0, mediaPlayer2.getAudioSessionId());
                    this.rusVirtualizer.setEnabled(true);
                    this.rusVirtualizer.setStrength((short) i2);
                    return;
                }
                return;
            }
            Virtualizer virtualizer2 = this.rusVirtualizer;
            if (virtualizer2 != null) {
                virtualizer2.release();
                this.rusVirtualizer = null;
                return;
            }
            return;
        }
        if (c != 2) {
            return;
        }
        if (this.sPref.getBoolean(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_TAFSIR, false) & this.play_Tafsir.booleanValue()) {
            int i3 = this.sPref.getInt(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_TAFSIR, DialogSoundFX.VRTL_DEF_VALUES[0]);
            if (this.mediaPlayerTafsir != null) {
                Log.d("myLogs", " isONvirTafs & play_Tafsir  ");
                this.tafVirtualizer = new Virtualizer(0, this.mediaPlayerTafsir.getAudioSessionId());
                this.tafVirtualizer.setEnabled(true);
                this.tafVirtualizer.setStrength((short) i3);
                return;
            }
            return;
        }
        Virtualizer virtualizer3 = this.tafVirtualizer;
        if (virtualizer3 != null) {
            virtualizer3.release();
            this.tafVirtualizer = null;
        }
    }

    private void setEqualizerFX(String str) {
        char c;
        int i = this.sPref.getInt(DialogSoundFX.FX_EQUALIZER_BANDS_COUNT, 1);
        int hashCode = str.hashCode();
        if (hashCode == 332393311) {
            if (str.equals(DialogSoundFX.FX_EQUALIZER_ON_OFF_TAFSIR)) {
                c = 2;
            }
            c = 65535;
        } else if (hashCode != 1715971858) {
            if (hashCode == 1948221247 && str.equals(DialogSoundFX.FX_EQUALIZER_ON_OFF_QURAN)) {
                c = 0;
            }
            c = 65535;
        } else {
            if (str.equals(DialogSoundFX.FX_EQUALIZER_ON_OFF_TRANSLATE)) {
                c = 1;
            }
            c = 65535;
        }
        if (c == 0) {
            if (this.sPref.getBoolean(DialogSoundFX.FX_EQUALIZER_ON_OFF_QURAN, false) & this.play_Quran.booleanValue()) {
                MediaPlayer mediaPlayer = this.mediaPlayerQURAN;
                if (mediaPlayer != null) {
                    this.mEqualizer = new Equalizer(0, mediaPlayer.getAudioSessionId());
                    this.mEqualizer.setEnabled(true);
                    for (short s = 0; s < i; s = (short) (s + 1)) {
                        this.mEqualizer.setBandLevel(s, (short) this.sPref.getInt(((int) s) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_QURAN, 0));
                    }
                    return;
                }
                return;
            }
            Equalizer equalizer = this.mEqualizer;
            if (equalizer != null) {
                equalizer.release();
                this.mEqualizer = null;
                return;
            }
            return;
        }
        if (c == 1) {
            if (this.sPref.getBoolean(DialogSoundFX.FX_EQUALIZER_ON_OFF_TRANSLATE, false) & this.play_Translate.booleanValue()) {
                MediaPlayer mediaPlayer2 = this.mediaPlayerTranslate;
                if (mediaPlayer2 != null) {
                    this.transEqualizer = new Equalizer(0, mediaPlayer2.getAudioSessionId());
                    this.transEqualizer.setEnabled(true);
                    for (short s2 = 0; s2 < i; s2 = (short) (s2 + 1)) {
                        this.transEqualizer.setBandLevel(s2, (short) this.sPref.getInt(((int) s2) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TRANSLATE, 0));
                    }
                    return;
                }
                return;
            }
            Equalizer equalizer2 = this.transEqualizer;
            if (equalizer2 != null) {
                equalizer2.release();
                this.transEqualizer = null;
                return;
            }
            return;
        }
        if (c != 2) {
            return;
        }
        if (this.sPref.getBoolean(DialogSoundFX.FX_EQUALIZER_ON_OFF_TAFSIR, false) & this.play_Tafsir.booleanValue()) {
            if (this.mediaPlayerTafsir != null) {
                Log.d("myLogs", " isONequalTafs & play_Tafsir  ");
                this.tafsEqualizer = new Equalizer(0, this.mediaPlayerTafsir.getAudioSessionId());
                this.tafsEqualizer.setEnabled(true);
                for (short s3 = 0; s3 < i; s3 = (short) (s3 + 1)) {
                    this.tafsEqualizer.setBandLevel(s3, (short) this.sPref.getInt(((int) s3) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TAFSIR, 0));
                }
                return;
            }
            return;
        }
        Equalizer equalizer3 = this.tafsEqualizer;
        if (equalizer3 != null) {
            equalizer3.release();
            this.tafsEqualizer = null;
        }
    }

    private void setNewEqualizerFreqValue(String str) {
        short shortValue = Short.valueOf(str.substring(0, str.indexOf(DialogSoundFX.EQUALIZER_BAND))).shortValue();
        if (str.contains(DialogSoundFX.FX_QURAN)) {
            Equalizer equalizer = this.mEqualizer;
            if (equalizer != null) {
                equalizer.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_QURAN, 0));
            }
            StringBuilder sb = new StringBuilder();
            sb.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb.append((int) shortValue);
            sb.append(" = ");
            sb.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            Log.d("myLogs", sb.toString());
        }
        if (str.contains(DialogSoundFX.FX_TRANSLATE)) {
            Equalizer equalizer2 = this.transEqualizer;
            if (equalizer2 != null) {
                equalizer2.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TRANSLATE, 0));
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb2.append((int) shortValue);
            sb2.append(" = ");
            sb2.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            Log.d("myLogs", sb2.toString());
        }
        if (str.contains(DialogSoundFX.FX_TAFSIR)) {
            Equalizer equalizer3 = this.tafsEqualizer;
            if (equalizer3 != null) {
                equalizer3.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundFX.EQUALIZER_BAND + DialogSoundFX.FX_TAFSIR, 0));
            }
            StringBuilder sb3 = new StringBuilder();
            sb3.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb3.append((int) shortValue);
            sb3.append(" = ");
            sb3.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            Log.d("myLogs", sb3.toString());
        }
    }

    private void reverbationIn_NiceRaed_END(MediaPlayer mediaPlayer, boolean z) {
        EnvironmentalReverb environmentalReverb = new EnvironmentalReverb(0, 0);
        environmentalReverb.setDecayHFRatio((short) 2000);
        environmentalReverb.setDecayTime(20000);
        environmentalReverb.setDensity((short) 1000);
        environmentalReverb.setRoomLevel((short) 0);
        environmentalReverb.setDiffusion((short) 0);
        environmentalReverb.setReverbLevel((short) -9000);
        environmentalReverb.setReverbDelay(100);
        environmentalReverb.setEnabled(false);
        mediaPlayer.attachAuxEffect(environmentalReverb.getId());
        mediaPlayer.setAuxEffectSendLevel(0.6f);
        reverChangeInEndRealTime(mediaPlayer, environmentalReverb);
    }

    private void reverbation_ALL_Aya(MediaPlayer mediaPlayer, boolean z) {
        EnvironmentalReverb environmentalReverb = this.eReverbALL;
        MediaPlayer mediaPlayer2 = this.mediaPlayerQURAN;
        if (mediaPlayer2 == null) {
            return;
        }
        if (!this.isSoftVolume_IN) {
            mediaPlayer2.setVolume(getMaxVolume(), getMaxVolume());
        } else {
            mediaPlayer2.setVolume(0.1f, 0.1f);
        }
        if (this.isReverbBindSession) {
            this.eReverbALL = new EnvironmentalReverb(1, mediaPlayer.getAudioSessionId());
        } else {
            this.eReverbALL = new EnvironmentalReverb(1, 0);
        }
        Log.d("myLogs", " reverbation_ALL_Aya  ");
        this.eReverbALL.setDecayHFRatio((short) this.rvbFx_Filtr);
        this.eReverbALL.setDecayTime(this.rvbFx_Decay);
        this.eReverbALL.setDensity((short) this.rvbFx_Density);
        this.eReverbALL.setRoomLevel((short) this.rvbFx_Room);
        this.eReverbALL.setDiffusion((short) this.rvbFx_Diffusion);
        this.eReverbALL.setReflectionsLevel((short) this.rvbFx_lvl_reflect);
        this.eReverbALL.setReflectionsDelay(this.rvbFx_delay_reflect);
        this.eReverbALL.setReverbLevel((short) this.rvbFx_lvl_reverb);
        this.eReverbALL.setReverbDelay(this.rvbFx_delay_reverb);
        this.eReverbALL.setEnabled(z);
        mediaPlayer.attachAuxEffect(this.eReverbALL.getId());
        mediaPlayer.setAuxEffectSendLevel(this.rvbFx_level);
    }

    private void reverbationIn_Aya_END(MediaPlayer mediaPlayer, boolean z) {
        if (this.mediaPlayerQURAN == null) {
            return;
        }
        if (this.isReverbBindSession) {
            this.eReverbEND = new EnvironmentalReverb(1, mediaPlayer.getAudioSessionId());
        } else {
            this.eReverbEND = new EnvironmentalReverb(1, 0);
        }
        try {
            this.eReverbEND.setDecayHFRatio((short) 1150);
            this.eReverbEND.setDecayTime(5500);
            this.eReverbEND.setDensity((short) 1000);
            this.eReverbEND.setRoomLevel((short) 0);
            this.eReverbEND.setDiffusion((short) 0);
            this.eReverbEND.setReverbLevel((short) -9000);
            this.eReverbEND.setReverbDelay(0);
            this.eReverbEND.setEnabled(false);
            mediaPlayer.attachAuxEffect(this.eReverbEND.getId());
            mediaPlayer.setAuxEffectSendLevel(0.3f);
            reverChangeInEndRealTime(mediaPlayer, this.eReverbEND);
        } catch (UnsupportedOperationException unused) {
            showToast("Ошибка Реверберации (перезапустите плеер или отключите Эхо в настройках)");
            EnvironmentalReverb environmentalReverb = this.eReverbEND;
            if (environmentalReverb != null) {
                environmentalReverb.release();
            }
        }
    }

    public synchronized void reverChangeInEndRealTime(MediaPlayer mediaPlayer, final EnvironmentalReverb environmentalReverb) {
        this.rever = -8000;
        this.softReverbOutThread = new Thread(new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.11
            @Override // java.lang.Runnable
            public void run() {
                do {
                    try {
                        TimeUnit.MILLISECONDS.sleep(200L);
                        if (!Quran_Audio_Service.this.bez_interval) {
                            break;
                        }
                    } catch (IllegalStateException e) {
                        e.printStackTrace();
                        return;
                    } catch (InterruptedException e2) {
                        e2.printStackTrace();
                        return;
                    } catch (UnsupportedOperationException e3) {
                        e3.printStackTrace();
                        return;
                    }
                } while (Quran_Audio_Service.this.getAyaCurrentPos() < Quran_Audio_Service.this.getDurationAya() - 2000);
                if (Quran_Audio_Service.this.bez_interval) {
                    environmentalReverb.setEnabled(true);
                    while (Quran_Audio_Service.this.rever < 0) {
                        Quran_Audio_Service.this.rever += 1000;
                        if (environmentalReverb != null) {
                            environmentalReverb.setReverbLevel((short) Quran_Audio_Service.this.rever);
                        }
                        Log.d("myLogs", "Ревербация " + Quran_Audio_Service.this.rever);
                        TimeUnit.MILLISECONDS.sleep(200L);
                    }
                }
            }
        });
        this.softReverbOutThread.start();
    }

    public int getDurationAya() {
        if (this.bez_interval) {
            return this.timingList.get(this.posAya).intValue() - this.timingList.get(this.posAya - 1).intValue();
        }
        return this.mediaPlayer.getDuration();
    }

    public int getAyaCurrentPos() {
        if (!mpIsPlaying()) {
            return -1;
        }
        if (this.bez_interval) {
            return this.mediaPlayer.getCurrentPosition() - this.timingList.get(this.posAya - 1).intValue();
        }
        return this.mediaPlayer.getCurrentPosition();
    }

    public boolean mpIsPlaying() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            return mediaPlayer.isPlaying();
        }
        return false;
    }

    public void sPrefLoadNiceRead() {
        this.sPref = getSharedPreferences(PlayQuran_Visual.QURAN_VISUAL_PLAYER_PREF, 0);
        this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
        this.isAutoChtecIntervalMode = false;
        this.stars = this.sPref.getStringSet(AudioDlg_Activity.STARTS_BEZiNTRVL, new LinkedHashSet());
        this.isStarDynamChtech = false;
        this.isGoToNextSura = false;
        this.isWaitSeeking = this.sPref.getBoolean("WaitWhileSeekPos", true);
        this.volumeQuran = 1.0f;
        this.play_Quran = true;
        this.play_Translate = false;
        this.play_Tafsir = false;
        this.isReverbQuranEND = true;
        this.isReverbQuranALL = false;
        this.isReverbBindSession = false;
    }

    public void sPrefLoad() {
        this.qiraatQuranVer = this.sPref.getInt(AudioDlg_Activity.QIRAAT_QURAN_VER, 1);
        this.bez_interval = this.sPref.getBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, true);
        this.verBasmalla = Integer.parseInt(this.sPref.getString(AudioDlg_Activity.VERSION_BASMALLA, "0"));
        if (this.bez_interval) {
            this.chtecKorana_papk = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL);
            this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
            this.indx_Cthec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL_INDX, 17);
            this.isAutoChtecIntervalMode = false;
            this.stars = this.sPref.getStringSet(AudioDlg_Activity.STARTS_BEZiNTRVL, new LinkedHashSet());
            this.translateTextVer = this.sPref.getString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE, AudioDlg_Activity.TEXT_TRANSLATE_OLD);
            this.transTafsirTextVer = this.sPref.getString(AudioDlg_Activity.SELECTED_TEXT_TRANSLATE_TAFSIR, AudioDlg_Activity.TEXT_TRANS_TAFSIR_OLD);
        } else {
            this.chtecKorana_papk = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
            this.indx_Cthec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17);
            this.isAutoChtecIntervalMode = this.sPref.getBoolean(AudioDlg_Activity.AUTO_INTERVAL_CHTEC, false);
            this.stars = this.sPref.getStringSet(AudioDlg_Activity.IZBRANNIE_CHTECI, new LinkedHashSet());
        }
        this.isStarDynamChtech = this.sPref.getBoolean(AudioDlg_Activity.PLAY_RANDOM_STARS, false);
        this.isGoToNextSura = this.sPref.getBoolean(AudioDlg_Activity.PLAY_AFTER_NEXT_SURA, false);
        this.isWaitSeeking = this.sPref.getBoolean("WaitWhileSeekPos", true);
        this.volumeQuran = this.sPref.getFloat(DialogSoundVolume.QURAN_VOLUME, 1.0f);
        this.volumePerevod = this.sPref.getFloat(DialogSoundVolume.TRANSLATE_VOLUME, 1.0f);
        this.volumeTafsir = this.sPref.getFloat(DialogSoundVolume.TAFSIR_VOLUME, 0.6f);
        this.rvbFx_level = this.sPref.getFloat(DialogSoundFX.FX_AUX_FX_LEVEL, DialogSoundFX.RVB_DEF_VALUES[0]);
        this.rvbFx_Filtr = this.sPref.getInt(DialogSoundFX.FX_HI_FILTR, DialogSoundFX.RVB_DEF_VALUES[1]);
        this.rvbFx_Decay = this.sPref.getInt(DialogSoundFX.FX_DECAY, DialogSoundFX.RVB_DEF_VALUES[2]);
        this.rvbFx_Density = this.sPref.getInt(DialogSoundFX.FX_DENSITY, DialogSoundFX.RVB_DEF_VALUES[3]);
        this.rvbFx_Room = this.sPref.getInt(DialogSoundFX.FX_ROOM, DialogSoundFX.RVB_DEF_VALUES[4]);
        this.rvbFx_Diffusion = this.sPref.getInt(DialogSoundFX.FX_DIFFUSION, DialogSoundFX.RVB_DEF_VALUES[5]);
        this.rvbFx_lvl_reflect = this.sPref.getInt(DialogSoundFX.FX_LVL_REFLECT, DialogSoundFX.RVB_DEF_VALUES[6]);
        this.rvbFx_delay_reflect = this.sPref.getInt(DialogSoundFX.FX_DELAY_REFLECT, DialogSoundFX.RVB_DEF_VALUES[7]);
        this.rvbFx_lvl_reverb = this.sPref.getInt(DialogSoundFX.FX_LVL_REVERB, DialogSoundFX.RVB_DEF_VALUES[8]);
        this.rvbFx_delay_reverb = this.sPref.getInt(DialogSoundFX.FX_DELAY_REVERB, DialogSoundFX.RVB_DEF_VALUES[9]);
        this.play_Quran = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.QURAN_ON_AUDIO, true));
        this.play_Translate = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.TRANSLATE_ON_AUDIO, true));
        this.play_Tafsir = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.TAFSIR_ON_AUDIO, true));
        this.isReverbQuranEND = this.sPref.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, false);
        this.isReverbQuranALL = this.sPref.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, false);
        this.isReverbBindSession = this.sPref.getBoolean(DialogSoundFX.FX_REVERB_BIND_SESSION, false);
        this.isReverbTranslate = this.sPref.getBoolean("reverb_OnOff_Translate", true);
        this.isSoftVolume_IN = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SOFT_IN, true);
        this.isSAWvolumeIn = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SAW_IN, true);
        this.timeCorrection = Integer.parseInt(this.sPref.getString("synchron_Audio", "0"));
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // android.content.SharedPreferences.OnSharedPreferenceChangeListener
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        Log.d("myLogs", "Quran_Audio_Service onSharedPreferenceChanged " + str);
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null && mediaPlayer.isPlaying()) {
            char c = 65535;
            switch (str.hashCode()) {
                case -1553775662:
                    if (str.equals(DialogSoundFX.FX_AUX_FX_LEVEL)) {
                        c = 3;
                        break;
                    }
                    break;
                case -1379113482:
                    if (str.equals(DialogSoundVolume.QURAN_VOLUME)) {
                        c = 2;
                        break;
                    }
                    break;
                case 264231816:
                    if (str.equals(DialogSoundVolume.TAFSIR_VOLUME)) {
                        c = 0;
                        break;
                    }
                    break;
                case 471398558:
                    if (str.equals(DialogSoundVolume.TRANSLATE_VOLUME)) {
                        c = 1;
                        break;
                    }
                    break;
                case 1579309174:
                    if (str.equals(DialogSoundFX.FX_ROOM)) {
                        c = 4;
                        break;
                    }
                    break;
            }
            if (c == 0) {
                setNewVolumeTafsir(sharedPreferences.getFloat(str, 0.6f));
                return;
            }
            if (c == 1) {
                setNewVolumePerevod(sharedPreferences.getFloat(str, 1.0f));
                return;
            }
            if (c == 2) {
                setNewVolumeQuran(sharedPreferences.getFloat(str, 1.0f));
                return;
            }
            if (c == 3) {
                setNewFxReverValue(sharedPreferences.getFloat(str, DialogSoundFX.RVB_DEF_VALUES[0]), DialogSoundFX.FX_AUX_FX_LEVEL);
                return;
            }
            if (c == 4) {
                setNewFxReverValue(sharedPreferences.getInt(str, DialogSoundFX.RVB_DEF_VALUES[4]), DialogSoundFX.FX_ROOM);
                return;
            }
            if (str.contains(DialogSoundFX.FX_VIRTUALIZER_ON_OFF_CommPref)) {
                setVirtualizationFX(str);
                return;
            }
            if (str.contains(DialogSoundFX.FX_VIRTUALIZER_STRENGTH_CommPref)) {
                setNewFxVirtValue(str);
                return;
            }
            if (str.contains(DialogSoundFX.FX_EQUALIZER_ON_OFF_CommPref)) {
                setEqualizerFX(str);
                return;
            }
            if (str.contains(DialogSoundFX.EQUALIZER_BAND)) {
                setNewEqualizerFreqValue(str);
                return;
            }
            if (str.equals(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL) | str.equals(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END)) {
                removeAudioFX();
                if (sharedPreferences.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_ALL, false)) {
                    this.isReverbQuranALL = true;
                    reverbation_ALL_Aya(this.bez_interval ? this.mediaPlayerQURAN : this.mediaPlayer, true);
                }
                if (sharedPreferences.getBoolean(DialogSoundFX.FX_QURAN_REVERB_ON_OFF_END, false)) {
                    this.isReverbQuranEND = true;
                    if ((this.bez_interval && this.isReverbQuranEND) && this.audioTextPlayer == 1 && kolichestvo_Vosproizvodimogo_AudioTexta() == 1) {
                        reverbationIn_Aya_END(this.mediaPlayerQURAN, true);
                        return;
                    }
                    return;
                }
                return;
            }
            if (str.equals(MenuF_Audio.DATA_PATH)) {
                pathFolderChanged();
                return;
            }
            someChanged();
        }
        MediaPlayer mediaPlayer2 = this.mediaPlayer;
        if (mediaPlayer2 != null && !mediaPlayer2.isPlaying()) {
            someChanged();
        }
        sPrefLoad();
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:0x002b, code lost:
    
        if (r4.eReverbALL == null) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x002d, code lost:
    
        r4.eReverbALL.setRoomLevel((short) r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:16:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:9:0x0026, code lost:
    
        if (r0 == 1) goto L17;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void setNewFxReverValue(float r5, java.lang.String r6) {
        /*
            r4 = this;
            r0 = -1
            int r1 = r6.hashCode()     // Catch: java.lang.UnsupportedOperationException -> L41
            r2 = -1553775662(0xffffffffa36343d2, float:-1.2320056E-17)
            r3 = 1
            if (r1 == r2) goto L1b
            r2 = 1579309174(0x5e225876, float:2.9245574E18)
            if (r1 == r2) goto L11
            goto L24
        L11:
            java.lang.String r1 = "fx_value_room"
            boolean r6 = r6.equals(r1)     // Catch: java.lang.UnsupportedOperationException -> L41
            if (r6 == 0) goto L24
            r0 = 1
            goto L24
        L1b:
            java.lang.String r1 = "fx_value_FX_Level"
            boolean r6 = r6.equals(r1)     // Catch: java.lang.UnsupportedOperationException -> L41
            if (r6 == 0) goto L24
            r0 = 0
        L24:
            if (r0 == 0) goto L35
            if (r0 == r3) goto L29
            goto L48
        L29:
            android.media.audiofx.EnvironmentalReverb r6 = r4.eReverbALL     // Catch: java.lang.UnsupportedOperationException -> L41
            if (r6 == 0) goto L48
            android.media.audiofx.EnvironmentalReverb r6 = r4.eReverbALL     // Catch: java.lang.UnsupportedOperationException -> L41
            int r5 = (int) r5     // Catch: java.lang.UnsupportedOperationException -> L41
            short r5 = (short) r5     // Catch: java.lang.UnsupportedOperationException -> L41
            r6.setRoomLevel(r5)     // Catch: java.lang.UnsupportedOperationException -> L41
            goto L48
        L35:
            android.media.audiofx.EnvironmentalReverb r6 = r4.eReverbALL     // Catch: java.lang.UnsupportedOperationException -> L41
            if (r6 == 0) goto L48
            r4.rvbFx_level = r5     // Catch: java.lang.UnsupportedOperationException -> L41
            android.media.MediaPlayer r6 = r4.mediaPlayerQURAN     // Catch: java.lang.UnsupportedOperationException -> L41
            r6.setAuxEffectSendLevel(r5)     // Catch: java.lang.UnsupportedOperationException -> L41
            goto L48
        L41:
            java.lang.String r5 = "myLogs"
            java.lang.String r6 = "Quran_Audio_Service FX ОШИБКА УСТАНОВКИ ЭФФЕКТА FX ОШИБКА УСТАНОВКИ ЭФФЕКТА FX ОШИБКА УСТАНОВКИ ЭФФЕКТА "
            ing.galgaev.quran.common.Log.d(r5, r6)
        L48:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.service.Quran_Audio_Service.setNewFxReverValue(float, java.lang.String):void");
    }

    /* JADX WARN: Code restructure failed: missing block: B:11:0x0037, code lost:
    
        if (r0 == 1) goto L28;
     */
    /* JADX WARN: Code restructure failed: missing block: B:12:0x0039, code lost:
    
        if (r0 == 2) goto L23;
     */
    /* JADX WARN: Code restructure failed: missing block: B:14:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:17:0x0042, code lost:
    
        if (r6.play_Tafsir.booleanValue() == false) goto L43;
     */
    /* JADX WARN: Code restructure failed: missing block: B:19:0x0046, code lost:
    
        if (r6.tafVirtualizer == null) goto L44;
     */
    /* JADX WARN: Code restructure failed: missing block: B:20:0x0048, code lost:
    
        r6.tafVirtualizer.setStrength((short) r6.sPref.getInt(r7, ing.galgaev.quran.dialog.DialogSoundFX.VRTL_DEF_VALUES[0]));
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:22:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:23:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:25:0x005f, code lost:
    
        if (r6.play_Translate.booleanValue() == false) goto L46;
     */
    /* JADX WARN: Code restructure failed: missing block: B:27:0x0063, code lost:
    
        if (r6.rusVirtualizer == null) goto L47;
     */
    /* JADX WARN: Code restructure failed: missing block: B:28:0x0065, code lost:
    
        r6.rusVirtualizer.setStrength((short) r6.sPref.getInt(r7, ing.galgaev.quran.dialog.DialogSoundFX.VRTL_DEF_VALUES[0]));
     */
    /* JADX WARN: Code restructure failed: missing block: B:29:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:30:?, code lost:
    
        return;
     */
    /* JADX WARN: Code restructure failed: missing block: B:31:?, code lost:
    
        return;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private void setNewFxVirtValue(java.lang.String r7) {
        /*
            r6 = this;
            r0 = -1
            int r1 = r7.hashCode()     // Catch: java.lang.UnsupportedOperationException -> L93
            r2 = -1657675277(0xffffffff9d31e1f3, float:-2.3542568E-21)
            r3 = 2
            r4 = 1
            r5 = 0
            if (r1 == r2) goto L2c
            r2 = 218750763(0xd09df2b, float:4.2485013E-31)
            if (r1 == r2) goto L22
            r2 = 625053638(0x25418fc6, float:1.6788794E-16)
            if (r1 == r2) goto L18
            goto L35
        L18:
            java.lang.String r1 = "Virtualizer_Strength_Translate"
            boolean r1 = r7.equals(r1)     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r1 == 0) goto L35
            r0 = 1
            goto L35
        L22:
            java.lang.String r1 = "Virtualizer_Strength_Tafsir"
            boolean r1 = r7.equals(r1)     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r1 == 0) goto L35
            r0 = 2
            goto L35
        L2c:
            java.lang.String r1 = "Virtualizer_Strength_Quran"
            boolean r1 = r7.equals(r1)     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r1 == 0) goto L35
            r0 = 0
        L35:
            if (r0 == 0) goto L76
            if (r0 == r4) goto L59
            if (r0 == r3) goto L3c
            goto L9a
        L3c:
            java.lang.Boolean r0 = r6.play_Tafsir     // Catch: java.lang.UnsupportedOperationException -> L93
            boolean r0 = r0.booleanValue()     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.tafVirtualizer     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.tafVirtualizer     // Catch: java.lang.UnsupportedOperationException -> L93
            android.content.SharedPreferences r1 = r6.sPref     // Catch: java.lang.UnsupportedOperationException -> L93
            int[] r2 = ing.galgaev.quran.dialog.DialogSoundFX.VRTL_DEF_VALUES     // Catch: java.lang.UnsupportedOperationException -> L93
            r2 = r2[r5]     // Catch: java.lang.UnsupportedOperationException -> L93
            int r7 = r1.getInt(r7, r2)     // Catch: java.lang.UnsupportedOperationException -> L93
            short r7 = (short) r7     // Catch: java.lang.UnsupportedOperationException -> L93
            r0.setStrength(r7)     // Catch: java.lang.UnsupportedOperationException -> L93
            goto L9a
        L59:
            java.lang.Boolean r0 = r6.play_Translate     // Catch: java.lang.UnsupportedOperationException -> L93
            boolean r0 = r0.booleanValue()     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.rusVirtualizer     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.rusVirtualizer     // Catch: java.lang.UnsupportedOperationException -> L93
            android.content.SharedPreferences r1 = r6.sPref     // Catch: java.lang.UnsupportedOperationException -> L93
            int[] r2 = ing.galgaev.quran.dialog.DialogSoundFX.VRTL_DEF_VALUES     // Catch: java.lang.UnsupportedOperationException -> L93
            r2 = r2[r5]     // Catch: java.lang.UnsupportedOperationException -> L93
            int r7 = r1.getInt(r7, r2)     // Catch: java.lang.UnsupportedOperationException -> L93
            short r7 = (short) r7     // Catch: java.lang.UnsupportedOperationException -> L93
            r0.setStrength(r7)     // Catch: java.lang.UnsupportedOperationException -> L93
            goto L9a
        L76:
            java.lang.Boolean r0 = r6.play_Quran     // Catch: java.lang.UnsupportedOperationException -> L93
            boolean r0 = r0.booleanValue()     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.virtualizerQuran     // Catch: java.lang.UnsupportedOperationException -> L93
            if (r0 == 0) goto L9a
            android.media.audiofx.Virtualizer r0 = r6.virtualizerQuran     // Catch: java.lang.UnsupportedOperationException -> L93
            android.content.SharedPreferences r1 = r6.sPref     // Catch: java.lang.UnsupportedOperationException -> L93
            int[] r2 = ing.galgaev.quran.dialog.DialogSoundFX.VRTL_DEF_VALUES     // Catch: java.lang.UnsupportedOperationException -> L93
            r2 = r2[r5]     // Catch: java.lang.UnsupportedOperationException -> L93
            int r7 = r1.getInt(r7, r2)     // Catch: java.lang.UnsupportedOperationException -> L93
            short r7 = (short) r7     // Catch: java.lang.UnsupportedOperationException -> L93
            r0.setStrength(r7)     // Catch: java.lang.UnsupportedOperationException -> L93
            goto L9a
        L93:
            java.lang.String r7 = "myLogs"
            java.lang.String r0 = "Quran_Audio_Service FX ОШИБКА УСТАНОВКИ ЭФФЕКТА FX ОШИБКА УСТАНОВКИ ЭФФЕКТА FX ОШИБКА УСТАНОВКИ ЭФФЕКТА "
            ing.galgaev.quran.common.Log.d(r7, r0)
        L9a:
            return
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.service.Quran_Audio_Service.setNewFxVirtValue(java.lang.String):void");
    }

    private void showNotification() {
        RemoteViews remoteViews = new RemoteViews(getPackageName(), R.layout.player_quran_status_bar);
        RemoteViews remoteViews2 = new RemoteViews(getPackageName(), R.layout.player_quran_status_bar_expanded);
        remoteViews.setViewVisibility(R.id.status_bar_icon, 0);
        remoteViews.setViewVisibility(R.id.status_bar_album_art, 8);
        remoteViews2.setImageViewBitmap(R.id.status_bar_album_art, PlayQuran_Constant.getDefaultPlayerIcon(this));
        Intent intent = new Intent(this, (Class<?>) Q_ListMiX.class);
        intent.setAction("ing.galgaev.quran.service.Quran_Audio_Service");
        intent.setFlags(268468224);
        PendingIntent activity = PendingIntent.getActivity(this, 0, intent, 0);
        Intent intent2 = new Intent(this, (Class<?>) Quran_Audio_Service.class);
        intent2.putExtra("MP_NEW_STATE", 4);
        PendingIntent service = PendingIntent.getService(this, 0, intent2, 0);
        Intent intent3 = new Intent(this, (Class<?>) Quran_Audio_Service.class);
        intent3.putExtra("MP_NEW_STATE", 7);
        PendingIntent service2 = PendingIntent.getService(this, 0, intent3, 0);
        Intent intent4 = new Intent(this, (Class<?>) Quran_Audio_Service.class);
        intent4.putExtra("MP_NEW_STATE", 4);
        PendingIntent service3 = PendingIntent.getService(this, 0, intent4, 0);
        Intent intent5 = new Intent(this, (Class<?>) Quran_Audio_Service.class);
        intent5.putExtra("MP_NEW_STATE", 6);
        PendingIntent service4 = PendingIntent.getService(this, 0, intent5, 0);
        remoteViews.setOnClickPendingIntent(R.id.status_bar_play, service2);
        remoteViews2.setOnClickPendingIntent(R.id.status_bar_play, service2);
        remoteViews.setOnClickPendingIntent(R.id.status_bar_next, service3);
        remoteViews2.setOnClickPendingIntent(R.id.status_bar_next, service3);
        remoteViews.setOnClickPendingIntent(R.id.status_bar_prev, service);
        remoteViews2.setOnClickPendingIntent(R.id.status_bar_prev, service);
        remoteViews.setOnClickPendingIntent(R.id.status_bar_collapse, service4);
        remoteViews2.setOnClickPendingIntent(R.id.status_bar_collapse, service4);
        remoteViews.setImageViewResource(R.id.status_bar_play, R.drawable.apollo_holo_dark_pause);
        remoteViews2.setImageViewResource(R.id.status_bar_play, R.drawable.apollo_holo_dark_pause);
        remoteViews.setTextViewText(R.id.status_bar_track_name, "Song Title");
        remoteViews2.setTextViewText(R.id.status_bar_track_name, "Song Title");
        remoteViews.setTextViewText(R.id.status_bar_artist_name, "Artist Name");
        remoteViews2.setTextViewText(R.id.status_bar_artist_name, "Artist Name");
        remoteViews2.setTextViewText(R.id.status_bar_album_name, "Album Name");
        this.nBuilder = new Notification.Builder(this).build();
        Notification notification = this.nBuilder;
        notification.contentView = remoteViews;
        notification.bigContentView = remoteViews2;
        notification.flags = 2;
        notification.icon = R.drawable.icon_last;
        notification.contentIntent = activity;
        startForeground(4, notification);
    }

    public Intent getAudioIntent(int i) {
        Intent intent = new Intent(this, (Class<?>) Quran_Audio_Service.class);
        intent.putExtra("MP_NEW_STATE", i);
        return intent;
    }

    private void createPendings() {
        this.appContext = getApplicationContext();
        Context context = this.appContext;
        this.settingsIntent = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) AudioDlg_Activity.class).putExtra(StartQuranMode.WHAT_QURAN_KEY, this.whatPlayer).addFlags(536870912), 134217728);
        this.previousIntent = PendingIntent.getService(this.appContext, 1, getAudioIntent(5), 134217728);
        this.nextIntent = PendingIntent.getService(this.appContext, 3, getAudioIntent(4), 134217728);
        this.pause_play_Intent = PendingIntent.getService(this.appContext, 2, getAudioIntent(7), 134217728);
        this.stopIntent = PendingIntent.getService(this.appContext, 4, getAudioIntent(6), 134217728);
    }

    void updateNotification() {
        if (this.isNotifError || this.isNiceReadMode) {
            return;
        }
        Context context = this.appContext;
        this.pi = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) Q_ListMiX.class).addFlags(268468224).putExtra("nomerSuri", this.posSura).putExtra("nomerAya", this.posAya - 1), 134217728);
        this.mNotificationBuilder.setContentText(this.sur_names_rus[this.posSura - 1] + " : " + this.posAya);
        this.mNotificationManager.notify(4, this.mNotificationBuilder.build());
    }

    void pauseNotification() {
        if (this.isNotifError || this.isNiceReadMode) {
            return;
        }
        this.mPausedNotificationBuilder.setContentText(this.sur_names_rus[this.posSura - 1] + " : " + this.posAya);
        this.mNotificationManager.notify(4, this.mPausedNotificationBuilder.build());
    }

    private void setUpAsForeground() {
        if (this.isNiceReadMode) {
            return;
        }
        createPendings();
        Context context = this.appContext;
        this.pi = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) Q_ListMiX.class).addFlags(268468224).putExtra("nomerSuri", this.posSura).putExtra("nomerAya", this.posAya - 1), 134217728);
        try {
            Bitmap decodeResource = BitmapFactory.decodeResource(getResources(), R.drawable.icon_last);
            int width = decodeResource.getWidth();
            int height = decodeResource.getHeight();
            ColorDrawable colorDrawable = new ColorDrawable(ContextCompat.getColor(this.appContext, R.color.white));
            Bitmap createBitmap = Bitmap.createBitmap(width * 2, height * 2, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            colorDrawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
            colorDrawable.draw(canvas);
            canvas.drawBitmap(decodeResource, width / 2, height / 2, (Paint) null);
            this.mNotificationIcon = createBitmap;
        } catch (OutOfMemoryError unused) {
        }
        try {
            if (this.mNotificationBuilder == null) {
                if (Build.VERSION.SDK_INT >= 26) {
                    NotificationChannel notificationChannel = new NotificationChannel(CHANEL_ID, this.name, 2);
                    notificationChannel.enableVibration(false);
                    this.mNotificationManager.createNotificationChannel(notificationChannel);
                }
                this.mNotificationBuilder = new NotificationCompat.Builder(this.appContext, CHANEL_ID);
                this.mNotificationBuilder.setSmallIcon(R.drawable.ic_stat_icon_notif).setColor(this.mNotificationColor).setOngoing(true).setContentTitle(getString(R.string.app_name)).setContentIntent(this.pi).setVisibility(1).addAction(R.drawable.ic_player_notif_back, "Назад", this.previousIntent).addAction(R.drawable.ic_player_notif_pause, "Пауза", this.pause_play_Intent).addAction(R.drawable.ic_player_notif_next, "Вперед", this.nextIntent).addAction(R.drawable.ic_player_notif_stop, "стоп", this.stopIntent).setShowWhen(false).setWhen(0L).setLargeIcon(this.mNotificationIcon).setStyle(new NotificationCompat.MediaStyle().setShowActionsInCompactView(0, 1, 2, 3).setMediaSession(this.mMediaSessionCompat.getSessionToken()));
            }
            this.mNotificationBuilder.setTicker("Хвала Аллаху");
            this.mNotificationBuilder.setContentText("Хвала Аллаху");
            if (this.mPausedNotificationBuilder == null) {
                this.mPausedNotificationBuilder = new NotificationCompat.Builder(this.appContext, CHANEL_ID);
                if (Build.VERSION.SDK_INT >= 26) {
                    NotificationChannel notificationChannel2 = new NotificationChannel(CHANEL_ID, this.name, 2);
                    notificationChannel2.enableVibration(false);
                    this.mNotificationManager.createNotificationChannel(notificationChannel2);
                }
                this.mPausedNotificationBuilder.setSmallIcon(R.drawable.ic_stat_icon_notif).setColor(this.mNotificationColor).setOngoing(true).setContentTitle(getString(R.string.app_name)).setContentIntent(this.pi).setVisibility(1).addAction(R.drawable.ic_player_notif_settings, Panel_Construction.SETTINGS, this.settingsIntent).addAction(R.drawable.ic_player_notif_play, getString(R.string.play), this.pause_play_Intent).addAction(R.drawable.ic_player_notif_stop, "стоп", this.stopIntent).setShowWhen(false).setWhen(0L).setLargeIcon(this.mNotificationIcon).setStyle(new NotificationCompat.MediaStyle().setShowActionsInCompactView(0, 1, 2).setMediaSession(this.mMediaSessionCompat.getSessionToken()));
            }
            this.mPausedNotificationBuilder.setTicker("Хвала Аллаху");
            this.mPausedNotificationBuilder.setContentText("Хвала Аллаху");
            if (Build.VERSION.SDK_INT >= 26) {
                this.mNotificationManager.notify(4, this.mNotificationBuilder.build());
            } else {
                startForeground(4, this.mNotificationBuilder.build());
            }
        } catch (NullPointerException e) {
            e.printStackTrace();
            this.isNotifError = true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showToast(final String str) {
        this.handler.post(new Runnable() { // from class: ing.galgaev.quran.service.Quran_Audio_Service.12
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(Quran_Audio_Service.this.ctx, str, 1).show();
            }
        });
    }
}
