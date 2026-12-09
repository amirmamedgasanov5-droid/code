package com.mta.tehreer.graphics;

/* loaded from: classes.dex */
public enum TypeWeight {
    THIN(100),
    EXTRA_LIGHT(200),
    LIGHT(300),
    REGULAR(400),
    MEDIUM(500),
    SEMI_BOLD(600),
    BOLD(700),
    EXTRA_BOLD(800),
    HEAVY(900);

    private static final TypeWeight[] ALL_VALUES = values();
    final int value;

    TypeWeight(int i) {
        this.value = i;
    }

    static TypeWeight valueOf(int i) {
        return ALL_VALUES[Math.max(0, Math.min(8, (int) ((i / 100.0f) - 0.5f)))];
    }
}
