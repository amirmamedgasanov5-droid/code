.class public final Lx/y;
.super Lx/X;
.source "SourceFile"


# static fields
.field public static final v:Lx/x;


# instance fields
.field public final m:I

.field public final n:Ljava/util/concurrent/atomic/AtomicReference;

.field public final o:I

.field public final p:I

.field public q:Landroid/util/Rational;

.field public r:Lz/W;

.field public s:LP3/j5;

.field public t:Ly/o;

.field public final u:Lx/w;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lx/x;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lx/y;->v:Lx/x;

    return-void
.end method

.method public constructor <init>(Lz/E;)V
    .locals 2

    invoke-direct {p0, p1}, Lx/X;-><init>(Lz/g0;)V

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 p1, -0x1

    iput p1, p0, Lx/y;->p:I

    iput-object v0, p0, Lx/y;->q:Landroid/util/Rational;

    new-instance p1, Lx/w;

    invoke-direct {p1, p0}, Lx/w;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lx/y;->u:Lx/w;

    iget-object p1, p0, Lx/X;->f:Lz/g0;

    check-cast p1, Lz/E;

    sget-object v0, Lz/E;->J:Lz/c;

    invoke-interface {p1, v0}, Lz/T;->f(Lz/c;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lx/y;->m:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput v0, p0, Lx/y;->m:I

    :goto_0
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lz/E;->P:Lz/c;

    invoke-interface {p1, v1, v0}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lx/y;->o:I

    return-void
.end method

.method public static B(ILjava/util/List;)Z
    .locals 2

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final A()I
    .locals 4

    iget-object v0, p0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lx/y;->p:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/E;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lz/E;->K:Lz/c;

    invoke-interface {v1, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_0
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final C()V
    .locals 3

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    invoke-interface {v0}, Lz/s;->m()Lz/n;

    move-result-object v0

    const/4 v1, 0x0

    sget-object v2, Lz/n;->k:Lz/c;

    invoke-interface {v0, v2, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0
.end method

.method public final D(Ljava/util/concurrent/Executor;LV2/x0;)V
    .locals 15

    move-object v0, p0

    move-object/from16 v3, p2

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    if-eq v1, v2, :cond_0

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v1

    new-instance v2, LH/i;

    const/16 v4, 0x9

    move-object/from16 v5, p1

    invoke-direct {v2, p0, v5, v3, v4}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v1, v2}, LB/f;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    move-object/from16 v5, p1

    invoke-static {}, LE3/h;->a()V

    const-string v1, "ImageCapture"

    const-string v2, "takePictureInternal"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    new-instance v1, Lx/z;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Not bound to a valid Camera ["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "]"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, v3, LV2/x0;->a:LU4/g;

    invoke-virtual {v1}, LU4/g;->u()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v1, v2}, LU4/g;->y(Ljava/lang/Object;)V

    goto/16 :goto_9

    :cond_1
    iget-object v10, v0, Lx/y;->t:Ly/o;

    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, v0, Lx/X;->i:Landroid/graphics/Rect;

    iget-object v6, v0, Lx/X;->g:Lz/f;

    if-eqz v6, :cond_2

    iget-object v6, v6, Lz/f;->a:Landroid/util/Size;

    goto :goto_0

    :cond_2
    move-object v6, v2

    :goto_0
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-eqz v4, :cond_3

    goto/16 :goto_5

    :cond_3
    iget-object v4, v0, Lx/y;->q:Landroid/util/Rational;

    if-eqz v4, :cond_7

    invoke-virtual {v4}, Landroid/util/Rational;->floatValue()F

    move-result v9

    const/4 v11, 0x0

    cmpl-float v9, v9, v11

    if-lez v9, :cond_7

    invoke-virtual {v4}, Landroid/util/Rational;->isNaN()Z

    move-result v4

    if-nez v4, :cond_7

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v4, v8}, Lx/X;->g(Lz/s;Z)I

    move-result v4

    new-instance v9, Landroid/util/Rational;

    iget-object v12, v0, Lx/y;->q:Landroid/util/Rational;

    invoke-virtual {v12}, Landroid/util/Rational;->getDenominator()I

    move-result v12

    iget-object v13, v0, Lx/y;->q:Landroid/util/Rational;

    invoke-virtual {v13}, Landroid/util/Rational;->getNumerator()I

    move-result v13

    invoke-direct {v9, v12, v13}, Landroid/util/Rational;-><init>(II)V

    invoke-static {v4}, LA/r;->b(I)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    iget-object v9, v0, Lx/y;->q:Landroid/util/Rational;

    :goto_1
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/util/Rational;->floatValue()F

    move-result v4

    cmpl-float v4, v4, v11

    if-lez v4, :cond_6

    invoke-virtual {v9}, Landroid/util/Rational;->isNaN()Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v4

    int-to-float v6, v2

    int-to-float v11, v4

    div-float v12, v6, v11

    invoke-virtual {v9}, Landroid/util/Rational;->getNumerator()I

    move-result v13

    invoke-virtual {v9}, Landroid/util/Rational;->getDenominator()I

    move-result v14

    invoke-virtual {v9}, Landroid/util/Rational;->floatValue()F

    move-result v9

    cmpl-float v9, v9, v12

    if-lez v9, :cond_5

    int-to-float v9, v13

    div-float/2addr v6, v9

    int-to-float v9, v14

    mul-float/2addr v6, v9

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    sub-int/2addr v4, v6

    div-int/2addr v4, v7

    move v9, v6

    move v6, v2

    move v2, v8

    goto :goto_2

    :cond_5
    int-to-float v6, v14

    div-float/2addr v11, v6

    int-to-float v6, v13

    mul-float/2addr v11, v6

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v6

    sub-int/2addr v2, v6

    div-int/2addr v2, v7

    move v9, v4

    move v4, v8

    :goto_2
    new-instance v11, Landroid/graphics/Rect;

    add-int/2addr v6, v2

    add-int/2addr v9, v4

    invoke-direct {v11, v2, v4, v6, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v2, v11

    goto :goto_3

    :cond_6
    const-string v4, "ImageUtil"

    const-string v6, "Invalid view ratio."

    invoke-static {v4, v6}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    move-object v4, v2

    goto :goto_5

    :cond_7
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    invoke-direct {v2, v8, v8, v4, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_4

    :goto_5
    iget-object v6, v0, Lx/X;->j:Landroid/graphics/Matrix;

    invoke-virtual {p0, v1, v8}, Lx/X;->g(Lz/s;Z)I

    move-result v8

    iget-object v1, v0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/E;

    sget-object v2, Lz/E;->Q:Lz/c;

    invoke-interface {v1, v2}, Lz/T;->f(Lz/c;)Z

    move-result v9

    if-eqz v9, :cond_8

    invoke-interface {v1, v2}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_6
    move v7, v1

    goto :goto_8

    :cond_8
    iget v1, v0, Lx/y;->m:I

    if-eqz v1, :cond_b

    const/4 v2, 0x1

    if-eq v1, v2, :cond_a

    if-ne v1, v7, :cond_9

    goto :goto_7

    :cond_9
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "CaptureMode "

    const-string v4, " is invalid"

    invoke-static {v3, v1, v4}, Lq/q;->b(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_a
    :goto_7
    const/16 v1, 0x5f

    goto :goto_6

    :cond_b
    const/16 v1, 0x64

    goto :goto_6

    :goto_8
    iget-object v1, v0, Lx/y;->r:Lz/W;

    iget-object v1, v1, Lz/V;->f:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v9

    new-instance v11, Ly/f;

    iget v12, v0, Lx/y;->m:I

    move-object v1, v11

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v5, v6

    move v6, v8

    move v8, v12

    invoke-direct/range {v1 .. v9}, Ly/f;-><init>(Ljava/util/concurrent/Executor;LV2/x0;Landroid/graphics/Rect;Landroid/graphics/Matrix;IIILjava/util/List;)V

    invoke-static {}, LE3/h;->a()V

    iget-object v1, v10, Ly/o;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v11}, Ljava/util/ArrayDeque;->offer(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Ly/o;->b()V

    :cond_c
    :goto_9
    return-void
.end method

.method public final E()V
    .locals 3

    iget-object v0, p0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lx/X;->c()Lz/p;

    move-result-object v1

    invoke-virtual {p0}, Lx/y;->A()I

    move-result v2

    invoke-interface {v1, v2}, Lz/p;->d(I)V

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final e(ZLz/j0;)Lz/g0;
    .locals 3

    sget-object v0, Lx/y;->v:Lx/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lx/x;->a:Lz/E;

    invoke-interface {v0}, Lz/g0;->l()Lz/i0;

    move-result-object v1

    iget v2, p0, Lx/y;->m:I

    invoke-interface {p2, v1, v2}, Lz/j0;->a(Lz/i0;I)Lz/A;

    move-result-object p2

    if-eqz p1, :cond_0

    invoke-static {p2, v0}, Lz/A;->y(Lz/A;Lz/A;)Lz/P;

    move-result-object p2

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p2}, Lx/y;->i(Lz/A;)Lz/f0;

    move-result-object p1

    check-cast p1, Lq/p;

    new-instance p2, Lz/E;

    iget-object p1, p1, Lq/p;->I:Ljava/lang/Object;

    check-cast p1, Lz/N;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    invoke-direct {p2, p1}, Lz/E;-><init>(Lz/P;)V

    move-object p1, p2

    :goto_0
    return-object p1
.end method

.method public final h()Ljava/util/HashSet;
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final i(Lz/A;)Lz/f0;
    .locals 1

    new-instance v0, Lq/p;

    invoke-static {p1}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object p1

    invoke-direct {v0, p1}, Lq/p;-><init>(Lz/N;)V

    return-object v0
.end method

.method public final n()V
    .locals 2

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    const-string v1, "Attached camera cannot be null"

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final o()V
    .locals 0

    invoke-virtual {p0}, Lx/y;->E()V

    return-void
.end method

.method public final p(Lz/q;Lz/f0;)Lz/g0;
    .locals 6

    invoke-interface {p1}, Lz/q;->c()Lq/p;

    move-result-object p1

    const-class v0, LE/g;

    invoke-virtual {p1, v0}, Lq/p;->A(Ljava/lang/Class;)Z

    move-result p1

    const-string v0, "ImageCapture"

    if-eqz p1, :cond_2

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object v1

    sget-object v2, Lz/E;->O:Lz/c;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v1, Lz/P;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {v1, v2}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {p1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Device quirk suggests software JPEG encoder, but it has been explicitly disabled."

    invoke-static {v0, p1}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x4

    invoke-static {p1, v0}, LP3/c5;->d(ILjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "Requesting software JPEG due to device quirk."

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v1, Lz/E;->O:Lz/c;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast p1, Lz/N;

    invoke-virtual {p1, v1, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_2
    :goto_0
    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lz/E;->O:Lz/c;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object v4, p1

    check-cast v4, Lz/P;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    invoke-virtual {v4, v2}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    invoke-virtual {v1, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const/16 v3, 0x100

    const/4 v5, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Lx/y;->C()V

    sget-object v1, Lz/E;->M:Lz/c;

    :try_start_2
    invoke-virtual {v4, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    :catch_2
    move-object v1, v2

    :goto_1
    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v3, :cond_3

    const-string v1, "Software JPEG cannot be used with non-JPEG output buffer format."

    invoke-static {v0, v1}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    const/4 v5, 0x1

    :goto_2
    if-nez v5, :cond_4

    const-string v1, "Unable to support software JPEG. Disabling."

    invoke-static {v0, v1}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lz/E;->O:Lz/c;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    check-cast p1, Lz/N;

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_4
    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v0, Lz/E;->M:Lz/c;

    check-cast p1, Lz/P;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3
    invoke-virtual {p1, v0}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_3

    :catch_3
    move-object p1, v2

    :goto_3
    check-cast p1, Ljava/lang/Integer;

    const/16 v0, 0x23

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lx/y;->C()V

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object v1

    sget-object v2, Lz/F;->m:Lz/c;

    if-eqz v5, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_4
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast v1, Lz/N;

    invoke-virtual {v1, v2, p1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_5

    :cond_6
    if-eqz v5, :cond_7

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v1, Lz/F;->m:Lz/c;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast p1, Lz/N;

    invoke-virtual {p1, v1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_5

    :cond_7
    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v1, Lz/G;->v:Lz/c;

    check-cast p1, Lz/P;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_4
    invoke-virtual {p1, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_8

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v0, Lz/F;->m:Lz/c;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast p1, Lz/N;

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_5

    :cond_8
    invoke-static {v3, v2}, Lx/y;->B(ILjava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v0, Lz/F;->m:Lz/c;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast p1, Lz/N;

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_5

    :cond_9
    invoke-static {v0, v2}, Lx/y;->B(ILjava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v1, Lz/F;->m:Lz/c;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    check-cast p1, Lz/N;

    invoke-virtual {p1, v1, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_a
    :goto_5
    invoke-interface {p2}, Lz/f0;->s()Lz/g0;

    move-result-object p1

    return-object p1
.end method

.method public final r()V
    .locals 1

    iget-object v0, p0, Lx/y;->t:Ly/o;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ly/o;->a()V

    :cond_0
    return-void
.end method

.method public final s(Lp/b;)Lz/f;
    .locals 1

    iget-object v0, p0, Lx/y;->r:Lz/W;

    invoke-virtual {v0, p1}, Lz/W;->a(Lp/b;)V

    iget-object v0, p0, Lx/y;->r:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    iget-object v0, p0, Lx/X;->g:Lz/f;

    invoke-virtual {v0}, Lz/f;->a()LI0/a;

    move-result-object v0

    iput-object p1, v0, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v0}, LI0/a;->e()Lz/f;

    move-result-object p1

    return-object p1
.end method

.method public final t(Lz/f;)Lz/f;
    .locals 2

    invoke-virtual {p0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/E;

    invoke-virtual {p0, v0, v1, p1}, Lx/y;->z(Ljava/lang/String;Lz/E;Lz/f;)Lz/W;

    move-result-object v0

    iput-object v0, p0, Lx/y;->r:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    const/4 v0, 0x1

    iput v0, p0, Lx/X;->c:I

    invoke-virtual {p0}, Lx/X;->m()V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lx/X;->f()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImageCapture:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()V
    .locals 1

    iget-object v0, p0, Lx/y;->t:Ly/o;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ly/o;->a()V

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lx/y;->y(Z)V

    return-void
.end method

.method public final y(Z)V
    .locals 2

    const-string v0, "ImageCapture"

    const-string v1, "clearPipeline"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, Lx/y;->s:LP3/j5;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LP3/j5;->d()V

    iput-object v1, p0, Lx/y;->s:LP3/j5;

    :cond_0
    if-nez p1, :cond_1

    iget-object p1, p0, Lx/y;->t:Ly/o;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ly/o;->a()V

    iput-object v1, p0, Lx/y;->t:Ly/o;

    :cond_1
    return-void
.end method

.method public final z(Ljava/lang/String;Lz/E;Lz/f;)Lz/W;
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v0, p2

    move-object/from16 v5, p3

    invoke-static {}, LE3/h;->a()V

    const-string v1, "ImageCapture"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createPipeline(cameraId: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v3, p1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", streamSpec: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ")"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v5, Lz/f;->a:Landroid/util/Size;

    invoke-virtual/range {p0 .. p0}, Lx/X;->b()Lz/s;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Lz/s;->e()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual/range {p0 .. p0}, Lx/y;->C()V

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    :goto_0
    iget-object v8, v7, Lx/y;->s:LP3/j5;

    if-eqz v8, :cond_1

    const/4 v8, 0x0

    invoke-static {v8, v2}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v8, v7, Lx/y;->s:LP3/j5;

    invoke-virtual {v8}, LP3/j5;->d()V

    :cond_1
    new-instance v15, LP3/j5;

    invoke-direct {v15}, Ljava/lang/Object;-><init>()V

    invoke-static {}, LE3/h;->a()V

    iput-object v0, v15, LP3/j5;->I:Ljava/lang/Object;

    sget-object v8, Lz/g0;->B:Lz/c;

    const/4 v9, 0x0

    invoke-interface {v0, v8, v9}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lq/y;

    if-eqz v8, :cond_d

    new-instance v10, Lz/w;

    invoke-direct {v10}, Lz/w;-><init>()V

    invoke-virtual {v8, v0, v10}, Lq/y;->a(Lz/E;Lz/w;)V

    invoke-virtual {v10}, Lz/w;->d()Lz/x;

    move-result-object v8

    iput-object v8, v15, LP3/j5;->J:Ljava/lang/Object;

    new-instance v14, LK/d;

    const/4 v8, 0x7

    invoke-direct {v14, v8}, LK/d;-><init>(I)V

    iput-object v14, v15, LP3/j5;->K:Ljava/lang/Object;

    new-instance v13, Ly/h;

    const/4 v8, 0x3

    invoke-direct {v13, v8}, Ly/h;-><init>(I)V

    iput-object v13, v15, LP3/j5;->L:Ljava/lang/Object;

    new-instance v12, Ly/i;

    invoke-static {}, LO3/m;->b()LB/h;

    move-result-object v8

    sget-object v10, LD/i;->a:Lz/c;

    invoke-interface {v0, v10, v8}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/concurrent/Executor;

    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {v12, v8}, Ly/i;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v12, v15, LP3/j5;->M:Ljava/lang/Object;

    invoke-virtual/range {p2 .. p2}, Lz/E;->v()I

    move-result v11

    sget-object v8, Lz/E;->M:Lz/c;

    invoke-interface {v0, v8, v9}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    :goto_1
    move v10, v8

    goto :goto_2

    :cond_2
    const/16 v8, 0x100

    goto :goto_1

    :goto_2
    sget-object v8, Lz/E;->N:Lz/c;

    invoke-interface {v0, v8, v9}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_c

    new-instance v9, Ly/a;

    new-instance v8, LH/l;

    invoke-direct {v8}, LH/l;-><init>()V

    new-instance v4, LH/l;

    invoke-direct {v4}, LH/l;-><init>()V

    move-object/from16 v16, v8

    move-object v8, v9

    move-object v6, v9

    move-object v9, v1

    move/from16 v17, v10

    move v10, v11

    move v3, v11

    move/from16 v11, v17

    move-object v0, v12

    move v12, v2

    move-object v5, v13

    move-object/from16 v13, v16

    move-object v7, v14

    move-object v14, v4

    invoke-direct/range {v8 .. v14}, Ly/a;-><init>(Landroid/util/Size;IIZLH/l;LH/l;)V

    iput-object v6, v15, LP3/j5;->N:Ljava/lang/Object;

    iget-object v8, v7, LK/d;->M:Ljava/lang/Object;

    check-cast v8, Ly/a;

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-nez v8, :cond_3

    iget-object v8, v7, LK/d;->K:Ljava/lang/Object;

    check-cast v8, Lx/L;

    if-nez v8, :cond_3

    move v8, v10

    goto :goto_3

    :cond_3
    move v8, v9

    :goto_3
    const-string v11, "CaptureNode does not support recreation yet."

    invoke-static {v11, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object v6, v7, LK/d;->M:Ljava/lang/Object;

    const/4 v8, 0x4

    if-nez v2, :cond_4

    new-instance v2, Lx/E;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v11

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v12

    invoke-direct {v2, v11, v12, v3, v8}, Lx/E;-><init>(IIII)V

    iget-object v8, v2, Lx/E;->J:LJ/e;

    iput-object v8, v6, Ly/a;->a:Lz/i;

    new-instance v8, Ly/g;

    const/4 v11, 0x0

    invoke-direct {v8, v7, v11}, Ly/g;-><init>(LK/d;I)V

    goto :goto_4

    :cond_4
    new-instance v2, Ly/h;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v11

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v12

    invoke-static {v11, v12, v3, v8}, Landroid/media/ImageReader;->newInstance(IIII)Landroid/media/ImageReader;

    move-result-object v8

    new-instance v11, LT3/h;

    invoke-direct {v11, v8}, LT3/h;-><init>(Landroid/media/ImageReader;)V

    invoke-direct {v2, v11}, Ly/h;-><init>(LT3/h;)V

    new-instance v8, LD/d;

    const/4 v11, 0x2

    invoke-direct {v8, v7, v11, v2}, LD/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    :goto_4
    invoke-interface {v2}, Lz/I;->c()Landroid/view/Surface;

    move-result-object v11

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v12, v6, Ly/a;->b:Lx/S;

    if-nez v12, :cond_5

    move v9, v10

    :cond_5
    const-string v10, "The surface is already set."

    invoke-static {v10, v9}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance v9, Lx/S;

    invoke-direct {v9, v11, v1, v3}, Lx/S;-><init>(Landroid/view/Surface;Landroid/util/Size;I)V

    iput-object v9, v6, Ly/a;->b:Lx/S;

    new-instance v1, Lx/L;

    invoke-direct {v1, v2}, Lx/L;-><init>(Lz/I;)V

    iput-object v1, v7, LK/d;->K:Ljava/lang/Object;

    new-instance v1, LC/e;

    const/16 v6, 0x16

    invoke-direct {v1, v6, v7}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v6

    invoke-interface {v2, v1, v6}, Lz/I;->g(Lz/H;Ljava/util/concurrent/Executor;)V

    move-object/from16 v1, v16

    iput-object v8, v1, LH/l;->b:Ljava/lang/Object;

    new-instance v1, Ly/g;

    const/4 v2, 0x1

    invoke-direct {v1, v7, v2}, Ly/g;-><init>(LK/d;I)V

    iput-object v1, v4, LH/l;->b:Ljava/lang/Object;

    new-instance v1, Ly/b;

    new-instance v2, LH/l;

    invoke-direct {v2}, LH/l;-><init>()V

    new-instance v4, LH/l;

    invoke-direct {v4}, LH/l;-><init>()V

    move/from16 v8, v17

    invoke-direct {v1, v2, v4, v3, v8}, Ly/b;-><init>(LH/l;LH/l;II)V

    iput-object v1, v7, LK/d;->L:Ljava/lang/Object;

    new-instance v1, Ly/m;

    const/4 v6, 0x0

    invoke-direct {v1, v5, v6}, Ly/m;-><init>(Ly/h;I)V

    iput-object v1, v2, LH/l;->b:Ljava/lang/Object;

    new-instance v1, Ly/m;

    const/4 v2, 0x1

    invoke-direct {v1, v5, v2}, Ly/m;-><init>(Ly/h;I)V

    iput-object v1, v4, LH/l;->b:Ljava/lang/Object;

    new-instance v1, Ly/d;

    new-instance v2, LH/l;

    invoke-direct {v2}, LH/l;-><init>()V

    invoke-direct {v1, v2, v3, v8}, Ly/d;-><init>(LH/l;II)V

    iput-object v1, v5, Ly/h;->K:Ljava/lang/Object;

    iput-object v1, v0, Ly/i;->b:Ly/d;

    new-instance v1, LL/s;

    const/4 v4, 0x2

    invoke-direct {v1, v4, v0}, LL/s;-><init>(ILjava/lang/Object;)V

    iput-object v1, v2, LH/l;->b:Ljava/lang/Object;

    new-instance v1, Lj4/a;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lj4/a;-><init>(I)V

    iput-object v1, v0, Ly/i;->c:Lj4/a;

    new-instance v1, Lr/l;

    iget-object v2, v0, Ly/i;->i:Lq/p;

    invoke-direct {v1, v2}, Lr/l;-><init>(Lq/p;)V

    iput-object v1, v0, Ly/i;->d:Lr/l;

    new-instance v1, Lj4/a;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Lj4/a;-><init>(I)V

    iput-object v1, v0, Ly/i;->f:Lj4/a;

    new-instance v1, Li4/b;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Li4/b;-><init>(I)V

    iput-object v1, v0, Ly/i;->e:Li4/b;

    new-instance v1, Li4/b;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Li4/b;-><init>(I)V

    iput-object v1, v0, Ly/i;->g:Li4/b;

    const/16 v1, 0x23

    if-eq v3, v1, :cond_7

    iget-boolean v1, v0, Ly/i;->j:Z

    if-eqz v1, :cond_6

    goto :goto_6

    :cond_6
    :goto_5
    move-object/from16 v7, p0

    goto :goto_7

    :cond_7
    :goto_6
    new-instance v1, Lg4/a;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, Lg4/a;-><init>(I)V

    iput-object v1, v0, Ly/i;->h:Lg4/a;

    goto :goto_5

    :goto_7
    iput-object v15, v7, Lx/y;->s:LP3/j5;

    iget-object v0, v7, Lx/y;->t:Ly/o;

    if-nez v0, :cond_8

    new-instance v0, Ly/o;

    iget-object v1, v7, Lx/y;->u:Lx/w;

    invoke-direct {v0, v1}, Ly/o;-><init>(Lx/w;)V

    iput-object v0, v7, Lx/y;->t:Ly/o;

    :cond_8
    iget-object v0, v7, Lx/y;->t:Ly/o;

    iget-object v1, v7, Lx/y;->s:LP3/j5;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iput-object v1, v0, Ly/o;->K:LP3/j5;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v1, v1, LP3/j5;->K:Ljava/lang/Object;

    check-cast v1, LK/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v2, v1, LK/d;->K:Ljava/lang/Object;

    check-cast v2, Lx/L;

    if-eqz v2, :cond_9

    const/4 v4, 0x1

    goto :goto_8

    :cond_9
    const/4 v4, 0x0

    :goto_8
    const-string v2, "The ImageReader is not initialized."

    invoke-static {v2, v4}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v1, v1, LK/d;->K:Ljava/lang/Object;

    check-cast v1, Lx/L;

    iget-object v2, v1, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iput-object v0, v1, Lx/L;->N:Lx/u;

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v7, Lx/y;->s:LP3/j5;

    move-object/from16 v5, p3

    iget-object v1, v5, Lz/f;->a:Landroid/util/Size;

    iget-object v2, v0, LP3/j5;->I:Ljava/lang/Object;

    check-cast v2, Lz/E;

    invoke-static {v2, v1}, Lz/W;->c(Lz/g0;Landroid/util/Size;)Lz/W;

    move-result-object v8

    iget-object v0, v0, LP3/j5;->N:Ljava/lang/Object;

    check-cast v0, Ly/a;

    iget-object v0, v0, Ly/a;->b:Lx/S;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lx/s;->d:Lx/s;

    invoke-static {v0}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v0

    iput-object v1, v0, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v0}, LI0/a;->d()Lz/e;

    move-result-object v0

    iget-object v1, v8, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget v0, v7, Lx/y;->m:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_a

    invoke-virtual/range {p0 .. p0}, Lx/X;->c()Lz/p;

    move-result-object v0

    invoke-interface {v0, v8}, Lz/p;->g(Lz/W;)V

    :cond_a
    iget-object v0, v5, Lz/f;->d:Lp/b;

    if-eqz v0, :cond_b

    iget-object v1, v8, Lz/V;->b:Lz/w;

    invoke-virtual {v1, v0}, Lz/w;->c(Lz/A;)V

    :cond_b
    new-instance v0, LJ/a;

    const/4 v6, 0x1

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v1 .. v6}, LJ/a;-><init>(Lx/X;Ljava/lang/String;Lz/g0;Lz/f;I)V

    iget-object v1, v8, Lz/V;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v8

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_c
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Implementation is missing option unpacker for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, LD/l;->b:Lz/c;

    move-object/from16 v4, p2

    invoke-interface {v4, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
