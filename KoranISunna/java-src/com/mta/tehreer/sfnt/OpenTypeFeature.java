package com.mta.tehreer.sfnt;

/* loaded from: classes.dex */
public final class OpenTypeFeature {
    private final int tag;
    private final int value;

    public static OpenTypeFeature of(int i, int i2) {
        return new OpenTypeFeature(i, i2);
    }

    private OpenTypeFeature(int i, int i2) {
        this.tag = i;
        this.value = i2;
    }

    public int tag() {
        return this.tag;
    }

    public int value() {
        return this.value;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        OpenTypeFeature openTypeFeature = (OpenTypeFeature) obj;
        return this.tag == openTypeFeature.tag && this.value == openTypeFeature.value;
    }

    public int hashCode() {
        return (this.tag * 31) + this.value;
    }
}
