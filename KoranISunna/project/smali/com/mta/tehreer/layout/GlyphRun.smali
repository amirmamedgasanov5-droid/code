.class public Lcom/mta/tehreer/layout/GlyphRun;
.super Ljava/lang/Object;
.source "GlyphRun.java"


# instance fields
.field private final ascent:F

.field private final bidiLevel:B

.field private final caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

.field private final charEnd:I

.field private final charStart:I

.field private final clusterMap:Lcom/mta/tehreer/collections/IntList;

.field private final descent:F

.field private final endExtraLength:I

.field private final glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

.field private final glyphIds:Lcom/mta/tehreer/collections/IntList;

.field private final glyphOffsets:Lcom/mta/tehreer/collections/PointList;

.field private final isBackward:Z

.field private final leading:F

.field private originX:F

.field private originY:F

.field private final spans:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final startExtraLength:I

.field private final typeSize:F

.field private final typeface:Lcom/mta/tehreer/graphics/Typeface;

.field private final writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;


# direct methods
.method constructor <init>(IIIILjava/util/List;ZBLcom/mta/tehreer/sfnt/WritingDirection;Lcom/mta/tehreer/graphics/Typeface;FFFFLcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/internal/layout/CaretEdgeList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;ZB",
            "Lcom/mta/tehreer/sfnt/WritingDirection;",
            "Lcom/mta/tehreer/graphics/Typeface;",
            "FFFF",
            "Lcom/mta/tehreer/collections/IntList;",
            "Lcom/mta/tehreer/collections/PointList;",
            "Lcom/mta/tehreer/collections/FloatList;",
            "Lcom/mta/tehreer/collections/IntList;",
            "Lcom/mta/tehreer/internal/layout/CaretEdgeList;",
            ")V"
        }
    .end annotation

    move-object v0, p0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    .line 75
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    move v1, p2

    .line 76
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    move v1, p3

    .line 77
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    move v1, p4

    .line 78
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->endExtraLength:I

    move-object v1, p5

    .line 79
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->spans:Ljava/util/List;

    move v1, p6

    .line 80
    iput-boolean v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    move-object v1, p8

    .line 81
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    move v1, p7

    .line 82
    iput-byte v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    move-object v1, p9

    .line 83
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    move v1, p10

    .line 84
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    move v1, p11

    .line 85
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    move v1, p12

    .line 86
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    move v1, p13

    .line 87
    iput v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    move-object/from16 v1, p14

    .line 88
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    move-object/from16 v1, p15

    .line 89
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    move-object/from16 v1, p16

    .line 90
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    move-object/from16 v1, p17

    .line 91
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    move-object/from16 v1, p18

    .line 92
    iput-object v1, v0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/layout/GlyphRun;)V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    .line 97
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    .line 98
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    .line 99
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->endExtraLength:I

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->endExtraLength:I

    .line 100
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->spans:Ljava/util/List;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->spans:Ljava/util/List;

    .line 101
    iget-boolean v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    iput-boolean v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    .line 102
    iget-byte v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    iput-byte v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    .line 103
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    .line 104
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 105
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    .line 106
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    .line 107
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    .line 108
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    .line 109
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    .line 110
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    .line 111
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    .line 112
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    .line 113
    iget-object v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    iput-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    .line 114
    iget v0, p1, Lcom/mta/tehreer/layout/GlyphRun;->originX:F

    iput v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->originX:F

    .line 115
    iget p1, p1, Lcom/mta/tehreer/layout/GlyphRun;->originY:F

    iput p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->originY:F

    return-void
.end method

