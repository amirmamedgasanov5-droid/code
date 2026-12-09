package com.mta.tehreer.collections;

import com.mta.tehreer.internal.Description;
import com.mta.tehreer.internal.collections.JByteArrayList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public abstract class ByteList implements Primitive {
    public abstract void copyTo(byte[] bArr, int i);

    public abstract byte get(int i);

    public abstract int size();

    public abstract ByteList subList(int i, int i2);

    public static ByteList of(byte... bArr) {
        Preconditions.checkNotNull(bArr);
        return new JByteArrayList(bArr, 0, bArr.length);
    }

    public byte[] toArray() {
        byte[] bArr = new byte[size()];
        copyTo(bArr, 0);
        return bArr;
    }

    public boolean equals(Object obj) {
        ByteList byteList;
        int size;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof ByteList) || size() != (size = (byteList = (ByteList) obj).size())) {
            return false;
        }
        for (int i = 0; i < size; i++) {
            if (get(i) != byteList.get(i)) {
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
        return Description.forByteList(this);
    }
}
