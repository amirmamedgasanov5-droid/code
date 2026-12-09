package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class JIntArrayList extends IntList {
    private final int[] array;
    private final int offset;
    private final int size;

    public JIntArrayList(int[] iArr, int i, int i2) {
        this.array = iArr;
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
        System.arraycopy(this.array, this.offset, iArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.IntList
    public IntList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new JIntArrayList(this.array, this.offset + i, i2 - i);
    }
}
