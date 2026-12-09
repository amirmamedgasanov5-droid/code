package com.mta.tehreer.graphics;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.Log;
import androidx.core.view.ViewCompat;
import com.mta.tehreer.collections.FloatList;
import com.mta.tehreer.collections.IntList;
import com.mta.tehreer.collections.PointList;
import com.mta.tehreer.internal.util.Preconditions;
import com.mta.tehreer.sfnt.WritingDirection;

/* loaded from: classes.dex */
public class Renderer {
    private static final String TAG = Renderer.class.getSimpleName();
    private int mGlyphLineCap;
    private int mGlyphLineJoin;
    private int mGlyphLineRadius;
    private int mGlyphMiterLimit;
    private StrokeCap mStrokeCap;
    private StrokeJoin mStrokeJoin;
    private float mStrokeMiter;
    private float mStrokeWidth;
    private GlyphStrike mGlyphStrike = new GlyphStrike();
    private Paint mPaint = new Paint();
    private boolean mShouldRender = false;
    private boolean mShadowLayerSynced = true;
    private int mFillColor = ViewCompat.MEASURED_STATE_MASK;
    private RenderingStyle mRenderingStyle = RenderingStyle.FILL;
    private WritingDirection mWritingDirection = WritingDirection.LEFT_TO_RIGHT;
    private Typeface mTypeface = null;
    private float mTypeSize = 16.0f;
    private float mSlantAngle = 0.0f;
    private float mScaleX = 1.0f;
    private float mScaleY = 1.0f;
    private int mStrokeColor = ViewCompat.MEASURED_STATE_MASK;
    private float mShadowRadius = 0.0f;
    private float mShadowDx = 0.0f;
    private float mShadowDy = 0.0f;
    private int mShadowColor = 0;

    public Renderer() {
        updatePixelSizes();
        updateTransform();
        setStrokeWidth(1.0f);
        setStrokeCap(StrokeCap.BUTT);
        setStrokeJoin(StrokeJoin.ROUND);
        setStrokeMiter(1.0f);
    }

    private void updatePixelSizes() {
        float f = this.mTypeSize;
        int i = (int) ((this.mScaleX * f * 64.0f) + 0.5f);
        int i2 = (int) ((f * this.mScaleY * 64.0f) + 0.5f);
        this.mShouldRender = i >= 64 && i2 >= 64;
        GlyphStrike glyphStrike = this.mGlyphStrike;
        glyphStrike.pixelWidth = i;
        glyphStrike.pixelHeight = i2;
    }

    private void updateTransform() {
        this.mGlyphStrike.skewX = (int) ((this.mSlantAngle * 65536.0f) + 0.5f);
    }

    private void syncShadowLayer() {
        if (this.mShadowLayerSynced) {
            return;
        }
        this.mShadowLayerSynced = true;
        this.mPaint.setShadowLayer(this.mShadowRadius, this.mShadowDx, this.mShadowDy, this.mShadowColor);
    }

    public int getFillColor() {
        return this.mFillColor;
    }

    public void setFillColor(int i) {
        this.mFillColor = i;
    }

    public RenderingStyle getRenderingStyle() {
        return this.mRenderingStyle;
    }

    public void setRenderingStyle(RenderingStyle renderingStyle) {
        Preconditions.checkNotNull(renderingStyle);
        this.mRenderingStyle = renderingStyle;
    }

    public WritingDirection getWritingDirection() {
        return this.mWritingDirection;
    }

    public void setWritingDirection(WritingDirection writingDirection) {
        Preconditions.checkNotNull(writingDirection);
        this.mWritingDirection = writingDirection;
    }

    public Typeface getTypeface() {
        return this.mTypeface;
    }

    public void setTypeface(Typeface typeface) {
        this.mTypeface = typeface;
        this.mGlyphStrike.typeface = typeface;
    }

    public float getTypeSize() {
        return this.mTypeSize;
    }

    public void setTypeSize(float f) {
        Preconditions.checkArgument(f >= 0.0f, "The value of type size is negative");
        this.mTypeSize = f;
        updatePixelSizes();
    }

    public float getSlantAngle() {
        return this.mSlantAngle;
    }

    public void setSlantAngle(float f) {
        this.mSlantAngle = f;
        updateTransform();
    }

    public float getScaleX() {
        return this.mScaleX;
    }

    public void setScaleX(float f) {
        Preconditions.checkArgument(((double) f) >= 0.0d, "Scale value is negative");
        this.mScaleX = f;
        updatePixelSizes();
    }

    public float getScaleY() {
        return this.mScaleY;
    }

    public void setScaleY(float f) {
        Preconditions.checkArgument(((double) f) >= 0.0d, "Scale value is negative");
        this.mScaleY = f;
        updatePixelSizes();
    }

    public int getStrokeColor() {
        return this.mStrokeColor;
    }

    public void setStrokeColor(int i) {
        this.mStrokeColor = i;
    }

    public float getStrokeWidth() {
        return this.mStrokeWidth;
    }

    public void setStrokeWidth(float f) {
        Preconditions.checkArgument(f >= 0.0f, "Stroke width is negative");
        this.mStrokeWidth = f;
        this.mGlyphLineRadius = (int) (((f * 64.0f) / 2.0f) + 0.5f);
    }

    public StrokeCap getStrokeCap() {
        return this.mStrokeCap;
    }

    public void setStrokeCap(StrokeCap strokeCap) {
        Preconditions.checkNotNull(strokeCap);
        this.mStrokeCap = strokeCap;
        this.mGlyphLineCap = strokeCap.value;
    }

