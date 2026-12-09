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
import ing.galgaev.quran.download.OtherDownloadFragment;
import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.net.URL;
import java.net.URLConnection;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* loaded from: classes.dex */
public class Other_Audio_Broadcast_Service extends Service {
    public static final String BROADCAST_ACTION = "ing.galgaev.quran.service.Other_Audio_Broadcast_Service";
    public static final String HADIS_NAVAVI = "http://www.ar-ru.ru/my/40h/hadis";
    static final String IN_DIR = "/";
    public static final String KREPOST_PackOne = "https://www.quran.ink/mp3/krepost/1/";
    public static final String KREPOST_PackTwo = "https://www.quran.ink/mp3/krepost/2/";
    static final String MP3 = ".mp3";
    public static final String NAMES_SHARH = "https://www.quran.ink/mp3/imena_sharh/sharh/";
    int audio_ver;
    private int downloadFinish;
    ExecutorService es;
    private int filesCount;
    int startId;
    String vaiFolder;
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    final int POTOKI_KOLICHESTVO = 3;
    private boolean isCancelExecutor = false;
    int KREPOST_PACK_1 = 1;
    int KREPOST_PACK_2 = 2;
    int NAMES = 3;
    int HADITH = 4;
    String[] krepFileNames = {"k_1.mp3", "k_10.mp3", "k_103.mp3", "k_104.mp3", "k_105.mp3", "k_106.mp3", "k_107.mp3", "k_108.mp3", "k_109.mp3", "k_11.mp3", "k_110.mp3", "k_112.mp3", "k_113.mp3", "k_114.mp3", "k_117.mp3", "k_118.mp3", "k_119.mp3", "k_12.mp3", "k_120.mp3", "k_121.mp3", "k_122.mp3", "k_123.mp3", "k_124.mp3", "k_125.mp3", "k_126.mp3", "k_127.mp3", "k_128.mp3", "k_129.mp3", "k_13.mp3", "k_130.mp3", "k_131.mp3", "k_132.mp3", "k_133.mp3", "k_134.mp3", "k_135.mp3", "k_136.mp3", "k_137.mp3", "k_138.mp3", "k_139.mp3", "k_14.mp3", "k_140.mp3", "k_144.mp3", "k_145.mp3", "k_146.mp3", "k_146_2.mp3", "k_147.mp3", "k_148.mp3", "k_149.mp3", "k_15.mp3", "k_151.mp3", "k_152.mp3", "k_153.mp3", "k_154.mp3", "k_155.mp3", "k_156.mp3", "k_157.mp3", "k_158.mp3", "k_159.mp3", "k_16.mp3", "k_160.mp3", "k_161.mp3", "k_161_2.mp3", "k_162.mp3", "k_163.mp3", "k_163_2.mp3", "k_164.mp3", "k_165.mp3", "k_166.mp3", "k_167.mp3", "k_168.mp3", "k_169.mp3", "k_17.mp3", "k_170.mp3", "k_171.mp3", "k_172.mp3", "k_173.mp3", "k_174.mp3", "k_175.mp3", "k_176.mp3", "k_177.mp3", "k_178.mp3", "k_179.mp3", "k_179_2.mp3", "k_18.mp3", "k_180.mp3", "k_180_2.mp3", "k_181.mp3", "k_182.mp3", "k_183.mp3", "k_184.mp3", "k_185.mp3", "k_187.mp3", "k_188.mp3", "k_189.mp3", "k_189_2.mp3", "k_189_3.mp3", "k_19.mp3", "k_190.mp3", "k_191.mp3", "k_192.mp3", "k_193.mp3", "k_194.mp3", "k_195.mp3", "k_196.mp3", "k_197.mp3", "k_198.mp3", "k_198_2.mp3", "k_199.mp3", "k_19_2.mp3", "k_19_3.mp3", "k_2.mp3", "k_20.mp3", "k_201.mp3", "k_201_2.mp3", "k_202.mp3", "k_203.mp3", "k_204.mp3", "k_205.mp3", "k_205_2.mp3", "k_206.mp3", "k_207.mp3", "k_207_2.mp3", "k_208.mp3", "k_208_2.mp3", "k_209.mp3", "k_20_2.mp3", "k_21.mp3", "k_210.mp3", "k_211.mp3", "k_212.mp3", "k_213.mp3", "k_214.mp3", "k_216.mp3", "k_217.mp3", "k_218.mp3", "k_219.mp3", "k_219_2.mp3", "k_22.mp3", "k_229.mp3", "k_23.mp3", "k_230.mp3", "k_231.mp3", "k_232.mp3", "k_233.mp3", "k_234.mp3", "k_236.mp3", "k_237.mp3", "k_238.mp3", "k_239.mp3", "k_241.mp3", "k_241_2.mp3", "k_243.mp3", "k_243_2.mp3", "k_245.mp3", "k_246.mp3", "k_247.mp3", "k_25.mp3", "k_250.mp3", "k_254.mp3", "k_255.mp3", "k_256.mp3", "k_257.mp3", "k_259.mp3", "k_260.mp3", "k_261.mp3", "k_262.mp3", "k_262_2.mp3", "k_263.mp3", "k_264.mp3", "k_264_2.mp3", "k_265.mp3", "k_27.mp3", "k_28.mp3", "k_29.mp3", "k_3.mp3", "k_30.mp3", "k_31.mp3", "k_32.mp3", "k_33.mp3", "k_34.mp3", "k_35.mp3", "k_36.mp3", "k_37.mp3", "k_38.mp3", "k_39.mp3", "k_40.mp3", "k_41.mp3", "k_42.mp3", "k_43.mp3", "k_44.mp3", "k_45.mp3", "k_46.mp3", "k_47.mp3", "k_48.mp3", "k_49.mp3", "k_5.mp3", "k_50.mp3", "k_51.mp3", "k_52.mp3", "k_53.mp3", "k_54.mp3", "k_55.mp3", "k_56.mp3", "k_57.mp3", "k_58.mp3", "k_59.mp3", "k_6.mp3", "k_60.mp3", "k_61.mp3", "k_62.mp3", "k_63.mp3", "k_64.mp3", "k_65.mp3", "k_66.mp3", "k_67.mp3", "k_68.mp3", "k_69.mp3", "k_7.mp3", "k_72.mp3", "k_73.mp3", "k_74.mp3", "k_75.mp3", "k_78.mp3", "k_78_2.mp3", "k_79.mp3", "k_79_2.mp3", "k_8.mp3", "k_80.mp3", "k_81.mp3", "k_82.mp3", "k_83.mp3", "k_84.mp3", "k_85.mp3", "k_86.mp3", "k_87.mp3", "k_88.mp3", "k_89.mp3", "k_9.mp3", "k_90.mp3", "k_90_2.mp3", "k_91.mp3", "k_92.mp3", "k_93.mp3", "k_94.mp3", "k_95.mp3", "k_96.mp3", "k_97.mp3", "k_98.mp3", "k_99.mp3"};
    String[] filesImena = {"1-4.mp3", "5-7.mp3", "8.mp3", "9.mp3", "10.mp3", "11.mp3", "12.mp3", "13-14.mp3", "15.mp3", "16-21.mp3", "22.mp3", "23.mp3", "24.mp3", "25-27.mp3", "28.mp3", "29.mp3", "30.mp3", "31.mp3", "32.mp3", "33.mp3", "34.mp3", "35.mp3", "36-37.mp3", "38-39.mp3", "40-41.mp3", "42.mp3", "43.mp3", "44.mp3", "45.mp3", "46-47.mp3", "48-49.mp3", "50-54.mp3", "55.mp3", "56-57.mp3", "58-59.mp3", "60.mp3", "61.mp3", "62.mp3", "63-65.mp3", "66-67.mp3", "68.mp3", "69-72.mp3", "73.mp3", "74.mp3", "75.mp3", "76.mp3", "77.mp3", "78.mp3", "79.mp3", "80.mp3", "81.mp3", "82.mp3", "83.mp3", "84.mp3", "85.mp3", "86-87.mp3", "88.mp3", "89-91.mp3", "92-93.mp3", "94.mp3", "95.mp3", "96.mp3", "97.mp3", "98.mp3", "99.mp3"};

