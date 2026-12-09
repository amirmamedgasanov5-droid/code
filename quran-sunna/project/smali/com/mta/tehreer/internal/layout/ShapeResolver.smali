.class public Lcom/mta/tehreer/internal/layout/ShapeResolver;
.super Ljava/lang/Object;
.source "ShapeResolver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fillRuns(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;[BLjava/util/List;Ljava/util/List;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/text/Spanned;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;[B",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/unicode/BidiParagraph;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/internal/layout/IntrinsicRun;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    .line 51
    :try_start_0
    new-instance v7, Lcom/mta/tehreer/unicode/BidiAlgorithm;

    invoke-direct {v7, v0}, Lcom/mta/tehreer/unicode/BidiAlgorithm;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 52
    :try_start_1
    new-instance v8, Lcom/mta/tehreer/sfnt/ShapingEngine;

    invoke-direct {v8}, Lcom/mta/tehreer/sfnt/ShapingEngine;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 54
    :try_start_2
    new-instance v9, Lcom/mta/tehreer/unicode/ScriptClassifier;

    invoke-direct {v9, v0}, Lcom/mta/tehreer/unicode/ScriptClassifier;-><init>(Ljava/lang/String;)V

    .line 55
    new-instance v10, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;

    move-object/from16 v11, p1

    move-object/from16 v1, p2

    invoke-direct {v10, v11, v1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;-><init>(Landroid/text/Spanned;Ljava/util/List;)V

    .line 57
    sget-object v12, Lcom/mta/tehreer/unicode/BaseDirection;->DEFAULT_LEFT_TO_RIGHT:Lcom/mta/tehreer/unicode/BaseDirection;

    const/16 v1, 0x10

    const/4 v13, 0x1

    .line 58
    invoke-static {v1, v13}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result v14

    const/4 v15, 0x0

    .line 59
    invoke-static {v1, v15}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result v16

    .line 62
    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v1, 0x0

    :goto_0
    if-eq v1, v6, :cond_6

    .line 65
    invoke-virtual {v7, v1, v6, v12}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->createParagraph(IILcom/mta/tehreer/unicode/BaseDirection;)Lcom/mta/tehreer/unicode/BidiParagraph;

    move-result-object v5

    .line 66
    invoke-virtual {v5}, Lcom/mta/tehreer/unicode/BidiParagraph;->getLogicalRuns()Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/mta/tehreer/unicode/BidiRun;

    .line 67
    iget v1, v4, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    iget v2, v4, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    invoke-virtual {v9, v1, v2}, Lcom/mta/tehreer/unicode/ScriptClassifier;->getScriptRuns(II)Ljava/lang/Iterable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/unicode/ScriptRun;

    .line 68
    iget v2, v1, Lcom/mta/tehreer/unicode/ScriptRun;->script:I

    invoke-static {v2}, Lcom/mta/tehreer/unicode/Script;->getOpenTypeTag(I)I

    move-result v2

    .line 69
    invoke-static {v2}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getScriptDirection(I)Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v3

    .line 71
    iget-byte v15, v4, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    and-int/2addr v15, v13

    if-ne v15, v13, :cond_0

    const/4 v15, 0x1

    goto :goto_3

    :cond_0
    const/4 v15, 0x0

    :goto_3
    if-eqz v15, :cond_1

    .line 72
    sget-object v13, Lcom/mta/tehreer/sfnt/WritingDirection;->LEFT_TO_RIGHT:Lcom/mta/tehreer/sfnt/WritingDirection;

    if-ne v3, v13, :cond_1

    const/4 v13, 0x1

    goto :goto_4

    :cond_1
    const/4 v13, 0x0

    :goto_4
    if-nez v15, :cond_2

    sget-object v15, Lcom/mta/tehreer/sfnt/WritingDirection;->RIGHT_TO_LEFT:Lcom/mta/tehreer/sfnt/WritingDirection;

    if-ne v3, v15, :cond_2

    const/4 v15, 0x1

    goto :goto_5

    :cond_2
    const/4 v15, 0x0

    :goto_5
    or-int/2addr v13, v15

    if-eqz v13, :cond_3

    .line 74
    sget-object v13, Lcom/mta/tehreer/sfnt/ShapingOrder;->BACKWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    goto :goto_6

    :cond_3
    sget-object v13, Lcom/mta/tehreer/sfnt/ShapingOrder;->FORWARD:Lcom/mta/tehreer/sfnt/ShapingOrder;

    .line 76
    :goto_6
    iget v15, v1, Lcom/mta/tehreer/unicode/ScriptRun;->charStart:I

    iget v1, v1, Lcom/mta/tehreer/unicode/ScriptRun;->charEnd:I

    invoke-virtual {v10, v15, v1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->reset(II)V

    .line 78
    invoke-virtual {v8, v2}, Lcom/mta/tehreer/sfnt/ShapingEngine;->setScriptTag(I)V

    .line 79
    invoke-virtual {v8, v3}, Lcom/mta/tehreer/sfnt/ShapingEngine;->setWritingDirection(Lcom/mta/tehreer/sfnt/WritingDirection;)V

    .line 80
    invoke-virtual {v8, v13}, Lcom/mta/tehreer/sfnt/ShapingEngine;->setShapingOrder(Lcom/mta/tehreer/sfnt/ShapingOrder;)V

    .line 82
    iget-byte v13, v4, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p5

    move-object v15, v4

    move-object v4, v10

    move-object v0, v5

    move-object v5, v8

    move/from16 v19, v6

    move v6, v13

    invoke-static/range {v1 .. v6}, Lcom/mta/tehreer/internal/layout/ShapeResolver;->resolveTypefaces(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;Lcom/mta/tehreer/internal/layout/ShapingRunLocator;Lcom/mta/tehreer/sfnt/ShapingEngine;B)V

    move-object v5, v0

    move-object v4, v15

    move/from16 v6, v19

    const/4 v13, 0x1

    const/4 v15, 0x0

    move-object/from16 v0, p0

    goto :goto_2

    :cond_4
    move-object/from16 v0, p0

    goto :goto_1

    :cond_5
    move-object/from16 v1, p4

    move-object v0, v5

    move/from16 v19, v6

    .line 85
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    invoke-virtual {v0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result v2

    aget-byte v3, p3, v2

    or-int v3, v3, v16

    int-to-byte v3, v3

    aput-byte v3, p3, v2

    .line 88
    invoke-virtual {v0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget-byte v4, p3, v2

    or-int/2addr v4, v14

    int-to-byte v4, v4

    aput-byte v4, p3, v2

    .line 90
    invoke-virtual {v0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const/4 v13, 0x1

    const/4 v15, 0x0

    move v1, v0

    move/from16 v6, v19

    move-object/from16 v0, p0

    goto/16 :goto_0

    .line 94
    :cond_6
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingEngine;->dispose()V

    .line 97
    invoke-virtual {v7}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->dispose()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_7

    :catchall_1
    move-exception v0

    move-object v8, v1

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object v7, v1

    move-object v8, v7

    :goto_7
    if-eqz v8, :cond_7

    .line 94
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingEngine;->dispose()V

    :cond_7
    if-eqz v7, :cond_8

    .line 97
    invoke-virtual {v7}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->dispose()V

    .line 99
    :cond_8
    goto :goto_9

    :goto_8
    throw v0

    :goto_9
    goto :goto_8
.end method

.method private static resolveTypefaces(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;Lcom/mta/tehreer/internal/layout/ShapingRunLocator;Lcom/mta/tehreer/sfnt/ShapingEngine;B)V
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/text/Spanned;",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/internal/layout/IntrinsicRun;",
            ">;",
            "Lcom/mta/tehreer/internal/layout/ShapingRunLocator;",
            "Lcom/mta/tehreer/sfnt/ShapingEngine;",
            "B)V"
        }
    .end annotation

    move-object/from16 v0, p4

    const/4 v1, 0x0

    move-object v2, v1

    .line 108
    :goto_0
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->moveNext()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 109
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getRunStart()I

    move-result v3

    .line 110
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getRunEnd()I

    move-result v10

    .line 112
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v11, :cond_0

    const/4 v4, 0x1

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    .line 113
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "No typeface is specified for range ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x29

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 115
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getTypeSize()F

    move-result v14

    .line 116
    invoke-virtual {v11}, Lcom/mta/tehreer/graphics/Typeface;->getUnitsPerEm()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v14, v4

    .line 117
    invoke-virtual {v11}, Lcom/mta/tehreer/graphics/Typeface;->getAscent()I

    move-result v5

    int-to-float v5, v5

    mul-float v15, v5, v4

    .line 118
    invoke-virtual {v11}, Lcom/mta/tehreer/graphics/Typeface;->getDescent()I

    move-result v5

    int-to-float v5, v5

    mul-float v16, v5, v4

    .line 119
    invoke-virtual {v11}, Lcom/mta/tehreer/graphics/Typeface;->getLeading()I

    move-result v5

    int-to-float v5, v5

    mul-float v17, v5, v4

    .line 121
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getReplacement()Landroid/text/style/ReplacementSpan;

    move-result-object v4

    if-nez v4, :cond_5

    .line 125
    invoke-virtual {v0, v11}, Lcom/mta/tehreer/sfnt/ShapingEngine;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 126
    invoke-virtual {v0, v14}, Lcom/mta/tehreer/sfnt/ShapingEngine;->setTypeSize(F)V

    move-object/from16 v9, p0

    .line 131
    :try_start_0
    invoke-virtual {v0, v9, v3, v10}, Lcom/mta/tehreer/sfnt/ShapingEngine;->shapeText(Ljava/lang/String;II)Lcom/mta/tehreer/sfnt/ShapingResult;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 133
    :try_start_1
    invoke-virtual/range {p4 .. p4}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v18

    .line 134
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingResult;->isBackward()Z

    move-result v7

    .line 135
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphIds()Lcom/mta/tehreer/collections/IntList;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mta/tehreer/collections/IntList;->toArray()[I

    move-result-object v6

    .line 136
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphOffsets()Lcom/mta/tehreer/collections/PointList;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mta/tehreer/collections/PointList;->toArray()[F

    move-result-object v19

    .line 137
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphAdvances()Lcom/mta/tehreer/collections/FloatList;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mta/tehreer/collections/FloatList;->toArray()[F

    move-result-object v20

    .line 138
    invoke-virtual {v8}, Lcom/mta/tehreer/sfnt/ShapingResult;->getClusterMap()Lcom/mta/tehreer/collections/IntList;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mta/tehreer/collections/IntList;->toArray()[I

    move-result-object v21

    .line 139
    invoke-virtual {v8, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->getCaretEdges([Z)Lcom/mta/tehreer/collections/FloatList;

    move-result-object v22

    .line 141
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getScaleX()F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 142
    invoke-static {v4, v5}, Ljava/lang/Float;->compare(FF)I

    move-result v5

    if-eqz v5, :cond_1

    const/4 v5, 0x0

    .line 143
    :goto_2
    array-length v1, v6

    if-ge v5, v1, :cond_1

    mul-int/lit8 v1, v5, 0x2

    .line 144
    aget v23, v19, v1

    mul-float v23, v23, v4

    aput v23, v19, v1

    .line 145
    aget v1, v20, v5

    mul-float v1, v1, v4

    aput v1, v20, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 149
    :cond_1
    invoke-virtual/range {p3 .. p3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->getBaselineShift()F

    move-result v1

    const/4 v4, 0x0

    .line 150
    invoke-static {v1, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v4

    if-eqz v4, :cond_2

    .line 151
    :goto_3
    array-length v4, v6

    if-ge v12, v4, :cond_2

    mul-int/lit8 v4, v12, 0x2

    add-int/2addr v4, v13

    .line 152
    aget v5, v19, v4

    add-float/2addr v5, v1

    aput v5, v19, v4

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    .line 156
    :cond_2
    new-instance v1, Lcom/mta/tehreer/internal/layout/IntrinsicRun;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v4, v1

    move v5, v3

    move-object v3, v6

    move v6, v10

    move-object/from16 v23, v8

    move/from16 v8, p5

    move-object/from16 v9, v18

    move-object v10, v11

    move v11, v14

    move v12, v15

    move/from16 v13, v16

    move/from16 v14, v17

    move-object v15, v3

    move-object/from16 v16, v19

    move-object/from16 v17, v20

    move-object/from16 v18, v21

    move-object/from16 v19, v22

    :try_start_2
    invoke-direct/range {v4 .. v19}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;-><init>(IIZBLcom/mta/tehreer/sfnt/WritingDirection;Lcom/mta/tehreer/graphics/Typeface;FFFF[I[F[F[ILcom/mta/tehreer/collections/FloatList;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v23, :cond_3

    .line 163
    invoke-virtual/range {v23 .. v23}, Lcom/mta/tehreer/sfnt/ShapingResult;->dispose()V

    :cond_3
    move-object v3, v2

    move-object v2, v1

    move-object/from16 v1, p2

    goto/16 :goto_6

    :catchall_0
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v23, v8

    goto :goto_4

    :catchall_2
    move-exception v0

    const/16 v23, 0x0

    :goto_4
    if-eqz v23, :cond_4

    invoke-virtual/range {v23 .. v23}, Lcom/mta/tehreer/sfnt/ShapingResult;->dispose()V

    .line 165
    :cond_4
    throw v0

    :cond_5
    if-nez v2, :cond_6

    .line 168
    new-instance v2, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {v2}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    :cond_6
    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v15, v1

    neg-float v5, v15

    float-to-int v5, v5

    .line 171
    iput v5, v2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    add-float v5, v16, v1

    float-to-int v5, v5

    .line 172
    iput v5, v2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    add-float v1, v17, v1

    float-to-int v1, v1

    .line 173
    iput v1, v2, Landroid/graphics/Paint$FontMetricsInt;->leading:I

    const/16 v1, 0x20

    .line 175
    invoke-virtual {v11, v1}, Lcom/mta/tehreer/graphics/Typeface;->getGlyphId(I)I

    move-result v1

    const/4 v5, 0x0

    move-object/from16 v6, p1

    move v7, v3

    move v8, v10

    move-object v9, v2

    .line 176
    invoke-virtual/range {v4 .. v9}, Landroid/text/style/ReplacementSpan;->getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I

    move-result v4

    sub-int v5, v10, v3

    .line 179
    invoke-virtual/range {p4 .. p4}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v9

    new-array v15, v13, [I

    aput v1, v15, v12

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 181
    fill-array-data v1, :array_0

    new-array v13, v13, [F

    int-to-float v4, v4

    aput v4, v13, v12

    .line 183
    new-array v8, v5, [I

    add-int/lit8 v6, v5, 0x1

    .line 184
    new-array v6, v6, [F

    and-int/lit8 v7, p5, 0x1

    if-nez v7, :cond_7

    .line 187
    aput v4, v6, v5

    goto :goto_5

    .line 189
    :cond_7
    aput v4, v6, v12

    .line 192
    :goto_5
    new-instance v20, Lcom/mta/tehreer/internal/layout/IntrinsicRun;

    const/4 v7, 0x0

    iget v4, v2, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    neg-int v4, v4

    int-to-float v12, v4

    iget v4, v2, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    int-to-float v5, v4

    iget v4, v2, Landroid/graphics/Paint$FontMetricsInt;->leading:I

    int-to-float v4, v4

    .line 196
    invoke-static {v6}, Lcom/mta/tehreer/collections/FloatList;->of([F)Lcom/mta/tehreer/collections/FloatList;

    move-result-object v19

    move/from16 v16, v4

    move-object/from16 v4, v20

    move/from16 v17, v5

    move v5, v3

    move v6, v10

    move-object v3, v8

    move/from16 v8, p5

    move-object v10, v11

    move v11, v14

    move-object/from16 v18, v13

    move/from16 v13, v17

    move/from16 v14, v16

    move-object/from16 v16, v1

    move-object/from16 v17, v18

    move-object/from16 v18, v3

    invoke-direct/range {v4 .. v19}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;-><init>(IIZBLcom/mta/tehreer/sfnt/WritingDirection;Lcom/mta/tehreer/graphics/Typeface;FFFF[I[F[F[ILcom/mta/tehreer/collections/FloatList;)V

    move-object/from16 v1, p2

    move-object v3, v2

    move-object/from16 v2, v20

    .line 199
    :goto_6
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v3

    const/4 v1, 0x0

    goto/16 :goto_0

    :cond_8
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data
.end method
