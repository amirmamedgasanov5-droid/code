package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class JFloatArrayList extends FloatList {
    private final float[] array;
    private final int offset;
    private final int size;

    public JFloatArrayList(float[] fArr, int i, int i2) {
        this.array = fArr;
        this.offset = i;
        this.size = i2;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public float get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[i + this.offset];
    }

    @Override // com.mta.tehreer.collections.FloatList
    public void copyTo(float[] fArr, int i) {
        System.arraycopy(this.array, this.offset, fArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.FloatList
    public FloatList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new JFloatArrayList(this.array, this.offset + i, i2 - i);
    }
}
