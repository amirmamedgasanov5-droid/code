package com.tilawa.reader;

public class Surah {
    public final int id;
    public final String arabic;
    public final String translit;
    public final String en;
    public final String ru;
    public final boolean meccan;
    public final int verses;

    public Surah(int id, String arabic, String translit, String en, String ru, boolean meccan, int verses) {
        this.id = id;
        this.arabic = arabic;
        this.translit = translit;
        this.en = en;
        this.ru = ru;
        this.meccan = meccan;
        this.verses = verses;
    }

    public String meaning(String lang) {
        return "ru".equals(lang) ? ru : en;
    }
}
