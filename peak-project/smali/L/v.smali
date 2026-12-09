.class public final synthetic LL/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p5, p0, LL/v;->I:I

    iput-object p1, p0, LL/v;->J:Ljava/lang/Object;

    iput-object p2, p0, LL/v;->K:Ljava/lang/Object;

    iput-object p3, p0, LL/v;->L:Ljava/lang/Object;

    iput-object p4, p0, LL/v;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    const/4 v0, 0x0

    iget-object v1, p0, LL/v;->M:Ljava/lang/Object;

    iget-object v2, p0, LL/v;->L:Ljava/lang/Object;

    iget-object v3, p0, LL/v;->K:Ljava/lang/Object;

    iget-object v4, p0, LL/v;->J:Ljava/lang/Object;

    iget v5, p0, LL/v;->I:I

    packed-switch v5, :pswitch_data_0

    check-cast v4, Lq/h;

    iget-object v0, v4, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    check-cast v3, Landroid/hardware/camera2/CameraCaptureSession;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest;

    check-cast v1, Landroid/hardware/camera2/CaptureFailure;

    invoke-virtual {v0, v3, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V

    return-void

    :pswitch_0
    check-cast v4, Lq/h;

    iget-object v0, v4, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    check-cast v3, Landroid/hardware/camera2/CameraCaptureSession;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest;

    check-cast v1, Landroid/hardware/camera2/CaptureResult;

    invoke-virtual {v0, v3, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureProgressed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureResult;)V

    return-void

    :pswitch_1
    check-cast v4, Lq/h;

    iget-object v0, v4, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    check-cast v3, Landroid/hardware/camera2/CameraCaptureSession;

    check-cast v2, Landroid/hardware/camera2/CaptureRequest;

    check-cast v1, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-virtual {v0, v3, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V

    return-void

    :pswitch_2
    check-cast v4, Lq/t;

    iget-object v5, v4, Lq/t;->X:Ljava/util/HashSet;

    check-cast v3, Lq/X;

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v4, v3}, Lq/t;->A(Lq/X;)LW3/a;

    move-result-object v3

    check-cast v2, Lx/S;

    invoke-virtual {v2}, Lz/D;->a()V

    iget-object v2, v2, Lz/D;->e:LI1/l;

    invoke-static {v2}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [LW3/a;

    aput-object v3, v4, v0

    const/4 v3, 0x1

    aput-object v2, v4, v3

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    new-instance v3, LC/l;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v2

    invoke-direct {v3, v4, v0, v2}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    check-cast v1, LH/e;

    invoke-virtual {v3, v1, v0}, LC/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :pswitch_3
    check-cast v4, LL/x;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "TextureViewImpl"

    const-string v5, "Safe to release surface."

    invoke-static {v0, v5}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v4, LL/x;->l:LL/c;

    const/4 v5, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LL/c;->d()V

    iput-object v5, v4, LL/x;->l:LL/c;

    :cond_0
    check-cast v3, Landroid/view/Surface;

    invoke-virtual {v3}, Landroid/view/Surface;->release()V

    iget-object v0, v4, LL/x;->g:LI1/l;

    check-cast v2, LI1/l;

    if-ne v0, v2, :cond_1

    iput-object v5, v4, LL/x;->g:LI1/l;

    :cond_1
    iget-object v0, v4, LL/x;->h:Lx/V;

    check-cast v1, Lx/V;

    if-ne v0, v1, :cond_2

    iput-object v5, v4, LL/x;->h:Lx/V;

    :cond_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
