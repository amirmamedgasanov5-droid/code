.class final Lcom/mta/tehreer/graphics/GlyphStrike;
.super Ljava/lang/Object;
.source "GlyphStrike.java"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public pixelHeight:I

.field public pixelWidth:I

.field public skewX:I

.field public typeface:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clone()Lcom/mta/tehreer/graphics/GlyphStrike;
    .locals 1

    .line 31
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/graphics/GlyphStrike;
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 33
    :catch_0
    new-instance v0, Ljava/lang/RuntimeException;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lcom/mta/tehreer/graphics/GlyphStrike;->clone()Lcom/mta/tehreer/graphics/GlyphStrike;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eq p0, p1, :cond_4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    .line 40
    instance-of v1, p1, Lcom/mta/tehreer/graphics/GlyphStrike;

    if-nez v1, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    check-cast p1, Lcom/mta/tehreer/graphics/GlyphStrike;

    .line 45
    iget-object v1, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-nez v1, :cond_1

    iget-object v1, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget v1, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelWidth:I

    iget v2, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelWidth:I

    if-ne v1, v2, :cond_3

    iget v1, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelHeight:I

    iget v2, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelHeight:I

    if-ne v1, v2, :cond_3

    iget v1, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->skewX:I

    iget p1, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->skewX:I

    if-eq v1, p1, :cond_4

    :cond_3
    :goto_0
    return v0

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public hashCode()I
    .locals 3

    .line 59
    iget-object v0, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/16 v1, 0x1f

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 60
    iget v2, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelWidth:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 61
    iget v2, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelHeight:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    .line 62
    iget v1, p0, Lcom/mta/tehreer/graphics/GlyphStrike;->skewX:I

    add-int/2addr v0, v1

    return v0
.end method
