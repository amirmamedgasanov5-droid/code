package app.sakina.reader.core;

import android.content.SharedPreferences;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Locale;

/** Per-day foreground time, stored as seconds in preferences under t_yyyyMMdd. */
public final class ReadingStats {
    private ReadingStats() { }

    private static String key(int daysAgo) {
        Calendar c = Calendar.getInstance();
        c.add(Calendar.DAY_OF_YEAR, -daysAgo);
        return "t_" + new SimpleDateFormat("yyyyMMdd", Locale.US).format(c.getTime());
    }

    public static long secondsOn(SharedPreferences p, int daysAgo) {
        return p.getLong(key(daysAgo), 0L);
    }

    public static void add(SharedPreferences p, long seconds) {
        if (seconds <= 0) return;
        p.edit().putLong(key(0), secondsOn(p, 0) + seconds).apply();
    }

    public static int streak(SharedPreferences p) {
        int n = 0;
        int start = secondsOn(p, 0) >= 60 ? 0 : 1;
        for (int d = start; d < 400 && secondsOn(p, d) >= 60; d++) n++;
        return n;
    }

    public static String[] weekdayLetters() {
        String[] all = {"Вс", "Пн", "Вт", "Ср", "Чт", "Пт", "Сб"};
        String[] out = new String[7];
        Calendar c = Calendar.getInstance();
        c.add(Calendar.DAY_OF_YEAR, -6);
        for (int i = 0; i < 7; i++) {
            out[i] = all[c.get(Calendar.DAY_OF_WEEK) - 1];
            c.add(Calendar.DAY_OF_YEAR, 1);
        }
        return out;
    }
}
