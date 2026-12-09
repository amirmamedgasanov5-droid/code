package com.mta.tehreer.unicode;

import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
public class CodePoint {
    static {
        JniBridge.loadLibrary();
    }

    private CodePoint() {
    }

    public static int getBidiClass(int i) {
        return Unicode.getCodePointBidiClass(i);
    }

    public static int getGeneralCategory(int i) {
        return Unicode.getCodePointGeneralCategory(i);
    }

    public static int getScript(int i) {
        return Unicode.getCodePointScript(i);
    }

    public static int getMirror(int i) {
        return Unicode.getCodePointMirror(i);
    }
}
