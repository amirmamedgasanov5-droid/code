.class public Lcom/mta/tehreer/internal/collections/JFloatArrayList;
.super Lcom/mta/tehreer/collections/FloatList;
.source "JFloatArrayList.java"


# instance fields
.field private final array:[F

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>([FII)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mta/tehreer/collections/FloatList;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->array:[F

    .line 33
    iput p2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->offset:I

    .line 34
    iput p3, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([FI)V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->array:[F

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->offset:I

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->size:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public get(I)F
    .locals 2

    .line 44
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 46
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->array:[F

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->offset:I

    add-int/2addr p1, v1

    aget p1, v0, p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/FloatList;
    .locals 3

    .line 56
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 58
    new-instance v0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->array:[F

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayList;->offset:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Lcom/mta/tehreer/internal/collections/JFloatArrayList;-><init>([FII)V

    return-object v0
.end method
