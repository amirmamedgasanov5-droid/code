.class public final Lcom/mta/tehreer/internal/util/Clusters;
.super Ljava/lang/Object;
.source "Clusters.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static actualClusterEnd(Lcom/mta/tehreer/collections/IntList;I)I
    .locals 3

    .line 146
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v0

    .line 147
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v1, :cond_1

    .line 150
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v2

    if-eq v2, v0, :cond_0

    return p1

    :cond_1
    return v1
.end method

.method public static actualClusterEnd([II)I
    .locals 3

    .line 132
    aget v0, p0, p1

    .line 133
    array-length v1, p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v1, :cond_1

    .line 136
    aget v2, p0, p1

    if-eq v2, v0, :cond_0

    return p1

    :cond_1
    return v1
.end method

.method public static actualClusterStart(Lcom/mta/tehreer/collections/IntList;I)I
    .locals 2

    .line 119
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v0

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 122
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v1

    if-eq v1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static actualClusterStart([II)I
    .locals 2

    .line 106
    aget v0, p0, p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 109
    aget v1, p0, p1

    if-eq v1, v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static backwardGlyphIndex(Lcom/mta/tehreer/collections/IntList;II)I
    .locals 2

    .line 93
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v0

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 96
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v1

    if-eq v1, v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    return v1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method private static backwardGlyphIndex([III)I
    .locals 2

    .line 80
    aget v0, p0, p1

    add-int/lit8 p1, p1, -0x1

    :goto_0
    if-ltz p1, :cond_1

    .line 83
    aget v1, p0, p1

    if-eq v1, v0, :cond_0

    add-int/lit8 v1, v1, -0x1

    return v1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method private static forwardGlyphIndex(Lcom/mta/tehreer/collections/IntList;II)I
    .locals 3

    .line 66
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v0

    .line 67
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v1, :cond_1

    .line 70
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v2

    if-eq v2, v0, :cond_0

    add-int/lit8 v2, v2, -0x1

    return v2

    :cond_1
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method private static forwardGlyphIndex([III)I
    .locals 3

    .line 52
    aget v0, p0, p1

    .line 53
    array-length v1, p0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    if-ge p1, v1, :cond_1

    .line 56
    aget v2, p0, p1

    if-eq v2, v0, :cond_0

    add-int/lit8 v2, v2, -0x1

    return v2

    :cond_1
    add-int/lit8 p2, p2, -0x1

    return p2
.end method

.method public static leadingGlyphIndex(Lcom/mta/tehreer/collections/IntList;IZI)I
    .locals 0

    if-nez p2, :cond_0

    .line 37
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result p0

    return p0

    .line 40
    :cond_0
    invoke-static {p0, p1, p3}, Lcom/mta/tehreer/internal/util/Clusters;->backwardGlyphIndex(Lcom/mta/tehreer/collections/IntList;II)I

    move-result p0

    return p0
.end method

.method public static loadGlyphRange([IIIZI[I)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p3, :cond_0

    .line 27
    aget p1, p0, p1

    aput p1, p5, v0

    sub-int/2addr p2, v1

    .line 28
    invoke-static {p0, p2, p4}, Lcom/mta/tehreer/internal/util/Clusters;->forwardGlyphIndex([III)I

    move-result p0

    add-int/2addr p0, v1

    aput p0, p5, v1

    goto :goto_0

    :cond_0
    sub-int/2addr p2, v1

    .line 30
    aget p2, p0, p2

    aput p2, p5, v0

    .line 31
    invoke-static {p0, p1, p4}, Lcom/mta/tehreer/internal/util/Clusters;->backwardGlyphIndex([III)I

    move-result p0

    add-int/2addr p0, v1

    aput p0, p5, v1

    :goto_0
    return-void
.end method

.method public static trailingGlyphIndex(Lcom/mta/tehreer/collections/IntList;IZI)I
    .locals 0

    if-nez p2, :cond_0

    .line 45
    invoke-static {p0, p1, p3}, Lcom/mta/tehreer/internal/util/Clusters;->forwardGlyphIndex(Lcom/mta/tehreer/collections/IntList;II)I

    move-result p0

    return p0

    .line 48
    :cond_0
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result p0

    return p0
.end method
