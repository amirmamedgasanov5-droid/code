package app.sakina.reader.services;

import android.content.Context;
import android.content.Intent;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.AsyncTask;
import android.os.Handler;
import android.os.Looper;
import android.widget.Toast;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.network.DownloadInternetFile;
import app.sakina.reader.contracts.DownloadSteps;
import java.io.File;
import java.io.IOException;

public class ExtraPlayerHelper implements DownloadSteps {
    static final String BROADCAST_ACTION = "app.sakina.reader.core.PlayBonusAudio";
    static final String RESULT = "result";
    static final String STATUS = "status";
    private Context ctx;
    private String fileName;
    String mFileName;
    String mInetURL;
    int mPos;
    private MediaPlayer mediaPlayer;
    String mlocalPath;
    private String pathFile_Mp3;
    Uri uriFile;
    String vaiQuran;
    private String lastFileInMP = "";
    private int mPlayerState = 1;
    private final int STOP = 0;
    private final int PLAY = 1;
    private final int PAUSE = 2;
    private int mPlayerMode = 0;
    private final int REPEAT_OFF = 0;
    private final int REPEAT_ON = 1;
    private MediaPlayer.OnCompletionListener onCompletionListener = new MediaPlayer.OnCompletionListener() {
        @Override
        public void onCompletion(MediaPlayer mediaPlayer) {
            if (ExtraPlayerHelper.this.mPlayerMode == 0) {
                ExtraPlayerHelper.this.statePAUSE();
                ((ExtraPlayerService) ExtraPlayerHelper.this.ctx).sendNotif();
            }
            if (ExtraPlayerHelper.this.mPlayerMode == 1) {
                ExtraPlayerHelper.this.mediaPlayer.seekTo(0);
                ExtraPlayerHelper bonusPlayerHelper = ExtraPlayerHelper.this;
                bonusPlayerHelper.playAudioFile(bonusPlayerHelper.mPos, ExtraPlayerHelper.this.mlocalPath, ExtraPlayerHelper.this.mFileName, ExtraPlayerHelper.this.mInetURL);
            }
        }
    };
    private Runnable moveSeekBarThread = new Runnable() {
        @Override
        public void run() {
            if (ExtraPlayerHelper.this.mediaPlayer == null || !ExtraPlayerHelper.this.mediaPlayer.isPlaying()) {
                return;
            }
            ExtraPlayerHelper.this.vSendBroadcast(102, ExtraPlayerHelper.this.mediaPlayer.getCurrentPosition());
            ExtraPlayerHelper.this.mHandler.postDelayed(this, 50L);
        }
    };
    Handler mHandler = new Handler(Looper.getMainLooper());
    private Intent intent = new Intent(BROADCAST_ACTION);

    @Override
    public void onCancelled() {
    }

    public ExtraPlayerHelper(Context context) {
        this.ctx = context;
        this.vaiQuran = AppFolders.getPath_vaiQuran(context);
        context.sendBroadcast(this.intent);
    }

    private boolean audioFileExist(String str, String str2) {
        this.pathFile_Mp3 = this.vaiQuran + str + str2;
        StringBuilder sb = new StringBuilder();
        sb.append("pathFile_Mp3 ");
        sb.append(this.pathFile_Mp3);
        AppLog.d(BookmarksDb.LOG_TAG, sb.toString());
        File file = new File(this.pathFile_Mp3);
        this.uriFile = Uri.fromFile(file);
        AppLog.d(BookmarksDb.LOG_TAG, "Uri " + this.uriFile);
        if (file.exists()) {
            return true;
        }
        File file2 = new File(this.vaiQuran + str);
        if (file2.exists()) {
            return false;
        }
        file2.mkdirs();
        return false;
    }

