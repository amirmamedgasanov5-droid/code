.class public Lq/q0;
.super Lq/n0;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:LP3/j5;

.field public final c:Landroid/os/Handler;

.field public final d:LB/k;

.field public final e:LB/f;

.field public f:Lq/W;

.field public g:Lr/l;

.field public h:LI1/l;

.field public i:LI1/i;

.field public j:LC/d;

.field public k:Ljava/util/List;

.field public l:Z

.field public m:Z

.field public n:Z


# direct methods
.method public constructor <init>(LP3/j5;LB/k;LB/f;Landroid/os/Handler;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lq/q0;->k:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lq/q0;->l:Z

    iput-boolean v0, p0, Lq/q0;->m:Z

    iput-boolean v0, p0, Lq/q0;->n:Z

    iput-object p1, p0, Lq/q0;->b:LP3/j5;

    iput-object p4, p0, Lq/q0;->c:Landroid/os/Handler;

    iput-object p2, p0, Lq/q0;->d:LB/k;

    iput-object p3, p0, Lq/q0;->e:LB/f;

    return-void
.end method


# virtual methods
.method public final a(Lq/q0;)V
    .locals 1

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1}, Lq/W;->a(Lq/q0;)V

    return-void
.end method

.method public final b(Lq/q0;)V
    .locals 1

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1}, Lq/W;->b(Lq/q0;)V

    return-void
.end method

