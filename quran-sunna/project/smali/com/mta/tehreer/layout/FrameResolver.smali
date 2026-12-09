.class public Lcom/mta/tehreer/layout/FrameResolver;
.super Ljava/lang/Object;
.source "FrameResolver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;
    }
.end annotation


# instance fields
.field private mBreaks:[B

.field private mExtraLineSpacing:F

.field private mFitsHorizontally:Z

.field private mFitsVertically:Z

.field private mFrameBounds:Landroid/graphics/RectF;

.field private mLineHeightMultiplier:F

.field private mLineResolver:Lcom/mta/tehreer/layout/LineResolver;

.field private mMaxLines:I

.field private mParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

.field private mRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

.field private mSpanned:Landroid/text/Spanned;

.field private mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

.field private mTruncationMode:Lcom/mta/tehreer/layout/BreakMode;

.field private mTruncationPlace:Lcom/mta/tehreer/layout/TruncationPlace;

.field private mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

.field private mVerticalAlignment:Lcom/mta/tehreer/layout/VerticalAlignment;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/LineResolver;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineResolver:Lcom/mta/tehreer/layout/LineResolver;

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x7f800000    # Float.POSITIVE_INFINITY

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    const/4 v0, 0x0

    .line 55
    iput-boolean v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsHorizontally:Z

    .line 56
    iput-boolean v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsVertically:Z

    .line 57
    sget-object v1, Lcom/mta/tehreer/layout/TextAlignment;->INTRINSIC:Lcom/mta/tehreer/layout/TextAlignment;

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

    .line 58
    sget-object v1, Lcom/mta/tehreer/layout/VerticalAlignment;->TOP:Lcom/mta/tehreer/layout/VerticalAlignment;

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mVerticalAlignment:Lcom/mta/tehreer/layout/VerticalAlignment;

    .line 59
    sget-object v1, Lcom/mta/tehreer/layout/BreakMode;->LINE:Lcom/mta/tehreer/layout/BreakMode;

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationMode:Lcom/mta/tehreer/layout/BreakMode;

    const/4 v1, 0x0

    .line 60
    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationPlace:Lcom/mta/tehreer/layout/TruncationPlace;

    .line 61
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mMaxLines:I

    .line 62
    iput v2, p0, Lcom/mta/tehreer/layout/FrameResolver;->mExtraLineSpacing:F

    .line 63
    iput v2, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineHeightMultiplier:F

    return-void
.end method

.method static synthetic access$000(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/graphics/RectF;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mta/tehreer/layout/FrameResolver;)I
    .locals 0

    .line 46
    iget p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mMaxLines:I

    return p0
.end method

.method static synthetic access$1000(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/BreakMode;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationMode:Lcom/mta/tehreer/layout/BreakMode;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/Typesetter;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/mta/tehreer/layout/FrameResolver;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsVertically:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/mta/tehreer/layout/FrameResolver;)F
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/mta/tehreer/layout/FrameResolver;->getVerticalMultiplier()F

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/mta/tehreer/layout/FrameResolver;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsHorizontally:Z

    return p0
.end method

.method static synthetic access$200(Lcom/mta/tehreer/layout/FrameResolver;Landroid/text/Layout$Alignment;B)F
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/FrameResolver;->getFlushFactor(Landroid/text/Layout$Alignment;B)F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/internal/layout/RunCollection;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    return-object p0
.end method

.method static synthetic access$500(Lcom/mta/tehreer/layout/FrameResolver;)[B
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mBreaks:[B

    return-object p0
.end method

.method static synthetic access$600(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/LineResolver;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineResolver:Lcom/mta/tehreer/layout/LineResolver;

    return-object p0
.end method

.method static synthetic access$700(Lcom/mta/tehreer/layout/FrameResolver;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineHeightMultiplier:F

    return p0
.end method

.method static synthetic access$800(Lcom/mta/tehreer/layout/FrameResolver;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mExtraLineSpacing:F

    return p0
.end method

.method static synthetic access$900(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/TruncationPlace;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationPlace:Lcom/mta/tehreer/layout/TruncationPlace;

    return-object p0
.end method

.method private checkSubRange(II)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 364
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char Start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 365
    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    invoke-interface {v2}, Landroid/text/Spanned;->length()I

    move-result v2

    if-gt p2, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char End: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", Text Length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    invoke-interface {v4}, Landroid/text/Spanned;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-le p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 366
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad Range: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method private getFlushFactor(Landroid/text/Layout$Alignment;B)F
    .locals 7

    const/4 v0, 0x1

    and-int/2addr p2, v0

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-eqz p1, :cond_6

    .line 331
    sget-object v6, Lcom/mta/tehreer/layout/FrameResolver$1;->$SwitchMap$android$text$Layout$Alignment:[I

    invoke-virtual {p1}, Landroid/text/Layout$Alignment;->ordinal()I

    move-result p1

    aget p1, v6, p1

    if-eq p1, v0, :cond_4

    if-eq p1, v3, :cond_3

    if-eq p1, v2, :cond_1

    goto :goto_3

    :cond_1
    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    return v4

    :cond_3
    return v1

    :cond_4
    if-eqz p2, :cond_5

    const/4 v4, 0x0

    :cond_5
    return v4

    .line 341
    :cond_6
    iget-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

    if-eqz p1, :cond_d

    .line 342
    sget-object p1, Lcom/mta/tehreer/layout/FrameResolver$1;->$SwitchMap$com$mta$tehreer$layout$TextAlignment:[I

    iget-object v6, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

    invoke-virtual {v6}, Lcom/mta/tehreer/layout/TextAlignment;->ordinal()I

    move-result v6

    aget p1, p1, v6

    if-eq p1, v0, :cond_d

    if-eq p1, v3, :cond_c

    if-eq p1, v2, :cond_b

    const/4 v0, 0x4

    if-eq p1, v0, :cond_9

    const/4 v0, 0x5

    if-eq p1, v0, :cond_7

    goto :goto_3

    :cond_7
    if-eqz p2, :cond_8

    goto :goto_2

    :cond_8
    const/4 v4, 0x0

    :goto_2
    return v4

    :cond_9
    if-eqz p2, :cond_a

    const/4 v4, 0x0

    :cond_a
    return v4

    :cond_b
    return v1

    :cond_c
    return v4

    :cond_d
    :goto_3
    return v5
.end method

.method private getVerticalMultiplier()F
    .locals 2

    .line 315
    sget-object v0, Lcom/mta/tehreer/layout/FrameResolver$1;->$SwitchMap$com$mta$tehreer$layout$VerticalAlignment:[I

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mVerticalAlignment:Lcom/mta/tehreer/layout/VerticalAlignment;

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/VerticalAlignment;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    return v0

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method


# virtual methods
.method public createFrame(II)Lcom/mta/tehreer/layout/ComposedFrame;
    .locals 5

    .line 385
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/FrameResolver;->checkSubRange(II)V

    .line 387
    new-instance v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;-><init>(Lcom/mta/tehreer/layout/FrameResolver;)V

    .line 388
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->binarySearch(I)I

    move-result v1

    move v2, p1

    .line 395
    :goto_0
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver;->mParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    invoke-virtual {v3, v1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/unicode/BidiParagraph;

    .line 396
    invoke-virtual {v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v4

    invoke-static {p2, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 399
    iput v2, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charStart:I

    .line 400
    iput v4, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charEnd:I

    .line 401
    invoke-virtual {v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->getBaseLevel()B

    move-result v2

    iput-byte v2, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->baseLevel:B

    .line 402
    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->addParagraphLines()V

    .line 404
    iget-boolean v2, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->filled:Z

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    if-lt v4, p2, :cond_1

    .line 412
    :goto_1
    invoke-virtual {v0, p2}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->handleTruncation(I)V

    .line 413
    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->resolveAlignments()V

    .line 415
    new-instance p2, Lcom/mta/tehreer/layout/ComposedFrame;

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameEnd()I

    move-result v2

    iget-object v3, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-direct {p2, v1, p1, v2, v3}, Lcom/mta/tehreer/layout/ComposedFrame;-><init>(Ljava/lang/CharSequence;IILjava/util/List;)V

    .line 416
    iget-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    iget v0, v0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutHeight:F

    invoke-virtual {p2, p1, v1, v2, v0}, Lcom/mta/tehreer/layout/ComposedFrame;->setContainerRect(FFFF)V

    return-object p2

    :cond_1
    move v2, v4

    goto :goto_0
.end method

.method public getExtraLineSpacing()F
    .locals 1

    .line 269
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mExtraLineSpacing:F

    return v0
.end method

.method public getFitsHorizontally()Z
    .locals 1

    .line 124
    iget-boolean v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsHorizontally:Z

    return v0
.end method

.method public getFitsVertically()Z
    .locals 1

    .line 145
    iget-boolean v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsVertically:Z

    return v0
.end method

.method public getFrameBounds()Landroid/graphics/RectF;
    .locals 2

    .line 103
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public getLineHeightMultiplier()F
    .locals 1

    .line 296
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineHeightMultiplier:F

    return v0
.end method

.method public getMaxLines()I
    .locals 1

    .line 248
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mMaxLines:I

    return v0
.end method

.method public getTextAlignment()Lcom/mta/tehreer/layout/TextAlignment;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

    return-object v0
.end method

.method public getTruncationMode()Lcom/mta/tehreer/layout/BreakMode;
    .locals 1

    .line 208
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationMode:Lcom/mta/tehreer/layout/BreakMode;

    return-object v0
.end method

.method public getTruncationPlace()Lcom/mta/tehreer/layout/TruncationPlace;
    .locals 1

    .line 228
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationPlace:Lcom/mta/tehreer/layout/TruncationPlace;

    return-object v0
.end method

.method public getTypesetter()Lcom/mta/tehreer/layout/Typesetter;
    .locals 1

    .line 77
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    return-object v0
.end method

.method public getVerticalAlignment()Lcom/mta/tehreer/layout/VerticalAlignment;
    .locals 1

    .line 187
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mVerticalAlignment:Lcom/mta/tehreer/layout/VerticalAlignment;

    return-object v0
.end method

.method public setExtraLineSpacing(F)V
    .locals 0

    .line 284
    iput p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mExtraLineSpacing:F

    return-void
.end method

.method public setFitsHorizontally(Z)V
    .locals 0

    .line 135
    iput-boolean p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsHorizontally:Z

    return-void
.end method

.method public setFitsVertically(Z)V
    .locals 0

    .line 156
    iput-boolean p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFitsVertically:Z

    return-void
.end method

.method public setFrameBounds(Landroid/graphics/RectF;)V
    .locals 1

    .line 113
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 114
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mFrameBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public setLineHeightMultiplier(F)V
    .locals 0

    .line 311
    iput p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineHeightMultiplier:F

    return-void
.end method

.method public setMaxLines(I)V
    .locals 0

    .line 257
    iput p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mMaxLines:I

    return-void
.end method

.method public setTextAlignment(Lcom/mta/tehreer/layout/TextAlignment;)V
    .locals 0

    .line 176
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 177
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTextAlignment:Lcom/mta/tehreer/layout/TextAlignment;

    return-void
.end method

.method public setTruncationMode(Lcom/mta/tehreer/layout/BreakMode;)V
    .locals 0

    .line 218
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 219
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationMode:Lcom/mta/tehreer/layout/BreakMode;

    return-void
.end method

.method public setTruncationPlace(Lcom/mta/tehreer/layout/TruncationPlace;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTruncationPlace:Lcom/mta/tehreer/layout/TruncationPlace;

    return-void
.end method

.method public setTypesetter(Lcom/mta/tehreer/layout/Typesetter;)V
    .locals 3

    const-string v0, "typesetter"

    .line 86
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mTypesetter:Lcom/mta/tehreer/layout/Typesetter;

    .line 89
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/Typesetter;->getSpanned()Landroid/text/Spanned;

    move-result-object v0

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    .line 90
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/Typesetter;->getParagraphs()Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    move-result-object v0

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 91
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/Typesetter;->getRuns()Lcom/mta/tehreer/internal/layout/RunCollection;

    move-result-object v0

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    .line 92
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/Typesetter;->getBreaks()[B

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mBreaks:[B

    .line 93
    iget-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mLineResolver:Lcom/mta/tehreer/layout/LineResolver;

    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver;->mSpanned:Landroid/text/Spanned;

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver;->mRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {p1, v0, v1, v2}, Lcom/mta/tehreer/layout/LineResolver;->reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V

    return-void
.end method

.method public setVerticalAlignment(Lcom/mta/tehreer/layout/VerticalAlignment;)V
    .locals 0

    .line 197
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 198
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver;->mVerticalAlignment:Lcom/mta/tehreer/layout/VerticalAlignment;

    return-void
.end method
