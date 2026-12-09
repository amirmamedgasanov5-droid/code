.class public final synthetic LH/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements LC/a;
.implements Lz/H;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LH/h;->I:I

    iput-object p1, p0, LH/h;->J:Ljava/lang/Object;

    iput-object p3, p0, LH/h;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 3

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "] getSurface...done"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SyncCaptureSessionBase"

    invoke-static {v1, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    iget-object v0, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lz/D;

    new-instance v0, Lz/C;

    const-string v1, "Surface closed"

    invoke-direct {v0, v1, p1}, Lz/C;-><init>(Ljava/lang/String;Lz/D;)V

    new-instance p1, LC/j;

    const/4 v1, 0x1

    invoke-direct {p1, v1, v0}, LC/j;-><init>(ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unable to open capture session without surfaces"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    move-object p1, v0

    goto :goto_0

    :cond_1
    invoke-static {p1}, LC/h;->c(Ljava/lang/Object;)LC/j;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 10

    iget v0, p0, LH/h;->I:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, Lx/V;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "SurfaceRequest-surface-recreation("

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_1
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lx/p;

    iget-object v0, v2, Lx/p;->d:Ljava/util/concurrent/Executor;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    new-instance v9, Lr/i;

    iget-object v1, p0, LH/h;->K:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Landroid/content/Context;

    const/4 v8, 0x1

    move-object v1, v9

    move-object v4, v0

    move-object v5, p1

    invoke-direct/range {v1 .. v8}, Lr/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JI)V

    invoke-interface {v0, v9}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    const-string p1, "CameraX initInternal"

    return-object p1

    :pswitch_2
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LH/i;

    iget-object v2, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v2, Lo4/h;

    const/4 v3, 0x7

    invoke-direct {v1, v0, p1, v2, v3}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object p1, v0, Lq/e0;->b:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    const-string p1, "startFocusAndMetering"

    return-object p1

    :pswitch_3
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, LL/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "TextureViewImpl"

    const-string v2, "Surface set on Preview."

    invoke-static {v1, v2}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, LL/x;->h:Lx/V;

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v2

    new-instance v3, LL/s;

    const/4 v4, 0x1

    invoke-direct {v3, v4, p1}, LL/s;-><init>(ILjava/lang/Object;)V

    iget-object p1, p0, LH/h;->K:Ljava/lang/Object;

    check-cast p1, Landroid/view/Surface;

    invoke-virtual {v1, p1, v2, v3}, Lx/V;->a(Landroid/view/Surface;Ljava/util/concurrent/Executor;LU1/a;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "provideSurface[request="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, LL/x;->h:Lx/V;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " surface="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, LK/e;

    iget-object v1, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v1, Lx/p;

    iget-object v0, v0, LK/e;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v2, LC/j;->K:LC/j;

    invoke-static {v2}, LC/d;->b(LW3/a;)LC/d;

    move-result-object v2

    new-instance v3, LC/e;

    const/4 v4, 0x7

    invoke-direct {v3, v4, v1}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v3, v4}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object v2

    new-instance v3, Lo0/p;

    const/4 v4, 0x4

    invoke-direct {v3, p1, v4, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    new-instance v1, LC/g;

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v1, p1}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p1, "ProcessCameraProvider-initializeCameraX"

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :pswitch_5
    iget-object v0, p0, LH/h;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LH/i;

    iget-object v2, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v2, Lx/s;

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, p1, v3}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance p1, Lh1/l;

    const/4 v2, 0x1

    invoke-direct {p1, v2}, Lh1/l;-><init>(I)V

    invoke-virtual {v0, v1, p1}, LH/k;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    const-string p1, "Init GlRenderer"

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public d(Lz/I;)V
    .locals 1

    iget p1, p0, LH/h;->I:I

    packed-switch p1, :pswitch_data_0

    iget-object p1, p0, LH/h;->J:Ljava/lang/Object;

    check-cast p1, Ly/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v0, Lz/H;

    invoke-interface {v0, p1}, Lz/H;->d(Lz/I;)V

    return-void

    :pswitch_0
    iget-object p1, p0, LH/h;->J:Ljava/lang/Object;

    check-cast p1, Lx/L;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LH/h;->K:Ljava/lang/Object;

    check-cast v0, Lz/H;

    invoke-interface {v0, p1}, Lz/H;->d(Lz/I;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method