.method public c(Lq/q0;)V
    .locals 3

    iget-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lq/q0;->l:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lq/q0;->l:Z

    iget-object v1, p0, Lq/q0;->h:LI1/l;

    const-string v2, "Need to call openCaptureSession before using this API."

    invoke-static {v1, v2}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lq/q0;->h:LI1/l;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lq/q0;->m()V

    if-eqz v1, :cond_1

    new-instance v0, Lq/o0;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2}, Lq/o0;-><init>(Lq/q0;Lq/q0;I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1, v0, p1}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_1
    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final d(Lq/q0;)V
    .locals 3

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lq/q0;->m()V

    iget-object v0, p0, Lq/q0;->b:LP3/j5;

    invoke-virtual {v0}, LP3/j5;->g()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq/q0;

    if-ne v2, p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Lq/q0;->m()V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v1, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, v0, LP3/j5;->M:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1}, Lq/W;->d(Lq/q0;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public e(Lq/q0;)V
    .locals 3

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/q0;->b:LP3/j5;

    iget-object v1, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, LP3/j5;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, LP3/j5;->M:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-interface {v2, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, LP3/j5;->g()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lq/q0;

    if-ne v1, p0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Lq/q0;->m()V

    goto :goto_0

    :cond_1
    :goto_1
    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1}, Lq/W;->e(Lq/q0;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final f(Lq/q0;)V
    .locals 1

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1}, Lq/W;->f(Lq/q0;)V

    return-void
.end method

.method public final g(Lq/q0;)V
    .locals 3

    iget-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lq/q0;->n:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lq/q0;->n:Z

    iget-object v1, p0, Lq/q0;->h:LI1/l;

    const-string v2, "Need to call openCaptureSession before using this API."

    invoke-static {v1, v2}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lq/q0;->h:LI1/l;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    new-instance v0, Lq/o0;

    const/4 v2, 0x1

    invoke-direct {v0, p0, p1, v2}, Lq/o0;-><init>(Lq/q0;Lq/q0;I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1, v0, p1}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_1
    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final h(Lq/q0;Landroid/view/Surface;)V
    .locals 1

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/q0;->f:Lq/W;

    invoke-virtual {v0, p1, p2}, Lq/W;->h(Lq/q0;Landroid/view/Surface;)V

    return-void
.end method

.method public i()V
    .locals 3

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    const-string v1, "Need to call openCaptureSession before using this API."

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lq/q0;->b:LP3/j5;

    iget-object v1, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, v0, LP3/j5;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    iget-object v0, v0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v0, v0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraCaptureSession;->close()V

    iget-object v0, p0, Lq/q0;->d:LB/k;

    new-instance v1, LG1/a;

    const/16 v2, 0x19

    invoke-direct {v1, v2, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final j(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    if-nez v0, :cond_0

    new-instance v0, Lr/l;

    iget-object v1, p0, Lq/q0;->c:Landroid/os/Handler;

    invoke-direct {v0, p1, v1}, Lr/l;-><init>(Landroid/hardware/camera2/CameraCaptureSession;Landroid/os/Handler;)V

    iput-object v0, p0, Lq/q0;->g:Lr/l;

    :cond_0
    return-void
.end method

.method public k()LW3/a;
    .locals 1

    sget-object v0, LC/j;->K:LC/j;

    return-object v0
.end method

.method public l(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;
    .locals 3

    iget-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lq/q0;->m:Z

    if-eqz v1, :cond_0

    new-instance p1, Ljava/util/concurrent/CancellationException;

    const-string p2, "Opener is disabled"

    invoke-direct {p1, p2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    new-instance p2, LC/j;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    monitor-exit v0

    return-object p2

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lq/q0;->b:LP3/j5;

    iget-object v2, v1, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v1, v1, LP3/j5;->M:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashSet;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v1, p0, Lq/q0;->c:Landroid/os/Handler;

    new-instance v2, Lr/l;

    invoke-direct {v2, p1, v1}, Lr/l;-><init>(Landroid/hardware/camera2/CameraDevice;Landroid/os/Handler;)V

    new-instance p1, Lq/p0;

    invoke-direct {p1, p0, p3, v2, p2}, Lq/p0;-><init>(Lq/q0;Ljava/util/List;Lr/l;Ls/q;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    iput-object p1, p0, Lq/q0;->h:LI1/l;

    new-instance p2, Lh4/c;

    const/16 p3, 0x1d

    invoke-direct {p2, p3, p0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p3

    new-instance v1, LC/g;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, p2}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v1, p3}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object p1, p0, Lq/q0;->h:LI1/l;

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw p1

    :goto_0
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public final m()V
    .locals 3

    iget-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lq/q0;->k:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/D;

    invoke-virtual {v2}, Lz/D;->b()V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lq/q0;->k:Ljava/util/List;

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    :goto_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public n(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
    .locals 2

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    const-string v1, "Need to call openCaptureSession before using this API."

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    iget-object v0, v0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Lk/t;

    iget-object v1, p0, Lq/q0;->d:LB/k;

    invoke-virtual {v0, p1, v1, p2}, Lk/t;->U(Landroid/hardware/camera2/CaptureRequest;LB/k;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    move-result p1

    return p1
.end method

.method public o(Ljava/util/ArrayList;)LW3/a;
    .locals 6

    iget-object v0, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lq/q0;->m:Z

    if-eqz v1, :cond_0

    new-instance p1, Ljava/util/concurrent/CancellationException;

    const-string v1, "Opener is disabled"

    invoke-direct {p1, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    new-instance v1, LC/j;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lq/q0;->d:LB/k;

    iget-object v2, p0, Lq/q0;->e:LB/f;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/D;

    invoke-virtual {v5}, Lz/D;->c()LW3/a;

    move-result-object v5

    invoke-static {v5}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v4, LL/c;

    invoke-direct {v4, v3, v2, v1}, LL/c;-><init>(Ljava/util/ArrayList;LB/f;LB/k;)V

    invoke-static {v4}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v1

    invoke-static {v1}, LC/d;->b(LW3/a;)LC/d;

    move-result-object v1

    new-instance v2, LH/h;

    const/4 v3, 0x4

    invoke-direct {v2, p0, v3, p1}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Lq/q0;->d:LB/k;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v2, p1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    iput-object p1, p0, Lq/q0;->j:LC/d;

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public p()Z
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-boolean v3, p0, Lq/q0;->m:Z

    if-nez v3, :cond_1

    iget-object v3, p0, Lq/q0;->j:LC/d;

    if-eqz v3, :cond_0

    move-object v1, v3

    :cond_0
    iput-boolean v0, p0, Lq/q0;->m:Z

    goto :goto_0

    :catchall_0
    move-exception v3

    goto :goto_2

    :cond_1
    :goto_0
    iget-object v3, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iget-object v4, p0, Lq/q0;->h:LI1/l;

    if-eqz v4, :cond_2

    move v4, v0

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    xor-int/lit8 v3, v4, 0x1

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_3

    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_3
    return v3

    :catchall_1
    move-exception v4

    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw v4

    :goto_2
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v2

    if-eqz v1, :cond_4

    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_4
    throw v2
.end method

.method public final q()Lr/l;
    .locals 1

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lq/q0;->g:Lr/l;

    return-object v0
.end method
