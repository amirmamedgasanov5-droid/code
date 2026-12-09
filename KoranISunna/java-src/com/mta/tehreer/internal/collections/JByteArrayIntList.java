package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class JByteArrayIntList extends IntList {
    private final byte[] array;
    private final int offset;
    private final int size;

    public JByteArrayIntList(byte[] bArr, int i, int i2) {
        this.array = bArr;
        this.offset = i;
        this.size = i2;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[i + this.offset];
    }

    @Override // com.mta.tehreer.collections.IntList
    public void copyTo(int[] iArr, int i) {
        Preconditions.checkNotNull(iArr);
        for (int i2 = 0; i2 < this.size; i2++) {
            iArr[i + i2] = this.array[this.offset + i2];
        }
    }

    @Override // com.mta.tehreer.collections.IntList
    public IntList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new JByteArrayIntList(this.array, this.offset + i, i2 - i);
    }
}
