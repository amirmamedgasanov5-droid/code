.class public Lcom/mta/tehreer/internal/layout/BreakResolver;
.super Ljava/lang/Object;
.source "BreakResolver.java"


# static fields
.field public static final CHARACTER:B = 0x4t

.field public static final LINE:B = 0x1t

.field public static final PARAGRAPH:B = 0x10t


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fillBreaks(Ljava/lang/String;[B)V
    .locals 1

    const/4 v0, 0x1

    .line 68
    invoke-static {p0, p1, v0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->fillBreaks(Ljava/lang/String;[BB)V

    const/4 v0, 0x4

    .line 69
    invoke-static {p0, p1, v0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->fillBreaks(Ljava/lang/String;[BB)V

    return-void
.end method

.method private static fillBreaks(Ljava/lang/String;[BB)V
    .locals 3

    const/4 v0, 0x4

    if-eq p2, v0, :cond_0

    .line 44
    invoke-static {}, Ljava/text/BreakIterator;->getLineInstance()Ljava/text/BreakIterator;

    move-result-object v0

    goto :goto_0

    .line 40
    :cond_0
    invoke-static {}, Ljava/text/BreakIterator;->getCharacterInstance()Ljava/text/BreakIterator;

    move-result-object v0

    .line 48
    :goto_0
    invoke-virtual {v0, p0}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    .line 49
    invoke-virtual {v0}, Ljava/text/BreakIterator;->first()I

    const/4 p0, 0x1

    .line 51
    invoke-static {p2, p0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result p0

    .line 54
    :goto_1
    invoke-virtual {v0}, Ljava/text/BreakIterator;->next()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1

    add-int/lit8 v1, v1, -0x1

    .line 55
    aget-byte v2, p1, v1

    or-int/2addr v2, p0

    int-to-byte v2, v2

    aput-byte v2, p1, v1

    goto :goto_1

    .line 58
    :cond_1
    invoke-virtual {v0}, Ljava/text/BreakIterator;->last()I

    const/4 p0, 0x0

    .line 59
    invoke-static {p2, p0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result p0

    .line 62
    :goto_2
    invoke-virtual {v0}, Ljava/text/BreakIterator;->previous()I

    move-result p2

    if-eq p2, v2, :cond_2

    .line 63
    aget-byte v1, p1, p2

    or-int/2addr v1, p0

    int-to-byte v1, v1

    aput-byte v1, p1, p2

    goto :goto_2

    :cond_2
    return-void
.end method

.method private static findBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I
    .locals 5

    add-int/lit8 v0, p5, -0x1

    const/4 v1, 0x0

    const/16 v2, 0x10

    .line 128
    invoke-static {v2, v1}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result v2

    .line 129
    invoke-static {p3, v1}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result p3

    const/4 v1, 0x0

    :goto_0
    if-lt v0, p4, :cond_3

    .line 132
    aget-byte v3, p2, v0

    and-int v4, v3, v2

    if-ne v4, v2, :cond_0

    .line 136
    invoke-virtual {p1, p5, v0}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result p0

    add-float/2addr v1, p0

    cmpg-float p0, v1, p6

    if-gtz p0, :cond_3

    goto :goto_1

    :cond_0
    and-int/2addr v3, p3

    if-ne v3, p3, :cond_2

    .line 145
    invoke-virtual {p1, v0, p5}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result v3

    add-float/2addr v1, v3

    cmpl-float v3, v1, p6

    if-lez v3, :cond_1

    .line 147
    invoke-static {p0, v0, p5}, Lcom/mta/tehreer/internal/util/StringUtils;->getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I

    move-result p0

    .line 148
    invoke-virtual {p1, p0, p5}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result p0

    sub-float/2addr v1, p0

    cmpg-float p0, v1, p6

    if-gtz p0, :cond_3

    :goto_1
    move p5, v0

    goto :goto_2

    :cond_1
    move p5, v0

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return p5
.end method

.method private static findForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I
    .locals 6

    const/4 v0, 0x1

    const/16 v1, 0x10

    .line 79
    invoke-static {v1, v0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result v1

    .line 80
    invoke-static {p3, v0}, Lcom/mta/tehreer/internal/layout/BreakResolver;->typeMode(BZ)B

    move-result p3

    const/4 v2, 0x0

    move v3, p4

    :goto_0
    if-ge p4, p5, :cond_3

    .line 83
    aget-byte v4, p2, p4

    and-int v5, v4, v1

    if-ne v5, v1, :cond_0

    add-int/lit8 p0, p4, 0x1

    .line 89
    invoke-virtual {p1, v3, p0}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result p1

    add-float/2addr v2, p1

    cmpg-float p1, v2, p6

    if-gtz p1, :cond_3

    goto :goto_1

    :cond_0
    and-int/2addr v4, p3

    if-ne v4, p3, :cond_2

    add-int/lit8 v4, p4, 0x1

    .line 100
    invoke-virtual {p1, v3, v4}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result v5

    add-float/2addr v2, v5

    cmpl-float v5, v2, p6

    if-lez v5, :cond_1

    .line 102
    invoke-static {p0, v3, v4}, Lcom/mta/tehreer/internal/util/StringUtils;->getTrailingWhitespaceStart(Ljava/lang/CharSequence;II)I

    move-result p0

    .line 103
    invoke-virtual {p1, p0, v4}, Lcom/mta/tehreer/internal/layout/RunCollection;->measureChars(II)F

    move-result p0

    sub-float/2addr v2, p0

    cmpg-float p0, v2, p6

    if-gtz p0, :cond_3

    move p0, v4

    goto :goto_1

    :cond_1
    move v3, v4

    :cond_2
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_3
    move p0, v3

    :goto_1
    return p0
.end method

.method public static suggestBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I
    .locals 1

    .line 255
    sget-object v0, Lcom/mta/tehreer/internal/layout/BreakResolver$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    invoke-virtual {p6}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result p6

    aget p6, v0, p6

    const/4 v0, 0x1

    if-eq p6, v0, :cond_1

    const/4 v0, 0x2

    if-eq p6, v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 260
    :cond_0
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p0

    return p0

    .line 257
    :cond_1
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p0

    return p0
.end method

.method public static suggestBackwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I
    .locals 7

    const/4 v3, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 192
    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->findBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I

    move-result p0

    if-ne p0, p4, :cond_2

    add-int/lit8 p1, p4, -0x1

    move p5, p1

    :goto_0
    if-lt p5, p3, :cond_1

    .line 197
    aget-byte v0, p2, p5

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    move p0, p5

    goto :goto_1

    :cond_0
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ne p0, p4, :cond_2

    .line 205
    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p0

    :cond_2
    return p0
.end method

.method public static suggestBackwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I
    .locals 7

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 228
    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->findBackwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I

    move-result v0

    if-ne v0, p4, :cond_0

    .line 232
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestBackwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result v0

    :cond_0
    return v0
.end method

.method public static suggestForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIFLcom/mta/tehreer/layout/BreakMode;)I
    .locals 1

    .line 241
    sget-object v0, Lcom/mta/tehreer/internal/layout/BreakResolver$1;->$SwitchMap$com$mta$tehreer$layout$BreakMode:[I

    invoke-virtual {p6}, Lcom/mta/tehreer/layout/BreakMode;->ordinal()I

    move-result p6

    aget p6, v0, p6

    const/4 v0, 0x1

    if-eq p6, v0, :cond_1

    const/4 v0, 0x2

    if-eq p6, v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 246
    :cond_0
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p0

    return p0

    .line 243
    :cond_1
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result p0

    return p0
.end method

.method public static suggestForwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I
    .locals 7

    const/4 v3, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 169
    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->findForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I

    move-result p0

    if-ne p0, p3, :cond_2

    move p1, p3

    :goto_0
    if-ge p1, p4, :cond_1

    .line 174
    aget-byte p5, p2, p1

    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    add-int/lit8 p1, p1, 0x1

    move p0, p1

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    if-ne p0, p3, :cond_2

    add-int/lit8 p3, p3, 0x1

    .line 182
    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_2
    return p0
.end method

.method public static suggestForwardLineBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I
    .locals 7

    const/4 v3, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move v5, p4

    move v6, p5

    .line 215
    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/BreakResolver;->findForwardBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BBIIF)I

    move-result v0

    if-ne v0, p3, :cond_0

    .line 219
    invoke-static/range {p0 .. p5}, Lcom/mta/tehreer/internal/layout/BreakResolver;->suggestForwardCharBreak(Ljava/lang/CharSequence;Lcom/mta/tehreer/internal/layout/RunCollection;[BIIF)I

    move-result v0

    :cond_0
    return v0
.end method

.method public static typeMode(BZ)B
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    shl-int/lit8 p0, p0, 0x1

    :goto_0
    int-to-byte p0, p0

    return p0
.end method
