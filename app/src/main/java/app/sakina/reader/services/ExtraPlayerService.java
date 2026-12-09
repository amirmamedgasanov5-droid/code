package app.sakina.reader.services;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.Build;
import android.os.IBinder;
import androidx.core.app.NotificationCompat;
import app.sakina.reader.ReaderApp;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.models.PanelLayout;

public class ExtraPlayerService extends Service {
    static final String CHANEL_ID = "Play_Bonus_Chanel";
    public static final int DOWNLOAD_FINISH_STATUS = 205;
    public static final int DOWNLOAD_IN_PROCESS_STATUS = 201;
    public static final int DOWNLOAD_START_STATUS = 200;
    public static final int MAX_TIME_STATUS = 101;
    private static final int NOTIFY_ID = 101;
    public static final int NOW_PLAY_TIME_STATUS = 102;
    public static final String PLAYER_ACTION = "PLAYER_DO";
    public static final int PLAYER_KILL_STATUS = 199;
    public static final int PLAYER_REPEAT_OFF_STATUS = 150;
    public static final int PLAYER_REPEAT_ON_STATUS = 151;
    public static final int PLAY_OFF_STATUS = 190;
    public static final int PLAY_ON_STATUS = 100;
    private String fileName;
    String inetURL;
    String localPath;
    NotificationManager mNotificationManager;
    int number;
    private ExtraPlayerHelper player;
    int[] posData;
    String summary;
    String title;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    MyBinder binder = new MyBinder();
    private int mPlayerState = 0;
    private final int STOP = 0;
    private final int PLAY = 1;
    private final int PAUSE = 2;

    @Override
    public void onCreate() {
        super.onCreate();
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onCreate()");
        this.mNotificationManager = (NotificationManager) getSystemService("notification");
        this.player = new ExtraPlayerHelper(this);
        sendNotif();
    }

    @Override
    public int onStartCommand(Intent intent, int i, int i2) {
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onStartCommand() startId " + i2);
        if (intent != null) {
            playNow(intent);
        }
        if (((ReaderApp) getApplication()).playerSD_Quran != null) {
            AppLog.d(BookmarksDb.LOG_TAG, "MAIN playerSD_Quran!=null");
            ((ReaderApp) getApplication()).playerSD_Quran.killPlayer();
        }
        ((ReaderApp) getApplication()).playerSD_Others = this;
        return super.onStartCommand(intent, i, i2);
    }

    @Override
    public IBinder onBind(Intent intent) {
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onBind()");
        return this.binder;
    }

    @Override
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onRebind()");
    }

    @Override
    public boolean onUnbind(Intent intent) {
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onUnbind()");
        return true;
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        this.player.killBonusMediaPlayer();
        AppLog.d(BookmarksDb.LOG_TAG, "BonusPlayerService onDestroy()");
        ((ReaderApp) getApplication()).playerSD_Others = null;
    }

    public void sendNotif() {
        NotificationCompat.Action build;
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationChannel notificationChannel = new NotificationChannel(CHANEL_ID, "Коран,Крепость,Хадис", 1);
            notificationChannel.enableVibration(false);
            this.mNotificationManager.createNotificationChannel(notificationChannel);
        }
        NotificationCompat.Builder ongoing = new NotificationCompat.Builder(this, CHANEL_ID).setSmallIcon(R.drawable.ic_stat_icon_notif).setContentTitle(this.title).setContentText(this.summary).setOngoing(true);
        Intent intent = new Intent(this, (Class<?>) ExtraPlayerService.class);
        intent.putExtra(PLAYER_ACTION, "play");
        PendingIntent service = PendingIntent.getService(this, 1, intent, 134217728);
        if (this.player.getPlayerState() == 1) {
            build = new NotificationCompat.Action.Builder(android.R.drawable.ic_media_pause, "Пауза", service).build();
            this.mPlayerState = 2;
        } else {
            build = new NotificationCompat.Action.Builder(R.drawable.ic_action_play, PanelLayout.AUDIO_PLAY, service).build();
            this.mPlayerState = 1;
        }
        ongoing.addAction(build);
        Intent intent2 = new Intent(this, (Class<?>) ExtraPlayerService.class);
        intent2.putExtra(PLAYER_ACTION, "stop");
        ongoing.addAction(new NotificationCompat.Action.Builder(R.drawable.ic_media_stop, "Стоп", PendingIntent.getService(this, 2, intent2, 134217728)).build());
        this.mNotificationManager.notify(101, ongoing.build());
    }

    public void audioPosStartChange() {
        this.player.audioPosStartChange();
    }

    public void setNewAudioPos(int i) {
        this.player.setNewAudioPos(i);
    }

    public void refreshPlayerData() {
        this.player.sendMaksimumSeekBarValue();
        this.player.sendStatePlayer();
    }

    public void playNow(Intent intent) {
        String stringExtra = intent.getStringExtra(PLAYER_ACTION);
        if (stringExtra != null) {
            if (stringExtra.equals("play")) {
                if (this.posData == null) {
                    AppLog.d(BookmarksDb.LOG_TAG, "пустой массив");
                    return;
                }
                AppLog.d(BookmarksDb.LOG_TAG, "получил КОММАНДУ next");
                this.player.changeStatePlayer();
                this.player.playAudioFile(this.posData[0], this.localPath, this.fileName, this.inetURL);
                sendNotif();
                return;
            }
            if (stringExtra.equals("stop")) {
                AppLog.d(BookmarksDb.LOG_TAG, "получил КОММАНДУ stop");
                killServiceBonusPlayer();
                return;
            } else {
                if (stringExtra.equals("repeat")) {
                    AppLog.d(BookmarksDb.LOG_TAG, "получил КОММАНДУ repeat");
                    this.player.changeModePlayer();
                    return;
                }
                return;
            }
        }
        this.posData = intent.getIntArrayExtra("posData");
        this.localPath = intent.getStringExtra("localPath");
        this.fileName = intent.getStringExtra("fileName");
        this.inetURL = intent.getStringExtra("inetURL");
        this.title = intent.getStringExtra("title");
        this.summary = intent.getStringExtra("summary");
        this.player.playAudioFile(this.posData[0], this.localPath, this.fileName, this.inetURL);
        sendNotif();
    }

    public void killServiceBonusPlayer() {
        this.player.changeStatePlayer();
        this.player.killBonusMediaPlayer();
        this.mNotificationManager.cancelAll();
        stopSelf();
    }

    public class MyBinder extends Binder {
        public MyBinder() {
        }

        public ExtraPlayerService getService() {
            return ExtraPlayerService.this;
        }
    }
}
