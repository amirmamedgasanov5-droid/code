.class public final synthetic Lq/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements LC/a;


# instance fields
.field public final synthetic I:Ls/q;

.field public final synthetic J:Ljava/util/List;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LC/e;Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/p0;->K:Ljava/lang/Object;

    iput-object p2, p0, Lq/p0;->L:Ljava/lang/Object;

    iput-object p3, p0, Lq/p0;->I:Ls/q;

    iput-object p4, p0, Lq/p0;->J:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>(Lq/q0;Ljava/util/List;Lr/l;Ls/q;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq/p0;->K:Ljava/lang/Object;

    iput-object p2, p0, Lq/p0;->J:Ljava/util/List;

    iput-object p3, p0, Lq/p0;->L:Ljava/lang/Object;

    iput-object p4, p0, Lq/p0;->I:Ls/q;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 3

    check-cast p1, Ljava/util/List;

    iget-object p1, p0, Lq/p0;->K:Ljava/lang/Object;

    check-cast p1, LC/e;

    iget-object v0, p0, Lq/p0;->I:Ls/q;

    iget-object v1, p0, Lq/p0;->J:Ljava/util/List;

    iget-object p1, p1, LC/e;->J:Ljava/lang/Object;

    check-cast p1, Lq/r0;

    iget-object v2, p0, Lq/p0;->L:Ljava/lang/Object;

    check-cast v2, Landroid/hardware/camera2/CameraDevice;

    invoke-static {p1, v2, v0, v1}, Lq/r0;->s(Lq/r0;Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;

    move-result-object p1

    return-object p1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, Lq/p0;->K:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    iget-object v1, p0, Lq/p0;->J:Ljava/util/List;

    iget-object v2, p0, Lq/p0;->L:Ljava/lang/Object;

    check-cast v2, Lr/l;

    iget-object v3, p0, Lq/p0;->I:Ls/q;

    const-string v4, "openCaptureSession[session="

    iget-object v5, v0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v5

    :try_start_0
    iget-object v6, v0, Lq/q0;->a:Ljava/lang/Object;

    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0}, Lq/q0;->m()V

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v7, :cond_2

    move v7, v8

    :cond_0
    :try_start_2
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lz/D;

    invoke-virtual {v10}, Lz/D;->d()V

    add-int/lit8 v7, v7, 0x1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v10
    :try_end_2
    .catch Lz/C; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-lt v7, v10, :cond_0

    goto :goto_1

    :catch_0
    move-exception p1

    sub-int/2addr v7, v9

    :goto_0
    if-ltz v7, :cond_1

    :try_start_3
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/D;

    invoke-virtual {v0}, Lz/D;->b()V

    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    :cond_1
    throw p1

    :cond_2
    :goto_1
    iput-object v1, v0, Lq/q0;->k:Ljava/util/List;

    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    iget-object v1, v0, Lq/q0;->i:LI1/i;

    if-nez v1, :cond_3

    move v8, v9

    :cond_3
    const-string v1, "The openCaptureSessionCompleter can only set once!"

    invoke-static {v1, v8}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, v0, Lq/q0;->i:LI1/i;

    iget-object p1, v2, Lr/l;->I:Ljava/lang/Object;

    check-cast p1, Lr/s;

    invoke-virtual {p1, v3}, Lr/s;->e(Ls/q;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_5
    monitor-exit v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1

    :goto_2
    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method
