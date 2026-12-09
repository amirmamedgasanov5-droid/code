.class final Lcom/mta/tehreer/graphics/GlyphRasterizer;
.super Ljava/lang/Object;
.source "GlyphRasterizer.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# static fields
.field public static final LINECAP_BUTT:I = 0x0

.field public static final LINECAP_ROUND:I = 0x1

.field public static final LINECAP_SQUARE:I = 0x2

.field public static final LINEJOIN_BEVEL:I = 0x1

.field public static final LINEJOIN_MITER:I = 0x2

.field public static final LINEJOIN_MITER_FIXED:I = 0x3

.field public static final LINEJOIN_MITER_VARIABLE:I = 0x2

.field public static final LINEJOIN_ROUND:I


# instance fields
.field nativeRasterizer:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 26
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/graphics/GlyphStrike;)V
    .locals 9

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iget-object v0, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    iget-wide v1, v0, Lcom/mta/tehreer/graphics/Typeface;->nativeTypeface:J

    iget v3, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelWidth:I

    iget v4, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->pixelHeight:I

    iget p1, p1, Lcom/mta/tehreer/graphics/GlyphStrike;->skewX:I

    neg-int v6, p1

    const/high16 v5, 0x10000

    const/4 v7, 0x0

    const/high16 v8, 0x10000

    invoke-static/range {v1 .. v8}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nCreate(JIIIIII)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    return-void
.end method

.method private static native nCreate(JIIIIII)J
.end method

.method private static native nDispose(J)V
.end method

.method private static native nLoadBitmap(JLcom/mta/tehreer/graphics/Glyph;)V
.end method

.method private static native nLoadOutline(JLcom/mta/tehreer/graphics/Glyph;)V
.end method

.method private static native nLoadPath(JLcom/mta/tehreer/graphics/Glyph;)V
.end method

.method private static native nStrokeGlyph(JLcom/mta/tehreer/graphics/Glyph;IIII)Lcom/mta/tehreer/graphics/Glyph;
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 66
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nDispose(J)V

    return-void
.end method

.method loadBitmap(Lcom/mta/tehreer/graphics/Glyph;)V
    .locals 2

    .line 48
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nLoadBitmap(JLcom/mta/tehreer/graphics/Glyph;)V

    return-void
.end method

.method loadOutline(Lcom/mta/tehreer/graphics/Glyph;)V
    .locals 2

    .line 52
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nLoadOutline(JLcom/mta/tehreer/graphics/Glyph;)V

    return-void
.end method

.method loadPath(Lcom/mta/tehreer/graphics/Glyph;)V
    .locals 2

    .line 56
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nLoadPath(JLcom/mta/tehreer/graphics/Glyph;)V

    return-void
.end method

.method strokeGlyph(Lcom/mta/tehreer/graphics/Glyph;IIII)Lcom/mta/tehreer/graphics/Glyph;
    .locals 7

    .line 61
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nativeRasterizer:J

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-static/range {v0 .. v6}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->nStrokeGlyph(JLcom/mta/tehreer/graphics/Glyph;IIII)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object p1

    return-object p1
.end method
