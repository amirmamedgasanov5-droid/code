package com.mta.tehreer.internal;

/* loaded from: classes.dex */
public class JniBridge {
    private static boolean loaded = false;

    public static void loadLibrary() {
        if (loaded) {
            return;
        }
        synchronized (JniBridge.class) {
            if (!loaded) {
                System.loadLibrary("tehreerjni");
                loaded = true;
            }
        }
    }

    private JniBridge() {
    }
}
