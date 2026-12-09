.class public Lcom/mta/tehreer/layout/ComposedFrame;
.super Ljava/lang/Object;
.source "ComposedFrame.java"


# instance fields
.field private final frameEnd:I

.field private final frameStart:I

.field private final lineList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/ComposedLine;",
            ">;"
        }
    .end annotation
.end field

.field private mHeight:F

.field private mOriginX:F

.field private mOriginY:F

.field private mWidth:F

.field private paint:Landroid/graphics/Paint;

.field private final source:Ljava/lang/CharSequence;


# direct methods
.method constructor <init>(Ljava/lang/CharSequence;IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/CharSequence;",
            "II",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/ComposedLine;",
            ">;)V"
        }
    .end annotation

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    iput-object p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->source:Ljava/lang/CharSequence;

    .line 58
    iput p2, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    .line 59
    iput p3, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    .line 60
    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    return-void
.end method

.method private addSelectionParts(Lcom/mta/tehreer/layout/ComposedLine;IIFFLandroid/graphics/Path;)V
    .locals 8

    .line 199
    invoke-virtual {p1, p2, p3}, Lcom/mta/tehreer/layout/ComposedLine;->computeVisualEdges(II)[F

    move-result-object p2

    .line 200
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getLeft()F

    move-result p1

    .line 202
    array-length p3, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 206
    aget v0, p2, v0

    add-float v3, v0, p1

    add-int/lit8 v0, v1, 0x1

    .line 207
    aget v1, p2, v1

    add-float v5, v1, p1

    .line 209
    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v2, p6

    move v4, p4

    move v6, p5

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private checkSubRange(II)V
    .locals 8

    .line 215
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char Start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", Frame Range: ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x29

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 216
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    if-gt p2, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Char End: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-lt p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 217
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad Range: ["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private drawBackground(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    .line 296
    iget v1, v0, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    .line 298
    iget-object v3, v0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v15

    const/16 v16, 0x0

    const/4 v14, 0x0

    :goto_0
    if-ge v14, v15, :cond_3

    .line 300
    iget-object v3, v0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v3, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v17, v3

    check-cast v17, Lcom/mta/tehreer/layout/ComposedLine;

    .line 301
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getSpans()[Ljava/lang/Object;

    move-result-object v13

    .line 303
    array-length v12, v13

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v12, :cond_2

    aget-object v3, v13, v11

    .line 304
    instance-of v4, v3, Landroid/text/style/LineBackgroundSpan;

    if-eqz v4, :cond_1

    .line 305
    check-cast v3, Landroid/text/style/LineBackgroundSpan;

    .line 307
    iget-object v4, v0, Lcom/mta/tehreer/layout/ComposedFrame;->source:Ljava/lang/CharSequence;

    move-object v10, v4

    check-cast v10, Landroid/text/Spanned;

    .line 308
    invoke-interface {v10, v3}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v4

    .line 309
    invoke-interface {v10, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v5

    .line 311
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v9

    .line 312
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v8

    if-ge v9, v5, :cond_1

    if-gt v8, v4, :cond_0

    goto :goto_2

    .line 317
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/mta/tehreer/layout/ComposedFrame;->lazyPaint()Landroid/graphics/Paint;

    move-result-object v5

    .line 318
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v4

    add-float/2addr v4, v2

    float-to-int v7, v4

    .line 319
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginY()F

    move-result v4

    add-float/2addr v4, v2

    float-to-int v6, v4

    .line 320
    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v4

    invoke-virtual/range {v17 .. v17}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v18

    add-float v4, v4, v18

    add-float/2addr v4, v2

    float-to-int v4, v4

    const/16 v18, 0x0

    move/from16 v19, v4

    move-object/from16 v4, p1

    move/from16 v20, v6

    move/from16 v6, v18

    move/from16 v18, v7

    move v7, v1

    move/from16 v21, v8

    move/from16 v8, v18

    move/from16 v18, v9

    move/from16 v9, v20

    move-object/from16 v20, v10

    move/from16 v10, v19

    move/from16 v19, v11

    move-object/from16 v11, v20

    move/from16 v20, v12

    move/from16 v12, v18

    move-object/from16 v18, v13

    move/from16 v13, v21

    move/from16 v21, v14

    .line 322
    invoke-interface/range {v3 .. v14}, Landroid/text/style/LineBackgroundSpan;->drawBackground(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;III)V

    goto :goto_3

    :cond_1
    :goto_2
    move/from16 v19, v11

    move/from16 v20, v12

    move-object/from16 v18, v13

    move/from16 v21, v14

    :goto_3
    add-int/lit8 v11, v19, 0x1

    move-object/from16 v13, v18

    move/from16 v12, v20

    move/from16 v14, v21

    goto :goto_1

    :cond_2
    move/from16 v21, v14

    add-int/lit8 v14, v21, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method private lazyPaint()Landroid/graphics/Paint;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->paint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 72
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->paint:Landroid/graphics/Paint;

    .line 75
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->paint:Landroid/graphics/Paint;

    return-object v0
.end method


# virtual methods
.method public draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;FF)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v14, p2

    .line 339
    invoke-virtual/range {p2 .. p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 341
    invoke-direct {v0, v14}, Lcom/mta/tehreer/layout/ComposedFrame;->drawBackground(Landroid/graphics/Canvas;)V

    .line 343
    iget-object v1, v0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v15

    const/16 v16, 0x0

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v15, :cond_6

    .line 345
    iget-object v1, v0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/mta/tehreer/layout/ComposedLine;

    .line 346
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getSpans()[Ljava/lang/Object;

    move-result-object v11

    .line 349
    iget v1, v0, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v1, v1, v17

    float-to-int v1, v1

    .line 352
    array-length v10, v11

    move/from16 v18, v1

    const/4 v9, 0x0

    const/16 v19, 0x0

    :goto_1
    if-ge v9, v10, :cond_5

    aget-object v1, v11, v9

    .line 353
    instance-of v2, v1, Landroid/text/style/LeadingMarginSpan;

    if-eqz v2, :cond_4

    .line 354
    move-object v8, v1

    check-cast v8, Landroid/text/style/LeadingMarginSpan;

    .line 356
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getParagraphLevel()B

    move-result v1

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_0

    const/16 v20, 0x1

    goto :goto_2

    :cond_0
    const/16 v20, 0x0

    .line 359
    :goto_2
    invoke-direct/range {p0 .. p0}, Lcom/mta/tehreer/layout/ComposedFrame;->lazyPaint()Landroid/graphics/Paint;

    move-result-object v3

    if-eqz v20, :cond_1

    move/from16 v4, v19

    goto :goto_3

    :cond_1
    move/from16 v4, v18

    :goto_3
    if-eqz v20, :cond_2

    const/4 v5, 0x1

    goto :goto_4

    :cond_2
    const/4 v1, -0x1

    const/4 v5, -0x1

    .line 362
    :goto_4
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v1

    add-float v1, v1, v17

    float-to-int v6, v1

    .line 363
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginY()F

    move-result v1

    add-float v1, v1, v17

    float-to-int v7, v1

    .line 364
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v1

    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v2

    add-float/2addr v1, v2

    add-float v1, v1, v17

    float-to-int v2, v1

    .line 365
    iget-object v1, v0, Lcom/mta/tehreer/layout/ComposedFrame;->source:Ljava/lang/CharSequence;

    move-object/from16 v21, v1

    check-cast v21, Landroid/text/Spanned;

    .line 366
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v22

    .line 367
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v23

    .line 368
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->isFirst()Z

    move-result v1

    const/16 v24, 0x0

    move/from16 v25, v1

    move-object v1, v8

    move/from16 v26, v2

    move-object/from16 v2, p2

    move-object/from16 v27, v8

    move/from16 v8, v26

    move/from16 v26, v9

    move-object/from16 v9, v21

    move/from16 v21, v10

    move/from16 v10, v22

    move-object/from16 v22, v11

    move/from16 v11, v23

    move-object/from16 v23, v12

    move/from16 v12, v25

    move/from16 v28, v13

    move-object/from16 v13, v24

    .line 370
    invoke-interface/range {v1 .. v13}, Landroid/text/style/LeadingMarginSpan;->drawLeadingMargin(Landroid/graphics/Canvas;Landroid/graphics/Paint;IIIIILjava/lang/CharSequence;IIZLandroid/text/Layout;)V

    if-eqz v20, :cond_3

    move/from16 v2, v25

    move-object/from16 v1, v27

    .line 375
    invoke-interface {v1, v2}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v1

    add-int v19, v19, v1

    goto :goto_5

    :cond_3
    move/from16 v2, v25

    move-object/from16 v1, v27

    .line 377
    invoke-interface {v1, v2}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v1

    sub-int v18, v18, v1

    goto :goto_5

    :cond_4
    move/from16 v26, v9

    move/from16 v21, v10

    move-object/from16 v22, v11

    move-object/from16 v23, v12

    move/from16 v28, v13

    :goto_5
    add-int/lit8 v9, v26, 0x1

    move/from16 v10, v21

    move-object/from16 v11, v22

    move-object/from16 v12, v23

    move/from16 v13, v28

    goto/16 :goto_1

    :cond_5
    move-object/from16 v23, v12

    move/from16 v28, v13

    .line 382
    invoke-virtual/range {v23 .. v23}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginX()F

    move-result v1

    invoke-virtual/range {v23 .. v23}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginY()F

    move-result v2

    move-object/from16 v3, p1

    move-object/from16 v4, v23

    invoke-virtual {v4, v3, v14, v1, v2}, Lcom/mta/tehreer/layout/ComposedLine;->draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;FF)V

    add-int/lit8 v13, v28, 0x1

    goto/16 :goto_0

    :cond_6
    move/from16 v1, p3

    neg-float v1, v1

    move/from16 v2, p4

    neg-float v2, v2

    .line 385
    invoke-virtual {v14, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    return-void
.end method

.method public generateSelectionPath(II)Landroid/graphics/Path;
    .locals 20

    move-object/from16 v7, p0

    .line 232
    invoke-direct/range {p0 .. p2}, Lcom/mta/tehreer/layout/ComposedFrame;->checkSubRange(II)V

    .line 234
    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    .line 236
    invoke-virtual/range {p0 .. p1}, Lcom/mta/tehreer/layout/ComposedFrame;->getLineIndexForChar(I)I

    move-result v9

    move/from16 v10, p2

    .line 237
    invoke-virtual {v7, v10}, Lcom/mta/tehreer/layout/ComposedFrame;->getLineIndexForChar(I)I

    move-result v11

    .line 239
    iget-object v0, v7, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/mta/tehreer/layout/ComposedLine;

    .line 240
    iget-object v0, v7, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/mta/tehreer/layout/ComposedLine;

    .line 242
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v14

    .line 243
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getBottom()F

    move-result v15

    if-ne v12, v13, :cond_0

    move-object/from16 v0, p0

    move-object v1, v12

    move/from16 v2, p1

    move/from16 v3, p2

    move v4, v14

    move v5, v15

    move-object v6, v8

    .line 246
    invoke-direct/range {v0 .. v6}, Lcom/mta/tehreer/layout/ComposedFrame;->addSelectionParts(Lcom/mta/tehreer/layout/ComposedLine;IIFFLandroid/graphics/Path;)V

    goto/16 :goto_3

    :cond_0
    const/16 v16, 0x0

    .line 249
    iget v6, v7, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    .line 251
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getBottom()F

    move-result v17

    .line 252
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v18

    .line 255
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v3

    move-object/from16 v0, p0

    move-object v1, v12

    move/from16 v2, p1

    move v4, v14

    move/from16 v5, v17

    move/from16 v19, v6

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/mta/tehreer/layout/ComposedFrame;->addSelectionParts(Lcom/mta/tehreer/layout/ComposedLine;IIFFLandroid/graphics/Path;)V

    .line 259
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getParagraphLevel()B

    move-result v0

    const/4 v6, 0x1

    and-int/2addr v0, v6

    if-ne v0, v6, :cond_1

    .line 261
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getLeft()F

    move-result v3

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    move-object v0, v8

    move v2, v14

    move/from16 v4, v17

    .line 260
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_0

    .line 263
    :cond_1
    invoke-virtual {v12}, Lcom/mta/tehreer/layout/ComposedLine;->getRight()F

    move-result v1

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v0, v8

    move v2, v14

    move/from16 v3, v19

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    :goto_0
    add-int/2addr v9, v6

    :goto_1
    if-ge v9, v11, :cond_2

    .line 269
    iget-object v0, v7, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/layout/ComposedLine;

    .line 270
    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v2

    .line 271
    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedLine;->getBottom()F

    move-result v4

    .line 273
    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v1, 0x0

    move-object v0, v8

    move/from16 v3, v19

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 278
    :cond_2
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getParagraphLevel()B

    move-result v0

    and-int/2addr v0, v6

    if-ne v0, v6, :cond_3

    .line 279
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getRight()F

    move-result v1

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v0, v8

    move/from16 v2, v18

    move/from16 v3, v19

    move v4, v15

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    goto :goto_2

    .line 283
    :cond_3
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getLeft()F

    move-result v3

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move-object v0, v8

    move/from16 v1, v16

    move/from16 v2, v18

    move v4, v15

    .line 282
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    .line 287
    :goto_2
    invoke-virtual {v13}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v2

    move-object/from16 v0, p0

    move-object v1, v13

    move/from16 v3, p2

    move/from16 v4, v18

    move v5, v15

    move-object v6, v8

    invoke-direct/range {v0 .. v6}, Lcom/mta/tehreer/layout/ComposedFrame;->addSelectionParts(Lcom/mta/tehreer/layout/ComposedLine;IIFFLandroid/graphics/Path;)V

    :goto_3
    return-object v8
.end method

.method public getCharEnd()I
    .locals 1

    .line 93
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    return v0
.end method

.method public getCharStart()I
    .locals 1

    .line 84
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    return v0
.end method

.method public getHeight()F
    .locals 1

    .line 129
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mHeight:F

    return v0
.end method

.method public getLineIndexForChar(I)I
    .locals 5

    .line 151
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    if-lt p1, v0, :cond_3

    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    if-gt p1, v0, :cond_3

    const/4 v0, 0x0

    .line 157
    iget-object v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-gt v0, v1, :cond_2

    add-int v2, v0, v1

    ushr-int/lit8 v2, v2, 0x1

    .line 161
    iget-object v3, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/layout/ComposedLine;

    .line 163
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v4

    if-lt p1, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    move v0, v2

    goto :goto_0

    .line 165
    :cond_0
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v1

    if-ge p1, v1, :cond_1

    add-int/lit8 v2, v2, -0x1

    move v1, v2

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    return v1

    .line 152
    :cond_3
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Char Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", Frame Range: ["

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public getLineIndexForPosition(FF)I
    .locals 3

    .line 183
    iget-object p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_1

    .line 186
    iget-object v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 187
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v2

    .line 188
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v1

    add-float/2addr v1, v2

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_0

    cmpg-float v1, p2, v1

    if-gtz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public getLines()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/ComposedLine;",
            ">;"
        }
    .end annotation

    .line 138
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    return-object v0
.end method

.method public getOriginX()F
    .locals 1

    .line 102
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginX:F

    return v0
.end method

.method public getOriginY()F
    .locals 1

    .line 111
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginY:F

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 120
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    return v0
.end method

.method setContainerRect(FFFF)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginX:F

    .line 65
    iput p2, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginY:F

    .line 66
    iput p3, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    .line 67
    iput p4, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mHeight:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 390
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ComposedFrame{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->frameEnd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", originX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginX:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", originY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mOriginY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mWidth:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->mHeight:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", lines="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/ComposedFrame;->lineList:Ljava/util/List;

    .line 396
    invoke-static {v1}, Lcom/mta/tehreer/internal/Description;->forIterable(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
