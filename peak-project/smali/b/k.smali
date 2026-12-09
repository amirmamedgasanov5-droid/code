.class public final synthetic Lb/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:I

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lb/k;->I:I

    iput-object p1, p0, Lb/k;->J:Ljava/lang/Object;

    iput p2, p0, Lb/k;->K:I

    iput-object p3, p0, Lb/k;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 2
    iput p4, p0, Lb/k;->I:I

    iput-object p1, p0, Lb/k;->J:Ljava/lang/Object;

    iput-object p2, p0, Lb/k;->L:Ljava/lang/Object;

    iput p3, p0, Lb/k;->K:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Lb/k;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v0, LV/u0;

    iget-object v0, v0, LV/u0;->c:Ljava/lang/Object;

    check-cast v0, Lz2/b;

    iget v1, p0, Lb/k;->K:I

    iget-object v2, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v2, Ljava/io/Serializable;

    invoke-interface {v0, v1, v2}, Lz2/b;->m(ILjava/io/Serializable;)V

    return-void

    :pswitch_0
    iget-object v0, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v0, Lr/r;

    iget-object v0, v0, Lr/r;->a:Landroid/hardware/camera2/CameraDevice$StateCallback;

    iget-object v1, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/CameraDevice;

    iget v2, p0, Lb/k;->K:I

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraDevice$StateCallback;->onError(Landroid/hardware/camera2/CameraDevice;I)V

    return-void

    :pswitch_1
    iget-object v0, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v0, Lq/h;

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    iget-object v1, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v1, Landroid/hardware/camera2/CameraCaptureSession;

    iget v2, p0, Lb/k;->K:I

    invoke-virtual {v0, v1, v2}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureSequenceAborted(Landroid/hardware/camera2/CameraCaptureSession;I)V

    return-void

    :pswitch_2
    iget-object v0, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v0, LL/e;

    iget-boolean v1, v0, LL/e;->a:Z

    iget-object v2, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v2, LI1/i;

    const/4 v3, 0x0

    if-nez v1, :cond_0

    iget-object v0, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v0, LF0/A;

    iget-object v1, v0, LF0/A;->J:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iput v3, v0, LF0/A;->I:I

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, LF0/i;

    const-string v1, "Camera is not active."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_0
    invoke-virtual {v0}, LL/e;->b()V

    iget-object v1, v0, LL/e;->e:Ljava/lang/Object;

    check-cast v1, LI1/i;

    const/4 v4, 0x1

    if-nez v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    const-string v5, "mRunningCompleter should be null when starting set a new exposure compensation value"

    invoke-static {v5, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v1, v0, LL/e;->f:Ljava/lang/Object;

    check-cast v1, Lq/a0;

    if-nez v1, :cond_2

    move v3, v4

    :cond_2
    const-string v1, "mRunningCaptureResultListener should be null when starting set a new exposure compensation value"

    invoke-static {v1, v3}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance v1, Lq/a0;

    iget v3, p0, Lb/k;->K:I

    invoke-direct {v1, v3, v2}, Lq/a0;-><init>(ILI1/i;)V

    iput-object v1, v0, LL/e;->f:Ljava/lang/Object;

    iput-object v2, v0, LL/e;->e:Ljava/lang/Object;

    iget-object v0, v0, LL/e;->b:Ljava/lang/Object;

    check-cast v0, Lq/j;

    invoke-virtual {v0, v1}, Lq/j;->a(Lq/i;)V

    invoke-virtual {v0}, Lq/j;->u()J

    :goto_1
    return-void

    :pswitch_3
    const-string v0, "this$0"

    iget-object v1, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v1, Lb/l;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$e"

    iget-object v2, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v2, Landroid/content/IntentSender$SendIntentException;

    invoke-static {v2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v3, "androidx.activity.result.contract.action.INTENT_SENDER_REQUEST"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v3, "androidx.activity.result.contract.extra.SEND_INTENT_EXCEPTION"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x0

    iget v3, p0, Lb/k;->K:I

    invoke-virtual {v1, v3, v2, v0}, Lb/l;->a(IILandroid/content/Intent;)Z

    return-void

    :pswitch_4
    iget-object v0, p0, Lb/k;->J:Ljava/lang/Object;

    check-cast v0, Lb/l;

    const-string v1, "this$0"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lb/k;->L:Ljava/lang/Object;

    check-cast v1, LC/f;

    iget-object v1, v1, LC/f;->J:Ljava/lang/Object;

    check-cast v1, Ljava/io/Serializable;

    iget-object v2, v0, Lb/l;->a:Ljava/util/LinkedHashMap;

    iget v3, p0, Lb/k;->K:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    iget-object v3, v0, Lb/l;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/c;

    if-eqz v3, :cond_4

    iget-object v4, v3, Le/c;->a:Le/b;

    goto :goto_2

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_5

    iget-object v3, v0, Lb/l;->g:Landroid/os/Bundle;

    invoke-virtual {v3, v2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    iget-object v0, v0, Lb/l;->f:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_5
    iget-object v3, v3, Le/c;->a:Le/b;

    iget-object v0, v0, Lb/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v3, v1}, Le/b;->g(Ljava/lang/Object;)V

    :cond_6
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
