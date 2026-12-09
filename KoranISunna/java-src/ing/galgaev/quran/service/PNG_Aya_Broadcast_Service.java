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
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.net.HttpURLConnection;
import java.net.MalformedURLException;
import java.net.ProtocolException;
import java.net.URL;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* loaded from: classes.dex */
public class PNG_Aya_Broadcast_Service extends Service {
    int startId;
    String vaiFolder;
    String INET_URL_PNG = "http://www.everyayah.com/data/quranpngs/000_images.zip";
    final String LOG_TAG = DB_GBookmarks.LOG_TAG;
    public final String BROADCAST_ACTION = "ing.galgaev.quran.service.pngService_Broadcast";

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        Log.d(DB_GBookmarks.LOG_TAG, "onCreate");
    }

    @Override // android.app.Service
    public int onStartCommand(Intent intent, int i, int i2) {
        Log.d(DB_GBookmarks.LOG_TAG, "onStartCommand");
        this.startId = i2;
        this.vaiFolder = VaiFolder.getPath_vaiQuran(this);
        if (this.vaiFolder != null) {
            downloadPNG();
        } else {
            stop();
        }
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
        } else {
            new Thread(new Runnable() { // from class: ing.galgaev.quran.service.PNG_Aya_Broadcast_Service.1
                @Override // java.lang.Runnable
                public void run() {
                    PNG_Aya_Broadcast_Service.this.zagruzkaFaila();
                }
            }).start();
            Toast.makeText(this, "Загрузка", 1).show();
        }
    }

    void zagruzkaFaila() {
        try {
            URL url = new URL(this.INET_URL_PNG);
            HttpURLConnection httpURLConnection = (HttpURLConnection) url.openConnection();
            httpURLConnection.setRequestMethod("GET");
            httpURLConnection.connect();
            int responseCode = httpURLConnection.getResponseCode();
            Log.d(DB_GBookmarks.LOG_TAG, "doInBack КодОтвета ДО " + responseCode);
            if (responseCode == 200) {
                int contentLength = httpURLConnection.getContentLength();
                Intent intent = new Intent("ing.galgaev.quran.service.pngService_Broadcast");
                intent.putExtra("task", 1);
                intent.putExtra("status", 333);
                sendBroadcast(intent);
                BufferedInputStream bufferedInputStream = new BufferedInputStream(url.openStream());
                FileOutputStream fileOutputStream = new FileOutputStream(this.vaiFolder + "/pngArch.zip");
                byte[] bArr = new byte[1024];
                long j = 0;
                while (true) {
                    int read = bufferedInputStream.read(bArr);
                    if (read == -1) {
                        break;
                    }
                    long j2 = j + read;
                    intent.putExtra("status", 444);
                    intent.putExtra("result", (int) ((100 * j2) / contentLength));
                    sendBroadcast(intent);
                    fileOutputStream.write(bArr, 0, read);
                    j = j2;
                }
                httpURLConnection.getResponseCode();
                intent.putExtra("status", 555);
                sendBroadcast(intent);
                fileOutputStream.flush();
                fileOutputStream.close();
                bufferedInputStream.close();
            }
        } catch (MalformedURLException e) {
            Log.e("MalformedURLException -", e.getMessage());
        } catch (ProtocolException e2) {
            Log.e("ProtocolException -  ", e2.getMessage());
        } catch (Exception e3) {
            Log.e("Ошибка:Exception -", e3.getMessage());
        }
        unZipPNG(this.vaiFolder + "/pngArch.zip", this.vaiFolder + "png");
        stop();
    }

    void stop() {
        Log.d(DB_GBookmarks.LOG_TAG, "MyRun#" + this.startId + " end, stopSelfResult(" + this.startId + ") = " + stopSelfResult(this.startId));
    }

    private void unZipPNG(String str, String str2) {
        Intent intent = new Intent("ing.galgaev.quran.service.pngService_Broadcast");
        intent.putExtra("task", 2);
        Log.d(DB_GBookmarks.LOG_TAG, "ZipOpen");
        File file = new File(str2);
        Log.d(DB_GBookmarks.LOG_TAG, "zipFolder " + file);
        if (!file.exists()) {
            file.mkdirs();
        }
        try {
            ZipFile zipFile = new ZipFile(str);
            intent.putExtra("status", 333);
            intent.putExtra("zipSize", zipFile.size());
            sendBroadcast(intent);
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            new BufferedInputStream(zipInputStream);
            Log.d(DB_GBookmarks.LOG_TAG, "ZipStart");
            int i = 0;
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry != null) {
                    Log.d(DB_GBookmarks.LOG_TAG, "while");
                    i++;
                    intent.putExtra("status", 444);
                    intent.putExtra("result", i);
                    sendBroadcast(intent);
                    File file2 = new File(str2 + PNG_Paper_Service.IN_DIR, nextEntry.getName());
                    if (!nextEntry.isDirectory()) {
                        file2 = file2.getParentFile();
                    }
                    if (!file2.isDirectory() && !file2.mkdirs()) {
                        throw new FileNotFoundException("Failed to ensure directory: " + file2.getAbsolutePath());
                    }
                    if (nextEntry.isDirectory()) {
                        Log.d(DB_GBookmarks.LOG_TAG, nextEntry.getName());
                    } else {
                        FileOutputStream fileOutputStream = new FileOutputStream(str2 + PNG_Paper_Service.IN_DIR + nextEntry.getName());
                        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(fileOutputStream);
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int read = zipInputStream.read(bArr, 0, 1024);
                            if (read < 0) {
                                break;
                            } else {
                                bufferedOutputStream.write(bArr, 0, read);
                            }
                        }
                        zipInputStream.closeEntry();
                        bufferedOutputStream.close();
                        fileOutputStream.close();
                    }
                } else {
                    zipInputStream.close();
                    zipFile.close();
                    new File(str).delete();
                    break;
                }
            }
        } catch (Exception e) {
            Log.d("Decompress", "unzip " + e.getMessage());
        }
        intent.putExtra("status", 555);
        sendBroadcast(intent);
    }

    private boolean estInternet() {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getApplicationContext().getSystemService("connectivity")).getActiveNetworkInfo();
        return activeNetworkInfo != null && activeNetworkInfo.isConnected();
    }
}
