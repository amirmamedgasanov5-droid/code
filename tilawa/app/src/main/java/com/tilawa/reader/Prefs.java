package com.tilawa.reader;

import android.content.Context;
import android.content.SharedPreferences;

import androidx.appcompat.app.AppCompatDelegate;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

public class Prefs {
    public static final String[] RECITER_IDS = {
            "Alafasy_128kbps", "Husary_128kbps", "Abdul_Basit_Murattal_192kbps", "MaherAlMuaiqly128kbps"};

    private final SharedPreferences p;

    public Prefs(Context c) {
        p = c.getApplicationContext().getSharedPreferences("tilawa", Context.MODE_PRIVATE);
    }

    public String lang() {
        return p.getString("lang", "ru".equals(Locale.getDefault().getLanguage()) ? "ru" : "en");
    }

    public void setLang(String v) { p.edit().putString("lang", v).apply(); }

    public boolean showTranslation() { return p.getBoolean("showTranslation", true); }
    public void setShowTranslation(boolean v) { p.edit().putBoolean("showTranslation", v).apply(); }

    public boolean showTranslit() { return p.getBoolean("showTranslit", false); }
    public void setShowTranslit(boolean v) { p.edit().putBoolean("showTranslit", v).apply(); }

    public int arabicSize() { return p.getInt("arabicSize", 28); }
    public void setArabicSize(int v) { p.edit().putInt("arabicSize", v).apply(); }

    public int reciter() { return p.getInt("reciter", 0); }
    public void setReciter(int v) { p.edit().putInt("reciter", v).apply(); }

    /** 0 = follow system, 1 = light, 2 = dark. */
    public int theme() { return p.getInt("theme", 0); }
    public void setTheme(int v) { p.edit().putInt("theme", v).apply(); }

    public void applyTheme() {
        int mode = theme() == 1 ? AppCompatDelegate.MODE_NIGHT_NO
                : theme() == 2 ? AppCompatDelegate.MODE_NIGHT_YES : AppCompatDelegate.MODE_NIGHT_FOLLOW_SYSTEM;
        AppCompatDelegate.setDefaultNightMode(mode);
    }

    public void setLastRead(int surah, int ayah) {
        SharedPreferences.Editor e = p.edit().putInt("lastSurah", surah).putInt("lastAyah", ayah);
        int pos = QuranRepo.globalIndex(surah, ayah);
        if (pos > p.getInt("maxRead", 0)) e.putInt("maxRead", pos);
        String today = java.time.LocalDate.now().toString();
        String last = p.getString("lastDay", "");
        if (!today.equals(last)) {
            boolean consecutive = java.time.LocalDate.now().minusDays(1).toString().equals(last);
            e.putInt("streak", consecutive ? p.getInt("streak", 0) + 1 : 1).putString("lastDay", today);
        }
        e.apply();
    }

    public int maxRead() { return p.getInt("maxRead", 0); }

    /** Current streak of consecutive reading days (0 if the streak has been broken). */
    public int streak() {
        String last = p.getString("lastDay", "");
        java.time.LocalDate now = java.time.LocalDate.now();
        if (last.equals(now.toString()) || last.equals(now.minusDays(1).toString())) return p.getInt("streak", 0);
        return 0;
    }

    public boolean mushaf() { return p.getBoolean("mushaf", false); }
    public void setMushaf(boolean v) { p.edit().putBoolean("mushaf", v).apply(); }

    public static final float[] SPEEDS = {0.75f, 1f, 1.25f, 1.5f};
    public static final int[] REPEATS = {1, 2, 3, 5, 10};

    public int speedIndex() { return p.getInt("speed", 1); }
    public void setSpeedIndex(int v) { p.edit().putInt("speed", v).apply(); }
    public int repeatIndex() { return p.getInt("repeat", 0); }
    public void setRepeatIndex(int v) { p.edit().putInt("repeat", v).apply(); }

    public boolean reminderOn() { return p.getBoolean("remOn", false); }
    public int reminderHour() { return p.getInt("remHour", 20); }
    public int reminderMinute() { return p.getInt("remMin", 0); }
    public void setReminder(boolean on, int hour, int minute) {
        p.edit().putBoolean("remOn", on).putInt("remHour", hour).putInt("remMin", minute).apply();
    }

    public int lastSurah() { return p.getInt("lastSurah", 0); }
    public int lastAyah() { return p.getInt("lastAyah", 1); }

    public List<String> bookmarks() {
        return new ArrayList<>(p.getStringSet("bookmarks", new LinkedHashSet<>()));
    }

    public boolean isBookmarked(String key) {
        return p.getStringSet("bookmarks", new LinkedHashSet<>()).contains(key);
    }

    /** Returns true when the verse is now bookmarked. */
    public boolean toggleBookmark(String key) {
        Set<String> s = new LinkedHashSet<>(p.getStringSet("bookmarks", new LinkedHashSet<>()));
        boolean added = !s.remove(key);
        if (added) s.add(key);
        p.edit().putStringSet("bookmarks", s).apply();
        return added;
    }
}
