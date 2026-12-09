package app.sakina.reader.transfer;

import android.content.Context;
import android.database.Cursor;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.storage.TimingsDb;
import app.sakina.reader.dialogs.DialogMushaf;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;

public class WordsPlayUrlOUT {
    static final String ARRAY = "array";
    private static final String KEY_AYA = "ayats";
    private static final String KEY_NUMBER = "number";
    private static final String KEY_SURA = "suras";
    private static final String KEY_TEXT = "ru_words";
    private static final String KEY_WORDS = "words";
    static final String MP3 = ".mp3";
    static final String PACKAGE = "app.sakina.reader";
    static final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    public static final String UNDERSCORE = "_";
    static final String URL_START = "http://audio.recitequran.com/wbw/arabic/wisam_sharieff/";
    Context ctx;
    TimingsDb dbWords;

    public WordsPlayUrlOUT(Context context) {
        this.ctx = context;
        context.getResources();
        this.dbWords = new TimingsDb(context);
        this.dbWords.checkAndOpen();
        getDoshAllArray(TimingsDb.DB_TABLE_DOSH_OAZ, TimingsDb.COLUMN_OAZ);
    }

    public Cursor getAllCursor(String str, String str2) {
        try {
            String str3 = str + " LEFT JOIN kalyama ON _id = tag_id";
        } catch (Exception unused) {
        }
        return null;
    }

    public void getDoshAllArray(String str, String str2) {
        StringBuilder sb = new StringBuilder();
        Cursor allCursor = getAllCursor(str, str2);
        AppLog.d(BookmarksDb.LOG_TAG, "-!!!- Cursor  = " + allCursor);
        if (allCursor != null && allCursor.getCount() >= 1) {
            allCursor.moveToFirst();
            AppLog.d(BookmarksDb.LOG_TAG, allCursor.getInt(0) + "_" + allCursor.getInt(1) + "_" + allCursor.getInt(2) + " время = " + allCursor.getString(3));
            do {
                sb.append(URL_START);
                sb.append(allCursor.getString(3));
                sb.append(MP3);
                sb.append(System.getProperty("line.separator"));
            } while (allCursor.moveToNext());
            allCursor.close();
        }
        writeToFile(sb.toString());
    }

    public void writeToFile(String str) {
        File file = new File(AppFolders.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "doshFN.txt");
        try {
            file2.createNewFile();
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(fileOutputStream);
            outputStreamWriter.append((CharSequence) str);
            outputStreamWriter.close();
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            AppLog.e("Exception", "File write failed: " + e.toString());
        }
    }
}
