.class public final Lr/z;
.super Lr/y;
.source "SourceFile"


# virtual methods
.method public final P()Ljava/util/Set;
    .locals 2

    :try_start_0
    iget-object v0, p0, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Landroid/hardware/camera2/CameraManager;

    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getConcurrentCameraIds()Ljava/util/Set;

    move-result-object v0
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    new-instance v1, Lr/f;

    invoke-direct {v1, v0}, Lr/f;-><init>(Landroid/hardware/camera2/CameraAccessException;)V

    throw v1
.end method
