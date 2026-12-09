package com.mta.tehreer.layout.style;

import android.text.TextPaint;
import android.text.style.MetricAffectingSpan;
import com.mta.tehreer.graphics.Typeface;

/* loaded from: classes.dex */
public class TypefaceSpan extends MetricAffectingSpan {
    private final Typeface typeface;

    @Override // android.text.style.CharacterStyle
    public void updateDrawState(TextPaint textPaint) {
    }

    @Override // android.text.style.MetricAffectingSpan
    public void updateMeasureState(TextPaint textPaint) {
    }

    public TypefaceSpan(Typeface typeface) {
        this.typeface = typeface;
    }

    public Typeface getTypeface() {
        return this.typeface;
    }
}
