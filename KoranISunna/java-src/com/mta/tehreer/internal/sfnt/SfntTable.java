package com.mta.tehreer.internal.sfnt;

/* loaded from: classes.dex */
public interface SfntTable {
    byte[] readBytes(int i, int i2);

    float readFixed(int i);

    short readInt16(int i);

    int readInt32(int i);

    long readInt64(int i);

    int readUInt16(int i);

    long readUInt32(int i);

    SfntTable subTable(int i);
}
