package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.ByteList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class JByteArrayList extends ByteList {
    private final byte[] array;
    private final int offset;
    private final int size;

    public JByteArrayList(byte[] bArr, int i, int i2) {
        this.array = bArr;
        this.offset = i;
        this.size = i2;
    }

    @Override // com.mta.tehreer.collections.ByteList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.ByteList
    public byte get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return this.array[i + this.offset];
    }

    @Override // com.mta.tehreer.collections.ByteList
    public void copyTo(byte[] bArr, int i) {
        System.arraycopy(this.array, this.offset, bArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.ByteList
    public ByteList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new JByteArrayList(this.array, this.offset + i, i2 - i);
    }
}
