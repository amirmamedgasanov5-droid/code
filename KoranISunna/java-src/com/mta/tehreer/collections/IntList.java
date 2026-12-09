package com.mta.tehreer.collections;

import com.mta.tehreer.internal.Description;
import com.mta.tehreer.internal.collections.JIntArrayList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public abstract class IntList implements Primitive {
    public abstract void copyTo(int[] iArr, int i);

    public abstract int get(int i);

    public abstract int size();

    public abstract IntList subList(int i, int i2);

    public static IntList of(int... iArr) {
        Preconditions.checkNotNull(iArr);
        return new JIntArrayList(iArr, 0, iArr.length);
    }

    public int[] toArray() {
        int[] iArr = new int[size()];
        copyTo(iArr, 0);
        return iArr;
    }

    public boolean equals(Object obj) {
        IntList intList;
        int size;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof IntList) || size() != (size = (intList = (IntList) obj).size())) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (get(i) != intList.get(i)) {
                return false;
            }
        }
        return true;
    }

    public int hashCode() {
        int size = size();
        int i = 1;
        for (int i2 = 0; i2 < size; i2++) {
            i = (i * 31) + get(i2);
        }
        return i;
    }

    public String toString() {
        return Description.forIntList(this);
    }
}
