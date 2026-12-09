package com.mta.tehreer.internal.layout;

import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.util.Clusters;
import com.mta.tehreer.sfnt.WritingDirection;

/* loaded from: classes.dex */
public class IntrinsicRun {
    public final float ascent;
    public final byte bidiLevel;
    public final FloatList caretEdges;
    public final int charEnd;
    public final int charStart;
    public final int[] clusterMap;
    public final float descent;
    public final float[] glyphAdvances;
    public final int[] glyphIds;
    public final float[] glyphOffsets;
    public final boolean isBackward;
    public final float leading;
    public final float typeSize;
    public final Typeface typeface;
    public final WritingDirection writingDirection;

    public IntrinsicRun(int i, int i2, boolean z, byte b, WritingDirection writingDirection, Typeface typeface, float f, float f2, float f3, float f4, int[] iArr, float[] fArr, float[] fArr2, int[] iArr2, FloatList floatList) {
        this.charStart = i;
        this.charEnd = i2;
        this.isBackward = z;
        this.bidiLevel = b;
        this.writingDirection = writingDirection;
        this.typeface = typeface;
        this.typeSize = f;
        this.ascent = f2;
        this.descent = f3;
        this.leading = f4;
        this.glyphIds = iArr;
        this.glyphOffsets = fArr;
        this.glyphAdvances = fArr2;
        this.clusterMap = iArr2;
        this.caretEdges = floatList;
    }

    public boolean isVisuallyRTL() {
        return (this.bidiLevel & 1) == 1;
    }

    public int glyphCount() {
        return this.glyphIds.length;
    }

    public void loadGlyphRange(int i, int i2, int[] iArr) {
        int[] iArr2 = this.clusterMap;
        int i3 = this.charStart;
        Clusters.loadGlyphRange(iArr2, i - i3, i2 - i3, this.isBackward, this.glyphIds.length, iArr);
    }

    public int clusterStart(int i) {
        return Clusters.actualClusterStart(this.clusterMap, i - this.charStart) + this.charStart;
    }

    public int clusterEnd(int i) {
        return Clusters.actualClusterEnd(this.clusterMap, i - this.charStart) + this.charStart;
    }

    public float measureChars(int i, int i2) {
        CaretEdgeList caretEdgeList = new CaretEdgeList(this.caretEdges);
        int i3 = this.charStart;
        return caretEdgeList.distance(i - i3, i2 - i3, isVisuallyRTL());
    }
}
