.class public Lcom/mta/tehreer/graphics/Renderer;
.super Ljava/lang/Object;
.source "Renderer.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mFillColor:I

.field private mGlyphLineCap:I

.field private mGlyphLineJoin:I

.field private mGlyphLineRadius:I

.field private mGlyphMiterLimit:I

.field private mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

.field private mPaint:Landroid/graphics/Paint;

.field private mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

.field private mScaleX:F

.field private mScaleY:F

.field private mShadowColor:I

.field private mShadowDx:F

.field private mShadowDy:F

.field private mShadowLayerSynced:Z

.field private mShadowRadius:F

.field private mShouldRender:Z

.field private mSlantAngle:F

.field private mStrokeCap:Lcom/mta/tehreer/graphics/StrokeCap;

.field private mStrokeColor:I

.field private mStrokeJoin:Lcom/mta/tehreer/graphics/StrokeJoin;

.field private mStrokeMiter:F

.field private mStrokeWidth:F

.field private mTypeSize:F

.field private mTypeface:Lcom/mta/tehreer/graphics/Typeface;

.field private mWritingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 43
    const-class v0, Lcom/mta/tehreer/graphics/Renderer;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mta/tehreer/graphics/Renderer;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Lcom/mta/tehreer/graphics/GlyphStrike;

    invoke-direct {v0}, Lcom/mta/tehreer/graphics/GlyphStrike;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShouldRender:Z

    const/4 v1, 0x1

    .line 53
    iput-boolean v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    const/high16 v1, -0x1000000

    .line 55
    iput v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mFillColor:I

    .line 56
    sget-object v2, Lcom/mta/tehreer/graphics/RenderingStyle;->FILL:Lcom/mta/tehreer/graphics/RenderingStyle;

    iput-object v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    .line 57
    sget-object v2, Lcom/mta/tehreer/sfnt/WritingDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/sfnt/WritingDirection;

    iput-object v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mWritingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    const/4 v2, 0x0

    .line 58
    iput-object v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeface:Lcom/mta/tehreer/graphics/Typeface;

    const/high16 v2, 0x41800000    # 16.0f

    .line 59
    iput v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeSize:F

    const/4 v2, 0x0

    .line 60
    iput v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mSlantAngle:F

    const/high16 v3, 0x3f800000    # 1.0f

    .line 61
    iput v3, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleX:F

    .line 62
    iput v3, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleY:F

    .line 63
    iput v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeColor:I

    .line 68
    iput v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowRadius:F

    .line 69
    iput v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDx:F

    .line 70
    iput v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDy:F

    .line 71
    iput v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowColor:I

    .line 77
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updatePixelSizes()V

    .line 78
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updateTransform()V

    .line 80
    invoke-virtual {p0, v3}, Lcom/mta/tehreer/graphics/Renderer;->setStrokeWidth(F)V

    .line 81
    sget-object v0, Lcom/mta/tehreer/graphics/StrokeCap;->BUTT:Lcom/mta/tehreer/graphics/StrokeCap;

    invoke-virtual {p0, v0}, Lcom/mta/tehreer/graphics/Renderer;->setStrokeCap(Lcom/mta/tehreer/graphics/StrokeCap;)V

    .line 82
    sget-object v0, Lcom/mta/tehreer/graphics/StrokeJoin;->ROUND:Lcom/mta/tehreer/graphics/StrokeJoin;

    invoke-virtual {p0, v0}, Lcom/mta/tehreer/graphics/Renderer;->setStrokeJoin(Lcom/mta/tehreer/graphics/StrokeJoin;)V

    .line 83
    invoke-virtual {p0, v3}, Lcom/mta/tehreer/graphics/Renderer;->setStrokeMiter(F)V

    return-void
.end method

