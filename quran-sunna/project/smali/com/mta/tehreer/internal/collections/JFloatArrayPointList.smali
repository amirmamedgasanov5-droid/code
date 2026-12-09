.class public Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;
.super Lcom/mta/tehreer/collections/PointList;
.source "JFloatArrayPointList.java"


# static fields
.field private static final FIELD_COUNT:I = 0x2

.field private static final X_OFFSET:I = 0x0

.field private static final Y_OFFSET:I = 0x1


# instance fields
.field private final array:[F

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>([FII)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mta/tehreer/collections/PointList;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->array:[F

    .line 37
    iput p2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->offset:I

    .line 38
    iput p3, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([FI)V
    .locals 3

    .line 62
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->array:[F

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->offset:I

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public getX(I)F
    .locals 2

    .line 48
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 50
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->array:[F

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->offset:I

    add-int/2addr p1, v1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x0

    aget p1, v0, p1

    return p1
.end method

.method public getY(I)F
    .locals 2

    .line 55
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 57
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->array:[F

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->offset:I

    add-int/2addr p1, v1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    aget p1, v0, p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/PointList;
    .locals 3

    .line 67
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 69
    new-instance v0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->array:[F

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;->offset:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;-><init>([FII)V

    return-object v0
.end method
