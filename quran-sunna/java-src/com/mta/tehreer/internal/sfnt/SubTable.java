package com.mta.tehreer.internal.sfnt;

/* loaded from: classes.dex */
public class SubTable extends AbstractSfntTable {
    private final int globalOffset;
    private final SfntTable table;

    public SubTable(SfntTable sfntTable, int i) {
        this.table = sfntTable;
        this.globalOffset = i;
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public byte[] readBytes(int i, int i2) {
        return this.table.readBytes(this.globalOffset + i, i2);
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public short readInt16(int i) {
        return this.table.readInt16(this.globalOffset + i);
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public int readInt32(int i) {
        return this.table.readInt32(this.globalOffset + i);
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public int readUInt16(int i) {
        return this.table.readUInt16(this.globalOffset + i);
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public long readUInt32(int i) {
        return this.table.readUInt32(this.globalOffset + i);
    }

    @Override // com.mta.tehreer.internal.sfnt.SfntTable
    public long readInt64(int i) {
        return this.table.readInt64(this.globalOffset + i);
    }

    @Override // com.mta.tehreer.internal.sfnt.AbstractSfntTable, com.mta.tehreer.internal.sfnt.SfntTable
    public SfntTable subTable(int i) {
        return new SubTable(this.table, this.globalOffset + i);
    }
}
