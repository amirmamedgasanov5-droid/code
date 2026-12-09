package com.mta.tehreer.font;

import android.content.res.AssetManager;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.util.Preconditions;
import java.io.File;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* loaded from: classes.dex */
public final class FontFile {
    private final Finalizer finalizer = new Finalizer();
    private List<Typeface> mTypefaces;
    long nativeFontFile;

    private static native long nCreateFromAsset(AssetManager assetManager, String str);

    private static native long nCreateFromPath(String str);

    private static native long nCreateFromStream(InputStream inputStream);

    private static native Typeface nCreateTypeface(long j, int i, int i2);

    private static native int nGetFaceCount(long j);

    private static native int nGetInstanceCount(Typeface typeface);

    private static native void nRelease(long j);

    private class Finalizer {
        private Finalizer() {
        }

        protected void finalize() throws Throwable {
            try {
                FontFile.this.release();
            } finally {
                super.finalize();
            }
        }
    }

    public FontFile(AssetManager assetManager, String str) {
        Preconditions.checkNotNull(assetManager, "assetManager");
        Preconditions.checkNotNull(str, "filePath");
        this.nativeFontFile = nCreateFromAsset(assetManager, str);
        if (this.nativeFontFile == 0) {
            throw new RuntimeException("Could not create typeface from specified asset");
        }
    }

    public FontFile(File file) {
        Preconditions.checkNotNull(file, "file");
        this.nativeFontFile = nCreateFromPath(file.getAbsolutePath());
        if (this.nativeFontFile == 0) {
            throw new RuntimeException("Could not create typeface from specified file");
        }
    }

    public FontFile(InputStream inputStream) {
        Preconditions.checkNotNull(inputStream, "stream");
        this.nativeFontFile = nCreateFromStream(inputStream);
        if (this.nativeFontFile == 0) {
            throw new RuntimeException("Could not create typeface from specified stream");
        }
    }

    private void loadTypefaces() {
        ArrayList arrayList = new ArrayList();
        int nGetFaceCount = nGetFaceCount(this.nativeFontFile);
        for (int i = 0; i < nGetFaceCount; i++) {
            Typeface nCreateTypeface = nCreateTypeface(this.nativeFontFile, i, 0);
            int size = arrayList.size();
            int nGetInstanceCount = nGetInstanceCount(nCreateTypeface);
            arrayList.add(nCreateTypeface);
            for (int i2 = 1; i2 < nGetInstanceCount; i2++) {
                Typeface nCreateTypeface2 = nCreateTypeface(this.nativeFontFile, i, i2);
                float[] variationCoordinates = nCreateTypeface2.getVariationCoordinates();
                if (variationCoordinates != null) {
                    for (int size2 = arrayList.size() - 1; size2 >= size; size2--) {
                        if (Arrays.equals(variationCoordinates, ((Typeface) arrayList.get(size2)).getVariationCoordinates())) {
                            arrayList.remove(size2);
                        }
                    }
                }
                arrayList.add(nCreateTypeface2);
            }
        }
        this.mTypefaces = arrayList;
    }

    public List<Typeface> getTypefaces() {
        if (this.mTypefaces == null) {
            synchronized (this) {
                if (this.mTypefaces == null) {
                    loadTypefaces();
                }
            }
        }
        return this.mTypefaces;
    }

    void release() {
        nRelease(this.nativeFontFile);
    }
}
