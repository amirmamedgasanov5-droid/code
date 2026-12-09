package com.mta.tehreer.unicode;

import com.mta.tehreer.Disposable;
import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
class BidiMirrorLocator implements Disposable {
    long nativeBuffer;
    long nativeMirrorLocator = nCreate();

    private native long nCreate();

    private native void nDispose(long j);

    private native BidiPair nGetNextPair(long j);

    private native void nLoadLine(long j, long j2, long j3);

    static {
        JniBridge.loadLibrary();
    }

    public void loadLine(BidiLine bidiLine) {
        this.nativeBuffer = bidiLine.nativeBuffer;
        nLoadLine(this.nativeMirrorLocator, bidiLine.nativeLine, this.nativeBuffer);
    }

    public BidiPair nextPair() {
        return nGetNextPair(this.nativeMirrorLocator);
    }

    @Override // com.mta.tehreer.Disposable
    public void dispose() {
        nDispose(this.nativeMirrorLocator);
    }
}
