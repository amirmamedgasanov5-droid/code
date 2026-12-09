package app.sakina.reader.services;

import android.app.Service;
import android.content.Intent;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.os.Binder;
import android.os.IBinder;
import android.widget.Toast;
import app.sakina.reader.R;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.PlayerConstants;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.network.FileIntegrityChecker;
import java.io.File;
import java.util.ArrayList;
import java.util.ConcurrentModificationException;
import java.util.HashSet;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

public class AyahAudioDownloadService extends Service {
    public static final int AYA_FILES = 0;
    public static final int JUZE_SMISLI_FILES = 102;
    public static final int SMISLI_NEW_FILES = 104;
    public static final int SURA_FILES = 1;
    public static final int TAFSIR_NEW_FILES = 105;
    public static final int TAFSIR_OLD_FILES = 103;
    private String adrINET;
    private int chetAya;
    ExecutorService es;
    FileIntegrityChecker fileChecker;
    int fileType;
    Intent intent;
    boolean internetEst;
    boolean isOnLineCheck;
    private int kolFailov;

    int[] f4kolya_vSure;
    ArrayList<String> listAdresEnd;
    String localFolderName;
    ArrayList<Integer> nomeraSurNaZakachku;
    int startId;
    String[] suraVjuze;
    String vaiFolder;
    final String LOG_TAG = BookmarksDb.LOG_TAG;
    final String D00 = PageImageService.D00;
    final String D0 = PageImageService.D0;
    final String IN_DIR = PageImageService.IN_DIR;
    final String MP3 = ".mp3";
    public final String BROADCAST_ACTION = "app.sakina.reader.services.declamationDownload_Service";
    final int POTOKI_KOLICHESTVO = 3;
    final int STATUS_NONE = 0;
    final int STATUS_CONNECTING = 1;
    final int STATUS_CONNECTED = 2;
    final int STATUS_DOWNLOAD_START = 3;
    final int STATUS_DOWNLOAD_FILE = 4;
    final int STATUS_DOWNLOAD_END = 5;
    final int STATUS_DOWNLOAD_NONE = 6;
    boolean isNeedCancelExecutor = false;
    int fileDownloadedCout = 0;
    int[] adrJuzAr = {R.array.juze_start_1, R.array.juze_start_2, R.array.juze_start_3, R.array.juze_start_4, R.array.juze_start_5, R.array.juze_start_6, R.array.juze_start_7, R.array.juze_start_8, R.array.juze_start_9, R.array.juze_start_10, R.array.juze_start_11, R.array.juze_start_12, R.array.juze_start_13, R.array.juze_start_14, R.array.juze_start_15, R.array.juze_start_16, R.array.juze_start_17, R.array.juze_start_18, R.array.juze_start_19, R.array.juze_start_20, R.array.juze_start_21, R.array.juze_start_22, R.array.juze_start_23, R.array.juze_start_24, R.array.juze_start_25, R.array.juze_start_26, R.array.juze_start_27, R.array.juze_start_28, R.array.juze_start_29, R.array.juze_start_30};

    static /* synthetic */ String access$000(AyahAudioDownloadService audio_everyAya_Service) {
        return audio_everyAya_Service.adrINET;
    }

    static /* synthetic */ void access$100(AyahAudioDownloadService audio_everyAya_Service, String str) {
        audio_everyAya_Service.sendTvLog(str);
    }

    static /* synthetic */ int access$200(AyahAudioDownloadService audio_everyAya_Service) {
        return audio_everyAya_Service.chetAya;
    }

    static /* synthetic */ int access$208(AyahAudioDownloadService audio_everyAya_Service) {
        int i = audio_everyAya_Service.chetAya;
        audio_everyAya_Service.chetAya = i + 1;
        return i;
    }

    static /* synthetic */ boolean access$300(AyahAudioDownloadService audio_everyAya_Service) {
        return audio_everyAya_Service.proveryaemInternet();
    }

