.class public abstract Lcom/mta/tehreer/collections/PointList;
.super Ljava/lang/Object;
.source "PointList.java"

# interfaces
.implements Lcom/mta/tehreer/collections/Primitive;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static varargs of([F)Lcom/mta/tehreer/collections/PointList;
    .locals 3

    .line 40
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 42
    new-instance v0, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;

    array-length v1, p0

    div-int/lit8 v1, v1, 0x2

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Lcom/mta/tehreer/internal/collections/JFloatArrayPointList;-><init>([FII)V

    return-object v0
.end method


# virtual methods
.method public abstract copyTo([FI)V
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    .line 120
    :cond_0
    instance-of v1, p1, Lcom/mta/tehreer/collections/PointList;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 124
    :cond_1
    check-cast p1, Lcom/mta/tehreer/collections/PointList;

    .line 125
    invoke-virtual {p1}, Lcom/mta/tehreer/collections/PointList;->size()I

    move-result v1

    .line 126
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/PointList;->size()I

    move-result v3

    if-eq v3, v1, :cond_2

    return v2

    :cond_2
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_5

    .line 131
    invoke-virtual {p0, v3}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v4

    invoke-virtual {p1, v3}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v5

    cmpl-float v4, v4, v5

    if-nez v4, :cond_4

    invoke-virtual {p0, v3}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v4

    invoke-virtual {p1, v3}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v5

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_1
    return v2

    :cond_5
    return v0
.end method

.method public abstract getX(I)F
.end method

.method public abstract getY(I)F
.end method

.method public hashCode()I
    .locals 4

    .line 141
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/PointList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v1, v1, 0x1f

    .line 145
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    add-int/2addr v1, v3

    mul-int/lit8 v1, v1, 0x1f

    .line 146
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public abstract size()I
.end method

.method public abstract subList(II)Lcom/mta/tehreer/collections/PointList;
.end method

.method public toArray()[F
    .locals 2

    .line 109
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/PointList;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 110
    invoke-virtual {p0, v0, v1}, Lcom/mta/tehreer/collections/PointList;->copyTo([FI)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 154
    invoke-static {p0}, Lcom/mta/tehreer/internal/Description;->forPointList(Lcom/mta/tehreer/collections/PointList;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
