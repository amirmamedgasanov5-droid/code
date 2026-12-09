.class public Lcom/mta/tehreer/internal/layout/ShapingRunLocator;
.super Ljava/lang/Object;
.source "ShapingRunLocator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;
    }
.end annotation


# instance fields
.field private final initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

.field private mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

.field private mLimit:I

.field private mNext:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

.field private final spanned:Landroid/text/Spanned;


# direct methods
.method public constructor <init>(Landroid/text/Spanned;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/text/Spanned;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->spanned:Landroid/text/Spanned;

    .line 68
    invoke-interface {p2}, Ljava/util/List;->toArray()[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveInitial([Ljava/lang/Object;)Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    return-void
.end method

.method private static resolveBaselineShift(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;F)V
    .locals 3

    .line 195
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-eqz v0, :cond_0

    .line 197
    iget v1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->getUnitsPerEm()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 198
    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->getAscent()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, v1

    mul-float v0, v0, p1

    .line 199
    iput v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->baselineShift:F

    :cond_0
    return-void
.end method

.method private static resolveInitial([Ljava/lang/Object;)Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;
    .locals 2

    .line 72
    new-instance v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;-><init>(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$1;)V

    .line 73
    sget-object v1, Lcom/mta/tehreer/graphics/TypeWeight;->REGULAR:Lcom/mta/tehreer/graphics/TypeWeight;

    iput-object v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 74
    sget-object v1, Lcom/mta/tehreer/graphics/TypeSlope;->PLAIN:Lcom/mta/tehreer/graphics/TypeSlope;

    iput-object v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    const/high16 v1, 0x41800000    # 16.0f

    .line 75
    iput v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    const/high16 v1, 0x3f800000    # 1.0f

    .line 76
    iput v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    .line 78
    invoke-static {v0, p0}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveSpans(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;[Ljava/lang/Object;)V

    return-object v0
.end method

.method private resolveRun(I)Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;
    .locals 4

    .line 84
    iget v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mLimit:I

    const/4 v1, 0x0

    if-ge p1, v0, :cond_0

    .line 85
    iget-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->spanned:Landroid/text/Spanned;

    const-class v3, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v2, p1, v0, v3}, Landroid/text/Spanned;->nextSpanTransition(IILjava/lang/Class;)I

    move-result v0

    .line 86
    iget-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->spanned:Landroid/text/Spanned;

    const-class v3, Landroid/text/style/MetricAffectingSpan;

    invoke-interface {v2, p1, v0, v3}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/text/style/MetricAffectingSpan;

    .line 88
    new-instance v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    invoke-direct {v3, v1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;-><init>(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$1;)V

    .line 89
    iput p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->start:I

    .line 90
    iput v0, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->end:I

    .line 91
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget-object p1, p1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    iput-object p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 92
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget-object p1, p1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    iput-object p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 93
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget-object p1, p1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    iput-object p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    .line 94
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget p1, p1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    iput p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    .line 95
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->initial:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget p1, p1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    iput p1, v3, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    .line 97
    invoke-static {v3, v2}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveSpans(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;[Ljava/lang/Object;)V

    return-object v3

    :cond_0
    return-object v1
.end method

.method private static resolveSpans(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;[Ljava/lang/Object;)V
    .locals 4

    .line 106
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_c

    aget-object v2, p1, v1

    .line 107
    instance-of v3, v2, Lcom/mta/tehreer/layout/style/TypefaceSpan;

    if-eqz v3, :cond_0

    .line 108
    check-cast v2, Lcom/mta/tehreer/layout/style/TypefaceSpan;

    .line 109
    invoke-virtual {v2}, Lcom/mta/tehreer/layout/style/TypefaceSpan;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v2

    iput-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 110
    iget-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getWeight()Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v2

    iput-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 111
    iget-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getSlope()Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v2

    iput-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    goto/16 :goto_1

    .line 112
    :cond_0
    instance-of v3, v2, Lcom/mta/tehreer/layout/style/TypeSizeSpan;

    if-eqz v3, :cond_1

    .line 113
    check-cast v2, Lcom/mta/tehreer/layout/style/TypeSizeSpan;

    .line 114
    invoke-virtual {v2}, Lcom/mta/tehreer/layout/style/TypeSizeSpan;->getSize()F

    move-result v2

    iput v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    goto/16 :goto_1

    .line 115
    :cond_1
    instance-of v3, v2, Landroid/text/style/TypefaceSpan;

    if-eqz v3, :cond_2

    .line 116
    check-cast v2, Landroid/text/style/TypefaceSpan;

    .line 117
    invoke-virtual {v2}, Landroid/text/style/TypefaceSpan;->getFamily()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/mta/tehreer/graphics/TypeWidth;->NORMAL:Lcom/mta/tehreer/graphics/TypeWidth;

    invoke-static {p0, v2, v3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;Ljava/lang/String;Lcom/mta/tehreer/graphics/TypeWidth;)V

    goto/16 :goto_1

    .line 118
    :cond_2
    instance-of v3, v2, Landroid/text/style/AbsoluteSizeSpan;

    if-eqz v3, :cond_3

    .line 119
    check-cast v2, Landroid/text/style/AbsoluteSizeSpan;

    .line 120
    invoke-virtual {v2}, Landroid/text/style/AbsoluteSizeSpan;->getSize()I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    goto/16 :goto_1

    .line 121
    :cond_3
    instance-of v3, v2, Landroid/text/style/RelativeSizeSpan;

    if-eqz v3, :cond_4

    .line 122
    check-cast v2, Landroid/text/style/RelativeSizeSpan;

    .line 123
    iget v3, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    invoke-virtual {v2}, Landroid/text/style/RelativeSizeSpan;->getSizeChange()F

    move-result v2

    mul-float v3, v3, v2

    iput v3, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    goto :goto_1

    .line 124
    :cond_4
    instance-of v3, v2, Landroid/text/style/StyleSpan;

    if-eqz v3, :cond_5

    .line 125
    check-cast v2, Landroid/text/style/StyleSpan;

    .line 126
    invoke-virtual {v2}, Landroid/text/style/StyleSpan;->getStyle()I

    move-result v2

    invoke-static {p0, v2}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveStyle(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;I)V

    .line 127
    invoke-static {p0}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->updateTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;)V

    goto :goto_1

    .line 128
    :cond_5
    instance-of v3, v2, Landroid/text/style/TextAppearanceSpan;

    if-eqz v3, :cond_7

    .line 129
    check-cast v2, Landroid/text/style/TextAppearanceSpan;

    .line 130
    invoke-virtual {v2}, Landroid/text/style/TextAppearanceSpan;->getTextSize()I

    move-result v3

    int-to-float v3, v3

    iput v3, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    .line 131
    invoke-virtual {v2}, Landroid/text/style/TextAppearanceSpan;->getTextStyle()I

    move-result v3

    invoke-static {p0, v3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveStyle(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;I)V

    .line 133
    invoke-virtual {v2}, Landroid/text/style/TextAppearanceSpan;->getFamily()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 135
    sget-object v3, Lcom/mta/tehreer/graphics/TypeWidth;->NORMAL:Lcom/mta/tehreer/graphics/TypeWidth;

    invoke-static {p0, v2, v3}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;Ljava/lang/String;Lcom/mta/tehreer/graphics/TypeWidth;)V

    goto :goto_1

    .line 137
    :cond_6
    invoke-static {p0}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->updateTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;)V

    goto :goto_1

    .line 139
    :cond_7
    instance-of v3, v2, Landroid/text/style/ScaleXSpan;

    if-eqz v3, :cond_8

    .line 140
    check-cast v2, Landroid/text/style/ScaleXSpan;

    .line 141
    invoke-virtual {v2}, Landroid/text/style/ScaleXSpan;->getScaleX()F

    move-result v2

    iput v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    goto :goto_1

    .line 142
    :cond_8
    instance-of v3, v2, Landroid/text/style/SuperscriptSpan;

    if-eqz v3, :cond_9

    const/high16 v2, 0x3f000000    # 0.5f

    .line 143
    invoke-static {p0, v2}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveBaselineShift(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;F)V

    goto :goto_1

    .line 144
    :cond_9
    instance-of v3, v2, Landroid/text/style/SubscriptSpan;

    if-eqz v3, :cond_a

    const/high16 v2, -0x41000000    # -0.5f

    .line 145
    invoke-static {p0, v2}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveBaselineShift(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;F)V

    goto :goto_1

    .line 146
    :cond_a
    instance-of v3, v2, Landroid/text/style/ReplacementSpan;

    if-eqz v3, :cond_b

    .line 147
    check-cast v2, Landroid/text/style/ReplacementSpan;

    iput-object v2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->replacement:Landroid/text/style/ReplacementSpan;

    :cond_b
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 151
    :cond_c
    iget p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_d

    .line 152
    iput v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    :cond_d
    return-void
.end method

.method private static resolveStyle(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;I)V
    .locals 1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 171
    :cond_0
    sget-object p1, Lcom/mta/tehreer/graphics/TypeWeight;->BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    .line 172
    sget-object p1, Lcom/mta/tehreer/graphics/TypeSlope;->ITALIC:Lcom/mta/tehreer/graphics/TypeSlope;

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    goto :goto_0

    .line 167
    :cond_1
    sget-object p1, Lcom/mta/tehreer/graphics/TypeSlope;->ITALIC:Lcom/mta/tehreer/graphics/TypeSlope;

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    goto :goto_0

    .line 163
    :cond_2
    sget-object p1, Lcom/mta/tehreer/graphics/TypeWeight;->BOLD:Lcom/mta/tehreer/graphics/TypeWeight;

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    goto :goto_0

    .line 159
    :cond_3
    sget-object p1, Lcom/mta/tehreer/graphics/TypeWeight;->REGULAR:Lcom/mta/tehreer/graphics/TypeWeight;

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    :goto_0
    return-void
.end method

.method private static resolveTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;Ljava/lang/String;Lcom/mta/tehreer/graphics/TypeWidth;)V
    .locals 2

    .line 179
    invoke-static {p1}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeFamily(Ljava/lang/String;)Lcom/mta/tehreer/graphics/TypeFamily;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 181
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeWeight:Lcom/mta/tehreer/graphics/TypeWeight;

    iget-object v1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSlope:Lcom/mta/tehreer/graphics/TypeSlope;

    invoke-virtual {p1, p2, v0, v1}, Lcom/mta/tehreer/graphics/TypeFamily;->getTypefaceByStyle(Lcom/mta/tehreer/graphics/TypeWidth;Lcom/mta/tehreer/graphics/TypeWeight;Lcom/mta/tehreer/graphics/TypeSlope;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 183
    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    :goto_0
    return-void
.end method

.method private static updateTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-eqz v0, :cond_0

    .line 190
    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->getFamilyName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->getWidth()Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v0

    invoke-static {p0, v1, v0}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveTypeface(Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;Ljava/lang/String;Lcom/mta/tehreer/graphics/TypeWidth;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public getBaselineShift()F
    .locals 1

    .line 256
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->baselineShift:F

    return v0
.end method

.method public getReplacement()Landroid/text/style/ReplacementSpan;
    .locals 1

    .line 260
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget-object v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->replacement:Landroid/text/style/ReplacementSpan;

    return-object v0
.end method

.method public getRunEnd()I
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->end:I

    return v0
.end method

.method public getRunStart()I
    .locals 1

    .line 236
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->start:I

    return v0
.end method

.method public getScaleX()F
    .locals 1

    .line 252
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    return v0
.end method

.method public getTypeSize()F
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    return v0
.end method

.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    iget-object v0, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-object v0
.end method

.method public moveNext()Z
    .locals 4

    .line 210
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mNext:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    if-eqz v0, :cond_1

    .line 215
    :goto_0
    iget v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->end:I

    invoke-direct {p0, v1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveRun(I)Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 216
    iget-object v2, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    iget-object v3, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-ne v2, v3, :cond_0

    iget v2, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    iget v3, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->typeSize:F

    .line 217
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-nez v2, :cond_0

    iget v2, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    iget v3, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->scaleX:F

    .line 218
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-nez v2, :cond_0

    iget v2, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->baselineShift:F

    iget v3, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->baselineShift:F

    .line 219
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->replacement:Landroid/text/style/ReplacementSpan;

    iget-object v3, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->replacement:Landroid/text/style/ReplacementSpan;

    if-ne v2, v3, :cond_0

    .line 221
    iget v1, v1, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->end:I

    iput v1, v0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;->end:I

    goto :goto_0

    .line 227
    :cond_0
    iput-object v0, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    .line 228
    iput-object v1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mNext:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public reset(II)V
    .locals 0

    .line 204
    iput p2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mLimit:I

    const/4 p2, 0x0

    .line 205
    iput-object p2, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mCurrent:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    .line 206
    invoke-direct {p0, p1}, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->resolveRun(I)Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ShapingRunLocator;->mNext:Lcom/mta/tehreer/internal/layout/ShapingRunLocator$ShapingRun;

    return-void
.end method
