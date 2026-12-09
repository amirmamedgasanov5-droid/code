package ing.galgaev.quran.common;

import android.content.Context;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.graphics.TypefaceManager;
import ing.galgaev.quran.R;
import ing.galgaev.quran.menu.MenuF_Fonts;
import java.io.Closeable;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class TahrirGlobal {
    Context ctx;
    public Map<String, Integer> mapTypefaces;

    public TahrirGlobal(Context context) {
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
        new Thread(new Runnable() { // from class: ing.galgaev.quran.common.TahrirGlobal.1
            @Override // java.lang.Runnable
            public void run() {
                TahrirGlobal.this.mapTypefaces = new HashMap();
                Map<String, Integer> map = TahrirGlobal.this.mapTypefaces;
                String str = MenuF_Fonts.Q_FONT_EMPTY;
                Integer valueOf = Integer.valueOf(R.id.typeface_Quran_8);
                map.put(str, valueOf);
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_1, Integer.valueOf(R.id.typeface_Quran_1));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_2, Integer.valueOf(R.id.typeface_Quran_2));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_3, Integer.valueOf(R.id.typeface_Quran_3));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_4, Integer.valueOf(R.id.typeface_Quran_4));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_5, Integer.valueOf(R.id.typeface_Quran_5));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_6, Integer.valueOf(R.id.typeface_Quran_6));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_7, Integer.valueOf(R.id.typeface_Quran_7));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_8, valueOf);
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_9, Integer.valueOf(R.id.typeface_Quran_9));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_10, Integer.valueOf(R.id.typeface_Quran_10));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_11, Integer.valueOf(R.id.typeface_Quran_11));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_12, Integer.valueOf(R.id.typeface_Quran_12));
                TahrirGlobal.this.mapTypefaces.put(MenuF_Fonts.Q_FONT_13, Integer.valueOf(R.id.typeface_Quran_13));
                TahrirGlobal.this.registerTypeface("Quran_8.ttf", R.id.typeface_Quran_8);
                TahrirGlobal.this.registerTypeface("Quran_1.ttf", R.id.typeface_Quran_1);
                TahrirGlobal.this.registerTypeface("Quran_2.ttf", R.id.typeface_Quran_2);
                TahrirGlobal.this.registerTypeface("Quran_3.ttf", R.id.typeface_Quran_3);
                TahrirGlobal.this.registerTypeface("Quran_4.ttf", R.id.typeface_Quran_4);
                TahrirGlobal.this.registerTypeface("Quran_5.ttf", R.id.typeface_Quran_5);
                TahrirGlobal.this.registerTypeface("Quran_6.ttf", R.id.typeface_Quran_6);
                TahrirGlobal.this.registerTypeface("Quran_7.ttf", R.id.typeface_Quran_7);
                TahrirGlobal.this.registerTypeface("Quran_9.ttf", R.id.typeface_Quran_9);
                TahrirGlobal.this.registerTypeface("Quran_10.ttf", R.id.typeface_Quran_10);
                TahrirGlobal.this.registerTypeface("Quran_11.ttf", R.id.typeface_Quran_11);
                TahrirGlobal.this.registerTypeface("Quran_12.ttf", R.id.typeface_Quran_12);
                TahrirGlobal.this.registerTypeface("Quran_13.ttf", R.id.typeface_Quran_13);
            }
        }).start();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void registerTypeface(String str, int i) {
        try {
            TypefaceManager.registerTypeface(new Typeface(copyAsset(str)), Integer.valueOf(i));
        } catch (Exception unused) {
            throw new RuntimeException("Unable to register typeface \"" + str + "\"");
        }
    }

    private File copyAsset(String str) throws IOException {
        FileOutputStream fileOutputStream;
        String str2 = this.ctx.getFilesDir().getAbsolutePath() + File.separator + str;
        if (!new File(str2).exists()) {
            Closeable closeable = null;
            try {
                InputStream open = this.ctx.getAssets().open("fonts/" + str);
                try {
                    fileOutputStream = new FileOutputStream(str2);
                    try {
                        byte[] bArr = new byte[1024];
                        while (true) {
                            int read = open.read(bArr);
                            if (read <= 0) {
                                break;
                            }
                            fileOutputStream.write(bArr, 0, read);
                        }
                        closeSilently(open);
                        closeSilently(fileOutputStream);
                    } catch (Throwable th) {
                        th = th;
                        closeable = open;
                        closeSilently(closeable);
                        closeSilently(fileOutputStream);
                        throw th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                    fileOutputStream = null;
                }
            } catch (Throwable th3) {
                th = th3;
                fileOutputStream = null;
            }
        }
        return new File(str2);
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
