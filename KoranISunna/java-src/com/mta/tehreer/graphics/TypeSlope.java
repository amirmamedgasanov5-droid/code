package com.mta.tehreer.graphics;

/* loaded from: classes.dex */
public enum TypeSlope {
    PLAIN,
    ITALIC,
    OBLIQUE;

    private static final TypeSlope[] ALL_VALUES = values();

    static TypeSlope valueOf(int i) {
        return ALL_VALUES[i];
    }
}
