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
            if (PNG_Paper_Service.this.estInternet() && (!PNG_Paper_Service.this.isCancelExecutor)) {
                newZapros();
            }
        }

        /* JADX WARN: Can't wrap try/catch for region: R(27:0|1|(1:3)(1:301)|4|(5:5|6|7|8|9)|(3:261|262|(22:264|265|266|12|13|14|15|16|(1:18)(1:246)|19|(1:21)(1:245)|22|(19:53|54|55|(2:225|226)(2:57|58)|59|60|61|62|(1:64)(1:204)|65|66|68|69|70|(3:71|72|(1:74)(1:75))|76|77|78|79)(1:24)|25|(2:51|52)|(1:28)|(1:30)|(1:32)|37|(2:39|(4:41|42|43|44)(1:(2:47|48)))|49|50))|11|12|13|14|15|16|(0)(0)|19|(0)(0)|22|(0)(0)|25|(0)|(0)|(0)|(0)|37|(0)|49|50|(1:(0))) */
        /* JADX WARN: Code restructure failed: missing block: B:248:0x03bf, code lost:
        
            r8 = r23;
            r21 = r12;
            r19 = r13;
            r13 = 0;
         */
        /* JADX WARN: Code restructure failed: missing block: B:249:0x03da, code lost:
        
            r1 = null;
            r12 = 0;
         */
        /* JADX WARN: Code restructure failed: missing block: B:250:0x03c6, code lost:
        
            r0 = e;
         */
        /* JADX WARN: Code restructure failed: missing block: B:251:0x03c7, code lost:
        
            r8 = r23;
            r21 = r12;
            r19 = r13;
            r13 = 0;
         */
        /* JADX WARN: Code restructure failed: missing block: B:252:0x03e8, code lost:
        
            r1 = null;
            r12 = 0;
         */
        /* JADX WARN: Code restructure failed: missing block: B:253:0x03b5, code lost:
        
            r8 = r23;
            r19 = r13;
            r13 = 0;
            r1 = r12;
         */
        /* JADX WARN: Code restructure failed: missing block: B:254:0x0420, code lost:
        
            r12 = 0;
         */
        /* JADX WARN: Code restructure failed: missing block: B:257:0x03d4, code lost:
        
            r8 = r23;
            r19 = r13;
            r13 = 0;
            r21 = r12;
         */
        /* JADX WARN: Code restructure failed: missing block: B:258:0x03e1, code lost:
        
            r0 = e;
         */
        /* JADX WARN: Code restructure failed: missing block: B:259:0x03e2, code lost:
        
            r8 = r23;
            r19 = r13;
            r13 = 0;
            r21 = r12;
         */
        /* JADX WARN: Code restructure failed: missing block: B:260:0x03ce, code lost:
        
            r8 = r23;
            r19 = r13;
            r13 = 0;
            r1 = r12;
         */
        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Not initialized variable reg: 16, insn: 0x05ce: MOVE (r20 I:??[OBJECT, ARRAY]) = (r16 I:??[OBJECT, ARRAY]), block:B:294:0x05ce */
        /* JADX WARN: Removed duplicated region for block: B:108:0x04c3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:118:0x055b A[Catch: IOException -> 0x0557, TryCatch #46 {IOException -> 0x0557, blocks: (B:135:0x0550, B:118:0x055b, B:120:0x0563, B:122:0x0568), top: B:134:0x0550 }] */
        /* JADX WARN: Removed duplicated region for block: B:120:0x0563 A[Catch: IOException -> 0x0557, TryCatch #46 {IOException -> 0x0557, blocks: (B:135:0x0550, B:118:0x055b, B:120:0x0563, B:122:0x0568), top: B:134:0x0550 }] */
        /* JADX WARN: Removed duplicated region for block: B:122:0x0568 A[Catch: IOException -> 0x0557, TRY_LEAVE, TryCatch #46 {IOException -> 0x0557, blocks: (B:135:0x0550, B:118:0x055b, B:120:0x0563, B:122:0x0568), top: B:134:0x0550 }] */
        /* JADX WARN: Removed duplicated region for block: B:129:0x0576  */
        /* JADX WARN: Removed duplicated region for block: B:134:0x0550 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:141:0x0438 A[Catch: IOException -> 0x0434, TryCatch #26 {IOException -> 0x0434, blocks: (B:158:0x042d, B:141:0x0438, B:143:0x0440, B:145:0x0445), top: B:157:0x042d }] */
        /* JADX WARN: Removed duplicated region for block: B:143:0x0440 A[Catch: IOException -> 0x0434, TryCatch #26 {IOException -> 0x0434, blocks: (B:158:0x042d, B:141:0x0438, B:143:0x0440, B:145:0x0445), top: B:157:0x042d }] */
        /* JADX WARN: Removed duplicated region for block: B:145:0x0445 A[Catch: IOException -> 0x0434, TRY_LEAVE, TryCatch #26 {IOException -> 0x0434, blocks: (B:158:0x042d, B:141:0x0438, B:143:0x0440, B:145:0x0445), top: B:157:0x042d }] */
        /* JADX WARN: Removed duplicated region for block: B:152:0x0453  */
        /* JADX WARN: Removed duplicated region for block: B:157:0x042d A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:165:0x05eb A[Catch: IOException -> 0x05e7, TryCatch #54 {IOException -> 0x05e7, blocks: (B:184:0x05e0, B:165:0x05eb, B:167:0x05f3, B:169:0x05f8), top: B:183:0x05e0 }] */
        /* JADX WARN: Removed duplicated region for block: B:167:0x05f3 A[Catch: IOException -> 0x05e7, TryCatch #54 {IOException -> 0x05e7, blocks: (B:184:0x05e0, B:165:0x05eb, B:167:0x05f3, B:169:0x05f8), top: B:183:0x05e0 }] */
        /* JADX WARN: Removed duplicated region for block: B:169:0x05f8 A[Catch: IOException -> 0x05e7, TRY_LEAVE, TryCatch #54 {IOException -> 0x05e7, blocks: (B:184:0x05e0, B:165:0x05eb, B:167:0x05f3, B:169:0x05f8), top: B:183:0x05e0 }] */
        /* JADX WARN: Removed duplicated region for block: B:176:0x0606  */
        /* JADX WARN: Removed duplicated region for block: B:183:0x05e0 A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:18:0x015e  */
        /* JADX WARN: Removed duplicated region for block: B:21:0x0165  */
        /* JADX WARN: Removed duplicated region for block: B:245:0x0167  */
        /* JADX WARN: Removed duplicated region for block: B:246:0x0160  */
        /* JADX WARN: Removed duplicated region for block: B:24:0x0326  */
        /* JADX WARN: Removed duplicated region for block: B:28:0x0346 A[Catch: IOException -> 0x0342, TryCatch #44 {IOException -> 0x0342, blocks: (B:52:0x033b, B:28:0x0346, B:30:0x034e, B:32:0x0353), top: B:51:0x033b }] */
        /* JADX WARN: Removed duplicated region for block: B:30:0x034e A[Catch: IOException -> 0x0342, TryCatch #44 {IOException -> 0x0342, blocks: (B:52:0x033b, B:28:0x0346, B:30:0x034e, B:32:0x0353), top: B:51:0x033b }] */
        /* JADX WARN: Removed duplicated region for block: B:32:0x0353 A[Catch: IOException -> 0x0342, TRY_LEAVE, TryCatch #44 {IOException -> 0x0342, blocks: (B:52:0x033b, B:28:0x0346, B:30:0x034e, B:32:0x0353), top: B:51:0x033b }] */
        /* JADX WARN: Removed duplicated region for block: B:39:0x0363  */
        /* JADX WARN: Removed duplicated region for block: B:51:0x033b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:53:0x016b A[EXC_TOP_SPLITTER, SYNTHETIC] */
        /* JADX WARN: Removed duplicated region for block: B:88:0x04ce A[Catch: IOException -> 0x04ca, TryCatch #36 {IOException -> 0x04ca, blocks: (B:109:0x04c3, B:88:0x04ce, B:90:0x04d6, B:92:0x04db), top: B:108:0x04c3 }] */
        /* JADX WARN: Removed duplicated region for block: B:90:0x04d6 A[Catch: IOException -> 0x04ca, TryCatch #36 {IOException -> 0x04ca, blocks: (B:109:0x04c3, B:88:0x04ce, B:90:0x04d6, B:92:0x04db), top: B:108:0x04c3 }] */
        /* JADX WARN: Removed duplicated region for block: B:92:0x04db A[Catch: IOException -> 0x04ca, TRY_LEAVE, TryCatch #36 {IOException -> 0x04ca, blocks: (B:109:0x04c3, B:88:0x04ce, B:90:0x04d6, B:92:0x04db), top: B:108:0x04c3 }] */
        /* JADX WARN: Removed duplicated region for block: B:99:0x04e9  */
        /* JADX WARN: Type inference failed for: r11v12, types: [java.lang.StringBuilder] */
        /* JADX WARN: Type inference failed for: r14v1 */
        /* JADX WARN: Type inference failed for: r14v2 */
        /* JADX WARN: Type inference failed for: r14v46 */
        /* JADX WARN: Type inference failed for: r14v47 */
        /* JADX WARN: Type inference failed for: r14v48 */
        /* JADX WARN: Type inference failed for: r14v7, types: [java.io.InputStream] */
        /* JADX WARN: Type inference failed for: r16v1 */
        /* JADX WARN: Type inference failed for: r16v2 */
        /* JADX WARN: Type inference failed for: r16v28 */
        /* JADX WARN: Type inference failed for: r16v31 */
        /* JADX WARN: Type inference failed for: r16v38 */
        /* JADX WARN: Type inference failed for: r16v6, types: [java.io.BufferedOutputStream] */
        /* JADX WARN: Type inference failed for: r8v4 */
        /* JADX WARN: Type inference failed for: r8v5, types: [long] */
        /* JADX WARN: Type inference failed for: r8v66 */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        private int newZapros() {
            /*
                Method dump skipped, instructions count: 1629
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.service.PNG_Paper_Service.Potok.newZapros():int");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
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
