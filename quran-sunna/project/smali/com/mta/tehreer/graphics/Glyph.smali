.class Lcom/mta/tehreer/graphics/Glyph;
.super Ljava/lang/Object;
.source "Glyph.java"


# instance fields
.field private final glyphId:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mLeftSideBearing:I

.field private mPath:Landroid/graphics/Path;

.field private mTopSideBearing:I

.field private nativeOutline:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 29
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/mta/tehreer/graphics/Glyph;->glyphId:I

    return-void
.end method

.method private static native nDisposeOutline(J)V
.end method

.method private ownBitmap(Landroid/graphics/Bitmap;II)V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 80
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 83
    :cond_0
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    .line 84
    iput p2, p0, Lcom/mta/tehreer/graphics/Glyph;->mLeftSideBearing:I

    .line 85
    iput p3, p0, Lcom/mta/tehreer/graphics/Glyph;->mTopSideBearing:I

    return-void
.end method

.method private ownOutline(J)V
    .locals 5

    .line 95
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 96
    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Glyph;->nDisposeOutline(J)V

    .line 99
    :cond_0
    iput-wide p1, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J

    return-void
.end method

.method private ownPath(Landroid/graphics/Path;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lcom/mta/tehreer/graphics/Glyph;->mPath:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public bitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 66
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public bottomSideBearing()I
    .locals 2

    .line 62
    iget v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mTopSideBearing:I

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public containsOutline()Z
    .locals 5

    .line 74
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method protected finalize()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 105
    :try_start_0
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 106
    iget-wide v0, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/graphics/Glyph;->nDisposeOutline(J)V

    .line 107
    iput-wide v2, p0, Lcom/mta/tehreer/graphics/Glyph;->nativeOutline:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 111
    throw v0
.end method

.method public glyphId()I
    .locals 1

    .line 46
    iget v0, p0, Lcom/mta/tehreer/graphics/Glyph;->glyphId:I

    return v0
.end method

.method public leftSideBearing()I
    .locals 1

    .line 50
    iget v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mLeftSideBearing:I

    return v0
.end method

.method public path()Landroid/graphics/Path;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mPath:Landroid/graphics/Path;

    return-object v0
.end method

.method public rightSideBearing()I
    .locals 2

    .line 58
    iget v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mLeftSideBearing:I

    iget-object v1, p0, Lcom/mta/tehreer/graphics/Glyph;->mBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public topSideBearing()I
    .locals 1

    .line 54
    iget v0, p0, Lcom/mta/tehreer/graphics/Glyph;->mTopSideBearing:I

    return v0
.end method
