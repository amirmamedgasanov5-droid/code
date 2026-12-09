package com.mta.tehreer.unicode;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes.dex */
public final class BidiClass {
    public static final int ARABIC_LETTER = 3;
    public static final int ARABIC_NUMBER = 6;
    public static final int BOUNDARY_NEUTRAL = 4;
    public static final int COMMON_SEPARATOR = 10;
    public static final int EUROPEAN_NUMBER = 7;
    public static final int EUROPEAN_SEPARATOR = 9;
    public static final int EUROPEAN_TERMINATOR = 8;
    public static final int FIRST_STRONG_ISOLATE = 17;
    public static final int LEFT_TO_RIGHT = 1;
    public static final int LEFT_TO_RIGHT_EMBEDDING = 19;
    public static final int LEFT_TO_RIGHT_ISOLATE = 15;
    public static final int LEFT_TO_RIGHT_OVERRIDE = 21;
    public static final int NONSPACING_MARK = 5;
    public static final int OTHER_NEUTRAL = 14;
    public static final int PARAGRAPH_SEPARATOR = 13;
    public static final int POP_DIRECTIONAL_FORMAT = 23;
    public static final int POP_DIRECTIONAL_ISOLATE = 18;
    public static final int RIGHT_TO_LEFT = 2;
    public static final int RIGHT_TO_LEFT_EMBEDDING = 20;
    public static final int RIGHT_TO_LEFT_ISOLATE = 16;
    public static final int RIGHT_TO_LEFT_OVERRIDE = 22;
    public static final int SEGMENT_SEPARATOR = 12;
    public static final int WHITE_SPACE = 11;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Value {
    }

    private BidiClass() {
    }
}
