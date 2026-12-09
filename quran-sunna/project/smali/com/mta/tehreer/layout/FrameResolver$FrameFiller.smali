.class Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;
.super Ljava/lang/Object;
.source "FrameResolver.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/layout/FrameResolver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FrameFiller"
.end annotation


# instance fields
.field baseLevel:B

.field charEnd:I

.field charStart:I

.field filled:Z

.field fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

.field final frameLines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/layout/ComposedLine;",
            ">;"
        }
    .end annotation
.end field

.field lastFlushFactor:F

.field layoutHeight:F

.field layoutWidth:F

.field leadingLineCount:I

.field leadingOffset:F

.field lineExtent:F

.field lineTop:F

.field maxLines:I

.field paragraphSpans:[Landroid/text/style/ParagraphStyle;

.field pickHeightSpans:[Landroid/text/style/LineHeightSpan;

.field pickHeightTops:[I

.field final synthetic this$0:Lcom/mta/tehreer/layout/FrameResolver;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/layout/FrameResolver;)V
    .locals 2

    .line 446
    iput-object p1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 422
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    const/4 v0, 0x1

    .line 435
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    const/4 v0, 0x0

    .line 438
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    .line 439
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingOffset:F

    .line 441
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    const/4 v1, 0x0

    .line 442
    iput-boolean v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->filled:Z

    .line 444
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lastFlushFactor:F

    .line 447
    invoke-static {p1}, Lcom/mta/tehreer/layout/FrameResolver;->access$000(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    .line 448
    invoke-static {p1}, Lcom/mta/tehreer/layout/FrameResolver;->access$000(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutHeight:F

    .line 450
    invoke-static {p1}, Lcom/mta/tehreer/layout/FrameResolver;->access$100(Lcom/mta/tehreer/layout/FrameResolver;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p1}, Lcom/mta/tehreer/layout/FrameResolver;->access$100(Lcom/mta/tehreer/layout/FrameResolver;)I

    move-result p1

    goto :goto_0

    :cond_0
    const p1, 0x7fffffff

    :goto_0
    iput p1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->maxLines:I

    return-void
.end method


# virtual methods
.method addParagraphLines()V
    .locals 14

    .line 498
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    .line 502
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;

    move-result-object v1

    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charStart:I

    iget v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charEnd:I

    const-class v4, Landroid/text/style/ParagraphStyle;

    invoke-interface {v1, v2, v3, v4}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/ParagraphStyle;

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->paragraphSpans:[Landroid/text/style/ParagraphStyle;

    .line 505
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->paragraphSpans:[Landroid/text/style/ParagraphStyle;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v0

    move v5, v4

    const/4 v0, 0x0

    :goto_0
    const/4 v6, 0x1

    if-ge v0, v2, :cond_1

    aget-object v7, v1, v0

    .line 506
    instance-of v8, v7, Landroid/text/style/LeadingMarginSpan;

    if-eqz v8, :cond_0

    .line 507
    check-cast v7, Landroid/text/style/LeadingMarginSpan;

    .line 508
    invoke-interface {v7, v6}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v4, v6

    .line 509
    invoke-interface {v7, v3}, Landroid/text/style/LeadingMarginSpan;->getLeadingMargin(Z)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    .line 511
    instance-of v6, v7, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    if-eqz v6, :cond_0

    .line 512
    check-cast v7, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;

    .line 513
    invoke-interface {v7}, Landroid/text/style/LeadingMarginSpan$LeadingMarginSpan2;->getLeadingMarginLineCount()I

    move-result v6

    .line 514
    iget v7, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    if-le v6, v7, :cond_0

    .line 515
    iput v6, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 522
    :cond_1
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v0}, Lcom/mta/tehreer/layout/FrameResolver;->access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;

    move-result-object v0

    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charStart:I

    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charEnd:I

    const-class v7, Landroid/text/style/LineHeightSpan;

    invoke-interface {v0, v1, v2, v7}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/LineHeightSpan;

    iput-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightSpans:[Landroid/text/style/LineHeightSpan;

    .line 523
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightSpans:[Landroid/text/style/LineHeightSpan;

    array-length v0, v0

    if-lez v0, :cond_2

    .line 524
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    if-nez v1, :cond_2

    .line 525
    new-instance v1, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {v1}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    .line 529
    :cond_2
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightTops:[I

    if-eqz v1, :cond_3

    array-length v1, v1

    if-ge v1, v0, :cond_4

    .line 530
    :cond_3
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightTops:[I

    :cond_4
    :goto_1
    if-ge v3, v0, :cond_6

    .line 535
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;

    move-result-object v1

    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightSpans:[Landroid/text/style/LineHeightSpan;

    aget-object v2, v2, v3

    invoke-interface {v1, v2}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    move-result v1

    .line 536
    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v2, v7

    float-to-int v2, v2

    .line 539
    iget v8, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charStart:I

    if-ge v1, v8, :cond_5

    .line 540
    invoke-virtual {p0, v1}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->binarySearch(I)I

    move-result v1

    .line 541
    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 542
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v1

    add-float/2addr v1, v7

    float-to-int v2, v1

    .line 545
    :cond_5
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightTops:[I

    aput v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 548
    :cond_6
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->computeFlushFactor()F

    move-result v0

    .line 549
    iput v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    .line 550
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->resolveLeadingOffset()V

    .line 553
    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charStart:I

    .line 554
    :goto_2
    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charEnd:I

    if-eq v1, v2, :cond_a

    .line 555
    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;

    move-result-object v7

    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$400(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/internal/layout/RunCollection;

    move-result-object v8

    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$500(Lcom/mta/tehreer/layout/FrameResolver;)[B

    move-result-object v9

    iget v11, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->charEnd:I

    iget v12, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    sget-object v13, Lcom/mta/tehreer/layout/BreakMode;->LINE:Lcom/mta/tehreer/layout/BreakMode;

    move v10, v1

    invoke-static/range {v7 .. v13}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I

    move-result v2

    .line 556
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v3}, Lcom/mta/tehreer/layout/FrameResolver;->access$600(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/LineResolver;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/mta/tehreer/layout/LineResolver;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object v1

    .line 557
    invoke-virtual {p0, v1, v0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->prepareLine(Lcom/mta/tehreer/layout/ComposedLine;F)V

    .line 559
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v3

    .line 562
    iget v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    add-float/2addr v4, v3

    iget v7, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutHeight:F

    cmpl-float v4, v4, v7

    if-lez v4, :cond_7

    iget-object v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_7

    .line 563
    iput-boolean v6, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->filled:Z

    return-void

    .line 567
    :cond_7
    iget-object v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 568
    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lastFlushFactor:F

    .line 571
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->maxLines:I

    if-ne v1, v4, :cond_8

    .line 572
    iput-boolean v6, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->filled:Z

    return-void

    .line 577
    :cond_8
    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    sub-int/2addr v1, v6

    iput v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    if-gtz v1, :cond_9

    .line 578
    iput v5, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    .line 579
    invoke-virtual {p0}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->resolveLeadingOffset()V

    .line 583
    :cond_9
    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    add-float/2addr v1, v3

    iput v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    move v1, v2

    goto :goto_2

    :cond_a
    return-void
.end method

.method binarySearch(I)I
    .locals 5

    .line 459
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-gt v1, v0, :cond_2

    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 463
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/layout/ComposedLine;

    .line 465
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v4

    if-lt p1, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_0

    .line 467
    :cond_0
    invoke-virtual {v3}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v0

    if-ge p1, v0, :cond_1

    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    const/4 p1, -0x1

    return p1
.end method

.method computeFlushFactor()F
    .locals 3

    .line 481
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->paragraphSpans:[Landroid/text/style/ParagraphStyle;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_1

    .line 482
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->paragraphSpans:[Landroid/text/style/ParagraphStyle;

    aget-object v2, v1, v0

    instance-of v2, v2, Landroid/text/style/AlignmentSpan;

    if-eqz v2, :cond_0

    .line 483
    aget-object v0, v1, v0

    check-cast v0, Landroid/text/style/AlignmentSpan;

    invoke-interface {v0}, Landroid/text/style/AlignmentSpan;->getAlignment()Landroid/text/Layout$Alignment;

    move-result-object v0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 488
    :goto_1
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    iget-byte v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->baseLevel:B

    invoke-static {v1, v0, v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$200(Lcom/mta/tehreer/layout/FrameResolver;Landroid/text/Layout$Alignment;B)F

    move-result v0

    return v0
.end method

.method frameEnd()I
    .locals 2

    .line 454
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/layout/ComposedLine;

    invoke-virtual {v0}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v0

    return v0
.end method

.method handleTruncation(I)V
    .locals 9

    .line 643
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v0}, Lcom/mta/tehreer/layout/FrameResolver;->access$900(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/TruncationPlace;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 644
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 645
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 648
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v2

    if-ne v2, p1, :cond_0

    return-void

    .line 653
    :cond_0
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v2

    iput v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    .line 656
    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$1100(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/Typesetter;

    move-result-object v3

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v4

    iget v6, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$1000(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/BreakMode;

    move-result-object v7

    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$900(Lcom/mta/tehreer/layout/FrameResolver;)Lcom/mta/tehreer/layout/TruncationPlace;

    move-result-object v8

    move v5, p1

    invoke-virtual/range {v3 .. v8}, Lcom/mta/tehreer/layout/Typesetter;->createTruncatedLine(IIFLcom/mta/tehreer/layout/BreakMode;Lcom/mta/tehreer/layout/TruncationPlace;)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p1

    .line 657
    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lastFlushFactor:F

    invoke-virtual {p0, p1, v1}, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->prepareLine(Lcom/mta/tehreer/layout/ComposedLine;F)V

    .line 660
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v1, v0, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method prepareLine(Lcom/mta/tehreer/layout/ComposedLine;F)V
    .locals 13

    .line 589
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightSpans:[Landroid/text/style/LineHeightSpan;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 591
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getAscent()F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    neg-float v4, v4

    float-to-int v4, v4

    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 592
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getDescent()F

    move-result v4

    add-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 593
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getLeading()F

    move-result v4

    add-float/2addr v4, v5

    float-to-int v4, v4

    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->leading:I

    .line 594
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 595
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget v4, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iput v4, v3, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 597
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightSpans:[Landroid/text/style/LineHeightSpan;

    aget-object v6, v3, v2

    .line 598
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getCharStart()I

    move-result v8

    .line 599
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getCharEnd()I

    move-result v9

    .line 600
    iget v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    add-float/2addr v3, v5

    float-to-int v11, v3

    .line 601
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->pickHeightTops:[I

    aget v10, v3, v2

    .line 603
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v3}, Lcom/mta/tehreer/layout/FrameResolver;->access$300(Lcom/mta/tehreer/layout/FrameResolver;)Landroid/text/Spanned;

    move-result-object v7

    iget-object v12, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    invoke-interface/range {v6 .. v12}, Landroid/text/style/LineHeightSpan;->chooseHeight(Ljava/lang/CharSequence;IIIILandroid/graphics/Paint$FontMetricsInt;)V

    .line 606
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget v3, v3, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Lcom/mta/tehreer/layout/ComposedLine;->setAscent(F)V

    .line 607
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget v3, v3, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Lcom/mta/tehreer/layout/ComposedLine;->setDescent(F)V

    .line 608
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->fontMetrics:Landroid/graphics/Paint$FontMetricsInt;

    iget v3, v3, Landroid/graphics/Paint$FontMetricsInt;->leading:I

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Lcom/mta/tehreer/layout/ComposedLine;->setLeading(F)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 612
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v0}, Lcom/mta/tehreer/layout/FrameResolver;->access$700(Lcom/mta/tehreer/layout/FrameResolver;)F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_1

    .line 613
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v0

    .line 614
    iget-object v3, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v3}, Lcom/mta/tehreer/layout/FrameResolver;->access$700(Lcom/mta/tehreer/layout/FrameResolver;)F

    move-result v3

    mul-float v3, v3, v0

    sub-float/2addr v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    .line 618
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getAscent()F

    move-result v0

    add-float/2addr v0, v3

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setAscent(F)V

    .line 619
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getDescent()F

    move-result v0

    add-float/2addr v0, v3

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setDescent(F)V

    .line 623
    :cond_1
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v0}, Lcom/mta/tehreer/layout/FrameResolver;->access$800(Lcom/mta/tehreer/layout/FrameResolver;)F

    move-result v0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_2

    .line 624
    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getLeading()F

    move-result v0

    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v2}, Lcom/mta/tehreer/layout/FrameResolver;->access$800(Lcom/mta/tehreer/layout/FrameResolver;)F

    move-result v2

    add-float/2addr v0, v2

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setLeading(F)V

    .line 628
    :cond_2
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingOffset:F

    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    invoke-virtual {p1, p2, v2}, Lcom/mta/tehreer/layout/ComposedLine;->getFlushPenOffset(FF)F

    move-result v2

    add-float/2addr v0, v2

    .line 629
    iget v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineTop:F

    invoke-virtual {p1}, Lcom/mta/tehreer/layout/ComposedLine;->getAscent()F

    move-result v3

    add-float/2addr v2, v3

    .line 632
    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setOriginX(F)V

    .line 633
    invoke-virtual {p1, v2}, Lcom/mta/tehreer/layout/ComposedLine;->setOriginY(F)V

    .line 636
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->paragraphSpans:[Landroid/text/style/ParagraphStyle;

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setSpans([Ljava/lang/Object;)V

    .line 637
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingLineCount:I

    if-lez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    invoke-virtual {p1, v1}, Lcom/mta/tehreer/layout/ComposedLine;->setFirst(Z)V

    .line 638
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    sub-float/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/layout/ComposedLine;->setIntrinsicMargin(F)V

    .line 639
    invoke-virtual {p1, p2}, Lcom/mta/tehreer/layout/ComposedLine;->setFlushFactor(F)V

    return-void
.end method

.method resolveAlignments()V
    .locals 8

    .line 666
    iget-object v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 667
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    add-int/lit8 v2, v0, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 668
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getTop()F

    move-result v2

    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getHeight()F

    move-result v1

    add-float/2addr v2, v1

    .line 670
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$1200(Lcom/mta/tehreer/layout/FrameResolver;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 672
    iput v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutHeight:F

    goto :goto_1

    .line 675
    :cond_0
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$1300(Lcom/mta/tehreer/layout/FrameResolver;)F

    move-result v1

    .line 676
    iget v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutHeight:F

    sub-float/2addr v4, v2

    mul-float v4, v4, v1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 681
    iget-object v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/layout/ComposedLine;

    .line 682
    invoke-virtual {v2}, Lcom/mta/tehreer/layout/ComposedLine;->getOriginY()F

    move-result v5

    add-float/2addr v5, v4

    .line 685
    invoke-virtual {v2, v5}, Lcom/mta/tehreer/layout/ComposedLine;->setOriginY(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 689
    :cond_1
    :goto_1
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->this$0:Lcom/mta/tehreer/layout/FrameResolver;

    invoke-static {v1}, Lcom/mta/tehreer/layout/FrameResolver;->access$1400(Lcom/mta/tehreer/layout/FrameResolver;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/high16 v1, -0x800000    # Float.NEGATIVE_INFINITY

    const/4 v1, 0x0

    const/high16 v2, -0x800000    # Float.NEGATIVE_INFINITY

    :goto_2
    if-ge v1, v0, :cond_3

    .line 694
    iget-object v4, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/mta/tehreer/layout/ComposedLine;

    .line 695
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/ComposedLine;->getIntrinsicMargin()F

    move-result v5

    .line 696
    invoke-virtual {v4}, Lcom/mta/tehreer/layout/ComposedLine;->getWidth()F

    move-result v4

    add-float/2addr v5, v4

    cmpl-float v4, v5, v2

    if-lez v4, :cond_2

    move v2, v5

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    if-ge v3, v0, :cond_5

    .line 706
    iget-object v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->frameLines:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/layout/ComposedLine;

    .line 707
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getIntrinsicMargin()F

    move-result v4

    .line 708
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getFlushFactor()F

    move-result v5

    sub-float v6, v2, v4

    .line 710
    invoke-virtual {v1, v5, v6}, Lcom/mta/tehreer/layout/ComposedLine;->getFlushPenOffset(FF)F

    move-result v5

    const/4 v6, 0x0

    .line 713
    invoke-virtual {v1}, Lcom/mta/tehreer/layout/ComposedLine;->getParagraphLevel()B

    move-result v7

    and-int/lit8 v7, v7, 0x1

    if-nez v7, :cond_4

    goto :goto_4

    :cond_4
    const/4 v4, 0x0

    :goto_4
    add-float/2addr v4, v5

    .line 718
    invoke-virtual {v1, v4}, Lcom/mta/tehreer/layout/ComposedLine;->setOriginX(F)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 722
    :cond_5
    iput v2, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    :cond_6
    return-void
.end method

.method resolveLeadingOffset()V
    .locals 2

    .line 492
    iget-byte v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->baseLevel:B

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    .line 493
    iget v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->layoutWidth:F

    iget v1, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->lineExtent:F

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/mta/tehreer/layout/FrameResolver$FrameFiller;->leadingOffset:F

    :cond_0
    return-void
.end method
