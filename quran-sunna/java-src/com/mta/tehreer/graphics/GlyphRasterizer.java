package com.mta.tehreer.graphics;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
final class GlyphRasterizer implements Disposable {
    public static final int LINECAP_BUTT = 0;
    public static final int LINECAP_ROUND = 1;
    public static final int LINECAP_SQUARE = 2;
    public static final int LINEJOIN_BEVEL = 1;
    public static final int LINEJOIN_MITER = 2;
    public static final int LINEJOIN_MITER_FIXED = 3;
    public static final int LINEJOIN_MITER_VARIABLE = 2;
    public static final int LINEJOIN_ROUND = 0;
    long nativeRasterizer;

    private static native long nCreate(long j, int i, int i2, int i3, int i4, int i5, int i6);

    private static native void nDispose(long j);

    private static native void nLoadBitmap(long j, Glyph glyph);

    private static native void nLoadOutline(long j, Glyph glyph);

    private static native void nLoadPath(long j, Glyph glyph);

    private static native Glyph nStrokeGlyph(long j, Glyph glyph, int i, int i2, int i3, int i4);

    static {
        JniBridge.loadLibrary();
    }

    GlyphRasterizer(GlyphStrike glyphStrike) {
        this.nativeRasterizer = nCreate(glyphStrike.typeface.nativeTypeface, glyphStrike.pixelWidth, glyphStrike.pixelHeight, 65536, -glyphStrike.skewX, 0, 65536);
    }

    void loadBitmap(Glyph glyph) {
        nLoadBitmap(this.nativeRasterizer, glyph);
    }

    void loadOutline(Glyph glyph) {
        nLoadOutline(this.nativeRasterizer, glyph);
    }

    void loadPath(Glyph glyph) {
        nLoadPath(this.nativeRasterizer, glyph);
    }

    Glyph strokeGlyph(Glyph glyph, int i, int i2, int i3, int i4) {
        return nStrokeGlyph(this.nativeRasterizer, glyph, i, i2, i3, i4);
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeRasterizer);
    }
}
