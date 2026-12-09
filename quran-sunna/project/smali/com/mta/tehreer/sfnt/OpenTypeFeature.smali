.class public final Lcom/mta/tehreer/sfnt/OpenTypeFeature;
.super Ljava/lang/Object;
.source "OpenTypeFeature.java"


# instance fields
.field private final tag:I

.field private final value:I


# direct methods
.method private constructor <init>(II)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag:I

    .line 44
    iput p2, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value:I

    return-void
.end method

.method public static of(II)Lcom/mta/tehreer/sfnt/OpenTypeFeature;
    .locals 1

    .line 39
    new-instance v0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;

    invoke-direct {v0, p0, p1}, Lcom/mta/tehreer/sfnt/OpenTypeFeature;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 70
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 74
    :cond_1
    check-cast p1, Lcom/mta/tehreer/sfnt/OpenTypeFeature;

    .line 76
    iget v2, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag:I

    iget v3, p1, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value:I

    iget p1, p1, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value:I

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 82
    iget v0, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag:I

    mul-int/lit8 v0, v0, 0x1f

    .line 83
    iget v1, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value:I

    add-int/2addr v0, v1

    return v0
.end method

.method public tag()I
    .locals 1

    .line 53
    iget v0, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag:I

    return v0
.end method

.method public value()I
    .locals 1

    .line 62
    iget v0, p0, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value:I

    return v0
.end method
