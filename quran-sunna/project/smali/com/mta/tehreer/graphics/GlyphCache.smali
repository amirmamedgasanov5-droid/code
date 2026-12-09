.class Lcom/mta/tehreer/graphics/GlyphCache;
.super Lcom/mta/tehreer/internal/util/LruCache;
.source "GlyphCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/graphics/GlyphCache$Holder;,
        Lcom/mta/tehreer/graphics/GlyphCache$Segment;
    }
.end annotation


# instance fields
.field private segments:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Lcom/mta/tehreer/graphics/GlyphStrike;",
            "Lcom/mta/tehreer/graphics/GlyphCache$Segment;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lcom/mta/tehreer/internal/util/LruCache;-><init>(I)V

    .line 85
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/mta/tehreer/graphics/GlyphCache;->segments:Ljava/util/HashMap;

    return-void
.end method

.method public static getInstance()Lcom/mta/tehreer/graphics/GlyphCache;
    .locals 1

    .line 82
    invoke-static {}, Lcom/mta/tehreer/graphics/GlyphCache$Holder;->access$000()Lcom/mta/tehreer/graphics/GlyphCache;

    move-result-object v0

    return-object v0
.end method

.method private unsafeGetSegment(Lcom/mta/tehreer/graphics/GlyphStrike;)Lcom/mta/tehreer/graphics/GlyphCache$Segment;
    .locals 2

    .line 103
    iget-object v0, p0, Lcom/mta/tehreer/graphics/GlyphCache;->segments:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    if-nez v0, :cond_0

    .line 105
    new-instance v0, Lcom/mta/tehreer/graphics/GlyphRasterizer;

    invoke-direct {v0, p1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;-><init>(Lcom/mta/tehreer/graphics/GlyphStrike;)V

    .line 106
    new-instance v1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    invoke-direct {v1, p0, v0}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;-><init>(Lcom/mta/tehreer/internal/util/LruCache;Lcom/mta/tehreer/graphics/GlyphRasterizer;)V

    .line 107
    iget-object v0, p0, Lcom/mta/tehreer/graphics/GlyphCache;->segments:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/mta/tehreer/graphics/GlyphStrike;->clone()Lcom/mta/tehreer/graphics/GlyphStrike;

    move-result-object p1

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    :cond_0
    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 2

    .line 93
    invoke-super {p0}, Lcom/mta/tehreer/internal/util/LruCache;->clear()V

    .line 96
    iget-object v0, p0, Lcom/mta/tehreer/graphics/GlyphCache;->segments:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 97
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    iget-object v1, v1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->dispose()V

    goto :goto_0

    .line 99
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/graphics/GlyphCache;->segments:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method public getGlyphPath(Lcom/mta/tehreer/graphics/GlyphStrike;I)Landroid/graphics/Path;
    .locals 2

    .line 172
    monitor-enter p0

    .line 173
    :try_start_0
    invoke-direct {p0, p1}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetSegment(Lcom/mta/tehreer/graphics/GlyphStrike;)Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    move-result-object p1

    .line 174
    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetGlyph(Lcom/mta/tehreer/graphics/GlyphCache$Segment;I)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object v0

    .line 175
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 177
    monitor-enter v0

    .line 178
    :try_start_1
    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Glyph;->path()Landroid/graphics/Path;

    move-result-object v1

    if-nez v1, :cond_0

    .line 179
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->remove(Ljava/lang/Object;)V

    .line 181
    iget-object v1, p1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    invoke-virtual {v1, v0}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->loadPath(Lcom/mta/tehreer/graphics/Glyph;)V

    .line 182
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 184
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 186
    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Glyph;->path()Landroid/graphics/Path;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 184
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 175
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public getMaskGlyph(Lcom/mta/tehreer/graphics/GlyphStrike;I)Lcom/mta/tehreer/graphics/Glyph;
    .locals 2

    .line 127
    monitor-enter p0

    .line 128
    :try_start_0
    invoke-direct {p0, p1}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetSegment(Lcom/mta/tehreer/graphics/GlyphStrike;)Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    move-result-object p1

    .line 129
    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetGlyph(Lcom/mta/tehreer/graphics/GlyphCache$Segment;I)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object v0

    .line 130
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 132
    monitor-enter v0

    .line 133
    :try_start_1
    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Glyph;->bitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_0

    .line 134
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->remove(Ljava/lang/Object;)V

    .line 136
    iget-object v1, p1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    invoke-virtual {v1, v0}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->loadBitmap(Lcom/mta/tehreer/graphics/Glyph;)V

    .line 137
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2, v0}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 139
    :cond_0
    monitor-exit v0

    return-object v0

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 130
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public getMaskGlyph(Lcom/mta/tehreer/graphics/GlyphStrike;IIIII)Lcom/mta/tehreer/graphics/Glyph;
    .locals 6

    .line 150
    monitor-enter p0

    .line 151
    :try_start_0
    invoke-direct {p0, p1}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetSegment(Lcom/mta/tehreer/graphics/GlyphStrike;)Lcom/mta/tehreer/graphics/GlyphCache$Segment;

    move-result-object p1

    .line 152
    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/graphics/GlyphCache;->unsafeGetGlyph(Lcom/mta/tehreer/graphics/GlyphCache$Segment;I)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object v1

    .line 153
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 155
    monitor-enter v1

    .line 156
    :try_start_1
    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/Glyph;->containsOutline()Z

    move-result v0

    if-nez v0, :cond_0

    .line 157
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->remove(Ljava/lang/Object;)V

    .line 159
    iget-object v0, p1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    invoke-virtual {v0, v1}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->loadOutline(Lcom/mta/tehreer/graphics/Glyph;)V

    .line 160
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->put(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 162
    :cond_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    iget-object v0, p1, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->rasterizer:Lcom/mta/tehreer/graphics/GlyphRasterizer;

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    invoke-virtual/range {v0 .. v5}, Lcom/mta/tehreer/graphics/GlyphRasterizer;->strokeGlyph(Lcom/mta/tehreer/graphics/Glyph;IIII)Lcom/mta/tehreer/graphics/Glyph;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    .line 162
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    .line 153
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public unsafeGetGlyph(Lcom/mta/tehreer/graphics/GlyphCache$Segment;I)Lcom/mta/tehreer/graphics/Glyph;
    .locals 1

    .line 114
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/mta/tehreer/graphics/GlyphCache$Segment;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/graphics/Glyph;

    if-nez p1, :cond_0

    .line 116
    new-instance p1, Lcom/mta/tehreer/graphics/Glyph;

    invoke-direct {p1, p2}, Lcom/mta/tehreer/graphics/Glyph;-><init>(I)V

    :cond_0
    return-object p1
.end method