    static /* synthetic */ int access$400(AyahAudioDownloadService audio_everyAya_Service) {
        return audio_everyAya_Service.kolFailov;
    }

    @Override
    public void onCreate() {
        super.onCreate();
        AppLog.d(BookmarksDb.LOG_TAG, "MyService onCreate");
        this.es = Executors.newFixedThreadPool(3);
    }

    @Override
    public int onStartCommand(Intent intent, int i, int i2) {
        AppLog.d(BookmarksDb.LOG_TAG, "onStartCommand");
        this.startId = i2;
        this.nomeraSurNaZakachku = intent.getIntegerArrayListExtra("sursNums");
        this.localFolderName = intent.getStringExtra("chtec");
        this.fileType = intent.getIntExtra("fileType", 0);
        this.isOnLineCheck = intent.getBooleanExtra("onLineCheck", false);
        this.f4kolya_vSure = getResources().getIntArray(R.array.kol_ayatov);
        this.suraVjuze = getResources().getStringArray(R.array.quran_sura_nahoditsya_v_juze);
        this.vaiFolder = AppFolders.getPath_vaiQuran(this);
        this.fileChecker = new FileIntegrityChecker(this);
        if (this.vaiFolder != null) {
            start();
        } else {
            stop();
        }
        adresaAYAtov_MakeList();
        return 3;
    }

    private int summaAyatov() {
        int i = 0;
        for (int i2 = 0; i2 < this.nomeraSurNaZakachku.size(); i2++) {
            i += this.f4kolya_vSure[this.nomeraSurNaZakachku.get(i2).intValue() - 1];
        }
        return i;
    }

    private void start() {
        AppLog.d(BookmarksDb.LOG_TAG, "--- пуск declamationDownload_Service");
        this.internetEst = proveryaemInternet();
        if (!this.internetEst) {
            Toast.makeText(this, "Нет Интернет Соединения (скачать)", 1).show();
            stop();
            return;
        }
        int i = this.fileType;
        if (i == 0) {
            try {
                this.listAdresEnd = adresaAYAtov_MakeList();
                this.adrINET = RecitationService.URL_EVERYAYA_INK + this.localFolderName + PageImageService.IN_DIR;
            } catch (NullPointerException e) {
                e.printStackTrace();
                stop();
            }
            this.kolFailov = summaAyatov();
        } else if (i == 1) {
            this.listAdresEnd = adresaSUR_MakeList();
            this.kolFailov = this.nomeraSurNaZakachku.size();
            this.adrINET = RecitationService.URL_BEZINT_QURANICAUDIO + this.localFolderName + PageImageService.IN_DIR;
        } else if (i == 102) {
            this.localFolderName = RecitationService.DIR_RU_OLD_SMISLI;
            this.listAdresEnd = adresaJUZE_MakeList();
            this.kolFailov = this.listAdresEnd.size();
            this.adrINET = RecitationService.URL_TRANS_OLD_JUZE;
        } else if (i == 104) {
            this.localFolderName = RecitationService.DIR_RU_NEW_SMISLI;
            this.listAdresEnd = adresaSUR_MakeList();
            this.kolFailov = this.listAdresEnd.size();
            this.adrINET = RecitationService.URL_TRANS_MUSULMANIN_COM;
        } else if (i == 103) {
            this.localFolderName = RecitationService.DIR_RU_OLD_TAFSIR;
            this.listAdresEnd = adresaTAFSIR_OLD_MakeList();
            this.kolFailov = this.listAdresEnd.size();
            this.adrINET = RecitationService.URL_OLD_TAFSIR;
        } else {
            AppLog.d(BookmarksDb.LOG_TAG, "ошбика неправильные данные");
            stop();
            return;
        }
        this.intent = new Intent("app.sakina.reader.services.declamationDownload_Service");
        this.intent.putExtra("staticData", new int[]{this.kolFailov, 2});
        sendBroadcast(this.intent);
        chtecKorana_DIR();
        this.fileDownloadedCout = 0;
        for (int i2 = 0; i2 < this.kolFailov; i2++) {
            this.es.execute(new Potok(i2));
        }
    }

