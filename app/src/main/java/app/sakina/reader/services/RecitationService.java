package app.sakina.reader.services;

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
import androidx.media.session.MediaButtonReceiver;
import app.sakina.reader.ReaderApp;
import app.sakina.reader.SurahListScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.screens.MessageScreen;
import app.sakina.reader.core.QuranTextProvider;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PlayerConstants;
import app.sakina.reader.core.ImmersivePlayer;
import app.sakina.reader.core.StartQuranMode;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.storage.RecitationTimingsDb;
import app.sakina.reader.dialogs.DialogSoundEffects;
import app.sakina.reader.dialogs.DialogSoundVolume;
import app.sakina.reader.network.DownloadInternetFile;
import app.sakina.reader.network.FileIntegrityChecker;
import app.sakina.reader.contracts.DownloadSteps;
import app.sakina.reader.settings.SettingsAudio;
import app.sakina.reader.models.PanelLayout;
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

public class RecitationService extends MediaBrowserServiceCompat implements SharedPreferences.OnSharedPreferenceChangeListener, AudioManager.OnAudioFocusChangeListener, DownloadSteps {
    static final String ARRAY = "array";
    public static final int AUDIO_NONE_CHOOSE = 0;
    public static final int AUDIO_QURAN = 1;
    public static final int AUDIO_TAFSIR = 3;
    public static final int AUDIO_TRANSLATE = 2;
    public static final String BROADCAST_ACTION = "app.sakina.reader.services.Quran_Audio_Service_BROADCAST";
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
    static final String PACKAGE = "app.sakina.reader";
    public static final String PLAYER_ACTION = "app.sakina.reader.services.RecitationService";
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
    FileIntegrityChecker fileChecker;
    DownloadInternetFile firstDownload;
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

