package com.mta.tehreer.unicode;

import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
class BidiBuffer {
    public static native long create(String str);

    public static native void release(long j);

    public static native long retain(long j);

    static {
        JniBridge.loadLibrary();
    }

    private BidiBuffer() {
    }
}
