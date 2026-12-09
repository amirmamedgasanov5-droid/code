package com.mta.tehreer.sfnt.tables;

import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.sfnt.tables.NameTable;

/* loaded from: classes.dex */
class SfntTables {
    static final int TABLE_HEAD = 0;
    static final int TABLE_HHEA = 3;
    static final int TABLE_MAXP = 1;
    static final int TABLE_OS_2 = 2;
    static final int TABLE_POST = 5;

    static native String getGlyphName(Typeface typeface, int i);

    static native String getNameCharset(int i, int i2);

    static native int getNameCount(Typeface typeface);

    static native String[] getNameLocale(int i, int i2);

    static native NameTable.Record getNameRecord(Typeface typeface, int i);

    static native long getTablePointer(Typeface typeface, int i);

    SfntTables() {
    }

    static {
        JniBridge.loadLibrary();
    }
}
