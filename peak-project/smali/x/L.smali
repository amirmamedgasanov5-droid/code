.class public final Lx/L;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/I;


# instance fields
.field public final I:Ljava/lang/Object;

.field public J:I

.field public K:Z

.field public final L:Lz/I;

.field public final M:Landroid/view/Surface;

.field public N:Lx/u;

.field public final O:Lx/K;


# direct methods
.method public constructor <init>(Lz/I;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lx/L;->J:I

    iput-boolean v0, p0, Lx/L;->K:Z

    new-instance v0, Lx/K;

    invoke-direct {v0, p0}, Lx/K;-><init>(Lx/L;)V

    iput-object v0, p0, Lx/L;->O:Lx/K;

    iput-object p1, p0, Lx/L;->L:Lz/I;

    invoke-interface {p1}, Lz/I;->c()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Lx/L;->M:Landroid/view/Surface;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->a()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final b()I
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->b()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final c()Landroid/view/Surface;
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->c()Landroid/view/Surface;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final close()V
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->M:Landroid/view/Surface;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->close()V

    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final d()Lx/B;
    .locals 5

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->d()Lx/B;

    move-result-object v1

    if-eqz v1, :cond_0

    iget v2, p0, Lx/L;->J:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lx/L;->J:I

    new-instance v2, Lx/N;

    invoke-direct {v2, v1}, Lx/N;-><init>(Lx/B;)V

    iget-object v1, p0, Lx/L;->O:Lx/K;

    iget-object v3, v2, Lx/v;->I:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v4, v2, Lx/v;->K:Ljava/util/HashSet;

    invoke-virtual {v4, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public final e()I
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->e()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final f()I
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->f()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final g(Lz/H;Ljava/util/concurrent/Executor;)V
    .locals 4

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    new-instance v2, LH/h;

    const/4 v3, 0x7

    invoke-direct {v2, p0, v3, p1}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v1, v2, p2}, Lz/I;->g(Lz/H;Ljava/util/concurrent/Executor;)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x1

    :try_start_0
    iput-boolean v1, p0, Lx/L;->K:Z

    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->j()V

    iget v1, p0, Lx/L;->J:I

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lx/L;->close()V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return-void

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final i()Lx/B;
    .locals 5

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->i()Lx/B;

    move-result-object v1

    if-eqz v1, :cond_0

    iget v2, p0, Lx/L;->J:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lx/L;->J:I

    new-instance v2, Lx/N;

    invoke-direct {v2, v1}, Lx/N;-><init>(Lx/B;)V

    iget-object v1, p0, Lx/L;->O:Lx/K;

    iget-object v3, v2, Lx/v;->I:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v4, v2, Lx/v;->K:Ljava/util/HashSet;

    invoke-virtual {v4, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    monitor-exit v3

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public final j()V
    .locals 2

    iget-object v0, p0, Lx/L;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/L;->L:Lz/I;

    invoke-interface {v1}, Lz/I;->j()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
