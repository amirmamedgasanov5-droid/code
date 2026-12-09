.class public Lcom/mta/tehreer/layout/ComposedLine;
.super Ljava/lang/Object;
.source "ComposedLine.java"


# instance fields
.field private final extent:F

.field private final lineEnd:I

.field private final lineStart:I

.field private mAscent:F

.field private mDescent:F

.field private mFirst:Z

.field private mFlushFactor:F

.field private mIntrinsicMargin:F

.field private mLeading:F

.field private mOriginX:F

.field private mOriginY:F

.field private mSpans:[Ljava/lang/Object;

.field private final paragraphLevel:B

.field private final runList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;"
        }
    .end annotation
.end field

.field private final trailingWhitespaceExtent:F


# direct methods
.method constructor <init>(IIBFFFFFLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIBFFFFF",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;)V"
        }
    .end annotation

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    .line 59
    iput p2, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

    .line 60
    iput-byte p3, p0, Lcom/mta/tehreer/layout/ComposedLine;->paragraphLevel:B

    .line 61
    iput p7, p0, Lcom/mta/tehreer/layout/ComposedLine;->extent:F

    .line 62
    iput p8, p0, Lcom/mta/tehreer/layout/ComposedLine;->trailingWhitespaceExtent:F

    .line 63
    iput-object p9, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    .line 65
    iput p4, p0, Lcom/mta/tehreer/layout/ComposedLine;->mAscent:F

    .line 66
    iput p5, p0, Lcom/mta/tehreer/layout/ComposedLine;->mDescent:F

    .line 67
    iput p6, p0, Lcom/mta/tehreer/layout/ComposedLine;->mLeading:F

    return-void
.end method

.method private checkCharIndex(I)V
    .locals 3

    .line 249
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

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

    const-string p1, ", Line Range: ["

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private checkSubRange(II)V
    .locals 8

    .line 282
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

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

    const-string v4, ", Line Range: ["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v6, 0x29

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 283
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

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

    iget v4, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-lt p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 284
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


# virtual methods
.method public computeCharDistance(I)F
    .locals 5

    .line 263
    invoke-direct {p0, p1}, Lcom/mta/tehreer/layout/ComposedLine;->checkCharIndex(I)V

    .line 267
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 269
    iget-object v3, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/layout/GlyphRun;

    .line 270
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/GlyphRun;->getCharStart()I

    move-result v4

    if-lt p1, v4, :cond_0

    invoke-virtual {v3}, Lcom/mta/tehreer/layout/GlyphRun;->getCharEnd()I

    move-result v4

    if-ge p1, v4, :cond_0

    .line 271
    invoke-virtual {v3, p1}, Lcom/mta/tehreer/layout/GlyphRun;->computeCharDistance(I)F

    move-result p1

    add-float/2addr v1, p1

    goto :goto_1

    .line 275
    :cond_0
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/GlyphRun;->getWidth()F

    move-result v3

    add-float/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method

.method public computeNearestCharIndex(F)I
    .locals 3

    .line 349
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ltz v0, :cond_1

    .line 350
    iget-object v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/GlyphRun;

    .line 351
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/GlyphRun;->getOriginX()F

    move-result v2

    cmpg-float v2, v2, p1

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 356
    :cond_1
    :goto_1
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/GlyphRun;->getOriginX()F

    move-result v0

    sub-float/2addr p1, v0

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/layout/GlyphRun;->computeNearestCharIndex(F)I

    move-result p1

    return p1
.end method

