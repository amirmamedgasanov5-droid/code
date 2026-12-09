.class public final Lq/r0;
.super Lq/q0;
.source "SourceFile"


# instance fields
.field public final o:Ljava/lang/Object;

.field public p:Ljava/util/ArrayList;

.field public q:LC/d;

.field public final r:Lu/a;

.field public final s:Lo4/b;

.field public final t:Li4/b;


# direct methods
.method public constructor <init>(LB/f;LB/k;LP3/j5;Landroid/os/Handler;Lq/p;Lq/p;)V
    .locals 0

    invoke-direct {p0, p3, p2, p1, p4}, Lq/q0;-><init>(LP3/j5;LB/k;LB/f;Landroid/os/Handler;)V

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/r0;->o:Ljava/lang/Object;

    new-instance p1, Lu/a;

    invoke-direct {p1, p5, p6}, Lu/a;-><init>(Lq/p;Lq/p;)V

    iput-object p1, p0, Lq/r0;->r:Lu/a;

    new-instance p1, Lo4/b;

    invoke-direct {p1, p5}, Lo4/b;-><init>(Lq/p;)V

    iput-object p1, p0, Lq/r0;->s:Lo4/b;

    new-instance p1, Li4/b;

    invoke-direct {p1, p6}, Li4/b;-><init>(Lq/p;)V

    iput-object p1, p0, Lq/r0;->t:Li4/b;

    return-void
.end method

.method public static synthetic r(Lq/r0;)V
    .locals 1

    const-string v0, "Session call super.close()"

    invoke-virtual {p0, v0}, Lq/r0;->t(Ljava/lang/String;)V

    invoke-super {p0}, Lq/q0;->i()V

    return-void
.end method

.method public static synthetic s(Lq/r0;Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;
    .locals 0

    invoke-super {p0, p1, p2, p3}, Lq/q0;->l(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final c(Lq/q0;)V
    .locals 3

    iget-object v0, p0, Lq/r0;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lq/r0;->r:Lu/a;

    iget-object v2, p0, Lq/r0;->p:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Lu/a;->a(Ljava/util/ArrayList;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "onClosed()"

    invoke-virtual {p0, v0}, Lq/r0;->t(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lq/q0;->c(Lq/q0;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final e(Lq/q0;)V
    .locals 4

    const-string v0, "Session onConfigured()"

    invoke-virtual {p0, v0}, Lq/r0;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lq/q0;->b:LP3/j5;

    iget-object v1, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v0, LP3/j5;->M:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashSet;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v2, v0, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, LP3/j5;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Lq/r0;->t:Li4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-super {p0, p1}, Lq/q0;->e(Lq/q0;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public final i()V
    .locals 3

    const-string v0, "Session call close()"

    invoke-virtual {p0, v0}, Lq/r0;->t(Ljava/lang/String;)V

    iget-object v0, p0, Lq/r0;->s:Lo4/b;

    iget-object v1, v0, Lo4/b;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v2, v0, Lo4/b;->a:Z

    if-eqz v2, :cond_0

    iget-boolean v2, v0, Lo4/b;->b:Z

    if-nez v2, :cond_0

    iget-object v0, v0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v0, LW3/a;

    const/4 v2, 0x1

    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lq/r0;->s:Lo4/b;

    iget-object v0, v0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v0, LW3/a;

    invoke-static {v0}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    new-instance v1, LG1/a;

    const/16 v2, 0x1a

    invoke-direct {v1, v2, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    iget-object v2, p0, Lq/q0;->d:LB/k;

    invoke-interface {v0, v1, v2}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final k()LW3/a;
    .locals 1

    iget-object v0, p0, Lq/r0;->s:Lo4/b;

    iget-object v0, v0, Lo4/b;->d:Ljava/lang/Object;

    check-cast v0, LW3/a;

    invoke-static {v0}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    return-object v0
.end method

.method public final l(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;
    .locals 5

    iget-object v0, p0, Lq/r0;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lq/r0;->s:Lo4/b;

    iget-object v2, p0, Lq/q0;->b:LP3/j5;

    iget-object v3, v2, LP3/j5;->J:Ljava/lang/Object;

    monitor-enter v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v4, Ljava/util/ArrayList;

    iget-object v2, v2, LP3/j5;->L:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashSet;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    new-instance v2, LC/e;

    const/16 v3, 0x12

    invoke-direct {v2, v3, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2, p3, v4, v2}, Lo4/b;->d(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;Ljava/util/ArrayList;LC/e;)LC/d;

    move-result-object p1

    iput-object p1, p0, Lq/r0;->q:LC/d;

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v3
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

.method public final n(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I
    .locals 6

    const/4 v0, 0x1

    iget-object v1, p0, Lq/r0;->s:Lo4/b;

    iget-object v2, v1, Lo4/b;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-boolean v3, v1, Lo4/b;->a:Z

    if-eqz v3, :cond_0

    iget-object v3, v1, Lo4/b;->f:Ljava/lang/Object;

    check-cast v3, Lq/w;

    const/4 v4, 0x2

    new-array v4, v4, [Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    aput-object p2, v4, v0

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    new-instance v3, Lq/w;

    invoke-direct {v3, p2}, Lq/w;-><init>(Ljava/util/List;)V

    iput-boolean v0, v1, Lo4/b;->b:Z

    move-object p2, v3

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    invoke-super {p0, p1, p2}, Lq/q0;->n(Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)I

    move-result p1

    monitor-exit v2

    return p1

    :goto_1
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final o(Ljava/util/ArrayList;)LW3/a;
    .locals 1

    iget-object v0, p0, Lq/r0;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lq/r0;->p:Ljava/util/ArrayList;

    invoke-super {p0, p1}, Lq/q0;->o(Ljava/util/ArrayList;)LW3/a;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final p()Z
    .locals 4

    iget-object v0, p0, Lq/r0;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, Lq/q0;->h:LI1/l;

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v2, :cond_1

    :try_start_2
    iget-object v1, p0, Lq/r0;->r:Lu/a;

    iget-object v2, p0, Lq/r0;->p:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Lu/a;->a(Ljava/util/ArrayList;)V

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    iget-object v1, p0, Lq/r0;->q:LC/d;

    if-eqz v1, :cond_2

    invoke-interface {v1, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_2
    :goto_1
    invoke-super {p0}, Lq/q0;->p()Z

    move-result v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return v1

    :catchall_1
    move-exception v2

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v2

    :goto_2
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw v1
.end method

.method public final t(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "SyncCaptureSessionImpl"

    invoke-static {v0, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
