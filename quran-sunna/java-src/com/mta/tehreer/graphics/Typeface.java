package com.mta.tehreer.graphics;

import android.content.res.AssetManager;
import android.graphics.Matrix;
import android.graphics.Path;
import android.graphics.Rect;
import com.mta.tehreer.font.VariationAxis;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.sfnt.tables.fvar.FontVariationsTable;
import com.mta.tehreer.internal.sfnt.tables.fvar.VariationAxisRecord;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.sfnt.tables.NameTable;
import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
public class Typeface {
    long nativeTypeface;
    Object tag;
    private List<VariationAxis> variationAxes;
    private final Finalizable finalizable = new Finalizable();
    private String familyName = "";
    private String styleName = "";
    private String fullName = "";

    private static native long nCreateFromStream(InputStream inputStream);

    private static native long nCreateWithAsset(AssetManager assetManager, String str);

    private static native long nCreateWithFile(String str);

    private static native void nDispose(long j);

    private static native int nGetAscent(long j);

    private static native void nGetBoundingBox(long j, Rect rect);

    private static native int nGetDescent(long j);

    private static native float nGetGlyphAdvance(long j, int i, float f, boolean z);

    private static native int nGetGlyphCount(long j);

    private static native int nGetGlyphId(long j, int i);

    private static native Path nGetGlyphPath(long j, int i, float f, float[] fArr);

    private static native int nGetLeading(long j);

    private static native void nGetNameRecordIndexes(long j, int[] iArr);

    private static native int nGetSlope(long j);

    private static native int nGetStrikeoutPosition(long j);

    private static native int nGetStrikeoutThickness(long j);

    private static native byte[] nGetTableData(long j, int i);

    private static native int nGetUnderlinePosition(long j);

    private static native int nGetUnderlineThickness(long j);

    private static native int nGetUnitsPerEm(long j);

    private static native void nGetVariationCoordinates(long j, float[] fArr);

    private static native long nGetVariationInstance(long j, float[] fArr);

    private static native int nGetWeight(long j);

    private static native int nGetWidth(long j);

    private static native int nSearchNameRecordIndex(long j, int i);

    static {
        JniBridge.loadLibrary();
    }

    private class Finalizable {
        private Finalizable() {
        }

        protected void finalize() throws Throwable {
            try {
                Typeface.this.dispose();
            } finally {
                super.finalize();
            }
        }
    }

    public Typeface(AssetManager assetManager, String str) {
        Preconditions.checkNotNull(assetManager, "assetManager");
        Preconditions.checkNotNull(str, "filePath");
        long nCreateWithAsset = nCreateWithAsset(assetManager, str);
        if (nCreateWithAsset == 0) {
            throw new RuntimeException("Could not create typeface from specified asset");
        }
        init(nCreateWithAsset);
    }

    public Typeface(File file) {
        Preconditions.checkNotNull(file, "file");
        long nCreateWithFile = nCreateWithFile(file.getAbsolutePath());
        if (nCreateWithFile == 0) {
            throw new RuntimeException("Could not create typeface from specified file");
        }
        init(nCreateWithFile);
    }

    public Typeface(InputStream inputStream) {
        Preconditions.checkNotNull(inputStream, "stream");
        long nCreateFromStream = nCreateFromStream(inputStream);
        if (nCreateFromStream == 0) {
            throw new RuntimeException("Could not create typeface from specified stream");
        }
        init(nCreateFromStream);
    }

    Typeface(long j) {
        init(j);
    }

    private void init(long j) {
        this.nativeTypeface = j;
        setupVariations();
        setupNames();
    }

    private void setupVariations() {
        FontVariationsTable from = FontVariationsTable.from(this);
        if (from == null) {
            return;
        }
        NameTable from2 = NameTable.from(this);
        VariationAxisRecord[] axisRecords = from.axisRecords();
        this.variationAxes = new ArrayList(axisRecords.length);
        for (VariationAxisRecord variationAxisRecord : axisRecords) {
            int axisTag = variationAxisRecord.axisTag();
            float minValue = variationAxisRecord.minValue();
            float defaultValue = variationAxisRecord.defaultValue();
            float maxValue = variationAxisRecord.maxValue();
            int flags = variationAxisRecord.flags();
            int searchNameRecordIndex = searchNameRecordIndex(variationAxisRecord.axisNameId());
            String string = searchNameRecordIndex > -1 ? from2.recordAt(searchNameRecordIndex).string() : null;
            if (string == null) {
                string = "";
            }
            this.variationAxes.add(VariationAxis.of(axisTag, string, flags, defaultValue, minValue, maxValue));
        }
    }

