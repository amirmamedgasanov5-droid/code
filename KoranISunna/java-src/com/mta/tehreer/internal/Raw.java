package com.mta.tehreer.internal;

/* loaded from: classes.dex */
public final class Raw {
    public static final int INT16_SIZE = 2;
    public static final int INT32_SIZE = 4;
    public static final int INT8_SIZE = 1;
    public static final int POINTER_SIZE;

    public static native void copyInt32Buffer(long j, float[] fArr, int i, int i2, float f);

    public static native void copyInt8Buffer(long j, byte[] bArr, int i, int i2);

    public static native void copyUInt16Buffer(long j, int[] iArr, int i, int i2);

    public static native void copyUInt8Buffer(long j, int[] iArr, int i, int i2);

    public static native void copyUIntPtrBuffer(long j, int[] iArr, int i, int i2);

    public static native short getInt16Value(long j);

    public static native int getInt32Value(long j);

    public static native byte getInt8Value(long j);

    public static native long getIntPtrValue(long j);

    private static native int sizeOfIntPtr();

    static {
        JniBridge.loadLibrary();
        POINTER_SIZE = sizeOfIntPtr();
    }

    private Raw() {
    }
}
