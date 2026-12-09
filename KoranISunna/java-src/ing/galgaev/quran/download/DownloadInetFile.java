package ing.galgaev.quran.download;

import android.content.Context;
import android.os.AsyncTask;
import android.os.Build;
import android.support.v4.media.session.PlaybackStateCompat;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.DownloadSteps;
import ing.galgaev.quran.service.PNG_Paper_Service;
import ing.galgaev.quran.service.Quran_Audio_Service;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* loaded from: classes.dex */
public class DownloadInetFile extends AsyncTask<String, Long, Integer> {
    static final String L = "myLogs";
    DownloadSteps complete_runAction;
    private Context ctx;
    long currentFileSize;
    MyFileChecker fileChecker;
    Boolean isBrokenFile;
    Boolean isComeFromActivity;
    Boolean isDB;
    String pathToFile;

    public DownloadInetFile(Context context, String str) {
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.fileChecker = new MyFileChecker(context);
    }

    public DownloadInetFile(Context context, String str, Boolean bool) {
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.isDB = bool;
        this.fileChecker = new MyFileChecker(context);
    }

    @Override // android.os.AsyncTask
    protected void onPreExecute() {
        super.onPreExecute();
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onStart();
        }
        long checkHashFile = this.fileChecker.checkHashFile(this.pathToFile);
        if (checkHashFile > -1) {
            Log.d("myLogs", "_____------_____Догружаю битый файл ");
            this.isBrokenFile = true;
            this.currentFileSize = checkHashFile;
        }
        Log.d("myLogs", "------ файла битый? " + checkHashFile + " качаем с байта " + this.currentFileSize);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public Integer doInBackground(String... strArr) {
        if (Build.VERSION.SDK_INT >= 21) {
            return okHttp(strArr[0]);
        }
        return Integer.valueOf(newZapros(strArr));
    }

