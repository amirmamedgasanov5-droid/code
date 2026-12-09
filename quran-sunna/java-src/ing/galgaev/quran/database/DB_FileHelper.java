package ing.galgaev.quran.database;

import android.content.Context;
import android.database.sqlite.SQLiteCantOpenDatabaseException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.intrface.UnzipSteps;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipInputStream;

/* loaded from: classes.dex */
public class DB_FileHelper {
    public static final String DBs_ZIP = "dosh.to1";
    private final Context ctx;
    UnzipSteps unPackListner;

    public DB_FileHelper(Context context) {
        this.ctx = context;
    }

    public void setUnZipListner(UnzipSteps unzipSteps) {
        this.unPackListner = unzipSteps;
    }

    private boolean doesDatabaseExist(String str) {
        File databasePath = this.ctx.getDatabasePath(str);
        Log.d(DB_GBookmarks.LOG_TAG, "адрес базы " + databasePath.toString());
        return databasePath.exists();
    }

    public boolean checkDataBase(String str) {
        SQLiteDatabase sQLiteDatabase = null;
        try {
            sQLiteDatabase = SQLiteDatabase.openDatabase(str, null, 1);
        } catch (SQLiteCantOpenDatabaseException | SQLiteException unused) {
        }
        if (sQLiteDatabase != null) {
            sQLiteDatabase.close();
        }
        return sQLiteDatabase != null;
    }

    public void copyDataBase(String str, String str2, UnzipSteps unzipSteps) throws IOException {
        copyDataBase(str, str2, false, unzipSteps);
    }

    public void copyDataBase(String str, String str2, Boolean bool, UnzipSteps unzipSteps) throws IOException {
        this.unPackListner = unzipSteps;
        InputStream open = this.ctx.getAssets().open(str);
        String str3 = str2 + str;
        FileOutputStream fileOutputStream = new FileOutputStream(str3);
        byte[] bArr = new byte[1024];
        while (true) {
            int read = open.read(bArr);
            if (read <= 0) {
                break;
            } else {
                fileOutputStream.write(bArr, 0, read);
            }
        }
        fileOutputStream.flush();
        fileOutputStream.close();
        open.close();
        if (bool.booleanValue()) {
            unZip(str3);
        }
    }

    private void unZip(String str) {
        Log.d(DB_GBookmarks.LOG_TAG, "ZipOpen");
        try {
            ZipFile zipFile = new ZipFile(str);
            if (this.unPackListner != null) {
                this.unPackListner.onStartUnzip(zipFile.size());
            }
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            new BufferedInputStream(zipInputStream);
            Log.d(DB_GBookmarks.LOG_TAG, "ZipStart");
            int i = 0;
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                Log.d(DB_GBookmarks.LOG_TAG, "while");
                i++;
                if (this.unPackListner != null) {
                    this.unPackListner.onProgressUnzip(Integer.valueOf(i));
                }
                String parent = new File(str).getParent();
                Log.d(DB_GBookmarks.LOG_TAG, "fileOUT " + parent + PNG_Paper_Service.IN_DIR + nextEntry.getName());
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
            if (this.unPackListner != null) {
                this.unPackListner.onUnzipComplite();
            }
            new File(str).delete();
        } catch (Exception e) {
            Log.d("Decompress", "unzip " + e.getMessage());
        }
    }
}
