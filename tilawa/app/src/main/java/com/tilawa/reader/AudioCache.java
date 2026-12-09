package com.tilawa.reader;

import android.content.Context;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Locale;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Stores verse recitations on disk so they can be played offline. */
public final class AudioCache {
    public interface Progress {
        void onProgress(int done, int total);
        void onFinished(boolean ok);
    }

    private static final ExecutorService EXEC = Executors.newSingleThreadExecutor();
    private static volatile boolean cancel;

    private AudioCache() {}

    public static String name(int surah, int ayah) {
        return String.format(Locale.US, "%03d%03d.mp3", surah, ayah);
    }

    public static String url(String reciter, int surah, int ayah) {
        return "https://everyayah.com/data/" + reciter + "/" + name(surah, ayah);
    }

    public static File file(Context c, String reciter, int surah, int ayah) {
        return new File(new File(c.getFilesDir(), "audio/" + reciter), name(surah, ayah));
    }

    public static boolean has(Context c, String reciter, int surah, int ayah) {
        File f = file(c, reciter, surah, ayah);
        return f.exists() && f.length() > 0;
    }

    public static int cachedCount(Context c, String reciter, int surah, int verses) {
        int n = 0;
        for (int i = 1; i <= verses; i++) if (has(c, reciter, surah, i)) n++;
        return n;
    }

    public static void cancel() {
        cancel = true;
    }

    /** Downloads all verses of a surah; callbacks arrive on the calling thread's Handler-free executor thread. */
    public static void downloadSurah(final Context ctx, final String reciter, final int surah, final int verses,
                                     final android.os.Handler ui, final Progress cb) {
        cancel = false;
        EXEC.execute(() -> {
            boolean ok = true;
            for (int i = 1; i <= verses && !cancel; i++) {
                final int done = i;
                if (!has(ctx, reciter, surah, i) && !fetch(ctx, reciter, surah, i)) {
                    ok = false;
                    break;
                }
                ui.post(() -> cb.onProgress(done, verses));
            }
            final boolean result = ok && !cancel;
            ui.post(() -> cb.onFinished(result));
        });
    }

    private static boolean fetch(Context c, String reciter, int surah, int ayah) {
        File target = file(c, reciter, surah, ayah);
        File dir = target.getParentFile();
        if (dir != null && !dir.exists() && !dir.mkdirs()) return false;
        File tmp = new File(dir, target.getName() + ".part");
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(url(reciter, surah, ayah)).openConnection();
            conn.setConnectTimeout(15000);
            conn.setReadTimeout(20000);
            if (conn.getResponseCode() != 200) return false;
            try (InputStream in = conn.getInputStream(); FileOutputStream out = new FileOutputStream(tmp)) {
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
            return tmp.renameTo(target);
        } catch (Exception e) {
            return false;
        } finally {
            if (conn != null) conn.disconnect();
            if (tmp.exists()) //noinspection ResultOfMethodCallIgnored
                tmp.delete();
        }
    }
}
