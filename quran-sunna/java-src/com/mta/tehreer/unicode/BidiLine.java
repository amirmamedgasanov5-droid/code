package com.mta.tehreer.unicode;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.internal.Constants;
import com.mta.tehreer.internal.Description;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.util.Preconditions;
import java.util.AbstractList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* loaded from: classes.dex */
public class BidiLine implements Disposable {
    long nativeBuffer;
    long nativeLine;

    private static native void nDispose(long j);

    private static native int nGetCharEnd(long j);

    private static native int nGetCharStart(long j);

    /* JADX INFO: Access modifiers changed from: private */
    public static native int nGetRunCount(long j);

    /* JADX INFO: Access modifiers changed from: private */
    public static native BidiRun nGetVisualRun(long j, int i);

    static {
        JniBridge.loadLibrary();
    }

    private static final class Finalizable extends BidiLine {
        Finalizable(BidiLine bidiLine) {
            super(bidiLine);
        }

        @Override // com.mta.tehreer.unicode.BidiLine, com.mta.tehreer.Disposable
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

    public static BidiLine finalizable(BidiLine bidiLine) {
        if (bidiLine.getClass() == BidiLine.class) {
            return new Finalizable(bidiLine);
        }
        if (bidiLine.getClass() == Finalizable.class) {
            return bidiLine;
        }
        throw new IllegalArgumentException(Constants.EXCEPTION_SUBCLASS_NOT_SUPPORTED);
    }

    public static boolean isFinalizable(BidiLine bidiLine) {
        return bidiLine.getClass() == Finalizable.class;
    }

    BidiLine(long j, long j2) {
        this.nativeBuffer = BidiBuffer.retain(j);
        this.nativeLine = j2;
    }

    BidiLine(BidiLine bidiLine) {
        this.nativeBuffer = bidiLine.nativeBuffer;
        this.nativeLine = bidiLine.nativeLine;
    }

    public int getCharStart() {
        return nGetCharStart(this.nativeLine);
    }

    public int getCharEnd() {
        return nGetCharEnd(this.nativeLine);
    }

    public List<BidiRun> getVisualRuns() {
        return new RunList();
    }

    public Iterable<BidiPair> getMirroringPairs() {
        return new MirrorIterable();
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeLine);
        BidiBuffer.release(this.nativeBuffer);
    }

    public String toString() {
        return "BidiLine{charStart=" + getCharStart() + ", charEnd=" + getCharEnd() + ", visualRuns=" + Description.forIterable(getVisualRuns()) + ", mirroringPairs=" + Description.forIterable(getMirroringPairs()) + "}";
    }

    private class RunList extends AbstractList<BidiRun> {
        int size;

        private RunList() {
            this.size = BidiLine.nGetRunCount(BidiLine.this.nativeLine);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public int size() {
            return this.size;
        }

        @Override // java.util.AbstractList, java.util.List
        public BidiRun get(int i) {
            Preconditions.checkElementIndex(i, this.size);
            return BidiLine.nGetVisualRun(BidiLine.this.nativeLine, i);
        }
    }

    private class MirrorIterator implements Iterator<BidiPair> {
        BidiMirrorLocator locator = new BidiMirrorLocator();
        BidiPair pair;

        MirrorIterator() {
            this.locator.loadLine(BidiLine.this);
            this.pair = this.locator.nextPair();
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.pair != null;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public BidiPair next() {
            BidiPair bidiPair = this.pair;
            if (bidiPair == null) {
                throw new NoSuchElementException();
            }
            this.pair = this.locator.nextPair();
            return bidiPair;
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }

        protected void finalize() throws Throwable {
            try {
                this.locator.dispose();
            } finally {
                super.finalize();
            }
        }
    }

    private class MirrorIterable implements Iterable<BidiPair> {
        private MirrorIterable() {
        }

        @Override // java.lang.Iterable
        public Iterator<BidiPair> iterator() {
            return BidiLine.this.new MirrorIterator();
        }
    }
}