.method public computeVisualEdges(II)[F
    .locals 8

    .line 303
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/ComposedLine;->checkSubRange(II)V

    .line 305
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v1, v0, 0x2

    .line 307
    new-array v1, v1, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    .line 311
    iget-object v4, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mta/tehreer/layout/GlyphRun;

    .line 312
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getCharStart()I

    move-result v5

    .line 313
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getCharEnd()I

    move-result v6

    if-ge v5, p2, :cond_0

    if-le v6, p1, :cond_0

    .line 316
    invoke-static {p1, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 317
    invoke-static {p2, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 319
    invoke-virtual {v4, v5}, Lcom/mta/tehreer/layout/GlyphRun;->computeCharDistance(I)F

    move-result v5

    .line 320
    invoke-virtual {v4, v6}, Lcom/mta/tehreer/layout/GlyphRun;->computeCharDistance(I)F

    move-result v6

    .line 322
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/GlyphRun;->getOriginX()F

    move-result v4

    .line 323
    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v7

    add-float/2addr v7, v4

    .line 324
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    add-float/2addr v5, v4

    add-int/lit8 v4, v3, 0x1

    .line 326
    aput v7, v1, v3

    add-int/lit8 v3, v4, 0x1

    .line 327
    aput v5, v1, v4

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 331
    :cond_1
    array-length p1, v1

    if-ge v3, p1, :cond_2

    .line 332
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([FI)[F

    move-result-object v1

    :cond_2
    return-object v1
.end method

.method public draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;FF)V
    .locals 4

    .line 387
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/GlyphRun;

    .line 388
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/GlyphRun;->getOriginX()F

    move-result v2

    add-float/2addr v2, p3

    .line 389
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/GlyphRun;->getOriginY()F

    move-result v3

    add-float/2addr v3, p4

    .line 391
    invoke-virtual {p2, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 392
    invoke-virtual {v1, p1, p2}, Lcom/mta/tehreer/layout/GlyphRun;->draw(Lcom/mta/tehreer/graphics/Renderer;Landroid/graphics/Canvas;)V

    neg-float v1, v2

    neg-float v2, v3

    .line 393
    invoke-virtual {p2, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getAscent()F
    .locals 1

    .line 161
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mAscent:F

    return v0
.end method

.method getBottom()F
    .locals 2

    .line 217
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginY:F

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mDescent:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mLeading:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getCharEnd()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineEnd:I

    return v0
.end method

.method public getCharStart()I
    .locals 1

    .line 76
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->lineStart:I

    return v0
.end method

.method public getDescent()F
    .locals 1

    .line 174
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mDescent:F

    return v0
.end method

.method public getFlushFactor()F
    .locals 1

    .line 113
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mFlushFactor:F

    return v0
.end method

.method public getFlushPenOffset(FF)F
    .locals 2

    .line 370
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->extent:F

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->trailingWhitespaceExtent:F

    sub-float/2addr v0, v1

    sub-float/2addr p2, v0

    mul-float p2, p2, p1

    .line 371
    iget-byte p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->paragraphLevel:B

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    sub-float/2addr p2, v1

    :cond_0
    return p2
.end method

.method public getHeight()F
    .locals 2

    .line 209
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mAscent:F

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mDescent:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mLeading:F

    add-float/2addr v0, v1

    return v0
.end method

.method getIntrinsicMargin()F
    .locals 1

    .line 105
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mIntrinsicMargin:F

    return v0
.end method

.method public getLeading()F
    .locals 1

    .line 187
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mLeading:F

    return v0
.end method

.method getLeft()F
    .locals 1

    .line 221
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginX:F

    return v0
.end method

.method public getOriginX()F
    .locals 1

    .line 135
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginX:F

    return v0
.end method

.method public getOriginY()F
    .locals 1

    .line 148
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginY:F

    return v0
.end method

.method public getParagraphLevel()B
    .locals 1

    .line 126
    iget-byte v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->paragraphLevel:B

    return v0
.end method

.method getRight()F
    .locals 2

    .line 225
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginX:F

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->extent:F

    add-float/2addr v0, v1

    return v0
.end method

.method public getRuns()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/GlyphRun;",
            ">;"
        }
    .end annotation

    .line 245
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    return-object v0
.end method

.method getSpans()[Ljava/lang/Object;
    .locals 1

    .line 89
    iget-object v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mSpans:[Ljava/lang/Object;

    return-object v0
.end method

.method getTop()F
    .locals 2

    .line 213
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginY:F

    iget v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mAscent:F

    sub-float/2addr v0, v1

    return v0
.end method

.method public getTrailingWhitespaceExtent()F
    .locals 1

    .line 236
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->trailingWhitespaceExtent:F

    return v0
.end method

.method public getWidth()F
    .locals 1

    .line 200
    iget v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->extent:F

    return v0
.end method

.method isFirst()Z
    .locals 1

    .line 97
    iget-boolean v0, p0, Lcom/mta/tehreer/layout/ComposedLine;->mFirst:Z

    return v0
.end method

.method setAscent(F)V
    .locals 0

    .line 165
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mAscent:F

    return-void
.end method

.method setDescent(F)V
    .locals 0

    .line 178
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mDescent:F

    return-void
.end method

.method setFirst(Z)V
    .locals 0

    .line 101
    iput-boolean p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mFirst:Z

    return-void
.end method

.method public setFlushFactor(F)V
    .locals 0

    .line 117
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mFlushFactor:F

    return-void
.end method

.method setIntrinsicMargin(F)V
    .locals 0

    .line 109
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mIntrinsicMargin:F

    return-void
.end method

.method setLeading(F)V
    .locals 0

    .line 191
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mLeading:F

    return-void
.end method

.method setOriginX(F)V
    .locals 0

    .line 139
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginX:F

    return-void
.end method

.method setOriginY(F)V
    .locals 0

    .line 152
    iput p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mOriginY:F

    return-void
.end method

.method setSpans([Ljava/lang/Object;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/mta/tehreer/layout/ComposedLine;->mSpans:[Ljava/lang/Object;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 399
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ComposedLine{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 400
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", originX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 401
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginX()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", originY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginY()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", ascent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 403
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getAscent()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", descent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getDescent()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", leading="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 405
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getLeading()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 406
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", trailingWhitespaceExtent="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 408
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/ComposedLine;->getTrailingWhitespaceExtent()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", runs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/layout/ComposedLine;->runList:Ljava/util/List;

    .line 409
    invoke-static {v1}, Lcom/mta/tehreer/internal/Description;->forIterable(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
