package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.internal.Raw;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class Int32BufferFloatList extends FloatList {
    private final Object owner;
    private final long pointer;
    private final float scale;
    private final int size;

    public Int32BufferFloatList(Object obj, long j, int i, float f) {
        this.owner = obj;
        this.pointer = j;
        this.size = i;
        this.scale = f;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public float get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return Raw.getInt32Value(this.pointer + (i * 4)) * this.scale;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public void copyTo(float[] fArr, int i) {
        Preconditions.checkNotNull(fArr);
        Preconditions.checkArrayBounds(fArr, i, this.size);
        Raw.copyInt32Buffer(this.pointer, fArr, i, this.size, this.scale);
    }

    @Override // com.mta.tehreer.collections.FloatList
    public FloatList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new Int32BufferFloatList(this.owner, this.pointer + (i * 4), i2 - i, this.scale);
    }
}
