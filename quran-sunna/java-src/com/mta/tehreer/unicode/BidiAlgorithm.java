package com.mta.tehreer.unicode;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.Constants;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.collections.UInt8BufferIntList;
import com.mta.tehreer.internal.util.Preconditions;

/* loaded from: classes.dex */
public class BidiAlgorithm implements Disposable {
    public static final byte MAX_LEVEL = 125;
    long nativeAlgorithm;
    long nativeBuffer;
    private final String text;

    private static native long nCreate(long j);

    private static native long nCreateParagraph(long j, int i, int i2, int i3);

    private static native void nDispose(long j);

    private static native long nGetCharBidiClassesPtr(long j);

    private static native int nGetParagraphBoundary(long j, int i, int i2);

    static {
        JniBridge.loadLibrary();
    }

    private static final class Finalizable extends BidiAlgorithm {
        Finalizable(BidiAlgorithm bidiAlgorithm) {
            super(bidiAlgorithm);
        }

        @Override // com.mta.tehreer.unicode.BidiAlgorithm, com.mta.tehreer.Disposable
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

    public static BidiAlgorithm finalizable(BidiAlgorithm bidiAlgorithm) {
        if (bidiAlgorithm.getClass() == BidiAlgorithm.class) {
            return new Finalizable(bidiAlgorithm);
        }
        if (bidiAlgorithm.getClass() == Finalizable.class) {
            return bidiAlgorithm;
        }
        throw new IllegalArgumentException(Constants.EXCEPTION_SUBCLASS_NOT_SUPPORTED);
    }

    public static boolean isFinalizable(BidiAlgorithm bidiAlgorithm) {
        return bidiAlgorithm.getClass() == Finalizable.class;
    }

    public BidiAlgorithm(String str) {
        Preconditions.checkNotNull(str, "text");
        Preconditions.checkArgument(str.length() > 0, "Text is empty");
        this.nativeBuffer = BidiBuffer.create(str);
        this.nativeAlgorithm = nCreate(this.nativeBuffer);
        this.text = str;
    }

    BidiAlgorithm(BidiAlgorithm bidiAlgorithm) {
        this.nativeBuffer = bidiAlgorithm.nativeBuffer;
        this.nativeAlgorithm = bidiAlgorithm.nativeAlgorithm;
        this.text = bidiAlgorithm.text;
    }

    private void checkSubRange(int i, int i2) {
        Preconditions.checkArgument(i >= 0, "Char Start: " + i);
        Preconditions.checkArgument(i2 <= this.text.length(), "Char End: " + i2 + ", Text Length: " + this.text.length());
        Preconditions.checkArgument(i2 > i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    public IntList getCharBidiClasses() {
        return new UInt8BufferIntList(this, nGetCharBidiClassesPtr(this.nativeAlgorithm), this.text.length());
    }

    public int getParagraphBoundary(int i, int i2) {
        checkSubRange(i, i2);
        return nGetParagraphBoundary(this.nativeAlgorithm, i, i2);
    }

    public BidiParagraph createParagraph(int i, int i2, BaseDirection baseDirection) {
        checkSubRange(i, i2);
        return new BidiParagraph(this.nativeBuffer, nCreateParagraph(this.nativeAlgorithm, i, i2, baseDirection.value));
    }

    public BidiParagraph createParagraph(int i, int i2, byte b) {
        checkSubRange(i, i2);
        Preconditions.checkArgument(b >= 0 && b <= 125, "Base Level: " + ((int) b));
        return new BidiParagraph(this.nativeBuffer, nCreateParagraph(this.nativeAlgorithm, i, i2, b));
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeAlgorithm);
        BidiBuffer.release(this.nativeBuffer);
    }

    public String toString() {
        return "BidiAlgorithm{text=" + this.text + ", charBidiClasses=" + getCharBidiClasses().toString() + "}";
    }
}
