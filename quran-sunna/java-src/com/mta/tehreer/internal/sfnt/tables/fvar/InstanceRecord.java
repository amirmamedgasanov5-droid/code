package com.mta.tehreer.internal.sfnt.tables.fvar;

import com.mta.tehreer.internal.sfnt.SfntTable;

/* loaded from: classes.dex */
public final class InstanceRecord {
    private static final int COORDINATES = 4;
    private static final int FLAGS = 2;
    private static final int SUBFAMILY_NAME_ID = 0;
    private final int axisCount;
    private final SfntTable data;
    private final int postScriptNameIDOffset;

    InstanceRecord(SfntTable sfntTable, int i, int i2) {
        int i3 = (i * 4) + 4;
        this.data = sfntTable;
        this.axisCount = i;
        this.postScriptNameIDOffset = i2 - i3 < 2 ? -1 : i3;
    }

    public int subfamilyNameID() {
        return this.data.readUInt16(0);
    }

    public int flags() {
        return this.data.readUInt16(2);
    }

    public float[] coordinates() {
        float[] fArr = new float[this.axisCount];
        for (int i = 0; i < this.axisCount; i++) {
            fArr[i] = this.data.readFixed((i * 4) + 4);
        }
        return fArr;
    }

    public int postScriptNameID() {
        if (this.postScriptNameIDOffset != -1) {
            return this.data.readInt32((this.axisCount * 4) + 4);
        }
        return -1;
    }
}
