package app.sakina.reader.core;

import android.content.Context;
import app.sakina.reader.text.FontFile;
import app.sakina.reader.text.TypefaceManager;
import app.sakina.reader.R;
import app.sakina.reader.settings.SettingsFonts;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

public class ArabicFontRegistry {
    Context ctx;
    public Map<String, Integer> mapTypefaces;

    public ArabicFontRegistry(Context context) {
        this.ctx = context;
        regFonts();
    }

    public int getFontIDbyName(String str) {
        try {
            return this.mapTypefaces.get(str).intValue();
        } catch (NullPointerException unused) {
            registerTypeface("Quran_8.ttf", R.id.typeface_Some_Problem);
            return R.id.typeface_Some_Problem;
        }
    }

    private void regFonts() {
        new Thread(new Runnable() {
            @Override
            public void run() {
                ArabicFontRegistry.this.mapTypefaces = new HashMap();
                Map<String, Integer> map = ArabicFontRegistry.this.mapTypefaces;
                String str = SettingsFonts.Q_FONT_EMPTY;
                Integer valueOf = Integer.valueOf(R.id.typeface_Quran_8);
                map.put(str, valueOf);
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_1, Integer.valueOf(R.id.typeface_Quran_1));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_2, Integer.valueOf(R.id.typeface_Quran_2));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_3, Integer.valueOf(R.id.typeface_Quran_3));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_4, Integer.valueOf(R.id.typeface_Quran_4));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_5, Integer.valueOf(R.id.typeface_Quran_5));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_6, Integer.valueOf(R.id.typeface_Quran_6));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_7, Integer.valueOf(R.id.typeface_Quran_7));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_8, valueOf);
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_9, Integer.valueOf(R.id.typeface_Quran_9));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_10, Integer.valueOf(R.id.typeface_Quran_10));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_11, Integer.valueOf(R.id.typeface_Quran_11));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_12, Integer.valueOf(R.id.typeface_Quran_12));
                ArabicFontRegistry.this.mapTypefaces.put(SettingsFonts.Q_FONT_13, Integer.valueOf(R.id.typeface_Quran_13));
                ArabicFontRegistry.this.registerTypeface("Quran_8.ttf", R.id.typeface_Quran_8);
                ArabicFontRegistry.this.registerTypeface("Quran_1.ttf", R.id.typeface_Quran_1);
                ArabicFontRegistry.this.registerTypeface("Quran_2.ttf", R.id.typeface_Quran_2);
                ArabicFontRegistry.this.registerTypeface("Quran_3.ttf", R.id.typeface_Quran_3);
                ArabicFontRegistry.this.registerTypeface("Quran_4.ttf", R.id.typeface_Quran_4);
                ArabicFontRegistry.this.registerTypeface("Quran_5.ttf", R.id.typeface_Quran_5);
                ArabicFontRegistry.this.registerTypeface("Quran_6.ttf", R.id.typeface_Quran_6);
                ArabicFontRegistry.this.registerTypeface("Quran_7.ttf", R.id.typeface_Quran_7);
                ArabicFontRegistry.this.registerTypeface("Quran_9.ttf", R.id.typeface_Quran_9);
                ArabicFontRegistry.this.registerTypeface("Quran_10.ttf", R.id.typeface_Quran_10);
                ArabicFontRegistry.this.registerTypeface("Quran_11.ttf", R.id.typeface_Quran_11);
                ArabicFontRegistry.this.registerTypeface("Quran_12.ttf", R.id.typeface_Quran_12);
                ArabicFontRegistry.this.registerTypeface("Quran_13.ttf", R.id.typeface_Quran_13);
            }
        }).start();
    }

    public void registerTypeface(String str, int i) {
        try {
            TypefaceManager.registerTypeface(new FontFile(copyAsset(str)), Integer.valueOf(i));
        } catch (Exception unused) {
            throw new RuntimeException("Unable to register typeface \"" + str + "\"");
        }
    }

    private File copyAsset(String str) throws IOException {
        String path = this.ctx.getFilesDir().getAbsolutePath() + File.separator + str;
        if (!new File(path).exists()) {
            InputStream in = null;
            FileOutputStream out = null;
            try {
                in = this.ctx.getAssets().open("fonts/" + str);
                out = new FileOutputStream(path);
                byte[] buffer = new byte[1024];
                while (true) {
                    int read = in.read(buffer);
                    if (read <= 0) {
                        break;
                    }
                    out.write(buffer, 0, read);
                }
            } finally {
                closeSilently(in);
                closeSilently(out);
            }
        }
        return new File(path);
    }

    private void closeSilently(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (IOException unused) {
            }
        }
    }
}
