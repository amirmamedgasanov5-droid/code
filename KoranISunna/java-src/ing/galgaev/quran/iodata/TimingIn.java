package ing.galgaev.quran.iodata;

import android.content.Context;
import android.os.Build;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.OutputStreamWriter;

/* loaded from: classes.dex */
public class TimingIn {
    static final String D0 = "0";
    static final String D00 = "00";
    static final String IN_DIR = "/";
    static final String TXT = ".txt";
    Context ctx;
    StringBuilder sb = new StringBuilder();

    public TimingIn(Context context) {
        this.ctx = context;
        if (Build.VERSION.SDK_INT >= 19) {
            convertTxtToRes();
        }
    }

    private void convertTxtToRes() {
        String str = VaiFolder.getPath_vaiQuran(this.ctx) + "Ahmed_Al_Haddad_timings/";
        for (int i = 1; i < 115; i++) {
            String str2 = str + adr(i) + TXT;
            Log.d(Log.MY_LOGS, str2);
            try {
                BufferedReader bufferedReader = new BufferedReader(new FileReader(str2));
                try {
                    StringBuilder sb = this.sb;
                    sb.append("<integer-array name=\"ahmed_al_haddad");
                    sb.append(i);
                    sb.append("\">");
                    this.sb.append(System.getProperty("line.separator"));
                    while (true) {
                        String readLine = bufferedReader.readLine();
                        if (readLine == null) {
                            break;
                        }
                        this.sb.append("<item>");
                        this.sb.append(readLine);
                        this.sb.append("</item>");
                        this.sb.append(System.getProperty("line.separator"));
                    }
                    bufferedReader.close();
                    this.sb.append("</integer-array>");
                    this.sb.append(System.getProperty("line.separator"));
                    this.sb.append(System.getProperty("line.separator"));
                } finally {
                }
            } catch (IOException e) {
                e.printStackTrace();
                Log.d(Log.MY_LOGS, " нет файла " + str2);
            }
        }
        writeToFile(this.ctx, this.sb.toString());
    }

    public static void writeToFile(Context context, String str) {
        File file = new File(VaiFolder.getPath_vaiQuran(context));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "newResData.txt");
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

    private String adr(int i) {
        String valueOf;
        if ((i <= 99) && (i > 9)) {
            valueOf = "0" + i;
        } else if (i <= 9) {
            valueOf = "00" + i;
        } else {
            valueOf = i > 99 ? String.valueOf(i) : null;
        }
        return "/" + valueOf;
    }
}
