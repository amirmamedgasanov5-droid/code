.class public final Lq/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/p;


# instance fields
.field public final I:Lq/h;

.field public final J:LB/k;

.field public final K:Ljava/lang/Object;

.field public final L:Lr/p;

.field public final M:Lh4/c;

.field public final N:Lz/W;

.field public final O:Lq/e0;

.field public final P:LL/e;

.field public final Q:Lq/u0;

.field public final R:LL/e;

.field public final S:Lq/x0;

.field public final T:Lw/c;

.field public final U:Lq/K;

.field public V:I

.field public volatile W:Z

.field public volatile X:I

.field public final Y:Lq/p;

.field public final Z:LY/B;

.field public final a0:Ljava/util/concurrent/atomic/AtomicLong;

.field public volatile b0:LW3/a;

.field public c0:I

.field public d0:J

.field public final e0:LL/d;


# direct methods
.method public constructor <init>(Lr/p;LB/f;LB/k;Lh4/c;Lq/p;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lq/j;->K:Ljava/lang/Object;

    new-instance v0, Lz/W;

    invoke-direct {v0}, Lz/V;-><init>()V

    iput-object v0, p0, Lq/j;->N:Lz/W;

    const/4 v1, 0x0

    iput v1, p0, Lq/j;->V:I

    iput-boolean v1, p0, Lq/j;->W:Z

    const/4 v1, 0x2

    iput v1, p0, Lq/j;->X:I

    new-instance v1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-direct {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v1, p0, Lq/j;->a0:Ljava/util/concurrent/atomic/AtomicLong;

    sget-object v1, LC/j;->K:LC/j;

    iput-object v1, p0, Lq/j;->b0:LW3/a;

    const/4 v1, 0x1

    iput v1, p0, Lq/j;->c0:I

    iput-wide v2, p0, Lq/j;->d0:J

    new-instance v1, LL/d;

    invoke-direct {v1}, LL/d;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, v1, LL/d;->b:Ljava/lang/Object;

    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, v1, LL/d;->c:Ljava/lang/Object;

    iput-object v1, p0, Lq/j;->e0:LL/d;

    iput-object p1, p0, Lq/j;->L:Lr/p;

    iput-object p4, p0, Lq/j;->M:Lh4/c;

    iput-object p3, p0, Lq/j;->J:LB/k;

    new-instance p4, Lq/h;

    invoke-direct {p4, p3}, Lq/h;-><init>(LB/k;)V

    iput-object p4, p0, Lq/j;->I:Lq/h;

    iget v2, p0, Lq/j;->c0:I

    iget-object v3, v0, Lz/V;->b:Lz/w;

    iput v2, v3, Lz/w;->c:I

    new-instance v2, Lq/T;

    invoke-direct {v2, p4}, Lq/T;-><init>(Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;)V

    iget-object p4, v0, Lz/V;->b:Lz/w;

    invoke-virtual {p4, v2}, Lz/w;->b(Lz/i;)V

    iget-object p4, v0, Lz/V;->b:Lz/w;

    invoke-virtual {p4, v1}, Lz/w;->b(Lz/i;)V

    new-instance p4, LL/e;

    invoke-direct {p4, p0, p1, p3}, LL/e;-><init>(Lq/j;Lr/p;LB/k;)V

    iput-object p4, p0, Lq/j;->R:LL/e;

    new-instance p4, Lq/e0;

    invoke-direct {p4, p0, p2, p3, p5}, Lq/e0;-><init>(Lq/j;LB/f;LB/k;Lq/p;)V

    iput-object p4, p0, Lq/j;->O:Lq/e0;

    new-instance p2, LL/e;

    invoke-direct {p2, p0, p1}, LL/e;-><init>(Lq/j;Lr/p;)V

    iput-object p2, p0, Lq/j;->P:LL/e;

    new-instance p2, Lq/u0;

    invoke-direct {p2, p0, p1}, Lq/u0;-><init>(Lq/j;Lr/p;)V

    iput-object p2, p0, Lq/j;->Q:Lq/u0;

    new-instance p2, Lq/x0;

    invoke-direct {p2, p1}, Lq/x0;-><init>(Lr/p;)V

    iput-object p2, p0, Lq/j;->S:Lq/x0;

    new-instance p2, Lq/p;

    invoke-direct {p2, p5}, Lq/p;-><init>(Lq/p;)V

    iput-object p2, p0, Lq/j;->Y:Lq/p;

    new-instance p2, LY/B;

    const/4 p4, 0x1

    invoke-direct {p2, p5, p4}, LY/B;-><init>(Lq/p;I)V

    iput-object p2, p0, Lq/j;->Z:LY/B;

    new-instance p2, Lw/c;

    invoke-direct {p2, p0, p3}, Lw/c;-><init>(Lq/j;LB/k;)V

    iput-object p2, p0, Lq/j;->T:Lw/c;

    new-instance p2, Lq/K;

    invoke-direct {p2, p0, p1, p5, p3}, Lq/K;-><init>(Lq/j;Lr/p;Lq/p;LB/k;)V

    iput-object p2, p0, Lq/j;->U:Lq/K;

    new-instance p1, Lq/e;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lq/e;-><init>(Lq/j;I)V

    invoke-virtual {p3, p1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static q([II)Z
    .locals 4

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-ne p1, v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static r(Landroid/hardware/camera2/TotalCaptureResult;J)Z
    .locals 4

    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureResult;->getRequest()Landroid/hardware/camera2/CaptureRequest;

    move-result-object p0

    invoke-virtual {p0}, Landroid/hardware/camera2/CaptureRequest;->getTag()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, Lz/d0;

    if-eqz v0, :cond_2

    check-cast p0, Lz/d0;

    iget-object p0, p0, Lz/d0;->a:Landroid/util/ArrayMap;

    const-string v0, "CameraControlSessionUpdateId"

    invoke-virtual {p0, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    if-nez p0, :cond_1

    return v1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    cmp-long p0, v2, p1

    if-ltz p0, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method


# virtual methods
.method public final a(Lq/i;)V
    .locals 1

    iget-object v0, p0, Lq/j;->I:Lq/h;

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b()Lz/A;
    .locals 1

    iget-object v0, p0, Lq/j;->T:Lw/c;

    invoke-virtual {v0}, Lw/c;->a()Lp/b;

    move-result-object v0

    return-object v0
.end method

.method public final c()Landroid/graphics/Rect;
    .locals 2

    iget-object v0, p0, Lq/j;->L:Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_ACTIVE_ARRAY_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final d(I)V
    .locals 2

    invoke-virtual {p0}, Lq/j;->p()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Camera2CameraControlImp"

    const-string v0, "Camera is not active."

    invoke-static {p1, v0}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    iput p1, p0, Lq/j;->X:I

    iget-object p1, p0, Lq/j;->S:Lq/x0;

    iget v0, p0, Lq/j;->X:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    iget v0, p0, Lq/j;->X:I

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :cond_2
    :goto_0
    iput-boolean v1, p1, Lq/x0;->d:Z

    new-instance p1, LC/e;

    const/16 v0, 0xb

    invoke-direct {p1, v0, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    iput-object p1, p0, Lq/j;->b0:LW3/a;

    return-void
.end method

.method public final e(I)LW3/a;
    .locals 4

    invoke-virtual {p0}, Lq/j;->p()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, LF0/i;

    const-string v0, "Camera is not active."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    return-object v0

    :cond_0
    iget-object v0, p0, Lq/j;->R:LL/e;

    iget-object v1, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v1, LF0/A;

    invoke-virtual {v1}, LF0/A;->g()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "ExposureCompensation is not supported"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, LF0/A;->d()Landroid/util/Range;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/Range;->contains(Ljava/lang/Comparable;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Requested ExposureCompensation "

    const-string v3, " is not within valid range ["

    invoke-static {v1, p1, v3}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v2}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".."

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    new-instance p1, LC/j;

    const/4 v1, 0x1

    invoke-direct {p1, v1, v0}, LC/j;-><init>(ILjava/lang/Object;)V

    move-object v0, p1

    goto :goto_0

    :cond_2
    iget-object v2, v1, LF0/A;->J:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iput p1, v1, LF0/A;->I:I

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v1, Lq/B;

    invoke-direct {v1, p1, v0}, Lq/B;-><init>(ILjava/lang/Object;)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    :goto_0
    return-object v0

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final f()V
    .locals 3

    iget-object v0, p0, Lq/j;->K:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lq/j;->V:I

    if-eqz v1, :cond_0

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lq/j;->V:I

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Decrementing use count occurs more times than incrementing"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final g(Lz/W;)V
    .locals 11

    iget-object v0, p0, Lq/j;->S:Lq/x0;

    iget-object v1, v0, Lq/x0;->b:LB/d;

    :goto_0
    iget-object v2, v1, LB/d;->K:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v3, Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v3

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_0

    invoke-virtual {v1}, LB/d;->g()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/B;

    invoke-interface {v2}, Ljava/lang/AutoCloseable;->close()V

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lq/x0;->i:Lx/S;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v3, v0, Lq/x0;->g:Lx/L;

    if-eqz v3, :cond_1

    iget-object v4, v1, Lz/D;->e:LI1/l;

    invoke-static {v4}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v4

    new-instance v5, LG1/a;

    const/16 v6, 0x1b

    invoke-direct {v5, v6, v3}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v3

    invoke-interface {v4, v5, v3}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iput-object v2, v0, Lq/x0;->g:Lx/L;

    :cond_1
    invoke-virtual {v1}, Lz/D;->a()V

    iput-object v2, v0, Lq/x0;->i:Lx/S;

    :cond_2
    iget-object v1, v0, Lq/x0;->j:Landroid/media/ImageWriter;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/media/ImageWriter;->close()V

    iput-object v2, v0, Lq/x0;->j:Landroid/media/ImageWriter;

    :cond_3
    iget-boolean v1, v0, Lq/x0;->c:Z

    if-eqz v1, :cond_4

    goto/16 :goto_6

    :cond_4
    iget-boolean v1, v0, Lq/x0;->f:Z

    if-eqz v1, :cond_5

    goto/16 :goto_6

    :cond_5
    iget-object v1, v0, Lq/x0;->a:Lr/p;

    :try_start_1
    sget-object v3, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v1, v3}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;
    :try_end_1
    .catch Ljava/lang/AssertionError; {:try_start_1 .. :try_end_1} :catch_0

    move-object v2, v1

    goto :goto_1

    :catch_0
    move-exception v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to retrieve StreamConfigurationMap, error = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "ZslControlImpl"

    invoke-static {v3, v1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    const/4 v1, 0x0

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getInputFormats()[I

    move-result-object v3

    if-nez v3, :cond_6

    goto :goto_3

    :cond_6
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getInputFormats()[I

    move-result-object v4

    array-length v5, v4

    move v6, v1

    :goto_2
    if-ge v6, v5, :cond_9

    aget v7, v4, v6

    invoke-virtual {v2, v7}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getInputSizes(I)[Landroid/util/Size;

    move-result-object v8

    if-eqz v8, :cond_7

    new-instance v9, LA/d;

    const/4 v10, 0x1

    invoke-direct {v9, v10}, LA/d;-><init>(Z)V

    invoke-static {v8, v9}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aget-object v8, v8, v1

    invoke-virtual {v3, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_8
    :goto_3
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    :cond_9
    iget-boolean v2, v0, Lq/x0;->e:Z

    if-eqz v2, :cond_f

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    const/16 v2, 0x22

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    iget-object v4, v0, Lq/x0;->a:Lr/p;

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/hardware/camera2/params/StreamConfigurationMap;

    if-nez v4, :cond_a

    goto/16 :goto_6

    :cond_a
    invoke-virtual {v4, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getValidOutputFormatsForInput(I)[I

    move-result-object v4

    if-nez v4, :cond_b

    goto/16 :goto_6

    :cond_b
    array-length v5, v4

    :goto_4
    if-ge v1, v5, :cond_f

    aget v6, v4, v1

    const/16 v7, 0x100

    if-ne v6, v7, :cond_e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Size;

    new-instance v3, Lx/E;

    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    move-result v1

    const/16 v5, 0x9

    invoke-direct {v3, v4, v1, v2, v5}, Lx/E;-><init>(IIII)V

    iget-object v1, v3, Lx/E;->J:LJ/e;

    iput-object v1, v0, Lq/x0;->h:LJ/e;

    new-instance v1, Lx/L;

    invoke-direct {v1, v3}, Lx/L;-><init>(Lz/I;)V

    iput-object v1, v0, Lq/x0;->g:Lx/L;

    new-instance v1, LC/e;

    const/16 v4, 0x13

    invoke-direct {v1, v4, v0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->b()LB/h;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Lx/E;->g(Lz/H;Ljava/util/concurrent/Executor;)V

    new-instance v1, Lx/S;

    iget-object v3, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v3}, Lx/L;->c()Landroid/view/Surface;

    move-result-object v3

    new-instance v4, Landroid/util/Size;

    iget-object v5, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v5}, Lx/L;->a()I

    move-result v5

    iget-object v6, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v6}, Lx/L;->b()I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/util/Size;-><init>(II)V

    invoke-direct {v1, v3, v4, v2}, Lx/S;-><init>(Landroid/view/Surface;Landroid/util/Size;I)V

    iput-object v1, v0, Lq/x0;->i:Lx/S;

    iget-object v2, v0, Lq/x0;->g:Lx/L;

    iget-object v1, v1, Lz/D;->e:LI1/l;

    invoke-static {v1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v1

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, LG1/a;

    const/16 v4, 0x1b

    invoke-direct {v3, v4, v2}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v2

    invoke-interface {v1, v3, v2}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object v1, v0, Lq/x0;->i:Lx/S;

    sget-object v2, Lx/s;->d:Lx/s;

    invoke-static {v1}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v3

    iput-object v2, v3, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v3}, LI0/a;->d()Lz/e;

    move-result-object v2

    iget-object v3, p1, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v2, p1, Lz/V;->b:Lz/w;

    iget-object v2, v2, Lz/w;->a:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lq/x0;->h:LJ/e;

    iget-object v2, p1, Lz/V;->b:Lz/w;

    invoke-virtual {v2, v1}, Lz/w;->b(Lz/i;)V

    iget-object v2, p1, Lz/V;->f:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    new-instance v1, Lq/O;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v0}, Lq/O;-><init>(ILjava/lang/Object;)V

    iget-object v2, p1, Lz/V;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_5

    :cond_d
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5
    new-instance v1, Landroid/hardware/camera2/params/InputConfiguration;

    iget-object v2, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v2}, Lx/L;->a()I

    move-result v2

    iget-object v3, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v3}, Lx/L;->b()I

    move-result v3

    iget-object v0, v0, Lq/x0;->g:Lx/L;

    invoke-virtual {v0}, Lx/L;->f()I

    move-result v0

    invoke-direct {v1, v2, v3, v0}, Landroid/hardware/camera2/params/InputConfiguration;-><init>(III)V

    iput-object v1, p1, Lz/V;->g:Landroid/hardware/camera2/params/InputConfiguration;

    goto :goto_6

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_4

    :cond_f
    :goto_6
    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final h(Z)V
    .locals 3

    iput-boolean p1, p0, Lq/j;->W:Z

    if-nez p1, :cond_0

    new-instance p1, Lz/w;

    invoke-direct {p1}, Lz/w;-><init>()V

    iget v0, p0, Lq/j;->c0:I

    iput v0, p1, Lz/w;->c:I

    const/4 v0, 0x1

    iput-boolean v0, p1, Lz/w;->f:Z

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v1

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v0}, Lq/j;->j(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    sget-object v0, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v0

    invoke-virtual {v1, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v0, Lp/b;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v0, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lz/w;->c(Lz/A;)V

    invoke-virtual {p1}, Lz/w;->d()Lz/x;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lq/j;->t(Ljava/util/List;)V

    :cond_0
    invoke-virtual {p0}, Lq/j;->u()J

    return-void
.end method

.method public final i()Lz/Z;
    .locals 8

    iget-object v0, p0, Lq/j;->N:Lz/W;

    iget v1, p0, Lq/j;->c0:I

    iget-object v2, v0, Lz/V;->b:Lz/w;

    iput v1, v2, Lz/w;->c:I

    new-instance v1, Lp/a;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lp/a;-><init>(I)V

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v2, p0, Lq/j;->O:Lq/e0;

    iget-boolean v4, v2, Lq/e0;->g:Z

    const/4 v5, 0x3

    if-eqz v4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    iget v4, v2, Lq/e0;->m:I

    if-eq v4, v5, :cond_1

    const/4 v4, 0x4

    goto :goto_0

    :cond_1
    move v4, v5

    :goto_0
    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v7, v2, Lq/e0;->a:Lq/j;

    invoke-virtual {v7, v4}, Lq/j;->o(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v6, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v4, v2, Lq/e0;->o:[Landroid/hardware/camera2/params/MeteringRectangle;

    array-length v6, v4

    if-eqz v6, :cond_2

    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v6, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_2
    iget-object v4, v2, Lq/e0;->p:[Landroid/hardware/camera2/params/MeteringRectangle;

    array-length v6, v4

    if-eqz v6, :cond_3

    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v6, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_3
    iget-object v2, v2, Lq/e0;->q:[Landroid/hardware/camera2/params/MeteringRectangle;

    array-length v4, v2

    if-eqz v4, :cond_4

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v4, v2}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_4
    iget-object v2, p0, Lq/j;->Y:Lq/p;

    iget-object v2, v2, Lq/p;->I:Ljava/lang/Object;

    check-cast v2, Landroid/util/Range;

    if-eqz v2, :cond_5

    sget-object v4, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_TARGET_FPS_RANGE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {v1, v4, v2}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    :cond_5
    iget-object v2, p0, Lq/j;->P:LL/e;

    iget-object v2, v2, LL/e;->e:Ljava/lang/Object;

    check-cast v2, Lq/w0;

    invoke-interface {v2, v1}, Lq/w0;->j(Lp/a;)V

    iget-boolean v2, p0, Lq/j;->W:Z

    const/4 v4, 0x2

    if-eqz v2, :cond_6

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    goto :goto_1

    :cond_6
    iget v2, p0, Lq/j;->X:I

    if-eqz v2, :cond_8

    if-eq v2, v3, :cond_a

    :cond_7
    :goto_1
    move v5, v3

    goto :goto_2

    :cond_8
    iget-object v2, p0, Lq/j;->Z:LY/B;

    iget-boolean v5, v2, LY/B;->a:Z

    if-nez v5, :cond_7

    iget-boolean v2, v2, LY/B;->b:Z

    if-eqz v2, :cond_9

    goto :goto_1

    :cond_9
    move v5, v4

    :cond_a
    :goto_2
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-virtual {p0, v5}, Lq/j;->j(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v4, p0, Lq/j;->L:Lr/p;

    sget-object v5, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AWB_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v4, v5}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    const/4 v5, 0x0

    if-nez v4, :cond_c

    :cond_b
    move v3, v5

    goto :goto_3

    :cond_c
    invoke-static {v4, v3}, Lq/j;->q([II)Z

    move-result v6

    if-eqz v6, :cond_d

    goto :goto_3

    :cond_d
    invoke-static {v4, v3}, Lq/j;->q([II)Z

    move-result v4

    if-eqz v4, :cond_b

    :goto_3
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v2, p0, Lq/j;->R:LL/e;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_EXPOSURE_COMPENSATION:Landroid/hardware/camera2/CaptureRequest$Key;

    iget-object v2, v2, LL/e;->c:Ljava/lang/Object;

    check-cast v2, LF0/A;

    iget-object v4, v2, LF0/A;->J:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iget v2, v2, LF0/A;->I:I

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Lp/a;->a(Landroid/hardware/camera2/CaptureRequest$Key;Ljava/lang/Object;)V

    iget-object v2, p0, Lq/j;->T:Lw/c;

    invoke-virtual {v2}, Lw/c;->a()Lp/b;

    move-result-object v2

    invoke-interface {v2}, Lz/A;->d()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/c;

    iget-object v5, v1, Lp/a;->J:Lz/N;

    sget-object v6, Lz/z;->I:Lz/z;

    invoke-interface {v2, v4}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v4, v6, v7}, Lz/N;->o(Lz/c;Lz/z;Ljava/lang/Object;)V

    goto :goto_4

    :cond_e
    new-instance v2, Lp/b;

    iget-object v1, v1, Lp/a;->J:Lz/N;

    invoke-static {v1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v1

    invoke-direct {v2, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    iget-object v0, v0, Lz/V;->b:Lz/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v1

    iput-object v1, v0, Lz/w;->b:Lz/N;

    iget-object v0, p0, Lq/j;->T:Lw/c;

    invoke-virtual {v0}, Lw/c;->a()Lp/b;

    move-result-object v0

    sget-object v1, Lp/b;->P:Lz/c;

    iget-object v0, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lz/A;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_f

    instance-of v1, v0, Ljava/lang/Integer;

    if-eqz v1, :cond_f

    iget-object v1, p0, Lq/j;->N:Lz/W;

    const-string v2, "Camera2CameraControl"

    iget-object v1, v1, Lz/V;->b:Lz/w;

    iget-object v1, v1, Lz/w;->g:Lz/O;

    iget-object v1, v1, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v1, v2, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    iget-object v0, p0, Lq/j;->N:Lz/W;

    const-string v1, "CameraControlSessionUpdateId"

    iget-wide v2, p0, Lq/j;->d0:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget-object v0, v0, Lz/V;->b:Lz/w;

    iget-object v0, v0, Lz/w;->g:Lz/O;

    iget-object v0, v0, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v0, v1, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lq/j;->N:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final j(I)I
    .locals 3

    iget-object v0, p0, Lq/j;->L:Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {v0, p1}, Lq/j;->q([II)Z

    move-result v2

    if-eqz v2, :cond_1

    return p1

    :cond_1
    const/4 p1, 0x1

    invoke-static {v0, p1}, Lq/j;->q([II)Z

    move-result v0

    if-eqz v0, :cond_2

    return p1

    :cond_2
    return v1
.end method

.method public final k(Ljava/util/ArrayList;II)LW3/a;
    .locals 8

    invoke-virtual {p0}, Lq/j;->p()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Camera2CameraControlImp"

    const-string p2, "Camera is not active."

    invoke-static {p1, p2}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, LF0/i;

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    new-instance p2, LC/j;

    const/4 p3, 0x1

    invoke-direct {p2, p3, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    return-object p2

    :cond_0
    iget v4, p0, Lq/j;->X:I

    iget-object v0, p0, Lq/j;->b0:LW3/a;

    invoke-static {v0}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    invoke-static {v0}, LC/d;->b(LW3/a;)LC/d;

    move-result-object v6

    new-instance v7, Lq/d;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lq/d;-><init>(Lq/j;Ljava/util/ArrayList;III)V

    iget-object p1, p0, Lq/j;->J:LB/k;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v7, p1}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object p1

    return-object p1
.end method

.method public final l()V
    .locals 4

    iget-object v0, p0, Lq/j;->T:Lw/c;

    iget-object v1, v0, Lw/c;->e:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance v2, Lp/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lp/a;-><init>(I)V

    iput-object v2, v0, Lw/c;->f:Lp/a;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v1, Lw/a;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lw/a;-><init>(Lw/c;I)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    invoke-static {v0}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    new-instance v1, Lh1/l;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lh1/l;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v2

    invoke-interface {v0, v1, v2}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final m(Lo4/h;)LW3/a;
    .locals 3

    invoke-virtual {p0}, Lq/j;->p()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, LF0/i;

    const-string v0, "Camera is not active."

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    return-object v0

    :cond_0
    iget-object v0, p0, Lq/j;->O:Lq/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LH/h;

    const/4 v2, 0x3

    invoke-direct {v1, v0, v2, p1}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public final n(Lz/A;)V
    .locals 6

    iget-object v0, p0, Lq/j;->T:Lw/c;

    invoke-static {p1}, LJ/c;->a(Lz/A;)LJ/c;

    move-result-object p1

    iget-object p1, p1, LJ/c;->J:Lz/N;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    iget-object v1, v0, Lw/c;->e:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-interface {p1}, Lz/A;->d()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/c;

    iget-object v4, v0, Lw/c;->f:Lp/a;

    iget-object v4, v4, Lp/a;->J:Lz/N;

    invoke-interface {p1, v3}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance p1, Lw/a;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lw/a;-><init>(Lw/c;I)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    new-instance v0, Lh1/l;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lh1/l;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    invoke-interface {p1, v0, v1}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final o(I)I
    .locals 3

    iget-object v0, p0, Lq/j;->L:Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-static {v0, p1}, Lq/j;->q([II)Z

    move-result v2

    if-eqz v2, :cond_1

    return p1

    :cond_1
    const/4 p1, 0x4

    invoke-static {v0, p1}, Lq/j;->q([II)Z

    move-result v2

    if-eqz v2, :cond_2

    return p1

    :cond_2
    const/4 p1, 0x1

    invoke-static {v0, p1}, Lq/j;->q([II)Z

    move-result v0

    if-eqz v0, :cond_3

    return p1

    :cond_3
    return v1
.end method

.method public final p()Z
    .locals 2

    iget-object v0, p0, Lq/j;->K:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p0, Lq/j;->V:I

    monitor-exit v0

    if-lez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final s(Z)V
    .locals 7

    iget-object v0, p0, Lq/j;->O:Lq/e0;

    iget-boolean v1, v0, Lq/e0;->d:Z

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    iput-boolean p1, v0, Lq/e0;->d:Z

    iget-boolean v1, v0, Lq/e0;->d:Z

    if-nez v1, :cond_1

    invoke-virtual {v0}, Lq/e0;->b()V

    :cond_1
    :goto_0
    iget-object v0, p0, Lq/j;->P:LL/e;

    iget-boolean v1, v0, LL/e;->a:Z

    if-ne v1, p1, :cond_2

    goto :goto_2

    :cond_2
    iput-boolean p1, v0, LL/e;->a:Z

    if-nez p1, :cond_4

    iget-object v1, v0, LL/e;->d:Ljava/lang/Object;

    check-cast v1, LN0/a;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, LL/e;->d:Ljava/lang/Object;

    check-cast v2, LN0/a;

    invoke-virtual {v2}, LN0/a;->g()V

    iget-object v2, v0, LL/e;->d:Ljava/lang/Object;

    check-cast v2, LN0/a;

    new-instance v3, LD/a;

    invoke-virtual {v2}, LN0/a;->d()F

    move-result v4

    invoke-virtual {v2}, LN0/a;->b()F

    move-result v5

    invoke-virtual {v2}, LN0/a;->c()F

    move-result v6

    invoke-virtual {v2}, LN0/a;->a()F

    move-result v2

    invoke-direct {v3, v4, v5, v6, v2}, LD/a;-><init>(FFFF)V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    iget-object v4, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v4, Landroidx/lifecycle/E;

    if-ne v1, v2, :cond_3

    invoke-virtual {v4, v3}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v4, v3}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    :goto_1
    iget-object v1, v0, LL/e;->e:Ljava/lang/Object;

    check-cast v1, Lq/w0;

    invoke-interface {v1}, Lq/w0;->x()V

    iget-object v0, v0, LL/e;->b:Ljava/lang/Object;

    check-cast v0, Lq/j;

    invoke-virtual {v0}, Lq/j;->u()J

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_4
    :goto_2
    iget-object v0, p0, Lq/j;->Q:Lq/u0;

    iget-boolean v1, v0, Lq/u0;->b:Z

    const/4 v2, 0x0

    if-ne v1, p1, :cond_5

    goto :goto_4

    :cond_5
    iput-boolean p1, v0, Lq/u0;->b:Z

    if-nez p1, :cond_8

    iget-boolean v1, v0, Lq/u0;->c:Z

    if-eqz v1, :cond_7

    iput-boolean v2, v0, Lq/u0;->c:Z

    iget-object v1, v0, Lq/u0;->d:Ljava/lang/Object;

    check-cast v1, Lq/j;

    invoke-virtual {v1, v2}, Lq/j;->h(Z)V

    iget-object v1, v0, Lq/u0;->e:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/E;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {}, LE3/h;->b()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v1, v3}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    goto :goto_3

    :cond_6
    invoke-virtual {v1, v3}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    :cond_7
    :goto_3
    iget-object v1, v0, Lq/u0;->f:Ljava/lang/Object;

    check-cast v1, LI1/i;

    if-eqz v1, :cond_8

    new-instance v3, LF0/i;

    const-string v4, "Camera is not active."

    invoke-direct {v3, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, LI1/i;->b(Ljava/lang/Throwable;)Z

    const/4 v1, 0x0

    iput-object v1, v0, Lq/u0;->f:Ljava/lang/Object;

    :cond_8
    :goto_4
    iget-object v0, p0, Lq/j;->R:LL/e;

    iget-boolean v1, v0, LL/e;->a:Z

    if-ne p1, v1, :cond_9

    goto :goto_5

    :cond_9
    iput-boolean p1, v0, LL/e;->a:Z

    if-nez p1, :cond_a

    iget-object v1, v0, LL/e;->c:Ljava/lang/Object;

    check-cast v1, LF0/A;

    iget-object v3, v1, LF0/A;->J:Ljava/lang/Object;

    monitor-enter v3

    :try_start_2
    iput v2, v1, LF0/A;->I:I

    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-virtual {v0}, LL/e;->b()V

    goto :goto_5

    :catchall_1
    move-exception p1

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1

    :cond_a
    :goto_5
    iget-object v0, p0, Lq/j;->T:Lw/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lq/n;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, p1}, Lq/n;-><init>(ILjava/lang/Object;Z)V

    iget-object p1, v0, Lw/c;->d:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final t(Ljava/util/List;)V
    .locals 20

    move-object/from16 v0, p0

    iget-object v1, v0, Lq/j;->M:Lh4/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, Lq/t;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/x;

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    invoke-static {}, Lz/N;->j()Lz/N;

    sget-object v7, Lz/f;->e:Landroid/util/Range;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lz/O;->a()Lz/O;

    iget-object v8, v4, Lz/x;->a:Ljava/util/ArrayList;

    invoke-interface {v6, v8}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v8, v4, Lz/x;->b:Lz/P;

    invoke-static {v8}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v8

    iget-object v9, v4, Lz/x;->e:Ljava/util/List;

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v9, Landroid/util/ArrayMap;

    invoke-direct {v9}, Landroid/util/ArrayMap;-><init>()V

    iget-object v10, v4, Lz/x;->g:Lz/d0;

    iget-object v11, v10, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v11}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    iget-object v13, v10, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v13, v12}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v9, v12, v13}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    new-instance v10, Lz/O;

    invoke-direct {v10, v9}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    const/4 v9, 0x5

    iget v11, v4, Lz/x;->c:I

    if-ne v11, v9, :cond_1

    iget-object v9, v4, Lz/x;->h:Lz/m;

    if-eqz v9, :cond_1

    move-object/from16 v19, v9

    goto :goto_2

    :cond_1
    move-object/from16 v19, v5

    :goto_2
    iget-object v5, v4, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    iget-boolean v5, v4, Lz/x;->f:Z

    if-eqz v5, :cond_7

    invoke-virtual {v6}, Ljava/util/HashSet;->isEmpty()Z

    move-result v5

    const-string v9, "Camera2CameraImpl"

    if-nez v5, :cond_2

    const-string v4, "The capture config builder already has surface inside."

    invoke-static {v9, v4}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_2
    iget-object v5, v1, Lq/t;->I:Ly/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v5, Ly/h;->K:Ljava/lang/Object;

    check-cast v5, Ljava/util/LinkedHashMap;

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lz/e0;

    iget-boolean v14, v13, Lz/e0;->d:Z

    if-eqz v14, :cond_3

    iget-boolean v13, v13, Lz/e0;->c:Z

    if-eqz v13, :cond_3

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lz/e0;

    iget-object v12, v12, Lz/e0;->a:Lz/Z;

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    invoke-static {v11}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lz/Z;

    iget-object v11, v11, Lz/Z;->f:Lz/x;

    iget-object v11, v11, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {v11}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_5

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lz/D;

    invoke-virtual {v6, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    invoke-virtual {v6}, Ljava/util/HashSet;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    const-string v4, "Unable to find a repeating surface to attach to CaptureConfig"

    invoke-static {v9, v4}, LP3/c5;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_7
    new-instance v5, Lz/x;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v8}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v13

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v7, Lz/d0;->b:Lz/d0;

    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    iget-object v8, v10, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v8}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v8, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v7, v10, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_8
    new-instance v8, Lz/d0;

    invoke-direct {v8, v7}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    iget v14, v4, Lz/x;->c:I

    iget-object v15, v4, Lz/x;->d:Landroid/util/Range;

    iget-boolean v4, v4, Lz/x;->f:Z

    move-object v11, v5

    move-object/from16 v16, v6

    move/from16 v17, v4

    move-object/from16 v18, v8

    invoke-direct/range {v11 .. v19}, Lz/x;-><init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_9
    const-string v3, "Issue capture request"

    invoke-virtual {v1, v3, v5}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, v1, Lq/t;->S:Lq/X;

    invoke-virtual {v1, v2}, Lq/X;->f(Ljava/util/List;)V

    return-void
.end method

.method public final u()J
    .locals 2

    iget-object v0, p0, Lq/j;->a0:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v0

    iput-wide v0, p0, Lq/j;->d0:J

    iget-object v0, p0, Lq/j;->M:Lh4/c;

    iget-object v0, v0, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    invoke-virtual {v0}, Lq/t;->J()V

    iget-wide v0, p0, Lq/j;->d0:J

    return-wide v0
.end method
