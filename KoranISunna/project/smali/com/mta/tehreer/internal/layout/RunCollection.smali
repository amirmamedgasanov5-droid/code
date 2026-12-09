.class public Lcom/mta/tehreer/internal/layout/RunCollection;
.super Ljava/util/ArrayList;
.source "RunCollection.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lcom/mta/tehreer/internal/layout/IntrinsicRun;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method


# virtual methods
.method public binarySearch(I)I
    .locals 5

    .line 24
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/layout/RunCollection;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-gt v1, v0, :cond_2

    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 28
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/internal/layout/RunCollection;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/internal/layout/IntrinsicRun;

    .line 30
    iget v4, v3, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charEnd:I

    if-lt p1, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_0

    .line 32
    :cond_0
    iget v0, v3, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charStart:I

    if-ge p1, v0, :cond_1

    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    neg-int p1, v1

    return p1
.end method

.method public measureChars(II)F
    .locals 4

    const/4 v0, 0x0

    if-le p2, p1, :cond_1

    .line 46
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/RunCollection;->binarySearch(I)I

    move-result v1

    .line 50
    :goto_0
    invoke-virtual {p0, v1}, Lcom/mta/tehreer/internal/layout/RunCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;

    .line 51
    iget v3, v2, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->charEnd:I

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 52
    invoke-virtual {v2, p1, v3}, Lcom/mta/tehreer/internal/layout/IntrinsicRun;->measureChars(II)F

    move-result p1

    add-float/2addr v0, p1

    add-int/lit8 v1, v1, 0x1

    if-lt v3, p2, :cond_0

    goto :goto_1

    :cond_0
    move p1, v3

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method
