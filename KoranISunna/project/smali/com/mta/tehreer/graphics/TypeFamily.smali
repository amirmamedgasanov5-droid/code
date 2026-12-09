.class public Lcom/mta/tehreer/graphics/TypeFamily;
.super Ljava/lang/Object;
.source "TypeFamily.java"


# instance fields
.field private final familyName:Ljava/lang/String;

.field private final typefaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;)V"
        }
    .end annotation

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "familyName"

    .line 43
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typefaces"

    .line 44
    invoke-static {p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Typefaces list cannot be empty"

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 47
    iput-object p1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    .line 48
    iput-object p2, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    return-void
.end method

.method private static slopeGap(Lcom/mta/tehreer/graphics/TypeSlope;Lcom/mta/tehreer/graphics/TypeSlope;)I
    .locals 1

    const/16 v0, 0x9

    new-array v0, v0, [I

    .line 74
    fill-array-data v0, :array_0

    .line 87
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/TypeSlope;->ordinal()I

    move-result p0

    .line 88
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/TypeSlope;->ordinal()I

    move-result p1

    mul-int/lit8 p0, p0, 0x3

    add-int/2addr p0, p1

    .line 90
    aget p0, v0, p0

    return p0

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x1
        0x2
        0x0
        0x1
        0x2
        0x1
        0x0
    .end array-data
.end method

.method private static weightGap(Lcom/mta/tehreer/graphics/TypeWeight;Lcom/mta/tehreer/graphics/TypeWeight;)I
    .locals 1

    const/16 v0, 0x51

    new-array v0, v0, [I

    .line 94
    fill-array-data v0, :array_0

    .line 118
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/TypeWeight;->ordinal()I

    move-result p0

    .line 119
    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/TypeWeight;->ordinal()I

    move-result p1

    mul-int/lit8 p0, p0, 0x9

    add-int/2addr p0, p1

    .line 121
    aget p0, v0, p0

    return p0

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x1
        0x0
        0x2
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x2
        0x1
        0x0
        0x3
        0x4
        0x5
        0x6
        0x7
        0x8
        0x4
        0x3
        0x2
        0x0
        0x1
        0x5
        0x6
        0x7
        0x8
        0x4
        0x3
        0x2
        0x1
        0x0
        0x5
        0x6
        0x7
        0x8
        0x8
        0x7
        0x6
        0x5
        0x4
        0x0
        0x1
        0x2
        0x3
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x0
        0x1
        0x2
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x0
        0x1
        0x8
        0x7
        0x6
        0x5
        0x4
        0x3
        0x2
        0x1
        0x0
    .end array-data
.end method

.method private static widthGap(Lcom/mta/tehreer/graphics/TypeWidth;Lcom/mta/tehreer/graphics/TypeWidth;)I
    .locals 0

    .line 70
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/TypeWidth;->ordinal()I

    move-result p0

    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/TypeWidth;->ordinal()I

    move-result p1

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    return p0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eq p0, p1, :cond_2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    .line 171
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    check-cast p1, Lcom/mta/tehreer/graphics/TypeFamily;

    .line 176
    iget-object v1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    iget-object v2, p1, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    iget-object p1, p1, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    .line 177
    invoke-interface {v1, p1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    :goto_0
    return v0

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public getFamilyName()Ljava/lang/String;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    return-object v0
.end method

.method public getTypefaceByStyle(Lcom/mta/tehreer/graphics/TypeWidth;Lcom/mta/tehreer/graphics/TypeWeight;Lcom/mta/tehreer/graphics/TypeSlope;)Lcom/mta/tehreer/graphics/Typeface;
    .locals 5

    const-string v0, "typeWidth"

    .line 133
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typeWeight"

    .line 134
    invoke-static {p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "typeSlope"

    .line 135
    invoke-static {p3, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 139
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/graphics/Typeface;

    .line 141
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 142
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/graphics/Typeface;

    .line 144
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getWidth()Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/mta/tehreer/graphics/TypeFamily;->widthGap(Lcom/mta/tehreer/graphics/TypeWidth;Lcom/mta/tehreer/graphics/TypeWidth;)I

    move-result v3

    .line 145
    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/Typeface;->getWidth()Lcom/mta/tehreer/graphics/TypeWidth;

    move-result-object v4

    invoke-static {p1, v4}, Lcom/mta/tehreer/graphics/TypeFamily;->widthGap(Lcom/mta/tehreer/graphics/TypeWidth;Lcom/mta/tehreer/graphics/TypeWidth;)I

    move-result v4

    sub-int/2addr v3, v4

    if-lez v3, :cond_0

    goto :goto_0

    .line 150
    :cond_0
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getSlope()Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v3

    invoke-static {p3, v3}, Lcom/mta/tehreer/graphics/TypeFamily;->slopeGap(Lcom/mta/tehreer/graphics/TypeSlope;Lcom/mta/tehreer/graphics/TypeSlope;)I

    move-result v3

    .line 151
    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/Typeface;->getSlope()Lcom/mta/tehreer/graphics/TypeSlope;

    move-result-object v4

    invoke-static {p3, v4}, Lcom/mta/tehreer/graphics/TypeFamily;->slopeGap(Lcom/mta/tehreer/graphics/TypeSlope;Lcom/mta/tehreer/graphics/TypeSlope;)I

    move-result v4

    sub-int/2addr v3, v4

    if-lez v3, :cond_1

    goto :goto_0

    .line 156
    :cond_1
    invoke-virtual {v2}, Lcom/mta/tehreer/graphics/Typeface;->getWeight()Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v3

    invoke-static {p2, v3}, Lcom/mta/tehreer/graphics/TypeFamily;->weightGap(Lcom/mta/tehreer/graphics/TypeWeight;Lcom/mta/tehreer/graphics/TypeWeight;)I

    move-result v3

    .line 157
    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/Typeface;->getWeight()Lcom/mta/tehreer/graphics/TypeWeight;

    move-result-object v4

    invoke-static {p2, v4}, Lcom/mta/tehreer/graphics/TypeFamily;->weightGap(Lcom/mta/tehreer/graphics/TypeWeight;Lcom/mta/tehreer/graphics/TypeWeight;)I

    move-result v4

    sub-int/2addr v3, v4

    if-lez v3, :cond_2

    goto :goto_0

    :cond_2
    move-object v1, v2

    goto :goto_0

    :cond_3
    return-object v1
.end method

.method public getTypefaces()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/graphics/Typeface;",
            ">;"
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    .line 188
    iget-object v1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "TypeFamily{familyName="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->familyName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", typefaces="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/graphics/TypeFamily;->typefaces:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
