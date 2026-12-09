package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.PointList;
import com.mta.tehreer.internal.Raw;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class Int32BufferPointList extends PointList {
    private static final int STRUCT_SIZE = 8;
    private static final int X_OFFSET = 0;
    private static final int Y_OFFSET = 4;
    private final Object owner;
    private final long pointer;
    private final float scale;
    private final int size;

    public Int32BufferPointList(Object obj, long j, int i, float f) {
        this.owner = obj;
        this.pointer = j;
        this.size = i;
        this.scale = f;
    }

    @Override // com.mta.tehreer.collections.PointList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.PointList
    public float getX(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return Raw.getInt32Value(this.pointer + (i * 8) + 0) * this.scale;
    }

    @Override // com.mta.tehreer.collections.PointList
    public float getY(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return Raw.getInt32Value(this.pointer + (i * 8) + 4) * this.scale;
    }

    @Override // com.mta.tehreer.collections.PointList
    public void copyTo(float[] fArr, int i) {
        Preconditions.checkNotNull(fArr);
        Preconditions.checkArrayBounds(fArr, i, this.size * 2);
        Raw.copyInt32Buffer(this.pointer, fArr, i, this.size * 2, this.scale);
    }

    @Override // com.mta.tehreer.collections.PointList
    public PointList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new Int32BufferPointList(this.owner, this.pointer + (i * 8), i2 - i, this.scale);
    }
}
