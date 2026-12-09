package ing.galgaev.quran.common;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.media.MediaPlayer;
import android.media.audiofx.EnvironmentalReverb;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Handler;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.Toast;
import ing.galgaev.quran.Q_VisualAya;
import ing.galgaev.quran.R;
import ing.galgaev.quran.activity.AudioDlg_Activity;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.database.DB_Timings;
import ing.galgaev.quran.download.DownloadInetFile;
import ing.galgaev.quran.download.MyFileChecker;
import ing.galgaev.quran.menu.MenuF_Fonts;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;

/* loaded from: classes.dex */
public class PlayQuran_Visual_Original {
    static final String D0 = "0";
    static final String D00 = "00";
    static String DB_URL_BEGIN = "http://android.quran.com/data/databases/audio//";
    static final String IN_DIR = "/";
    static final String MP3 = ".mp3";
    static String vaiQURANdir;
    boolean Dynamic_chtec;
    boolean Sledovat_chtec;
    boolean bez_interval;
    ImageView btBack;
    ImageView btNext;
    ImageView btPlayPause;
    ImageView btSettings;
    ImageView btStop;
    String chtecKorana_adr;
    String[] chteci_DB_names;
    String[] chteci_random;
    String[] chteci_values;
    private Context ctx;
    MyFileChecker fileChecker;
    Timer firsTimer;
    Handler h;
    int indxChtec;
    private boolean isRootClassDestroyed;
    int[] kol_ayatov;
    Q_VisualAya.Content mContentScrollView;
    MediaPlayer mediaPlayer;
    MediaPlayer mediaPlayerToRelease;
    MediaPlayer mediaPrepareNextAya;
    LinearLayout player_panel;
    private int posAya;
    private int posSura;
    DownloadInetFile predvaritDownload;
    Q_VisualAya rootClass;
    SharedPreferences sPref;
    Thread softReverbOutThread;
    private int stopLastAyaRolik;
    DB_Timings timeDB;
    List<Integer> timingList;
    DownloadInetFile zagruzPotok;
    final String EVERY_SURA = Quran_Audio_Service.URL_BEZINT_QURANICAUDIO;
    private boolean reverbationState = false;
    private int mediaPlayerState = 2;
    private final int MP_STATE_PLAYING = 1;
    private final int MP_STATE_PAUSING = 2;
    private final int MP_STATE_PREPARING = 3;
    boolean isSomeChanges = false;
    private boolean isCanceled = false;
    Runnable currentAudioPositionMP = new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.3
        @Override // java.lang.Runnable
        public void run() {
            if (PlayQuran_Visual_Original.this.mediaPlayer != null && PlayQuran_Visual_Original.this.mediaPlayer.isPlaying()) {
                int currentPosition = PlayQuran_Visual_Original.this.mediaPlayer.getCurrentPosition();
                if (PlayQuran_Visual_Original.this.posAya < 0) {
                    return;
                }
                if (currentPosition >= PlayQuran_Visual_Original.this.timingList.get(PlayQuran_Visual_Original.this.posAya).intValue() - 300) {
                    if (PlayQuran_Visual_Original.this.stopLastAyaRolik != -1 && PlayQuran_Visual_Original.this.niceReadQuranMPend()) {
                        return;
                    }
                    if (!PlayQuran_Visual_Original.this.isSomeChanges) {
                        if (PlayQuran_Visual_Original.this.kol_ayatov[PlayQuran_Visual_Original.this.posSura - 1] < PlayQuran_Visual_Original.this.posAya + 1) {
                            PlayQuran_Visual_Original.this.mediaPlayer.setOnCompletionListener(PlayQuran_Visual_Original.this.onCompletionWithTimerListener);
                            PlayQuran_Visual_Original.this.stopHandler();
                        } else {
                            PlayQuran_Visual_Original.access$108(PlayQuran_Visual_Original.this);
                            PlayQuran_Visual_Original.this.rootVisualPositon();
                        }
                        Log.d(DB_GBookmarks.LOG_TAG, "new Runnable() currentAudioPositionMP  END ");
                    } else {
                        PlayQuran_Visual_Original playQuran_Visual_Original = PlayQuran_Visual_Original.this;
                        playQuran_Visual_Original.isSomeChanges = false;
                        playQuran_Visual_Original.releaseMP();
                        PlayQuran_Visual_Original.access$108(PlayQuran_Visual_Original.this);
                        PlayQuran_Visual_Original.this.startFirstPlay();
                        return;
                    }
                }
                PlayQuran_Visual_Original.this.h.postDelayed(PlayQuran_Visual_Original.this.currentAudioPositionMP, 400L);
                return;
            }
            Log.d(DB_GBookmarks.LOG_TAG, "Прерываем  - currentAudioPositionMP");
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionWithTimerListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.6
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            PlayQuran_Visual_Original.this.set_1_Aya();
            PlayQuran_Visual_Original.this.releaseMP();
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.7
        @Override // android.media.MediaPlayer.OnCompletionListener
        public void onCompletion(MediaPlayer mediaPlayer) {
            Log.d(DB_GBookmarks.LOG_TAG, "---ОКОНЧАНИЕ");
            Log.d(DB_GBookmarks.LOG_TAG, "---ПЛЕЕР НЕ МЕНЯЛСЯ---");
            PlayQuran_Visual_Original playQuran_Visual_Original = PlayQuran_Visual_Original.this;
            playQuran_Visual_Original.mediaPlayerToRelease = playQuran_Visual_Original.mediaPlayer;
            PlayQuran_Visual_Original playQuran_Visual_Original2 = PlayQuran_Visual_Original.this;
            playQuran_Visual_Original2.mediaPlayer = null;
            if (playQuran_Visual_Original2.posAya >= PlayQuran_Visual_Original.this.kol_ayatov[PlayQuran_Visual_Original.this.posSura - 1]) {
                PlayQuran_Visual_Original.this.set_1_Aya();
                PlayQuran_Visual_Original.this.releaseOldMP();
                return;
            }
            PlayQuran_Visual_Original.access$108(PlayQuran_Visual_Original.this);
            if (PlayQuran_Visual_Original.this.isSomeChanges) {
                PlayQuran_Visual_Original.this.startFirstPlay();
                PlayQuran_Visual_Original.this.isSomeChanges = false;
            } else {
                if (PlayQuran_Visual_Original.this.predvaritDownload == null) {
                    PlayQuran_Visual_Original.this.playNOW();
                    return;
                }
                Timer timer = new Timer();
                PlayQuran_Visual_Original playQuran_Visual_Original3 = PlayQuran_Visual_Original.this;
                timer.schedule(playQuran_Visual_Original3.new MyTimerTask(timer, playQuran_Visual_Original3.predvaritDownload), 500L, 1000L);
            }
        }
    };
    View.OnClickListener onPlayPauseClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.12
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Log.d(DB_GBookmarks.LOG_TAG, "Состояние проигрывателя " + PlayQuran_Visual_Original.this.mediaPlayerState);
            int i = PlayQuran_Visual_Original.this.mediaPlayerState;
            if (i == 1) {
                if (PlayQuran_Visual_Original.this.mediaPlayer == null || !PlayQuran_Visual_Original.this.mediaPlayer.isPlaying()) {
                    return;
                }
                PlayQuran_Visual_Original.this.mediaPlayer.pause();
                PlayQuran_Visual_Original.this.state_PAUSE();
                PlayQuran_Visual_Original.this.rootClass.clickedPause();
                return;
            }
            if (i != 2) {
                if (i != 3) {
                    return;
                }
                PlayQuran_Visual_Original.this.waiting();
                return;
            }
            if (PlayQuran_Visual_Original.this.mediaPlayer == null) {
                PlayQuran_Visual_Original.this.startFirstPlay();
            } else if (!PlayQuran_Visual_Original.this.mediaPlayer.isPlaying()) {
                PlayQuran_Visual_Original.this.mediaPlayer.start();
                PlayQuran_Visual_Original.this.state_PLAY();
                if (PlayQuran_Visual_Original.this.bez_interval) {
                    PlayQuran_Visual_Original.this.h.post(PlayQuran_Visual_Original.this.currentAudioPositionMP);
                }
            }
            PlayQuran_Visual_Original.this.rootClass.clickedPlay();
        }
    };
    View.OnClickListener onStopClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.13
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            PlayQuran_Visual_Original.this.set_1_Aya();
            PlayQuran_Visual_Original.this.releaseMP();
            PlayQuran_Visual_Original.this.killTimer();
        }
    };
    View.OnClickListener onBackClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.14
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (PlayQuran_Visual_Original.this.mediaPlayerState == 3) {
                PlayQuran_Visual_Original.this.waiting();
                return;
            }
            PlayQuran_Visual_Original.access$110(PlayQuran_Visual_Original.this);
            if (PlayQuran_Visual_Original.this.posAya < 1) {
                PlayQuran_Visual_Original.this.posAya = 1;
            } else if (PlayQuran_Visual_Original.this.bez_interval) {
                PlayQuran_Visual_Original.this.changeTimePosiotionMP();
            } else {
                PlayQuran_Visual_Original.this.releaseMP();
                PlayQuran_Visual_Original.this.startFirstPlay();
            }
        }
    };
    View.OnClickListener onNextClickListener = new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.15
        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (PlayQuran_Visual_Original.this.mediaPlayerState == 3) {
                PlayQuran_Visual_Original.this.waiting();
                return;
            }
            PlayQuran_Visual_Original.access$108(PlayQuran_Visual_Original.this);
            if (PlayQuran_Visual_Original.this.posAya > PlayQuran_Visual_Original.this.kol_ayatov[PlayQuran_Visual_Original.this.posSura - 1]) {
                PlayQuran_Visual_Original.this.posAya = 1;
            }
            if (PlayQuran_Visual_Original.this.bez_interval) {
                PlayQuran_Visual_Original.this.changeTimePosiotionMP();
            } else {
                PlayQuran_Visual_Original.this.releaseMP();
                PlayQuran_Visual_Original.this.startFirstPlay();
            }
        }
    };
    int rever = -9000;

    static /* synthetic */ int access$108(PlayQuran_Visual_Original playQuran_Visual_Original) {
        int i = playQuran_Visual_Original.posAya;
        playQuran_Visual_Original.posAya = i + 1;
        return i;
    }

    static /* synthetic */ int access$110(PlayQuran_Visual_Original playQuran_Visual_Original) {
        int i = playQuran_Visual_Original.posAya;
        playQuran_Visual_Original.posAya = i - 1;
        return i;
    }

    public PlayQuran_Visual_Original(Context context, int i, int i2, int[] iArr, Q_VisualAya.Content content) {
        this.ctx = context;
        this.rootClass = (Q_VisualAya) context;
        Log.d(DB_GBookmarks.LOG_TAG, "Создали ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
        this.posSura = i;
        this.posAya = i2;
        this.kol_ayatov = iArr;
        this.mContentScrollView = content;
        sPrefLoad();
        layouts();
        Bottoms();
        vaiQURANdir = VaiFolder.getPath_vaiQuran(context);
        this.fileChecker = new MyFileChecker(context);
        this.chteci_DB_names = context.getResources().getStringArray(R.array.chteci_db_timings);
        this.h = new Handler();
        this.stopLastAyaRolik = -1;
    }

    private int getChtecIndex(String str) {
        if (this.bez_interval) {
            this.chteci_values = this.ctx.getResources().getStringArray(R.array.chteci_value_bezinterval);
        } else {
            this.chteci_values = this.ctx.getResources().getStringArray(R.array.chteci_value);
        }
        this.chteci_random = this.ctx.getResources().getStringArray(R.array.chteci_random_read);
        String[] strArr = this.chteci_values;
        int length = strArr.length;
        int i = 0;
        for (int i2 = 0; i2 < length && !strArr[i2].equals(str); i2++) {
            i++;
        }
        return i;
    }

    public PlayQuran_Visual_Original(Context context, int i, int i2, int i3, String str, int[] iArr, Q_VisualAya.Content content) {
        this.ctx = context;
        this.rootClass = (Q_VisualAya) context;
        Log.d(DB_GBookmarks.LOG_TAG, "Создали ПЛЕЕЕЕР КРАСИВОЕ ЧТЕНИЕ ");
        this.posSura = i;
        this.posAya = i2;
        this.kol_ayatov = iArr;
        this.mContentScrollView = content;
        sPrefLoad();
        this.bez_interval = true;
        this.chtecKorana_adr = str;
        this.stopLastAyaRolik = i3;
        layouts();
        Bottoms();
        vaiQURANdir = VaiFolder.getPath_vaiQuran(context);
        this.fileChecker = new MyFileChecker(context);
        this.chteci_DB_names = context.getResources().getStringArray(R.array.chteci_db_timings);
        this.rootClass.niceReadVideoClipInit();
        this.h = new Handler();
        this.h.postDelayed(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.1
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Visual_Original.this.rootClass.randomDynColorTextPrefer();
                PlayQuran_Visual_Original.this.rootClass.hideUi();
                PlayQuran_Visual_Original.this.startFirstPlay();
            }
        }, 500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void startFirstPlay() {
        Log.d(DB_GBookmarks.LOG_TAG, "---ПЕРВЫЙ пуск ПРОИГРЫВАТЕЛЯ");
        MediaPlayer mediaPlayer = this.mediaPrepareNextAya;
        if (mediaPlayer != null) {
            mediaPlayer.reset();
            this.mediaPrepareNextAya.release();
            this.mediaPrepareNextAya = null;
        }
        state_PREPARING();
        if (!fileExist(this.posAya)) {
            DownloadInetFile fileDownloading = fileDownloading(this.posSura, this.posAya);
            if (fileDownloading != null) {
                killTimer();
                this.firsTimer = new Timer();
                this.firsTimer.schedule(new MyTimerTask(this.firsTimer, fileDownloading), 1000L, 500L);
                return;
            }
            return;
        }
        playNOW();
    }

    String dbPathMaker(String str) {
        String str2 = vaiQURANdir + str + "/" + this.chteci_DB_names[this.indxChtec] + ".db";
        Log.d(DB_GBookmarks.LOG_TAG, "Адрес базы Данных - " + str2);
        return str2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playNOW() {
        List<Integer> list = this.timingList;
        if (list != null) {
            list.clear();
        }
        Log.d(DB_GBookmarks.LOG_TAG, " playNOW() логика: \"Файлы\" или Тайминги Play");
        if (this.bez_interval) {
            makeTimerList();
        } else {
            playAYA();
        }
    }

    private void makeTimerList() {
        if (this.chtecKorana_adr.contains("haidan")) {
            this.timingList = new ArrayList();
            for (int i : this.ctx.getResources().getIntArray(R.array.muhammad_alhaidan3)) {
                this.timingList.add(Integer.valueOf(i));
            }
            playSURA();
            return;
        }
        if (new File(dbPathMaker(this.chtecKorana_adr)).exists()) {
            this.timeDB = new DB_Timings(this.ctx);
            this.timeDB.open(dbPathMaker(this.chtecKorana_adr));
            this.timingList = this.timeDB.getTimingArray(this.posSura);
            playSURA();
            return;
        }
        DownloadInetFile fileDownloading = fileDownloading(-1, -1);
        if (fileDownloading != null) {
            killTimer();
            this.firsTimer = new Timer();
            this.firsTimer.schedule(new MyTimerTask(this.firsTimer, fileDownloading), 1000L, 500L);
        }
    }

    private void playSURA() {
        try {
            Log.d(DB_GBookmarks.LOG_TAG, "playSURA() ГОТОВИМ Всю СУРУ на месте Play");
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setAudioStreamType(3);
            this.mediaPlayer.setDataSource(this.ctx, ayaMakeUri(this.posSura, this.posAya));
            if (this.reverbationState) {
                reverbPreset(this.mediaPlayer, this.reverbationState);
            }
            this.mediaPlayer.prepare();
            this.mediaPlayer.setVolume(0.0f, 0.0f);
            new Thread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.2
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        int intValue = PlayQuran_Visual_Original.this.timingList.get(PlayQuran_Visual_Original.this.posAya - 1).intValue();
                        int i = 100;
                        while (true) {
                            PlayQuran_Visual_Original.this.mediaPlayer.seekTo(intValue);
                            PlayQuran_Visual_Original.this.mediaPlayer.start();
                            TimeUnit.MILLISECONDS.sleep(i);
                            if (PlayQuran_Visual_Original.this.isCanceled) {
                                break;
                            }
                            Log.d(DB_GBookmarks.LOG_TAG, i + " time : " + PlayQuran_Visual_Original.this.mediaPlayer.getCurrentPosition() + "  <  " + intValue);
                            i += 100;
                            if (i == 5000) {
                                PlayQuran_Visual_Original.this.h.post(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.2.1
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Не могу включить данный Аят", 1).show();
                                    }
                                });
                                break;
                            } else if (PlayQuran_Visual_Original.this.mediaPlayer.getCurrentPosition() > intValue) {
                                break;
                            }
                        }
                        PlayQuran_Visual_Original.this.h.post(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.2.2
                            @Override // java.lang.Runnable
                            public void run() {
                                PlayQuran_Visual_Original.this.lets_GO();
                            }
                        });
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
            }).start();
        } catch (IOException unused) {
            Log.d(DB_GBookmarks.LOG_TAG, "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            Log.d(DB_GBookmarks.LOG_TAG, "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            Log.d(DB_GBookmarks.LOG_TAG, "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            Log.d(DB_GBookmarks.LOG_TAG, "URI cannot be accessed, permissed needed");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void lets_GO() {
        if (this.isCanceled) {
            return;
        }
        this.mediaPlayer.setVolume(1.0f, 1.0f);
        this.mediaPlayer.seekTo(this.timingList.get(this.posAya - 1).intValue());
        this.mediaPlayer.start();
        state_PLAY();
        rootVisualPositon();
        if (this.stopLastAyaRolik == this.posAya) {
            reverbationIn_Aya_END(this.mediaPlayer, true);
        }
        this.h.post(this.currentAudioPositionMP);
    }

    void stopHandler() {
        if (this.bez_interval) {
            Log.d(DB_GBookmarks.LOG_TAG, "stopHandler()");
            Handler handler = this.h;
            if (handler != null) {
                handler.removeCallbacks(this.currentAudioPositionMP);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean niceReadQuranMPend() {
        Log.d(DB_GBookmarks.LOG_TAG, "niceReadQuranClip stop stopLastAyaRolik = " + this.stopLastAyaRolik + " posAya = " + this.posAya);
        if (this.stopLastAyaRolik - 1 == this.posAya) {
            reverbationIn_Aya_END(this.mediaPlayer, true);
        }
        if (this.stopLastAyaRolik != this.posAya) {
            return false;
        }
        this.mediaPlayer.setVolume(0.0f, 0.0f);
        this.mediaPlayer.setAuxEffectSendLevel(0.0f);
        this.h.postDelayed(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.4
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Visual_Original.this.releaseMP();
                if (PlayQuran_Visual_Original.this.rootClass != null) {
                    PlayQuran_Visual_Original.this.rootClass.finish();
                }
            }
        }, 7600L);
        this.h.postDelayed(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.5
            @Override // java.lang.Runnable
            public void run() {
                if (PlayQuran_Visual_Original.this.rootClass == null || (!PlayQuran_Visual_Original.this.rootClass.isActivityResumed && !(!PlayQuran_Visual_Original.this.isRootClassDestroyed))) {
                    return;
                }
                PlayQuran_Visual_Original.this.rootClass.hideUi();
                PlayQuran_Visual_Original.this.set_1_Aya();
            }
        }, 4600L);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeTimePosiotionMP() {
        rootVisualPositon();
        this.h.post(this.currentAudioPositionMP);
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            mediaPlayer.seekTo(this.timingList.get(this.posAya - 1).intValue());
            this.mediaPlayer.start();
            state_PLAY();
            return;
        }
        startFirstPlay();
    }

    private void playAYA() {
        Log.d(DB_GBookmarks.LOG_TAG, "********-Один аят Play " + ayaMakeUri(this.posSura, this.posAya));
        try {
            if (this.mediaPrepareNextAya == null) {
                Log.d(DB_GBookmarks.LOG_TAG, "Приготовил Аят на месте Play");
                this.mediaPlayer = new MediaPlayer();
                this.mediaPlayer.setAudioStreamType(3);
                this.mediaPlayer.setDataSource(this.ctx, ayaMakeUri(this.posSura, this.posAya));
                if (this.reverbationState) {
                    reverbPreset(this.mediaPlayer, this.reverbationState);
                }
                this.mediaPlayer.prepare();
                this.mediaPlayer.start();
            } else {
                Log.d(DB_GBookmarks.LOG_TAG, "Файл Заготовка Play");
                if (this.reverbationState) {
                    reverbPreset(this.mediaPrepareNextAya, this.reverbationState);
                }
                this.mediaPrepareNextAya.start();
                this.mediaPlayer = this.mediaPrepareNextAya;
                this.mediaPrepareNextAya = null;
            }
            rootVisualPositon();
            state_PLAY();
            if (this.Dynamic_chtec) {
                this.chtecKorana_adr = this.chteci_random[new Random().nextInt(this.chteci_random.length)];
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
            Log.d(DB_GBookmarks.LOG_TAG, "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            Log.d(DB_GBookmarks.LOG_TAG, "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            Log.d(DB_GBookmarks.LOG_TAG, "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            Log.d(DB_GBookmarks.LOG_TAG, "URI cannot be accessed, permissed needed");
        }
        releaseOldMP();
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
        File file = new File(vaiQURANdir + make_mp3_adress(this.posSura, i));
        if (!file.exists()) {
            this.fileChecker.deleteDatafromPref_FileRecovered(vaiQURANdir + make_mp3_adress(this.posSura, i));
            return false;
        }
        if (!checkFile(file, i)) {
            return false;
        }
        Log.d(DB_GBookmarks.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean checkFile(File file, int i) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_mp3_adress(this.posSura, i)) <= -1) {
            return true;
        }
        Log.d(DB_GBookmarks.LOG_TAG, make_mp3_adress(this.posSura, i) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
        return false;
    }

    private DownloadInetFile fileDownloading(int i, int i2) {
        final String str;
        String str2;
        Boolean valueOf = Boolean.valueOf((i2 == -1) & (i == -1));
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            Log.d(DB_GBookmarks.LOG_TAG, "Запускаю AsyncTask для скачивания " + ((String) null));
            if (!valueOf.booleanValue()) {
                str2 = generateURL(i, i2);
                chtecKorana_DIR();
                this.zagruzPotok = new DownloadInetFile(this.ctx, vaiQURANdir + make_mp3_adress(i, i2), false);
            } else {
                String str3 = this.chteci_DB_names[this.indxChtec] + ".zip";
                str2 = DB_URL_BEGIN + str3;
                this.zagruzPotok = new DownloadInetFile(this.ctx, vaiQURANdir + this.chtecKorana_adr + "/" + str3, true);
            }
            this.zagruzPotok.execute(str2);
            return this.zagruzPotok;
        }
        if (valueOf.booleanValue()) {
            str = "Не могу скачать интервалы, включите Интернет";
        } else {
            str = "Аят " + i2 + " (чтец ... ) нет на SD\nи нет Интернета (скачать)";
        }
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.8
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(PlayQuran_Visual_Original.this.ctx, str, 1).show();
                PlayQuran_Visual_Original.this.state_PAUSE();
            }
        });
        return null;
    }

    public String getImyaChteca() {
        return this.ctx.getResources().getStringArray(this.bez_interval ? R.array.chteci_timings_title_lv : R.array.chteci_title_lv)[this.indxChtec];
    }

    class MyTimerTask extends TimerTask {
        DownloadInetFile taskDownloading;
        Timer timer;

        MyTimerTask(Timer timer, DownloadInetFile downloadInetFile) {
            this.timer = timer;
            this.taskDownloading = downloadInetFile;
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
                    Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i);
                    ((Activity) PlayQuran_Visual_Original.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.MyTimerTask.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if ((i == 200) | (i == 206)) {
                                PlayQuran_Visual_Original.this.state_PLAY();
                                PlayQuran_Visual_Original.this.playNOW();
                                return;
                            }
                            int i2 = i;
                            if (i2 == 404) {
                                Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Такого Файла(данного чтеца) нет на сервере", 1).show();
                                PlayQuran_Visual_Original.this.state_PAUSE();
                                return;
                            }
                            if (((i2 != 404) & (i != 200)) && (i != 206)) {
                                Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Ошибка соединения - " + i, 1).show();
                                PlayQuran_Visual_Original.this.state_PAUSE();
                            }
                        }
                    });
                    this.timer.cancel();
                    this.timer.purge();
                } catch (ExecutionException e2) {
                    e2.printStackTrace();
                    i = 0;
                    Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i);
                    ((Activity) PlayQuran_Visual_Original.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.MyTimerTask.1
                        @Override // java.lang.Runnable
                        public void run() {
                            if ((i == 200) | (i == 206)) {
                                PlayQuran_Visual_Original.this.state_PLAY();
                                PlayQuran_Visual_Original.this.playNOW();
                                return;
                            }
                            int i2 = i;
                            if (i2 == 404) {
                                Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Такого Файла(данного чтеца) нет на сервере", 1).show();
                                PlayQuran_Visual_Original.this.state_PAUSE();
                                return;
                            }
                            if (((i2 != 404) & (i != 200)) && (i != 206)) {
                                Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Ошибка соединения - " + i, 1).show();
                                PlayQuran_Visual_Original.this.state_PAUSE();
                            }
                        }
                    });
                    this.timer.cancel();
                    this.timer.purge();
                }
                Log.d(DB_GBookmarks.LOG_TAG, "Результат в onPostExecute " + i);
                ((Activity) PlayQuran_Visual_Original.this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.MyTimerTask.1
                    @Override // java.lang.Runnable
                    public void run() {
                        if ((i == 200) | (i == 206)) {
                            PlayQuran_Visual_Original.this.state_PLAY();
                            PlayQuran_Visual_Original.this.playNOW();
                            return;
                        }
                        int i2 = i;
                        if (i2 == 404) {
                            Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Такого Файла(данного чтеца) нет на сервере", 1).show();
                            PlayQuran_Visual_Original.this.state_PAUSE();
                            return;
                        }
                        if (((i2 != 404) & (i != 200)) && (i != 206)) {
                            Toast.makeText(PlayQuran_Visual_Original.this.ctx, "Ошибка соединения - " + i, 1).show();
                            PlayQuran_Visual_Original.this.state_PAUSE();
                        }
                    }
                });
                this.timer.cancel();
                this.timer.purge();
            }
        }
    }

    public Uri getAyaUri() {
        if (fileExist(this.posAya)) {
            return ayaMakeUri(this.posSura, this.posAya);
        }
        return null;
    }

    Uri ayaMakeUri(int i, int i2) {
        return Uri.fromFile(new File(vaiQURANdir + make_mp3_adress(i, i2)));
    }

    private String make_mp3_adress(int i, int i2) {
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
        return this.chtecKorana_adr + "/" + valueOf + str + MP3;
    }

    private String generateURL(int i, int i2) {
        return (this.bez_interval ? Quran_Audio_Service.URL_BEZINT_QURANICAUDIO : Quran_Audio_Service.URL_EVERYAYA_INK) + make_mp3_adress(i, i2);
    }

    private void layouts() {
        this.player_panel = (LinearLayout) ((Activity) this.ctx).findViewById(R.id.linLay_player_panel);
        this.player_panel.setVisibility(0);
    }

    private void Bottoms() {
        this.btStop = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_stop);
        this.btNext = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_next);
        this.btBack = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_back);
        this.btSettings = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_setting);
        this.btPlayPause = (ImageView) ((Activity) this.ctx).findViewById(R.id.mp_play_pause);
        this.btPlayPause.setOnClickListener(this.onPlayPauseClickListener);
        this.btStop.setOnClickListener(this.onStopClickListener);
        this.btNext.setOnClickListener(this.onNextClickListener);
        this.btBack.setOnClickListener(this.onBackClickListener);
        this.btSettings.setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(PlayQuran_Visual_Original.this.ctx, AudioDlg_Activity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Visual");
                PlayQuran_Visual_Original.this.ctx.startActivity(intent);
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(R.id.text_switcher)).setOnClickListener(new View.OnClickListener() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                SharedPreferences.Editor edit = PlayQuran_Visual_Original.this.sPref.edit();
                if (PlayQuran_Visual_Original.this.sPref.getString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD).equals(MenuF_Fonts.FONT_KEY_PEREVOD)) {
                    edit.putString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_ARAB);
                } else {
                    edit.putString("lastFontPrefChoose", MenuF_Fonts.FONT_KEY_PEREVOD);
                }
                edit.apply();
            }
        });
    }

    void waiting() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.11
            @Override // java.lang.Runnable
            public void run() {
                Toast.makeText(PlayQuran_Visual_Original.this.ctx, "...", 0).show();
            }
        });
    }

    private void stopDownloadTask() {
        DownloadInetFile downloadInetFile = this.zagruzPotok;
        if (downloadInetFile != null) {
            downloadInetFile.cancel(false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void set_1_Aya() {
        this.posAya = 1;
        ((Activity) this.ctx).runOnUiThread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.16
            @Override // java.lang.Runnable
            public void run() {
                PlayQuran_Visual_Original.this.state_PAUSE();
            }
        });
        this.rootClass.playerEnd();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PLAY() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
        this.mediaPlayerState = 1;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void state_PAUSE() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_play);
        this.mediaPlayerState = 2;
    }

    private void state_PREPARING() {
        state_PLAY();
        this.mediaPlayerState = 3;
    }

    public void setNewPOSITION(int i, int i2) {
        this.posSura = i;
        this.posAya = i2;
        state_PAUSE();
        killTimer();
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            if (mediaPlayer.isPlaying()) {
                releaseMP();
                startFirstPlay();
            } else {
                releaseMP();
                state_PAUSE();
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void killTimer() {
        Timer timer = this.firsTimer;
        if (timer != null) {
            timer.cancel();
            this.firsTimer.purge();
            this.firsTimer = null;
            Log.d(DB_GBookmarks.LOG_TAG, "Таймер есть - обнуляем");
        }
    }

    private void closeTimingDB() {
        DB_Timings dB_Timings = this.timeDB;
        if (dB_Timings != null) {
            dB_Timings.close();
        }
    }

    public void releaseMP() {
        closeTimingDB();
        stopHandler();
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
        Log.d(DB_GBookmarks.LOG_TAG, "--- Затираем Предедущий аят Перед новым");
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

    public void destroyPlayer() {
        this.isCanceled = true;
        Log.d(DB_GBookmarks.LOG_TAG, "* destroyPlayer ");
        state_PAUSE();
        killTimer();
        releaseMP();
        releaseOldMP();
        this.h = null;
        this.isRootClassDestroyed = true;
        this.ctx = null;
        this.rootClass = null;
    }

    public void resumePlayer(Context context, int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "* resumePlayer ");
        this.ctx = context;
        this.isSomeChanges = true;
        this.posSura = i;
        if (mpIsPlaying()) {
            this.posAya = i2 - 1;
            Toast.makeText(context, "Следующее Аудио - Сура " + i + " аят " + i2, 1).show();
            return;
        }
        this.posAya = i2;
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

    public boolean mpIsPausing() {
        if (this.mediaPlayer != null) {
            return !r0.isPlaying();
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rootVisualPositon() {
        int i = this.posAya;
        if (i > 0) {
            this.rootClass.newAyaPlayer(i);
        } else {
            this.rootClass.newAyaPlayer(1);
        }
    }

    public void someMPchanges() {
        sPrefLoad();
        this.isSomeChanges = true;
    }

    public int getPlayingAya() {
        return this.posAya - 1;
    }

    public void sPrefLoad() {
        Log.d(DB_GBookmarks.LOG_TAG, "-- sPrefLoad ");
        this.sPref = this.ctx.getSharedPreferences("pref_Quran_Visual", 0);
        this.bez_interval = this.sPref.getBoolean(AudioDlg_Activity.IS_BEZiNTERVAL_MODE, false);
        if (this.bez_interval) {
            this.chtecKorana_adr = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL, AudioDlg_Activity.DEFAULT_CHTEC_BEZiNTRVL);
            this.indxChtec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_BEZiNTRVL_INDX, 17);
            this.Dynamic_chtec = false;
        } else {
            this.chtecKorana_adr = this.sPref.getString(AudioDlg_Activity.SELECTED_CHTEC_INTERVAL, AudioDlg_Activity.DEFAULT_CHTEC_INTERVAL);
            this.indxChtec = this.sPref.getInt(AudioDlg_Activity.SELECTED_CHTEC_INTRVL_INDX, 17);
            this.Dynamic_chtec = this.sPref.getBoolean(AudioDlg_Activity.AUTO_INTERVAL_CHTEC, false);
        }
        this.Sledovat_chtec = this.sPref.getBoolean("Sledovat_chtec", true);
    }

    private void chtecKorana_DIR() {
        File file = new File(vaiQURANdir, this.chtecKorana_adr);
        if (file.exists()) {
            return;
        }
        file.mkdirs();
    }

    public boolean getReverbation() {
        return this.reverbationState;
    }

    public void setReverbation(boolean z) {
        this.reverbationState = z;
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            reverbPreset(mediaPlayer, z);
        }
    }

    private void reverbPreset(MediaPlayer mediaPlayer, boolean z) {
        EnvironmentalReverb environmentalReverb = new EnvironmentalReverb(0, 0);
        environmentalReverb.setDecayHFRatio((short) 2000);
        environmentalReverb.setDecayTime(20000);
        environmentalReverb.setDensity((short) 1000);
        environmentalReverb.setRoomLevel((short) -1000);
        environmentalReverb.setDiffusion((short) 100);
        environmentalReverb.setReflectionsLevel((short) -4500);
        environmentalReverb.setReflectionsDelay(300);
        environmentalReverb.setReverbLevel((short) -5000);
        environmentalReverb.setReverbDelay(100);
        environmentalReverb.setEnabled(z);
        mediaPlayer.attachAuxEffect(environmentalReverb.getId());
        mediaPlayer.setAuxEffectSendLevel(1.0f);
    }

    private void reverbEnviron(MediaPlayer mediaPlayer) {
        EnvironmentalReverb environmentalReverb = new EnvironmentalReverb(1, mediaPlayer.getAudioSessionId());
        environmentalReverb.setDecayHFRatio((short) 1000);
        environmentalReverb.setDecayTime(10000);
        environmentalReverb.setDensity((short) 1000);
        environmentalReverb.setDiffusion((short) 1000);
        environmentalReverb.setReverbLevel((short) 1000);
        environmentalReverb.setReverbDelay(100);
        environmentalReverb.setEnabled(true);
        reverbStat(environmentalReverb);
        mediaPlayer.attachAuxEffect(environmentalReverb.getId());
    }

    public void reverbStat(EnvironmentalReverb environmentalReverb) {
        Log.d("prototype_reverbStat", String.format("decay hf ratio: %s, decay time: %s, density: %s, diffusion: %s, reflections delay: %s, reflections level: %s, reverb delay: %s, reverb level: %s, room hf level: %s, room level: %s", Short.valueOf(environmentalReverb.getDecayHFRatio()), Integer.valueOf(environmentalReverb.getDecayTime()), Short.valueOf(environmentalReverb.getDensity()), Short.valueOf(environmentalReverb.getDiffusion()), Integer.valueOf(environmentalReverb.getReflectionsDelay()), Short.valueOf(environmentalReverb.getReflectionsLevel()), Integer.valueOf(environmentalReverb.getReverbDelay()), Short.valueOf(environmentalReverb.getReverbLevel()), Short.valueOf(environmentalReverb.getRoomHFLevel()), Short.valueOf(environmentalReverb.getRoomLevel())));
    }

    private void reverbationIn_Aya_END(MediaPlayer mediaPlayer, boolean z) {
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

    public synchronized void reverChangeInEndRealTime(MediaPlayer mediaPlayer, final EnvironmentalReverb environmentalReverb) {
        this.rever = -8000;
        this.softReverbOutThread = new Thread(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.17
            @Override // java.lang.Runnable
            public void run() {
                do {
                    try {
                        Log.d(DB_GBookmarks.LOG_TAG, " do while ");
                        TimeUnit.MILLISECONDS.sleep(200L);
                        if (PlayQuran_Visual_Original.this.isCanceled) {
                            break;
                        }
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                        return;
                    } catch (RuntimeException e2) {
                        e2.printStackTrace();
                        return;
                    }
                } while (PlayQuran_Visual_Original.this.getAyaCurrentPos() < PlayQuran_Visual_Original.this.getDurationAya() - 1900);
                if (PlayQuran_Visual_Original.this.isCanceled) {
                    return;
                }
                PlayQuran_Visual_Original.this.h.post(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.17.1
                    @Override // java.lang.Runnable
                    public void run() {
                        environmentalReverb.setEnabled(true);
                    }
                });
                while (PlayQuran_Visual_Original.this.rever < 1) {
                    PlayQuran_Visual_Original.this.rever += 1000;
                    PlayQuran_Visual_Original.this.h.post(new Runnable() { // from class: ing.galgaev.quran.common.PlayQuran_Visual_Original.17.2
                        @Override // java.lang.Runnable
                        public void run() {
                            environmentalReverb.setReverbLevel((short) PlayQuran_Visual_Original.this.rever);
                        }
                    });
                    Log.d(DB_GBookmarks.LOG_TAG, "Ревербация " + PlayQuran_Visual_Original.this.rever);
                    TimeUnit.MILLISECONDS.sleep(200L);
                }
            }
        });
        this.softReverbOutThread.start();
    }
}