.method private drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;Z)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    .line 557
    invoke-static {}, Lcom/mta/tehreer/graphics/GlyphCache;->getInstance()Lcom/mta/tehreer/graphics/GlyphCache;

    move-result-object v9

    .line 558
    iget-object v2, v0, Lcom/mta/tehreer/graphics/Renderer;->mWritingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    sget-object v3, Lcom/mta/tehreer/sfnt/WritingDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/sfnt/WritingDirection;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    const/4 v10, 0x1

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    :goto_0
    const/4 v2, 0x0

    .line 561
    invoke-virtual/range {p2 .. p2}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v11, :cond_5

    move-object/from16 v13, p2

    .line 564
    invoke-virtual {v13, v12}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v4

    .line 565
    invoke-virtual {v1, v12}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v14

    .line 566
    invoke-virtual {v1, v12}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v15

    move-object/from16 v8, p4

    .line 567
    invoke-virtual {v8, v12}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result v16

    if-eqz v10, :cond_1

    sub-float v2, v2, v16

    :cond_1
    move/from16 v17, v2

    if-nez p5, :cond_2

    .line 573
    iget-object v2, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    .line 574
    invoke-virtual {v9, v2, v4}, Lcom/mta/tehreer/graphics/GlyphCache;->getMaskGlyph(Lcom/mta/tehreer/graphics/GlyphStrike;I)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object v2

    goto :goto_2

    :cond_2
    iget-object v3, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    iget v5, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineRadius:I

    iget v6, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineCap:I

    iget v7, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineJoin:I

    iget v2, v0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphMiterLimit:I

    move/from16 v18, v2

    move-object v2, v9

    move/from16 v8, v18

    .line 575
    invoke-virtual/range {v2 .. v8}, Lcom/mta/tehreer/graphics/GlyphCache;->getMaskGlyph(Lcom/mta/tehreer/graphics/GlyphStrike;IIIII)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object v2

    .line 577
    :goto_2
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Glyph;->bitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_3

    add-float v14, v17, v14

    .line 579
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Glyph;->leftSideBearing()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v14, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v14, v4

    float-to-int v5, v14

    neg-float v6, v15

    .line 580
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Glyph;->topSideBearing()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v6, v2

    add-float/2addr v6, v4

    float-to-int v2, v6

    int-to-float v4, v5

    int-to-float v2, v2

    .line 582
    iget-object v5, v0, Lcom/mta/tehreer/graphics/Renderer;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual {v6, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_3

    :cond_3
    move-object/from16 v6, p1

    :goto_3
    if-nez v10, :cond_4

    add-float v17, v17, v16

    :cond_4
    move/from16 v2, v17

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private getBoundingBox(ILandroid/graphics/RectF;)V
    .locals 3

    .line 504
    invoke-static {}, Lcom/mta/tehreer/graphics/GlyphCache;->getInstance()Lcom/mta/tehreer/graphics/GlyphCache;

    move-result-object v0

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    invoke-virtual {v0, v1, p1}, Lcom/mta/tehreer/graphics/GlyphCache;->getMaskGlyph(Lcom/mta/tehreer/graphics/GlyphStrike;I)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object p1

    .line 505
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Glyph;->leftSideBearing()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Glyph;->topSideBearing()I

    move-result v1

    int-to-float v1, v1

    .line 506
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Glyph;->rightSideBearing()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Glyph;->bottomSideBearing()I

    move-result p1

    int-to-float p1, p1

    .line 505
    invoke-virtual {p2, v0, v1, v2, p1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private getGlyphPath(I)Landroid/graphics/Path;
    .locals 2

    .line 457
    invoke-static {}, Lcom/mta/tehreer/graphics/GlyphCache;->getInstance()Lcom/mta/tehreer/graphics/GlyphCache;

    move-result-object v0

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    invoke-virtual {v0, v1, p1}, Lcom/mta/tehreer/graphics/GlyphCache;->getGlyphPath(Lcom/mta/tehreer/graphics/GlyphStrike;I)Landroid/graphics/Path;

    move-result-object p1

    return-object p1
.end method

.method private syncShadowLayer()V
    .locals 5

    .line 101
    iget-boolean v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 102
    iput-boolean v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    .line 103
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowRadius:F

    iget v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDx:F

    iget v3, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDy:F

    iget v4, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowColor:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    :cond_0
    return-void
.end method

.method private updatePixelSizes()V
    .locals 5

    .line 87
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeSize:F

    iget v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleX:F

    mul-float v1, v1, v0

    const/high16 v2, 0x42800000    # 64.0f

    mul-float v1, v1, v2

    const/high16 v3, 0x3f000000    # 0.5f

    add-float/2addr v1, v3

    float-to-int v1, v1

    .line 88
    iget v4, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleY:F

    mul-float v0, v0, v4

    mul-float v0, v0, v2

    add-float/2addr v0, v3

    float-to-int v0, v0

    const/16 v2, 0x40

    if-lt v1, v2, :cond_0

    if-lt v0, v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 91
    :goto_0
    iput-boolean v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mShouldRender:Z

    .line 92
    iget-object v2, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    iput v1, v2, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelWidth:I

    .line 93
    iput v0, v2, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelHeight:I

    return-void
.end method

.method private updateTransform()V
    .locals 3

    .line 97
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    iget v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mSlantAngle:F

    const/high16 v2, 0x47800000    # 65536.0f

    mul-float v1, v1, v2

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, v0, Lcom/mta/tehreer/graphics/GlyphStrike;->skewX:I

    return-void
.end method


# virtual methods
.method public computeBoundingBox(I)Landroid/graphics/RectF;
    .locals 1

    .line 516
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 517
    invoke-direct {p0, p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->getBoundingBox(ILandroid/graphics/RectF;)V

    return-object v0
.end method

.method public computeBoundingBox(Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)Landroid/graphics/RectF;
    .locals 9

    .line 532
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 533
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    .line 536
    invoke-virtual {p1}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v2, :cond_0

    .line 539
    invoke-virtual {p1, v4}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v5

    .line 540
    invoke-virtual {p2, v4}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v6

    .line 541
    invoke-virtual {p2, v4}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v7

    .line 542
    invoke-virtual {p3, v4}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result v8

    .line 544
    invoke-direct {p0, v5, v0}, Lcom/mta/tehreer/graphics/Renderer;->getBoundingBox(ILandroid/graphics/RectF;)V

    add-float/2addr v6, v3

    .line 545
    invoke-virtual {v0, v6, v7}, Landroid/graphics/RectF;->offset(FF)V

    .line 546
    invoke-virtual {v1, v1}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    add-float/2addr v3, v8

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)V
    .locals 8

    .line 602
    iget-boolean v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShouldRender:Z

    if-eqz v0, :cond_4

    .line 603
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->syncShadowLayer()V

    .line 605
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowRadius:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 606
    sget-object v0, Lcom/mta/tehreer/graphics/Renderer;->TAG:Ljava/lang/String;

    const-string v1, "Canvas is hardware accelerated, shadow will not be rendered"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 609
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    sget-object v1, Lcom/mta/tehreer/graphics/RenderingStyle;->FILL:Lcom/mta/tehreer/graphics/RenderingStyle;

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    sget-object v1, Lcom/mta/tehreer/graphics/RenderingStyle;->FILL_STROKE:Lcom/mta/tehreer/graphics/RenderingStyle;

    if-ne v0, v1, :cond_2

    .line 610
    :cond_1
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mFillColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 611
    invoke-direct/range {v2 .. v7}, Lcom/mta/tehreer/graphics/Renderer;->drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;Z)V

    .line 614
    :cond_2
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    sget-object v1, Lcom/mta/tehreer/graphics/RenderingStyle;->STROKE:Lcom/mta/tehreer/graphics/RenderingStyle;

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    sget-object v1, Lcom/mta/tehreer/graphics/RenderingStyle;->FILL_STROKE:Lcom/mta/tehreer/graphics/RenderingStyle;

    if-ne v0, v1, :cond_4

    .line 615
    :cond_3
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x1

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    .line 616
    invoke-direct/range {v2 .. v7}, Lcom/mta/tehreer/graphics/Renderer;->drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;Z)V

    :cond_4
    return-void
