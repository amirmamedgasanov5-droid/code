package com.mta.tehreer.graphics;

import android.graphics.Bitmap;
import android.graphics.Path;
import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
class Glyph {
    private final int glyphId;
    private Bitmap mBitmap;
    private int mLeftSideBearing;
    private Path mPath;
    private int mTopSideBearing;
    private long nativeOutline;

    private static native void nDisposeOutline(long j);

    static {
        JniBridge.loadLibrary();
    }

    public Glyph(int i) {
        this.glyphId = i;
    }

    public int glyphId() {
        return this.glyphId;
    }

    public int leftSideBearing() {
        return this.mLeftSideBearing;
    }

    public int topSideBearing() {
        return this.mTopSideBearing;
    }

    public int rightSideBearing() {
        int i = this.mLeftSideBearing;
        Bitmap bitmap = this.mBitmap;
        return i + (bitmap != null ? bitmap.getWidth() : 0);
    }

    public int bottomSideBearing() {
        int i = this.mTopSideBearing;
        Bitmap bitmap = this.mBitmap;
        return i + (bitmap != null ? bitmap.getHeight() : 0);
    }

    public Bitmap bitmap() {
        return this.mBitmap;
    }

    public Path path() {
        return this.mPath;
    }

    public boolean containsOutline() {
        return this.nativeOutline != 0;
    }

    private void ownBitmap(Bitmap bitmap, int i, int i2) {
        Bitmap bitmap2 = this.mBitmap;
        if (bitmap2 != null && !bitmap2.isRecycled()) {
            this.mBitmap.recycle();
        }
        this.mBitmap = bitmap;
        this.mLeftSideBearing = i;
        this.mTopSideBearing = i2;
    }

    private void ownPath(Path path) {
        this.mPath = path;
    }

    private void ownOutline(long j) {
        long j2 = this.nativeOutline;
        if (j2 != 0) {
            nDisposeOutline(j2);
        }
        this.nativeOutline = j;
    }

    protected void finalize() throws Throwable {
        try {
            if (this.nativeOutline != 0) {
                nDisposeOutline(this.nativeOutline);
                this.nativeOutline = 0L;
            }
        } finally {
            super.finalize();
        }
    }
}
