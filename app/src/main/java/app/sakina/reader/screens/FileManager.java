package app.sakina.reader.screens;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.widget.Toast;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Iterator;

public class FileManager extends Activity {
    private static final int FILE_SELECT_CODE = 0;
    int nomerAyaInt;
    int nomerSuriInt;

    void deleteRecursive(File file) {
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                deleteRecursive(file2);
            }
        }
        file.delete();
    }

    @Override
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        sdAdressLog();
        getMyAppPath();
        finish();
    }

    private void sdAdressLog() {
        AppLog.d(BookmarksDb.LOG_TAG, "getExternalStorageDirectory " + Environment.getExternalStorageDirectory().getPath());
        AppLog.d(BookmarksDb.LOG_TAG, "getExternalStorageState() " + Environment.getExternalStorageState());
        AppLog.d(BookmarksDb.LOG_TAG, "getDataDirectory " + Environment.getDataDirectory().getPath());
        AppLog.d(BookmarksDb.LOG_TAG, "getDownloadCacheDirectory " + Environment.getDownloadCacheDirectory().getPath());
        AppLog.d(BookmarksDb.LOG_TAG, "getRootDirectory() " + Environment.getRootDirectory().getPath());
        if (Build.VERSION.SDK_INT > 19) {
            AppLog.d(BookmarksDb.LOG_TAG, "getExternalCacheDirs() " + getExternalCacheDirs());
            AppLog.d(BookmarksDb.LOG_TAG, "getObbDirs() " + getObbDirs());
            String str = "\ngetExternalFilesDirs(null):\n";
            for (File file : getExternalFilesDirs(null)) {
                str = str + file.getAbsolutePath() + "\n";
            }
            AppLog.d(BookmarksDb.LOG_TAG, "getExternalFilesDirs() " + str);
        }
        AppLog.d(BookmarksDb.LOG_TAG, "Context.getExternalCacheDirs() " + Environment.getRootDirectory().getPath());
        AppLog.d(BookmarksDb.LOG_TAG, "EXTERNAL_STORAGE " + System.getenv("EXTERNAL_STORAGE"));
        AppLog.d(BookmarksDb.LOG_TAG, "SECONDARY_STORAGE " + System.getenv("SECONDARY_STORAGE"));
        AppLog.d(BookmarksDb.LOG_TAG, "*****getExternalSdCardPath() " + getExternalSdCardPath());
    }

    private void variant_1() {
        new File(System.getenv("EXTERNAL_STORAGE"));
        new File(System.getenv("SECONDARY_STORAGE"));
    }

    public static String getExternalSdCardPath() {
        String str;
        File file;
        Iterator it = Arrays.asList("/storage/sdcard0", "/storage/sdcard1", "/storage/extsdcard", "/storage/extSdCard", "/storage/external_SD", "/storage/ext_sd", "/storage/removable/sdcard1", "/storage/sdcard0/external_sdcard", "/mnt/extsdcard", "/mnt/extSdCard", "/mnt/external", "/mnt/external_sd", "/mnt/ext_sd", "/mnt/sdcard/external_sd", "/mnt/media_rw/sdcard1", "/mnt/emmc", "/removable/microsd", "/data/sdext", "/data/sdext2", "/data/sdext3", "/data/sdext4").iterator();
        str = null;
        while (it.hasNext()) {
            File file2 = new File(Environment.getRootDirectory() + ((String) it.next()));
            AppLog.d(BookmarksDb.LOG_TAG, " Это директория - " + file2.isDirectory() + ",     Можем Записать - " + file2.canWrite() + "  =  " + file2);
            if (file2.isDirectory() && file2.canWrite()) {
                AppLog.d(BookmarksDb.LOG_TAG, "_______________ПРОЩЕЛ ");
                str = file2.getAbsolutePath();
                File testDir = new File(str, "test_" + new SimpleDateFormat("ddMMyyyy_HHmmss").format(new Date()));
                if (testDir.mkdirs()) {
                    testDir.delete();
                }
            }
        }
        if (str != null) {
            file = new File(str);
        } else {
            file = new File(Environment.getExternalStorageDirectory().getAbsolutePath());
        }
        AppLog.d(BookmarksDb.LOG_TAG, "");
        return file.getAbsolutePath();
    }

    void getMyAppPath() {
        PackageManager packageManager = getPackageManager();
        String packageName = getPackageName();
        try {
            packageName = packageManager.getPackageInfo(packageName, 0).applicationInfo.dataDir;
        } catch (PackageManager.NameNotFoundException unused) {
            AppLog.w(BookmarksDb.LOG_TAG, "Error Package name not found ");
        }
        AppLog.d(BookmarksDb.LOG_TAG, "путь папки приложения " + packageName);
    }

    private void showFileChooser() {
        Intent intent = new Intent("android.intent.action.GET_CONTENT");
        intent.setType("*/*");
        intent.addCategory("android.intent.category.OPENABLE");
        try {
            startActivityForResult(Intent.createChooser(intent, "Select a File to Upload"), 0);
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(this, "Please install a File Manager.", 0).show();
        }
    }
}
