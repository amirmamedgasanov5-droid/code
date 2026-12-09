.class public Lcom/mta/tehreer/internal/layout/ClusterMap;
.super Lcom/mta/tehreer/collections/IntList;
.source "ClusterMap.java"


# instance fields
.field private final array:[I

.field private final difference:I

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>([IIII)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/mta/tehreer/collections/IntList;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->array:[I

    .line 35
    iput p2, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->offset:I

    .line 36
    iput p3, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->size:I

    .line 37
    iput p4, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->difference:I

    return-void
.end method


# virtual methods
.method public copyTo([II)V
    .locals 4

    .line 54
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 56
    :goto_0
    iget v1, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->size:I

    if-ge v0, v1, :cond_0

    add-int v1, v0, p2

    .line 57
    iget-object v2, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->array:[I

    iget v3, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->offset:I

    add-int/2addr v3, v0

    aget v2, v2, v3

    iget v3, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->difference:I

    sub-int/2addr v2, v3

    aput v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)I
    .locals 2

    .line 47
    iget v0, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 49
    iget-object v0, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->array:[I

    iget v1, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->offset:I

    add-int/2addr p1, v1

    aget p1, v0, p1

    iget v0, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->difference:I

    sub-int/2addr p1, v0

    return p1
.end method

.method public size()I
    .locals 1

    .line 42
    iget v0, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/IntList;
    .locals 3

    .line 63
    iget v0, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 65
    new-instance v0, Lcom/mta/tehreer/internal/layout/ClusterMap;

    iget-object v1, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->array:[I

    iget v2, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->offset:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    iget p1, p0, Lcom/mta/tehreer/internal/layout/ClusterMap;->difference:I

    invoke-direct {v0, v1, v2, p2, p1}, Lcom/mta/tehreer/internal/layout/ClusterMap;-><init>([IIII)V

    return-object v0
.end method
