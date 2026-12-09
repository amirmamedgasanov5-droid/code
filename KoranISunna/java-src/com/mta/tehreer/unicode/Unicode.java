package com.mta.tehreer.unicode;

import com.mta.tehreer.internal.JniBridge;

/* loaded from: classes.dex */
class Unicode {
    static native int getCodePointBidiClass(int i);

    static native int getCodePointGeneralCategory(int i);

    static native int getCodePointMirror(int i);

    static native int getCodePointScript(int i);

    static native int getScriptOpenTypeTag(int i);

    static {
        JniBridge.loadLibrary();
    }

    private Unicode() {
    }
}
