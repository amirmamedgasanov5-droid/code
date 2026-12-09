package ing.galgaev.quran.service;

import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.hardware.display.VirtualDisplay;
import android.media.MediaRecorder;
import android.media.MediaScannerConnection;
import android.media.projection.MediaProjection;
import android.net.Uri;
import android.os.Binder;
import android.os.Build;
import android.os.HandlerThread;
import android.os.IBinder;
import android.os.StrictMode;
import android.widget.Toast;
import androidx.core.app.NotificationCompat;
import ing.galgaev.quran.R;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.IOException;

/* loaded from: classes.dex */
public class RecordService extends Service {
    static final String CHANEL_ID = "101";
    public static final int NOTIFICATION_RECORD_ID = 8888;
    public static final int STOP_RECORD = 101010;
    private int dpi;
    private Intent intentBroadcast;
    private MediaProjection mediaProjection;
    private MediaRecorder mediaRecorder;
    private boolean running;
    private VirtualDisplay virtualDisplay;
    private int width = 720;
    private int height = 1080;
    public final String RECORD_NEW_STATE = "RECORD_STATE";
    String rootDir = "vaiQuran";

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return new RecordBinder();
    }

    public class RecordBinder extends Binder {
        public RecordBinder() {
        }

        public RecordService getRecordService() {
            return RecordService.this;
        }
    }

    @Override // android.app.Service
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        Log.d(DB_GBookmarks.LOG_TAG, "∟∟ RecordService onRebind");
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, this.running ? "∟∟ Record ИДЕТ" : "∟∟ Record СТОП");
        if ((intent != null ? intent.getIntExtra("RECORD_STATE", -1) : -1) != 101010) {
            return 1;
        }
        stopRecord();
        vSendBroadcast(STOP_RECORD, -1);
        return 1;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.intentBroadcast = new Intent("ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST");
        if (this.running) {
            return;
        }
        new HandlerThread("service_thread", 10).start();
        this.running = false;
        this.mediaRecorder = new MediaRecorder();
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
    }

    public void setMediaProject(MediaProjection mediaProjection) {
        this.mediaProjection = mediaProjection;
    }

    public boolean isRunning() {
        return this.running;
    }

    public void setConfig(int i, int i2, int i3) {
        this.width = i;
        this.height = i2;
        this.dpi = i3;
    }

    public void startRecord() {
        if (this.mediaProjection == null || !this.running) {
            initRecorder();
            createVirtualDisplay();
            this.mediaRecorder.start();
            this.running = true;
            showNotification(NOTIFICATION_RECORD_ID, "Видеозапись", "Остановить Запись c экрана");
        }
    }

    public void stopRecord() {
        if (Build.VERSION.SDK_INT < 21 || !this.running) {
            return;
        }
        this.running = false;
        this.mediaRecorder.stop();
        this.mediaRecorder.reset();
        this.virtualDisplay.release();
        this.mediaProjection.stop();
        Toast.makeText(getApplicationContext(), this.rootDir + "sharevideo.mp4", 1).show();
        cancelNotification(getApplicationContext(), NOTIFICATION_RECORD_ID);
        shareVideo("Видеоэкран", this.rootDir + "sharevideo.mp4");
    }

    public void shareVideo(final String str, String str2) {
        MediaScannerConnection.scanFile(this, new String[]{str2}, null, new MediaScannerConnection.OnScanCompletedListener() { // from class: ing.galgaev.quran.service.RecordService.1
            @Override // android.media.MediaScannerConnection.OnScanCompletedListener
            public void onScanCompleted(String str3, Uri uri) {
                Intent intent = new Intent("android.intent.action.SEND");
                intent.setType("video/*");
                intent.putExtra("android.intent.extra.SUBJECT", str);
                intent.putExtra("android.intent.extra.TITLE", str);
                intent.putExtra("android.intent.extra.STREAM", uri);
                intent.addFlags(524288);
                StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
                RecordService.this.startActivity(Intent.createChooser(intent, "Поделиться видеозаписью"));
            }
        });
    }

    private void createVirtualDisplay() {
        if (Build.VERSION.SDK_INT >= 21) {
            this.virtualDisplay = this.mediaProjection.createVirtualDisplay("MainScreen", this.width, this.height, this.dpi, 16, this.mediaRecorder.getSurface(), null, null);
        }
    }

    private void initRecorder() {
        this.mediaRecorder.setAudioSource(1);
        this.mediaRecorder.setVideoSource(2);
        this.mediaRecorder.setOutputFormat(1);
        this.mediaRecorder.setOutputFile(getsaveDirectory() + "sharevideo.mp4");
        this.mediaRecorder.setVideoSize(this.width, this.height);
        this.mediaRecorder.setVideoEncoder(2);
        this.mediaRecorder.setAudioEncoder(1);
        this.mediaRecorder.setVideoEncodingBitRate(5242880);
        this.mediaRecorder.setVideoFrameRate(30);
        try {
            this.mediaRecorder.prepare();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public String getsaveDirectory() {
        this.rootDir = VaiFolder.getPath_vaiQuran(this);
        return this.rootDir;
    }

    public void vSendBroadcast(int i, int i2) {
        Intent intent = this.intentBroadcast;
        if (intent != null) {
            intent.putExtra("status", i);
            this.intentBroadcast.putExtra("result", i2);
            sendBroadcast(this.intentBroadcast);
        }
    }

    public void showNotification(int i, String str, String str2) {
        Context applicationContext = getApplicationContext();
        ((NotificationManager) applicationContext.getSystemService("notification")).notify(i, new NotificationCompat.Builder(applicationContext, CHANEL_ID).setContentTitle(str).setContentText(str2).setAutoCancel(true).setSmallIcon(R.drawable.ic_stat_icon_notif).setContentIntent(PendingIntent.getService(getApplicationContext(), 0, getAudioIntent(STOP_RECORD), 134217728)).build());
    }

    public Intent getAudioIntent(int i) {
        Intent intent = new Intent(this, (Class<?>) RecordService.class);
        intent.putExtra("RECORD_STATE", i);
        return intent;
    }

    public static void cancelNotification(Context context, int i) {
        ((NotificationManager) context.getSystemService("notification")).cancel(i);
    }
}
