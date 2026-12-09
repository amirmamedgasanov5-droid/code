.class public abstract Lo4/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LJ2/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LJ2/f;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LJ2/f;-><init>(I)V

    sput-object v0, Lo4/c;->a:LJ2/f;

    return-void
.end method

.method public static a(Ljava/util/List;)Landroid/graphics/Rect;
    .locals 6

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/high16 v0, -0x80000000

    const v1, 0x7fffffff

    move v2, v1

    move v3, v2

    move v1, v0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Point;

    iget v5, v4, Landroid/graphics/Point;->x:I

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v5, v4, Landroid/graphics/Point;->x:I

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    iget v5, v4, Landroid/graphics/Point;->y:I

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v4, v4, Landroid/graphics/Point;->y:I

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    goto :goto_0

    :cond_0
    new-instance p0, Landroid/graphics/Rect;

    invoke-direct {p0, v2, v3, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public static b(LP3/I0;)Ljava/util/List;
    .locals 15

    const/4 v0, 0x4

    new-array v0, v0, [Landroid/graphics/Point;

    iget v1, p0, LP3/I0;->M:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iget v3, p0, LP3/I0;->M:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    new-instance v5, Landroid/graphics/Point;

    iget v6, p0, LP3/I0;->I:I

    iget v7, p0, LP3/I0;->J:I

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    const/4 v8, 0x0

    aput-object v5, v0, v8

    new-instance v5, Landroid/graphics/Point;

    int-to-double v9, v6

    iget v6, p0, LP3/I0;->K:I

    int-to-double v11, v6

    mul-double v13, v11, v3

    int-to-double v6, v7

    mul-double/2addr v11, v1

    add-double/2addr v11, v6

    add-double/2addr v9, v13

    double-to-int v6, v9

    double-to-int v7, v11

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    const/4 v6, 0x1

    aput-object v5, v0, v6

    new-instance v7, Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    int-to-double v9, v5

    iget p0, p0, LP3/I0;->L:I

    int-to-double v11, p0

    mul-double/2addr v11, v1

    aget-object v1, v0, v6

    iget v1, v1, Landroid/graphics/Point;->y:I

    int-to-double v1, v1

    int-to-double v13, p0

    mul-double/2addr v13, v3

    add-double/2addr v13, v1

    sub-double/2addr v9, v11

    double-to-int p0, v9

    double-to-int v1, v13

    invoke-direct {v7, p0, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 p0, 0x2

    aput-object v7, v0, p0

    new-instance v1, Landroid/graphics/Point;

    aget-object v2, v0, v8

    iget v3, v2, Landroid/graphics/Point;->x:I

    aget-object p0, v0, p0

    iget v4, p0, Landroid/graphics/Point;->x:I

    aget-object v5, v0, v6

    iget v6, v5, Landroid/graphics/Point;->x:I

    sub-int/2addr v4, v6

    add-int/2addr v4, v3

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    iget v3, v5, Landroid/graphics/Point;->y:I

    sub-int/2addr p0, v3

    add-int/2addr p0, v2

    invoke-direct {v1, v4, p0}, Landroid/graphics/Point;-><init>(II)V

    const/4 p0, 0x3

    aput-object v1, v0, p0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
