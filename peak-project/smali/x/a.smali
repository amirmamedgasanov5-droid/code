.class public final Lx/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/B;


# instance fields
.field public final I:Landroid/media/Image;

.field public final J:[Lq/p;

.field public final K:Lx/f;


# direct methods
.method public constructor <init>(Landroid/media/Image;)V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx/a;->I:Landroid/media/Image;

    invoke-virtual {p1}, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    array-length v2, v0

    new-array v2, v2, [Lq/p;

    iput-object v2, p0, Lx/a;->J:[Lq/p;

    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lx/a;->J:[Lq/p;

    new-instance v3, Lq/p;

    aget-object v4, v0, v1

    invoke-direct {v3, v4}, Lq/p;-><init>(Ljava/lang/Object;)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-array v0, v1, [Lq/p;

    iput-object v0, p0, Lx/a;->J:[Lq/p;

    :cond_1
    sget-object v2, Lz/d0;->b:Lz/d0;

    invoke-virtual {p1}, Landroid/media/Image;->getTimestamp()J

    move-result-wide v3

    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    new-instance p1, Lx/f;

    const/4 v5, 0x0

    move-object v1, p1

    invoke-direct/range {v1 .. v6}, Lx/f;-><init>(Lz/d0;JILandroid/graphics/Matrix;)V

    iput-object p1, p0, Lx/a;->K:Lx/f;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget-object v0, p0, Lx/a;->I:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->getWidth()I

    move-result v0

    return v0
.end method

.method public final b()I
    .locals 1

    iget-object v0, p0, Lx/a;->I:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->getHeight()I

    move-result v0

    return v0
.end method

.method public final close()V
    .locals 1

    iget-object v0, p0, Lx/a;->I:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->close()V

    return-void
.end method

.method public final e()[Lq/p;
    .locals 1

    iget-object v0, p0, Lx/a;->J:[Lq/p;

    return-object v0
.end method

.method public final j()Lx/A;
    .locals 1

    iget-object v0, p0, Lx/a;->K:Lx/f;

    return-object v0
.end method

.method public final v()Landroid/media/Image;
    .locals 1

    iget-object v0, p0, Lx/a;->I:Landroid/media/Image;

    return-object v0
.end method

.method public final w()I
    .locals 1

    iget-object v0, p0, Lx/a;->I:Landroid/media/Image;

    invoke-virtual {v0}, Landroid/media/Image;->getFormat()I

    move-result v0

    return v0
.end method
