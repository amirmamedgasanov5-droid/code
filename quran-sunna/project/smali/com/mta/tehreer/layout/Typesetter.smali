.class public Lcom/mta/tehreer/layout/Typesetter;
.super Ljava/lang/Object;
.source "Typesetter.java"


# instance fields
.field private mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

.field private mBreakRecord:[B

.field private mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

.field private mSpanned:Landroid/text/Spanned;

.field private mText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/text/Spanned;)V
    .locals 1

    const/4 v0, 0x0

    .line 82
    invoke-direct {p0, p1, v0}, Lcom/mta/tehreer/layout/Typesetter;-><init>(Landroid/text/Spanned;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/text/Spanned;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Spanned;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "spanned"

    .line 86
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    invoke-interface {p1}, Landroid/text/Spanned;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Text is empty"

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 89
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/StringUtils;->copyString(Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->init(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/mta/tehreer/graphics/Typeface;F)V
    .locals 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "text"

    .line 63
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typeface"

    .line 64
    invoke-static {p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v2, "Text is empty"

    invoke-static {v0, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 67
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 68
    new-instance v2, Lcom/mta/tehreer/layout/style/TypefaceSpan;

    invoke-direct {v2, p2}, Lcom/mta/tehreer/layout/style/TypefaceSpan;-><init>(Lcom/mta/tehreer/graphics/Typeface;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v3, 0x12

    invoke-virtual {v0, v2, v1, p2, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 69
    new-instance p2, Lcom/mta/tehreer/layout/style/TypeSizeSpan;

    invoke-direct {p2, p3}, Lcom/mta/tehreer/layout/style/TypeSizeSpan;-><init>(F)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {v0, p2, v1, p3, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    const/4 p2, 0x0

    .line 71
    invoke-direct {p0, p1, v0, p2}, Lcom/mta/tehreer/layout/Typesetter;->init(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;)V

    return-void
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

    .line 130
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char Start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 131
    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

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

    iget-object v4, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-le p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 132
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

.method private init(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/text/Spanned;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 93
    iput-object p1, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    .line 94
    iput-object p2, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    .line 95
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    .line 96
    new-instance p1, Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    invoke-direct {p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;-><init>()V

    iput-object p1, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    .line 97
    new-instance p1, Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-direct {p1}, Lcom/mta/tehreer/internal/layout/RunCollection;-><init>()V

    iput-object p1, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    if-nez p3, :cond_0

    .line 100
    sget-object p3, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :cond_0
    move-object v2, p3

    .line 103
    iget-object p1, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object p2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    invoke-static {p1, p2}, Lcom/mta/tehreer/internal/layout/BreakResolver;->fillBreaks(Ljava/lang/String;[B)V

    .line 104
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    iget-object v3, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    iget-object v4, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v5, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/layout/ShapeResolver;->fillRuns(Ljava/lang/String;Landroid/text/Spanned;Ljava/util/List;[BLjava/util/List;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public createFrame(IILandroid/graphics/RectF;Lcom/mta/tehreer/layout/TextAlignment;)Lcom/mta/tehreer/layout/ComposedFrame;
    .locals 2

    const-string v0, "frameRect"

    .line 336
    invoke-static {p3, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "textAlignment"

    .line 337
    invoke-static {p4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 339
    invoke-virtual {p3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Frame rect is empty"

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 341
    new-instance v0, Lcom/mta/tehreer/layout/FrameResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/FrameResolver;-><init>()V

    .line 342
    invoke-virtual {v0, p0}, Lcom/mta/tehreer/layout/FrameResolver;->setTypesetter(Lcom/mta/tehreer/layout/Typesetter;)V

    .line 343
    invoke-virtual {v0, p3}, Lcom/mta/tehreer/layout/FrameResolver;->setFrameBounds(Landroid/graphics/RectF;)V

    .line 344
    invoke-virtual {v0, p4}, Lcom/mta/tehreer/layout/FrameResolver;->setTextAlignment(Lcom/mta/tehreer/layout/TextAlignment;)V

    .line 346
    invoke-virtual {v0, p1, p2}, Lcom/mta/tehreer/layout/FrameResolver;->createFrame(II)Lcom/mta/tehreer/layout/ComposedFrame;

    move-result-object p1

    return-object p1
.end method

.method public createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 4

    .line 213
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 215
    new-instance v0, Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {v0}, Lcom/mta/tehreer/layout/LineResolver;-><init>()V

    .line 216
    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v3, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v0, v1, v2, v3}, Lcom/mta/tehreer/layout/LineResolver;->reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V

    .line 218
    invoke-virtual {v0, p1, p2}, Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method public createTruncatedLine(IIFLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 9

    const-string v0, "breakMode"

    .line 242
    invoke-static {p4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "truncationPlace"

    .line 243
    invoke-static {p5, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 246
    new-instance v1, Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {v1}, Lcom/mta/tehreer/layout/LineResolver;-><init>()V

    .line 247
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v3, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v1, v0, v2, v3}, Lcom/mta/tehreer/layout/LineResolver;->reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V

    .line 249
    iget-object v5, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    const/4 v2, 0x0

    .line 250
    invoke-static {v0, p1, p2, p5, v2}, Lcom/mta/tehreer/internal/layout/TokenResolver;->createToken(Lcom/mta/tehreer/internal/layout/RunCollection;IILcom/mta/tehreer/layout/TruncationPlace;Ljava/lang/String;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object v8

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    .line 249
    invoke-virtual/range {v1 .. v8}, Lcom/mta/tehreer/layout/LineResolver;->createCompactLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method public createTruncatedLine(IIFLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 9

    const-string v0, "breakMode"

    .line 310
    invoke-static {p4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "truncationPlace"

    .line 311
    invoke-static {p5, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "truncationToken"

    .line 312
    invoke-static {p6, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 313
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 315
    new-instance v1, Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {v1}, Lcom/mta/tehreer/layout/LineResolver;-><init>()V

    .line 316
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v3, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v1, v0, v2, v3}, Lcom/mta/tehreer/layout/LineResolver;->reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V

    .line 318
    iget-object v5, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/mta/tehreer/layout/LineResolver;->createCompactLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    return-object p1
.end method

.method public createTruncatedLine(IIFLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Ljava/lang/String;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 10

    move-object v0, p0

    move-object v7, p5

    move-object/from16 v1, p6

    const-string v2, "breakMode"

    move-object v6, p4

    .line 275
    invoke-static {p4, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "truncationPlace"

    .line 276
    invoke-static {p5, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "truncationToken"

    .line 277
    invoke-static {v1, v2}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 278
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 279
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const-string v3, "Truncation token is empty"

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 281
    new-instance v2, Lcom/mta/tehreer/layout/LineResolver;

    invoke-direct {v2}, Lcom/mta/tehreer/layout/LineResolver;-><init>()V

    .line 282
    iget-object v3, v0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    iget-object v4, v0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    iget-object v5, v0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    invoke-virtual {v2, v3, v4, v5}, Lcom/mta/tehreer/layout/LineResolver;->reset(Landroid/text/Spanned;Lcom/mta/tehreer/internal/layout/ParagraphCollection;Lcom/mta/tehreer/internal/layout/RunCollection;)V

    .line 284
    iget-object v5, v0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    iget-object v3, v0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    move v4, p1

    move v8, p2

    .line 285
    invoke-static {v3, p1, p2, p5, v1}, Lcom/mta/tehreer/internal/layout/TokenResolver;->createToken(Lcom/mta/tehreer/internal/layout/RunCollection;IILcom/mta/tehreer/layout/TruncationPlace;Ljava/lang/String;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object v9

    move-object v1, v2

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, v9

    .line 284
    invoke-virtual/range {v1 .. v8}, Lcom/mta/tehreer/layout/LineResolver;->createCompactLine(IIF[BLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;Lcom/mta/tehreer/layout/ComposedLine;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object v1

    return-object v1
.end method

.method getBreaks()[B
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    return-object v0
.end method

.method getParagraphs()Lcom/mta/tehreer/internal/layout/ParagraphCollection;
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mBidiParagraphs:Lcom/mta/tehreer/internal/layout/ParagraphCollection;

    return-object v0
.end method

.method getRuns()Lcom/mta/tehreer/internal/layout/RunCollection;
    .locals 1

    .line 122
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    return-object v0
.end method

.method public getSpanned()Landroid/text/Spanned;
    .locals 1

    .line 114
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mSpanned:Landroid/text/Spanned;

    return-object v0
.end method

.method public suggestBackwardBreak(IIFLcom/mta/tehreer/layout/BreakMode;)I
    .locals 6

    const-string v0, "breakMode"

    .line 185
    invoke-static {p4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 186
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 188
    sget-object v0, Lcom/mta/tehreer/layout/Typesetter$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    invoke-virtual {p4}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result p4

    aget p4, v0, p4

    const/4 v0, 0x1

    if-eq p4, v0, :cond_1

    const/4 v0, 0x2

    if-eq p4, v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 194
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p1

    return p1

    .line 190
    :cond_1
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p1

    return p1
.end method

.method public suggestForwardBreak(IIFLcom/mta/tehreer/layout/BreakMode;)I
    .locals 6

    const-string v0, "breakMode"

    .line 152
    invoke-static {p4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 153
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/layout/Typesetter;->checkSubRange(II)V

    .line 155
    sget-object v0, Lcom/mta/tehreer/layout/Typesetter$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    invoke-virtual {p4}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result p4

    aget p4, v0, p4

    const/4 v0, 0x1

    if-eq p4, v0, :cond_1

    const/4 v0, 0x2

    if-eq p4, v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p1

    return p1

    .line 157
    :cond_1
    iget-object v0, p0, Lcom/mta/tehreer/layout/Typesetter;->mText:Ljava/lang/String;

    iget-object v1, p0, Lcom/mta/tehreer/layout/Typesetter;->mIntrinsicRuns:Lcom/mta/tehreer/internal/layout/RunCollection;

    iget-object v2, p0, Lcom/mta/tehreer/layout/Typesetter;->mBreakRecord:[B

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p1

    return p1
.end method