.end method

.method public generatePath(I)Landroid/graphics/Path;
    .locals 1

    .line 467
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 468
    invoke-direct {p0, p1}, Lcom/mta/tehreer/graphics/Renderer;->getGlyphPath(I)Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    return-object v0
.end method

.method public generatePath(Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)Landroid/graphics/Path;
    .locals 8

    .line 483
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 486
    invoke-virtual {p1}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 489
    invoke-virtual {p1, v3}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v4

    .line 490
    invoke-virtual {p2, v3}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v5

    .line 491
    invoke-virtual {p2, v3}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v6

    .line 492
    invoke-virtual {p3, v3}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result v7

    .line 494
    invoke-direct {p0, v4}, Lcom/mta/tehreer/graphics/Renderer;->getGlyphPath(I)Landroid/graphics/Path;

    move-result-object v4

    add-float/2addr v5, v2

    .line 495
    invoke-virtual {v0, v4, v5, v6}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;FF)V

    add-float/2addr v2, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getFillColor()I
    .locals 1

    .line 113
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mFillColor:I

    return v0
.end method

.method public getRenderingStyle()Lcom/mta/tehreer/graphics/RenderingStyle;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    return-object v0
.end method

.method public getScaleX()F
    .locals 1

    .line 233
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleX:F

    return v0
.end method

.method public getScaleY()F
    .locals 1

    .line 255
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleY:F

    return v0
.end method

.method public getShadowColor()I
    .locals 1

    .line 443
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowColor:I

    return v0
.end method

.method public getShadowDx()F
    .locals 1

    .line 405
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDx:F

    return v0
.end method

.method public getShadowDy()F
    .locals 1

    .line 424
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDy:F

    return v0
.end method

.method public getShadowRadius()F
    .locals 1

    .line 382
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowRadius:F

    return v0
.end method

.method public getSlantAngle()F
    .locals 1

    .line 214
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mSlantAngle:F

    return v0
.end method

.method public getStrokeCap()Lcom/mta/tehreer/graphics/StrokeCap;
    .locals 1

    .line 317
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeCap:Lcom/mta/tehreer/graphics/StrokeCap;

    return-object v0
