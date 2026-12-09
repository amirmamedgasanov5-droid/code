package ing.galgaev.quran.iodata;

import android.content.Context;
import android.content.res.Resources;
import android.text.Html;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;

/* loaded from: classes.dex */
public class TranslOut {
    static final String D0 = "0";
    static final String D00 = "00";
    static final String IN_DIR = "/";
    private static final String OUT_FILE_NAME = "translate.txt";
    private static final String RESOURSE_NAME = "tafsir_rus";
    static final String TXT = ".txt";
    Context ctx;
    final String PACKAGE = "ing.galgaev.quran";
    final String ARRAY = "array";

    public TranslOut(Context context) {
        this.ctx = context;
        exportingTimings();
    }

    public void exportingData() {
        Resources resources = this.ctx.getResources();
        int[] intArray = resources.getIntArray(R.array.kol_ayatov);
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < 114) {
            int i2 = intArray[i];
            StringBuilder sb2 = new StringBuilder();
            sb2.append(RESOURSE_NAME);
            i++;
            sb2.append(i);
            String[] stringArray = resources.getStringArray(resources.getIdentifier(sb2.toString(), "array", "ing.galgaev.quran"));
            String[] stringArray2 = resources.getStringArray(resources.getIdentifier("ru_kuliev_new" + i, "array", "ing.galgaev.quran"));
            int i3 = 0;
            while (i3 < i2) {
                String str = stringArray[i3];
                String str2 = stringArray2[i3];
                sb.append(String.valueOf(i));
                sb.append("|");
                i3++;
                sb.append(String.valueOf(i3));
                if (str.length() > 5) {
                    sb.append(Html.fromHtml(str2).toString().toUpperCase());
                    sb.append(" | ");
                    sb.append(System.getProperty("line.separator"));
                    sb.append((CharSequence) Html.fromHtml(str));
                } else {
                    sb.append(" - - 00 - -");
                }
                sb.append(System.getProperty("line.separator"));
                sb.append(System.getProperty("line.separator"));
            }
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
            sb.append(System.getProperty("line.separator"));
        }
        writeToFile(sb.toString(), OUT_FILE_NAME);
    }

    public void exportingTimings() {
        Resources resources = this.ctx.getResources();
        int[] intArray = resources.getIntArray(R.array.kol_ayatov);
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < 114) {
            int i2 = intArray[i];
            StringBuilder sb2 = new StringBuilder();
            sb2.append("kulime");
            i++;
            sb2.append(i);
            int[] intArray2 = resources.getIntArray(resources.getIdentifier(sb2.toString(), "array", "ing.galgaev.quran"));
            for (int i3 = 0; i3 <= i2; i3++) {
                sb.append(String.valueOf(intArray2[i3]));
                sb.append(System.getProperty("line.separator"));
            }
            writeToFile(sb.toString(), adr(i));
            sb.delete(0, Integer.MAX_VALUE);
        }
    }

    private String adr(int i) {
        String valueOf;
        if ((i <= 99) && (i > 9)) {
            valueOf = "0" + i;
        } else if (i <= 9) {
            valueOf = "00" + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        return "/" + valueOf + TXT;
    }

    public void writeToFile(String str, String str2) {
        File file = new File(VaiFolder.getPath_vaiQuran(this.ctx) + "OUT");
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, str2);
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
