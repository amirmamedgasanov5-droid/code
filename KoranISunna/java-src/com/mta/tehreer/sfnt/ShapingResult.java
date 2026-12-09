package com.mta.tehreer.sfnt;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.collections.PointList;
import com.mta.tehreer.internal.Constants;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.collections.Int32BufferFloatList;
import com.mta.tehreer.internal.collections.Int32BufferPointList;
import com.mta.tehreer.internal.collections.UInt16BufferIntList;
import com.mta.tehreer.internal.collections.UIntPtrBufferIntList;

/* loaded from: classes.dex */
public class ShapingResult implements Disposable {
    long nativeResult;

    private static native long nCreate();

    private static native void nDispose(long j);

    private static native void nGetCaretEdges(long j, boolean[] zArr, float[] fArr);

    private static native int nGetCharCount(long j);

    private static native int nGetCharEnd(long j);

    private static native int nGetCharStart(long j);

    private static native long nGetClusterMapPtr(long j);

    private static native long nGetGlyphAdvancesPtr(long j);

    private static native int nGetGlyphCount(long j);

    private static native long nGetGlyphIdsPtr(long j);

    private static native long nGetGlyphOffsetsPtr(long j);

    private static native float nGetSizeByEm(long j);

    private static native boolean nIsBackward(long j);

    static {
        JniBridge.loadLibrary();
    }

    private static final class Finalizable extends ShapingResult {
        Finalizable(ShapingResult shapingResult) {
            super(shapingResult);
        }

        @Override // com.mta.tehreer.sfnt.ShapingResult, com.mta.tehreer.Disposable
        public void dispose() {
            throw new UnsupportedOperationException(Constants.EXCEPTION_FINALIZABLE_OBJECT);
        }

        protected void finalize() throws Throwable {
            try {
                super.dispose();
            } finally {
                super.finalize();
            }
        }
    }

    public static ShapingResult finalizable(ShapingResult shapingResult) {
        if (shapingResult.getClass() == ShapingResult.class) {
            return new Finalizable(shapingResult);
        }
        if (shapingResult.getClass() == Finalizable.class) {
            return shapingResult;
        }
        throw new IllegalArgumentException(Constants.EXCEPTION_SUBCLASS_NOT_SUPPORTED);
    }

    public static boolean isFinalizable(ShapingResult shapingResult) {
        return shapingResult.getClass() == Finalizable.class;
    }

    ShapingResult() {
        this.nativeResult = nCreate();
    }

    ShapingResult(ShapingResult shapingResult) {
        this.nativeResult = shapingResult.nativeResult;
    }

    public boolean isBackward() {
        return nIsBackward(this.nativeResult);
    }

    public int getCharStart() {
        return nGetCharStart(this.nativeResult);
    }

    public int getCharEnd() {
        return nGetCharEnd(this.nativeResult);
    }

    private int getCharCount() {
        return nGetCharCount(this.nativeResult);
    }

    public int getGlyphCount() {
        return nGetGlyphCount(this.nativeResult);
    }

    public IntList getGlyphIds() {
        return new UInt16BufferIntList(this, nGetGlyphIdsPtr(this.nativeResult), nGetGlyphCount(this.nativeResult));
    }

    public PointList getGlyphOffsets() {
        return new Int32BufferPointList(this, nGetGlyphOffsetsPtr(this.nativeResult), nGetGlyphCount(this.nativeResult), nGetSizeByEm(this.nativeResult));
    }

    public FloatList getGlyphAdvances() {
        return new Int32BufferFloatList(this, nGetGlyphAdvancesPtr(this.nativeResult), nGetGlyphCount(this.nativeResult), nGetSizeByEm(this.nativeResult));
    }

    public IntList getClusterMap() {
        long nGetClusterMapPtr = nGetClusterMapPtr(this.nativeResult);
        return new UIntPtrBufferIntList(this, nGetClusterMapPtr, nGetClusterMapPtr != 0 ? nGetCharCount(this.nativeResult) : 0);
    }

    public FloatList getCaretEdges() {
        return getCaretEdges(null);
    }

    public FloatList getCaretEdges(boolean[] zArr) {
        int charCount = getCharCount();
        if (zArr != null && zArr.length < charCount) {
            throw new IllegalArgumentException("The length of caret stops array must be at least the represented character count");
        }
        float[] fArr = new float[charCount + 1];
        nGetCaretEdges(this.nativeResult, zArr, fArr);
        return FloatList.of(fArr);
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeResult);
    }

    public String toString() {
        return "ShapingResult{isBackward=" + Boolean.toString(isBackward()) + ", charStart=" + getCharStart() + ", charEnd=" + getCharEnd() + ", glyphCount=" + getGlyphCount() + ", glyphIds=" + getGlyphIds().toString() + ", glyphOffsets=" + getGlyphOffsets().toString() + ", glyphAdvances=" + getGlyphAdvances().toString() + ", clusterMap=" + getClusterMap().toString() + "}";
    }
}
