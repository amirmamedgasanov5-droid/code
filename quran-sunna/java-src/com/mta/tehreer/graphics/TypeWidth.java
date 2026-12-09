package com.mta.tehreer.graphics;

/* loaded from: classes.dex */
public enum TypeWidth {
    ULTRA_CONDENSED(1),
    EXTRA_CONDENSED(2),
    CONDENSED(3),
    SEMI_CONDENSED(4),
    NORMAL(5),
    SEMI_EXPANDED(6),
    EXPANDED(7),
    EXTRA_EXPANDED(8),
    ULTRA_EXPANDED(9);

    private static final TypeWidth[] ALL_VALUES = values();
    final int value;

    TypeWidth(int i) {
        this.value = i;
    }

    static TypeWidth valueOf(int i) {
        return ALL_VALUES[Math.max(0, Math.min(8, i - 1))];
    }
}
