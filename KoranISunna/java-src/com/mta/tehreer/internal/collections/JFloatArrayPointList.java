package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.PointList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class JFloatArrayPointList extends PointList {
    private static final int FIELD_COUNT = 2;
    private static final int X_OFFSET = 0;
    private static final int Y_OFFSET = 1;
    private final float[] array;
    private final int offset;
    private final int size;

    public JFloatArrayPointList(float[] fArr, int i, int i2) {
        this.array = fArr;
        this.offset = i;
        this.size = i2;
    }

    @Override // com.mta.tehreer.collections.PointList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.PointList
    public float getX(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[((i + this.offset) * 2) + 0];
    }

    @Override // com.mta.tehreer.collections.PointList
    public float getY(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[((i + this.offset) * 2) + 1];
    }

    @Override // com.mta.tehreer.collections.PointList
    public void copyTo(float[] fArr, int i) {
        System.arraycopy(this.array, this.offset, fArr, i, this.size * 2);
    }

    @Override // com.mta.tehreer.collections.PointList
    public PointList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new JFloatArrayPointList(this.array, this.offset + i, i2 - i);
    }
}
