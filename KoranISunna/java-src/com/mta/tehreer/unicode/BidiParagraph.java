package com.mta.tehreer.unicode;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.collections.ByteList;
import com.mta.tehreer.internal.Constants;
import com.mta.tehreer.internal.Description;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.collections.Int8BufferByteList;
import com.mta.tehreer.internal.util.Preconditions;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* loaded from: classes.dex */
public class BidiParagraph implements Disposable {
    long nativeBuffer;
    long nativeParagraph;

    private static native long nCreateLine(long j, int i, int i2);

    private static native void nDispose(long j);

    private static native byte nGetBaseLevel(long j);

    private static native int nGetCharCount(long j);

    private static native int nGetCharEnd(long j);

    private static native int nGetCharStart(long j);

    private static native long nGetLevelsPtr(long j);

    /* JADX INFO: Access modifiers changed from: private */
    public static native BidiRun nGetOnwardRun(long j, int i);

    static {
        JniBridge.loadLibrary();
    }

    private static final class Finalizable extends BidiParagraph {
        Finalizable(BidiParagraph bidiParagraph) {
            super(bidiParagraph);
        }

        @Override // com.mta.tehreer.unicode.BidiParagraph, com.mta.tehreer.Disposable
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

    public static BidiParagraph finalizable(BidiParagraph bidiParagraph) {
        if (bidiParagraph.getClass() == BidiParagraph.class) {
            return new Finalizable(bidiParagraph);
        }
        if (bidiParagraph.getClass() == Finalizable.class) {
            return bidiParagraph;
        }
        throw new IllegalArgumentException(Constants.EXCEPTION_SUBCLASS_NOT_SUPPORTED);
    }

    public static boolean isFinalizable(BidiParagraph bidiParagraph) {
        return bidiParagraph.getClass() == Finalizable.class;
    }

    BidiParagraph(long j, long j2) {
        this.nativeBuffer = BidiBuffer.retain(j);
        this.nativeParagraph = j2;
    }

    BidiParagraph(BidiParagraph bidiParagraph) {
        this.nativeBuffer = bidiParagraph.nativeBuffer;
        this.nativeParagraph = bidiParagraph.nativeParagraph;
    }

    public int getCharStart() {
        return nGetCharStart(this.nativeParagraph);
    }

    public int getCharEnd() {
        return nGetCharEnd(this.nativeParagraph);
    }

    public byte getBaseLevel() {
        return nGetBaseLevel(this.nativeParagraph);
    }

    public ByteList getCharLevels() {
        return new Int8BufferByteList(this, nGetLevelsPtr(this.nativeParagraph), nGetCharCount(this.nativeParagraph));
    }

    public Iterable<BidiRun> getLogicalRuns() {
        return new RunIterable();
    }

    private void checkSubRange(int i, int i2) {
        int charStart = getCharStart();
        int charEnd = getCharEnd();
        Preconditions.checkArgument(i >= charStart, "Char Start: " + i + ", Paragraph Range: [" + charStart + ", " + charEnd + ')');
        Preconditions.checkArgument(i2 <= charEnd, "Char End: " + i2 + ", Paragraph Range: [" + charStart + ", " + charEnd + ')');
        Preconditions.checkArgument(i2 > i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    public BidiLine createLine(int i, int i2) {
        checkSubRange(i, i2);
        return new BidiLine(this.nativeBuffer, nCreateLine(this.nativeParagraph, i, i2));
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeParagraph);
        BidiBuffer.release(this.nativeBuffer);
    }

    public String toString() {
        return "BidiParagraph{charStart=" + getCharStart() + ", charEnd=" + getCharEnd() + ", baseLevel=" + ((int) getBaseLevel()) + ", charLevels=" + Description.forByteList(getCharLevels()) + ", logicalRuns=" + Description.forIterable(getLogicalRuns()) + "}";
    }

    private class RunIterator implements Iterator<BidiRun> {
        BidiRun run;

        RunIterator() {
            this.run = BidiParagraph.nGetOnwardRun(BidiParagraph.this.nativeParagraph, BidiParagraph.this.getCharStart());
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.run != null;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public BidiRun next() {
            BidiRun bidiRun = this.run;
            if (bidiRun != null) {
                this.run = BidiParagraph.nGetOnwardRun(BidiParagraph.this.nativeParagraph, bidiRun.charEnd);
                return bidiRun;
            }
            throw new NoSuchElementException();
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }

    private class RunIterable implements Iterable<BidiRun> {
        private RunIterable() {
        }

        @Override // java.lang.Iterable
        public Iterator<BidiRun> iterator() {
            return BidiParagraph.this.new RunIterator();
        }
    }
}
