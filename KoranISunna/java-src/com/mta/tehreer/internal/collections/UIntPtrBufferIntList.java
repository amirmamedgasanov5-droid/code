package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.Raw;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class UIntPtrBufferIntList extends IntList {
    private static final long UNSIGNED_MASK = 2147483647L;
    private final Object owner;
    private final long pointer;
    private final int size;

    public UIntPtrBufferIntList(Object obj, long j, int i) {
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
        return (int) (Raw.getIntPtrValue(this.pointer + (i * Raw.POINTER_SIZE)) & UNSIGNED_MASK);
    }

    @Override // com.mta.tehreer.collections.IntList
    public void copyTo(int[] iArr, int i) {
        Preconditions.checkNotNull(iArr);
        Preconditions.checkArrayBounds(iArr, i, this.size);
        Raw.copyUIntPtrBuffer(this.pointer, iArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.IntList
    public IntList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new UIntPtrBufferIntList(this.owner, this.pointer + (Raw.POINTER_SIZE * i), i2 - i);
    }
}
