.class Lcom/mta/tehreer/graphics/GlyphCache$Segment;
.super Lcom/mta/tehreer/internal/util/LruCache$Segment;
.source "GlyphCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/graphics/GlyphCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Segment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/mta/tehreer/internal/util/LruCache$Segment<",
        "Ljava/lang/Integer;",
        "Lcom/mta/tehreer/graphics/Glyph;",
        ">;"
    }
.end annotation


# static fields
.field private static final ESTIMATED_OVERHEAD:I = 0x40


# instance fields
.field public final rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/internal/util/LruCache;Lcom/mta/tehreer/graphics/GlyphRasterizer;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/mta/tehreer/internal/util/LruCache$Segment;-><init>(Lcom/mta/tehreer/internal/util/LruCache;)V

    .line 56
    iput-object p2, p0, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    return-void
.end method


# virtual methods
.method protected sizeOf(Ljava/lang/Integer;Lcom/mta/tehreer/graphics/Glyph;)I
    .locals 0

    .line 61
    invoke-virtual {p2}, Lcom/mta/tehreer/graphics/Glyph;->bitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    mul-int p2, p2, p1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    add-int/lit8 p2, p2, 0x40

    return p2
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 30
    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lcom/mta/tehreer/graphics/Glyph;

    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->sizeOf(Ljava/lang/Integer;Lcom/mta/tehreer/graphics/Glyph;)I

    move-result p1

    return p1
.end method