    void stop() {
        AppLog.d(BookmarksDb.LOG_TAG, "MyRun# " + this.startId + " end, stopSelfResult(" + this.startId + ") = " + stopSelfResult(this.startId));
    }

    void cancelPotoki() {
        this.isNeedCancelExecutor = true;
        this.es.shutdownNow();
        this.intent.putExtra("status", 555);
        this.intent.putExtra("result", this.chetAya);
        this.intent.putExtra("message", "Процесс прерван");
        sendBroadcast(this.intent);
        AppLog.d(BookmarksDb.LOG_TAG, "Критическая остановка процесса " + this.kolFailov);
        stop();
    }

    class Potok implements Runnable {
        int indxPotok;

        public Potok(int i) {
            this.indxPotok = i;
            AppLog.d(BookmarksDb.LOG_TAG, "zapros Index# " + this.indxPotok + " create");
        }

        @Override
        public void run() {
            if (AyahAudioDownloadService.this.isNeedCancelExecutor) {
                return;
            }
        }
    }

    public boolean proveryaemInternet() {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        return activeNetworkInfo != null && activeNetworkInfo.isConnected();
    }

    public void sendTvLog(String str) {
        try {
            this.intent.putExtra("status", 1000);
            this.intent.putExtra("message", str);
            sendBroadcast(this.intent);
        } catch (ConcurrentModificationException unused) {
            this.intent.putExtra("status", 999);
            this.intent.putExtra("message", "Ошибка Модификации");
            sendBroadcast(this.intent);
        }
    }

    private void chtecKorana_DIR() {
        File file = new File(this.vaiFolder, this.localFolderName);
        if (file.exists()) {
            return;
        }
        file.mkdirs();
    }

    private ArrayList<String> adresaTAFSIR_OLD_MakeList() {
        PlayerConstants playQuran_Constant = new PlayerConstants(this);
        HashSet hashSet = new HashSet();
        int size = this.nomeraSurNaZakachku.size();
        for (int i = 0; i < size; i++) {
            int intValue = this.nomeraSurNaZakachku.get(i).intValue();
            int i2 = this.f4kolya_vSure[intValue - 1];
            for (int i3 = 1; i3 <= i2; i3 += 3) {
                String tafsirFile_number = playQuran_Constant.tafsirFile_number(intValue, i3);
                hashSet.add(tafsirFile_number.equals(PlayerConstants.SIMPLE_ADR) ? make_adress(intValue, -1) : tafsirFile_number + ".mp3");
            }
        }
        return new ArrayList<>(hashSet);
    }

    private ArrayList<String> adresaJUZE_MakeList() {
        HashSet hashSet = new HashSet();
        int size = this.nomeraSurNaZakachku.size();
        for (int i = 0; i < size; i++) {
            String str = this.suraVjuze[this.nomeraSurNaZakachku.get(i).intValue() - 1];
            int indexOf = str.indexOf(",");
            if (indexOf == -1) {
                hashSet.add(juze_mp3_adress(Integer.parseInt(str)));
            } else {
                hashSet.add(juze_mp3_adress(Integer.parseInt(str.substring(0, indexOf))));
                int i2 = indexOf + 1;
                int indexOf2 = str.indexOf(",", i2);
                if (indexOf2 != -1) {
                    hashSet.add(juze_mp3_adress(Integer.parseInt(str.substring(i2, indexOf2))));
                    hashSet.add(juze_mp3_adress(Integer.parseInt(str.substring(indexOf2 + 1, str.length()))));
                } else {
                    hashSet.add(juze_mp3_adress(Integer.parseInt(str.substring(i2, str.length()))));
                }
            }
        }
        return new ArrayList<>(hashSet);
    }

