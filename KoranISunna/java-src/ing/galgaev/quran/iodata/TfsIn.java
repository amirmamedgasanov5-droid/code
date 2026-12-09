package ing.galgaev.quran.iodata;

import android.content.Context;
import ing.galgaev.quran.R;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.common.VaiFolder;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.IOException;
import java.io.OutputStreamWriter;

/* loaded from: classes.dex */
public class TfsIn {
    static final String D0 = "0";
    static final String D00 = "00";
    static final String HTML = ".html";
    static final String IN_DIR = "/";
    Context ctx;
    StringBuilder sb = new StringBuilder();

    public TfsIn(Context context) {
        this.ctx = context;
    }

    private void addTafsir() {
        String str = VaiFolder.getPath_vaiQuran(this.ctx) + "kasir";
        int[] intArray = this.ctx.getResources().getIntArray(R.array.kol_ayatov);
        for (int i = 1; i < 115; i++) {
            StringBuilder sb = this.sb;
            sb.append("<string-array name=\"tafkasir_ru");
            sb.append(i);
            sb.append("\">");
            this.sb.append(System.getProperty("line.separator"));
            int i2 = intArray[i - 1];
            for (int i3 = 1; i3 <= i2; i3++) {
                String str2 = str + adr(i) + adr(i3) + HTML;
                Log.d(Log.MY_LOGS, str2);
                try {
                    BufferedReader bufferedReader = new BufferedReader(new FileReader(str2));
                    try {
                        this.sb.append("<item><![CDATA[&nbsp;&nbsp;&nbsp;&nbsp;");
                        while (true) {
                            String readLine = bufferedReader.readLine();
                            if (readLine == null) {
                                break;
                            } else {
                                this.sb.append(readLine);
                            }
                        }
                        this.sb.append("]]></item>");
                        this.sb.append(System.getProperty("line.separator"));
                        bufferedReader.close();
                    } catch (Throwable th) {
                        try {
                            throw th;
                        } catch (Throwable th2) {
                            try {
                                bufferedReader.close();
                            } catch (Throwable unused) {
                            }
                            throw th2;
                        }
                    }
                } catch (IOException e) {
                    e.printStackTrace();
                }
            }
            this.sb.append("</string-array>");
            this.sb.append(System.getProperty("line.separator"));
            this.sb.append(System.getProperty("line.separator"));
        }
        writeToFile(this.sb.toString());
    }

    public void writeToFile(String str) {
        File file = new File(VaiFolder.getPath_vaiQuran(this.ctx));
        if (!file.exists()) {
            file.mkdirs();
        }
        File file2 = new File(file, "tafsirRes.txt");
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
