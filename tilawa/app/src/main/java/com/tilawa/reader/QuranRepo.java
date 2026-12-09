package com.tilawa.reader;

import android.content.Context;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

/** Loads the bundled Quran data from assets and offers search. */
public class QuranRepo {
    private static QuranRepo instance;

    private final Context context;
    private final List<Surah> surahs = new ArrayList<>();
    private final Map<Integer, List<Verse>> cache = new HashMap<>();

    public static synchronized QuranRepo get(Context c) {
        if (instance == null) instance = new QuranRepo(c.getApplicationContext());
        return instance;
    }

    private QuranRepo(Context c) {
        context = c;
        try {
            JSONArray a = new JSONArray(read("quran/index.json"));
            for (int i = 0; i < a.length(); i++) {
                JSONObject o = a.getJSONObject(i);
                surahs.add(new Surah(o.getInt("id"), o.getString("ar"), o.getString("tr"),
                        o.getString("en"), o.getString("ru"), "meccan".equals(o.getString("type")), o.getInt("n")));
            }
        } catch (JSONException | IOException e) {
            throw new IllegalStateException("Cannot read quran index", e);
        }
    }

    private String read(String path) throws IOException {
        try (InputStream in = context.getAssets().open(path)) {
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            return out.toString(StandardCharsets.UTF_8.name());
        }
    }

    public List<Surah> surahs() {
        return Collections.unmodifiableList(surahs);
    }

    /** 1-based position of a verse in the whole Quran (1..6236). */
    public static int globalIndex(int surah, int ayah) {
        int[] counts = SURAH_LENGTHS;
        int n = 0;
        for (int i = 0; i < surah - 1; i++) n += counts[i];
        return n + ayah;
    }

    public static final int TOTAL_VERSES = 6236;

    private static final int[] SURAH_LENGTHS = {7,286,200,176,120,165,206,75,129,109,123,111,43,52,99,128,111,110,98,135,112,78,118,64,77,227,93,88,69,60,34,30,73,54,45,83,182,88,75,85,54,53,89,59,37,35,38,29,18,45,60,49,62,55,78,96,29,22,24,13,14,11,11,18,12,12,30,52,52,44,28,28,20,56,40,31,50,40,46,42,29,19,36,25,22,17,19,26,30,20,15,21,11,8,8,19,5,8,8,11,11,8,3,9,5,4,7,3,6,3,5,4,5,6};

    public Surah surah(int id) {
        return surahs.get(id - 1);
    }

    public synchronized List<Verse> verses(int surahId) {
        List<Verse> list = cache.get(surahId);
        if (list != null) return list;
        list = new ArrayList<>();
        try {
            JSONArray v = new JSONObject(read("quran/" + surahId + ".json")).getJSONArray("v");
            for (int i = 0; i < v.length(); i++) {
                JSONArray r = v.getJSONArray(i);
                list.add(new Verse(surahId, i + 1, r.getString(0), r.getString(1), r.getString(2), r.getString(3)));
            }
        } catch (JSONException | IOException e) {
            throw new IllegalStateException("Cannot read surah " + surahId, e);
        }
        cache.put(surahId, list);
        return list;
    }

    public Verse verse(int surahId, int number) {
        List<Verse> l = verses(surahId);
        return l.get(Math.max(0, Math.min(number - 1, l.size() - 1)));
    }

    /** Removes Arabic diacritics so that plain-letter queries match vowelled text. */
    public static String normalizeArabic(String s) {
        StringBuilder b = new StringBuilder(s.length());
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if ((c >= 0x064B && c <= 0x065F) || c == 0x0670 || (c >= 0x06D6 && c <= 0x06ED) || c == 0x0640) continue;
            if (c == 0x0671 || c == 0x0622 || c == 0x0623 || c == 0x0625) c = 0x0627;
            if (c == 0x0649) c = 0x064A;
            b.append(c);
        }
        return b.toString();
    }

    private static boolean hasArabic(String s) {
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= 0x0600 && c <= 0x06FF) return true;
        }
        return false;
    }

    /** Full-text search over Arabic, transliteration and the chosen translation. */
    public List<Verse> search(String query, String lang, int limit) {
        List<Verse> out = new ArrayList<>();
        String q = query.trim();
        if (q.length() < 2) return out;
        boolean arabic = hasArabic(q);
        String nq = arabic ? normalizeArabic(q) : q.toLowerCase(Locale.ROOT);
        for (int s = 1; s <= 114 && out.size() < limit; s++) {
            for (Verse v : verses(s)) {
                boolean hit;
                if (arabic) {
                    hit = normalizeArabic(v.arabic).contains(nq);
                } else {
                    hit = v.translation(lang).toLowerCase(Locale.ROOT).contains(nq)
                            || v.translit.toLowerCase(Locale.ROOT).contains(nq);
                }
                if (hit) {
                    out.add(v);
                    if (out.size() >= limit) break;
                }
            }
        }
        return out;
    }
}
