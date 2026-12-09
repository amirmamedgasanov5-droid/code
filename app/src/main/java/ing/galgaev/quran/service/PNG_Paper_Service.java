package ing.galgaev.quran.service;

import android.app.Service;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Binder;
import android.os.IBinder;
import android.widget.Toast;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import ing.galgaev.quran.download.MyFileChecker;
import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
public class PNG_Paper_Service extends Service {
    public static final String BROADCAST_ACTION = "ing.galgaev.quran.service.PNG_Paper_Service";
    public static final String D0 = "0";
    public static final String D00 = "00";
    public static final int DEFAULT_MUSHAF = 1;
    public static final int HD_MUSHAF = 4;
    public static final String IN_DIR = "/";
    public static final String MUSHAF_EXTRA = "mushaf";
    public static final String PAGE = "page";
    public static final String PNG = ".png";
    public static final int QALOON_MUSHAF = 3;
    public static final int RED_MUSHAF = 5;
    public static final int TAJVID_MUSHAF = 2;
    public static final int TAJVID_MUSHAF_WARSH = 6;
    private int downloadFinish;
    ExecutorService es;
    private MyFileChecker fileChecker;
    private int mushaf_ver;
    int startId;
    String vaiFolder;
    String INET_URL_PNG = "http://quran.ksu.edu.sa/ayat/images.ayt";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    final int POTOKI_KOLICHESTVO = 3;
    private boolean isCancelExecutor = false;

    public static String setMushafDirectory(int i) {
        return i == 2 ? "/Tajvid" : i == 6 ? "/Tajvid_Warsh" : i == 3 ? "/Qaloon" : i == 4 ? "/HD" : i == 5 ? "/Red" : "";
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.es = Executors.newFixedThreadPool(3);
        this.fileChecker = new MyFileChecker(this);
        Log.d(DB_GBookmarks.LOG_TAG, "onCreate");
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "onStartCommand");
        this.startId = i2;
        if (intent == null) {
            return super.onStartCommand(intent, i, i2);
        }
        if (intent.getStringExtra("stop") != null) {
            cancelPotoki();
            return super.onStartCommand(intent, i, i2);
        }
        this.mushaf_ver = intent.getIntExtra(MUSHAF_EXTRA, 1);
        this.vaiFolder = VaiFolder.getPath_vaiQuran(this);
        if (this.vaiFolder == null) {
            stop();
        }
        this.vaiFolder += "png";
        this.vaiFolder += setMushafDirectory(this.mushaf_ver);
        File file = new File(this.vaiFolder);
        if (!file.exists()) {
            file.mkdirs();
        }
        downloadPNG();
        return super.onStartCommand(intent, i, i2);
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        Log.d(DB_GBookmarks.LOG_TAG, "MyService onBind");
        return new Binder();
    }

    @Override // android.app.Service
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        Log.d(DB_GBookmarks.LOG_TAG, "MyService onRebind");
    }

    @Override // android.app.Service
    public boolean onUnbind(Intent intent) {
        Log.d(DB_GBookmarks.LOG_TAG, "MyService onUnbind");
        return super.onUnbind(intent);
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        Log.d(DB_GBookmarks.LOG_TAG, "MyService onDestroy");
    }

    void downloadPNG() {
        if (!estInternet()) {
            Toast.makeText(this, "Нет интернет соединения", 1).show();
            stop();
            return;
        }
        Intent intent = new Intent(BROADCAST_ACTION);
        intent.putExtra("task", 1);
        intent.putExtra("status", 333);
        sendBroadcast(intent);
        for (int i = 1; i < 605; i++) {
            this.es.execute(new Potok(i));
        }
        Toast.makeText(this, "Загрузка", 1).show();
    }

    public static String makeFileName(int i) {
        String valueOf;
        if ((i <= 99) && (i > 9)) {
            valueOf = D0 + i;
        } else if (i <= 9) {
            valueOf = D00 + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        return "/page" + valueOf + PNG;
    }

    public static final String makeUrlDownload(int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "Качать http://android.quran.com/data/width_1260" + makeFileName(i2));
        if (i == 2) {
            return "http://quran.ksu.edu.sa/tajweed_png/" + i2 + PNG;
        }
        if (i == 6) {
            return "https://www.quran.ink/images/quran_pages/warsh" + makeFileName(i2);
        }
        if (i == 3) {
            return "http://android.quran.com/data/qaloon/width_1260" + makeFileName(i2);
        }
        if (i == 4) {
            return "https://www.quran.ink/images/quran_pages/hd" + makeFileName(i2);
        }
        if (i == 5) {
            return "https://www.quran.ink/images/quran_pages/other" + makeFileName(i2);
        }
        return "https://www.quran.ink/png/main" + makeFileName(i2);
    }

    void stop() {
        Log.d(DB_GBookmarks.LOG_TAG, "MyRun#" + this.startId + " end, stopSelfResult(" + this.startId + ") = " + stopSelfResult(this.startId));
        stopSelfResult(this.startId);
    }

    void cancelPotoki() {
        this.isCancelExecutor = true;
        Log.d(DB_GBookmarks.LOG_TAG, "Критическая остановка процесса ");
        stop();
    }

    public boolean estInternet() {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        if (activeNetworkInfo != null && activeNetworkInfo.isConnected()) {
            return true;
        }
        cancelPotoki();
        return false;
    }

    class Potok implements Runnable {
        int indxPotok;

        public Potok(int i) {
            this.indxPotok = i;
        }

        @Override // java.lang.Runnable
        public void run() {
            if (PNG_Paper_Service.this.estInternet() && (!PNG_Paper_Service.this.isCancelExecutor)) {
                newZapros();
            }
        }

        /** Скачивает одну страницу мусхафа, если её ещё нет на устройстве. */
        private void newZapros() {
            File target = new File(PNG_Paper_Service.this.vaiFolder + PNG_Paper_Service.makeFileName(this.indxPotok));
            if (target.exists() && target.length() > 0) {
                PNG_Paper_Service.this.oneFileReady();
                return;
            }
            File part = new File(target.getPath() + ".part");
            java.net.HttpURLConnection connection = null;
            try {
                connection = (java.net.HttpURLConnection) new java.net.URL(PNG_Paper_Service.makeUrlDownload(PNG_Paper_Service.this.mushaf_ver, this.indxPotok)).openConnection();
                connection.setConnectTimeout(15000);
                connection.setReadTimeout(20000);
                if (connection.getResponseCode() != 200) {
                    return;
                }
                java.io.InputStream in = connection.getInputStream();
                java.io.FileOutputStream out = new java.io.FileOutputStream(part);
                try {
                    byte[] buffer = new byte[8192];
                    while (true) {
                        int read = in.read(buffer);
                        if (read == -1) {
                            break;
                        }
                        if (PNG_Paper_Service.this.isCancelExecutor) {
                            return;
                        }
                        out.write(buffer, 0, read);
                    }
                } finally {
                    out.close();
                    in.close();
                }
                if (part.renameTo(target)) {
                    PNG_Paper_Service.this.oneFileReady();
                }
            } catch (java.io.IOException e) {
                Log.d(PNG_Paper_Service.this.LOG_TAG, "Страница " + this.indxPotok + ": " + e.getMessage());
            } finally {
                if (connection != null) {
                    connection.disconnect();
                }
            }
        }

    }

    public void oneFileReady() {
        this.downloadFinish++;
        Intent intent = new Intent(BROADCAST_ACTION);
        intent.putExtra("status", 444);
        intent.putExtra("result", this.downloadFinish);
        sendBroadcast(intent);
        if (this.downloadFinish > 603) {
            stop();
        }
    }
}
