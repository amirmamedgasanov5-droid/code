package com.mta.tehreer.internal.sfnt;

/* loaded from: classes.dex */
public abstract class AbstractSfntTable implements SfntTable {
    protected AbstractSfntTable() {
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public float readFixed(int i) {
        return readInt32(i) / 65536.0f;
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public SfntTable subTable(int i) {
        return new SubTable(this, i);
    }
}
