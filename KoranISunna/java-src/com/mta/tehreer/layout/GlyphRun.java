package com.mta.tehreer.layout;

import android.graphics.Canvas;
import android.graphics.RectF;
import android.text.style.ForegroundColorSpan;
import android.text.style.ReplacementSpan;
import android.text.style.ScaleXSpan;
import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.collections.PointList;
import com.mta.tehreer.graphics.Renderer;
import com.mta.tehreer.graphics.Typeface;
import com.mta.tehreer.internal.layout.CaretEdgeList;
import com.mta.tehreer.internal.layout.ClusterRange;
import com.mta.tehreer.internal.util.Clusters;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.sfnt.WritingDirection;
import java.util.List;

/* loaded from: classes.dex */
public class GlyphRun {
    private final float ascent;
    private final byte bidiLevel;
    private final CaretEdgeList caretEdges;
    private final int charEnd;
    private final int charStart;
    private final IntList clusterMap;
    private final float descent;
    private final int endExtraLength;
    private final FloatList glyphAdvances;
    private final IntList glyphIds;
    private final PointList glyphOffsets;
    private final boolean isBackward;
    private final float leading;
    private float originX;
    private float originY;
    private final List<Object> spans;
    private final int startExtraLength;
    private final float typeSize;
    private final Typeface typeface;
    private final WritingDirection writingDirection;

    GlyphRun(int i, int i2, int i3, int i4, List<Object> list, boolean z, byte b, WritingDirection writingDirection, Typeface typeface, float f, float f2, float f3, float f4, IntList intList, PointList pointList, FloatList floatList, IntList intList2, CaretEdgeList caretEdgeList) {
        this.charStart = i;
        this.charEnd = i2;
        this.startExtraLength = i3;
        this.endExtraLength = i4;
        this.spans = list;
        this.isBackward = z;
        this.writingDirection = writingDirection;
        this.bidiLevel = b;
        this.typeface = typeface;
        this.typeSize = f;
        this.ascent = f2;
        this.descent = f3;
        this.leading = f4;
        this.glyphIds = intList;
        this.glyphOffsets = pointList;
        this.glyphAdvances = floatList;
        this.clusterMap = intList2;
        this.caretEdges = caretEdgeList;
    }

    GlyphRun(GlyphRun glyphRun) {
        this.charStart = glyphRun.charStart;
        this.charEnd = glyphRun.charEnd;
        this.startExtraLength = glyphRun.startExtraLength;
        this.endExtraLength = glyphRun.endExtraLength;
        this.spans = glyphRun.spans;
        this.isBackward = glyphRun.isBackward;
        this.bidiLevel = glyphRun.bidiLevel;
        this.writingDirection = glyphRun.writingDirection;
        this.typeface = glyphRun.typeface;
        this.typeSize = glyphRun.typeSize;
        this.ascent = glyphRun.ascent;
        this.descent = glyphRun.descent;
        this.leading = glyphRun.leading;
        this.glyphIds = glyphRun.glyphIds;
        this.glyphOffsets = glyphRun.glyphOffsets;
        this.glyphAdvances = glyphRun.glyphAdvances;
        this.clusterMap = glyphRun.clusterMap;
        this.caretEdges = glyphRun.caretEdges;
        this.originX = glyphRun.originX;
        this.originY = glyphRun.originY;
    }

    private void checkCharIndex(int i) {
        Preconditions.checkArgument(i >= this.charStart && i < this.charEnd, "Char Index: " + i + ", Run Range: [" + this.charStart + ", " + this.charEnd + ')');
    }

