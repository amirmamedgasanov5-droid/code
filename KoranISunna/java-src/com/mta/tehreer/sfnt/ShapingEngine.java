package com.mta.tehreer.sfnt;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.Constants;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.util.Preconditions;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.Set;

/* loaded from: classes.dex */
public class ShapingEngine implements Disposable {
    private final Base base;
    long nativeEngine;

    private static native long nCreate();

    private static native void nDispose(long j);

    private static native int nGetLanguageTag(long j);

    private static native int nGetScriptDefaultDirection(int i);

    private static native int nGetScriptTag(long j);

    private static native int nGetShapingOrder(long j);

    private static native float nGetTypeSize(long j);

    private static native int nGetWritingDirection(long j);

    private static native void nSetLanguageTag(long j, int i);

    private static native void nSetOpenTypeFeatures(long j, int[] iArr, short[] sArr);

    private static native void nSetScriptTag(long j, int i);

    private static native void nSetShapingOrder(long j, int i);

    private static native void nSetTypeSize(long j, float f);

    private static native void nSetTypeface(long j, Typeface typeface);

    private static native void nSetWritingDirection(long j, int i);

    private static native void nShapeText(long j, long j2, String str, int i, int i2);

    static {
        JniBridge.loadLibrary();
    }

    private static final class Finalizable extends ShapingEngine {
        Finalizable(ShapingEngine shapingEngine) {
            super(shapingEngine);
        }

        @Override // com.mta.tehreer.sfnt.ShapingEngine, com.mta.tehreer.Disposable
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

    public static ShapingEngine finalizable(ShapingEngine shapingEngine) {
        if (shapingEngine.getClass() == ShapingEngine.class) {
            return new Finalizable(shapingEngine);
        }
        if (shapingEngine.getClass() == Finalizable.class) {
            return shapingEngine;
        }
        throw new IllegalArgumentException(Constants.EXCEPTION_SUBCLASS_NOT_SUPPORTED);
    }

    public static boolean isFinalizable(ShapingEngine shapingEngine) {
        return shapingEngine.getClass() == Finalizable.class;
    }

    public static WritingDirection getScriptDirection(int i) {
        return WritingDirection.valueOf(nGetScriptDefaultDirection(i));
    }

    private static class Base {
        Set<OpenTypeFeature> features;
        Typeface typeface;

        private Base() {
            this.typeface = null;
            this.features = Collections.emptySet();
        }
    }

    public ShapingEngine() {
        this.base = new Base();
        this.nativeEngine = nCreate();
    }

    ShapingEngine(ShapingEngine shapingEngine) {
        this.base = shapingEngine.base;
        this.nativeEngine = shapingEngine.nativeEngine;
    }

    public Typeface getTypeface() {
        return this.base.typeface;
    }

    public void setTypeface(Typeface typeface) {
        this.base.typeface = typeface;
        nSetTypeface(this.nativeEngine, typeface);
    }

    public float getTypeSize() {
        return nGetTypeSize(this.nativeEngine);
    }

    public void setTypeSize(float f) {
        Preconditions.checkArgument(f >= 0.0f, "The value of font size is negative");
        nSetTypeSize(this.nativeEngine, f);
    }

    public int getScriptTag() {
        return nGetScriptTag(this.nativeEngine);
    }

    public void setScriptTag(int i) {
        nSetScriptTag(this.nativeEngine, i);
    }

    public int getLanguageTag() {
        return nGetLanguageTag(this.nativeEngine);
    }

    public void setLanguageTag(int i) {
        nSetLanguageTag(this.nativeEngine, i);
    }

    public Set<OpenTypeFeature> getOpenTypeFeatures() {
        return Collections.unmodifiableSet(this.base.features);
    }

    public void setOpenTypeFeatures(Set<OpenTypeFeature> set) {
        Preconditions.checkNotNull(set);
        this.base.features = new LinkedHashSet(set);
        int size = set.size();
        int[] iArr = new int[size];
        short[] sArr = new short[size];
        int i = 0;
        for (OpenTypeFeature openTypeFeature : set) {
            iArr[i] = openTypeFeature.tag();
            sArr[i] = (short) openTypeFeature.value();
            i++;
        }
        nSetOpenTypeFeatures(this.nativeEngine, iArr, sArr);
    }

    public WritingDirection getWritingDirection() {
        return WritingDirection.valueOf(nGetWritingDirection(this.nativeEngine));
    }

    public void setWritingDirection(WritingDirection writingDirection) {
        nSetWritingDirection(this.nativeEngine, writingDirection.value);
    }

    public ShapingOrder getShapingOrder() {
        return ShapingOrder.valueOf(nGetShapingOrder(this.nativeEngine));
    }

    public void setShapingOrder(ShapingOrder shapingOrder) {
        nSetShapingOrder(this.nativeEngine, shapingOrder.value);
    }

    public ShapingResult shapeText(String str, int i, int i2) {
        if (this.base.typeface == null) {
            throw new IllegalStateException("Typeface has not been set");
        }
        Preconditions.checkNotNull(str, "text");
        Preconditions.checkArgument(i >= 0, "From Index: " + i);
        Preconditions.checkArgument(i2 <= str.length(), "To Index: " + i2 + ", Text Length: " + str.length());
        Preconditions.checkArgument(i2 >= i, "Bad Range: [" + i + ", " + i2 + ')');
        ShapingResult shapingResult = new ShapingResult();
        nShapeText(this.nativeEngine, shapingResult.nativeResult, str, i, i2);
        return shapingResult;
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeEngine);
    }

    public String toString() {
        return "ShapingEngine{typeface=" + getTypeface().toString() + ", typeSize=" + String.valueOf(getTypeSize()) + ", scriptTag=" + SfntTag.toString(getScriptTag()) + ", languageTag=" + SfntTag.toString(getLanguageTag()) + ", openTypeFeatures=" + getOpenTypeFeatures().toString() + ", writingDirection=" + getWritingDirection().toString() + ", shapingOrder=" + getShapingOrder().toString() + '}';
    }
}
