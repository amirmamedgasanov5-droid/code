package ing.galgaev.quran.iodata;

import android.content.Context;
import android.os.Environment;
import android.widget.Toast;
import ing.galgaev.quran.common.Log;
import ing.galgaev.quran.service.PNG_Paper_Service;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.nio.channels.FileChannel;

/* loaded from: classes.dex */
public class DB_ImExport {
    public static String getFileNameWithoutPath(String str) {
        String substring = str.substring(str.lastIndexOf(PNG_Paper_Service.IN_DIR) + 1);
        Log.d(Log.MY_LOGS, substring);
        return substring;
    }

    public static void exportDB(Context context, String str) {
        try {
            File externalStorageDirectory = Environment.getExternalStorageDirectory();
            if (externalStorageDirectory.canWrite()) {
                String str2 = externalStorageDirectory.getPath() + "/vaiQuran/";
                File file = new File(str2);
                if (!file.exists()) {
                    file.mkdirs();
                }
                File file2 = new File(str2, getFileNameWithoutPath(str));
                File file3 = new File(str);
                if (file3.exists()) {
                    FileChannel channel = new FileInputStream(file3).getChannel();
                    FileChannel channel2 = new FileOutputStream(file2).getChannel();
                    channel2.transferFrom(channel, 0L, channel.size());
                    channel.close();
                    channel2.close();
                    Toast.makeText(context, "Резервная копия создана", 1).show();
                    return;
                }
                Toast.makeText(context, "База не создана", 1).show();
            }
        } catch (Exception e) {
            Toast.makeText(context, "Ошибка создания копии данных " + e.getMessage(), 1).show();
        }
    }

    public static void importDB(Context context, String str) {
        try {
            File externalStorageDirectory = Environment.getExternalStorageDirectory();
            if (externalStorageDirectory.canRead()) {
                String str2 = externalStorageDirectory.getPath() + "/vaiQuran/";
                File file = new File(context.getDatabasePath(str).getPath());
                File file2 = new File(str2, str);
                if (file.exists()) {
                    FileChannel channel = new FileInputStream(file2).getChannel();
                    FileChannel channel2 = new FileOutputStream(file).getChannel();
                    channel2.transferFrom(channel, 0L, channel.size());
                    channel.close();
                    channel2.close();
                    Toast.makeText(context, "Данные восстановлены с резервной копии", 1).show();
                } else {
                    Toast.makeText(context, "Резервная копия не создана", 1).show();
                }
            }
        } catch (Exception e) {
            Toast.makeText(context, "Ошибка восстановления базы " + e.getMessage(), 1).show();
        }
    }
}
