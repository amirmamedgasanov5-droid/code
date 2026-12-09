.class public final synthetic LH/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p4, p0, LH/i;->I:I

    iput-object p1, p0, LH/i;->J:Ljava/lang/Object;

    iput-object p2, p0, LH/i;->K:Ljava/lang/Object;

    iput-object p3, p0, LH/i;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    iget v0, p0, LH/i;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Ly/h;

    iget-object v0, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/lifecycle/E;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, Lz/K;

    if-eqz v1, :cond_0

    invoke-virtual {v0, v1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    :cond_0
    iget-object v1, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v1, Lz/K;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/C;->f(Landroidx/lifecycle/F;)V

    return-void

    :pswitch_0
    new-instance v0, Ly/p;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, LC/l;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, LI1/i;

    const/4 v3, 0x2

    invoke-direct {v0, v1, v3, v2}, Ly/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v1, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v1, LB/k;

    invoke-virtual {v1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void

    :pswitch_1
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Lx/y;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/Executor;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, LV2/x0;

    invoke-virtual {v0, v1, v2}, Lx/y;->D(Ljava/util/concurrent/Executor;LV2/x0;)V

    return-void

    :pswitch_2
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Lr/k;

    iget-object v0, v0, Lr/k;->a:Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, Landroid/view/Surface;

    invoke-static {v0, v1, v2}, Lr/b;->a(Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/hardware/camera2/CameraCaptureSession;Landroid/view/Surface;)V

    return-void

    :pswitch_3
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/e0;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    move-object v7, v1

    check-cast v7, LI1/i;

    iget-object v1, p0, LH/i;->L:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Lo4/h;

    iget-boolean v1, v0, Lq/e0;->d:Z

    if-nez v1, :cond_1

    new-instance v0, LF0/i;

    const-string v1, "Camera is not active."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto/16 :goto_6

    :cond_1
    iget-object v1, v0, Lq/e0;->a:Lq/j;

    iget-object v1, v1, Lq/j;->P:LL/e;

    iget-object v1, v1, LL/e;->e:Ljava/lang/Object;

    check-cast v1, Lq/w0;

    invoke-interface {v1}, Lq/w0;->u()Landroid/graphics/Rect;

    move-result-object v9

    iget-object v1, v0, Lq/e0;->e:Landroid/util/Rational;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lq/e0;->e:Landroid/util/Rational;

    move-object v10, v1

    goto :goto_0

    :cond_2
    iget-object v1, v0, Lq/e0;->a:Lq/j;

    iget-object v1, v1, Lq/j;->P:LL/e;

    iget-object v1, v1, LL/e;->e:Ljava/lang/Object;

    check-cast v1, Lq/w0;

    invoke-interface {v1}, Lq/w0;->u()Landroid/graphics/Rect;

    move-result-object v1

    new-instance v2, Landroid/util/Rational;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-direct {v2, v3, v1}, Landroid/util/Rational;-><init>(II)V

    move-object v10, v2

    :goto_0
    iget-object v1, v8, Lo4/h;->J:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    iget-object v1, v0, Lq/e0;->a:Lq/j;

    iget-object v1, v1, Lq/j;->L:Lr/p;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v3}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v11, 0x0

    if-nez v1, :cond_3

    move v3, v11

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v3, v1

    :goto_1
    const/4 v6, 0x1

    move-object v1, v0

    move-object v4, v10

    move-object v5, v9

    invoke-virtual/range {v1 .. v6}, Lq/e0;->c(Ljava/util/List;ILandroid/util/Rational;Landroid/graphics/Rect;I)Ljava/util/List;

    move-result-object v12

    iget-object v1, v8, Lo4/h;->K:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    iget-object v1, v0, Lq/e0;->a:Lq/j;

    iget-object v1, v1, Lq/j;->L:Lr/p;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v3}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_4

    move v3, v11

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v3, v1

    :goto_2
    const/4 v6, 0x2

    move-object v1, v0

    move-object v4, v10

    move-object v5, v9

    invoke-virtual/range {v1 .. v6}, Lq/e0;->c(Ljava/util/List;ILandroid/util/Rational;Landroid/graphics/Rect;I)Ljava/util/List;

    move-result-object v13

    iget-object v1, v8, Lo4/h;->L:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    iget-object v1, v0, Lq/e0;->a:Lq/j;

    iget-object v1, v1, Lq/j;->L:Lr/p;

    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AWB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v3}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_5

    move v3, v11

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    move v3, v1

    :goto_3
    const/4 v6, 0x4

    move-object v1, v0

    move-object v4, v10

    move-object v5, v9

    invoke-virtual/range {v1 .. v6}, Lq/e0;->c(Ljava/util/List;ILandroid/util/Rational;Landroid/graphics/Rect;I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "None of the specified AF/AE/AWB MeteringPoints is supported on this camera."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto/16 :goto_6

    :cond_6
    iget-object v2, v0, Lq/e0;->n:Lq/b0;

    iget-object v3, v0, Lq/e0;->a:Lq/j;

    iget-object v3, v3, Lq/j;->I:Lq/h;

    iget-object v3, v3, Lq/h;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v2, v0, Lq/e0;->r:LI1/i;

    const/4 v3, 0x0

    if-eqz v2, :cond_7

    new-instance v4, LF0/i;

    const-string v5, "Cancelled by another startFocusAndMetering()"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, LI1/i;->b(Ljava/lang/Throwable;)Z

    iput-object v3, v0, Lq/e0;->r:LI1/i;

    :cond_7
    const/4 v2, 0x0

    iget-object v4, v0, Lq/e0;->a:Lq/j;

    iget-object v4, v4, Lq/j;->I:Lq/h;

    iget-object v4, v4, Lq/h;->b:Ljava/lang/Object;

    check-cast v4, Ljava/util/HashSet;

    invoke-virtual {v4, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v2, v0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    const/4 v4, 0x1

    if-eqz v2, :cond_8

    invoke-interface {v2, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v3, v0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    :cond_8
    iput-object v7, v0, Lq/e0;->r:LI1/i;

    sget-object v2, Lq/e0;->s:[Landroid/hardware/camera2/params/MeteringRectangle;

    invoke-interface {v12, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Landroid/hardware/camera2/params/MeteringRectangle;

    invoke-interface {v13, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Landroid/hardware/camera2/params/MeteringRectangle;

    invoke-interface {v1, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/hardware/camera2/params/MeteringRectangle;

    iget-object v2, v0, Lq/e0;->n:Lq/b0;

    iget-object v7, v0, Lq/e0;->a:Lq/j;

    iget-object v9, v7, Lq/j;->I:Lq/h;

    iget-object v9, v9, Lq/h;->b:Ljava/lang/Object;

    check-cast v9, Ljava/util/HashSet;

    invoke-virtual {v9, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v2, v0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v2, :cond_9

    invoke-interface {v2, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v3, v0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    :cond_9
    iget-object v2, v0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    if-eqz v2, :cond_a

    invoke-interface {v2, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v3, v0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    :cond_a
    iput-object v5, v0, Lq/e0;->o:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v6, v0, Lq/e0;->p:[Landroid/hardware/camera2/params/MeteringRectangle;

    iput-object v1, v0, Lq/e0;->q:[Landroid/hardware/camera2/params/MeteringRectangle;

    array-length v1, v5

    if-lez v1, :cond_b

    move v1, v4

    goto :goto_4

    :cond_b
    move v1, v11

    :goto_4
    if-eqz v1, :cond_c

    iput-boolean v4, v0, Lq/e0;->g:Z

    iput-boolean v11, v0, Lq/e0;->l:Z

    invoke-virtual {v7}, Lq/j;->u()J

    move-result-wide v1

    invoke-virtual {v0, v4}, Lq/e0;->d(Z)V

    goto :goto_5

    :cond_c
    iput-boolean v11, v0, Lq/e0;->g:Z

    iput-boolean v4, v0, Lq/e0;->l:Z

    invoke-virtual {v7}, Lq/j;->u()J

    move-result-wide v1

    :goto_5
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v3, v0, Lq/e0;->h:Ljava/lang/Integer;

    invoke-virtual {v7, v4}, Lq/j;->o(I)I

    move-result v3

    if-ne v3, v4, :cond_d

    move v11, v4

    :cond_d
    new-instance v3, Lq/b0;

    invoke-direct {v3, v0, v11, v1, v2}, Lq/b0;-><init>(Lq/e0;ZJ)V

    iput-object v3, v0, Lq/e0;->n:Lq/b0;

    invoke-virtual {v7, v3}, Lq/j;->a(Lq/i;)V

    iget-wide v1, v0, Lq/e0;->k:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, v0, Lq/e0;->k:J

    new-instance v3, Lq/c0;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v1, v2, v4}, Lq/c0;-><init>(Ljava/lang/Object;JI)V

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v5, v0, Lq/e0;->c:LB/f;

    const-wide/16 v6, 0x1388

    invoke-virtual {v5, v3, v6, v7, v4}, LB/f;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v3

    iput-object v3, v0, Lq/e0;->j:Ljava/util/concurrent/ScheduledFuture;

    iget-wide v6, v8, Lo4/h;->I:J

    const-wide/16 v8, 0x0

    cmp-long v3, v6, v8

    if-lez v3, :cond_e

    new-instance v3, Lq/c0;

    const/4 v8, 0x1

    invoke-direct {v3, v0, v1, v2, v8}, Lq/c0;-><init>(Ljava/lang/Object;JI)V

    invoke-virtual {v5, v3, v6, v7, v4}, LB/f;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v1

    iput-object v1, v0, Lq/e0;->i:Ljava/util/concurrent/ScheduledFuture;

    :cond_e
    :goto_6
    return-void

    :pswitch_4
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/j;

    iget-object v0, v0, Lq/j;->e0:LL/d;

    iget-object v1, v0, LL/d;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashSet;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, Lz/i;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, LL/d;->c:Ljava/lang/Object;

    check-cast v0, Landroid/util/ArrayMap;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/Executor;

    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_5
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Lk0/g;

    iget-object v1, v0, Lk0/g;->a:Landroid/view/View;

    new-instance v2, Lk0/m;

    iget-object v3, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v3, Lk0/d;

    invoke-direct {v2, v3}, Lk0/m;-><init>(Lk0/d;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/view/View;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object v1

    iget-object v0, v0, Lk0/g;->h:Landroid/view/ActionMode;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    if-nez v1, :cond_f

    iget-object v0, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v0, Lk0/e;

    invoke-virtual {v0}, Lk0/e;->close()V

    :cond_f
    return-void

    :pswitch_6
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, Ld3/c;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, LO3/H4;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, v0, Ld3/c;->a:Landroid/content/Context;

    invoke-static {v0}, LO3/G4;->a(Landroid/content/Context;)Li2/r;

    move-result-object v0

    if-eqz v0, :cond_10

    iget-object v3, v0, Li2/r;->a:Li2/h;

    check-cast v3, Li2/q;

    iget-object v4, v3, Li2/q;->d:Ljava/lang/Object;

    monitor-enter v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iput-object v2, v3, Li2/q;->f:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, v0, Li2/r;->a:Li2/h;

    new-instance v3, Li2/k;

    invoke-direct {v3, v1, v2}, Li2/k;-><init>(LO3/H4;Ljava/util/concurrent/ThreadPoolExecutor;)V

    invoke-interface {v0, v3}, Li2/h;->a(LO3/H4;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_8

    :catchall_0
    move-exception v0

    goto :goto_7

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v0

    :cond_10
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "EmojiCompat font provider not available on this device."

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :goto_7
    invoke-virtual {v1, v0}, LO3/H4;->a(Ljava/lang/Throwable;)V

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :goto_8
    return-void

    :pswitch_7
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, LL/u;

    iget-object v0, v0, LL/u;->f:LL/t;

    invoke-virtual {v0}, LL/t;->a()V

    iget-boolean v1, v0, LL/t;->g:Z

    iget-object v2, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v2, Lx/V;

    const/4 v3, 0x0

    if-eqz v1, :cond_11

    iput-boolean v3, v0, LL/t;->g:Z

    invoke-virtual {v2}, Lx/V;->c()V

    iget-object v0, v2, Lx/V;->g:LI1/i;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, LI1/i;->a(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_11
    iput-object v2, v0, LL/t;->b:Lx/V;

    iget-object v1, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v1, LL/c;

    iput-object v1, v0, LL/t;->d:LL/c;

    iget-object v1, v2, Lx/V;->b:Landroid/util/Size;

    iput-object v1, v0, LL/t;->a:Landroid/util/Size;

    iput-boolean v3, v0, LL/t;->f:Z

    invoke-virtual {v0}, LL/t;->b()Z

    move-result v2

    if-nez v2, :cond_12

    const-string v2, "SurfaceViewImpl"

    const-string v3, "Wait for new Surface creation."

    invoke-static {v2, v3}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v0, LL/t;->h:LL/u;

    iget-object v0, v0, LL/u;->e:Landroid/view/SurfaceView;

    invoke-virtual {v0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    invoke-interface {v0, v2, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    :cond_12
    :goto_9
    return-void

    :pswitch_8
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    iget-object v1, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v1, LH/r;

    iget-object v2, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map$Entry;

    invoke-virtual {v0, v1, v2}, LB/d;->e(LH/r;Ljava/util/Map$Entry;)V

    return-void

    :pswitch_9
    iget-object v0, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v0, Lx/s;

    iget-object v1, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v1, LI1/i;

    iget-object v2, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v2, LH/k;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_5
    iget-object v2, v2, LH/k;->a:LH/m;

    invoke-virtual {v2, v0}, LH/m;->l(Lx/s;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, LI1/i;->a(Ljava/lang/Object;)Z
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_a

    :catch_0
    move-exception v0

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :goto_a
    return-void

    :pswitch_a
    iget-object v0, p0, LH/i;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget-boolean v0, v0, LH/k;->j:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, LH/i;->K:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_b

    :cond_13
    iget-object v0, p0, LH/i;->L:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_b
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