    private boolean f5isanceledThreads;
    int[] kol_ayatov;
    PlayerConstants konst;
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
    DownloadInternetFile predvaritDownload;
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
    RecitationTimingsDb timeDB;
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
    DownloadInternetFile zagruzPotok;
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
    private BroadcastReceiver mNoisyReceiver = new BroadcastReceiver() {
        @Override
        public void onReceive(Context context, Intent intent) {
            RecitationService.this.mpSetPause();
        }
    };
    boolean isToldBismillah = false;
    int[] bismiLlah = {R.raw.basmallah, R.raw.basmallah2, R.raw.basmallah3, R.raw.basmallah4, R.raw.basmallah5, R.raw.basmallah6, R.raw.basmallah7, R.raw.basmallah};
    Runnable currentAudioPositionMP = new Runnable() {
        @Override
        public void run() {
            RecitationService quran_Audio_Service = RecitationService.this;
            quran_Audio_Service.playingNowPosInRun = -1;
            if (quran_Audio_Service.mediaPlayer == null) {
                RecitationService.this.releaseBezintervalBufferMp();
                RecitationService.this.state_PAUSE();
                AppLog.d("myLogs", "Прерываем  - Runnable currentAudioPos - ставим state_PAUSE()playingNowPos " + RecitationService.this.playingNowPosInRun);
                return;
            }
            RecitationService quran_Audio_Service2 = RecitationService.this;
            quran_Audio_Service2.playingNowPosInRun = quran_Audio_Service2.mediaPlayer.getCurrentPosition();
            RecitationService quran_Audio_Service3 = RecitationService.this;
            int ayaTime = quran_Audio_Service3.getAyaTime(quran_Audio_Service3.posAya, true);
            if (RecitationService.this.playingNowPosInRun >= RecitationService.this.timeCorrection + ayaTime) {
                if (ayaTime == -100) {
                    RecitationService.this.releaseBezintervalBufferMp();
                    RecitationService.this.state_PAUSE();
                    return;
                }
                if (RecitationService.this.isNiceReadMode && RecitationService.this.niceReadQuranMPend()) {
                    return;
                }
                if (ayaTime == -5) {
                    AppLog.d("myLogs", RecitationService.this.messWhatTextNow() + " == TIMING_SWITCH_FILE");
                    RecitationService.this.mediaPlayer.setOnCompletionListener(RecitationService.this.onCompletionWithTimerListener);
                    return;
                }
                if (ayaTime == -11) {
                    RecitationService.this.mediaPlayer.setOnCompletionListener(RecitationService.this.onCompletionQuran);
                    return;
                } else if (!RecitationService.this.playNEXT()) {
                    return;
                }
            } else if (RecitationService.this.playingNowPosInRun == RecitationService.this.lastPlayPos) {
                RecitationService.this.chetTimeShojdenii_NowPos_lastPos++;
                if (RecitationService.this.chetTimeShojdenii_NowPos_lastPos > 20) {
                    AppLog.d("myLogs", "ПРЕДОХРАНИТЕЛЬ ОТ (Вечного) ХЭНДЛЕРА");
                    RecitationService.this.releaseBezintervalBufferMp();
                    RecitationService.this.state_PAUSE();
                    RecitationService.this.chetTimeShojdenii_NowPos_lastPos = 0;
                    return;
                }
                if (RecitationService.this.chetTimeShojdenii_NowPos_lastPos > 7 && RecitationService.this.playingNowPosInRun >= (ayaTime + RecitationService.this.timeCorrection) - 350) {
                    AppLog.d("myLogs", "(getAyaTime(posAya) - 350) ВОЗМОЖНО ПОСЛЕДНИЙ АЯТ");
                    RecitationService quran_Audio_Service4 = RecitationService.this;
                    quran_Audio_Service4.chetTimeShojdenii_NowPos_lastPos = 0;
                    if (!quran_Audio_Service4.playNEXT()) {
                        return;
                    }
                }
            } else {
                RecitationService.this.chetTimeShojdenii_NowPos_lastPos = 0;
            }
            RecitationService quran_Audio_Service5 = RecitationService.this;
            quran_Audio_Service5.lastPlayPos = quran_Audio_Service5.playingNowPosInRun;
            try {
                if (!RecitationService.this.isStopAudioPotok) {
                    TimeUnit.MILLISECONDS.sleep(51L);
                }
                if (RecitationService.this.isStopAudioPotok) {
                    return;
                }
                RecitationService.this.audioThread = new Thread(RecitationService.this.currentAudioPositionMP);
                RecitationService.this.audioThread.start();
            } catch (IllegalThreadStateException e) {
                e.printStackTrace();
            } catch (InterruptedException e2) {
                e2.printStackTrace();
            }
        }
    };
    private int skolkoTextovOdnogoLV_Proigrano = 0;
    private int skolkoTextovOdnogoLV_Proigrano_someChanged = 0;
    Runnable volumeInSoftTime = new Runnable() {
        @Override
        public void run() {
            try {
                if (RecitationService.this.mediaPlayer != null) {
                    RecitationService.this.mediaPlayer.setVolume(RecitationService.this.soundVolume, RecitationService.this.soundVolume);
                    try {
                        if (RecitationService.this.mediaPlayer != null) {
                            if (RecitationService.this.mediaPlayer.isPlaying() & (RecitationService.this.soundVolume < RecitationService.this.getMaxVolume())) {
                                TimeUnit.MILLISECONDS.sleep(200L);
                                RecitationService.this.volUpper = new Thread(RecitationService.this.volumeInSoftTime);
                                RecitationService.this.volUpper.start();
                            }
                        }
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                    RecitationService.this.soundVolume += RecitationService.this.volumeIST_CURVE;
                    RecitationService.this.volumeIST_CURVE = 0.1f;
                }
            } catch (IllegalStateException unused) {
                AppLog.d("myLogs", "Ошбика состояния ПЛЕЕРА ");
            }
        }
    };
    final int TIMING_ERROR_WRONG_INDX = -11;
    final int TIME_ERROR = -100;
    final int TIMING_SWITCH_FILE = -5;
    private int stopLastAyaRolik = -1;
    private MediaPlayer.OnCompletionListener onCompletionWithTimerListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            AppLog.d("myLogs", "MediaPlayer onCompletionWithTimerListener");
            RecitationService.this.releaseBezintervalBufferMp();
            if (RecitationService.this.nextStepCount()) {
                RecitationService.this.startFirstPlay();
            }
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionQuran = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            AppLog.d("myLogs", "MediaPlayer onCompletionQuran");
            RecitationService.this.playNEXT();
            RecitationService.this.startThreadWait_OneAya_End();
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            RecitationService quran_Audio_Service = RecitationService.this;
            quran_Audio_Service.mediaPlayerToRelease = quran_Audio_Service.mediaPlayer;
            RecitationService quran_Audio_Service2 = RecitationService.this;
            quran_Audio_Service2.mediaPlayer = null;
            if (quran_Audio_Service2.posAya >= RecitationService.this.kol_ayatov[RecitationService.this.posSura - 1]) {
                RecitationService.this.posAya = 1;
                RecitationService.this.state_PAUSE();
                RecitationService.this.releaseOldMP();
                RecitationService.this.vSendBroadcast(500, 9);
                return;
            }
            RecitationService.access$308(RecitationService.this);
            if (!RecitationService.this.chtecaNEmenyali) {
                RecitationService.this.startFirstPlay();
                RecitationService.this.chtecaNEmenyali = true;
            } else if (RecitationService.this.predvaritDownload != null) {
                RecitationService.this.state_PREPARING();
                Timer timer = new Timer();
                RecitationService quran_Audio_Service3 = RecitationService.this;
                timer.schedule(quran_Audio_Service3.new MyTimerTask(timer, quran_Audio_Service3.predvaritDownload), 500L, 1000L);
            } else {
                RecitationService.this.playNOW();
            }
            RecitationService.this.releaseOldMP();
        }
    };
    int rever = -9000;
    final int NOTIFICATION_ID = 4;
    CharSequence name = "Сакина";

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

    @Override
    public void onStart() {
    }

    static /* synthetic */ int access$308(RecitationService quran_Audio_Service) {
        int i = quran_Audio_Service.posAya;
        quran_Audio_Service.posAya = i + 1;
        return i;
    }

    public class MyBinder extends Binder {
        public MyBinder() {
        }

        public RecitationService getService() {
            return RecitationService.this;
        }
    }

    @Override
    public void onCreate() {
        super.onCreate();
        AppLog.d("myLogs", "Quran_Audio_Service onCreate");
        AppLog.d("myLogs", "Quran_Audio_Service Создали ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
        if (((ReaderApp) getApplication()).playerSD_Quran != null) {
            ((ReaderApp) getApplication()).playerSD_Quran.killPlayer();
        }
        this.handler = new Handler();
        this.ctx = this;
        this.fileChecker = new FileIntegrityChecker(this.ctx);
        this.konst = new PlayerConstants(this);
        this.kol_ayatov = QuranTextProvider.getInstance(this.ctx).getKol_aya_v_surah();
        vaiQURANdir = AppFolders.getPath_vaiQuran(this.ctx);
        if (vaiQURANdir == null) {
            stop();
        }
        if (getExternalStorageFiles() == null) {
            showToast("Не могу проиграть - Нет Прав Доступа");
            return;
        }
        this.sur_names_rus = getResources().getStringArray(R.array.Suri_names_perevod);
        this.intentBroadcast = new Intent("app.sakina.reader.services.Quran_Audio_Service_BROADCAST");
        this.am = (AudioManager) getSystemService("audio");
        includeMediaSession();
        initNoisyReceiver();
        if (Build.VERSION.SDK_INT >= 26) {
            ((NotificationManager) getSystemService("notification")).createNotificationChannel(new NotificationChannel(CHANEL_ID, "Сакина", 1));
            startForeground(4, new NotificationCompat.Builder(this, CHANEL_ID).setContentTitle("").setContentText("").setSmallIcon(R.drawable.ic_stat_icon_notif).setWhen(System.currentTimeMillis()).build());
        }
        ((ReaderApp) getApplication()).playerSD_Quran = this;
    }

    @Override
    public int onStartCommand(Intent intent, int i, int i2) {
        this.startId = i2;
        AppLog.d("myLogs", "Quran_Audio_Service onStartCommand startId = " + i2);
        int intExtra = intent.getIntExtra("MP_NEW_STATE", -1);
        AppLog.d("myLogs", "Quran_Audio_Service onStartCommand() newState " + intExtra);
        if (intExtra == -1) {
            return 2;
        }
        if (((ReaderApp) getApplication()).playerSD_Others != null) {
            AppLog.d("myLogs", "Quran_Audio_Service MAIN playerSD_common!=null");
            ((ReaderApp) getApplication()).playerSD_Others.killServiceBonusPlayer();
        }
        if (intExtra == 500) {
            AppLog.d("myLogs", "Quran_Audio_Service MP_NICE_READ_MODE");
            this.isNiceReadMode = true;
            this.posSura = intent.getIntExtra("posSura", -1);
            this.posAya = intent.getIntExtra("posAya", -1);
            this.stopLastAyaRolik = intent.getIntExtra("nice_read_aya_end", -1);
            this.chtecKorana_papk = intent.getStringExtra("nice_read_Chtec");
            this.indx_Cthec = this.konst.getChtecIndex(this.bez_interval, this.chtecKorana_papk);
            this.bez_interval = true;
            sPrefLoadNiceRead();
            AppLog.d("myLogs", "Чтец " + this.chtecKorana_papk + " Индекс " + this.indx_Cthec);
            startFirstPlay();
        }
        if (intExtra == 100) {
            AppLog.d("myLogs", "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS");
            this.posSura = intent.getIntExtra("posSura", -1);
            this.posAya = intent.getIntExtra("posAya", -1);
            getNewPref(intent);
            if (this.mediaPlayer == null) {
                AppLog.d("myLogs", "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS mediaPlayer == null  НАСТРОЙКИ = " + this.whatPlayer);
                this.mNotificationManager = (NotificationManager) getSystemService("notification");
                setUpAsForeground();
                startFirstPlay();
            } else {
                PlayNewPOSITION(this.posSura, this.posAya);
            }
        }
        if (intExtra == 20) {
            AppLog.d("myLogs", "Quran_Audio_Service MP_CHANGE_POZ");
            getNewPref(intent);
            setNewPOZPlay(intent.getIntExtra("posSura", -1), intent.getIntExtra("posAya", -1));
        }
        if (intExtra == 7) {
            AppLog.d("myLogs", "Quran_Audio_Service MP_PUSH_PAUSE_PLAY");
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
        AppLog.d("myLogs", "Quran_Audio_Service MP_PUSH_STOP");
        killPlayer();
        return 2;
    }

    private void getNewPref(Intent intent) {
        String stringExtra = intent.getStringExtra(StartQuranMode.WHAT_QURAN_KEY);
        AppLog.d("myLogs", "WHAT_PLAYER_PREF " + stringExtra);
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

        @Override
        public void onPlay() {
            AppLog.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onPlay");
            RecitationService.this.setMpPlayPause();
        }

        @Override
        public void onRewind() {
            RecitationService.this.setMpBack();
        }

        @Override
        public void onSkipToNext() {
            AppLog.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onSkipToNext");
            RecitationService.this.setMpNext();
        }

        @Override
        public void onSkipToPrevious() {
            AppLog.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onSkipToPrevious");
            RecitationService.this.setMpBack();
        }

        @Override
        public void onPause() {
            AppLog.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onPause");
            RecitationService.this.setMpPlayPause();
        }

        @Override
        public void onStop() {
            AppLog.d("myLogs", "Quran_Audio_Service МЕДИА КНОПКА onStop");
            RecitationService.this.setMpStop();
        }
    }

    @Override
    public void onAudioFocusChange(int i) {
        AppLog.d("myLogs", "Quran_Audio_Service Аудио ФОКУС изменился " + i);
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

    @Override
    public IBinder onBind(Intent intent) {
        AppLog.d("myLogs", "Quran_Audio_Service onBind()");
        return this.binder;
    }

    @Override
    public MediaBrowserServiceCompat.BrowserRoot onGetRoot(String str, int i, Bundle bundle) {
        if (TextUtils.equals(str, getPackageName())) {
            return new MediaBrowserServiceCompat.BrowserRoot(getString(R.string.app_name), null);
        }
        return null;
    }

    @Override
    public void onLoadChildren(String str, MediaBrowserServiceCompat.Result<List<MediaBrowserCompat.MediaItem>> result) {
        result.sendResult(null);
    }

    @Override
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        AppLog.d("myLogs", "Quran_Audio_Service onRebind");
    }

    @Override
    public boolean onUnbind(Intent intent) {
        AppLog.d("myLogs", "MyService onUnbind");
        return true;
    }

    @Override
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
        ((ReaderApp) getApplication()).playerSD_Quran = null;
        AppLog.d("myLogs", "Quran_Audio_Service onDestroy");
    }

    void stop() {
        AppLog.d("myLogs", "Quran_Audio_Service MyRun#" + this.startId + " end, stopSelfResult(" + this.startId + ") = " + stopSelfResult(this.startId));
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
            AppLog.d("myLogs", "First ktoBudetIgratPervim() audioTextPlayer == AUDIO_NONE_CHOOSE");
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
        AppLog.d("myLogs", "First ktoBudetIgratPervim() audioTextPlayer == " + this.audioTextPlayer);
    }

    private boolean bismillah() {
        if (!(this.bez_interval & this.play_Quran.booleanValue() & (this.audioTextPlayer != 1)) && this.audioTextPlayer != 3 && !this.isNiceReadMode) {
            if (((this.posAya == 1) & (this.posSura != 1) & (this.posSura != 9)) && !this.isToldBismillah) {
                this.isToldBismillah = true;
                releaseBezintervalBufferMp();
                if (this.verBasmalla == 0) {
                    this.verBasmalla = new Random().nextInt(this.bismiLlah.length - 1);
                }
                AppLog.d("myLogs", "verBasmalla " + this.verBasmalla);
                this.mediaPlayer = MediaPlayer.create(this.ctx, this.bismiLlah[this.verBasmalla]);
                this.mediaPlayer.start();
                this.mediaPlayer.setOnCompletionListener(new MediaPlayer.OnCompletionListener() {
                    @Override
                    public void onCompletion(MediaPlayer mediaPlayer) {
                        RecitationService.this.releaseNowPlayMP();
                        RecitationService.this.startFirstPlay();
                    }
                });
                return true;
            }
            this.isToldBismillah = false;
        }
        return false;
    }

    public void startFirstPlay() {
        if (this.isNiceReadMode || successfullyRetrievedAudioFocus()) {
            AppLog.d("myLogs", "---                 ---ПЕРВЫЙ пуск ПРОИГРЫВАТЕЛЯ");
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
        if (str2.equals(AudioDialogActivity.TEXT_TRANSLATE_OLD)) {
            str = this.konst.ru_timings_Names_massive[this.posSura - 1];
        } else {
            str = this.konst.ru_new_timings_Names_massive[this.posSura - 1];
        }
        this.timesPerevod = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier(str, "array", "app.sakina.reader"));
        int identifier = this.transTafsirTextVer.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_NEW) ? this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_new_timings_Names_massive[this.posSura - 1], "array", "app.sakina.reader") : 0;
        if (this.transTafsirTextVer.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD)) {
            identifier = this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_timings_Names_massive[this.posSura - 1], "array", "app.sakina.reader");
        }
        try {
            this.timesTafsir = this.ctx.getResources().getIntArray(identifier);
        } catch (Resources.NotFoundException unused) {
            this.transTafsirTextVer = AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD;
            this.timesTafsir = this.ctx.getResources().getIntArray(this.ctx.getResources().getIdentifier(this.konst.ru_tafsir_timings_Names_massive[this.posSura - 1], "array", "app.sakina.reader"));
            Intent intent = new Intent();
            intent.setClass(this, MessageScreen.class);
            intent.setFlags(268435456);
            intent.putExtra(CHTEC_NONE_NAME, AudioDialogActivity.TEXT_TRANS_TAFSIR_NEW);
            startActivity(intent);
        }
    }

    private void startOneObject() {
        AppLog.d("myLogs", "---Обновляем Один ОБЪЕКТ ПРОИГРЫВАТЕЛЯ");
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
        AppLog.d("myLogs", " playNOW() логика: \"Файлы\" или Тайминги Play");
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
        AppLog.d("myLogs", "checkSuraDBdata() " + this.chtecKorana_papk);
        if (checkTimingsOnRes()) {
            return;
        }
        File file = new File(dbPathMaker(this.chtecKorana_papk));
        if (file.exists()) {
            this.timeDB = new RecitationTimingsDb(this.ctx);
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

    public boolean checkTimingsOnRes() {
        getActualChtec();
        int i = this.indx_Cthec;
        PlayerConstants playQuran_Constant = this.konst;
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
            for (int i2 : getResources().getIntArray(getResources().getIdentifier(str + this.posSura, "array", "app.sakina.reader"))) {
                this.timingList.add(Integer.valueOf(i2));
            }
            playSURA();
            return true;
        } catch (Resources.NotFoundException unused) {
            Intent intent = new Intent();
            intent.setClass(this, MessageScreen.class);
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
            AppLog.d("myLogs", "()playSURA() ГОТОВИМ Всю СУРУ на месте Play");
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setWakeMode(getApplicationContext(), 1);
            this.mediaPlayer.setAudioStreamType(3);
            AppLog.d("myLogs", "playSURA() " + makeURI(this.posSura, this.posAya));
            this.mediaPlayer.setDataSource(this.ctx, makeURI(this.posSura, this.posAya));
            this.mediaPlayer.prepare();
            this.mediaPlayer.setVolume(0.0f, 0.0f);
            this.f5isanceledThreads = false;
            if (this.isWaitSeeking) {
                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            int ayaTime = RecitationService.this.getAyaTime(RecitationService.this.posAya - 1);
                            int i = 100;
                            while (true) {
                                if (!RecitationService.this.f5isanceledThreads) {
                                    RecitationService.this.mediaPlayer.seekTo(ayaTime);
                                    if (RecitationService.this.mediaPlayer != null) {
                                        RecitationService.this.mediaPlayer.start();
                                    }
                                    TimeUnit.MILLISECONDS.sleep(i);
                                    i += 100;
                                    if (i == 1600) {
                                        RecitationService.this.showToast(RecitationService.this.messWhatTextNow() + " - не могу воспроизвести Аят, возмжно битый файл");
                                        RecitationService.this.killPlayer();
                                        break;
                                    }
                                    if (RecitationService.this.mediaPlayer == null || RecitationService.this.mediaPlayer.getCurrentPosition() > ayaTime) {
                                        break;
                                    }
                                } else {
                                    break;
                                }
                            }
                            RecitationService.this.lets_GO();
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
            AppLog.d("myLogs", "---IO Error occured");
            e.printStackTrace();
        } catch (IllegalArgumentException e2) {
            AppLog.d("myLogs", "You might not set the URI correctly!");
            e2.printStackTrace();
        } catch (IllegalStateException e3) {
            AppLog.d("myLogs", "Media Player is not in correct state");
            e3.printStackTrace();
        } catch (NullPointerException e4) {
            AppLog.d("myLogs", "--- NullPointerException");
            e4.printStackTrace();
        } catch (SecurityException e5) {
            AppLog.d("myLogs", "URI cannot be accessed, permissed needed");
            e5.printStackTrace();
        }
    }

    public void lets_GO() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null) {
            return;
        }
        if ((!this.isSoftVolume_IN) | (!this.isFirtsSAWvolIn)) {
            mediaPlayer.setVolume(getMaxVolume(), getMaxVolume());
        }
        AppLog.d("postDelayed", "взял это число из базы " + getAyaTime(this.posAya - 1));
        this.mediaPlayer.seekTo(getAyaTime(this.posAya + (-1)));
        this.mediaPlayer.start();
        homeplace_MediaPlayer_Objects();
        audioFX_Once();
        state_PLAY();
        visualChangesLV(this.posSura, this.posAya);
        startThreadWait_OneAya_End();
        updateNotification();
    }

    public void startThreadWait_OneAya_End() {
        this.isStopAudioPotok = false;
        this.audioThread = new Thread(this.currentAudioPositionMP);
        this.audioThread.start();
    }

    public boolean playNEXT() {
        AppLog.d("myLogs", "/n - - _ _ - - _ _ playNEXT()");
        int kolichestvo_Vosproizvodimogo_AudioTexta = kolichestvo_Vosproizvodimogo_AudioTexta();
        if (juzeChanged() | tafsirFileChanged()) {
            AppLog.d("myLogs", "juzeChanged() | tafsirFileChanged()");
            nextStepCount();
            releaseBezintervalBufferMp();
            startFirstPlay();
            return false;
        }
        if (this.isSomeChanged_bezInterval) {
            AppLog.d("myLogs", "isSomeChanged_bezInterval например Чтеца поменяли");
            this.skolkoTextovOdnogoLV_Proigrano_someChanged = this.skolkoTextovOdnogoLV_Proigrano_someChanged + 1 + this.skolkoTextovOdnogoLV_Proigrano;
            if (this.skolkoTextovOdnogoLV_Proigrano_someChanged >= kolichestvo_Vosproizvodimogo_AudioTexta) {
                AppLog.d("myLogs", this.posAya + " : " + this.skolkoTextovOdnogoLV_Proigrano_someChanged + " PLAYED");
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
                AppLog.d("myLogs", "Тафсир включать или нет ?!?! " + tafsirTime);
                if ((tafsirTime == -7) | (tafsirTime == 0)) {
                    AppLog.d("myLogs", "Не нужно запускать ТАФСИР простая логика ");
                    this.skolkoTextovOdnogoLV_Proigrano = 0;
                    this.isLocalSwitchToSimpleMode = true;
                    EnvironmentalReverb environmentalReverb = this.eReverbEND;
                    if (environmentalReverb != null) {
                        environmentalReverb.release();
                        this.eReverbEND = null;
                        AppLog.d("myLogs", "Убираем эхо включенное при старте  ");
                    }
                    kolichestvo_Vosproizvodimogo_AudioTexta = 1;
                }
            }
        }
        if (kolichestvo_Vosproizvodimogo_AudioTexta == 1) {
            AppLog.d("myLogs", "ПРОСТАЯ ЛОГИКА(Одно АУДИО) - Включен ОДИН Аудио ТЕКСТ");
            if (!nextStepCount() || starsChtechi()) {
                return false;
            }
            visualChangesLV(this.posSura, this.posAya);
        } else {
            if (this.mediaPlayer == null) {
                return false;
            }
            beforeSwitch_Pause();
            AppLog.d("myLogs", "pause() " + this.audioTextPlayer + UtilsTime.PROBEL + messWhatTextNow() + "Аят № " + this.posAya);
            this.skolkoTextovOdnogoLV_Proigrano = this.skolkoTextovOdnogoLV_Proigrano + 1;
            if (this.skolkoTextovOdnogoLV_Proigrano == kolichestvo_Vosproizvodimogo_AudioTexta) {
                AppLog.d("myLogs", "Аят " + this.posAya + " : " + this.skolkoTextovOdnogoLV_Proigrano + " PLAYED");
                this.skolkoTextovOdnogoLV_Proigrano = 0;
                if (!nextStepCount()) {
                    return false;
                }
            }
            updateNotification();
            object_MP_audioTextPlayer_Switcher();
            AppLog.d("myLogs", "object_MP_audioTextPlayer_Switcher текст переключен на № " + this.audioTextPlayer + "  " + messWhatTextNow());
            int i = this.chek_first_request_to_different_audio;
            if (i < kolichestvo_Vosproizvodimogo_AudioTexta) {
                this.chek_first_request_to_different_audio = i + 1;
                AppLog.d("myLogs", " СЛОЖНЫЕ первые ЗАПРОСЫ " + this.chek_first_request_to_different_audio + " (равные кол.текста) отправляем в startFirstPlay()");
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
                AppLog.d("myLogs", "→→→→beforeSwitch_Pause START AUDIO_QURAN   ");
                return;
            }
            this.mediaPlayerQURAN.pause();
            return;
        }
        this.mediaPlayer.pause();
    }

    public boolean nextStepCount() {
        AppLog.d("myLogs", "nextStepCount()");
        int i = this.kol_ayatov[this.posSura - 1];
        int i2 = this.posAya;
        if (i >= i2 + 1) {
            this.posAya = i2 + 1;
            AppLog.d("myLogs", "nextStepCount " + this.posAya);
            return true;
        }
        releaseBezintervalBufferMp();
        state_END();
        AppLog.d("myLogs", "nextStepCount()  в суре нет аята " + (this.posAya + 1));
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
            AppLog.d("myLogs", "След. сура " + this.posSura);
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
        AppLog.d("myLogs", "*!*!*!*seekToNextAudioPos()");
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
            AppLog.d("myLogs", "seekToNewAudioTextPos IllegalArgumentException");
        } catch (IllegalStateException unused2) {
            AppLog.d("myLogs", "seekToNewAudioTextPos IllegalStateException");
        }
    }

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
            AppLog.d("myLogs", " audioFX_Cycle()");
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
                setEqualizerFX(DialogSoundEffects.FX_EQUALIZER_ON_OFF_QURAN);
                setVirtualizationFX(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_QUARN);
            } else if (i == 2) {
                setEqualizerFX(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TRANSLATE);
                setVirtualizationFX(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TRANSLATE);
            } else if (i == 3) {
                setEqualizerFX(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TAFSIR);
                setVirtualizationFX(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TAFSIR);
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

    public int getAyaTime(int i) {
        return getAyaTime(i, false);
    }

    public int getAyaTime(int i, boolean z) {
        if (i < 0) {
            i = 0;
        }
        try {
            if (this.audioTextPlayer == 1) {
                if (this.kol_ayatov[this.posSura - 1] == i && this.indx_Cthec == 13 && this.posSura == 1) {
                    showToast("Ошибка плеера - 504");
                    AppLog.d("myLogs", "getAyaTime() !!!!!!!!!!!!!!!!!!!!ERROR Override!!!!!!!!!!!!!!!!!!!!!!!!");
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

    public boolean niceReadQuranMPend() {
        AppLog.d("myLogs", "nice Read Quran Clip stop stopLastAyaRolik = " + this.stopLastAyaRolik + " posAya = " + this.posAya);
        if (this.stopLastAyaRolik - 1 == this.posAya) {
            reverbationIn_NiceRaed_END(this.mediaPlayer, true);
        }
        if (this.stopLastAyaRolik != this.posAya) {
            return false;
        }
        this.mediaPlayer.setVolume(0.0f, 0.0f);
        this.mediaPlayer.setAuxEffectSendLevel(0.0f);
        this.handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                AppLog.d("myLogs", "MP_TURN_OFF");
                RecitationService.this.vSendBroadcast(500, 101);
                RecitationService.this.killPlayer();
            }
        }, 7600L);
        this.handler.postDelayed(new Runnable() {
            @Override
            public void run() {
                AppLog.d("myLogs", "MP_STATE_END");
                RecitationService.this.vSendBroadcast(500, 9);
            }
        }, 4600L);
        return true;
    }

    private void playAYA() {
        int size;
        AppLog.d("myLogs", "ВОСПРОИЗВЕСТИ " + makeURI(this.posSura, this.posAya));
        try {
            if (this.mediaPrepareNextAya == null) {
                AppLog.d("myLogs", "Приготовил файл на месте Play");
                this.mediaPlayer = new MediaPlayer();
                this.mediaPlayer.setAudioStreamType(3);
                this.mediaPlayer.setDataSource(this.ctx, makeURI(this.posSura, this.posAya));
                this.mediaPlayer.prepare();
                this.mediaPlayer.start();
            } else {
                AppLog.d("myLogs", "Файл Заготовка Play");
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
            AppLog.d("myLogs", "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            AppLog.d("myLogs", "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            AppLog.d("myLogs", "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            AppLog.d("myLogs", "URI cannot be accessed, permissed needed");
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

    private DownloadInternetFile fileDownloading(int i, int i2) {
        String str;
        String str2;
        Boolean valueOf = Boolean.valueOf((i2 == -1) & (i == -1));
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            if (valueOf.booleanValue()) {
                String str3 = this.konst.chteci_DB_names[this.indx_Cthec] + ".zip";
                str2 = DB_URL_BEGIN + str3;
                this.zagruzPotok = new DownloadInternetFile(this.ctx, vaiQURANdir + this.chtecKorana_papk + "/" + str3, true);
                AppLog.d("myLogs", "База Данных");
            } else {
                String generateURL = generateURL(i, i2);
                chtecKorana_DIR();
                AppLog.d("myLogs", "$$$$$$$$$$$$$$$$$$$$  Адрес " + vaiQURANdir + make_mp3_adress(i, i2));
                this.zagruzPotok = new DownloadInternetFile(this.ctx, vaiQURANdir + make_mp3_adress(i, i2), false);
                str2 = generateURL;
            }
            AppLog.d("myLogs", "Запускаю AsyncTask для скачивания " + str2);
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

    @Override
    public void onDowloadComplite(Integer num) {
        vSendBroadcast(702, -1);
    }

    @Override
    public void onProgress(Long... lArr) {
        vSendBroadcast(701, (int) lArr[0].longValue());
    }

    @Override
    public void onCancelled() {
        vSendBroadcast(702, -1);
    }

    private String makeLoadMsg(boolean z) {
        if (z) {
            return "Дополнительный Файл";
        }
        return "Загружаю аудио " + messWhatTextNow();
    }

    public String messWhatTextNow() {
        int i = this.audioTextPlayer;
        return i == 1 ? PanelLayout.BOOK_QURAN : i == 2 ? "Смыслы" : i == 3 ? "Толкование" : "";
    }

    private class MyTimerTask extends TimerTask {
        String msg = RecitationService.EMPTY_MESSAGE;
        DownloadInternetFile taskDownloading;

        MyTimerTask(Timer timer, DownloadInternetFile downloadInetFile) {
            RecitationService.this.timerDownloading = timer;
            this.taskDownloading = downloadInetFile;
        }

        @Override
        public void run() {
            if (this.taskDownloading == null || this.taskDownloading.getStatus() != android.os.AsyncTask.Status.FINISHED) {
                return;
            }
            cancel();
            int i = -1;
            try {
                i = this.taskDownloading.get().intValue();
            } catch (Exception unused) {
            }
            final int i2 = i;
            new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
                @Override
                public void run() {
                    RecitationService.this.timerDownloadKill();
                    if (i2 == 200 || i2 == 206) {
                        RecitationService.this.playNOW();
                    } else if (i2 == 404) {
                        RecitationService.this.showToast("Такого Аята(данного чтеца) нет на сервере");
                    } else {
                        RecitationService.this.showToast("Не удалось загрузить файл");
                    }
                }
            });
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
        AppLog.d("myLogs", "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean fileSizeFull(File file, int i) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_mp3_adress(this.posSura, i)) <= -1) {
            return true;
        }
        AppLog.d("myLogs", make_mp3_adress(this.posSura, i) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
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
            AppLog.d("myLogs", "stopThread()");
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
        AppLog.d("myLogs", "set Mp Play Pause()");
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
        DownloadInternetFile downloadInetFile = this.zagruzPotok;
        if (downloadInetFile != null) {
            downloadInetFile.cancel(false);
        }
    }

    private void state_PLAY() {
        AppLog.d("myLogs", "state_PLAY");
        if (this.mediaPlayerState != 1) {
            this.mediaPlayerState = 1;
            vSendBroadcast(1, -1);
            updateNotification();
        }
    }

    public void state_PAUSE() {
        AppLog.d("myLogs", "state_PAUSE");
        this.mediaPlayerState = 2;
        vSendBroadcast(2, -1);
        pauseNotification();
    }

    private void state_END() {
        AppLog.d("myLogs", "state_END");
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

    public void state_PREPARING() {
        state_PLAY();
        this.mediaPlayerState = 3;
    }

    public void PlayNewPOSITION(int i, int i2) {
        AppLog.d("myLogs", "PlayNewPOSITION()");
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
            AppLog.d("myLogs", "timerDownloadKill() timerDownloading  есть - обнуляем");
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
        AppLog.d("myLogs", "--- Интервальный режим Очищаем ресурсы отыгранного аята Перед след.");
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

    public void releaseBezintervalBufferMp() {
        MediaSessionCompat mediaSessionCompat = this.mMediaSessionCompat;
        if (mediaSessionCompat != null) {
            mediaSessionCompat.setActive(false);
        }
        stopThread();
        removeAudioFX();
        AppLog.d("myLogs", "releaseBezintervalBufferMp() ");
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
        RecitationTimingsDb dB_Timings = this.timeDB;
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
                AppLog.d("myLogs", "releaseMPresource IllegalArgumentException");
            } catch (IllegalStateException unused2) {
                AppLog.d("myLogs", "releaseMPresource IllegalStateException");
            } catch (SecurityException unused3) {
                AppLog.d("myLogs", "releaseMPresource SecurityException");
            }
        }
    }

    public void setNewPOZPlay(int i, int i2) {
        AppLog.d("myLogs", "Quran Audio Service setNewPOZPlay");
        this.chtecaNEmenyali = false;
        if (this.posSura != i) {
            this.posSura = i;
            this.posAya = i2;
            AppLog.d("myLogs", "resumePlayer Аят " + i2);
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
            AppLog.d("myLogs", "bez_intervalResumePlayer()");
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
        AppLog.d("myLogs", " → ПЛЕЕР -  someChanged() - ОБНОВЛЯЕМ ПОЛЯ  ");
        removeAudioFX();
        sPrefLoad();
        this.chtecaNEmenyali = false;
        this.isSomeChanged_bezInterval = true;
    }

    public void pathFolderChanged() {
        AppLog.d("myLogs", "ПЛЕЕР ListMiX Изменили место Хранения файлов");
        vaiQURANdir = AppFolders.getPath_vaiQuran(this.ctx);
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
        AppLog.d("myLogs", (this.posAya + 1) + "juzeChanged - - " + juze_number);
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
        AppLog.d("myLogs", (this.posAya + 1) + "tafsirChanged - - " + tafsirMp3FileName);
        this.lastTafsirFileName = tafsirMp3FileName;
        return true;
    }

    private String getTafsirMp3FileName(int i, int i2) {
        if (this.transTafsirTextVer.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD)) {
            return tafsir_mp3_adress(i, i2);
        }
        return tafsir_new_mp3_adress(i, i2);
    }

    private String tafsir_mp3_adress(int i, int i2) {
        if ((i < 60) & (i > 1)) {
            String tafsirFile_number = this.konst.tafsirFile_number(i, i2);
            PlayerConstants playQuran_Constant = this.konst;
            if (tafsirFile_number.equals(PlayerConstants.SIMPLE_ADR)) {
                return xxx_or_yyyxxx_mp3_file(i, i2);
            }
            return tafsirFile_number + MP3;
        }
        return xxx_or_yyyxxx_mp3_file(i, i2);
    }

    private String tafsir_new_mp3_adress(int i, int i2) {
        if ((i < 60) & (i > 1)) {
            PlayerConstants playQuran_Constant = this.konst;
            String tafsir_NEW_File_number = PlayerConstants.tafsir_NEW_File_number(i, i2);
            PlayerConstants playQuran_Constant2 = this.konst;
            if (tafsir_NEW_File_number.equals(PlayerConstants.SIMPLE_ADR)) {
                return xxx_or_yyyxxx_mp3_file(i, i2);
            }
            return tafsir_NEW_File_number + MP3;
        }
        return xxx_or_yyyxxx_mp3_file(i, i2);
    }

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
                    if (this.transTafsirTextVer.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD)) {
                        this.chtecKorana_papk = DIR_RU_OLD_TAFSIR;
                        str = "tafsir_saadi/" + tafsir_mp3_adress(i, i2);
                    } else {
                        this.chtecKorana_papk = DIR_RU_NEW_TAFSIR;
                        str = "tafsir_saadi_new/" + tafsir_new_mp3_adress(i, i2);
                    }
                }
                str = null;
            } else if (this.translateTextVer.equals(AudioDialogActivity.TEXT_TRANSLATE_OLD)) {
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
        AppLog.d("myLogs", "******* chtecSwitcher - - " + str);
        return str;
    }

    private String getActualChtec() {
        if (this.qiraatQuranVer == 6) {
            this.kol_ayatov = QuranTextProvider.getInstance(this.ctx).getKol_aya_v_surah_mushaf6();
            this.bez_interval = true;
            this.isGoToNextSura = true;
            this.isStarDynamChtech = false;
            this.isAutoChtecIntervalMode = false;
            this.chtecKorana_papk = AudioDialogActivity.QIRAAT_WARSH_CHTEC_HADDAD;
            this.indx_Cthec = 26;
            this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
            this.play_Translate = false;
            this.play_Tafsir = false;
            return AudioDialogActivity.QIRAAT_WARSH_CHTEC_HADDAD;
        }
        return this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL, AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL);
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
        AppLog.d("myLogs", "Адрес базы Данных - " + str2);
        return str2;
    }

    private String generateURL(int i, int i2) {
        AppLog.d("myLogs", "generateURL()");
        if (this.bez_interval) {
            int i3 = this.audioTextPlayer;
            if (i3 == 1) {
                String str = URL_BEZINT_QURANICAUDIO + make_mp3_adress(i, i2);
                if (this.chtecKorana_papk.equals(AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL)) {
                    str = URL_QURAN_BEZINT_INK + make_mp3_adress(i, i2);
                }
                int i4 = this.indx_Cthec;
                PlayerConstants playQuran_Constant = this.konst;
                if (!(this.indx_Cthec == -1) && !(i4 > 23)) {
                    return str;
                }
                return URL_QURAN_BEZINT_INK + make_mp3_adress(i, i2);
            }
            if (i3 == 2) {
                if (this.translateTextVer.equals(AudioDialogActivity.TEXT_TRANSLATE_OLD)) {
                    return URL_TRANS_OLD_JUZE + juze_mp3_adress(i, i2);
                }
                return URL_TRANS_MUSULMANIN_COM + xxx_or_yyyxxx_mp3_file(i, i2);
            }
            if (i3 != 3) {
                return null;
            }
            if (this.transTafsirTextVer.equals(AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD)) {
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

    private void setNewFxReverValue(float f, String str) {
        MediaPlayer mediaPlayer = this.bez_interval ? this.mediaPlayerQURAN : this.mediaPlayer;
        if (DialogSoundEffects.FX_AUX_FX_LEVEL.equals(str)) {
            this.rvbFx_level = f;
            if (mediaPlayer != null && this.eReverbALL != null) {
                mediaPlayer.setAuxEffectSendLevel(f);
            }
        } else if (DialogSoundEffects.FX_ROOM.equals(str)) {
            this.rvbFx_Room = (int) f;
            EnvironmentalReverb environmentalReverb = this.eReverbALL;
            if (environmentalReverb != null) {
                environmentalReverb.setRoomLevel((short) f);
            }
        }
    }

    private void setNewFxVirtValue(String str) {
        int i = this.sPref.getInt(str, DialogSoundEffects.VRTL_DEF_VALUES[0]);
        Virtualizer virtualizer = str.equals(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_QURAN) ? this.virtualizerQuran : str.equals(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_TRANSLATE) ? this.rusVirtualizer : str.equals(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_TAFSIR) ? this.tafVirtualizer : null;
        if (virtualizer != null) {
            virtualizer.setStrength((short) i);
        }
    }

    private void setVirtualizationFX(String str) {
        char c;
        int hashCode = str.hashCode();
        if (hashCode == -1708616343) {
            if (str.equals(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TRANSLATE)) {
                c = 1;
            }
            c = 65535;
        } else if (hashCode != -168135576) {
            if (hashCode == 2070622486 && str.equals(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_QUARN)) {
                c = 0;
            }
            c = 65535;
        } else {
            if (str.equals(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TAFSIR)) {
                c = 2;
            }
            c = 65535;
        }
        if (c == 0) {
            if (this.sPref.getBoolean(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_QUARN, false) & this.play_Quran.booleanValue()) {
                int i = this.sPref.getInt(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_QURAN, DialogSoundEffects.VRTL_DEF_VALUES[0]);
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
            if (this.sPref.getBoolean(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TRANSLATE, false) & this.play_Translate.booleanValue()) {
                int i2 = this.sPref.getInt(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_TRANSLATE, DialogSoundEffects.VRTL_DEF_VALUES[0]);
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
        if (this.sPref.getBoolean(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_TAFSIR, false) & this.play_Tafsir.booleanValue()) {
            int i3 = this.sPref.getInt(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_TAFSIR, DialogSoundEffects.VRTL_DEF_VALUES[0]);
            if (this.mediaPlayerTafsir != null) {
                AppLog.d("myLogs", " isONvirTafs & play_Tafsir  ");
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
        int i = this.sPref.getInt(DialogSoundEffects.FX_EQUALIZER_BANDS_COUNT, 1);
        int hashCode = str.hashCode();
        if (hashCode == 332393311) {
            if (str.equals(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TAFSIR)) {
                c = 2;
            }
            c = 65535;
        } else if (hashCode != 1715971858) {
            if (hashCode == 1948221247 && str.equals(DialogSoundEffects.FX_EQUALIZER_ON_OFF_QURAN)) {
                c = 0;
            }
            c = 65535;
        } else {
            if (str.equals(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TRANSLATE)) {
                c = 1;
            }
            c = 65535;
        }
        if (c == 0) {
            if (this.sPref.getBoolean(DialogSoundEffects.FX_EQUALIZER_ON_OFF_QURAN, false) & this.play_Quran.booleanValue()) {
                MediaPlayer mediaPlayer = this.mediaPlayerQURAN;
                if (mediaPlayer != null) {
                    this.mEqualizer = new Equalizer(0, mediaPlayer.getAudioSessionId());
                    this.mEqualizer.setEnabled(true);
                    for (short s = 0; s < i; s = (short) (s + 1)) {
                        this.mEqualizer.setBandLevel(s, (short) this.sPref.getInt(((int) s) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_QURAN, 0));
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
            if (this.sPref.getBoolean(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TRANSLATE, false) & this.play_Translate.booleanValue()) {
                MediaPlayer mediaPlayer2 = this.mediaPlayerTranslate;
                if (mediaPlayer2 != null) {
                    this.transEqualizer = new Equalizer(0, mediaPlayer2.getAudioSessionId());
                    this.transEqualizer.setEnabled(true);
                    for (short s2 = 0; s2 < i; s2 = (short) (s2 + 1)) {
                        this.transEqualizer.setBandLevel(s2, (short) this.sPref.getInt(((int) s2) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_TRANSLATE, 0));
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
        if (this.sPref.getBoolean(DialogSoundEffects.FX_EQUALIZER_ON_OFF_TAFSIR, false) & this.play_Tafsir.booleanValue()) {
            if (this.mediaPlayerTafsir != null) {
                AppLog.d("myLogs", " isONequalTafs & play_Tafsir  ");
                this.tafsEqualizer = new Equalizer(0, this.mediaPlayerTafsir.getAudioSessionId());
                this.tafsEqualizer.setEnabled(true);
                for (short s3 = 0; s3 < i; s3 = (short) (s3 + 1)) {
                    this.tafsEqualizer.setBandLevel(s3, (short) this.sPref.getInt(((int) s3) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_TAFSIR, 0));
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
        short shortValue = Short.valueOf(str.substring(0, str.indexOf(DialogSoundEffects.EQUALIZER_BAND))).shortValue();
        if (str.contains(DialogSoundEffects.FX_QURAN)) {
            Equalizer equalizer = this.mEqualizer;
            if (equalizer != null) {
                equalizer.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_QURAN, 0));
            }
            StringBuilder sb = new StringBuilder();
            sb.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb.append((int) shortValue);
            sb.append(" = ");
            sb.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            AppLog.d("myLogs", sb.toString());
        }
        if (str.contains(DialogSoundEffects.FX_TRANSLATE)) {
            Equalizer equalizer2 = this.transEqualizer;
            if (equalizer2 != null) {
                equalizer2.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_TRANSLATE, 0));
            }
            StringBuilder sb2 = new StringBuilder();
            sb2.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb2.append((int) shortValue);
            sb2.append(" = ");
            sb2.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            AppLog.d("myLogs", sb2.toString());
        }
        if (str.contains(DialogSoundEffects.FX_TAFSIR)) {
            Equalizer equalizer3 = this.tafsEqualizer;
            if (equalizer3 != null) {
                equalizer3.setBandLevel(shortValue, (short) this.sPref.getInt(((int) shortValue) + DialogSoundEffects.EQUALIZER_BAND + DialogSoundEffects.FX_TAFSIR, 0));
            }
            StringBuilder sb3 = new StringBuilder();
            sb3.append("!!!!!!!!! Quran_Audio_Service EQ  BAND ");
            sb3.append((int) shortValue);
            sb3.append(" = ");
            sb3.append(this.sPref.getInt(((int) shortValue) + "_band_freq_Quran", 0));
            AppLog.d("myLogs", sb3.toString());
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
        AppLog.d("myLogs", " reverbation_ALL_Aya  ");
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
        this.softReverbOutThread = new Thread(new Runnable() {
            @Override
            public void run() {
                do {
                    try {
                        TimeUnit.MILLISECONDS.sleep(200L);
                        if (!RecitationService.this.bez_interval) {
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
                } while (RecitationService.this.getAyaCurrentPos() < RecitationService.this.getDurationAya() - 2000);
                if (RecitationService.this.bez_interval) {
                    environmentalReverb.setEnabled(true);
                    try {
                        while (RecitationService.this.rever < 0) {
                        RecitationService.this.rever += 1000;
                        if (environmentalReverb != null) {
                            environmentalReverb.setReverbLevel((short) RecitationService.this.rever);
                        }
                        AppLog.d("myLogs", "Ревербация " + RecitationService.this.rever);
                        TimeUnit.MILLISECONDS.sleep(200L);
                        }
                    } catch (InterruptedException e4) {
                        e4.printStackTrace();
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
        this.sPref = getSharedPreferences(ImmersivePlayer.QURAN_VISUAL_PLAYER_PREF, 0);
        this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
        this.isAutoChtecIntervalMode = false;
        this.stars = this.sPref.getStringSet(AudioDialogActivity.STARTS_BEZiNTRVL, new LinkedHashSet());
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
        this.qiraatQuranVer = this.sPref.getInt(AudioDialogActivity.QIRAAT_QURAN_VER, 1);
        this.bez_interval = this.sPref.getBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, true);
        this.verBasmalla = Integer.parseInt(this.sPref.getString(AudioDialogActivity.VERSION_BASMALLA, "0"));
        if (this.bez_interval) {
            this.chtecKorana_papk = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL, AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL);
            this.lastBezIntervalQuranChtec = this.chtecKorana_papk;
            this.indx_Cthec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX, 17);
            this.isAutoChtecIntervalMode = false;
            this.stars = this.sPref.getStringSet(AudioDialogActivity.STARTS_BEZiNTRVL, new LinkedHashSet());
            this.translateTextVer = this.sPref.getString(AudioDialogActivity.SELECTED_TEXT_TRANSLATE, AudioDialogActivity.TEXT_TRANSLATE_OLD);
            this.transTafsirTextVer = this.sPref.getString(AudioDialogActivity.SELECTED_TEXT_TRANSLATE_TAFSIR, AudioDialogActivity.TEXT_TRANS_TAFSIR_OLD);
        } else {
            this.chtecKorana_papk = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            this.indx_Cthec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, 17);
            this.isAutoChtecIntervalMode = this.sPref.getBoolean(AudioDialogActivity.AUTO_INTERVAL_CHTEC, false);
            this.stars = this.sPref.getStringSet(AudioDialogActivity.IZBRANNIE_CHTECI, new LinkedHashSet());
        }
        this.isStarDynamChtech = this.sPref.getBoolean(AudioDialogActivity.PLAY_RANDOM_STARS, false);
        this.isGoToNextSura = this.sPref.getBoolean(AudioDialogActivity.PLAY_AFTER_NEXT_SURA, false);
        this.isWaitSeeking = this.sPref.getBoolean("WaitWhileSeekPos", true);
        this.volumeQuran = this.sPref.getFloat(DialogSoundVolume.QURAN_VOLUME, 1.0f);
        this.volumePerevod = this.sPref.getFloat(DialogSoundVolume.TRANSLATE_VOLUME, 1.0f);
        this.volumeTafsir = this.sPref.getFloat(DialogSoundVolume.TAFSIR_VOLUME, 0.6f);
        this.rvbFx_level = this.sPref.getFloat(DialogSoundEffects.FX_AUX_FX_LEVEL, DialogSoundEffects.RVB_DEF_VALUES[0]);
        this.rvbFx_Filtr = this.sPref.getInt(DialogSoundEffects.FX_HI_FILTR, DialogSoundEffects.RVB_DEF_VALUES[1]);
        this.rvbFx_Decay = this.sPref.getInt(DialogSoundEffects.FX_DECAY, DialogSoundEffects.RVB_DEF_VALUES[2]);
        this.rvbFx_Density = this.sPref.getInt(DialogSoundEffects.FX_DENSITY, DialogSoundEffects.RVB_DEF_VALUES[3]);
        this.rvbFx_Room = this.sPref.getInt(DialogSoundEffects.FX_ROOM, DialogSoundEffects.RVB_DEF_VALUES[4]);
        this.rvbFx_Diffusion = this.sPref.getInt(DialogSoundEffects.FX_DIFFUSION, DialogSoundEffects.RVB_DEF_VALUES[5]);
        this.rvbFx_lvl_reflect = this.sPref.getInt(DialogSoundEffects.FX_LVL_REFLECT, DialogSoundEffects.RVB_DEF_VALUES[6]);
        this.rvbFx_delay_reflect = this.sPref.getInt(DialogSoundEffects.FX_DELAY_REFLECT, DialogSoundEffects.RVB_DEF_VALUES[7]);
        this.rvbFx_lvl_reverb = this.sPref.getInt(DialogSoundEffects.FX_LVL_REVERB, DialogSoundEffects.RVB_DEF_VALUES[8]);
        this.rvbFx_delay_reverb = this.sPref.getInt(DialogSoundEffects.FX_DELAY_REVERB, DialogSoundEffects.RVB_DEF_VALUES[9]);
        this.play_Quran = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.QURAN_ON_AUDIO, true));
        this.play_Translate = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.TRANSLATE_ON_AUDIO, true));
        this.play_Tafsir = Boolean.valueOf(this.sPref.getBoolean(DialogSoundVolume.TAFSIR_ON_AUDIO, true));
        this.isReverbQuranEND = this.sPref.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_END, false);
        this.isReverbQuranALL = this.sPref.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_ALL, false);
        this.isReverbBindSession = this.sPref.getBoolean(DialogSoundEffects.FX_REVERB_BIND_SESSION, false);
        this.isReverbTranslate = this.sPref.getBoolean("reverb_OnOff_Translate", true);
        this.isSoftVolume_IN = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SOFT_IN, true);
        this.isSAWvolumeIn = this.sPref.getBoolean(DialogSoundVolume.VOLUME_SAW_IN, true);
        this.timeCorrection = Integer.parseInt(this.sPref.getString("synchron_Audio", "0"));
    }

    @Override
    public void onSharedPreferenceChanged(SharedPreferences sharedPreferences, String str) {
        AppLog.d("myLogs", "Quran_Audio_Service onSharedPreferenceChanged " + str);
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null && mediaPlayer.isPlaying()) {
            char c = 65535;
            switch (str.hashCode()) {
                case -1553775662:
                    if (str.equals(DialogSoundEffects.FX_AUX_FX_LEVEL)) {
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
                    if (str.equals(DialogSoundEffects.FX_ROOM)) {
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
                setNewFxReverValue(sharedPreferences.getFloat(str, DialogSoundEffects.RVB_DEF_VALUES[0]), DialogSoundEffects.FX_AUX_FX_LEVEL);
                return;
            }
            if (c == 4) {
                setNewFxReverValue(sharedPreferences.getInt(str, DialogSoundEffects.RVB_DEF_VALUES[4]), DialogSoundEffects.FX_ROOM);
                return;
            }
            if (str.contains(DialogSoundEffects.FX_VIRTUALIZER_ON_OFF_CommPref)) {
                setVirtualizationFX(str);
                return;
            }
            if (str.contains(DialogSoundEffects.FX_VIRTUALIZER_STRENGTH_CommPref)) {
                setNewFxVirtValue(str);
                return;
            }
            if (str.contains(DialogSoundEffects.FX_EQUALIZER_ON_OFF_CommPref)) {
                setEqualizerFX(str);
                return;
            }
            if (str.contains(DialogSoundEffects.EQUALIZER_BAND)) {
                setNewEqualizerFreqValue(str);
                return;
            }
            if (str.equals(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_ALL) | str.equals(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_END)) {
                removeAudioFX();
                if (sharedPreferences.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_ALL, false)) {
                    this.isReverbQuranALL = true;
                    reverbation_ALL_Aya(this.bez_interval ? this.mediaPlayerQURAN : this.mediaPlayer, true);
                }
                if (sharedPreferences.getBoolean(DialogSoundEffects.FX_QURAN_REVERB_ON_OFF_END, false)) {
                    this.isReverbQuranEND = true;
                    if ((this.bez_interval && this.isReverbQuranEND) && this.audioTextPlayer == 1 && kolichestvo_Vosproizvodimogo_AudioTexta() == 1) {
                        reverbationIn_Aya_END(this.mediaPlayerQURAN, true);
                        return;
                    }
                    return;
                }
                return;
            }
            if (str.equals(SettingsAudio.DATA_PATH)) {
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



    private void showNotification() {
        RemoteViews remoteViews = new RemoteViews(getPackageName(), R.layout.player_quran_status_bar);
        RemoteViews remoteViews2 = new RemoteViews(getPackageName(), R.layout.player_quran_status_bar_expanded);
        remoteViews.setViewVisibility(R.id.status_bar_icon, 0);
        remoteViews.setViewVisibility(R.id.status_bar_album_art, 8);
        remoteViews2.setImageViewBitmap(R.id.status_bar_album_art, PlayerConstants.getDefaultPlayerIcon(this));
        Intent intent = new Intent(this, (Class<?>) SurahListScreen.class);
        intent.setAction("app.sakina.reader.services.RecitationService");
        intent.setFlags(268468224);
        PendingIntent activity = PendingIntent.getActivity(this, 0, intent, 0);
        Intent intent2 = new Intent(this, (Class<?>) RecitationService.class);
        intent2.putExtra("MP_NEW_STATE", 4);
        PendingIntent service = PendingIntent.getService(this, 0, intent2, 0);
        Intent intent3 = new Intent(this, (Class<?>) RecitationService.class);
        intent3.putExtra("MP_NEW_STATE", 7);
        PendingIntent service2 = PendingIntent.getService(this, 0, intent3, 0);
        Intent intent4 = new Intent(this, (Class<?>) RecitationService.class);
        intent4.putExtra("MP_NEW_STATE", 4);
        PendingIntent service3 = PendingIntent.getService(this, 0, intent4, 0);
        Intent intent5 = new Intent(this, (Class<?>) RecitationService.class);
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
        Intent intent = new Intent(this, (Class<?>) RecitationService.class);
        intent.putExtra("MP_NEW_STATE", i);
        return intent;
    }

    private void createPendings() {
        this.appContext = getApplicationContext();
        Context context = this.appContext;
        this.settingsIntent = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) AudioDialogActivity.class).putExtra(StartQuranMode.WHAT_QURAN_KEY, this.whatPlayer).addFlags(536870912), 134217728);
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
        this.pi = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) SurahListScreen.class).addFlags(268468224).putExtra("nomerSuri", this.posSura).putExtra("nomerAya", this.posAya - 1), 134217728);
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
        this.pi = PendingIntent.getActivity(context, 0, new Intent(context, (Class<?>) SurahListScreen.class).addFlags(268468224).putExtra("nomerSuri", this.posSura).putExtra("nomerAya", this.posAya - 1), 134217728);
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
                this.mNotificationBuilder.setSmallIcon(R.drawable.ic_stat_icon_notif).setColor(this.mNotificationColor).setOngoing(true).setContentTitle(getString(R.string.app_name)).setContentIntent(this.pi).setVisibility(1).addAction(R.drawable.ic_player_notif_back, "Назад", this.previousIntent).addAction(R.drawable.ic_player_notif_pause, "Пауза", this.pause_play_Intent).addAction(R.drawable.ic_player_notif_next, "Вперед", this.nextIntent).addAction(R.drawable.ic_player_notif_stop, "стоп", this.stopIntent).setShowWhen(false).setWhen(0L).setLargeIcon(this.mNotificationIcon).setStyle(new androidx.media.app.NotificationCompat.MediaStyle().setShowActionsInCompactView(0, 1, 2, 3).setMediaSession(this.mMediaSessionCompat.getSessionToken()));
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
                this.mPausedNotificationBuilder.setSmallIcon(R.drawable.ic_stat_icon_notif).setColor(this.mNotificationColor).setOngoing(true).setContentTitle(getString(R.string.app_name)).setContentIntent(this.pi).setVisibility(1).addAction(R.drawable.ic_player_notif_settings, PanelLayout.SETTINGS, this.settingsIntent).addAction(R.drawable.ic_player_notif_play, getString(R.string.play), this.pause_play_Intent).addAction(R.drawable.ic_player_notif_stop, "стоп", this.stopIntent).setShowWhen(false).setWhen(0L).setLargeIcon(this.mNotificationIcon).setStyle(new androidx.media.app.NotificationCompat.MediaStyle().setShowActionsInCompactView(0, 1, 2).setMediaSession(this.mMediaSessionCompat.getSessionToken()));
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

    public void showToast(final String str) {
        this.handler.post(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(RecitationService.this.ctx, str, 1).show();
            }
        });
    }
}