.method private checkCharIndex(I)V
    .locals 3

    .line 119
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Char Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Run Range: ["

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private checkGlyphRange(II)V
    .locals 6

    .line 124
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v0}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz p1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 126
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Glyph Start: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-gt p2, v0, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 127
    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Glyph End: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", Glyph Count: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-lt p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 128
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad Range: ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private drawEdgeCluster(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;Lcom/mta/tehreer/internal/layout/ClusterRange;)V
    .locals 5

    .line 621
    iget v0, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 622
    :goto_0
    iget v1, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualEnd:I

    iget v4, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    if-le v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 627
    :goto_1
    invoke-direct {p0}, Lcom/mta/tehreer/layout/GlyphRun;->isVisuallyRTL()Z

    move-result v1

    const/high16 v3, -0x800000    # Float.NEGATIVE_INFINITY

    const/high16 v4, 0x7f800000    # Float.POSITIVE_INFINITY

    if-nez v1, :cond_4

    if-eqz v0, :cond_2

    .line 628
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-direct {p0, v0}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result v0

    goto :goto_2

    :cond_2
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    :goto_2
    if-eqz v2, :cond_3

    .line 629
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    invoke-direct {p0, v1}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result v1

    goto :goto_4

    :cond_3
    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    goto :goto_4

    :cond_4
    if-eqz v0, :cond_5

    .line 631
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-direct {p0, v0}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result v0

    move v1, v0

    goto :goto_3

    :cond_5
    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    :goto_3
    if-eqz v2, :cond_6

    .line 632
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    invoke-direct {p0, v0}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result v0

    goto :goto_4

    :cond_6
    const/high16 v0, -0x800000    # Float.NEGATIVE_INFINITY

    .line 635
    :goto_4
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    .line 636
    invoke-virtual {p2, v0, v3, v1, v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 637
    iget v0, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualStart:I

    iget v1, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualEnd:I

    invoke-direct {p0, v0, v1}, Lcom/mta/tehreer/layout/GlyphRun;->getLeadingEdge(II)F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 639
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    iget v1, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget v2, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 640
    invoke-virtual {v0, v1, v2}, Lcom/mta/tehreer/collections/IntList;->subList(II)Lcom/mta/tehreer/collections/IntList;

    move-result-object v0

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    iget v2, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget v3, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 641
    invoke-virtual {v1, v2, v3}, Lcom/mta/tehreer/collections/PointList;->subList(II)Lcom/mta/tehreer/collections/PointList;

    move-result-object v1

    iget-object v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    iget v3, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget p3, p3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 642
    invoke-virtual {v2, v3, p3}, Lcom/mta/tehreer/collections/FloatList;->subList(II)Lcom/mta/tehreer/collections/FloatList;

    move-result-object p3

    .line 639
    invoke-virtual {p1, p2, v0, v1, p3}, Lcom/mta/tehreer/graphics/Renderer;->drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)V

    .line 644
    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private getCaretEdge(I)F
    .locals 2

    .line 442
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 445
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->get(I)F

    move-result p1

    return p1
.end method

.method private getClusterRange(ILcom/mta/tehreer/internal/layout/ClusterRange;)Lcom/mta/tehreer/internal/layout/ClusterRange;
    .locals 4

    .line 594
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getActualClusterStart(I)I

    move-result v0

    .line 595
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getActualClusterEnd(I)I

    move-result v1

    .line 597
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getLeadingGlyphIndex(I)I

    move-result v2

    .line 598
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getTrailingGlyphIndex(I)I

    move-result p1

    .line 600
    new-instance v3, Lcom/mta/tehreer/internal/layout/ClusterRange;

    invoke-direct {v3}, Lcom/mta/tehreer/internal/layout/ClusterRange;-><init>()V

    .line 601
    iput v0, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualStart:I

    .line 602
    iput v1, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualEnd:I

    .line 603
    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    .line 604
    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    if-eqz p2, :cond_2

    .line 607
    iget p1, p2, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget v0, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 608
    iget v0, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget p2, p2, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 610
    iget-boolean v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget p2, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    :goto_0
    iput p2, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    .line 611
    iget-boolean p2, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    iget p1, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    :goto_1
    iput p1, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 613
    :cond_2
    iget p1, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    iget p2, v3, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    if-ge p1, p2, :cond_3

    return-object v3

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private getLeadingEdge(II)F
    .locals 1

    .line 449
    iget-boolean v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result p1

    return p1
