package com.mta.tehreer.internal.sfnt.tables.fvar;

import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.sfnt.DataTable;
import com.mta.tehreer.internal.sfnt.SfntTable;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.sfnt.SfntTag;

/* loaded from: classes.dex */
public final class FontVariationsTable {
    private static final int AXES_ARRAY_OFFSET = 4;
    private static final int AXIS_COUNT = 8;
    private static final int AXIS_SIZE = 10;
    private static final int INSTANCE_COUNT = 12;
    private static final int INSTANCE_SIZE = 14;
    private static final int MAJOR_VERSION = 0;
    private static final int MINOR_VERSION = 2;
    private final SfntTable data;

    public static FontVariationsTable from(Typeface typeface) {
        Preconditions.checkNotNull(typeface);
        byte[] tableData = typeface.getTableData(SfntTag.make("fvar"));
        if (tableData != null) {
            return new FontVariationsTable(new DataTable(tableData));
        }
        return null;
    }

    FontVariationsTable(SfntTable sfntTable) {
        this.data = sfntTable;
    }

    public int majorVersion() {
        return this.data.readUInt16(0);
    }

    public int minorVersion() {
        return this.data.readUInt16(2);
    }

    public int axesArrayOffset() {
        return this.data.readUInt16(4);
    }

    public int axisCount() {
        return this.data.readUInt16(8);
    }

    public int axisSize() {
        return this.data.readUInt16(10);
    }

    public int instanceCount() {
        return this.data.readUInt16(12);
    }

    public int instanceSize() {
        return this.data.readUInt16(14);
    }

    public VariationAxisRecord[] axisRecords() {
        int axesArrayOffset = axesArrayOffset();
        int axisCount = axisCount();
        int axisSize = axisSize();
        VariationAxisRecord[] variationAxisRecordArr = new VariationAxisRecord[axisCount];
        for (int i = 0; i < axisCount; i++) {
            variationAxisRecordArr[i] = new VariationAxisRecord(this.data.subTable((i * axisSize) + axesArrayOffset));
        }
        return variationAxisRecordArr;
    }

    public InstanceRecord[] instanceRecords() {
        int axesArrayOffset = axesArrayOffset();
        int axisCount = axisCount();
        int axisSize = axesArrayOffset + (axisSize() * axisCount);
        int instanceCount = instanceCount();
        int instanceSize = instanceSize();
        InstanceRecord[] instanceRecordArr = new InstanceRecord[instanceCount];
        for (int i = 0; i < instanceCount; i++) {
            instanceRecordArr[i] = new InstanceRecord(this.data.subTable((i * instanceSize) + axisSize), axisCount, instanceSize);
        }
        return instanceRecordArr;
    }
}
