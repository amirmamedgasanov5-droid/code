package com.mta.tehreer.font;

import com.mta.tehreer.internal.util.Preconditions;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes.dex */
public final class VariationAxis {
    public static final int FLAG_HIDDEN_AXIS = 1;
    private final float defaultValue;
    private final int flags;
    private final float maxValue;
    private final float minValue;
    private final String name;
    private final int tag;

    @Retention(RetentionPolicy.SOURCE)
    public @interface Flags {
    }

    public static VariationAxis of(int i, String str, int i2, float f, float f2, float f3) {
        Preconditions.checkNotNull(str, "name");
        return new VariationAxis(i, str, i2, f, f2, f3);
    }

    private VariationAxis(int i, String str, int i2, float f, float f2, float f3) {
        this.tag = i;
        this.name = str;
        this.flags = i2;
        this.defaultValue = f;
        this.minValue = f2;
        this.maxValue = f3;
    }

    public int tag() {
        return this.tag;
    }

    public String name() {
        return this.name;
    }

    public int flags() {
        return this.flags;
    }

    public float defaultValue() {
        return this.defaultValue;
    }

    public float minValue() {
        return this.minValue;
    }

    public float maxValue() {
        return this.maxValue;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        VariationAxis variationAxis = (VariationAxis) obj;
        return this.tag == variationAxis.tag && this.name.equals(variationAxis.name) && this.flags == variationAxis.flags && Float.compare(variationAxis.defaultValue, this.defaultValue) == 0 && Float.compare(variationAxis.minValue, this.minValue) == 0 && Float.compare(variationAxis.maxValue, this.maxValue) == 0;
    }

    public int hashCode() {
        return (((((((((this.tag * 31) + this.name.hashCode()) * 31) + this.flags) * 31) + Float.floatToIntBits(this.defaultValue)) * 31) + Float.floatToIntBits(this.minValue)) * 31) + Float.floatToIntBits(this.maxValue);
    }
}