.end method

.method private isVisuallyRTL()Z
    .locals 2

    .line 228
    iget-byte v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method


# virtual methods
.method public computeBoundingBox(Lcom/mta/tehreer/graphics/Renderer;II)Landroid/graphics/RectF;
    .locals 3

    .line 582
    invoke-direct {p0, p2, p3}, Lcom/mta/tehreer/layout/GlyphRun;->checkGlyphRange(II)V

    .line 584
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 585
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setTypeSize(F)V

    .line 586
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setWritingDirection(Lcom/mta/tehreer/sfnt/WritingDirection;)V

    .line 588
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v0, p2, p3}, Lcom/mta/tehreer/collections/IntList;->subList(II)Lcom/mta/tehreer/collections/IntList;

    move-result-object v0

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    .line 589
    invoke-virtual {v1, p2, p3}, Lcom/mta/tehreer/collections/PointList;->subList(II)Lcom/mta/tehreer/collections/PointList;

    move-result-object v1

    iget-object v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    .line 590
    invoke-virtual {v2, p2, p3}, Lcom/mta/tehreer/collections/FloatList;->subList(II)Lcom/mta/tehreer/collections/FloatList;

    move-result-object p2

    .line 588
    invoke-virtual {p1, v0, v1, p2}, Lcom/mta/tehreer/graphics/Renderer;->computeBoundingBox(Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method public computeCharDistance(I)F
    .locals 3

    .line 462
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    if-gt p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Char Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", Run Range: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 465
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->getCaretEdge(I)F

    move-result p1

    return p1
.end method

.method public computeNearestCharIndex(F)I
    .locals 9

    .line 499
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    .line 500
    invoke-direct {p0}, Lcom/mta/tehreer/layout/GlyphRun;->isVisuallyRTL()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 508
    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    :goto_0
    const/4 v3, -0x1

    if-eqz v1, :cond_1

    const/4 v1, -0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x1

    :goto_1
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, -0x1

    .line 511
    :goto_2
    iget v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    if-gt v2, v7, :cond_3

    iget v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    if-lt v2, v7, :cond_3

    .line 512
    iget-object v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    sub-int v8, v2, v0

    invoke-virtual {v7, v8}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->get(I)F

    move-result v7

    cmpg-float v8, v7, p1

    if-gtz v8, :cond_2

    add-int v5, v2, v1

    move v6, v2

    move v2, v5

    move v5, v7

    goto :goto_2

    :cond_2
    move v4, v7

    goto :goto_3

    :cond_3
    const/4 v2, -0x1

    :goto_3
    if-ne v6, v3, :cond_4

    .line 528
    iget p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    return p1

    :cond_4
    if-ne v2, v3, :cond_5

    .line 533
    iget p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    return p1

    :cond_5
    add-float/2addr v5, v4

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v5, v0

    cmpg-float p1, p1, v5

    if-gtz p1, :cond_6

    return v6

    :cond_6
    return v2
.end method

.method computeRangeDistance(II)F
    .locals 2

    .line 469
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    sub-int/2addr p2, v0

    .line 473
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    invoke-direct {p0}, Lcom/mta/tehreer/layout/GlyphRun;->isVisuallyRTL()Z

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->distance(IIZ)F

    move-result p1

    return p1
.end method

.method public computeTypographicExtent(II)F
    .locals 2

    .line 554
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/GlyphRun;->checkGlyphRange(II)V

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    .line 559
    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result v1

    add-float/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;)V
    .locals 13

    .line 655
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 656
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setTypeSize(F)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 657
    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setScaleX(F)V

    .line 658
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setWritingDirection(Lcom/mta/tehreer/sfnt/WritingDirection;)V

    .line 660
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/Renderer;->getFillColor()I

    move-result v0

    .line 663
    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->spans:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 664
    instance-of v5, v4, Landroid/text/style/ForegroundColorSpan;

    if-eqz v5, :cond_1

    .line 665
    check-cast v4, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v4}, Landroid/text/style/ForegroundColorSpan;->getForegroundColor()I

    move-result v4

    invoke-virtual {p1, v4}, Lcom/mta/tehreer/graphics/Renderer;->setFillColor(I)V

    goto :goto_0

    .line 666
    :cond_1
    instance-of v5, v4, Landroid/text/style/ReplacementSpan;

    if-eqz v5, :cond_2

    .line 667
    check-cast v4, Landroid/text/style/ReplacementSpan;

    move-object v3, v4

    goto :goto_0

    .line 668
    :cond_2
    instance-of v5, v4, Landroid/text/style/ScaleXSpan;

    if-eqz v5, :cond_0

    .line 669
    check-cast v4, Landroid/text/style/ScaleXSpan;

    invoke-virtual {v4}, Landroid/text/style/ScaleXSpan;->getScaleX()F

    move-result v4

    invoke-virtual {p1, v4}, Lcom/mta/tehreer/graphics/Renderer;->setScaleX(F)V

    goto :goto_0

    :cond_3
    if-nez v3, :cond_a

    .line 677
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    if-lez v1, :cond_4

    .line 678
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-direct {p0, v1, v2}, Lcom/mta/tehreer/layout/GlyphRun;->getClusterRange(ILcom/mta/tehreer/internal/layout/ClusterRange;)Lcom/mta/tehreer/internal/layout/ClusterRange;

    move-result-object v1

    goto :goto_1

    :cond_4
    move-object v1, v2

    .line 680
    :goto_1
    iget v3, p0, Lcom/mta/tehreer/layout/GlyphRun;->endExtraLength:I

    if-lez v3, :cond_5

    .line 681
    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, v2, v1}, Lcom/mta/tehreer/layout/GlyphRun;->getClusterRange(ILcom/mta/tehreer/internal/layout/ClusterRange;)Lcom/mta/tehreer/internal/layout/ClusterRange;

    move-result-object v2

    :cond_5
    const/4 v3, 0x0

    .line 685
    iget-object v4, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v4}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v4

    .line 687
    iget v5, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    .line 688
    iget v6, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    if-eqz v1, :cond_7

    .line 691
    invoke-direct {p0, p1, p2, v1}, Lcom/mta/tehreer/layout/GlyphRun;->drawEdgeCluster(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;Lcom/mta/tehreer/internal/layout/ClusterRange;)V

    .line 694
    iget v5, v1, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualEnd:I

    .line 696
    iget-boolean v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-nez v7, :cond_6

    iget v3, v1, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 697
    :cond_6
    iget-boolean v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-eqz v7, :cond_7

    iget v4, v1, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    :cond_7
    if-eqz v2, :cond_9

    .line 701
    iget v6, v2, Lcom/mta/tehreer/internal/layout/ClusterRange;->actualStart:I

    .line 703
    iget-boolean v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-nez v1, :cond_8

    iget v4, v2, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphStart:I

    .line 704
    :cond_8
    iget-boolean v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    if-eqz v1, :cond_9

    iget v3, v2, Lcom/mta/tehreer/internal/layout/ClusterRange;->glyphEnd:I

    .line 707
    :cond_9
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    .line 708
    invoke-direct {p0, v5, v6}, Lcom/mta/tehreer/layout/GlyphRun;->getLeadingEdge(II)F

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {p2, v1, v5}, Landroid/graphics/Canvas;->translate(FF)V

    .line 710
    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    .line 711
    invoke-virtual {v1, v3, v4}, Lcom/mta/tehreer/collections/IntList;->subList(II)Lcom/mta/tehreer/collections/IntList;

    move-result-object v1

    iget-object v5, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    .line 712
    invoke-virtual {v5, v3, v4}, Lcom/mta/tehreer/collections/PointList;->subList(II)Lcom/mta/tehreer/collections/PointList;

    move-result-object v5

    iget-object v6, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    .line 713
    invoke-virtual {v6, v3, v4}, Lcom/mta/tehreer/collections/FloatList;->subList(II)Lcom/mta/tehreer/collections/FloatList;

    move-result-object v3

    .line 710
    invoke-virtual {p1, p2, v1, v5, v3}, Lcom/mta/tehreer/graphics/Renderer;->drawGlyphs(Landroid/graphics/Canvas;Lcom/mta/tehreer/collections/IntList;Lcom/mta/tehreer/collections/PointList;Lcom/mta/tehreer/collections/FloatList;)V

    .line 715
    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V

    if-eqz v2, :cond_b

    .line 718
    invoke-direct {p0, p1, p2, v2}, Lcom/mta/tehreer/layout/GlyphRun;->drawEdgeCluster(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;Lcom/mta/tehreer/internal/layout/ClusterRange;)V

    goto :goto_2

    .line 721
    :cond_a
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    neg-float v1, v1

    float-to-int v9, v1

    .line 722
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    add-float/2addr v1, v2

    float-to-int v11, v1

    const/4 v5, 0x0

    .line 724
    iget v6, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v7, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    move-object v4, p2

    invoke-virtual/range {v3 .. v12}, Landroid/text/style/ReplacementSpan;->draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V

    .line 729
    :cond_b
    :goto_2
    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/Renderer;->setFillColor(I)V

    return-void
