.class public final Lcom/mta/tehreer/font/VariationAxis;
.super Ljava/lang/Object;
.source "VariationAxis.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/font/VariationAxis$Flags;
    }
.end annotation


# static fields
.field public static final FLAG_HIDDEN_AXIS:I = 0x1


# instance fields
.field private final defaultValue:F

.field private final flags:I

.field private final maxValue:F

.field private final minValue:F

.field private final name:Ljava/lang/String;

.field private final tag:I


# direct methods
.method private constructor <init>(ILjava/lang/String;IFFF)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    iput p1, p0, Lcom/mta/tehreer/font/VariationAxis;->tag:I

    .line 74
    iput-object p2, p0, Lcom/mta/tehreer/font/VariationAxis;->name:Ljava/lang/String;

    .line 75
    iput p3, p0, Lcom/mta/tehreer/font/VariationAxis;->flags:I

    .line 76
    iput p4, p0, Lcom/mta/tehreer/font/VariationAxis;->defaultValue:F

    .line 77
    iput p5, p0, Lcom/mta/tehreer/font/VariationAxis;->minValue:F

    .line 78
    iput p6, p0, Lcom/mta/tehreer/font/VariationAxis;->maxValue:F

    return-void
.end method

.method public static of(ILjava/lang/String;IFFF)Lcom/mta/tehreer/font/VariationAxis;
    .locals 8

    const-string v0, "name"

    .line 66
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 68
    new-instance v0, Lcom/mta/tehreer/font/VariationAxis;

    move-object v1, v0

    move v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/mta/tehreer/font/VariationAxis;-><init>(ILjava/lang/String;IFFF)V

    return-object v0
.end method


# virtual methods
.method public defaultValue()F
    .locals 1

    .line 114
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->defaultValue:F

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 140
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 144
    :cond_1
    check-cast p1, Lcom/mta/tehreer/font/VariationAxis;

    .line 146
    iget v2, p0, Lcom/mta/tehreer/font/VariationAxis;->tag:I

    iget v3, p1, Lcom/mta/tehreer/font/VariationAxis;->tag:I

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lcom/mta/tehreer/font/VariationAxis;->name:Ljava/lang/String;

    iget-object v3, p1, Lcom/mta/tehreer/font/VariationAxis;->name:Ljava/lang/String;

    .line 147
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/mta/tehreer/font/VariationAxis;->flags:I

    iget v3, p1, Lcom/mta/tehreer/font/VariationAxis;->flags:I

    if-ne v2, v3, :cond_2

    iget v2, p1, Lcom/mta/tehreer/font/VariationAxis;->defaultValue:F

    iget v3, p0, Lcom/mta/tehreer/font/VariationAxis;->defaultValue:F

    .line 149
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-nez v2, :cond_2

    iget v2, p1, Lcom/mta/tehreer/font/VariationAxis;->minValue:F

    iget v3, p0, Lcom/mta/tehreer/font/VariationAxis;->minValue:F

    .line 150
    invoke-static {v2, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v2

    if-nez v2, :cond_2

    iget p1, p1, Lcom/mta/tehreer/font/VariationAxis;->maxValue:F

    iget v2, p0, Lcom/mta/tehreer/font/VariationAxis;->maxValue:F

    .line 151
    invoke-static {p1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public flags()I
    .locals 1

    .line 105
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->flags:I

    return v0
.end method

.method public hashCode()I
    .locals 2

    .line 156
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->tag:I

    mul-int/lit8 v0, v0, 0x1f

    .line 157
    iget-object v1, p0, Lcom/mta/tehreer/font/VariationAxis;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 158
    iget v1, p0, Lcom/mta/tehreer/font/VariationAxis;->flags:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 159
    iget v1, p0, Lcom/mta/tehreer/font/VariationAxis;->defaultValue:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 160
    iget v1, p0, Lcom/mta/tehreer/font/VariationAxis;->minValue:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 161
    iget v1, p0, Lcom/mta/tehreer/font/VariationAxis;->maxValue:F

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public maxValue()F
    .locals 1

    .line 132
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->maxValue:F

    return v0
.end method

.method public minValue()F
    .locals 1

    .line 123
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->minValue:F

    return v0
.end method

.method public name()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mta/tehreer/font/VariationAxis;->name:Ljava/lang/String;

    return-object v0
.end method

.method public tag()I
    .locals 1

    .line 87
    iget v0, p0, Lcom/mta/tehreer/font/VariationAxis;->tag:I

    return v0
.end method
