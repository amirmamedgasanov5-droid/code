.class public final Lcom/mta/tehreer/internal/layout/CaretEdgeList;
.super Lcom/mta/tehreer/collections/FloatList;
.source "CaretEdgeList.java"


# instance fields
.field private final allEdges:Lcom/mta/tehreer/collections/FloatList;

.field private final edgeCount:I

.field private final offset:I

.field private final pivotDistance:F


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/collections/FloatList;)V
    .locals 7

    .line 31
    invoke-virtual {p1}, Lcom/mta/tehreer/collections/FloatList;->size()I

    move-result v3

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;-><init>(Lcom/mta/tehreer/collections/FloatList;IIIIZ)V

    return-void
.end method

.method public constructor <init>(Lcom/mta/tehreer/collections/FloatList;IIIIZ)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mta/tehreer/collections/FloatList;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->allEdges:Lcom/mta/tehreer/collections/FloatList;

    .line 37
    iput p2, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->offset:I

    add-int/lit8 p1, p3, 0x1

    .line 38
    iput p1, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeCount:I

    if-eqz p6, :cond_0

    sub-int p4, p3, p5

    .line 39
    :cond_0
    invoke-direct {p0, p4}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeAt(I)F

    move-result p1

    iput p1, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->pivotDistance:F

    return-void
.end method

.method private edgeAt(I)F
    .locals 2

    .line 43
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->allEdges:Lcom/mta/tehreer/collections/FloatList;

    iget v1, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->offset:I

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result p1

    return p1
.end method


# virtual methods
.method public copyTo([FI)V
    .locals 0

    .line 69
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public distance(IIZ)F
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeAt(I)F

    move-result p1

    .line 48
    invoke-direct {p0, p2}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeAt(I)F

    move-result p2

    if-eqz p3, :cond_0

    sub-float/2addr p1, p2

    goto :goto_0

    :cond_0
    sub-float p1, p2, p1

    :goto_0
    return p1
.end method

.method public get(I)F
    .locals 1

    if-ltz p1, :cond_0

    .line 60
    iget v0, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeCount:I

    if-ge p1, v0, :cond_0

    .line 64
    invoke-direct {p0, p1}, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeAt(I)F

    move-result p1

    iget v0, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->pivotDistance:F

    sub-float/2addr p1, v0

    return p1

    .line 61
    :cond_0
    iget v0, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeCount:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/Exceptions;->indexOutOfBounds(II)Ljava/lang/IndexOutOfBoundsException;

    move-result-object p1

    throw p1
.end method

.method public size()I
    .locals 1

    .line 55
    iget v0, p0, Lcom/mta/tehreer/internal/layout/CaretEdgeList;->edgeCount:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/FloatList;
    .locals 0

    .line 74
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method