    private ArrayList<String> adresaSUR_MakeList() {
        ArrayList<String> arrayList = new ArrayList<>();
        int size = this.nomeraSurNaZakachku.size();
        for (int i = 0; i < size; i++) {
            arrayList.add(make_adress(this.nomeraSurNaZakachku.get(i).intValue(), -1));
        }
        return arrayList;
    }

    private ArrayList<String> adresaAYAtov_MakeList() {
        ArrayList<String> arrayList = new ArrayList<>();
        int size = this.nomeraSurNaZakachku.size();
        for (int i = 0; i < size; i++) {
            int i2 = this.f4kolya_vSure[this.nomeraSurNaZakachku.get(i).intValue() - 1];
            for (int i3 = 1; i3 <= i2; i3++) {
                arrayList.add(make_adress(this.nomeraSurNaZakachku.get(i).intValue(), i3));
            }
        }
        return arrayList;
    }

    private String make_adress(int i, int i2) {
        String valueOf;
        String str = null;
        if ((i > 9) && (i <= 99)) {
            valueOf = PageImageService.D0 + i;
        } else if (i <= 9) {
            valueOf = PageImageService.D00 + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        if (i2 == -1) {
            str = "";
        } else {
            if ((i2 <= 99) && (i2 > 9)) {
                str = PageImageService.D0 + i2;
            } else if (i2 > 99) {
                str = String.valueOf(i2);
            } else if (i2 <= 9) {
                str = PageImageService.D00 + i2;
            }
        }
        return valueOf + str + ".mp3";
    }

    private String juze_mp3_adress(int i) {
        String str;
        if (i < 10) {
            str = PageImageService.D0 + i;
        } else {
            str = "" + i;
        }
        return "juz" + str + ".mp3";
    }

    @Override
    public IBinder onBind(Intent intent) {
        AppLog.d(BookmarksDb.LOG_TAG, "MyService onBind");
        return new Binder();
    }

    @Override
    public void onRebind(Intent intent) {
        super.onRebind(intent);
        AppLog.d(BookmarksDb.LOG_TAG, "MyService onRebind");
    }

    @Override
    public boolean onUnbind(Intent intent) {
        AppLog.d(BookmarksDb.LOG_TAG, "MyService onUnbind");
        return super.onUnbind(intent);
    }

    @Override
    public void onDestroy() {
        super.onDestroy();
        AppLog.d(BookmarksDb.LOG_TAG, "MyService onDestroy");
    }

    private void poschitatJuze() {
        int i = 1;
        int i2 = 0;
        while (i <= 114) {
            int i3 = this.f4kolya_vSure[i - 1];
            String str = "";
            int i4 = i2;
            int i5 = 1;
            boolean z = true;
            while (i5 <= i3) {
                int juze_number = juze_number(i, i5);
                if (z | (i4 != juze_number)) {
                    str = str + juze_number + ",";
                }
                i5++;
                i4 = juze_number;
                z = false;
            }
            AppLog.d(BookmarksDb.LOG_TAG, i + ":" + str);
            i++;
            i2 = i4;
        }
    }

    private int juze_number(int i, int i2) {
        int i3 = 0;
        while (i3 < 29) {
            if (i > 77) {
                return 30;
            }
            if ((i == 2) && (i2 > 252)) {
                return 3;
            }
            if ((i == 4) && (i2 > 147)) {
                return 6;
            }
            int i4 = getResources().getIntArray(this.adrJuzAr[i3])[0];
            int i5 = i3 + 1;
            int[] intArray = getResources().getIntArray(this.adrJuzAr[i5]);
            int i6 = intArray[0];
            if (!((i > i4) & (i > i6))) {
                if (!((i >= i4) & (i < i6))) {
                    int i7 = intArray[1];
                    if ((i == i6) & (i >= i4)) {
                        if (i2 >= i7) {
                            return i3 + 2;
                        }
                    }
                }
                return i5;
            }
            i3 = i5;
        }
        return 0;
    }
}
