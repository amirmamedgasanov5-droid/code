package ing.galgaev.quran.iodata;

import android.content.Context;
import android.widget.Toast;
import ing.galgaev.quran.bookmarks.DB_GBookmarks;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.UtilsTime;
import ing.galgaev.quran.common.VaiFolder;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.util.ArrayList;

/* loaded from: classes.dex */
public class XmlOldBooksIn {
    Context ctx;
    StringBuilder sb = new StringBuilder();
    ArrayList<String> mCats = new ArrayList<>();
    String atrib = "content";

    private void parseData() throws Exception {
    }

    public XmlOldBooksIn(Context context) {
        this.ctx = context;
        dataIn();
    }

    public void dataIn() {
        try {
            parseData();
        } catch (Exception e) {
            Toast.makeText(this.ctx, "Exception: " + e.getMessage(), 1).show();
        }
        for (int i = 0; i < this.mCats.size(); i++) {
            Log.d(DB_GBookmarks.LOG_TAG, UtilsTime.PROBEL + this.mCats.get(i));
        }
    }

    private void addHadith(String str) {
        this.sb.append(System.getProperty("line.separator"));
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(this.ctx.getAssets().open("hadith/" + str)));
            try {
                this.sb.append("<item>");
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine != null) {
                        this.sb.append(readLine);
                        this.sb.append(System.getProperty("line.separator"));
                    } else {
                        this.sb.append("</item>");
                        this.sb.append(System.getProperty("line.separator"));
                        return;
                    }
                }
            } finally {
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public void writeToFile() {
        this.sb.append("</string-array>");
        this.sb.append(System.getProperty("line.separator"));
        this.sb.append(System.getProperty("line.separator"));
        String sb = this.sb.toString();
        File file = new File(VaiFolder.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "hadis.txt");
        try {
            file2.createNewFile();
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            OutputStreamWriter outputStreamWriter = new OutputStreamWriter(fileOutputStream);
            outputStreamWriter.append((CharSequence) sb);
            outputStreamWriter.close();
            fileOutputStream.flush();
            fileOutputStream.close();
        } catch (IOException e) {
            Log.e("Exception", "File write failed: " + e.toString());
        }
    }
}