    public StrokeJoin getStrokeJoin() {
        return this.mStrokeJoin;
    }

    public void setStrokeJoin(StrokeJoin strokeJoin) {
        Preconditions.checkNotNull(strokeJoin);
        this.mStrokeJoin = strokeJoin;
        this.mGlyphLineJoin = strokeJoin.value;
    }

    public float getStrokeMiter() {
        return this.mStrokeMiter;
    }

    public void setStrokeMiter(float f) {
        Preconditions.checkArgument(f >= 1.0f, "Stroke miter is less than one");
        this.mStrokeMiter = f;
        this.mGlyphMiterLimit = (int) ((f * 65536.0f) + 0.5f);
    }

    public float getShadowRadius() {
        return this.mShadowRadius;
    }

    public void setShadowRadius(float f) {
        Preconditions.checkArgument(f >= 0.0f, "Shadow radius is negative");
        this.mShadowRadius = f;
        this.mShadowLayerSynced = false;
    }

    public float getShadowDx() {
        return this.mShadowDx;
    }

    public void setShadowDx(float f) {
        this.mShadowDx = f;
        this.mShadowLayerSynced = false;
    }

    public float getShadowDy() {
        return this.mShadowDy;
    }

    public void setShadowDy(float f) {
        this.mShadowDy = f;
        this.mShadowLayerSynced = false;
    }

    public int getShadowColor() {
        return this.mShadowColor;
    }

    public void setShadowColor(int i) {
        this.mShadowColor = i;
        this.mShadowLayerSynced = false;
    }

    private Path getGlyphPath(int i) {
        return GlyphCache.getInstance().getGlyphPath(this.mGlyphStrike, i);
    }

    public Path generatePath(int i) {
        Path path = new Path();
        path.addPath(getGlyphPath(i));
        return path;
    }

    public Path generatePath(IntList intList, PointList pointList, FloatList floatList) {
        Path path = new Path();
        int size = intList.size();
        float f = 0.0f;
        for (int i = 0; i < size; i++) {
            int i2 = intList.get(i);
            float x = pointList.getX(i);
            float y = pointList.getY(i);
            float f2 = floatList.get(i);
            path.addPath(getGlyphPath(i2), x + f, y);
            f += f2;
        }
        return path;
    }

    private void getBoundingBox(int i, RectF rectF) {
        Glyph maskGlyph = GlyphCache.getInstance().getMaskGlyph(this.mGlyphStrike, i);
        rectF.set(maskGlyph.leftSideBearing(), maskGlyph.topSideBearing(), maskGlyph.rightSideBearing(), maskGlyph.bottomSideBearing());
    }

    public RectF computeBoundingBox(int i) {
        RectF rectF = new RectF();
        getBoundingBox(i, rectF);
        return rectF;
    }

    public RectF computeBoundingBox(IntList intList, PointList pointList, FloatList floatList) {
        RectF rectF = new RectF();
        RectF rectF2 = new RectF();
        int size = intList.size();
        float f = 0.0f;
        for (int i = 0; i < size; i++) {
            int i2 = intList.get(i);
            float x = pointList.getX(i);
            float y = pointList.getY(i);
            float f2 = floatList.get(i);
            getBoundingBox(i2, rectF);
            rectF.offset(x + f, y);
            rectF2.union(rectF2);
            f += f2;
        }
        return rectF2;
    }

    private void drawGlyphs(Canvas canvas, IntList intList, PointList pointList, FloatList floatList, boolean z) {
        Glyph maskGlyph;
        GlyphCache glyphCache = GlyphCache.getInstance();
        boolean z2 = this.mWritingDirection == WritingDirection.RIGHT_TO_LEFT;
        float f = 0.0f;
        int size = intList.size();
        for (int i = 0; i < size; i++) {
            int i2 = intList.get(i);
            float x = pointList.getX(i);
            float y = pointList.getY(i);
            float f2 = floatList.get(i);
            if (z2) {
                f -= f2;
            }
            float f3 = f;
            if (!z) {
                maskGlyph = glyphCache.getMaskGlyph(this.mGlyphStrike, i2);
            } else {
                maskGlyph = glyphCache.getMaskGlyph(this.mGlyphStrike, i2, this.mGlyphLineRadius, this.mGlyphLineCap, this.mGlyphLineJoin, this.mGlyphMiterLimit);
            }
            Bitmap bitmap = maskGlyph.bitmap();
            if (bitmap != null) {
                canvas.drawBitmap(bitmap, (int) (f3 + x + maskGlyph.leftSideBearing() + 0.5f), (int) (((-y) - maskGlyph.topSideBearing()) + 0.5f), this.mPaint);
            }
            if (!z2) {
                f3 += f2;
            }
            f = f3;
        }
    }

    public void drawGlyphs(Canvas canvas, IntList intList, PointList pointList, FloatList floatList) {
        if (this.mShouldRender) {
            syncShadowLayer();
            if (this.mShadowRadius > 0.0f && canvas.isHardwareAccelerated()) {
                Log.e(TAG, "Canvas is hardware accelerated, shadow will not be rendered");
            }
            if (this.mRenderingStyle == RenderingStyle.FILL || this.mRenderingStyle == RenderingStyle.FILL_STROKE) {
                this.mPaint.setColor(this.mFillColor);
                drawGlyphs(canvas, intList, pointList, floatList, false);
            }
            if (this.mRenderingStyle == RenderingStyle.STROKE || this.mRenderingStyle == RenderingStyle.FILL_STROKE) {
                this.mPaint.setColor(this.mStrokeColor);
                drawGlyphs(canvas, intList, pointList, floatList, true);
            }
        }
    }
}
