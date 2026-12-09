package com.mta.tehreer.internal.layout;

import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.internal.Exceptions;

/* loaded from: classes.dex */
public final class CaretEdgeList extends FloatList {
    private final FloatList allEdges;
    private final int edgeCount;
    private final int offset;
    private final float pivotDistance;

    public CaretEdgeList(FloatList floatList) {
        this(floatList, 0, floatList.size(), 0, 0, false);
    }

    public CaretEdgeList(FloatList floatList, int i, int i2, int i3, int i4, boolean z) {
        this.allEdges = floatList;
        this.offset = i;
        this.edgeCount = i2 + 1;
        this.pivotDistance = edgeAt(z ? i2 - i4 : i3);
    }

    private float edgeAt(int i) {
        return this.allEdges.get(i + this.offset);
    }

    public float distance(int i, int i2, boolean z) {
        float edgeAt = edgeAt(i);
        float edgeAt2 = edgeAt(i2);
        return z ? edgeAt - edgeAt2 : edgeAt2 - edgeAt;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public int size() {
        return this.edgeCount;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public float get(int i) {
        if (i < 0 || i >= this.edgeCount) {
            throw Exceptions.indexOutOfBounds(i, this.edgeCount);
        }
        return edgeAt(i) - this.pivotDistance;
    }

    @Override // com.mta.tehreer.collections.FloatList
    public void copyTo(float[] fArr, int i) {
        throw new UnsupportedOperationException();
    }

    @Override // com.mta.tehreer.collections.FloatList
    public FloatList subList(int i, int i2) {
        throw new UnsupportedOperationException();
    }
}
