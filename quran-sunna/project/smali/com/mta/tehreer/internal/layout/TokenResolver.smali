.class public Lcom/mta/tehreer/internal/layout/TokenResolver;
.super Ljava/lang/Object;
.source "TokenResolver.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static createToken(Lcom/mta/tehreer/internal/layout/RunCollection;IILcom/mta/tehreer/layout/TruncationPlace;Ljava/lang/String;)Lcom/mta/tehreer/layout/ComposedLine;
    .locals 3

    .line 34
    sget-object v0, Lcom/mta/tehreer/internal/layout/TokenResolver$1;->$SwitchMap$com$mta$tehreer$layout$TruncationPlace:[I

    invoke-virtual {p3}, Lcom/mta/tehreer/layout/TruncationPlace;->ordinal()I

    move-result p3

    aget p3, v0, p3

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p3, v0, :cond_2

    const/4 v2, 0x2

    if-eq p3, v2, :cond_1

    const/4 p1, 0x3

    if-eq p3, p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p2, -0x1

    goto :goto_0

    :cond_1
    add-int/2addr p1, p2

    .line 40
    div-int/2addr p1, v2

    .line 48
    :cond_2
    :goto_0
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/RunCollection;->binarySearch(I)I

    move-result p1

    .line 49
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/RunCollection;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;

    .line 50
    iget-object p1, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 51
    iget p0, p0, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->typeSize:F

    if-eqz p4, :cond_3

    .line 53
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_5

    :cond_3
    const/16 p2, 0x2026

    .line 57
    invoke-virtual {p1, p2}, Lcom/mta/tehreer/graphics/Typeface;->getGlyphId(I)I

    move-result p2

    if-nez p2, :cond_4

    const-string p4, "..."

    goto :goto_1

    :cond_4
    const-string p4, "\u2026"

    .line 65
    :cond_5
    :goto_1
    new-instance p2, Lcom/mta/tehreer/layout/Typesetter;

    invoke-direct {p2, p4, p1, p0}, Lcom/mta/tehreer/layout/Typesetter;-><init>(Ljava/lang/String;Lcom/mta/tehreer/graphics/Typeface;F)V

    .line 66
    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p2, v1, p0}, Lcom/mta/tehreer/layout/Typesetter;->createSimpleLine(II)Lcom/mta/tehreer/layout/ComposedLine;

    move-result-object p0

    return-object p0
.end method
