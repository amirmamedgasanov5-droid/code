package app.sakina.reader.transfer;

import android.content.Context;
import app.sakina.reader.bookmarks.BookmarksDb;
import app.sakina.reader.core.AppLog;
import app.sakina.reader.core.UtilsTime;
import app.sakina.reader.core.AppFolders;
import app.sakina.reader.dialogs.DialogMushaf;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.HashMap;

public class WordsInCSV {
    static final String ARRAY = "array";
    private static final String KEY_AYA = "ayats";
    private static final String KEY_NUMBER = "number";
    private static final String KEY_SURA = "suras";
    private static final String KEY_TEXT = "ru_words";
    private static final String KEY_WORDS = "words";
    static final String PACKAGE = "app.sakina.reader";
    static final String RES_WORDS = DialogMushaf.Mushaf.QW_WORDS.key;
    public static final String UNDERSCORE = "_";
    Context ctx;

    public WordsInCSV(Context context) {
        this.ctx = context;
        context.getResources();
        new HashMap();
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(context.getAssets().open("quran_words_ru.csv")));
            Object obj = null;
            while (true) {
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    break;
                }
                int indexOf = readLine.indexOf(",");
                String substring = readLine.substring(indexOf + 1);
                String substring2 = readLine.substring(0, indexOf);
                String[] split = substring2.split(":");
                String str = split[0];
                String str2 = split[1];
                String str3 = split[2];
                if (!str2.equals(obj)) {
                    sb.append("</string-array>");
                    sb.append(System.getProperty("line.separator"));
                    sb.append(System.getProperty("line.separator"));
                    sb.append("<string-array name=\"ru_words_" + str + "_" + str2 + "\">");
                    sb.append(System.getProperty("line.separator"));
                    obj = str2;
                }
                sb.append("<item>" + substring + "</item>");
                sb.append(System.getProperty("line.separator"));
                AppLog.d(BookmarksDb.LOG_TAG, substring2 + UtilsTime.PROBEL + substring);
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
        AppLog.d(BookmarksDb.LOG_TAG, " Запись ");
        writeToFile(sb.toString());
    }

    public String loadJSONFromAsset() {
        try {
            InputStream open = this.ctx.getAssets().open("ru_words.json");
            byte[] bArr = new byte[open.available()];
            open.read(bArr);
            open.close();
            return new String(bArr, "UTF-8");
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    public void writeToFile(String str) {
        File file = new File(AppFolders.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "ru_words.txt");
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