    private void download_File(String str, String str2) {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) this.ctx.getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            AppLog.d(BookmarksDb.LOG_TAG, "Запускаю AsyncTask для скачивания ");
            DownloadInternetFile downloadInetFile = new DownloadInternetFile(this.ctx, str, false);
            downloadInetFile.setDownloadListner(this);
            downloadInetFile.executeOnExecutor(AsyncTask.THREAD_POOL_EXECUTOR, str2);
            return;
        }
        Toast.makeText(this.ctx, "Файла " + str + " нет на SD и нет Интернета (скачать)", 1).show();
    }

    @Override
    public void onDowloadComplite(final Integer num) {
        if (this.ctx != null) {
            if ((num.intValue() == 200) | (num.intValue() == 206)) {
                vSendBroadcast(ExtraPlayerService.DOWNLOAD_FINISH_STATUS, this.mPos);
            } else {
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        Toast.makeText(ExtraPlayerHelper.this.ctx, "Ошибка соединения - " + num, 1).show();
                    }
                });
            }
        }
    }

    @Override
    public void onProgress(Long... lArr) {
        vSendBroadcast(ExtraPlayerService.DOWNLOAD_IN_PROCESS_STATUS, lArr[0].longValue());
    }

    @Override
    public void onStart() {
        vSendBroadcast(200, -1L);
    }

    public void playAudioFile(int i, String str, String str2, String str3) {
        this.mPos = i;
        this.mlocalPath = str;
        this.mFileName = str2;
        this.mInetURL = str3;
        AppLog.d(BookmarksDb.LOG_TAG, "ВОСПРОИЗВЕСТИ Файл " + this.pathFile_Mp3);
        if (!audioFileExist(str, str2)) {
            AppLog.d(BookmarksDb.LOG_TAG, "Файл отсутствует " + this.pathFile_Mp3);
            download_File(this.pathFile_Mp3, str3);
            return;
        }
        AppLog.d(BookmarksDb.LOG_TAG, "Качать не будем, есть на SD");
        try {
            if (this.mediaPlayer == null) {
                AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerHelper mediaPlayer == null ");
            }
            if (this.mediaPlayer == null) {
                startNewAudioFile();
            } else {
                if (this.lastFileInMP.equals(str2)) {
                    if (this.mediaPlayer.isPlaying()) {
                        this.mediaPlayer.pause();
                        statePAUSE();
                    } else {
                        this.mediaPlayer.start();
                        statePLAY();
                    }
                }
                if (!this.lastFileInMP.equals(str2)) {
                    this.mediaPlayer.stop();
                    this.mediaPlayer.reset();
                    this.mediaPlayer.release();
                    startNewAudioFile();
                }
            }
            sendMaksimumSeekBarValue();
            this.mHandler.postDelayed(this.moveSeekBarThread, 100L);
            AppLog.d(BookmarksDb.LOG_TAG, "файл -  " + this.mediaPlayer);
            this.lastFileInMP = str2;
        } catch (IllegalArgumentException e) {
            e.printStackTrace();
        } catch (IllegalStateException e2) {
            e2.printStackTrace();
        } catch (SecurityException e3) {
            e3.printStackTrace();
        }
    }

    private void startNewAudioFile() {
        try {
            this.mediaPlayer = new MediaPlayer();
            this.mediaPlayer.setAudioStreamType(3);
            this.mediaPlayer.setDataSource(this.ctx, this.uriFile);
            this.mediaPlayer.prepare();
            this.mediaPlayer.start();
        } catch (IOException e) {
            e.printStackTrace();
        }
        statePLAY();
        this.mediaPlayer.setOnCompletionListener(this.onCompletionListener);
    }

    private void showToast(final String str) {
        new Handler(this.ctx.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                Toast.makeText(ExtraPlayerHelper.this.ctx.getApplicationContext(), str, 0).show();
            }
        });
    }

    public void killBonusMediaPlayer() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
            this.mediaPlayer.reset();
            this.mediaPlayer.release();
            this.mediaPlayer = null;
            vSendBroadcast(ExtraPlayerService.PLAYER_KILL_STATUS, -1L);
        }
        this.ctx = null;
    }

    void statePAUSE() {
        this.mPlayerState = 2;
        vSendBroadcast(ExtraPlayerService.PLAY_OFF_STATUS, -1L);
    }

    void statePLAY() {
        this.mPlayerState = 1;
        vSendBroadcast(100, -1L);
    }

    public int getPlayerState() {
        return this.mPlayerState;
    }

    public void sendMaksimumSeekBarValue() {
        if (this.mediaPlayer != null) {
            vSendBroadcast(101, this.mediaPlayer.getDuration());
            AppLog.d(BookmarksDb.LOG_TAG, "Длительноть аудио -  " + this.mediaPlayer.getDuration());
        }
    }

    public void sendStatePlayer() {
        if (this.mPlayerState == 1) {
            statePLAY();
        }
        if (this.mPlayerState == 2) {
            statePAUSE();
        }
        if (this.mPlayerMode == 1) {
            vSendBroadcast(ExtraPlayerService.PLAYER_REPEAT_ON_STATUS, -1L);
        }
    }

    public void changeStatePlayer() {
        if (this.mPlayerState == 2) {
            statePLAY();
        }
        if (this.mPlayerState == 1) {
            statePAUSE();
        }
    }

    public void changeModePlayer() {
        int i = this.mPlayerMode;
        if (i == 0) {
            this.mPlayerMode = 1;
            vSendBroadcast(ExtraPlayerService.PLAYER_REPEAT_ON_STATUS, -1L);
            AppLog.d(BookmarksDb.LOG_TAG, "REPEAT_ON  ");
        } else if (i == 1) {
            this.mPlayerMode = 0;
            vSendBroadcast(ExtraPlayerService.PLAYER_REPEAT_OFF_STATUS, -1L);
            AppLog.d(BookmarksDb.LOG_TAG, "REPEAT_OFF  ");
        }
    }

    public void vSendBroadcast(int i, long j) {
        this.intent.putExtra("status", i);
        this.intent.putExtra("result", j);
        Context context = this.ctx;
        if (context != null) {
            context.sendBroadcast(this.intent);
        }
    }

    public void audioPosStartChange() {
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer == null || !mediaPlayer.isPlaying()) {
            return;
        }
        this.mHandler.removeCallbacks(this.moveSeekBarThread);
    }

    public void setNewAudioPos(int i) {
        AppLog.d(BookmarksDb.LOG_TAG, "mPlayerState " + this.mPlayerState);
        MediaPlayer mediaPlayer = this.mediaPlayer;
        if (mediaPlayer != null) {
            if (mediaPlayer.isPlaying() | (this.mPlayerState == 2)) {
                this.mediaPlayer.seekTo(i);
                AppLog.d(BookmarksDb.LOG_TAG, "Прощел ");
                this.mediaPlayer.start();
                this.mHandler.postDelayed(this.moveSeekBarThread, 100L);
                statePLAY();
            }
        }
        if (this.mediaPlayer == null) {
            AppLog.d(BookmarksDb.LOG_TAG, "setNewAudioPos mediaPlayer == null Ошибка Меняю позицию на " + i);
        }
    }
}
