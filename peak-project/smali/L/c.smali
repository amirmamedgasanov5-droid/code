.class public final synthetic LL/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements Lx/U;
.implements LC/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, LL/c;->I:I

    iput-object p1, p0, LL/c;->J:Ljava/lang/Object;

    iput-object p2, p0, LL/c;->K:Ljava/lang/Object;

    iput-object p3, p0, LL/c;->L:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;LB/f;LB/k;)V
    .locals 1

    .line 2
    const/4 v0, 0x4

    iput v0, p0, LL/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL/c;->L:Ljava/lang/Object;

    iput-object p2, p0, LL/c;->J:Ljava/lang/Object;

    iput-object p3, p0, LL/c;->K:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lq3/i;LL/e;Lz/s;)V
    .locals 1

    .line 3
    const/4 v0, 0x2

    iput v0, p0, LL/c;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL/c;->K:Ljava/lang/Object;

    iput-object p2, p0, LL/c;->J:Ljava/lang/Object;

    iput-object p3, p0, LL/c;->L:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 14

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const-string v3, "openCaptureSession() should not be possible in state: "

    const-string v4, "openCaptureSession() not execute in state: "

    iget-object v5, p0, LL/c;->J:Ljava/lang/Object;

    check-cast v5, Lq/X;

    iget-object v6, p0, LL/c;->K:Ljava/lang/Object;

    check-cast v6, Lz/Z;

    iget-object v7, p0, LL/c;->L:Ljava/lang/Object;

    check-cast v7, Landroid/hardware/camera2/CameraDevice;

    check-cast p1, Ljava/util/List;

    iget-object v8, v5, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v8

    :try_start_0
    iget v9, v5, Lq/X;->l:I

    invoke-static {v9}, Lq/q;->g(I)I

    move-result v9

    if-eqz v9, :cond_c

    if-eq v9, v2, :cond_c

    const/4 v10, 0x4

    if-eq v9, v1, :cond_0

    if-eq v9, v10, :cond_c

    new-instance p1, Ljava/util/concurrent/CancellationException;

    iget v0, v5, Lq/X;->l:I

    invoke-static {v0}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    invoke-direct {v0, v2, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    monitor-exit v8

    goto/16 :goto_5

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    iget-object v3, v5, Lq/X;->j:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->clear()V

    move v3, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-object v4, v5, Lq/X;->j:Ljava/util/HashMap;

    iget-object v9, v5, Lq/X;->k:Ljava/util/List;

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lz/D;

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/Surface;

    invoke-virtual {v4, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v3, v2

    goto :goto_0

    :cond_1
    iput v10, v5, Lq/X;->l:I

    const-string p1, "CaptureSession"

    const-string v3, "Opening capture session."

    invoke-static {p1, v3}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v5, Lq/X;->d:Lq/W;

    new-instance v3, Lq/W;

    iget-object v4, v6, Lz/Z;->c:Ljava/util/List;

    invoke-direct {v3, v2, v4}, Lq/W;-><init>(ILjava/util/List;)V

    new-array v4, v1, [Lq/n0;

    aput-object p1, v4, v0

    aput-object v3, v4, v2

    new-instance p1, Lq/W;

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lq/W;-><init>(ILjava/util/List;)V

    new-instance v0, Lp/b;

    iget-object v1, v6, Lz/Z;->f:Lz/x;

    iget-object v1, v1, Lz/x;->b:Lz/P;

    invoke-direct {v0, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-static {}, Lp/c;->a()Lp/c;

    move-result-object v3

    sget-object v4, Lp/b;->O:Lz/c;

    invoke-interface {v1, v4, v3}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lp/c;

    iput-object v1, v5, Lq/X;->i:Lp/c;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v1, v1, Lp/c;->a:Ljava/util/HashSet;

    invoke-direct {v3, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v9, 0x0

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v3, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_a

    iget-object v3, v6, Lz/Z;->f:Lz/x;

    new-instance v4, Lz/w;

    invoke-direct {v4, v3}, Lz/w;-><init>(Lz/x;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/x;

    iget-object v3, v3, Lz/x;->b:Lz/P;

    invoke-virtual {v4, v3}, Lz/w;->c(Lz/A;)V

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lp/b;->Q:Lz/c;

    iget-object v0, v0, Lq/p;->I:Ljava/lang/Object;

    check-cast v0, Lz/A;

    invoke-interface {v0, v3, v9}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, v6, Lz/Z;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lz/e;

    iget-object v11, v5, Lq/X;->j:Ljava/util/HashMap;

    invoke-virtual {v5, v10, v11, v0}, Lq/X;->c(Lz/e;Ljava/util/HashMap;Ljava/lang/String;)Ls/h;

    move-result-object v11

    iget-object v12, v5, Lq/X;->o:Ljava/util/HashMap;

    iget-object v13, v10, Lz/e;->a:Lz/D;

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    iget-object v12, v5, Lq/X;->o:Ljava/util/HashMap;

    iget-object v10, v10, Lz/e;->a:Lz/D;

    invoke-virtual {v12, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    iget-object v10, v11, Ls/h;->a:Ls/j;

    invoke-virtual {v10, v12, v13}, Ls/j;->f(J)V

    :cond_5
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    invoke-static {v1}, Lq/X;->d(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, v5, Lq/X;->e:Lq3/i;

    iget-object v1, v1, Lq3/i;->J:Ljava/lang/Object;

    check-cast v1, Lq/q0;

    iput-object p1, v1, Lq/q0;->f:Lq/W;

    new-instance p1, Ls/q;

    new-instance v3, Lq/O;

    invoke-direct {v3, v2, v1}, Lq/O;-><init>(ILjava/lang/Object;)V

    iget-object v1, v1, Lq/q0;->d:LB/k;

    invoke-direct {p1, v0, v1, v3}, Ls/q;-><init>(Ljava/util/ArrayList;LB/k;Lq/O;)V

    iget-object v0, v6, Lz/Z;->f:Lz/x;

    iget v0, v0, Lz/x;->c:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_7

    iget-object v0, v6, Lz/Z;->g:Landroid/hardware/camera2/params/InputConfiguration;

    if-eqz v0, :cond_7

    invoke-static {v0}, Ls/g;->a(Ljava/lang/Object;)Ls/g;

    move-result-object v0

    iget-object v1, p1, Ls/q;->a:Ls/p;

    invoke-interface {v1, v0}, Ls/p;->g(Ls/g;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :try_start_1
    invoke-virtual {v4}, Lz/w;->d()Lz/x;

    move-result-object v0

    if-nez v7, :cond_8

    goto :goto_4

    :cond_8
    iget v1, v0, Lz/x;->c:I

    invoke-virtual {v7, v1}, Landroid/hardware/camera2/CameraDevice;->createCaptureRequest(I)Landroid/hardware/camera2/CaptureRequest$Builder;

    move-result-object v1

    iget-object v0, v0, Lz/x;->b:Lz/P;

    invoke-static {v1, v0}, LP3/h0;->a(Landroid/hardware/camera2/CaptureRequest$Builder;Lz/P;)V

    invoke-virtual {v1}, Landroid/hardware/camera2/CaptureRequest$Builder;->build()Landroid/hardware/camera2/CaptureRequest;

    move-result-object v9

    :goto_4
    if-eqz v9, :cond_9

    iget-object v0, p1, Ls/q;->a:Ls/p;

    invoke-interface {v0, v9}, Ls/p;->e(Landroid/hardware/camera2/CaptureRequest;)V
    :try_end_1
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_9
    :try_start_2
    iget-object v0, v5, Lq/X;->e:Lq3/i;

    iget-object v1, v5, Lq/X;->k:Ljava/util/List;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0, v7, p1, v1}, Lq/q0;->l(Landroid/hardware/camera2/CameraDevice;Ls/q;Ljava/util/List;)LW3/a;

    move-result-object v0

    monitor-exit v8

    goto :goto_5

    :catch_0
    move-exception p1

    new-instance v0, LC/j;

    invoke-direct {v0, v2, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    monitor-exit v8

    goto :goto_5

    :cond_a
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_b

    throw v9

    :cond_b
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_c
    new-instance p1, Ljava/lang/IllegalStateException;

    iget v0, v5, Lq/X;->l:I

    invoke-static {v0}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    new-instance v0, LC/j;

    invoke-direct {v0, v2, p1}, LC/j;-><init>(ILjava/lang/Object;)V

    monitor-exit v8

    :goto_5
    return-object v0

    :goto_6
    monitor-exit v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LL/c;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LL/c;->L:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    new-instance v1, LC/l;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v0}, LC/l;-><init>(Ljava/util/ArrayList;ZLB/a;)V

    new-instance v0, LH/i;

    iget-object v2, p0, LL/c;->K:Ljava/lang/Object;

    check-cast v2, LB/k;

    const/16 v3, 0xa

    invoke-direct {v0, v2, v1, p1, v3}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    iget-object v4, p0, LL/c;->J:Ljava/lang/Object;

    check-cast v4, LB/f;

    const-wide/16 v5, 0x1388

    invoke-virtual {v4, v0, v5, v6, v3}, LB/f;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    new-instance v3, Lw1/w;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v1}, Lw1/w;-><init>(ILjava/lang/Object;)V

    iget-object v4, p1, LI1/i;->c:LI1/m;

    if-eqz v4, :cond_0

    invoke-virtual {v4, v3, v2}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_0
    new-instance v3, Ly/h;

    invoke-direct {v3, p1, v0}, Ly/h;-><init>(LI1/i;Ljava/util/concurrent/ScheduledFuture;)V

    new-instance p1, LC/g;

    const/4 v0, 0x0

    invoke-direct {p1, v1, v0, v3}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, p1, v2}, LC/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    const-string p1, "surfaceList"

    return-object p1

    :pswitch_0
    iget-object v0, p0, LL/c;->J:Ljava/lang/Object;

    check-cast v0, LL/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, LL/d;

    iget-object v1, p0, LL/c;->K:Ljava/lang/Object;

    check-cast v1, Lz/q;

    invoke-direct {v0, p1, v1}, LL/d;-><init>(LI1/i;Lz/q;)V

    iget-object p1, p0, LL/c;->L:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Lz/q;->i(LB/a;LL/d;)V

    const-string p1, "waitForCaptureResult"

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public c(Lx/i;)V
    .locals 8

    iget-object v0, p0, LL/c;->J:Ljava/lang/Object;

    check-cast v0, Lq3/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Preview transformation info updated. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PreviewView"

    invoke-static {v2, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, LL/c;->K:Ljava/lang/Object;

    check-cast v1, Lz/s;

    invoke-interface {v1}, Lz/s;->g()Lz/q;

    move-result-object v1

    invoke-interface {v1}, Lz/q;->b()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LL/m;

    iget-object v4, v0, LL/m;->K:LL/f;

    iget-object v5, p0, LL/c;->L:Ljava/lang/Object;

    check-cast v5, Lx/V;

    iget-object v5, v5, Lx/V;->b:Landroid/util/Size;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Transformation info set: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "PreviewTransform"

    invoke-static {v7, v6}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, p1, Lx/i;->a:Landroid/graphics/Rect;

    iput-object v6, v4, LL/f;->b:Landroid/graphics/Rect;

    iget v6, p1, Lx/i;->b:I

    iput v6, v4, LL/f;->c:I

    iget v6, p1, Lx/i;->c:I

    iput v6, v4, LL/f;->e:I

    iput-object v5, v4, LL/f;->a:Landroid/util/Size;

    iput-boolean v1, v4, LL/f;->f:Z

    iget-boolean v1, p1, Lx/i;->d:Z

    iput-boolean v1, v4, LL/f;->g:Z

    iget-object p1, p1, Lx/i;->e:Landroid/graphics/Matrix;

    iput-object p1, v4, LL/f;->d:Landroid/graphics/Matrix;

    const/4 p1, -0x1

    if-eq v6, p1, :cond_2

    iget-object p1, v0, LL/m;->J:LL/n;

    if-eqz p1, :cond_1

    instance-of p1, p1, LL/u;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    iput-boolean v2, v0, LL/m;->L:Z

    goto :goto_2

    :cond_2
    :goto_1
    iput-boolean v3, v0, LL/m;->L:Z

    :goto_2
    invoke-virtual {v0}, LL/m;->a()V

    return-void
.end method

.method public d()V
    .locals 6

    iget-object v0, p0, LL/c;->K:Ljava/lang/Object;

    check-cast v0, Lq3/i;

    iget-object v1, p0, LL/c;->J:Ljava/lang/Object;

    check-cast v1, LL/e;

    iget-object v2, p0, LL/c;->L:Ljava/lang/Object;

    check-cast v2, Lz/s;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LL/m;

    iget-object v0, v0, LL/m;->N:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v0, LL/l;->I:LL/l;

    invoke-virtual {v1, v0}, LL/e;->c(LL/l;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v1, :cond_0

    :goto_0
    iget-object v0, v1, LL/e;->f:Ljava/lang/Object;

    check-cast v0, LC/d;

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v0, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    iput-object v3, v1, LL/e;->f:Ljava/lang/Object;

    :cond_2
    invoke-interface {v2}, Lz/s;->j()Ly/h;

    move-result-object v0

    iget-object v2, v0, Ly/h;->K:Ljava/lang/Object;

    move-object v3, v2

    check-cast v3, Ljava/util/HashMap;

    monitor-enter v3

    :try_start_0
    iget-object v2, v0, Ly/h;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashMap;

    invoke-virtual {v2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/K;

    if-eqz v1, :cond_3

    iget-object v2, v1, Lz/K;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v2

    new-instance v4, Ly/p;

    const/4 v5, 0x3

    invoke-direct {v4, v0, v5, v1}, Ly/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, LB/f;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_3
    :goto_1
    monitor-exit v3

    return-void

    :goto_2
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
