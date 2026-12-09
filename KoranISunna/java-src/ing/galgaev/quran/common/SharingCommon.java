package ing.galgaev.quran.common;

import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.StrictMode;
import android.widget.Toast;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;

/* loaded from: classes.dex */
public class SharingCommon {
    static final String APP_URL = "https://play.google.com/store/apps/details?id=ing.galgaev.quran";
    static final String DESCRIPTION = "Коран, Толкование Корана, Заучивание Корана, Аудио Коран, Крепость Мусульманина, Имена Аллаха, 40 Хадисов и многое другое";

    public static void shareAPP(Context context) {
        share(context, DESCRIPTION, APP_URL, "Поделиться программой");
    }

    public static void share(Context context, String str, String str2, String str3) {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType("text/plain");
        intent.putExtra("android.intent.extra.SUBJECT", str);
        intent.putExtra("android.intent.extra.TEXT", str2);
        context.startActivity(Intent.createChooser(intent, str3));
    }

    public static void copy(Context context, String str, String str2) {
        Toast.makeText(context, "Скопировано в буфер обмена", 0).show();
        ((ClipboardManager) context.getSystemService("clipboard")).setPrimaryClip(ClipData.newPlainText(str, str2));
    }

    public static void sharePic(Context context, Bitmap bitmap, String str) {
        Uri uri;
        StrictMode.setVmPolicy(new StrictMode.VmPolicy.Builder().build());
        try {
            File file = new File(VaiFolder.getPath_vaiQuran(context), str);
            file.getParentFile().mkdirs();
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            fileOutputStream.close();
            uri = Uri.fromFile(file);
        } catch (IOException e) {
            e.printStackTrace();
            uri = null;
        }
        Intent intent = new Intent();
        intent.setAction("android.intent.action.SEND");
        intent.putExtra("android.intent.extra.TEXT", APP_URL);
        intent.putExtra("android.intent.extra.STREAM", uri);
        intent.setType("image/*");
        context.startActivity(Intent.createChooser(intent, "Поделиться - Скриншот"));
    }
}
