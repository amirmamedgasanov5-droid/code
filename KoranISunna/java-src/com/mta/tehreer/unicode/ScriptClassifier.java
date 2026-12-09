package com.mta.tehreer.unicode;

import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.internal.JniBridge;
import com.mta.tehreer.internal.collections.JByteArrayIntList;
import com.mta.tehreer.internal.util.Preconditions;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* loaded from: classes.dex */
public class ScriptClassifier {
    private final byte[] scripts;
    private final String text;

    private static native void nClassify(String str, byte[] bArr);

    static {
        JniBridge.loadLibrary();
    }

    public ScriptClassifier(String str) {
        Preconditions.checkNotNull(str, "text");
        this.text = str;
        this.scripts = new byte[str.length()];
        nClassify(str, this.scripts);
    }

    public String getText() {
        return this.text;
    }

    public IntList getCharScripts() {
        byte[] bArr = this.scripts;
        return new JByteArrayIntList(bArr, 0, bArr.length);
    }

    public Iterable<ScriptRun> getScriptRuns() {
        return getScriptRuns(0, this.scripts.length);
    }

    private void checkSubRange(int i, int i2) {
        Preconditions.checkArgument(i >= 0, "Char Start: " + i);
        Preconditions.checkArgument(i2 <= this.text.length(), "Char End: " + i2 + ", Text Length: " + this.text.length());
        Preconditions.checkArgument(i2 > i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    public Iterable<ScriptRun> getScriptRuns(int i, int i2) {
        checkSubRange(i, i2);
        return new RunIterable(this.scripts, i, i2);
    }

    private static class RunIterator implements Iterator<ScriptRun> {
        final int end;
        int index;
        final byte[] scripts;

        RunIterator(byte[] bArr, int i, int i2) {
            this.scripts = bArr;
            this.end = i2;
            this.index = i;
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.index != this.end;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.util.Iterator
        public ScriptRun next() {
            int i = this.index;
            if (i == this.end) {
                throw new NoSuchElementException();
            }
            byte b = this.scripts[i];
            int i2 = i + 1;
            while (true) {
                this.index = i2;
                int i3 = this.index;
                if (i3 >= this.end || this.scripts[i3] != b) {
                    break;
                }
                i2 = i3 + 1;
            }
            return new ScriptRun(i, this.index, b);
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }

    private static class RunIterable implements Iterable<ScriptRun> {
        final int end;
        final byte[] scripts;
        final int start;

        RunIterable(byte[] bArr, int i, int i2) {
            this.scripts = bArr;
            this.start = i;
            this.end = i2;
        }

        @Override // java.lang.Iterable
        public Iterator<ScriptRun> iterator() {
            return new RunIterator(this.scripts, this.start, this.end);
        }
    }
}
