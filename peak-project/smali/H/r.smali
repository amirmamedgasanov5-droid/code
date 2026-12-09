.class public final LH/r;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:Landroid/graphics/Matrix;

.field public final c:Z

.field public final d:Landroid/graphics/Rect;

.field public final e:Z

.field public final f:Lz/f;

.field public g:I

.field public h:I

.field public i:LH/s;

.field public j:Z

.field public k:Lx/V;

.field public l:LH/q;

.field public final m:Ljava/util/HashSet;

.field public n:Z


# direct methods
.method public constructor <init>(IILz/f;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-boolean p1, p0, LH/r;->j:Z

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, LH/r;->m:Ljava/util/HashSet;

    iput-boolean p1, p0, LH/r;->n:Z

    iput p2, p0, LH/r;->a:I

    iput-object p3, p0, LH/r;->f:Lz/f;

    iput-object p4, p0, LH/r;->b:Landroid/graphics/Matrix;

    iput-boolean p5, p0, LH/r;->c:Z

    iput-object p6, p0, LH/r;->d:Landroid/graphics/Rect;

    iput p7, p0, LH/r;->h:I

    iput p8, p0, LH/r;->g:I

    iput-boolean p9, p0, LH/r;->e:Z

    new-instance p1, LH/q;

    iget-object p3, p3, Lz/f;->a:Landroid/util/Size;

    invoke-direct {p1, p3, p2}, LH/q;-><init>(Landroid/util/Size;I)V

    iput-object p1, p0, LH/r;->l:LH/q;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-boolean v0, p0, LH/r;->n:Z

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Edge is already closed."

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    return-void
.end method

.method public final b(Lz/s;)Lx/V;
    .locals 4

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p0}, LH/r;->a()V

    new-instance v0, Lx/V;

    iget-object v1, p0, LH/r;->f:Lz/f;

    iget-object v1, v1, Lz/f;->a:Landroid/util/Size;

    new-instance v2, LH/n;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, LH/n;-><init>(LH/r;I)V

    invoke-direct {v0, v1, p1, v2}, Lx/V;-><init>(Landroid/util/Size;Lz/s;LH/n;)V

    :try_start_0
    iget-object p1, v0, Lx/V;->i:Lx/S;

    iget-object v1, p0, LH/r;->l:LH/q;

    new-instance v2, LH/n;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, LH/n;-><init>(LH/r;I)V

    invoke-virtual {v1, p1, v2}, LH/q;->g(Lz/D;Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, LH/r;->l:LH/q;

    iget-object v1, v1, Lz/D;->e:LI1/l;

    invoke-static {v1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v1

    new-instance v2, LG1/a;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    invoke-interface {v1, v2, p1}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catch Lz/C; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    goto :goto_2

    :cond_0
    :goto_0
    iput-object v0, p0, LH/r;->k:Lx/V;

    invoke-virtual {p0}, LH/r;->e()V

    return-object v0

    :goto_1
    invoke-virtual {v0}, Lx/V;->c()V

    throw p1

    :goto_2
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "Surface is somehow already closed"

    invoke-direct {v0, v1, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public final c()V
    .locals 1

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LH/r;->l:LH/q;

    invoke-virtual {v0}, Lz/D;->a()V

    iget-object v0, p0, LH/r;->i:LH/s;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LH/s;->c()V

    const/4 v0, 0x0

    iput-object v0, p0, LH/r;->i:LH/s;

    :cond_0
    return-void
.end method

.method public final d()V
    .locals 3

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p0}, LH/r;->a()V

    iget-object v0, p0, LH/r;->l:LH/q;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v1, v0, LH/q;->q:Lz/D;

    if-nez v1, :cond_0

    iget-object v1, v0, Lz/D;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, v0, Lz/D;->c:Z

    monitor-exit v1

    if-nez v0, :cond_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_0
    invoke-virtual {p0}, LH/r;->c()V

    const/4 v0, 0x0

    iput-boolean v0, p0, LH/r;->j:Z

    new-instance v0, LH/q;

    iget-object v1, p0, LH/r;->f:Lz/f;

    iget-object v1, v1, Lz/f;->a:Landroid/util/Size;

    iget v2, p0, LH/r;->a:I

    invoke-direct {v0, v1, v2}, LH/q;-><init>(Landroid/util/Size;I)V

    iput-object v0, p0, LH/r;->l:LH/q;

    iget-object v0, p0, LH/r;->m:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final e()V
    .locals 9

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LH/r;->k:Lx/V;

    if-eqz v0, :cond_0

    iget-object v2, p0, LH/r;->d:Landroid/graphics/Rect;

    iget v3, p0, LH/r;->h:I

    iget v4, p0, LH/r;->g:I

    iget-boolean v5, p0, LH/r;->c:Z

    iget-object v6, p0, LH/r;->b:Landroid/graphics/Matrix;

    iget-boolean v7, p0, LH/r;->e:Z

    new-instance v8, Lx/i;

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lx/i;-><init>(Landroid/graphics/Rect;IIZLandroid/graphics/Matrix;Z)V

    iget-object v1, v0, Lx/V;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput-object v8, v0, Lx/V;->j:Lx/i;

    iget-object v2, v0, Lx/V;->k:Lx/U;

    iget-object v0, v0, Lx/V;->l:Ljava/util/concurrent/Executor;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    new-instance v1, Lx/O;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v8, v3}, Lx/O;-><init>(Lx/U;Lx/i;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public final f(II)V
    .locals 1

    new-instance v0, LH/o;

    invoke-direct {v0, p0, p1, p2}, LH/o;-><init>(LH/r;II)V

    invoke-static {}, LE3/h;->b()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {v0}, LH/o;->run()V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result p1

    const-string p2, "Unable to post to main thread"

    invoke-static {p2, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    :goto_0
    return-void
.end method
