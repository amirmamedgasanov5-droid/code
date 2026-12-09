package com.mta.tehreer.internal;

/* loaded from: classes.dex */
public class Exceptions {
    public static IndexOutOfBoundsException indexOutOfBounds(int i, int i2) {
        return new IndexOutOfBoundsException("Index: " + i + ", Size: " + i2);
    }

    private Exceptions() {
    }
}
