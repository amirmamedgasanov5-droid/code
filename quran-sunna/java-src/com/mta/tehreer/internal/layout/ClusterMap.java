package com.mta.tehreer.internal.layout;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class ClusterMap extends IntList {
    private final int[] array;
    private final int difference;
    private final int offset;
    private final int size;

    public ClusterMap(int[] iArr, int i, int i2, int i3) {
        this.array = iArr;
        this.offset = i;
        this.size = i2;
        this.difference = i3;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.IntList
    public int get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[i + this.offset] - this.difference;
    }

    @Override // com.mta.tehreer.collections.IntList
    public void copyTo(int[] iArr, int i) {
        Preconditions.checkNotNull(iArr);
        for (int i2 = 0; i2 < this.size; i2++) {
            iArr[i2 + i] = this.array[this.offset + i2] - this.difference;
        }
    }

    @Override // com.mta.tehreer.collections.IntList
    public IntList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new ClusterMap(this.array, this.offset + i, i2 - i, this.difference);
    }
}
