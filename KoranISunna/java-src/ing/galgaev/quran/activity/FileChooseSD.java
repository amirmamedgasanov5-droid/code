package ing.galgaev.quran.activity;

import android.os.Bundle;
import android.os.Environment;
import androidx.fragment.app.FragmentActivity;
import java.io.File;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Iterator;

/* loaded from: classes.dex */
public class FileChooseSD extends FragmentActivity {
    int nomerAyaInt;
    int nomerSuriInt;

    @Override // androidx.fragment.app.FragmentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        getExternalSdCardPath();
    }

    public static String getExternalSdCardPath() {
        String str;
        File file;
        Iterator it = Arrays.asList("external_sd", "ext_sd", "external", "extSdCard").iterator();
        loop0: while (true) {
            str = null;
            while (it.hasNext()) {
                File file2 = new File("/mnt/", (String) it.next());
                if (file2.isDirectory() && file2.canWrite()) {
                    str = file2.getAbsolutePath();
                    File file3 = new File(str, "test_" + new SimpleDateFormat("ddMMyyyy_HHmmss").format(new Date()));
                    if (file3.mkdirs()) {
                        file3.delete();
                    }
                }
            }
        }
        if (str != null) {
            file = new File(str);
        } else {
            file = new File(Environment.getExternalStorageDirectory().getAbsolutePath());
        }
        return file.getAbsolutePath();
    }

    void deleteRecursive(File file) {
        if (file.isDirectory()) {
            for (File file2 : file.listFiles()) {
                deleteRecursive(file2);
            }
        }
        file.delete();
    }
}
