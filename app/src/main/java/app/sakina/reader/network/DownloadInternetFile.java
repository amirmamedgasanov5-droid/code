package app.sakina.reader.network;

import android.content.Context;
import android.os.AsyncTask;
import android.os.Build;
import android.support.v4.media.session.PlaybackStateCompat;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.DownloadSteps;
import app.sakina.reader.services.PageImageService;
import app.sakina.reader.services.RecitationService;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

public class DownloadInternetFile extends AsyncTask<String, Long, Integer> {
    static final String L = "myLogs";
    DownloadSteps complete_runAction;
    private Context ctx;
    long currentFileSize;
    FileIntegrityChecker fileChecker;
    Boolean isBrokenFile;
    Boolean isComeFromActivity;
    Boolean isDB;
    String pathToFile;

    public DownloadInternetFile(Context context, String str) {
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.fileChecker = new FileIntegrityChecker(context);
    }

    public DownloadInternetFile(Context context, String str, Boolean bool) {
        this.isDB = false;
        this.isBrokenFile = false;
        this.isComeFromActivity = false;
        this.pathToFile = str;
        this.ctx = context;
        this.isDB = bool;
        this.fileChecker = new FileIntegrityChecker(context);
    }

    @Override
    protected void onPreExecute() {
        super.onPreExecute();
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onStart();
        }
        long checkHashFile = this.fileChecker.checkHashFile(this.pathToFile);
        if (checkHashFile > -1) {
            AppLog.d("myLogs", "_____------_____Догружаю битый файл ");
            this.isBrokenFile = true;
            this.currentFileSize = checkHashFile;
        }
        AppLog.d("myLogs", "------ файла битый? " + checkHashFile + " качаем с байта " + this.currentFileSize);
    }

    @Override
    public Integer doInBackground(String... strArr) {
        if (Build.VERSION.SDK_INT >= 21) {
            return okHttp(strArr[0]);
        }
        return Integer.valueOf(newZapros(strArr));
    }


    private Integer okHttp(String str) {
        return Integer.valueOf(download(str));
    }

    private int newZapros(String... strArr) {
        return download(strArr[0]);
    }

    /** Скачивает файл (с докачкой битого) и возвращает HTTP-код ответа. */
    private int download(String str) {
        HttpURLConnection httpURLConnection = null;
        try {
            File file = new File(this.pathToFile);
            File parentFile = file.getParentFile();
            if (parentFile != null && !parentFile.exists()) {
                parentFile.mkdirs();
            }
            long j = this.isBrokenFile.booleanValue() ? this.currentFileSize : 0L;
            httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(20000);
            if (j > 0) {
                httpURLConnection.setRequestProperty("Range", "bytes=" + j + "-");
            }
            int responseCode = httpURLConnection.getResponseCode();
            if (responseCode != 200 && responseCode != 206) {
                return responseCode;
            }
            boolean z = responseCode == 206;
            long contentLength = httpURLConnection.getContentLength();
            long j2 = z ? j : 0L;
            if (contentLength > 0) {
                contentLength += j2;
            }
            InputStream inputStream = httpURLConnection.getInputStream();
            FileOutputStream fileOutputStream = new FileOutputStream(file, z);
            try {
                byte[] bArr = new byte[8192];
                long j3 = -1;
                while (true) {
                    int read = inputStream.read(bArr);
                    if (read == -1) {
                        break;
                    }
                    if (isCancelled()) {
                        return -1;
                    }
                    fileOutputStream.write(bArr, 0, read);
                    j2 += read;
                    if (contentLength > 0) {
                        long j4 = (j2 * 100) / contentLength;
                        if (j4 != j3) {
                            publishProgress(Long.valueOf(j4));
                            j3 = j4;
                        }
                    }
                }
                fileOutputStream.flush();
                fileOutputStream.close();
                inputStream.close();
                if (!isFileSizeNormally(contentLength, j2)) {
                    return -1;
                }
                if (this.pathToFile.endsWith(".zip")) {
                    unZip(this.pathToFile);
                }
                return responseCode;
            } finally {
                fileOutputStream.close();
                inputStream.close();
            }
        } catch (IOException e) {
            AppLog.d("myLogs", "Ошибка загрузки: " + e.getMessage());
            return -1;
        } finally {
            if (httpURLConnection != null) {
                httpURLConnection.disconnect();
            }
        }
    }

    private boolean isFileSizeNormally(long j, long j2) {
        if ((!this.isDB.booleanValue()) & (j > 0)) {
            File file = new File(this.pathToFile);
            if (file.length() < j - PlaybackStateCompat.ACTION_PLAY_FROM_MEDIA_ID) {
                this.fileChecker.saveHashBrokenFile(this.pathToFile, file.length());
                AppLog.d("myLogs", "ЗАГРУЗКА БЫЛА ПРЕРВАНА Размер " + file.length() + " вместо " + j);
                return false;
            }
            if (this.isBrokenFile.booleanValue()) {
                this.fileChecker.deleteDatafromPref_FileRecovered(this.pathToFile);
                AppLog.d("myLogs", "Битый Файл Догружен " + file.length() + " вместо " + j);
            }
        }
        return true;
    }

    @Override
    public void onProgressUpdate(Long... lArr) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onProgress(lArr);
        }
    }

    public void setDownloadListner(DownloadSteps downloadSteps) {
        this.complete_runAction = downloadSteps;
    }

    @Override
    public void onPostExecute(Integer num) {
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onDowloadComplite(num);
        }
    }

    @Override
    protected void onCancelled() {
        super.onCancelled();
        AppLog.d("myLogs", " ОТМЕНА ЗАДАЧИ Загрузки файла  " + this.pathToFile);
        DownloadSteps downloadSteps = this.complete_runAction;
        if (downloadSteps != null) {
            downloadSteps.onCancelled();
        }
    }


    private void unZip(String str) {
        AppLog.d("myLogs", "ZipOpen");
        try {
            ZipFile zipFile = new ZipFile(str);
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            AppLog.d("myLogs", "ZipStart");
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                AppLog.d("myLogs", "while");
                String parent = new File(str).getParent();
                AppLog.d("myLogs", "fileOUT " + parent + PageImageService.IN_DIR + nextEntry.getName());
                StringBuilder sb = new StringBuilder();
                sb.append(parent);
                sb.append(PageImageService.IN_DIR);
                sb.append(nextEntry.getName());
                FileOutputStream fileOutputStream = new FileOutputStream(sb.toString());
                BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                byte[] bArr = new byte[1024];
                while (true) {
                    int read = zipInputStream.read(bArr, 0, 1024);
                    if (read < 0) {
                        break;
                    }
                    bufferedOutputStream.write(bArr, 0, read);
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
            if (this.ctx instanceof RecitationService) {
                ((RecitationService) this.ctx).playNOW();
            }
        } catch (Exception e) {
            AppLog.d("Decompress", "unzip " + e.getMessage());
        }
    }
}
