package com.mta.tehreer.layout;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.text.Spanned;
import android.text.style.LeadingMarginSpan;
import android.text.style.LineBackgroundSpan;
import com.mta.tehreer.graphics.Renderer;
import com.mta.tehreer.internal.Description;
import com.mta.tehreer.internal.util.Preconditions;
import java.util.Collections;
import java.util.List;

/* loaded from: classes.dex */
public class ComposedFrame {
    private final int frameEnd;
    private final int frameStart;
    private final List<ComposedLine> lineList;
    private float mHeight;
    private float mOriginX;
    private float mOriginY;
    private float mWidth;
    private Paint paint;
    private final CharSequence source;

    ComposedFrame(CharSequence charSequence, int i, int i2, List<ComposedLine> list) {
        this.source = charSequence;
        this.frameStart = i;
        this.frameEnd = i2;
        this.lineList = Collections.unmodifiableList(list);
    }

    void setContainerRect(float f, float f2, float f3, float f4) {
        this.mOriginX = f;
        this.mOriginY = f2;
        this.mWidth = f3;
        this.mHeight = f4;
    }

    private Paint lazyPaint() {
        if (this.paint == null) {
            this.paint = new Paint();
        }
        return this.paint;
    }

    public int getCharStart() {
        return this.frameStart;
    }

    public int getCharEnd() {
        return this.frameEnd;
    }

    public float getOriginX() {
        return this.mOriginX;
    }

    public float getOriginY() {
        return this.mOriginY;
    }

    public float getWidth() {
        return this.mWidth;
    }

    public float getHeight() {
        return this.mHeight;
    }

    public List<ComposedLine> getLines() {
        return this.lineList;
    }

    public int getLineIndexForChar(int i) {
        if (i < this.frameStart || i > this.frameEnd) {
            throw new IllegalArgumentException("Char Index: " + i + ", Frame Range: [" + this.frameStart + ".." + this.frameEnd + ")");
        }
        int i2 = 0;
        int size = this.lineList.size() - 1;
        while (i2 <= size) {
            int i3 = (i2 + size) >>> 1;
            ComposedLine composedLine = this.lineList.get(i3);
            if (i >= composedLine.getCharEnd()) {
                i2 = i3 + 1;
            } else {
                if (i >= composedLine.getCharStart()) {
                    return i3;
                }
                size = i3 - 1;
            }
        }
        return size;
    }

    public int getLineIndexForPosition(float f, float f2) {
        int size = this.lineList.size();
        for (int i = 0; i < size; i++) {
            ComposedLine composedLine = this.lineList.get(i);
            float top = composedLine.getTop();
            float height = composedLine.getHeight() + top;
            if (f2 >= top && f2 <= height) {
                return i;
            }
        }
        return size - 1;
    }

    private void addSelectionParts(ComposedLine composedLine, int i, int i2, float f, float f2, Path path) {
        float[] computeVisualEdges = composedLine.computeVisualEdges(i, i2);
        float left = composedLine.getLeft();
        int length = computeVisualEdges.length;
        int i3 = 0;
        while (i3 < length) {
            int i4 = i3 + 1;
            float f3 = computeVisualEdges[i3] + left;
            i3 = i4 + 1;
            path.addRect(f3, f, computeVisualEdges[i4] + left, f2, Path.Direction.CW);
        }
    }

    private void checkSubRange(int i, int i2) {
        Preconditions.checkArgument(i >= this.frameStart, "Char Start: " + i + ", Frame Range: [" + this.frameStart + ", " + this.frameEnd + ')');
        Preconditions.checkArgument(i2 <= this.frameEnd, "Char End: " + i2 + ", Frame Range: [" + this.frameStart + ", " + this.frameEnd + ')');
        Preconditions.checkArgument(i2 >= i, "Bad Range: [" + i + ", " + i2 + ')');
    }

    public Path generateSelectionPath(int i, int i2) {
        checkSubRange(i, i2);
        Path path = new Path();
        int lineIndexForChar = getLineIndexForChar(i);
        int lineIndexForChar2 = getLineIndexForChar(i2);
        ComposedLine composedLine = this.lineList.get(lineIndexForChar);
        ComposedLine composedLine2 = this.lineList.get(lineIndexForChar2);
        float top = composedLine.getTop();
        float bottom = composedLine2.getBottom();
        if (composedLine == composedLine2) {
            addSelectionParts(composedLine, i, i2, top, bottom, path);
        } else {
            float f = this.mWidth;
            float bottom2 = composedLine.getBottom();
            float top2 = composedLine2.getTop();
            addSelectionParts(composedLine, i, composedLine.getCharEnd(), top, bottom2, path);
            if ((composedLine2.getParagraphLevel() & 1) == 1) {
                path.addRect(0.0f, top, composedLine.getLeft(), bottom2, Path.Direction.CW);
            } else {
                path.addRect(composedLine.getRight(), top, f, bottom2, Path.Direction.CW);
            }
            for (int i3 = lineIndexForChar + 1; i3 < lineIndexForChar2; i3++) {
                ComposedLine composedLine3 = this.lineList.get(i3);
                path.addRect(0.0f, composedLine3.getTop(), f, composedLine3.getBottom(), Path.Direction.CW);
            }
            if ((composedLine2.getParagraphLevel() & 1) == 1) {
                path.addRect(composedLine2.getRight(), top2, f, bottom, Path.Direction.CW);
            } else {
                path.addRect(0.0f, top2, composedLine2.getLeft(), bottom, Path.Direction.CW);
            }
            addSelectionParts(composedLine2, composedLine2.getCharStart(), i2, top2, bottom, path);
        }
        return path;
    }