    static /* synthetic */ int access$408(Other_Audio_Broadcast_Service other_Audio_Broadcast_Service) {
        int i = other_Audio_Broadcast_Service.downloadFinish;
        other_Audio_Broadcast_Service.downloadFinish = i + 1;
        return i;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        this.es = Executors.newFixedThreadPool(3);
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
        this.audio_ver = intent.getIntExtra("version", 0);
        this.vaiFolder = VaiFolder.getPath_vaiQuran(this);
        if (this.vaiFolder == null) {
            stop();
        }
        int i3 = this.audio_ver;
        if (i3 == this.KREPOST_PACK_1) {
            this.vaiFolder += "Krepost/1";
            this.filesCount = this.krepFileNames.length;
        } else if (i3 == this.KREPOST_PACK_2) {
            this.vaiFolder += "Krepost/2";
            this.filesCount = this.krepFileNames.length;
        } else if (i3 == this.NAMES) {
            this.vaiFolder += "Names";
            this.filesCount = this.filesImena.length;
        } else if (i3 == this.HADITH) {
            this.vaiFolder += "Hadisi_Navavi";
            this.filesCount = 42;
        }
        File file = new File(this.vaiFolder);
        if (!file.exists()) {
            file.mkdirs();
        }
        Log.d(DB_GBookmarks.LOG_TAG, "MyService onBind adr " + this.vaiFolder);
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
        for (int i = 1; i <= this.filesCount; i++) {
            this.es.execute(new Potok(i));
        }
        Toast.makeText(this, "Загрузка", 1).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String makeFileName(int i) {
        int i2 = this.audio_ver;
        if (i2 == this.KREPOST_PACK_1) {
            return "/" + this.krepFileNames[i - 1];
        }
        if (i2 == this.KREPOST_PACK_2) {
            return "/" + this.krepFileNames[i - 1];
        }
        if (i2 == this.NAMES) {
            return "/sharh" + i + MP3;
        }
        if (i2 == this.HADITH) {
            return "hadis" + i + MP3;
        }
        return "/" + this.krepFileNames[i];
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String makeUrlDownload(int i) {
        int i2 = this.audio_ver;
        if (i2 == this.KREPOST_PACK_1) {
            return KREPOST_PackOne + this.krepFileNames[i - 1];
        }
        if (i2 == this.KREPOST_PACK_2) {
            return KREPOST_PackTwo + this.krepFileNames[i - 1];
        }
        if (i2 == this.NAMES) {
            return NAMES_SHARH + this.filesImena[i - 1];
        }
        if (i2 != this.HADITH) {
            return "Wrong URL adress!!!";
        }
        return HADIS_NAVAVI + i + MP3;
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

    /* JADX INFO: Access modifiers changed from: private */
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
            if (Other_Audio_Broadcast_Service.this.estInternet() && (!Other_Audio_Broadcast_Service.this.isCancelExecutor)) {
                newZagruz();
            }
        }

        private void newZagruz() {
            String makeFileName = Other_Audio_Broadcast_Service.this.makeFileName(this.indxPotok);
            File file = new File(Other_Audio_Broadcast_Service.this.vaiFolder, makeFileName);
            Log.d(DB_GBookmarks.LOG_TAG, "POS генерации УРЛ " + Other_Audio_Broadcast_Service.this.makeUrlDownload(this.indxPotok));
            try {
                URL url = new URL(Other_Audio_Broadcast_Service.this.makeUrlDownload(this.indxPotok));
                URLConnection openConnection = url.openConnection();
                openConnection.setConnectTimeout(10000);
                openConnection.connect();
                BufferedInputStream bufferedInputStream = new BufferedInputStream(url.openStream());
                FileOutputStream fileOutputStream = new FileOutputStream(file);
                Log.d(DB_GBookmarks.LOG_TAG, "Загрузка пошла " + makeFileName + " Страница " + this.indxPotok);
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = bufferedInputStream.read(bArr);
                    if (read == -1) {
                        break;
                    } else {
                        fileOutputStream.write(bArr, 0, read);
                    }
                }
                fileOutputStream.flush();
                fileOutputStream.close();
                bufferedInputStream.close();
                Other_Audio_Broadcast_Service.access$408(Other_Audio_Broadcast_Service.this);
                Intent intent = new Intent(Other_Audio_Broadcast_Service.BROADCAST_ACTION);
                intent.putExtra("status", 444);
                intent.putExtra(OtherDownloadFragment.MAX, Other_Audio_Broadcast_Service.this.filesCount - 1);
                intent.putExtra("result", Other_Audio_Broadcast_Service.this.downloadFinish);
                Other_Audio_Broadcast_Service.this.sendBroadcast(intent);
                if (Other_Audio_Broadcast_Service.this.downloadFinish >= Other_Audio_Broadcast_Service.this.filesCount - 1) {
                    Other_Audio_Broadcast_Service.this.sendBroadcast(new Intent(Other_Audio_Broadcast_Service.BROADCAST_ACTION).putExtra("status", 555));
                    Other_Audio_Broadcast_Service.this.stop();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
