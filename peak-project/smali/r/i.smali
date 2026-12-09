.class public final synthetic Lr/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:J

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JI)V
    .locals 0

    iput p7, p0, Lr/i;->I:I

    iput-object p1, p0, Lr/i;->K:Ljava/lang/Object;

    iput-object p2, p0, Lr/i;->L:Ljava/lang/Object;

    iput-object p3, p0, Lr/i;->M:Ljava/lang/Object;

    iput-object p4, p0, Lr/i;->N:Ljava/lang/Object;

    iput-wide p5, p0, Lr/i;->J:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    iget v0, p0, Lr/i;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lr/i;->K:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lx/p;

    iget-object v0, p0, Lr/i;->L:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lr/i;->M:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Ljava/util/concurrent/Executor;

    iget-object v1, p0, Lr/i;->N:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, LI1/i;

    iget-wide v4, p0, Lr/i;->J:J

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    :try_start_0
    invoke-static {v0}, LB/i;->b(Landroid/content/Context;)Landroid/app/Application;

    move-result-object v7

    iput-object v7, v2, Lx/p;->i:Landroid/content/Context;

    if-nez v7, :cond_0

    invoke-static {v0}, LB/i;->a(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, v2, Lx/p;->i:Landroid/content/Context;

    goto :goto_0

    :catch_0
    move-exception v0

    goto/16 :goto_5

    :catch_1
    move-exception v0

    goto/16 :goto_5

    :catch_2
    move-exception v0

    goto/16 :goto_5

    :cond_0
    :goto_0
    iget-object v0, v2, Lx/p;->c:Lx/q;

    sget-object v7, Lx/q;->J:Lz/c;

    iget-object v0, v0, Lx/q;->I:Lz/P;
    :try_end_0
    .catch Lz/v; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lx/D; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v0, v7}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Lz/v; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lx/D; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_3
    move-object v0, v1

    :goto_1
    :try_start_2
    check-cast v0, Lo/a;

    if-eqz v0, :cond_4

    iget-object v0, v2, Lx/p;->d:Ljava/util/concurrent/Executor;

    iget-object v7, v2, Lx/p;->e:Landroid/os/Handler;

    new-instance v8, Lz/b;

    invoke-direct {v8, v0, v7}, Lz/b;-><init>(Ljava/util/concurrent/Executor;Landroid/os/Handler;)V

    iget-object v0, v2, Lx/p;->c:Lx/q;

    sget-object v7, Lx/q;->P:Lz/c;

    iget-object v0, v0, Lx/q;->I:Lz/P;
    :try_end_2
    .catch Lz/v; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lx/D; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    invoke-virtual {v0, v7}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3 .. :try_end_3} :catch_4
    .catch Lz/v; {:try_start_3 .. :try_end_3} :catch_2
    .catch Lx/D; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_4
    move-object v0, v1

    :goto_2
    :try_start_4
    check-cast v0, Lx/m;

    iget-object v7, v2, Lx/p;->i:Landroid/content/Context;

    new-instance v9, LO3/i3;

    invoke-direct {v9, v7, v8, v0}, LO3/i3;-><init>(Landroid/content/Context;Lz/b;Lx/m;)V

    iput-object v9, v2, Lx/p;->f:LO3/i3;

    iget-object v7, v2, Lx/p;->c:Lx/q;

    sget-object v8, Lx/q;->K:Lz/c;

    iget-object v7, v7, Lx/q;->I:Lz/P;
    :try_end_4
    .catch Lz/v; {:try_start_4 .. :try_end_4} :catch_2
    .catch Lx/D; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    invoke-virtual {v7, v8}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v7
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_5
    .catch Lz/v; {:try_start_5 .. :try_end_5} :catch_2
    .catch Lx/D; {:try_start_5 .. :try_end_5} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_3

    :catch_5
    move-object v7, v1

    :goto_3
    :try_start_6
    check-cast v7, Lo/b;

    if-eqz v7, :cond_3

    iget-object v7, v2, Lx/p;->i:Landroid/content/Context;

    iget-object v8, v2, Lx/p;->f:LO3/i3;

    iget-object v9, v8, LO3/i3;->b:Ljava/lang/Object;

    check-cast v9, Lr/w;

    new-instance v10, Ljava/util/LinkedHashSet;

    iget-object v8, v8, LO3/i3;->e:Ljava/io/Serializable;

    check-cast v8, Ljava/util/ArrayList;

    invoke-direct {v10, v8}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v7, v9, v10}, Lo/b;->a(Landroid/content/Context;Ljava/lang/Object;Ljava/util/LinkedHashSet;)Lk/t;

    move-result-object v7

    iput-object v7, v2, Lx/p;->g:Lk/t;

    iget-object v7, v2, Lx/p;->c:Lx/q;

    sget-object v8, Lx/q;->L:Lz/c;

    iget-object v7, v7, Lx/q;->I:Lz/P;
    :try_end_6
    .catch Lz/v; {:try_start_6 .. :try_end_6} :catch_2
    .catch Lx/D; {:try_start_6 .. :try_end_6} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_6} :catch_0

    :try_start_7
    invoke-virtual {v7, v8}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v7
    :try_end_7
    .catch Ljava/lang/IllegalArgumentException; {:try_start_7 .. :try_end_7} :catch_6
    .catch Lz/v; {:try_start_7 .. :try_end_7} :catch_2
    .catch Lx/D; {:try_start_7 .. :try_end_7} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_4

    :catch_6
    move-object v7, v1

    :goto_4
    :try_start_8
    check-cast v7, Lo/c;

    if-eqz v7, :cond_2

    iget-object v7, v2, Lx/p;->i:Landroid/content/Context;

    new-instance v8, Lq/N;

    invoke-direct {v8, v7}, Lq/N;-><init>(Landroid/content/Context;)V

    iput-object v8, v2, Lx/p;->h:Lq/N;

    instance-of v7, v3, Lx/l;

    if-eqz v7, :cond_1

    move-object v7, v3

    check-cast v7, Lx/l;

    iget-object v8, v2, Lx/p;->f:LO3/i3;

    invoke-virtual {v7, v8}, Lx/l;->a(LO3/i3;)V

    :cond_1
    iget-object v7, v2, Lx/p;->a:Ly/h;

    iget-object v8, v2, Lx/p;->f:LO3/i3;

    invoke-virtual {v7, v8}, Ly/h;->p(LO3/i3;)V

    iget-object v7, v2, Lx/p;->i:Landroid/content/Context;

    iget-object v8, v2, Lx/p;->a:Ly/h;

    invoke-static {v7, v8, v0}, LP3/x5;->a(Landroid/content/Context;Ly/h;Lx/m;)V

    invoke-virtual {v2}, Lx/p;->a()V

    invoke-virtual {v6, v1}, LI1/i;->a(Ljava/lang/Object;)Z

    goto/16 :goto_6

    :cond_2
    new-instance v0, Lx/D;

    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v8, "Invalid app configuration provided. Missing UseCaseConfigFactory."

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_3
    new-instance v0, Lx/D;

    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v8, "Invalid app configuration provided. Missing CameraDeviceSurfaceManager."

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_4
    new-instance v0, Lx/D;

    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v8, "Invalid app configuration provided. Missing CameraFactory."

    invoke-direct {v7, v8}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v7}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_8
    .catch Lz/v; {:try_start_8 .. :try_end_8} :catch_2
    .catch Lx/D; {:try_start_8 .. :try_end_8} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_8} :catch_0

    :goto_5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    sub-long/2addr v7, v4

    const-wide/16 v9, 0x9c4

    cmp-long v7, v7, v9

    if-gez v7, :cond_6

    const-string v1, "CameraX"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Retry init. Start time "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, " current time "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7, v0}, LP3/c5;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, v2, Lx/p;->e:Landroid/os/Handler;

    new-instance v7, Lx/o;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lx/o;-><init>(Lx/p;Ljava/util/concurrent/Executor;JLI1/i;)V

    const-string v1, "retry_token"

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_5

    invoke-static {v0, v7}, LK1/e;->o(Landroid/os/Handler;Lx/o;)Z

    goto :goto_6

    :cond_5
    invoke-static {v0, v7}, Landroid/os/Message;->obtain(Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/os/Message;

    move-result-object v2

    iput-object v1, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    const-wide/16 v3, 0x1f4

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_6

    :cond_6
    iget-object v3, v2, Lx/p;->b:Ljava/lang/Object;

    monitor-enter v3

    const/4 v4, 0x3

    :try_start_9
    iput v4, v2, Lx/p;->k:I

    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    instance-of v2, v0, Lz/v;

    if-eqz v2, :cond_7

    const-string v0, "CameraX"

    const-string v2, "The device might underreport the amount of the cameras. Finish the initialize task since we are already reaching the maximum number of retries."

    invoke-static {v0, v2}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v1}, LI1/i;->a(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_7
    instance-of v1, v0, Lx/D;

    if-eqz v1, :cond_8

    invoke-virtual {v6, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto :goto_6

    :cond_8
    new-instance v1, Lx/D;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v6, v1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    :goto_6
    return-void

    :catchall_0
    move-exception v0

    :try_start_a
    monitor-exit v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    throw v0

    :pswitch_0
    iget-object v0, p0, Lr/i;->K:Ljava/lang/Object;

    check-cast v0, Lq/h;

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v0, p0, Lr/i;->L:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Landroid/hardware/camera2/CameraCaptureSession;

    iget-object v0, p0, Lr/i;->M:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/hardware/camera2/CaptureRequest;

    iget-object v0, p0, Lr/i;->N:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Landroid/view/Surface;

    iget-wide v5, p0, Lr/i;->J:J

    invoke-static/range {v1 .. v6}, Lr/c;->a(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