    private void drawBackground(Canvas canvas) {
        int i;
        int i2;
        Object[] objArr;
        int i3;
        int i4 = (int) (this.mWidth + 0.5f);
        int size = this.lineList.size();
        int i5 = 0;
        while (i5 < size) {
            ComposedLine composedLine = this.lineList.get(i5);
            Object[] spans = composedLine.getSpans();
            int length = spans.length;
            int i6 = 0;
            while (i6 < length) {
                Object obj = spans[i6];
                if (obj instanceof LineBackgroundSpan) {
                    LineBackgroundSpan lineBackgroundSpan = (LineBackgroundSpan) obj;
                    Spanned spanned = (Spanned) this.source;
                    int spanStart = spanned.getSpanStart(lineBackgroundSpan);
                    int spanEnd = spanned.getSpanEnd(lineBackgroundSpan);
                    int charStart = composedLine.getCharStart();
                    int charEnd = composedLine.getCharEnd();
                    if (charStart < spanEnd && charEnd > spanStart) {
                        i = i6;
                        i2 = length;
                        objArr = spans;
                        i3 = i5;
                        lineBackgroundSpan.drawBackground(canvas, lazyPaint(), 0, i4, (int) (composedLine.getTop() + 0.5f), (int) (composedLine.getOriginY() + 0.5f), (int) (composedLine.getTop() + composedLine.getHeight() + 0.5f), spanned, charStart, charEnd, i5);
                        i6 = i + 1;
                        spans = objArr;
                        length = i2;
                        i5 = i3;
                    }
                }
                i = i6;
                i2 = length;
                objArr = spans;
                i3 = i5;
                i6 = i + 1;
                spans = objArr;
                length = i2;
                i5 = i3;
            }
            i5++;
        }
    }

    public void draw(Renderer renderer, Canvas canvas, float f, float f2) {
        int i;
        int i2;
        Object[] objArr;
        ComposedLine composedLine;
        int i3;
        canvas.translate(f, f2);
        drawBackground(canvas);
        int size = this.lineList.size();
        int i4 = 0;
        while (i4 < size) {
            ComposedLine composedLine2 = this.lineList.get(i4);
            Object[] spans = composedLine2.getSpans();
            int i5 = (int) (this.mWidth + 0.5f);
            int length = spans.length;
            int i6 = i5;
            int i7 = 0;
            int i8 = 0;
            while (i7 < length) {
                Object obj = spans[i7];
                if (obj instanceof LeadingMarginSpan) {
                    LeadingMarginSpan leadingMarginSpan = (LeadingMarginSpan) obj;
                    boolean z = (composedLine2.getParagraphLevel() & 1) == 0;
                    Paint lazyPaint = lazyPaint();
                    int i9 = z ? i8 : i6;
                    int i10 = z ? 1 : -1;
                    int top = (int) (composedLine2.getTop() + 0.5f);
                    int originY = (int) (composedLine2.getOriginY() + 0.5f);
                    int top2 = (int) (composedLine2.getTop() + composedLine2.getHeight() + 0.5f);
                    Spanned spanned = (Spanned) this.source;
                    int charStart = composedLine2.getCharStart();
                    int charEnd = composedLine2.getCharEnd();
                    boolean isFirst = composedLine2.isFirst();
                    i = i7;
                    i2 = length;
                    objArr = spans;
                    composedLine = composedLine2;
                    i3 = i4;
                    leadingMarginSpan.drawLeadingMargin(canvas, lazyPaint, i9, i10, top, originY, top2, spanned, charStart, charEnd, isFirst, null);
                    if (z) {
                        i8 += leadingMarginSpan.getLeadingMargin(isFirst);
                    } else {
                        i6 -= leadingMarginSpan.getLeadingMargin(isFirst);
                    }
                } else {
                    i = i7;
                    i2 = length;
                    objArr = spans;
                    composedLine = composedLine2;
                    i3 = i4;
                }
                i7 = i + 1;
                length = i2;
                spans = objArr;
                composedLine2 = composedLine;
                i4 = i3;
            }
            ComposedLine composedLine3 = composedLine2;
            composedLine3.draw(renderer, canvas, composedLine3.getOriginX(), composedLine3.getOriginY());
            i4++;
        }
        canvas.translate(-f, -f2);
    }

    public String toString() {
        return "ComposedFrame{charStart=" + this.frameStart + ", charEnd=" + this.frameEnd + ", originX=" + this.mOriginX + ", originY=" + this.mOriginY + ", width=" + this.mWidth + ", height=" + this.mHeight + ", lines=" + Description.forIterable(this.lineList) + '}';
    }
}