    /* JADX WARN: Removed duplicated region for block: B:56:0x018f A[Catch: IOException -> 0x0193, TryCatch #1 {IOException -> 0x0193, blocks: (B:3:0x0024, B:5:0x003a, B:6:0x0043, B:8:0x004b, B:11:0x0054, B:40:0x00c4, B:42:0x00e1, B:30:0x0114, B:32:0x0131, B:54:0x0172, B:56:0x018f, B:57:0x0192, B:47:0x014f, B:49:0x016c), top: B:2:0x0024 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private java.lang.Integer okHttp(java.lang.String r20) {
        /*
            Method dump skipped, instructions count: 419
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.download.DownloadInetFile.okHttp(java.lang.String):java.lang.Integer");
    }

    private boolean isFileSizeNormally(long j, long j2) {
        if ((!this.isDB.booleanValue()) & (j > 0)) {
            File file = new File(this.pathToFile);
            if (file.length() < j - PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) {
                this.fileChecker.saveHashBrokenFile(this.pathToFile, file.length());
                Log.d("myLogs", "ЗАГРУЗКА БЫЛА ПРЕРВАНА Размер " + file.length() + " вместо " + j);
                return false;
            }
            if (this.isBrokenFile.booleanValue()) {
                this.fileChecker.deleteDatafromPref_FileRecovered(this.pathToFile);
                Log.d("myLogs", "Битый Файл Догружен " + file.length() + " вместо " + j);
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public void onProgressUpdate(Long... lArr) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onProgress(lArr);
        }
    }

    public void setDownloadListner(DownloadSteps downloadSteps) {
        this.complete_runAction = downloadSteps;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // android.os.AsyncTask
    public void onPostExecute(Integer num) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onDowloadComplite(num);
        }
    }

    @Override // android.os.AsyncTask
    protected void onCancelled() {
        super.onCancelled();
        Log.d("myLogs", " ОТМЕНА ЗАДАЧИ Загрузки файла  " + this.pathToFile);
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onCancelled();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:104:0x03cc  */
    /* JADX WARN: Removed duplicated region for block: B:107:0x03da A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:111:0x03a4 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:119:0x0401 A[Catch: IOException -> 0x03fd, TryCatch #11 {IOException -> 0x03fd, blocks: (B:135:0x03f6, B:119:0x0401, B:121:0x0409, B:123:0x040e), top: B:134:0x03f6 }] */
    /* JADX WARN: Removed duplicated region for block: B:121:0x0409 A[Catch: IOException -> 0x03fd, TryCatch #11 {IOException -> 0x03fd, blocks: (B:135:0x03f6, B:119:0x0401, B:121:0x0409, B:123:0x040e), top: B:134:0x03f6 }] */
    /* JADX WARN: Removed duplicated region for block: B:123:0x040e A[Catch: IOException -> 0x03fd, TRY_LEAVE, TryCatch #11 {IOException -> 0x03fd, blocks: (B:135:0x03f6, B:119:0x0401, B:121:0x0409, B:123:0x040e), top: B:134:0x03f6 }] */
    /* JADX WARN: Removed duplicated region for block: B:12:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x041e  */
    /* JADX WARN: Removed duplicated region for block: B:133:0x042c A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:134:0x03f6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:140:0x035d A[Catch: IOException -> 0x0359, TryCatch #43 {IOException -> 0x0359, blocks: (B:156:0x0352, B:140:0x035d, B:142:0x0365, B:144:0x036a), top: B:155:0x0352 }] */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0365 A[Catch: IOException -> 0x0359, TryCatch #43 {IOException -> 0x0359, blocks: (B:156:0x0352, B:140:0x035d, B:142:0x0365, B:144:0x036a), top: B:155:0x0352 }] */
    /* JADX WARN: Removed duplicated region for block: B:144:0x036a A[Catch: IOException -> 0x0359, TRY_LEAVE, TryCatch #43 {IOException -> 0x0359, blocks: (B:156:0x0352, B:140:0x035d, B:142:0x0365, B:144:0x036a), top: B:155:0x0352 }] */
    /* JADX WARN: Removed duplicated region for block: B:151:0x037a  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0388 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:155:0x0352 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00f2  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x0448 A[Catch: IOException -> 0x0444, TryCatch #36 {IOException -> 0x0444, blocks: (B:181:0x043d, B:163:0x0448, B:165:0x0450, B:167:0x0455), top: B:180:0x043d }] */
    /* JADX WARN: Removed duplicated region for block: B:165:0x0450 A[Catch: IOException -> 0x0444, TryCatch #36 {IOException -> 0x0444, blocks: (B:181:0x043d, B:163:0x0448, B:165:0x0450, B:167:0x0455), top: B:180:0x043d }] */
    /* JADX WARN: Removed duplicated region for block: B:167:0x0455 A[Catch: IOException -> 0x0444, TRY_LEAVE, TryCatch #36 {IOException -> 0x0444, blocks: (B:181:0x043d, B:163:0x0448, B:165:0x0450, B:167:0x0455), top: B:180:0x043d }] */
    /* JADX WARN: Removed duplicated region for block: B:174:0x0465  */
    /* JADX WARN: Removed duplicated region for block: B:177:0x0473 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:178:0x0476  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x043d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x00fa  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0100 A[Catch: MalformedURLException -> 0x02fc, ProtocolException -> 0x0302, all -> 0x0309, Exception -> 0x0315, TRY_LEAVE, TryCatch #59 {MalformedURLException -> 0x02fc, ProtocolException -> 0x0302, blocks: (B:10:0x00b1, B:16:0x00f5, B:19:0x00fd, B:21:0x0100), top: B:9:0x00b1 }] */
    /* JADX WARN: Removed duplicated region for block: B:264:0x02b4  */
    /* JADX WARN: Removed duplicated region for block: B:265:0x00fc  */
    /* JADX WARN: Removed duplicated region for block: B:266:0x00f4  */
    /* JADX WARN: Removed duplicated region for block: B:267:0x00ed  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x02ce A[Catch: IOException -> 0x02ca, TryCatch #33 {IOException -> 0x02ca, blocks: (B:86:0x02c3, B:67:0x02ce, B:69:0x02d6, B:71:0x02db), top: B:85:0x02c3 }] */
    /* JADX WARN: Removed duplicated region for block: B:69:0x02d6 A[Catch: IOException -> 0x02ca, TryCatch #33 {IOException -> 0x02ca, blocks: (B:86:0x02c3, B:67:0x02ce, B:69:0x02d6, B:71:0x02db), top: B:85:0x02c3 }] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x02db A[Catch: IOException -> 0x02ca, TRY_LEAVE, TryCatch #33 {IOException -> 0x02ca, blocks: (B:86:0x02c3, B:67:0x02ce, B:69:0x02d6, B:71:0x02db), top: B:85:0x02c3 }] */
    /* JADX WARN: Removed duplicated region for block: B:78:0x02eb  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x02f9 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x02c3 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:93:0x03af A[Catch: IOException -> 0x03ab, TryCatch #30 {IOException -> 0x03ab, blocks: (B:112:0x03a4, B:93:0x03af, B:95:0x03b7, B:97:0x03bc), top: B:111:0x03a4 }] */
    /* JADX WARN: Removed duplicated region for block: B:95:0x03b7 A[Catch: IOException -> 0x03ab, TryCatch #30 {IOException -> 0x03ab, blocks: (B:112:0x03a4, B:93:0x03af, B:95:0x03b7, B:97:0x03bc), top: B:111:0x03a4 }] */
    /* JADX WARN: Removed duplicated region for block: B:97:0x03bc A[Catch: IOException -> 0x03ab, TRY_LEAVE, TryCatch #30 {IOException -> 0x03ab, blocks: (B:112:0x03a4, B:93:0x03af, B:95:0x03b7, B:97:0x03bc), top: B:111:0x03a4 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private int newZapros(java.lang.String[] r22) {
        /*
            Method dump skipped, instructions count: 1148
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ing.galgaev.quran.download.DownloadInetFile.newZapros(java.lang.String[]):int");
    }

    private void unZip(String str) {
        Log.d("myLogs", "ZipOpen");
        try {
            ZipFile zipFile = new ZipFile(str);
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            Log.d("myLogs", "ZipStart");
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                Log.d("myLogs", "while");
                String parent = new File(str).getParent();
                Log.d("myLogs", "fileOUT " + parent + PNG_Paper_Service.IN_DIR + nextEntry.getName());
                StringBuilder sb = new StringBuilder();
                sb.append(parent);
                sb.append(PNG_Paper_Service.IN_DIR);
                sb.append(nextEntry.getName());
                FileOutputStream fileOutputStream = new FileOutputStream(sb.toString());
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = zipInputStream.read(bArr, 0, 1024);
                    if (read >= 0) {
                        bufferedOutputStream.write(bArr, 0, read);
                    }
                }
                zipInputStream.closeEntry();
                bufferedOutputStream.close();
                fileOutputStream.close();
            }
            zipInputStream.close();
            zipFile.close();
            new File(str).delete();
            if (this.isComeFromActivity.booleanValue()) {
                return;
            }
            ((Quran_Audio_Service) this.ctx).playNOW();
        } catch (Exception e) {
            Log.d("Decompress", "unzip " + e.getMessage());
        }
    }
}
