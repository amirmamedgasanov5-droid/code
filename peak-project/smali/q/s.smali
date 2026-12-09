.class public final Lq/s;
.super Landroid/hardware/camera2/CameraDevice$StateCallback;
.source "SourceFile"


# instance fields
.field public final a:LB/k;

.field public final b:LB/f;

.field public c:Lq/r;

.field public d:Ljava/util/concurrent/ScheduledFuture;

.field public final e:LP3/W7;

.field public final synthetic f:Lq/t;


# direct methods
.method public constructor <init>(Lq/t;LB/k;LB/f;)V
    .locals 0

    iput-object p1, p0, Lq/s;->f:Lq/t;

    invoke-direct {p0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    new-instance p1, LP3/W7;

    invoke-direct {p1, p0}, LP3/W7;-><init>(Lq/s;)V

    iput-object p1, p0, Lq/s;->e:LP3/W7;

    iput-object p2, p0, Lq/s;->a:LB/k;

    iput-object p3, p0, Lq/s;->b:LB/f;

    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 4

    iget-object v0, p0, Lq/s;->d:Ljava/util/concurrent/ScheduledFuture;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Cancelling scheduled re-open: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lq/s;->c:Lq/r;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lq/s;->f:Lq/t;

    const/4 v3, 0x0

    invoke-virtual {v2, v0, v3}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/s;->c:Lq/r;

    const/4 v2, 0x1

    iput-boolean v2, v0, Lq/r;->J:Z

    iput-object v3, p0, Lq/s;->c:Lq/r;

    iget-object v0, p0, Lq/s;->d:Ljava/util/concurrent/ScheduledFuture;

    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v3, p0, Lq/s;->d:Ljava/util/concurrent/ScheduledFuture;

    move v1, v2

    :cond_0
    return v1
.end method

.method public final b()V
    .locals 13

    iget-object v0, p0, Lq/s;->c:Lq/r;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v3, 0x0

    invoke-static {v3, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Lq/s;->d:Ljava/util/concurrent/ScheduledFuture;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v3, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Lq/s;->e:LP3/W7;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    iget-wide v6, v0, LP3/W7;->I:J

    const-wide/16 v8, -0x1

    cmp-long v1, v6, v8

    if-nez v1, :cond_2

    iput-wide v4, v0, LP3/W7;->I:J

    :cond_2
    iget-wide v6, v0, LP3/W7;->I:J

    sub-long/2addr v4, v6

    iget-object v1, v0, LP3/W7;->J:Ljava/lang/Object;

    check-cast v1, Lq/s;

    invoke-virtual {v1}, Lq/s;->c()Z

    move-result v6

    const v7, 0x1b7740

    const/16 v10, 0x2710

    if-nez v6, :cond_3

    move v6, v10

    goto :goto_2

    :cond_3
    move v6, v7

    :goto_2
    int-to-long v11, v6

    cmp-long v4, v4, v11

    iget-object v5, p0, Lq/s;->f:Lq/t;

    if-ltz v4, :cond_5

    iput-wide v8, v0, LP3/W7;->I:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Camera reopening attempted for "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lq/s;->c()Z

    move-result v1

    if-nez v1, :cond_4

    move v7, v10

    :cond_4
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "ms without success."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera2CameraImpl"

    invoke-static {v1, v0}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    invoke-virtual {v5, v0, v3, v2}, Lq/t;->E(ILx/e;Z)V

    goto :goto_3

    :cond_5
    new-instance v1, Lq/r;

    iget-object v2, p0, Lq/s;->a:LB/k;

    invoke-direct {v1, p0, v2}, Lq/r;-><init>(Lq/s;LB/k;)V

    iput-object v1, p0, Lq/s;->c:Lq/r;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attempting camera re-open in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, LP3/W7;->c()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "ms: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lq/s;->c:Lq/r;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " activeResuming = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v5, Lq/t;->e0:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1, v3}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lq/s;->c:Lq/r;

    invoke-virtual {v0}, LP3/W7;->c()I

    move-result v0

    int-to-long v2, v0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v4, p0, Lq/s;->b:LB/f;

    invoke-virtual {v4, v1, v2, v3, v0}, LB/f;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Lq/s;->d:Ljava/util/concurrent/ScheduledFuture;

    :goto_3
    return-void
.end method

.method public final c()Z
    .locals 3

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget-boolean v1, v0, Lq/t;->e0:Z

    if-eqz v1, :cond_0

    iget v0, v0, Lq/t;->R:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public final onClosed(Landroid/hardware/camera2/CameraDevice;)V
    .locals 5

    iget-object v0, p0, Lq/s;->f:Lq/t;

    const-string v1, "CameraDevice.onClosed()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget-object v0, v0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unexpected onClose callback on camera device: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    iget p1, p1, Lq/t;->h0:I

    invoke-static {p1}, Lq/q;->g(I)I

    move-result p1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_4

    const/4 v0, 0x6

    if-eq p1, v0, :cond_2

    const/4 v0, 0x7

    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    invoke-static {v0}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera closed while in state: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p1, p0, Lq/s;->f:Lq/t;

    iget v0, p1, Lq/t;->R:I

    if-eqz v0, :cond_3

    invoke-static {v0}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Camera closed due to error: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Lq/s;->b()V

    goto :goto_2

    :cond_3
    invoke-virtual {p1, v1}, Lq/t;->I(Z)V

    goto :goto_2

    :cond_4
    :goto_1
    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->w()Z

    move-result p1

    invoke-static {v2, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->s()V

    :goto_2
    return-void
.end method

.method public final onDisconnected(Landroid/hardware/camera2/CameraDevice;)V
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lq/s;->f:Lq/t;

    const-string v2, "CameraDevice.onDisconnected()"

    invoke-virtual {v1, v2, v0}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lq/s;->onError(Landroid/hardware/camera2/CameraDevice;I)V

    return-void
.end method

.method public final onError(Landroid/hardware/camera2/CameraDevice;I)V
    .locals 10

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iput-object p1, v0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    iput p2, v0, Lq/t;->R:I

    iget v0, v0, Lq/t;->h0:I

    invoke-static {v0}, Lq/q;->g(I)I

    move-result v0

    const-string v1, " while in "

    const-string v2, " failed with "

    const-string v3, "CameraDevice.onError(): "

    const-string v4, "Camera2CameraImpl"

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object p2, p0, Lq/s;->f:Lq/t;

    iget p2, p2, Lq/t;->h0:I

    invoke-static {p2}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object p2

    const-string v0, "onError() should not be possible from state: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    invoke-static {v0}, Lq/q;->f(I)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " state. Will finish closing camera."

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->p()V

    goto/16 :goto_4

    :pswitch_1
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lq/s;->f:Lq/t;

    iget v6, v6, Lq/t;->h0:I

    invoke-static {v6}, Lq/q;->f(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " state. Will attempt recovering from error."

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x7

    const/4 v7, 0x1

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    if-ne v0, v6, :cond_0

    goto :goto_0

    :cond_0
    move v0, v5

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v7

    :goto_1
    iget-object v8, p0, Lq/s;->f:Lq/t;

    iget v8, v8, Lq/t;->h0:I

    invoke-static {v8}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v8

    const-string v9, "Attempt to handle open error from non open state: "

    invoke-virtual {v9, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    const/4 v0, 0x0

    const/4 v8, 0x2

    if-eq p2, v7, :cond_3

    if-eq p2, v8, :cond_3

    if-eq p2, v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Error observed on open (or opening) camera device "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " closing camera."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x6

    if-ne p2, v3, :cond_2

    goto :goto_2

    :cond_2
    move v1, p1

    :goto_2
    iget-object p2, p0, Lq/s;->f:Lq/t;

    new-instance v2, Lx/e;

    invoke-direct {v2, v1, v0}, Lx/e;-><init>(ILjava/lang/Throwable;)V

    invoke-virtual {p2, p1, v2, v7}, Lq/t;->E(ILx/e;Z)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->p()V

    goto :goto_4

    :cond_3
    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v9, "Attempt to reopen camera["

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] after error["

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "]"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    iget v1, p1, Lq/t;->R:I

    if-eqz v1, :cond_4

    move v5, v7

    :cond_4
    const-string v1, "Can only reopen camera device after error if the camera device is actually in an error state."

    invoke-static {v1, v5}, LO3/S3;->e(Ljava/lang/String;Z)V

    if-eq p2, v7, :cond_6

    if-eq p2, v8, :cond_5

    goto :goto_3

    :cond_5
    move v3, v7

    goto :goto_3

    :cond_6
    move v3, v8

    :goto_3
    new-instance p2, Lx/e;

    invoke-direct {p2, v3, v0}, Lx/e;-><init>(ILjava/lang/Throwable;)V

    invoke-virtual {p1, v6, p2, v7}, Lq/t;->E(ILx/e;Z)V

    invoke-virtual {p1}, Lq/t;->p()V

    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onOpened(Landroid/hardware/camera2/CameraDevice;)V
    .locals 5

    iget-object v0, p0, Lq/s;->f:Lq/t;

    const-string v1, "CameraDevice.onOpened()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iput-object p1, v0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    const/4 v1, 0x0

    iput v1, v0, Lq/t;->R:I

    const-wide/16 v3, -0x1

    iget-object v1, p0, Lq/s;->e:LP3/W7;

    iput-wide v3, v1, LP3/W7;->I:J

    iget v0, v0, Lq/t;->h0:I

    invoke-static {v0}, Lq/q;->g(I)I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    const/4 v1, 0x5

    if-eq v0, v1, :cond_1

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    const/4 p1, 0x7

    if-ne v0, p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget v0, v0, Lq/t;->h0:I

    invoke-static {v0}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "onOpened() should not be possible from state: "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->w()Z

    move-result p1

    invoke-static {v2, p1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    iget-object p1, p1, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->close()V

    iget-object p1, p0, Lq/s;->f:Lq/t;

    iput-object v2, p1, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lq/s;->f:Lq/t;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lq/t;->D(I)V

    iget-object v0, p0, Lq/s;->f:Lq/t;

    iget-object v0, v0, Lq/t;->W:Lz/u;

    invoke-virtual {p1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lq/s;->f:Lq/t;

    iget-object v2, v1, Lq/t;->V:LX3/b;

    iget-object v1, v1, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v1}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, LX3/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lz/u;->d(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lq/s;->f:Lq/t;

    invoke-virtual {p1}, Lq/t;->z()V

    :cond_3
    :goto_1
    return-void
.end method
