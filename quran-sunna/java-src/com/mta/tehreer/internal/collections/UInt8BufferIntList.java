package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.Raw;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class UInt8BufferIntList extends IntList {
    private static final int UNSIGNED_MASK = 255;
    private final Object owner;
    private final long pointer;
    private final int size;

    public UInt8BufferIntList(Object obj, long j, int i) {
        this.owner = obj;
        this.pointer = j;
        this.size = i;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return Raw.getInt8Value(this.pointer + (i * 1)) & 255;
    }

    @Override // com.mta.tehreer.collections.IntList
    public void copyTo(int[] iArr, int i) {
        Preconditions.checkNotNull(iArr);
        Preconditions.checkArrayBounds(iArr, i, this.size);
        Raw.copyUInt8Buffer(this.pointer, iArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.IntList
    public IntList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new UInt8BufferIntList(this.owner, this.pointer + (i * 1), i2 - i);
    }
}