    private void checkGlyphRange(int i, int i2) {
        int size = this.glyphIds.size();
        Preconditions.checkArgument(i >= 0, "Glyph Start: " + i);
        Preconditions.checkArgument(i2 <= size, "Glyph End: " + i2 + ", Glyph Count: " + size);
        Preconditions.checkArgument(i2 >= i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    List<Object> getSpans() {
        return this.spans;
    }

    public int getCharStart() {
        return this.charStart;
    }

    public int getCharEnd() {
        return this.charEnd;
    }

    public int getStartExtraLength() {
        return this.startExtraLength;
    }

    public int getEndExtraLength() {
        return this.endExtraLength;
    }

    public byte getBidiLevel() {
        return this.bidiLevel;
    }

    public Typeface getTypeface() {
        return this.typeface;
    }

    public float getTypeSize() {
        return this.typeSize;
    }

    public WritingDirection getWritingDirection() {
        return this.writingDirection;
    }

    private boolean isVisuallyRTL() {
        return (this.bidiLevel & 1) == 1;
    }

    public int getGlyphCount() {
        return this.glyphIds.size();
    }

    public IntList getGlyphIds() {
        return this.glyphIds;
    }

    public PointList getGlyphOffsets() {
        return this.glyphOffsets;
    }

    public FloatList getGlyphAdvances() {
        return this.glyphAdvances;
    }

    public IntList getClusterMap() {
        return this.clusterMap;
    }

    public float getOriginX() {
        return this.originX;
    }

    void setOriginX(float f) {
        this.originX = f;
    }

    public float getOriginY() {
        return this.originY;
    }

    void setOriginY(float f) {
        this.originY = f;
    }

    public float getAscent() {
        return this.ascent;
    }

    public float getDescent() {
        return this.descent;
    }

    public float getLeading() {
        return this.leading;
    }

    public float getWidth() {
        int i = this.startExtraLength;
        return this.caretEdges.distance(i, (this.charEnd - this.charStart) + i, isVisuallyRTL());
    }

    public float getHeight() {
        return this.ascent + this.descent + this.leading;
    }

    public int getActualClusterStart(int i) {
        checkCharIndex(i);
        int i2 = this.charStart - this.startExtraLength;
        return Clusters.actualClusterStart(this.clusterMap, i - i2) + i2;
    }

    public int getActualClusterEnd(int i) {
        checkCharIndex(i);
        int i2 = this.charStart - this.startExtraLength;
        return Clusters.actualClusterEnd(this.clusterMap, i - i2) + i2;
    }

    public int getLeadingGlyphIndex(int i) {
        checkCharIndex(i);
        return Clusters.leadingGlyphIndex(this.clusterMap, i - (this.charStart - this.startExtraLength), this.isBackward, this.glyphIds.size());
    }

    public int getTrailingGlyphIndex(int i) {
        checkCharIndex(i);
        return Clusters.trailingGlyphIndex(this.clusterMap, i - (this.charStart - this.startExtraLength), this.isBackward, this.glyphIds.size());
    }

    private float getCaretEdge(int i) {
        return this.caretEdges.get(i - (this.charStart - this.startExtraLength));
    }

    private float getLeadingEdge(int i, int i2) {
        if (this.isBackward) {
            i = i2;
        }
        return getCaretEdge(i);
    }

    public float computeCharDistance(int i) {
        Preconditions.checkArgument(i >= this.charStart && i <= this.charEnd, "Char Index: " + i + ", Run Range: [" + this.charStart + ", " + this.charEnd + ')');
        return getCaretEdge(i);
    }

    float computeRangeDistance(int i, int i2) {
        int i3 = this.charStart - this.startExtraLength;
        return this.caretEdges.distance(i - i3, i2 - i3, isVisuallyRTL());
    }

    public int computeNearestCharIndex(float f) {
        int i = this.charStart - this.startExtraLength;
        boolean isVisuallyRTL = isVisuallyRTL();
        int i2 = isVisuallyRTL ? this.charEnd : this.charStart;
        int i3 = isVisuallyRTL ? -1 : 1;
        float f2 = 0.0f;
        float f3 = 0.0f;
        int i4 = -1;
        while (i2 <= this.charEnd && i2 >= this.charStart) {
            float f4 = this.caretEdges.get(i2 - i);
            if (f4 > f) {
                f2 = f4;
                break;
            }
            i4 = i2;
            i2 += i3;
            f3 = f4;
        }
        i2 = -1;
        if (i4 == -1) {
            return this.charStart;
        }
        if (i2 == -1) {
            return this.charEnd;
        }
        return f <= (f3 + f2) / 2.0f ? i4 : i2;
    }

    public float computeTypographicExtent(int i, int i2) {
        checkGlyphRange(i, i2);
        float f = 0.0f;
        while (i < i2) {
            f += this.glyphAdvances.get(i);
            i++;
        }
        return f;
    }

    public RectF computeBoundingBox(Renderer renderer, int i, int i2) {
        checkGlyphRange(i, i2);
        renderer.setTypeface(this.typeface);
        renderer.setTypeSize(this.typeSize);
        renderer.setWritingDirection(this.writingDirection);
        return renderer.computeBoundingBox(this.glyphIds.subList(i, i2), this.glyphOffsets.subList(i, i2), this.glyphAdvances.subList(i, i2));
    }

    private ClusterRange getClusterRange(int i, ClusterRange clusterRange) {
        int actualClusterStart = getActualClusterStart(i);
        int actualClusterEnd = getActualClusterEnd(i);
        int leadingGlyphIndex = getLeadingGlyphIndex(i);
        int trailingGlyphIndex = getTrailingGlyphIndex(i);
        ClusterRange clusterRange2 = new ClusterRange();
        clusterRange2.actualStart = actualClusterStart;
        clusterRange2.actualEnd = actualClusterEnd;
        clusterRange2.glyphStart = Math.min(leadingGlyphIndex, trailingGlyphIndex);
        clusterRange2.glyphEnd = Math.max(leadingGlyphIndex, trailingGlyphIndex) + 1;
        if (clusterRange != null) {
            int min = Math.min(clusterRange.glyphStart, clusterRange2.glyphEnd);
            int max = Math.max(clusterRange2.glyphStart, clusterRange.glyphEnd);
            if (this.isBackward) {
                max = clusterRange2.glyphStart;
            }
            clusterRange2.glyphStart = max;
            if (!this.isBackward) {
                min = clusterRange2.glyphEnd;
            }
            clusterRange2.glyphEnd = min;
        }
        if (clusterRange2.glyphStart < clusterRange2.glyphEnd) {
            return clusterRange2;
        }
        return null;
    }

    private void drawEdgeCluster(Renderer renderer, Canvas canvas, ClusterRange clusterRange) {
        float caretEdge;
        float caretEdge2;
        boolean z = clusterRange.actualStart < this.charStart;
        boolean z2 = clusterRange.actualEnd > this.charEnd;
        if (!isVisuallyRTL()) {
            caretEdge2 = z ? getCaretEdge(this.charStart) : Float.NEGATIVE_INFINITY;
            caretEdge = z2 ? getCaretEdge(this.charEnd) : Float.POSITIVE_INFINITY;
        } else {
            caretEdge = z ? getCaretEdge(this.charStart) : Float.POSITIVE_INFINITY;
            caretEdge2 = z2 ? getCaretEdge(this.charEnd) : Float.NEGATIVE_INFINITY;
        }
        canvas.save();
        canvas.clipRect(caretEdge2, Float.NEGATIVE_INFINITY, caretEdge, Float.POSITIVE_INFINITY);
        canvas.translate(getLeadingEdge(clusterRange.actualStart, clusterRange.actualEnd), 0.0f);
        renderer.drawGlyphs(canvas, this.glyphIds.subList(clusterRange.glyphStart, clusterRange.glyphEnd), this.glyphOffsets.subList(clusterRange.glyphStart, clusterRange.glyphEnd), this.glyphAdvances.subList(clusterRange.glyphStart, clusterRange.glyphEnd));
        canvas.restore();
    }

    public void draw(Renderer renderer, Canvas canvas) {
        renderer.setTypeface(this.typeface);
        renderer.setTypeSize(this.typeSize);
        renderer.setScaleX(1.0f);
        renderer.setWritingDirection(this.writingDirection);
        int fillColor = renderer.getFillColor();
        ReplacementSpan replacementSpan = null;
        for (Object obj : this.spans) {
            if (obj instanceof ForegroundColorSpan) {
                renderer.setFillColor(((ForegroundColorSpan) obj).getForegroundColor());
            } else if (obj instanceof ReplacementSpan) {
                replacementSpan = (ReplacementSpan) obj;
            } else if (obj instanceof ScaleXSpan) {
                renderer.setScaleX(((ScaleXSpan) obj).getScaleX());
            }
        }
        if (replacementSpan == null) {
            ClusterRange clusterRange = this.startExtraLength > 0 ? getClusterRange(this.charStart, null) : null;
            ClusterRange clusterRange2 = this.endExtraLength > 0 ? getClusterRange(this.charEnd - 1, clusterRange) : null;
            int size = this.glyphIds.size();
            int i = this.charStart;
            int i2 = this.charEnd;
            if (clusterRange != null) {
                drawEdgeCluster(renderer, canvas, clusterRange);
                i = clusterRange.actualEnd;
                r3 = this.isBackward ? 0 : clusterRange.glyphEnd;
                if (this.isBackward) {
                    size = clusterRange.glyphStart;
                }
            }
            if (clusterRange2 != null) {
                i2 = clusterRange2.actualStart;
                if (!this.isBackward) {
                    size = clusterRange2.glyphStart;
                }
                if (this.isBackward) {
                    r3 = clusterRange2.glyphEnd;
                }
            }
            canvas.save();
            canvas.translate(getLeadingEdge(i, i2), 0.0f);
            renderer.drawGlyphs(canvas, this.glyphIds.subList(r3, size), this.glyphOffsets.subList(r3, size), this.glyphAdvances.subList(r3, size));
            canvas.restore();
            if (clusterRange2 != null) {
                drawEdgeCluster(renderer, canvas, clusterRange2);
            }
        } else {
            replacementSpan.draw(canvas, null, this.charStart, this.charEnd, 0.0f, (int) (-(this.ascent + 0.5f)), 0, (int) (this.descent + 0.5f), null);
        }
        renderer.setFillColor(fillColor);
    }

    public String toString() {
        return "GlyphRun{charStart=" + this.charStart + ", charEnd=" + this.charEnd + ", bidiLevel=" + ((int) this.bidiLevel) + ", writingDirection=" + this.writingDirection.toString() + ", glyphCount=" + getGlyphCount() + ", glyphIds=" + this.glyphIds.toString() + ", glyphOffsets=" + this.glyphOffsets.toString() + ", glyphAdvances=" + this.glyphAdvances.toString() + ", clusterMap=" + this.clusterMap.toString() + ", originX=" + this.originX + ", originY=" + this.originY + ", ascent=" + this.ascent + ", descent=" + this.descent + ", leading=" + this.leading + ", width=" + getWidth() + ", height=" + getHeight() + "}";
    }
}
