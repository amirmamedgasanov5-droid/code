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

    @Override // android.os.AsyncTask
    public Integer doInBackground(String... strArr) {
        if (Build.VERSION.SDK_INT >= 21) {
            return okHttp(strArr[0]);
        }
        return Integer.valueOf(newZapros(strArr));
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
