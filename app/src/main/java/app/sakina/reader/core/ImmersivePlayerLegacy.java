package app.sakina.reader.core;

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
import app.sakina.reader.ImmersiveScreen;
import app.sakina.reader.R;
import app.sakina.reader.screens.AudioDialogActivity;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.storage.RecitationTimingsDb;
import app.sakina.reader.network.DownloadInternetFile;
import app.sakina.reader.network.FileIntegrityChecker;
import app.sakina.reader.settings.SettingsFonts;
import app.sakina.reader.services.RecitationService;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.Timer;
import java.util.TimerTask;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.TimeUnit;

public class ImmersivePlayerLegacy {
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
    FileIntegrityChecker fileChecker;
    Timer firsTimer;
    Handler h;
    int indxChtec;
    private boolean isRootClassDestroyed;
    int[] kol_ayatov;
    ImmersiveScreen.Content mContentScrollView;
    MediaPlayer mediaPlayer;
    MediaPlayer mediaPlayerToRelease;
    MediaPlayer mediaPrepareNextAya;
    LinearLayout player_panel;
    private int posAya;
    private int posSura;
    DownloadInternetFile predvaritDownload;
    ImmersiveScreen rootClass;
    SharedPreferences sPref;
    Thread softReverbOutThread;
    private int stopLastAyaRolik;
    RecitationTimingsDb timeDB;
    List<Integer> timingList;
    DownloadInternetFile zagruzPotok;
    final String EVERY_SURA = RecitationService.URL_BEZINT_QURANICAUDIO;
    private boolean reverbationState = false;
    private int mediaPlayerState = 2;
    private final int MP_STATE_PLAYING = 1;
    private final int MP_STATE_PAUSING = 2;
    private final int MP_STATE_PREPARING = 3;
    boolean isSomeChanges = false;
    private boolean isCanceled = false;
    Runnable currentAudioPositionMP = new Runnable() {
        @Override
        public void run() {
            if (ImmersivePlayerLegacy.this.mediaPlayer != null && ImmersivePlayerLegacy.this.mediaPlayer.isPlaying()) {
                int currentPosition = ImmersivePlayerLegacy.this.mediaPlayer.getCurrentPosition();
                if (ImmersivePlayerLegacy.this.posAya < 0) {
                    return;
                }
                if (currentPosition >= ImmersivePlayerLegacy.this.timingList.get(ImmersivePlayerLegacy.this.posAya).intValue() - 300) {
                    if (ImmersivePlayerLegacy.this.stopLastAyaRolik != -1 && ImmersivePlayerLegacy.this.niceReadQuranMPend()) {
                        return;
                    }
                    if (!ImmersivePlayerLegacy.this.isSomeChanges) {
                        if (ImmersivePlayerLegacy.this.kol_ayatov[ImmersivePlayerLegacy.this.posSura - 1] < ImmersivePlayerLegacy.this.posAya + 1) {
                            ImmersivePlayerLegacy.this.mediaPlayer.setOnCompletionListener(ImmersivePlayerLegacy.this.onCompletionWithTimerListener);
                            ImmersivePlayerLegacy.this.stopHandler();
                        } else {
                            ImmersivePlayerLegacy.access$108(ImmersivePlayerLegacy.this);
                            ImmersivePlayerLegacy.this.rootVisualPositon();
                        }
                        AppLog.d(BookmarksDb.LOG_TAG, "new Runnable() currentAudioPositionMP  END ");
                    } else {
                        ImmersivePlayerLegacy playQuran_Visual_Original = ImmersivePlayerLegacy.this;
                        playQuran_Visual_Original.isSomeChanges = false;
                        playQuran_Visual_Original.releaseMP();
                        ImmersivePlayerLegacy.access$108(ImmersivePlayerLegacy.this);
                        ImmersivePlayerLegacy.this.startFirstPlay();
                        return;
                    }
                }
                ImmersivePlayerLegacy.this.h.postDelayed(ImmersivePlayerLegacy.this.currentAudioPositionMP, 400L);
                return;
            }
            AppLog.d(BookmarksDb.LOG_TAG, "Прерываем  - currentAudioPositionMP");
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionWithTimerListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            ImmersivePlayerLegacy.this.set_1_Aya();
            ImmersivePlayerLegacy.this.releaseMP();
        }
    };
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            AppLog.d(BookmarksDb.LOG_TAG, "---ОКОНЧАНИЕ");
            AppLog.d(BookmarksDb.LOG_TAG, "---ПЛЕЕР НЕ МЕНЯЛСЯ---");
            ImmersivePlayerLegacy playQuran_Visual_Original = ImmersivePlayerLegacy.this;
            playQuran_Visual_Original.mediaPlayerToRelease = playQuran_Visual_Original.mediaPlayer;
            ImmersivePlayerLegacy playQuran_Visual_Original2 = ImmersivePlayerLegacy.this;
            playQuran_Visual_Original2.mediaPlayer = null;
            if (playQuran_Visual_Original2.posAya >= ImmersivePlayerLegacy.this.kol_ayatov[ImmersivePlayerLegacy.this.posSura - 1]) {
                ImmersivePlayerLegacy.this.set_1_Aya();
                ImmersivePlayerLegacy.this.releaseOldMP();
                return;
            }
            ImmersivePlayerLegacy.access$108(ImmersivePlayerLegacy.this);
            if (ImmersivePlayerLegacy.this.isSomeChanges) {
                ImmersivePlayerLegacy.this.startFirstPlay();
                ImmersivePlayerLegacy.this.isSomeChanges = false;
            } else {
                if (ImmersivePlayerLegacy.this.predvaritDownload == null) {
                    ImmersivePlayerLegacy.this.playNOW();
                    return;
                }
                Timer timer = new Timer();
                ImmersivePlayerLegacy playQuran_Visual_Original3 = ImmersivePlayerLegacy.this;
                timer.schedule(playQuran_Visual_Original3.new MyTimerTask(timer, playQuran_Visual_Original3.predvaritDownload), 500L, 1000L);
            }
        }
    };
    View.OnClickListener onPlayPauseClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            AppLog.d(BookmarksDb.LOG_TAG, "Состояние проигрывателя " + ImmersivePlayerLegacy.this.mediaPlayerState);
            int i = ImmersivePlayerLegacy.this.mediaPlayerState;
            if (i == 1) {
                if (ImmersivePlayerLegacy.this.mediaPlayer == null || !ImmersivePlayerLegacy.this.mediaPlayer.isPlaying()) {
                    return;
                }
                ImmersivePlayerLegacy.this.mediaPlayer.pause();
                ImmersivePlayerLegacy.this.state_PAUSE();
                ImmersivePlayerLegacy.this.rootClass.clickedPause();
                return;
            }
            if (i != 2) {
                if (i != 3) {
                    return;
                }
                ImmersivePlayerLegacy.this.waiting();
                return;
            }
            if (ImmersivePlayerLegacy.this.mediaPlayer == null) {
                ImmersivePlayerLegacy.this.startFirstPlay();
            } else if (!ImmersivePlayerLegacy.this.mediaPlayer.isPlaying()) {
                ImmersivePlayerLegacy.this.mediaPlayer.start();
                ImmersivePlayerLegacy.this.state_PLAY();
                if (ImmersivePlayerLegacy.this.bez_interval) {
                    ImmersivePlayerLegacy.this.h.post(ImmersivePlayerLegacy.this.currentAudioPositionMP);
                }
            }
            ImmersivePlayerLegacy.this.rootClass.clickedPlay();
        }
    };
    View.OnClickListener onStopClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            ImmersivePlayerLegacy.this.set_1_Aya();
            ImmersivePlayerLegacy.this.releaseMP();
            ImmersivePlayerLegacy.this.killTimer();
        }
    };
    View.OnClickListener onBackClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            if (ImmersivePlayerLegacy.this.mediaPlayerState == 3) {
                ImmersivePlayerLegacy.this.waiting();
                return;
            }
            ImmersivePlayerLegacy.access$110(ImmersivePlayerLegacy.this);
            if (ImmersivePlayerLegacy.this.posAya < 1) {
                ImmersivePlayerLegacy.this.posAya = 1;
            } else if (ImmersivePlayerLegacy.this.bez_interval) {
                ImmersivePlayerLegacy.this.changeTimePosiotionMP();
            } else {
                ImmersivePlayerLegacy.this.releaseMP();
                ImmersivePlayerLegacy.this.startFirstPlay();
            }
        }
    };
    View.OnClickListener onNextClickListener = new View.OnClickListener() {
        @Override
        public void onClick(View view) {
            if (ImmersivePlayerLegacy.this.mediaPlayerState == 3) {
                ImmersivePlayerLegacy.this.waiting();
                return;
            }
            ImmersivePlayerLegacy.access$108(ImmersivePlayerLegacy.this);
            if (ImmersivePlayerLegacy.this.posAya > ImmersivePlayerLegacy.this.kol_ayatov[ImmersivePlayerLegacy.this.posSura - 1]) {
                ImmersivePlayerLegacy.this.posAya = 1;
            }
            if (ImmersivePlayerLegacy.this.bez_interval) {
                ImmersivePlayerLegacy.this.changeTimePosiotionMP();
            } else {
                ImmersivePlayerLegacy.this.releaseMP();
                ImmersivePlayerLegacy.this.startFirstPlay();
            }
        }
    };
    int rever = -9000;

    static /* synthetic */ int access$108(ImmersivePlayerLegacy playQuran_Visual_Original) {
        int i = playQuran_Visual_Original.posAya;
        playQuran_Visual_Original.posAya = i + 1;
        return i;
    }

    static /* synthetic */ int access$110(ImmersivePlayerLegacy playQuran_Visual_Original) {
        int i = playQuran_Visual_Original.posAya;
        playQuran_Visual_Original.posAya = i - 1;
        return i;
    }

    public ImmersivePlayerLegacy(Context context, int i, int i2, int[] iArr, ImmersiveScreen.Content content) {
        this.ctx = context;
        this.rootClass = (ImmersiveScreen) context;
        AppLog.d(BookmarksDb.LOG_TAG, "Создали ПЛЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕЕР");
        this.posSura = i;
        this.posAya = i2;
        this.kol_ayatov = iArr;
        this.mContentScrollView = content;
        sPrefLoad();
        layouts();
        Bottoms();
        vaiQURANdir = AppFolders.getPath_vaiQuran(context);
        this.fileChecker = new FileIntegrityChecker(context);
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

    public ImmersivePlayerLegacy(Context context, int i, int i2, int i3, String str, int[] iArr, ImmersiveScreen.Content content) {
        this.ctx = context;
        this.rootClass = (ImmersiveScreen) context;
        AppLog.d(BookmarksDb.LOG_TAG, "Создали ПЛЕЕЕЕР КРАСИВОЕ ЧТЕНИЕ ");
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
        vaiQURANdir = AppFolders.getPath_vaiQuran(context);
        this.fileChecker = new FileIntegrityChecker(context);
        this.chteci_DB_names = context.getResources().getStringArray(R.array.chteci_db_timings);
        this.rootClass.niceReadVideoClipInit();
        this.h = new Handler();
        this.h.postDelayed(new Runnable() {
            @Override
            public void run() {
                ImmersivePlayerLegacy.this.rootClass.randomDynColorTextPrefer();
                ImmersivePlayerLegacy.this.rootClass.hideUi();
                ImmersivePlayerLegacy.this.startFirstPlay();
            }
        }, 500L);
    }

    public void startFirstPlay() {
        AppLog.d(BookmarksDb.LOG_TAG, "---ПЕРВЫЙ пуск ПРОИГРЫВАТЕЛЯ");
        MediaPlayer mediaPlayer = this.mediaPrepareNextAya;
        if (mediaPlayer != null) {
            mediaPlayer.reset();
            this.mediaPrepareNextAya.release();
            this.mediaPrepareNextAya = null;
        }
        state_PREPARING();
        if (!fileExist(this.posAya)) {
            DownloadInternetFile fileDownloading = fileDownloading(this.posSura, this.posAya);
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
        AppLog.d(BookmarksDb.LOG_TAG, "Адрес базы Данных - " + str2);
        return str2;
    }

    public void playNOW() {
        List<Integer> list = this.timingList;
        if (list != null) {
            list.clear();
        }
        AppLog.d(BookmarksDb.LOG_TAG, " playNOW() логика: \"Файлы\" или Тайминги Play");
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
            this.timeDB = new RecitationTimingsDb(this.ctx);
            this.timeDB.open(dbPathMaker(this.chtecKorana_adr));
            this.timingList = this.timeDB.getTimingArray(this.posSura);
            playSURA();
            return;
        }
        DownloadInternetFile fileDownloading = fileDownloading(-1, -1);
        if (fileDownloading != null) {
            killTimer();
            this.firsTimer = new Timer();
            this.firsTimer.schedule(new MyTimerTask(this.firsTimer, fileDownloading), 1000L, 500L);
        }
    }

    private void playSURA() {
        try {
            AppLog.d(BookmarksDb.LOG_TAG, "playSURA() ГОТОВИМ Всю СУРУ на месте Play");
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setAudioStreamType(3);
            this.mediaPlayer.setDataSource(this.ctx, ayaMakeUri(this.posSura, this.posAya));
            if (this.reverbationState) {
                reverbPreset(this.mediaPlayer, this.reverbationState);
            }
            this.mediaPlayer.prepare();
            this.mediaPlayer.setVolume(0.0f, 0.0f);
            new Thread(new Runnable() {
                @Override
                public void run() {
                    try {
                        int intValue = ImmersivePlayerLegacy.this.timingList.get(ImmersivePlayerLegacy.this.posAya - 1).intValue();
                        int i = 100;
                        while (true) {
                            ImmersivePlayerLegacy.this.mediaPlayer.seekTo(intValue);
                            ImmersivePlayerLegacy.this.mediaPlayer.start();
                            TimeUnit.MILLISECONDS.sleep(i);
                            if (ImmersivePlayerLegacy.this.isCanceled) {
                                break;
                            }
                            AppLog.d(BookmarksDb.LOG_TAG, i + " time : " + ImmersivePlayerLegacy.this.mediaPlayer.getCurrentPosition() + "  <  " + intValue);
                            i += 100;
                            if (i == 5000) {
                                ImmersivePlayerLegacy.this.h.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        Toast.makeText(ImmersivePlayerLegacy.this.ctx, "Не могу включить данный Аят", 1).show();
                                    }
                                });
                                break;
                            } else if (ImmersivePlayerLegacy.this.mediaPlayer.getCurrentPosition() > intValue) {
                                break;
                            }
                        }
                        ImmersivePlayerLegacy.this.h.post(new Runnable() {
                            @Override
                            public void run() {
                                ImmersivePlayerLegacy.this.lets_GO();
                            }
                        });
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
            }).start();
        } catch (IOException unused) {
            AppLog.d(BookmarksDb.LOG_TAG, "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            AppLog.d(BookmarksDb.LOG_TAG, "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            AppLog.d(BookmarksDb.LOG_TAG, "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            AppLog.d(BookmarksDb.LOG_TAG, "URI cannot be accessed, permissed needed");
        }
    }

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
            AppLog.d(BookmarksDb.LOG_TAG, "stopHandler()");
            Handler handler = this.h;
            if (handler != null) {
                handler.removeCallbacks(this.currentAudioPositionMP);
            }
        }
    }

    public boolean niceReadQuranMPend() {
        AppLog.d(BookmarksDb.LOG_TAG, "niceReadQuranClip stop stopLastAyaRolik = " + this.stopLastAyaRolik + " posAya = " + this.posAya);
        if (this.stopLastAyaRolik - 1 == this.posAya) {
            reverbationIn_Aya_END(this.mediaPlayer, true);
        }
        if (this.stopLastAyaRolik != this.posAya) {
            return false;
        }
        this.mediaPlayer.setVolume(0.0f, 0.0f);
        this.mediaPlayer.setAuxEffectSendLevel(0.0f);
        this.h.postDelayed(new Runnable() {
            @Override
            public void run() {
                ImmersivePlayerLegacy.this.releaseMP();
                if (ImmersivePlayerLegacy.this.rootClass != null) {
                    ImmersivePlayerLegacy.this.rootClass.finish();
                }
            }
        }, 7600L);
        this.h.postDelayed(new Runnable() {
            @Override
            public void run() {
                if (ImmersivePlayerLegacy.this.rootClass == null || (!ImmersivePlayerLegacy.this.rootClass.isActivityResumed && !(!ImmersivePlayerLegacy.this.isRootClassDestroyed))) {
                    return;
                }
                ImmersivePlayerLegacy.this.rootClass.hideUi();
                ImmersivePlayerLegacy.this.set_1_Aya();
            }
        }, 4600L);
        return true;
    }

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
        AppLog.d(BookmarksDb.LOG_TAG, "********-Один аят Play " + ayaMakeUri(this.posSura, this.posAya));
        try {
            if (this.mediaPrepareNextAya == null) {
                AppLog.d(BookmarksDb.LOG_TAG, "Приготовил Аят на месте Play");
                this.mediaPlayer = new MediaPlayer();
                this.mediaPlayer.setAudioStreamType(3);
                this.mediaPlayer.setDataSource(this.ctx, ayaMakeUri(this.posSura, this.posAya));
                if (this.reverbationState) {
                    reverbPreset(this.mediaPlayer, this.reverbationState);
                }
                this.mediaPlayer.prepare();
                this.mediaPlayer.start();
            } else {
                AppLog.d(BookmarksDb.LOG_TAG, "Файл Заготовка Play");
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
            AppLog.d(BookmarksDb.LOG_TAG, "---IO Error occured");
        } catch (IllegalArgumentException unused2) {
            AppLog.d(BookmarksDb.LOG_TAG, "You might not set the URI correctly!");
        } catch (IllegalStateException unused3) {
            AppLog.d(BookmarksDb.LOG_TAG, "Media Player is not in correct state");
        } catch (SecurityException unused4) {
            AppLog.d(BookmarksDb.LOG_TAG, "URI cannot be accessed, permissed needed");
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
        AppLog.d(BookmarksDb.LOG_TAG, "Качать не будем, файл есть на SD");
        return true;
    }

    private boolean checkFile(File file, int i) {
        if (this.fileChecker.checkHashFile(vaiQURANdir + make_mp3_adress(this.posSura, i)) <= -1) {
            return true;
        }
        AppLog.d(BookmarksDb.LOG_TAG, make_mp3_adress(this.posSura, i) + " ФАЙЛИ БИТЫЙ - размер файла " + file.length());
        return false;
    }

    private DownloadInternetFile fileDownloading(int i, int i2) {
        final String str;
        String str2;
        Boolean valueOf = Boolean.valueOf((i2 == -1) & (i == -1));
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            AppLog.d(BookmarksDb.LOG_TAG, "Запускаю AsyncTask для скачивания " + ((String) null));
            if (!valueOf.booleanValue()) {
                str2 = generateURL(i, i2);
                chtecKorana_DIR();
                this.zagruzPotok = new DownloadInternetFile(this.ctx, vaiQURANdir + make_mp3_adress(i, i2), false);
            } else {
                String str3 = this.chteci_DB_names[this.indxChtec] + ".zip";
                str2 = DB_URL_BEGIN + str3;
                this.zagruzPotok = new DownloadInternetFile(this.ctx, vaiQURANdir + this.chtecKorana_adr + "/" + str3, true);
            }
            this.zagruzPotok.execute(str2);
            return this.zagruzPotok;
        }
        if (valueOf.booleanValue()) {
            str = "Не могу скачать интервалы, включите Интернет";
        } else {
            str = "Аят " + i2 + " (чтец ... ) нет на SD\nи нет Интернета (скачать)";
        }
        ((Activity) this.ctx).runOnUiThread(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(ImmersivePlayerLegacy.this.ctx, str, 1).show();
                ImmersivePlayerLegacy.this.state_PAUSE();
            }
        });
        return null;
    }

    public String getImyaChteca() {
        return this.ctx.getResources().getStringArray(this.bez_interval ? R.array.chteci_timings_title_lv : R.array.chteci_title_lv)[this.indxChtec];
    }

    class MyTimerTask extends TimerTask {
        DownloadInternetFile taskDownloading;
        Timer timer;

        MyTimerTask(Timer timer, DownloadInternetFile downloadInetFile) {
            this.timer = timer;
            this.taskDownloading = downloadInetFile;
        }

        @Override
        public void run() {
            AppLog.d(BookmarksDb.LOG_TAG, " состояние ЗАДАЧИ(загрузка с инета) " + this.taskDownloading.getStatus().toString());
            if (this.taskDownloading.getStatus() != android.os.AsyncTask.Status.FINISHED) {
                return;
            }
            int i3 = 0;
            try {
                i3 = this.taskDownloading.get().intValue();
            } catch (InterruptedException | ExecutionException e) {
                e.printStackTrace();
            }
            final int i = i3;
            AppLog.d(BookmarksDb.LOG_TAG, "Результат в onPostExecute " + i);
            ((Activity) ImmersivePlayerLegacy.this.ctx).runOnUiThread(new Runnable() {
                @Override
                public void run() {
                    if ((i == 200) | (i == 206)) {
                        ImmersivePlayerLegacy.this.state_PLAY();
                        ImmersivePlayerLegacy.this.playNOW();
                        return;
                    }
                    if (i == 404) {
                        Toast.makeText(ImmersivePlayerLegacy.this.ctx, "Такого Файла(данного чтеца) нет на сервере", 1).show();
                        ImmersivePlayerLegacy.this.state_PAUSE();
                    } else {
                        Toast.makeText(ImmersivePlayerLegacy.this.ctx, "Ошибка соединения - " + i, 1).show();
                        ImmersivePlayerLegacy.this.state_PAUSE();
                    }
                }
            });
            this.timer.cancel();
            this.timer.purge();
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
        return (this.bez_interval ? RecitationService.URL_BEZINT_QURANICAUDIO : RecitationService.URL_EVERYAYA_INK) + make_mp3_adress(i, i2);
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
        this.btSettings.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                Intent intent = new Intent();
                intent.setClass(ImmersivePlayerLegacy.this.ctx, AudioDialogActivity.class);
                intent.putExtra(StartQuranMode.WHAT_QURAN_KEY, "pref_Quran_Visual");
                ImmersivePlayerLegacy.this.ctx.startActivity(intent);
            }
        });
        ((ImageView) ((Activity) this.ctx).findViewById(R.id.text_switcher)).setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                SharedPreferences.Editor edit = ImmersivePlayerLegacy.this.sPref.edit();
                if (ImmersivePlayerLegacy.this.sPref.getString("lastFontPrefChoose", SettingsFonts.FONT_KEY_PEREVOD).equals(SettingsFonts.FONT_KEY_PEREVOD)) {
                    edit.putString("lastFontPrefChoose", SettingsFonts.FONT_KEY_ARAB);
                } else {
                    edit.putString("lastFontPrefChoose", SettingsFonts.FONT_KEY_PEREVOD);
                }
                edit.apply();
            }
        });
    }

    void waiting() {
        ((Activity) this.ctx).runOnUiThread(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(ImmersivePlayerLegacy.this.ctx, "...", 0).show();
            }
        });
    }

    private void stopDownloadTask() {
        DownloadInternetFile downloadInetFile = this.zagruzPotok;
        if (downloadInetFile != null) {
            downloadInetFile.cancel(false);
        }
    }

    public void set_1_Aya() {
        this.posAya = 1;
        ((Activity) this.ctx).runOnUiThread(new Runnable() {
            @Override
            public void run() {
                ImmersivePlayerLegacy.this.state_PAUSE();
            }
        });
        this.rootClass.playerEnd();
    }

    public void state_PLAY() {
        this.btPlayPause.setImageResource(android.R.drawable.ic_media_pause);
        this.mediaPlayerState = 1;
    }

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

    public void killTimer() {
        Timer timer = this.firsTimer;
        if (timer != null) {
            timer.cancel();
            this.firsTimer.purge();
            this.firsTimer = null;
            AppLog.d(BookmarksDb.LOG_TAG, "Таймер есть - обнуляем");
        }
    }

    private void closeTimingDB() {
        RecitationTimingsDb dB_Timings = this.timeDB;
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
        AppLog.d(BookmarksDb.LOG_TAG, "--- Затираем Предедущий аят Перед новым");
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
        AppLog.d(BookmarksDb.LOG_TAG, "* destroyPlayer ");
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
        AppLog.d(BookmarksDb.LOG_TAG, "* resumePlayer ");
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
            return !this.mediaPlayer.isPlaying();
        }
        return false;
    }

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
        AppLog.d(BookmarksDb.LOG_TAG, "-- sPrefLoad ");
        this.sPref = this.ctx.getSharedPreferences("pref_Quran_Visual", 0);
        this.bez_interval = this.sPref.getBoolean(AudioDialogActivity.IS_BEZiNTERVAL_MODE, false);
        if (this.bez_interval) {
            this.chtecKorana_adr = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL, AudioDialogActivity.DEFAULT_CHTEC_BEZiNTRVL);
            this.indxChtec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_BEZiNTRVL_INDX, 17);
            this.Dynamic_chtec = false;
        } else {
            this.chtecKorana_adr = this.sPref.getString(AudioDialogActivity.SELECTED_CHTEC_INTERVAL, AudioDialogActivity.DEFAULT_CHTEC_INTERVAL);
            this.indxChtec = this.sPref.getInt(AudioDialogActivity.SELECTED_CHTEC_INTRVL_INDX, 17);
            this.Dynamic_chtec = this.sPref.getBoolean(AudioDialogActivity.AUTO_INTERVAL_CHTEC, false);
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
        AppLog.d("prototype_reverbStat", String.format("decay hf ratio: %s, decay time: %s, density: %s, diffusion: %s, reflections delay: %s, reflections level: %s, reverb delay: %s, reverb level: %s, room hf level: %s, room level: %s", Short.valueOf(environmentalReverb.getDecayHFRatio()), Integer.valueOf(environmentalReverb.getDecayTime()), Short.valueOf(environmentalReverb.getDensity()), Short.valueOf(environmentalReverb.getDiffusion()), Integer.valueOf(environmentalReverb.getReflectionsDelay()), Short.valueOf(environmentalReverb.getReflectionsLevel()), Integer.valueOf(environmentalReverb.getReverbDelay()), Short.valueOf(environmentalReverb.getReverbLevel()), Short.valueOf(environmentalReverb.getRoomHFLevel()), Short.valueOf(environmentalReverb.getRoomLevel())));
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
        this.softReverbOutThread = new Thread(new Runnable() {
            @Override
            public void run() {
                do {
                    try {
                        AppLog.d(BookmarksDb.LOG_TAG, " do while ");
                        TimeUnit.MILLISECONDS.sleep(200L);
                        if (ImmersivePlayerLegacy.this.isCanceled) {
                            break;
                        }
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                        return;
                    } catch (RuntimeException e2) {
                        e2.printStackTrace();
                        return;
                    }
                } while (ImmersivePlayerLegacy.this.getAyaCurrentPos() < ImmersivePlayerLegacy.this.getDurationAya() - 1900);
                if (ImmersivePlayerLegacy.this.isCanceled) {
                    return;
                }
                ImmersivePlayerLegacy.this.h.post(new Runnable() {
                    @Override
                    public void run() {
                        environmentalReverb.setEnabled(true);
                    }
                });
                try {
                while (ImmersivePlayerLegacy.this.rever < 1) {
                    ImmersivePlayerLegacy.this.rever += 1000;
                    ImmersivePlayerLegacy.this.h.post(new Runnable() {
                        @Override
                        public void run() {
                            environmentalReverb.setReverbLevel((short) ImmersivePlayerLegacy.this.rever);
                        }
                    });
                    AppLog.d(BookmarksDb.LOG_TAG, "Ревербация " + ImmersivePlayerLegacy.this.rever);
                    TimeUnit.MILLISECONDS.sleep(200L);
                }
                } catch (InterruptedException e3) {
                    e3.printStackTrace();
                }
            }
        });
        this.softReverbOutThread.start();
    }
}