.end method

.method public getStrokeColor()I
    .locals 1

    .line 278
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeColor:I

    return v0
.end method

.method public getStrokeJoin()Lcom/mta/tehreer/graphics/StrokeJoin;
    .locals 1

    .line 338
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeJoin:Lcom/mta/tehreer/graphics/StrokeJoin;

    return-object v0
.end method

.method public getStrokeMiter()F
    .locals 1

    .line 359
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeMiter:F

    return v0
.end method

.method public getStrokeWidth()F
    .locals 1

    .line 296
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeWidth:F

    return v0
.end method

.method public getTypeSize()F
    .locals 1

    .line 192
    iget v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeSize:F

    return v0
.end method

.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeface:Lcom/mta/tehreer/graphics/Typeface;

    return-object v0
.end method

.method public getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mWritingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    return-object v0
.end method

.method public setFillColor(I)V
    .locals 0

    .line 122
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mFillColor:I

    return-void
.end method

.method public setRenderingStyle(Lcom/mta/tehreer/graphics/RenderingStyle;)V
    .locals 0

    .line 142
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 143
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mRenderingStyle:Lcom/mta/tehreer/graphics/RenderingStyle;

    return-void
.end method

.method public setScaleX(F)V
    .locals 5

    float-to-double v0, p1

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Scale value is negative"

    .line 244
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 245
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleX:F

    .line 246
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updatePixelSizes()V

    return-void
.end method

.method public setScaleY(F)V
    .locals 5

    float-to-double v0, p1

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-ltz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Scale value is negative"

    .line 266
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 267
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mScaleY:F

    .line 268
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updatePixelSizes()V

    return-void
.end method

.method public setShadowColor(I)V
    .locals 0

    .line 452
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowColor:I

    const/4 p1, 0x0

    .line 453
    iput-boolean p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    return-void
.end method

.method public setShadowDx(F)V
    .locals 0

    .line 414
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDx:F

    const/4 p1, 0x0

    .line 415
    iput-boolean p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    return-void
.end method

.method public setShadowDy(F)V
    .locals 0

    .line 433
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowDy:F

    const/4 p1, 0x0

    .line 434
    iput-boolean p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    return-void
.end method

.method public setShadowRadius(F)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, "Shadow radius is negative"

    .line 394
    invoke-static {v1, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 395
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowRadius:F

    .line 396
    iput-boolean v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mShadowLayerSynced:Z

    return-void
.end method

.method public setSlantAngle(F)V
    .locals 0

    .line 223
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mSlantAngle:F

    .line 224
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updateTransform()V

    return-void
.end method

.method public setStrokeCap(Lcom/mta/tehreer/graphics/StrokeCap;)V
    .locals 0

    .line 327
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 328
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeCap:Lcom/mta/tehreer/graphics/StrokeCap;

    .line 329
    iget p1, p1, Lcom/mta/tehreer/graphics/StrokeCap;->value:I

    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineCap:I

    return-void
.end method

.method public setStrokeColor(I)V
    .locals 0

    .line 287
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeColor:I

    return-void
.end method

.method public setStrokeJoin(Lcom/mta/tehreer/graphics/StrokeJoin;)V
    .locals 0

    .line 347
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 348
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeJoin:Lcom/mta/tehreer/graphics/StrokeJoin;

    .line 349
    iget p1, p1, Lcom/mta/tehreer/graphics/StrokeJoin;->value:I

    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineJoin:I

    return-void
.end method

.method public setStrokeMiter(F)V
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Stroke miter is less than one"

    .line 371
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 372
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeMiter:F

    const/high16 v0, 0x47800000    # 65536.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    .line 373
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphMiterLimit:I

    return-void
.end method

.method public setStrokeWidth(F)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Stroke width is negative"

    .line 305
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 306
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mStrokeWidth:F

    const/high16 v0, 0x42800000    # 64.0f

    mul-float p1, p1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    .line 307
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphLineRadius:I

    return-void
.end method

.method public setTypeSize(F)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "The value of type size is negative"

    .line 203
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 204
    iput p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeSize:F

    .line 205
    invoke-direct {p0}, Lcom/mta/tehreer/graphics/Renderer;->updatePixelSizes()V

    return-void
.end method

.method public setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 1

    .line 182
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mTypeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 183
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Renderer;->mGlyphStrike:Lcom/mta/tehreer/graphics/GlyphStrike;

    iput-object p1, v0, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-void
.end method

.method public setWritingDirection(Lcom/mta/tehreer/sfnt/WritingDirection;)V
    .locals 0

    .line 163
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 164
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Renderer;->mWritingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    return-void
.end method
