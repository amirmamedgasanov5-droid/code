package com.tilawa.reader;

public class Verse {
    public final int surah;
    public final int number;
    public final String arabic;
    public final String translit;
    public final String ru;
    public final String en;

    public Verse(int surah, int number, String arabic, String translit, String ru, String en) {
        this.surah = surah;
        this.number = number;
        this.arabic = arabic;
        this.translit = translit;
        this.ru = ru;
        this.en = en;
    }

    public String translation(String lang) {
        return "ru".equals(lang) ? ru : en;
    }

    public String key() {
        return surah + ":" + number;
    }
}
