package ing.galgaev.quran.iodata;

import android.content.Context;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStreamWriter;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class WordsInJSON {
    private static final String KEY_AYA = "ayats";
    private static final String KEY_CHTEC = "ru";
    private static final String KEY_NUMBER = "number";
    private static final String KEY_SURA = "suras";
    private static final String KEY_WORDS = "words";
    Context ctx;

    public WordsInJSON(Context context) {
        this.ctx = context;
        start();
    }

    private void start() {
        StringBuilder sb = new StringBuilder();
        try {
            JSONArray jSONArray = new JSONObject(loadJSONFromAsset()).getJSONArray(KEY_SURA);
            Log.d(DB_GBookmarks.LOG_TAG, "Длина массива Суры " + jSONArray.length());
            for (int i = 0; i < jSONArray.length(); i++) {
                JSONArray jSONArray2 = jSONArray.getJSONObject(i).getJSONArray(KEY_AYA);
                int i2 = 0;
                while (i2 < jSONArray2.length()) {
                    StringBuilder sb2 = new StringBuilder();
                    sb2.append("<string-array name=\"ru_words_");
                    sb2.append(i + 1);
                    sb2.append("_");
                    int i3 = i2 + 1;
                    sb2.append(i3);
                    sb2.append("\">");
                    sb.append(sb2.toString());
                    sb.append(System.getProperty("line.separator"));
                    JSONArray jSONArray3 = jSONArray2.getJSONObject(i2).getJSONArray(KEY_WORDS);
                    Log.d(DB_GBookmarks.LOG_TAG, "Длина массива Слова " + jSONArray3.length());
                    for (int i4 = 0; i4 < jSONArray3.length(); i4++) {
                        sb.append("<item>" + jSONArray3.getString(i4) + "</item>");
                        sb.append(System.getProperty("line.separator"));
                    }
                    sb.append("</string-array>");
                    sb.append(System.getProperty("line.separator"));
                    sb.append(System.getProperty("line.separator"));
                    i2 = i3;
                }
            }
        } catch (JSONException e) {
            e.printStackTrace();
        }
        writeToFile(sb.toString());
    }

    public String loadJSONFromAsset() {
        try {
            InputStream open = this.ctx.getAssets().open("ru.json");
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
        File file = new File(VaiFolder.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "ru.txt");
        try {
            file2.createNewFile();
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(fileOutputStream);
            outputStreamWriter.append((CharSequence) str);
            outputStreamWriter.close();
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            Log.e("Exception", "File write failed: " + e.toString());
        }
    }
}