.end method

.method public getActualClusterEnd(I)I
    .locals 2

    .line 387
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->checkCharIndex(I)V

    .line 389
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 392
    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    invoke-static {v1, p1}, Lcom/mta/tehreer/internal/util/Clusters;->actualClusterEnd(Lcom/mta/tehreer/collections/IntList;I)I

    move-result p1

    add-int/2addr p1, v0

    return p1
.end method

.method public getActualClusterStart(I)I
    .locals 2

    .line 366
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->checkCharIndex(I)V

    .line 368
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 371
    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    invoke-static {v1, p1}, Lcom/mta/tehreer/internal/util/Clusters;->actualClusterStart(Lcom/mta/tehreer/collections/IntList;I)I

    move-result p1

    add-int/2addr p1, v0

    return p1
.end method

.method public getAscent()F
    .locals 1

    .line 309
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    return v0
.end method

.method public getBidiLevel()B
    .locals 1

    .line 197
    iget-byte v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    return v0
.end method

.method public getCharEnd()I
    .locals 1

    .line 150
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    return v0
.end method

.method public getCharStart()I
    .locals 1

    .line 141
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    return v0
.end method

.method public getClusterMap()Lcom/mta/tehreer/collections/IntList;
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    return-object v0
.end method

.method public getDescent()F
    .locals 1

    .line 319
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    return v0
.end method

