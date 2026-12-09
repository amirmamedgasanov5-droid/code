package app.sakina.reader.storage;

import android.content.Context;
import android.database.sqlite.SQLiteCantOpenDatabaseException;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.contracts.UnzipSteps;
import app.sakina.reader.services.PageImageService;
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

public class DbFileHelper {
    public static final String DBs_ZIP = "dosh.to1";
    private final Context ctx;
    UnzipSteps unPackListner;

    public DbFileHelper(Context context) {
        this.ctx = context;
    }

    public void setUnZipListner(UnzipSteps unzipSteps) {
        this.unPackListner = unzipSteps;
    }

    private boolean doesDatabaseExist(String str) {
        File databasePath = this.ctx.getDatabasePath(str);
        AppLog.d(BookmarksDb.LOG_TAG, "адрес базы " + databasePath.toString());
        return databasePath.exists();
    }

    public boolean checkDataBase(String str) {
        SQLiteDatabase sQLiteDatabase = null;
        try {
            sQLiteDatabase = SQLiteDatabase.openDatabase(str, null, 1);
        } catch (SQLiteException unused) {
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
        String str3 = str2 + str;
        InputStream open;
        try {
            open = this.ctx.getAssets().open(str);
        } catch (IOException e) {
            new File(str3).getParentFile().mkdirs();
            SQLiteDatabase.openOrCreateDatabase(str3, (SQLiteDatabase.CursorFactory) null).close();
            return;
        }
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
        AppLog.d(BookmarksDb.LOG_TAG, "ZipOpen");
        try {
            ZipFile zipFile = new ZipFile(str);
            if (this.unPackListner != null) {
                this.unPackListner.onStartUnzip(zipFile.size());
            }
            ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(str));
            new BufferedInputStream(zipInputStream);
            AppLog.d(BookmarksDb.LOG_TAG, "ZipStart");
            int i = 0;
            while (true) {
                ZipEntry nextEntry = zipInputStream.getNextEntry();
                if (nextEntry == null) {
                    break;
                }
                AppLog.d(BookmarksDb.LOG_TAG, "while");
                i++;
                if (this.unPackListner != null) {
                    this.unPackListner.onProgressUnzip(Integer.valueOf(i));
                }
                String parent = new File(str).getParent();
                AppLog.d(BookmarksDb.LOG_TAG, "fileOUT " + parent + PageImageService.IN_DIR + nextEntry.getName());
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
            if (this.unPackListner != null) {
                this.unPackListner.onUnzipComplite();
            }
            new File(str).delete();
        } catch (Exception e) {
            AppLog.d("Decompress", "unzip " + e.getMessage());
        }
    }
}
