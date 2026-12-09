package com.mta.tehreer.internal.sfnt.tables.fvar;

import com.mta.tehreer.internal.sfnt.SfntTable;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes.dex */
public final class VariationAxisRecord {
    private static final int AXIS_NAME_ID = 18;
    private static final int AXIS_TAG = 0;
    private static final int DEFAULT_VALUE = 8;
    private static final int FLAGS = 16;
    public static final int FLAG_HIDDEN_AXIS = 1;
    private static final int MAX_VALUE = 12;
    private static final int MIN_VALUE = 4;
    private final SfntTable data;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Flags {
    }

    VariationAxisRecord(SfntTable sfntTable) {
        this.data = sfntTable;
    }

    public int axisTag() {
        return this.data.readInt32(0);
    }

    public float minValue() {
        return this.data.readFixed(4);
    }

    public float defaultValue() {
        return this.data.readFixed(8);
    }

    public float maxValue() {
        return this.data.readFixed(12);
    }

    public int flags() {
        return this.data.readUInt16(16);
    }

    public int axisNameId() {
        return this.data.readUInt16(18);
    }
}
