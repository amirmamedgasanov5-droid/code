.class Lcom/mta/tehreer/layout/LineResolver;
.super Ljava/lang/Object;
.source "LineResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;
    }
.end annotation


# instance fields
.field private mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

.field private mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

.field private mSpanned:Landroid/text/Spanned;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/mta/tehreer/layout/LineResolver;IILjava/util/List;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Lcom/mta/tehreer/layout/LineResolver;->addVisualRuns(IILjava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lcom/mta/tehreer/layout/LineResolver;)Lcom/mta/tehreer/internal/layout/ParagraphCollection;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    return-object p0
.end method

.method private addTokenRuns(Lcom/mta/tehreer/layout/ComposedLine;Ljava/util/List;I)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mta/tehreer/layout/ComposedLine;",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;I)V"
        }
    .end annotation

    .line 310
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getRuns()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/layout/GlyphRun;

    .line 311
    new-instance v1, Lcom/mta/tehreer/layout/GlyphRun;

    invoke-direct {v1, v0}, Lcom/mta/tehreer/layout/GlyphRun;-><init>(Lcom/mta/tehreer/layout/GlyphRun;)V

    .line 312
    invoke-interface {p2, p3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private addVisualRuns(IILjava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;)V"
        }
    .end annotation

    if-ge p1, p2, :cond_6

    .line 324
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 328
    :goto_0
    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v2, p1}, Lcom/mta/tehreer/internal/layout/RunCollection;->binarySearch(I)I

    move-result v2

    .line 330
    iget-object v3, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v3, v2}, Lcom/mta/tehreer/internal/layout/RunCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;

    .line 331
    iget v3, v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 332
    iget v3, v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charEnd:I

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 334
    iget-byte v4, v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->bidiLevel:B

    and-int/lit8 v5, v4, 0x1

    if-nez v5, :cond_0

    const/4 v5, 0x1

    goto :goto_1

    :cond_0
    const/4 v5, 0x0

    :goto_1
    if-eqz v1, :cond_2

    .line 338
    iget-byte v1, v1, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->bidiLevel:B

    if-ne v4, v1, :cond_1

    if-eqz v5, :cond_2

    .line 339
    :cond_1
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    :cond_2
    :goto_2
    if-ge p1, v3, :cond_4

    .line 345
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    const-class v4, Ljava/lang/Object;

    invoke-interface {v1, p1, v3, v4}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v1

    .line 346
    iget-object v4, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    const-class v6, Ljava/lang/Object;

    invoke-interface {v4, p1, v1, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v4

    .line 348
    invoke-static {v2, p1, v1, v4}, Lcom/mta/tehreer/layout/LineResolver;->createGlyphRun(Lcom/mta/tehreer/internal/layout/IntrinsicRun;II[Ljava/lang/Object;)Lcom/mta/tehreer/layout/GlyphRun;

    move-result-object p1

    .line 349
    invoke-interface {p3, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    if-eqz v5, :cond_3

    add-int/lit8 v0, v0, 0x1

    :cond_3
    move p1, v1

    goto :goto_2

    :cond_4
    if-ne v3, p2, :cond_5

    goto :goto_3

    :cond_5
    move-object v1, v2

    move p1, v3

    goto :goto_0

    :cond_6
    :goto_3
    return-void
.end method

.method static createComposedLine(Ljava/lang/CharSequence;IILjava/util/List;B)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "II",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;B)",
            "Lcom/mta/tehreer/layout/ComposedLine;"
        }
    .end annotation

    .line 90
    invoke-static/range {p0 .. p2}, Lcom/mta/tehreer/internal/util/StringUtils;->getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I

    move-result v0

    .line 93
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    move-object/from16 v2, p3

    .line 95
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mta/tehreer/layout/GlyphRun;

    .line 96
    invoke-virtual {v4, v11}, Lcom/mta/tehreer/layout/GlyphRun;->setOriginX(F)V

    .line 98
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getAscent()F

    move-result v5

    .line 99
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getDescent()F

    move-result v6

    .line 100
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getLeading()F

    move-result v7

    .line 102
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getCharStart()I

    move-result v13

    .line 103
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getCharEnd()I

    move-result v14

    .line 104
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getWidth()F

    move-result v15

    .line 106
    invoke-static {v13, v0}, Ljava/lang/Math;->max(II)I

    move-result v13

    move/from16 p0, v0

    move/from16 v0, p2

    .line 107
    invoke-static {v14, v0}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-ge v13, v14, :cond_0

    .line 109
    invoke-virtual {v4, v13, v14}, Lcom/mta/tehreer/layout/GlyphRun;->computeRangeDistance(II)F

    move-result v4

    move v12, v4

    .line 112
    :cond_0
    invoke-static {v8, v5}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 113
    invoke-static {v9, v6}, Ljava/lang/Math;->max(FF)F

    move-result v9

    .line 114
    invoke-static {v10, v7}, Ljava/lang/Math;->max(FF)F

    move-result v10

    add-float/2addr v11, v15

    add-int/lit8 v3, v3, 0x1

    move/from16 v0, p0

    goto :goto_0

    :cond_1
    move/from16 v0, p2

    move-object/from16 v2, p3

    .line 118
    new-instance v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 120
    invoke-static/range {p3 .. p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v13

    move-object v4, v1

    move/from16 v5, p1

    move/from16 v6, p2

    move/from16 v7, p4

    invoke-direct/range {v4 .. v13}, Lcom/mta/tehreer/layout/ComposedLine;-><init>(IIBFFFFFLjava/util/List;)V

    return-object v1
.end method

.method private createEndTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 7

    .line 286
    iget-object v0, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    move-object v2, p4

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I

    move-result p3

    if-ge p3, p2, :cond_1

    .line 289
    iget-object p4, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    invoke-static {p4, p1, p3}, Lcom/mta/tehreer/internal/util/StringUtils;->getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I

    move-result p3

    .line 291
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    const/4 p5, 0x0

    if-ge p1, p3, :cond_0

    .line 295
    new-instance p5, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;

    move-object v0, p5

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p2

    move-object v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;-><init>(Lcom/mta/tehreer/layout/LineResolver;IIIILjava/util/List;)V

    .line 296
    invoke-virtual {p5}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->addAllRuns()V

    .line 298
    iget p5, p5, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->leadingTokenIndex:I

    .line 300
    :cond_0
    invoke-direct {p0, p6, p4, p5}, Lcom/mta/tehreer/layout/LineResolver;->addTokenRuns(Lcom/mta/tehreer/layout/ComposedLine;Ljava/util/List;I)V

    .line 302
    iget-object p2, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object p5, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 303
    invoke-virtual {p5, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->charLevel(I)B

    move-result p5

    .line 302
    invoke-static {p2, p1, p3, p4, p5}, Lcom/mta/tehreer/layout/LineResolver;->createComposedLine(Ljava/lang/CharSequence;IILjava/util/List;B)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1

    .line 306
    :cond_1
    invoke-virtual {p0, p1, p3}, Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method static createGlyphRun(Lcom/mta/tehreer/internal/layout/IntrinsicRun;II[Ljava/lang/Object;)Lcom/mta/tehreer/layout/GlyphRun;
    .locals 32

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v6, p2

    move/from16 v2, p1

    move/from16 v3, p2

    .line 56
    invoke-virtual/range {p0 .. p1}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterStart(I)I

    move-result v7

    add-int/lit8 v4, v6, -0x1

    .line 57
    invoke-virtual {v0, v4}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterEnd(I)I

    move-result v8

    sub-int v24, v1, v7

    move/from16 v4, v24

    sub-int v25, v8, v6

    move/from16 v5, v25

    const/4 v9, 0x2

    new-array v9, v9, [I

    .line 63
    invoke-virtual {v0, v1, v6, v9}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->loadGlyphRange(II[I)V

    const/4 v1, 0x0

    .line 65
    aget v15, v9, v1

    const/4 v1, 0x1

    .line 66
    aget v1, v9, v1

    sub-int v14, v1, v15

    .line 68
    iget v1, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    sub-int v13, v7, v1

    sub-int v12, v8, v7

    .line 71
    new-instance v27, Lcom/mta/tehreer/layout/GlyphRun;

    move-object/from16 v1, v27

    invoke-static/range {p3 .. p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    iget-boolean v7, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->isBackward:Z

    iget-byte v8, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->bidiLevel:B

    iget-object v9, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    iget-object v10, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    iget v11, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeSize:F

    move/from16 p1, v12

    iget v12, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->ascent:F

    move-object/from16 p2, v1

    move/from16 v1, p1

    move/from16 p1, v13

    iget v13, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->descent:F

    move/from16 v28, v2

    move/from16 v2, p1

    move/from16 p1, v14

    iget v14, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->leading:F

    move/from16 v29, v3

    move/from16 v3, p1

    move/from16 v30, v4

    new-instance v4, Lcom/mta/tehreer/internal/collections/JIntArrayList;

    move/from16 v31, v5

    move v5, v15

    move-object v15, v4

    move-object/from16 p1, v6

    iget-object v6, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphIds:[I

    invoke-direct {v4, v6, v5, v3}, Lcom/mta/tehreer/internal/collections/JIntArrayList;-><init>([III)V

    new-instance v4, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;

    move-object/from16 v16, v4

    iget-object v6, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphOffsets:[F

    invoke-direct {v4, v6, v5, v3}, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;-><init>([FII)V

    new-instance v4, Lcom/mta/tehreer/internal/collections/JFloatArrayList;

    move-object/from16 v17, v4

    iget-object v6, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->glyphAdvances:[F

    invoke-direct {v4, v6, v5, v3}, Lcom/mta/tehreer/internal/collections/JFloatArrayList;-><init>([FII)V

    new-instance v3, Lcom/mta/tehreer/internal/layout/ClusterMap;

    move-object/from16 v18, v3

    iget-object v4, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->clusterMap:[I

    invoke-direct {v3, v4, v2, v1, v5}, Lcom/mta/tehreer/internal/layout/ClusterMap;-><init>([IIII)V

    new-instance v20, Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    move-object/from16 v19, v20

    iget-object v3, v0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->caretEdges:Lcom/mta/tehreer/collections/FloatList;

    .line 80
    invoke-virtual/range {p0 .. p0}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->isVisuallyRTL()Z

    move-result v26

    move-object/from16 v21, v3

    move/from16 v22, v2

    move/from16 v23, v1

    invoke-direct/range {v20 .. v26}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;-><init>(Lcom/mta/tehreer/collections/FloatList;IIIIZ)V

    move-object/from16 v6, p1

    move-object/from16 v1, p2

    move/from16 v2, v28

    move/from16 v3, v29

    move/from16 v4, v30

    move/from16 v5, v31

    invoke-direct/range {v1 .. v19}, Lcom/mta/tehreer/layout/GlyphRun;-><init>(IIIILjava/util/List;ZBLcom/mta/tehreer/sfnt/WritingDirection;Lcom/mta/tehreer/graphics/Typeface;FFFFLcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/internal/layout/CaretEdgeList;)V

    return-object v27
.end method

.method private createMiddleTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 8

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    .line 256
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    move-object v3, p4

    move v4, p1

    move v5, p2

    move v6, p3

    move-object v7, p5

    invoke-static/range {v1 .. v7}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I

    move-result v0

    .line 257
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-static/range {v1 .. v7}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I

    move-result p3

    if-ge v0, p3, :cond_2

    .line 261
    iget-object p4, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    invoke-static {p4, p1, v0}, Lcom/mta/tehreer/internal/util/StringUtils;->getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I

    move-result v5

    .line 262
    iget-object p4, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    invoke-static {p4, p3, p2}, Lcom/mta/tehreer/internal/util/StringUtils;->getLeadingWhitespaceEnd(Ljava/lang/CharSequence;II)I

    move-result v6

    .line 264
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    const/4 p4, 0x0

    if-lt p1, v5, :cond_0

    if-ge v6, p2, :cond_1

    .line 268
    :cond_0
    new-instance p4, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;

    move-object v1, p4

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;-><init>(Lcom/mta/tehreer/layout/LineResolver;IIIILjava/util/List;)V

    .line 269
    invoke-virtual {p4}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->addAllRuns()V

    .line 271
    iget p4, p4, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->leadingTokenIndex:I

    .line 273
    :cond_1
    invoke-direct {p0, p6, p3, p4}, Lcom/mta/tehreer/layout/LineResolver;->addTokenRuns(Lcom/mta/tehreer/layout/ComposedLine;Ljava/util/List;I)V

    .line 275
    iget-object p4, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object p5, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 276
    invoke-virtual {p5, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->charLevel(I)B

    move-result p5

    .line 275
    invoke-static {p4, p1, p2, p3, p5}, Lcom/mta/tehreer/layout/LineResolver;->createComposedLine(Ljava/lang/CharSequence;IILjava/util/List;B)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1

    .line 279
    :cond_2
    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method private createStartTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 9

    .line 231
    iget-object v0, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    move-object v2, p4

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I

    move-result p3

    if-le p3, p1, :cond_1

    .line 233
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    const/4 p5, 0x0

    if-ge p3, p2, :cond_0

    .line 237
    new-instance p5, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;

    move-object v2, p5

    move-object v3, p0

    move v4, p1

    move v5, p2

    move v6, p1

    move v7, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;-><init>(Lcom/mta/tehreer/layout/LineResolver;IIIILjava/util/List;)V

    .line 238
    invoke-virtual {p5}, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->addAllRuns()V

    .line 240
    iget p5, p5, Lcom/mta/tehreer/layout/LineResolver$TruncationHandler;->trailingTokenIndex:I

    .line 242
    :cond_0
    invoke-direct {p0, p6, p4, p5}, Lcom/mta/tehreer/layout/LineResolver;->addTokenRuns(Lcom/mta/tehreer/layout/ComposedLine;Ljava/util/List;I)V

    .line 244
    iget-object p1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object p5, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 245
    invoke-virtual {p5, p3}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->charLevel(I)B

    move-result p5

    .line 244
    invoke-static {p1, p3, p2, p4, p5}, Lcom/mta/tehreer/layout/LineResolver;->createComposedLine(Ljava/lang/CharSequence;IILjava/util/List;B)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1

    .line 248
    :cond_1
    invoke-virtual {p0, p3, p2}, Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method createCompactLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 8

    .line 144
    invoke-virtual {p7}, Lcom/mta/tehreer/layout/ComposedLine;->getWidth()F

    move-result v0

    sub-float v4, p3, v0

    .line 146
    sget-object p3, Lcom/mta/tehreer/layout/LineResolver$2;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    invoke-virtual {p6}, Lcom/mta/tehreer/layout/TruncationPlace;->ordinal()I

    move-result p6

    aget p3, p3, p6

    const/4 p6, 0x1

    if-eq p3, p6, :cond_2

    const/4 p6, 0x2

    if-eq p3, p6, :cond_1

    const/4 p6, 0x3

    if-eq p3, p6, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p7

    .line 154
    invoke-direct/range {v1 .. v7}, Lcom/mta/tehreer/layout/LineResolver;->createEndTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1

    :cond_1
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p7

    .line 151
    invoke-direct/range {v1 .. v7}, Lcom/mta/tehreer/layout/LineResolver;->createMiddleTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1

    :cond_2
    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v5, p4

    move-object v6, p5

    move-object v7, p7

    .line 148
    invoke-direct/range {v1 .. v7}, Lcom/mta/tehreer/layout/LineResolver;->createStartTruncatedLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 3

    .line 124
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 125
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    new-instance v2, Lcom/mta/tehreer/layout/LineResolver$1;

    invoke-direct {v2, p0, v0}, Lcom/mta/tehreer/layout/LineResolver$1;-><init>(Lcom/mta/tehreer/layout/LineResolver;Ljava/util/List;)V

    invoke-virtual {v1, p1, p2, v2}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->forEachLineRun(IILcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;)V

    .line 135
    iget-object v1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 136
    invoke-virtual {v2, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->charLevel(I)B

    move-result v2

    .line 135
    invoke-static {v1, p1, p2, v0, v2}, Lcom/mta/tehreer/layout/LineResolver;->createComposedLine(Ljava/lang/CharSequence;IILjava/util/List;B)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/mta/tehreer/layout/LineResolver;->mSpanned:Landroid/text/Spanned;

    .line 50
    iput-object p2, p0, Lcom/mta/tehreer/layout/LineResolver;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 51
    iput-object p3, p0, Lcom/mta/tehreer/layout/LineResolver;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    return-void
.end method