.method public getEndExtraLength()I
    .locals 1

    .line 188
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->endExtraLength:I

    return v0
.end method

.method public getGlyphAdvances()Lcom/mta/tehreer/collections/FloatList;
    .locals 1

    .line 264
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    return-object v0
.end method

.method public getGlyphCount()I
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v0}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v0

    return v0
.end method

.method public getGlyphIds()Lcom/mta/tehreer/collections/IntList;
    .locals 1

    .line 246
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    return-object v0
.end method

.method public getGlyphOffsets()Lcom/mta/tehreer/collections/PointList;
    .locals 1

    .line 255
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    return-object v0
.end method

.method public getHeight()F
    .locals 2

    .line 350
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getLeading()F
    .locals 1

    .line 329
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    return v0
.end method

.method public getLeadingGlyphIndex(I)I
    .locals 3

    .line 410
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->checkCharIndex(I)V

    .line 412
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 415
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    iget-boolean v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    iget-object v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v2}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v2

    invoke-static {v0, p1, v1, v2}, Lcom/mta/tehreer/internal/util/Clusters;->leadingGlyphIndex(Lcom/mta/tehreer/collections/IntList;IZI)I

    move-result p1

    return p1
.end method

.method public getOriginX()F
    .locals 1

    .line 282
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->originX:F

    return v0
