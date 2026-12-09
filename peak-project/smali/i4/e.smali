.class public abstract Li4/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/io/Serializable;


# direct methods
.method public constructor <init>(LD/j;)V
    .locals 2

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Li4/e;->b:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 16
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Li4/e;->c:Ljava/io/Serializable;

    iput-object p1, p0, Li4/e;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/graphics/Rect;Ljava/util/List;Ljava/lang/String;Landroid/graphics/Matrix;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/e;->a:Ljava/lang/Object;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    if-eqz p5, :cond_0

    .line 2
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 3
    invoke-virtual {p5, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 4
    iget v0, p2, Landroid/graphics/RectF;->left:F

    float-to-int v0, v0

    iget v1, p2, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    iget v2, p2, Landroid/graphics/RectF;->right:F

    float-to-int v2, v2

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    float-to-int p2, p2

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 5
    :cond_0
    iput-object p1, p0, Li4/e;->b:Ljava/lang/Object;

    .line 6
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p1

    new-array p2, p1, [Landroid/graphics/Point;

    const/4 v0, 0x0

    move v1, v0

    .line 7
    :goto_0
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    new-instance v2, Landroid/graphics/Point;

    .line 8
    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Point;

    invoke-direct {v2, v3}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    aput-object v2, p2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-eqz p5, :cond_3

    add-int p3, p1, p1

    .line 9
    new-array p3, p3, [F

    move v1, v0

    :goto_1
    if-ge v1, p1, :cond_2

    .line 10
    aget-object v2, p2, v1

    iget v3, v2, Landroid/graphics/Point;->x:I

    int-to-float v3, v3

    add-int v4, v1, v1

    aput v3, p3, v4

    add-int/lit8 v4, v4, 0x1

    .line 11
    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    aput v2, p3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 12
    :cond_2
    invoke-virtual {p5, p3}, Landroid/graphics/Matrix;->mapPoints([F)V

    :goto_2
    if-ge v0, p1, :cond_3

    .line 13
    aget-object p5, p2, v0

    add-int v1, v0, v0

    aget v2, p3, v1

    float-to-int v2, v2

    add-int/lit8 v1, v1, 0x1

    aget v1, p3, v1

    float-to-int v1, v1

    invoke-virtual {p5, v2, v1}, Landroid/graphics/Point;->set(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 14
    :cond_3
    iput-object p4, p0, Li4/e;->c:Ljava/io/Serializable;

    return-void
.end method


# virtual methods
.method public a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Lh4/c;)LT3/j;
    .locals 8

    iget-object v0, p0, Li4/e;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v0, p3, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LT3/j;

    invoke-virtual {v0}, LT3/j;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p1, LT3/j;

    invoke-direct {p1}, LT3/j;-><init>()V

    invoke-virtual {p1}, LT3/j;->h()V

    return-object p1

    :cond_0
    new-instance v3, Lq3/i;

    const/16 v0, 0xa

    invoke-direct {v3, v0}, Lq3/i;-><init>(I)V

    new-instance v6, LT3/e;

    iget-object v0, v3, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lh4/c;

    invoke-direct {v6, v0}, LT3/e;-><init>(Lh4/c;)V

    new-instance v7, Li4/o;

    invoke-direct {v7, p1, p3, v3, v6}, Li4/o;-><init>(Ljava/util/concurrent/Executor;Lh4/c;Lq3/i;LT3/e;)V

    new-instance p1, Li4/p;

    move-object v0, p1

    move-object v1, p0

    move-object v2, p3

    move-object v4, p2

    move-object v5, v6

    invoke-direct/range {v0 .. v5}, Li4/p;-><init>(Li4/e;Lh4/c;Lq3/i;Ljava/util/concurrent/Callable;LT3/e;)V

    iget-object p2, p0, Li4/e;->a:Ljava/lang/Object;

    check-cast p2, LD/j;

    invoke-virtual {p2, p1, v7}, LD/j;->i(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object p1, v6, LT3/e;->a:LT3/j;

    return-object p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method
