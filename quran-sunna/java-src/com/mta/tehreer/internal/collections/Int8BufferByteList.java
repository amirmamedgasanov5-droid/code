package com.mta.tehreer.internal.collections;

import com.mta.tehreer.collections.ByteList;
import com.mta.tehreer.internal.Raw;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class Int8BufferByteList extends ByteList {
    private final Object owner;
    private final long pointer;
    private final int size;

    public Int8BufferByteList(Object obj, long j, int i) {
        this.owner = obj;
        this.pointer = j;
        this.size = i;
    }

    @Override // com.mta.tehreer.collections.ByteList
    public int size() {
        return this.size;
    }

    @Override // com.mta.tehreer.collections.ByteList
    public byte get(int i) {
        Preconditions.checkElementIndex(i, this.size);
        return Raw.getInt8Value(this.pointer + (i * 1));
    }

    @Override // com.mta.tehreer.collections.ByteList
    public void copyTo(byte[] bArr, int i) {
        Preconditions.checkNotNull(bArr);
        Preconditions.checkArrayBounds(bArr, i, this.size);
        Raw.copyInt8Buffer(this.pointer, bArr, i, this.size);
    }

    @Override // com.mta.tehreer.collections.ByteList
    public ByteList subList(int i, int i2) {
        Preconditions.checkIndexRange(i, i2, this.size);
        return new Int8BufferByteList(this.owner, this.pointer + (i * 1), i2 - i);
    }
}