    private void setupNames() {
        String string;
        String string2;
        NameTable from = NameTable.from(this);
        if (from == null) {
            return;
        }
        int[] iArr = new int[3];
        nGetNameRecordIndexes(this.nativeTypeface, iArr);
        int i = iArr[0];
        int i2 = iArr[1];
        int i3 = iArr[2];
        if (i != -1 && (string2 = from.recordAt(i).string()) != null) {
            this.familyName = string2;
        }
        if (i2 != -1 && (string = from.recordAt(i2).string()) != null) {
            this.styleName = string;
        }
        if (i3 != -1) {
            String string3 = from.recordAt(i3).string();
            if (string3 != null) {
                this.fullName = string3;
                return;
            }
            return;
        }
        if (!this.familyName.isEmpty()) {
            this.fullName = this.familyName;
            if (this.styleName.isEmpty()) {
                return;
            }
            this.fullName += ' ' + this.styleName;
            return;
        }
        this.fullName = this.styleName;
    }

    public boolean isVariable() {
        return this.variationAxes != null;
    }

    public Typeface getVariationInstance(float[] fArr) {
        if (this.variationAxes == null) {
            throw new IllegalStateException("This typeface does not support variations.");
        }
        Preconditions.checkNotNull(fArr, "coordinates");
        Preconditions.checkArgument(fArr.length == this.variationAxes.size(), "The number of coordinates does not match with variation axes.");
        return new Typeface(nGetVariationInstance(this.nativeTypeface, fArr));
    }

    public List<VariationAxis> getVariationAxes() {
        List<VariationAxis> list = this.variationAxes;
        if (list != null) {
            return Collections.unmodifiableList(list);
        }
        return null;
    }

    public float[] getVariationCoordinates() {
        List<VariationAxis> list = this.variationAxes;
        if (list == null) {
            return null;
        }
        float[] fArr = new float[list.size()];
        nGetVariationCoordinates(this.nativeTypeface, fArr);
        return fArr;
    }

    public String getFamilyName() {
        return this.familyName;
    }

    public String getStyleName() {
        return this.styleName;
    }

    public String getFullName() {
        return this.fullName;
    }

    public TypeWeight getWeight() {
        return TypeWeight.valueOf(nGetWeight(this.nativeTypeface));
    }

    public TypeWidth getWidth() {
        return TypeWidth.valueOf(nGetWidth(this.nativeTypeface));
    }

    public TypeSlope getSlope() {
        return TypeSlope.valueOf(nGetSlope(this.nativeTypeface));
    }

    public byte[] getTableData(int i) {
        return nGetTableData(this.nativeTypeface, i);
    }

    int searchNameRecordIndex(int i) {
        return nSearchNameRecordIndex(this.nativeTypeface, i);
    }

    public int getUnitsPerEm() {
        return nGetUnitsPerEm(this.nativeTypeface);
    }

    public int getAscent() {
        return nGetAscent(this.nativeTypeface);
    }

    public int getDescent() {
        return nGetDescent(this.nativeTypeface);
    }

    public int getLeading() {
        return nGetLeading(this.nativeTypeface);
    }

    public int getGlyphCount() {
        return nGetGlyphCount(this.nativeTypeface);
    }

    public int getGlyphId(int i) {
        return nGetGlyphId(this.nativeTypeface, i);
    }

    public float getGlyphAdvance(int i, float f, boolean z) {
        return nGetGlyphAdvance(this.nativeTypeface, i, f, z);
    }

    public Path getGlyphPath(int i, float f, Matrix matrix) {
        float[] fArr;
        if (matrix != null) {
            fArr = new float[9];
            matrix.getValues(fArr);
        } else {
            fArr = null;
        }
        return nGetGlyphPath(this.nativeTypeface, i, f, fArr);
    }

    public Rect getBoundingBox() {
        Rect rect = new Rect();
        nGetBoundingBox(this.nativeTypeface, rect);
        return rect;
    }

    public int getUnderlinePosition() {
        return nGetUnderlinePosition(this.nativeTypeface);
    }

    public int getUnderlineThickness() {
        return nGetUnderlineThickness(this.nativeTypeface);
    }

    public int getStrikeoutPosition() {
        return nGetStrikeoutPosition(this.nativeTypeface);
    }

    public int getStrikeoutThickness() {
        return nGetStrikeoutThickness(this.nativeTypeface);
    }

    void dispose() {
        nDispose(this.nativeTypeface);
    }

    public String toString() {
        return "Typeface{familyName=" + getFamilyName() + ", styleName=" + getStyleName() + ", fullName=" + getFullName() + ", weight=" + getWeight() + ", width=" + getWidth() + ", slope=" + getSlope() + ", unitsPerEm=" + getUnitsPerEm() + ", ascent=" + getAscent() + ", descent=" + getDescent() + ", leading=" + getLeading() + ", glyphCount=" + getGlyphCount() + ", boundingBox=" + getBoundingBox().toString() + ", underlinePosition=" + getUnderlinePosition() + ", underlineThickness=" + getUnderlineThickness() + ", strikeoutPosition=" + getStrikeoutPosition() + ", strikeoutThickness=" + getStrikeoutThickness() + '}';
    }
}