.end method

.method public getOriginY()F
    .locals 1

    .line 295
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->originY:F

    return v0
.end method

.method getSpans()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .line 132
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->spans:Ljava/util/List;

    return-object v0
.end method

.method public getStartExtraLength()I
    .locals 1

    .line 169
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    return v0
.end method

.method public getTrailingGlyphIndex(I)I
    .locals 3

    .line 433
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/GlyphRun;->checkCharIndex(I)V

    .line 435
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    sub-int/2addr v0, v1

    sub-int/2addr p1, v0

    .line 438
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    iget-boolean v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->isBackward:Z

    iget-object v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    invoke-virtual {v2}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v2

    invoke-static {v0, p1, v1, v2}, Lcom/mta/tehreer/internal/util/Clusters;->trailingGlyphIndex(Lcom/mta/tehreer/collections/IntList;IZI)I

    move-result p1

    return p1
.end method

.method public getTypeSize()F
    .locals 1

    .line 215
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeSize:F

    return v0
.end method

.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-object v0
.end method

.method public getWidth()F
    .locals 4

    .line 338
    iget v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->startExtraLength:I

    .line 339
    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    iget v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    sub-int/2addr v1, v2

    .line 341
    iget-object v2, p0, Lcom/mta/tehreer/layout/GlyphRun;->caretEdges:Lcom/mta/tehreer/internal/layout/CaretEdgeList;

    add-int/2addr v1, v0

    invoke-direct {p0}, Lcom/mta/tehreer/layout/GlyphRun;->isVisuallyRTL()Z

    move-result v3

    invoke-virtual {v2, v0, v1, v3}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->distance(IIZ)F

    move-result v0

    return v0
.end method

.method public getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 1

    .line 224
    iget-object v0, p0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    return-object v0
.end method

.method setOriginX(F)V
    .locals 0

    .line 286
    iput p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->originX:F

    return-void
.end method

.method setOriginY(F)V
    .locals 0

    .line 299
    iput p1, p0, Lcom/mta/tehreer/layout/GlyphRun;->originY:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 734
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "GlyphRun{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->charEnd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", bidiLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->bidiLevel:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", writingDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->writingDirection:Lcom/mta/tehreer/sfnt/WritingDirection;

    .line 737
    invoke-virtual {v1}, Lcom/mta/tehreer/sfnt/WritingDirection;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", glyphCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 738
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/GlyphRun;->getGlyphCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", glyphIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphIds:Lcom/mta/tehreer/collections/IntList;

    .line 739
    invoke-virtual {v1}, Lcom/mta/tehreer/collections/IntList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", glyphOffsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphOffsets:Lcom/mta/tehreer/collections/PointList;

    .line 740
    invoke-virtual {v1}, Lcom/mta/tehreer/collections/PointList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", glyphAdvances="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->glyphAdvances:Lcom/mta/tehreer/collections/FloatList;

    .line 741
    invoke-virtual {v1}, Lcom/mta/tehreer/collections/FloatList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", clusterMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->clusterMap:Lcom/mta/tehreer/collections/IntList;

    .line 742
    invoke-virtual {v1}, Lcom/mta/tehreer/collections/IntList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", originX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->originX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", originY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->originY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", ascent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->ascent:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", descent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->descent:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", leading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/GlyphRun;->leading:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 748
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/GlyphRun;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 749
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/GlyphRun;->getHeight()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
