.class public final Lq/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/s;


# instance fields
.field public final I:Ly/h;

.field public final J:Lr/w;

.field public final K:LB/k;

.field public final L:Ly/h;

.field public final M:Lk/t;

.field public final N:Lq/j;

.field public final O:Lq/s;

.field public final P:Lq/v;

.field public Q:Landroid/hardware/camera2/CameraDevice;

.field public R:I

.field public S:Lq/X;

.field public final T:Ljava/util/LinkedHashMap;

.field public final U:Lq/o;

.field public final V:LX3/b;

.field public final W:Lz/u;

.field public final X:Ljava/util/HashSet;

.field public Y:LK/d;

.field public final Z:LP3/j5;

.field public final a0:Lq/s0;

.field public final b0:Ljava/util/HashSet;

.field public c0:Lz/n;

.field public final d0:Ljava/lang/Object;

.field public e0:Z

.field public final f0:Lq/Y;

.field public final g0:Lq3/i;

.field public volatile h0:I


# direct methods
.method public constructor <init>(Lr/w;Ljava/lang/String;Lq/v;LX3/b;Lz/u;Ljava/util/concurrent/Executor;Landroid/os/Handler;Lq/Y;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p5

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x1

    iput v5, v1, Lq/t;->h0:I

    new-instance v6, Ly/h;

    const/4 v7, 0x7

    invoke-direct {v6, v7}, Ly/h;-><init>(I)V

    iput-object v6, v1, Lq/t;->L:Ly/h;

    const/4 v7, 0x0

    iput v7, v1, Lq/t;->R:I

    new-instance v8, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v8, v7}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v8, v1, Lq/t;->T:Ljava/util/LinkedHashMap;

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    iput-object v8, v1, Lq/t;->X:Ljava/util/HashSet;

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    iput-object v8, v1, Lq/t;->b0:Ljava/util/HashSet;

    sget-object v8, Lz/o;->a:Lx/w;

    iput-object v8, v1, Lq/t;->c0:Lz/n;

    new-instance v8, Ljava/lang/Object;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    iput-object v8, v1, Lq/t;->d0:Ljava/lang/Object;

    iput-boolean v7, v1, Lq/t;->e0:Z

    iput-object v0, v1, Lq/t;->J:Lr/w;

    move-object/from16 v7, p4

    iput-object v7, v1, Lq/t;->V:LX3/b;

    iput-object v4, v1, Lq/t;->W:Lz/u;

    new-instance v13, LB/f;

    move-object/from16 v14, p7

    invoke-direct {v13, v14}, LB/f;-><init>(Landroid/os/Handler;)V

    new-instance v15, LB/k;

    move-object/from16 v7, p6

    invoke-direct {v15, v7}, LB/k;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v15, v1, Lq/t;->K:LB/k;

    new-instance v7, Lq/s;

    invoke-direct {v7, v1, v15, v13}, Lq/s;-><init>(Lq/t;LB/k;LB/f;)V

    iput-object v7, v1, Lq/t;->O:Lq/s;

    new-instance v7, Ly/h;

    invoke-direct {v7, v2}, Ly/h;-><init>(Ljava/lang/String;)V

    iput-object v7, v1, Lq/t;->I:Ly/h;

    sget-object v7, Lz/r;->O:Lz/r;

    iget-object v6, v6, Ly/h;->J:Ljava/lang/Object;

    check-cast v6, Landroidx/lifecycle/E;

    new-instance v8, Lz/L;

    invoke-direct {v8, v7}, Lz/L;-><init>(Lz/r;)V

    invoke-virtual {v6, v8}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    new-instance v6, Lk/t;

    invoke-direct {v6, v4}, Lk/t;-><init>(Lz/u;)V

    iput-object v6, v1, Lq/t;->M:Lk/t;

    new-instance v12, LP3/j5;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    new-instance v7, Ljava/lang/Object;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-object v7, v12, LP3/j5;->J:Ljava/lang/Object;

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v7, v12, LP3/j5;->K:Ljava/lang/Object;

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v7, v12, LP3/j5;->L:Ljava/lang/Object;

    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v7, v12, LP3/j5;->M:Ljava/lang/Object;

    new-instance v7, Lq/Q;

    invoke-direct {v7, v12}, Lq/Q;-><init>(LP3/j5;)V

    iput-object v7, v12, LP3/j5;->N:Ljava/lang/Object;

    iput-object v15, v12, LP3/j5;->I:Ljava/lang/Object;

    iput-object v12, v1, Lq/t;->Z:LP3/j5;

    move-object/from16 v7, p8

    iput-object v7, v1, Lq/t;->f0:Lq/Y;

    :try_start_0
    invoke-virtual/range {p1 .. p2}, Lr/w;->b(Ljava/lang/String;)Lr/p;

    move-result-object v16

    new-instance v11, Lq/j;

    new-instance v10, Lh4/c;

    const/16 v7, 0x1c

    invoke-direct {v10, v7, v1}, Lh4/c;-><init>(ILjava/lang/Object;)V

    iget-object v9, v3, Lq/v;->h:Lq/p;

    move-object v7, v11

    move-object/from16 v8, v16

    move-object/from16 v17, v9

    move-object v9, v13

    move-object/from16 v18, v10

    move-object v10, v15

    move-object v5, v11

    move-object/from16 v11, v18

    move-object/from16 v18, v12

    move-object/from16 v12, v17

    invoke-direct/range {v7 .. v12}, Lq/j;-><init>(Lr/p;LB/f;LB/k;Lh4/c;Lq/p;)V

    iput-object v5, v1, Lq/t;->N:Lq/j;

    iput-object v3, v1, Lq/t;->P:Lq/v;

    invoke-virtual {v3, v5}, Lq/v;->m(Lq/j;)V

    iget-object v5, v6, Lk/t;->K:Ljava/lang/Object;

    check-cast v5, Landroidx/lifecycle/E;

    iget-object v6, v3, Lq/v;->f:Lq/u;

    invoke-virtual {v6, v5}, Lq/u;->l(Landroidx/lifecycle/E;)V
    :try_end_0
    .catch Lr/f; {:try_start_0 .. :try_end_0} :catch_0

    invoke-static/range {v16 .. v16}, Lq3/i;->x(Lr/p;)Lq3/i;

    move-result-object v5

    iput-object v5, v1, Lq/t;->g0:Lq3/i;

    invoke-virtual/range {p0 .. p0}, Lq/t;->x()Lq/X;

    move-result-object v5

    iput-object v5, v1, Lq/t;->S:Lq/X;

    new-instance v5, Lq/s0;

    iget-object v12, v3, Lq/v;->h:Lq/p;

    sget-object v3, Lt/k;->a:Lq/p;

    move-object v7, v5

    move-object v8, v13

    move-object v9, v15

    move-object/from16 v10, v18

    move-object/from16 v11, p7

    move-object v13, v3

    invoke-direct/range {v7 .. v13}, Lq/s0;-><init>(LB/f;LB/k;LP3/j5;Landroid/os/Handler;Lq/p;Lq/p;)V

    iput-object v5, v1, Lq/t;->a0:Lq/s0;

    new-instance v3, Lq/o;

    invoke-direct {v3, v1, v2}, Lq/o;-><init>(Lq/t;Ljava/lang/String;)V

    iput-object v3, v1, Lq/t;->U:Lq/o;

    new-instance v2, Lq/p;

    invoke-direct {v2, v1}, Lq/p;-><init>(Ljava/lang/Object;)V

    const-string v5, "Camera is already registered: "

    iget-object v6, v4, Lz/u;->b:Ljava/lang/Object;

    monitor-enter v6

    :try_start_1
    iget-object v7, v4, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    xor-int/2addr v7, v8

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v7}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v4, v4, Lz/u;->e:Ljava/util/HashMap;

    new-instance v5, Lz/t;

    invoke-direct {v5, v15, v2, v3}, Lz/t;-><init>(LB/k;Lq/p;Lq/o;)V

    invoke-virtual {v4, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, v0, Lr/w;->a:Lk/t;

    invoke-virtual {v0, v15, v3}, Lk/t;->T(LB/k;Lq/o;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catch_0
    move-exception v0

    new-instance v2, Lx/n;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2
.end method

.method public static F(Ljava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 8

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    invoke-static {v1}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    iget-object v5, v1, Lx/X;->l:Lz/Z;

    iget-object v6, v1, Lx/X;->f:Lz/g0;

    iget-object v1, v1, Lx/X;->g:Lz/f;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lz/f;->a:Landroid/util/Size;

    :goto_1
    move-object v7, v1

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    :goto_2
    new-instance v1, Lq/b;

    move-object v2, v1

    invoke-direct/range {v2 .. v7}, Lq/b;-><init>(Ljava/lang/String;Ljava/lang/Class;Lz/Z;Lz/g0;Landroid/util/Size;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static t(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_5

    const/4 v0, 0x1

    if-eq p0, v0, :cond_4

    const/4 v0, 0x2

    if-eq p0, v0, :cond_3

    const/4 v0, 0x3

    if-eq p0, v0, :cond_2

    const/4 v0, 0x4

    if-eq p0, v0, :cond_1

    const/4 v0, 0x5

    if-eq p0, v0, :cond_0

    const-string p0, "UNKNOWN ERROR"

    return-object p0

    :cond_0
    const-string p0, "ERROR_CAMERA_SERVICE"

    return-object p0

    :cond_1
    const-string p0, "ERROR_CAMERA_DEVICE"

    return-object p0

    :cond_2
    const-string p0, "ERROR_CAMERA_DISABLED"

    return-object p0

    :cond_3
    const-string p0, "ERROR_MAX_CAMERAS_IN_USE"

    return-object p0

    :cond_4
    const-string p0, "ERROR_CAMERA_IN_USE"

    return-object p0

    :cond_5
    const-string p0, "ERROR_NONE"

    return-object p0
.end method

.method public static u(LK/d;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MeteringRepeating"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static v(Lx/X;)Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lx/X;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final A(Lq/X;)LW3/a;
    .locals 7

    const-string v0, "close() should not be possible in state: "

    const-string v1, "The Opener shouldn\'t null in state:"

    const-string v2, "The Opener shouldn\'t null in state:"

    iget-object v3, p1, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget v4, p1, Lq/X;->l:I

    invoke-static {v4}, Lq/q;->g(I)I

    move-result v4

    if-eqz v4, :cond_f

    const/4 v0, 0x1

    const/16 v5, 0x8

    const/4 v6, 0x0

    if-eq v4, v0, :cond_7

    const/4 v0, 0x2

    if-eq v4, v0, :cond_6

    const/4 v0, 0x3

    if-eq v4, v0, :cond_5

    const/4 v0, 0x4

    if-eq v4, v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p1, Lq/X;->g:Lz/Z;

    if-eqz v0, :cond_5

    iget-object v0, p1, Lq/X;->i:Lp/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, Lp/c;->a:Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_1

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_5

    :try_start_1
    invoke-virtual {p1, v0}, Lq/X;->k(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p1, v0}, Lq/X;->f(Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto/16 :goto_8

    :catch_0
    move-exception v0

    :try_start_2
    const-string v1, "CaptureSession"

    const-string v4, "Unable to issue the request before close the capture session"

    invoke-static {v1, v4, v0}, LP3/c5;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_4

    throw v6

    :cond_4
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_5
    :goto_1
    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget v1, p1, Lq/X;->l:I

    invoke-static {v1}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0}, Lq/q0;->p()Z

    const/4 v0, 0x6

    iput v0, p1, Lq/X;->l:I

    iput-object v6, p1, Lq/X;->g:Lz/Z;

    goto :goto_2

    :cond_6
    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget v2, p1, Lq/X;->l:I

    invoke-static {v2}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0}, Lq/q0;->p()Z

    :cond_7
    iput v5, p1, Lq/X;->l:I

    :goto_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v0, "release() should not be possible in state: "

    const-string v1, "The Opener shouldn\'t null in state:"

    const-string v2, "The Opener shouldn\'t null in state:"

    iget-object v4, p1, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v4

    :try_start_3
    iget v3, p1, Lq/X;->l:I

    invoke-static {v3}, Lq/q;->g(I)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    iget-object v0, p1, Lq/X;->f:Lq/q0;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lq/q0;->i()V

    goto :goto_3

    :catchall_1
    move-exception p1

    goto/16 :goto_7

    :cond_8
    :goto_3
    :pswitch_1
    iget-object v0, p1, Lq/X;->i:Lp/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, Lp/c;->a:Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_9

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_a
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_d

    const/4 v0, 0x7

    iput v0, p1, Lq/X;->l:I

    iget-object v1, p1, Lq/X;->e:Lq3/i;

    invoke-static {v0}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0}, Lq/q0;->p()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p1}, Lq/X;->b()V

    goto :goto_5

    :cond_b
    :pswitch_2
    iget-object v0, p1, Lq/X;->m:LI1/l;

    if-nez v0, :cond_c

    new-instance v0, Lq/U;

    invoke-direct {v0, p1}, Lq/U;-><init>(Lq/X;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    iput-object v0, p1, Lq/X;->m:LI1/l;

    :cond_c
    iget-object v0, p1, Lq/X;->m:LI1/l;

    monitor-exit v4

    goto :goto_6

    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_e

    throw v6

    :cond_e
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :pswitch_3
    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget v2, p1, Lq/X;->l:I

    invoke-static {v2}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lq/X;->e:Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0}, Lq/q0;->p()Z

    :pswitch_4
    iput v5, p1, Lq/X;->l:I

    :goto_5
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    sget-object v0, LC/j;->K:LC/j;

    :goto_6
    iget v1, p0, Lq/t;->h0:I

    invoke-static {v1}, Lq/q;->f(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Releasing session in state "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1, v6}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lq/t;->T:Ljava/util/LinkedHashMap;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lk/t;

    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-direct {v1, v2, p0, p1, v3}, Lk/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    new-instance v2, LC/g;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3, v1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v0, v2, p1}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-object v0

    :pswitch_5
    :try_start_4
    new-instance v1, Ljava/lang/IllegalStateException;

    iget p1, p1, Lq/X;->l:I

    invoke-static {p1}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_7
    monitor-exit v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1

    :cond_f
    :try_start_5
    new-instance v1, Ljava/lang/IllegalStateException;

    iget p1, p1, Lq/X;->l:I

    invoke-static {p1}, Lq/q;->i(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_8
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public final B()V
    .locals 6

    iget-object v0, p0, Lq/t;->Y:LK/d;

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MeteringRepeating"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lq/t;->Y:LK/d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lq/t;->Y:LK/d;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lq/t;->I:Ly/h;

    iget-object v3, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/e0;

    iput-boolean v5, v4, Lz/e0;->c:Z

    iget-boolean v4, v4, Lz/e0;->d:Z

    if-nez v4, :cond_1

    invoke-interface {v3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lq/t;->Y:LK/d;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, Lq/t;->Y:LK/d;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-interface {v2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/e0;

    iput-boolean v5, v3, Lz/e0;->d:Z

    iget-boolean v3, v3, Lz/e0;->c:Z

    if-nez v3, :cond_3

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    iget-object v0, p0, Lq/t;->Y:LK/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "MeteringRepeating clear!"

    invoke-static {v1, v2}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, LK/d;->I:Ljava/lang/Object;

    check-cast v1, Lx/S;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lz/D;->a()V

    :cond_4
    const/4 v1, 0x0

    iput-object v1, v0, LK/d;->I:Ljava/lang/Object;

    iput-object v1, p0, Lq/t;->Y:LK/d;

    :cond_5
    return-void
.end method

.method public final C()V
    .locals 4

    iget-object v0, p0, Lq/t;->S:Lq/X;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    const-string v0, "Resetting Capture Session"

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/t;->S:Lq/X;

    iget-object v1, v0, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lq/X;->g:Lz/Z;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v3, v0, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v3

    :try_start_1
    iget-object v1, v0, Lq/X;->b:Ljava/util/ArrayList;

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {p0}, Lq/t;->x()Lq/X;

    move-result-object v3

    iput-object v3, p0, Lq/t;->S:Lq/X;

    invoke-virtual {v3, v2}, Lq/X;->j(Lz/Z;)V

    iget-object v2, p0, Lq/t;->S:Lq/X;

    invoke-virtual {v2, v1}, Lq/X;->f(Ljava/util/List;)V

    invoke-virtual {p0, v0}, Lq/t;->A(Lq/X;)LW3/a;

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public final D(I)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lq/t;->E(ILx/e;Z)V

    return-void
.end method

.method public final E(ILx/e;Z)V
    .locals 10

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Transitioning camera internal state: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lq/t;->h0:I

    invoke-static {v1}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " --> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput p1, p0, Lq/t;->h0:I

    invoke-static {p1}, Lq/q;->g(I)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-static {p1}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object p1

    const-string p3, "Unknown state: "

    invoke-virtual {p3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_0
    sget-object p1, Lz/r;->Q:Lz/r;

    goto :goto_0

    :pswitch_1
    sget-object p1, Lz/r;->P:Lz/r;

    goto :goto_0

    :pswitch_2
    sget-object p1, Lz/r;->N:Lz/r;

    goto :goto_0

    :pswitch_3
    sget-object p1, Lz/r;->M:Lz/r;

    goto :goto_0

    :pswitch_4
    sget-object p1, Lz/r;->L:Lz/r;

    goto :goto_0

    :pswitch_5
    sget-object p1, Lz/r;->K:Lz/r;

    goto :goto_0

    :pswitch_6
    sget-object p1, Lz/r;->J:Lz/r;

    goto :goto_0

    :pswitch_7
    sget-object p1, Lz/r;->O:Lz/r;

    :goto_0
    iget-object v0, p0, Lq/t;->W:Lz/u;

    iget-object v2, v0, Lz/u;->b:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget v3, v0, Lz/u;->f:I

    sget-object v4, Lz/r;->Q:Lz/r;

    const/4 v5, 0x1

    if-ne p1, v4, :cond_1

    iget-object v4, v0, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v4, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/t;

    if-eqz v4, :cond_0

    invoke-virtual {v0}, Lz/u;->b()V

    iget-object v4, v4, Lz/t;->a:Lz/r;

    goto :goto_3

    :cond_0
    move-object v4, v1

    goto :goto_3

    :cond_1
    iget-object v4, v0, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v4, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lz/t;

    const-string v6, "Cannot update state of camera which has not yet been registered. Register with CameraStateRegistry.registerCamera()"

    invoke-static {v4, v6}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v4, Lz/t;->a:Lz/r;

    iput-object p1, v4, Lz/t;->a:Lz/r;

    sget-object v4, Lz/r;->K:Lz/r;

    if-ne p1, v4, :cond_4

    iget-boolean v7, p1, Lz/r;->I:Z

    if-nez v7, :cond_3

    if-ne v6, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v4, v5

    :goto_2
    const-string v7, "Cannot mark camera as opening until camera was successful at calling CameraStateRegistry.tryOpenCamera()"

    invoke-static {v7, v4}, LO3/S3;->e(Ljava/lang/String;Z)V

    :cond_4
    if-eq v6, p1, :cond_5

    invoke-virtual {v0}, Lz/u;->b()V

    :cond_5
    move-object v4, v6

    :goto_3
    const/4 v6, 0x2

    if-ne v4, p1, :cond_6

    monitor-exit v2

    goto/16 :goto_8

    :catchall_0
    move-exception p1

    goto/16 :goto_b

    :cond_6
    iget-object v4, v0, Lz/u;->d:LX3/b;

    iget v4, v4, LX3/b;->I:I

    if-ne v4, v6, :cond_7

    sget-object v4, Lz/r;->M:Lz/r;

    if-ne p1, v4, :cond_7

    invoke-virtual {p0}, Lq/t;->g()Lz/q;

    move-result-object v4

    check-cast v4, Lq/v;

    iget-object v4, v4, Lq/v;->a:Ljava/lang/String;

    iget-object v7, v0, Lz/u;->d:LX3/b;

    invoke-virtual {v7, v4}, LX3/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    invoke-virtual {v0, v4}, Lz/u;->a(Ljava/lang/String;)Lz/t;

    move-result-object v4

    goto :goto_4

    :cond_7
    move-object v4, v1

    :goto_4
    if-ge v3, v5, :cond_9

    iget v3, v0, Lz/u;->f:I

    if-lez v3, :cond_9

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v0, v0, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Map$Entry;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz/t;

    iget-object v8, v8, Lz/t;->a:Lz/r;

    sget-object v9, Lz/r;->J:Lz/r;

    if-ne v8, v9, :cond_8

    invoke-interface {v7}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lx/j;

    invoke-interface {v7}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/t;

    invoke-virtual {v3, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_9
    sget-object v3, Lz/r;->J:Lz/r;

    if-ne p1, v3, :cond_a

    iget v3, v0, Lz/u;->f:I

    if-lez v3, :cond_a

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v0, v0, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/t;

    invoke-virtual {v3, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_a
    move-object v3, v1

    :cond_b
    :goto_6
    if-eqz v3, :cond_c

    if-nez p3, :cond_c

    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_c
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_d

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p3

    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_7
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    iget-object v2, v0, Lz/t;->b:LB/k;

    iget-object v0, v0, Lz/t;->d:Lq/o;

    new-instance v3, Lw1/w;

    const/4 v7, 0x2

    invoke-direct {v3, v7, v0}, Lw1/w;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, LB/k;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    const-string v2, "CameraStateRegistry"

    const-string v3, "Unable to notify camera to open."

    invoke-static {v2, v3, v0}, LP3/c5;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_7

    :cond_d
    if-eqz v4, :cond_e

    :try_start_2
    iget-object p3, v4, Lz/t;->b:LB/k;

    iget-object v0, v4, Lz/t;->c:Lq/p;

    new-instance v2, Lw1/w;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v0}, Lw1/w;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p3, v2}, LB/k;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_8

    :catch_1
    move-exception p3

    const-string v0, "CameraStateRegistry"

    const-string v2, "Unable to notify camera to configure."

    invoke-static {v0, v2, p3}, LP3/c5;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_e
    :goto_8
    iget-object p3, p0, Lq/t;->L:Ly/h;

    iget-object p3, p3, Ly/h;->J:Ljava/lang/Object;

    check-cast p3, Landroidx/lifecycle/E;

    new-instance v0, Lz/L;

    invoke-direct {v0, p1}, Lz/L;-><init>(Lz/r;)V

    invoke-virtual {p3, v0}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    iget-object p3, p0, Lq/t;->M:Lk/t;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    new-instance p2, Ljava/lang/IllegalStateException;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Unknown internal camera state: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :pswitch_8
    new-instance v0, Lx/d;

    const/4 v1, 0x5

    invoke-direct {v0, v1, p2}, Lx/d;-><init>(ILx/e;)V

    goto :goto_9

    :pswitch_9
    new-instance v0, Lx/d;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p2}, Lx/d;-><init>(ILx/e;)V

    goto :goto_9

    :pswitch_a
    new-instance v0, Lx/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p2}, Lx/d;-><init>(ILx/e;)V

    goto :goto_9

    :pswitch_b
    new-instance v0, Lx/d;

    invoke-direct {v0, v6, p2}, Lx/d;-><init>(ILx/e;)V

    goto :goto_9

    :pswitch_c
    iget-object v0, p3, Lk/t;->J:Ljava/lang/Object;

    check-cast v0, Lz/u;

    iget-object v3, v0, Lz/u;->b:Ljava/lang/Object;

    monitor-enter v3

    :try_start_3
    iget-object v0, v0, Lz/u;->e:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/t;

    iget-object v2, v2, Lz/t;->a:Lz/r;

    sget-object v4, Lz/r;->N:Lz/r;

    if-ne v2, v4, :cond_f

    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    new-instance v0, Lx/d;

    invoke-direct {v0, v6, v1}, Lx/d;-><init>(ILx/e;)V

    goto :goto_9

    :catchall_1
    move-exception p1

    goto :goto_a

    :cond_10
    :try_start_4
    monitor-exit v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    new-instance v0, Lx/d;

    invoke-direct {v0, v5, v1}, Lx/d;-><init>(ILx/e;)V

    :goto_9
    const-string v1, "CameraStateMachine"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "New public camera state "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " from "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " and "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p3, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Landroidx/lifecycle/E;

    invoke-virtual {p1}, Landroidx/lifecycle/C;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx/d;

    invoke-static {p1, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    const-string p1, "CameraStateMachine"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Publishing new public camera state "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p3, Lk/t;->K:Ljava/lang/Object;

    check-cast p1, Landroidx/lifecycle/E;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    :cond_11
    return-void

    :goto_a
    :try_start_5
    monitor-exit v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw p1

    :goto_b
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_5
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_9
        :pswitch_8
    .end packed-switch
.end method

.method public final G(Ljava/util/ArrayList;)V
    .locals 11

    iget-object v0, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ly/h;->l()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    move-object v3, v2

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lq/b;

    iget-object v6, p0, Lq/t;->I:Ly/h;

    iget-object v7, v4, Lq/b;->a:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ly/h;->q(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, p0, Lq/t;->I:Ly/h;

    iget-object v7, v4, Lq/b;->a:Ljava/lang/String;

    iget-object v8, v4, Lq/b;->c:Lz/Z;

    iget-object v9, v4, Lq/b;->d:Lz/g0;

    iget-object v6, v6, Ly/h;->K:Ljava/lang/Object;

    check-cast v6, Ljava/util/LinkedHashMap;

    invoke-virtual {v6, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lz/e0;

    if-nez v10, :cond_1

    new-instance v10, Lz/e0;

    invoke-direct {v10, v8, v9}, Lz/e0;-><init>(Lz/Z;Lz/g0;)V

    invoke-interface {v6, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    iput-boolean v5, v10, Lz/e0;->c:Z

    iget-object v5, v4, Lq/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v4, Lq/b;->b:Ljava/lang/Class;

    const-class v6, Lx/J;

    if-ne v5, v6, :cond_0

    iget-object v4, v4, Lq/b;->e:Landroid/util/Size;

    if-eqz v4, :cond_0

    new-instance v3, Landroid/util/Rational;

    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/util/Rational;-><init>(II)V

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "Use cases ["

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, ", "

    invoke-static {v4, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "] now ATTACHED"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    if-eqz v0, :cond_4

    iget-object p1, p0, Lq/t;->N:Lq/j;

    invoke-virtual {p1, v5}, Lq/j;->s(Z)V

    iget-object p1, p0, Lq/t;->N:Lq/j;

    iget-object v0, p1, Lq/j;->K:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget v1, p1, Lq/j;->V:I

    add-int/2addr v1, v5

    iput v1, p1, Lq/j;->V:I

    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    :goto_1
    invoke-virtual {p0}, Lq/t;->i()V

    invoke-virtual {p0}, Lq/t;->K()V

    invoke-virtual {p0}, Lq/t;->J()V

    invoke-virtual {p0}, Lq/t;->C()V

    iget p1, p0, Lq/t;->h0:I

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    invoke-virtual {p0}, Lq/t;->z()V

    goto :goto_3

    :cond_5
    iget p1, p0, Lq/t;->h0:I

    invoke-static {p1}, Lq/q;->g(I)I

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_8

    if-eq p1, v5, :cond_8

    const/4 v4, 0x5

    if-eq p1, v4, :cond_6

    iget p1, p0, Lq/t;->h0:I

    invoke-static {p1}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object p1

    const-string v0, "open() ignored due to being in state: "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3

    :cond_6
    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Lq/t;->D(I)V

    invoke-virtual {p0}, Lq/t;->w()Z

    move-result p1

    if-nez p1, :cond_9

    iget p1, p0, Lq/t;->R:I

    if-nez p1, :cond_9

    iget-object p1, p0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    if-eqz p1, :cond_7

    goto :goto_2

    :cond_7
    move v5, v1

    :goto_2
    const-string p1, "Camera Device should be open if session close is not complete"

    invoke-static {p1, v5}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {p0, v0}, Lq/t;->D(I)V

    invoke-virtual {p0}, Lq/t;->z()V

    goto :goto_3

    :cond_8
    invoke-virtual {p0, v1}, Lq/t;->H(Z)V

    :cond_9
    :goto_3
    if-eqz v3, :cond_a

    iget-object p1, p0, Lq/t;->N:Lq/j;

    iget-object p1, p1, Lq/j;->O:Lq/e0;

    iput-object v3, p1, Lq/e0;->e:Landroid/util/Rational;

    :cond_a
    return-void
.end method

.method public final H(Z)V
    .locals 2

    const-string v0, "Attempting to force open the camera."

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/t;->W:Lz/u;

    invoke-virtual {v0, p0}, Lz/u;->c(Lq/t;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "No cameras available. Waiting for available camera before opening camera."

    invoke-virtual {p0, p1, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lq/t;->D(I)V

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lq/t;->y(Z)V

    return-void
.end method

.method public final I(Z)V
    .locals 2

    const-string v0, "Attempting to open the camera."

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lq/t;->U:Lq/o;

    iget-boolean v0, v0, Lq/o;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lq/t;->W:Lz/u;

    invoke-virtual {v0, p0}, Lz/u;->c(Lq/t;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lq/t;->y(Z)V

    return-void

    :cond_0
    const-string p1, "No cameras available. Waiting for available camera before opening camera."

    invoke-virtual {p0, p1, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lq/t;->D(I)V

    return-void
.end method

.method public final J()V
    .locals 7

    iget-object v0, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lz/Y;

    invoke-direct {v1}, Lz/Y;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v0, Ly/h;->K:Ljava/lang/Object;

    check-cast v3, Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/e0;

    iget-boolean v6, v5, Lz/e0;->d:Z

    if-eqz v6, :cond_0

    iget-boolean v6, v5, Lz/e0;->c:Z

    if-eqz v6, :cond_0

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v5, v5, Lz/e0;->a:Lz/Z;

    invoke-virtual {v1, v5}, Lz/Y;->a(Lz/Z;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Active and attached use case: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " for camera: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "UseCaseAttachState"

    invoke-static {v2, v0}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, v1, Lz/Y;->j:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-boolean v0, v1, Lz/Y;->i:Z

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iget-object v3, p0, Lq/t;->N:Lq/j;

    if-eqz v0, :cond_3

    invoke-virtual {v1}, Lz/Y;->b()Lz/Z;

    move-result-object v0

    iget-object v0, v0, Lz/Z;->f:Lz/x;

    iget v0, v0, Lz/x;->c:I

    iput v0, v3, Lq/j;->c0:I

    iget-object v2, v3, Lq/j;->O:Lq/e0;

    iput v0, v2, Lq/e0;->m:I

    iget-object v2, v3, Lq/j;->U:Lq/K;

    iput v0, v2, Lq/K;->g:I

    invoke-virtual {v3}, Lq/j;->i()Lz/Z;

    move-result-object v0

    invoke-virtual {v1, v0}, Lz/Y;->a(Lz/Z;)V

    invoke-virtual {v1}, Lz/Y;->b()Lz/Z;

    move-result-object v0

    iget-object v1, p0, Lq/t;->S:Lq/X;

    invoke-virtual {v1, v0}, Lq/X;->j(Lz/Z;)V

    goto :goto_2

    :cond_3
    iput v2, v3, Lq/j;->c0:I

    iget-object v0, v3, Lq/j;->O:Lq/e0;

    iput v2, v0, Lq/e0;->m:I

    iget-object v0, v3, Lq/j;->U:Lq/K;

    iput v2, v0, Lq/K;->g:I

    iget-object v0, p0, Lq/t;->S:Lq/X;

    invoke-virtual {v3}, Lq/j;->i()Lz/Z;

    move-result-object v1

    invoke-virtual {v0, v1}, Lq/X;->j(Lz/Z;)V

    :goto_2
    return-void
.end method

.method public final K()V
    .locals 5

    iget-object v0, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ly/h;->m()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/g0;

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v4, Lz/g0;->F:Lz/c;

    invoke-interface {v2, v4, v3}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    or-int/2addr v1, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lq/t;->N:Lq/j;

    iget-object v0, v0, Lq/j;->S:Lq/x0;

    iput-boolean v1, v0, Lq/x0;->c:Z

    return-void
.end method

.method public final c(Lx/X;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p1, Lx/X;->l:Lz/Z;

    iget-object v4, p1, Lx/X;->f:Lz/g0;

    invoke-static {p1}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object v2

    new-instance p1, Lq/m;

    const/4 v5, 0x0

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lq/m;-><init>(Lq/t;Ljava/lang/String;Lz/Z;Lz/g0;I)V

    iget-object v0, p0, Lq/t;->K:LB/k;

    invoke-virtual {v0, p1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final d(Z)V
    .locals 2

    new-instance v0, Lq/n;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0, p1}, Lq/n;-><init>(ILjava/lang/Object;Z)V

    iget-object p1, p0, Lq/t;->K:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final f(Lx/X;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, LH/e;

    const/16 v1, 0x15

    invoke-direct {v0, p0, v1, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Lq/t;->K:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final g()Lz/q;
    .locals 1

    iget-object v0, p0, Lq/t;->P:Lq/v;

    return-object v0
.end method

.method public final h(Lz/n;)V
    .locals 2

    if-nez p1, :cond_0

    sget-object p1, Lz/o;->a:Lx/w;

    :cond_0
    const/4 v0, 0x0

    sget-object v1, Lz/n;->k:Lz/c;

    invoke-interface {p1, v1, v0}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iput-object p1, p0, Lq/t;->c0:Lz/n;

    iget-object p1, p0, Lq/t;->d0:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public final i()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v1}, Ly/h;->k()Lz/Y;

    move-result-object v2

    invoke-virtual {v2}, Lz/Y;->b()Lz/Z;

    move-result-object v2

    iget-object v3, v2, Lz/Z;->f:Lz/x;

    iget-object v4, v3, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v2}, Lz/Z;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v2}, Lz/Z;->b()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v2, v3, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, v0, Lq/t;->Y:LK/d;

    if-nez v2, :cond_7

    new-instance v2, LK/d;

    iget-object v4, v0, Lq/t;->P:Lq/v;

    iget-object v4, v4, Lq/v;->b:Lr/p;

    new-instance v5, Lq/k;

    invoke-direct {v5, v0}, Lq/k;-><init>(Lq/t;)V

    iget-object v6, v0, Lq/t;->f0:Lq/Y;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v7, Lu/c;

    invoke-direct {v7}, Lu/c;-><init>()V

    new-instance v8, Lq/h0;

    invoke-direct {v8}, Lq/h0;-><init>()V

    iput-object v8, v2, LK/d;->K:Ljava/lang/Object;

    iput-object v5, v2, LK/d;->M:Ljava/lang/Object;

    invoke-virtual {v4}, Lr/p;->b()LI0/a;

    move-result-object v4

    const/16 v5, 0x22

    invoke-virtual {v4, v5}, LI0/a;->n(I)[Landroid/util/Size;

    move-result-object v4

    const-string v5, "MeteringRepeating"

    const/4 v8, 0x0

    if-nez v4, :cond_0

    const-string v4, "Can not get output size list."

    invoke-static {v5, v4}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v4, Landroid/util/Size;

    invoke-direct {v4, v8, v8}, Landroid/util/Size;-><init>(II)V

    goto/16 :goto_2

    :cond_0
    iget-object v7, v7, Lu/c;->a:Lt/B;

    if-eqz v7, :cond_3

    const-string v7, "Huawei"

    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v7, "mha-l29"

    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    array-length v9, v4

    move v10, v8

    :goto_0
    if-ge v10, v9, :cond_2

    aget-object v11, v4, v10

    sget-object v12, Lu/c;->c:LA/d;

    sget-object v13, Lu/c;->b:Landroid/util/Size;

    invoke-virtual {v12, v11, v13}, LA/d;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v12

    if-ltz v12, :cond_1

    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_2
    new-array v4, v8, [Landroid/util/Size;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Landroid/util/Size;

    :cond_3
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    new-instance v9, LR1/b;

    const/4 v10, 0x4

    invoke-direct {v9, v10}, LR1/b;-><init>(I)V

    invoke-static {v7, v9}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v6}, Lq/Y;->e()Landroid/util/Size;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    move-result v9

    int-to-long v9, v9

    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    move-result v6

    int-to-long v11, v6

    mul-long/2addr v9, v11

    const-wide/32 v11, 0x4b000

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    array-length v6, v4

    const/4 v11, 0x0

    move v12, v8

    :goto_1
    if-ge v12, v6, :cond_6

    aget-object v13, v4, v12

    invoke-virtual {v13}, Landroid/util/Size;->getWidth()I

    move-result v14

    int-to-long v14, v14

    invoke-virtual {v13}, Landroid/util/Size;->getHeight()I

    move-result v3

    move-object/from16 v16, v4

    int-to-long v3, v3

    mul-long/2addr v14, v3

    cmp-long v3, v14, v9

    if-nez v3, :cond_4

    move-object v4, v13

    goto :goto_2

    :cond_4
    if-lez v3, :cond_5

    if-eqz v11, :cond_6

    move-object v4, v11

    goto :goto_2

    :cond_5
    add-int/lit8 v12, v12, 0x1

    move-object v11, v13

    move-object/from16 v4, v16

    goto :goto_1

    :cond_6
    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Landroid/util/Size;

    :goto_2
    iput-object v4, v2, LK/d;->L:Ljava/lang/Object;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "MeteringSession SurfaceTexture size: "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, LK/d;->f()Lz/Z;

    move-result-object v3

    iput-object v3, v2, LK/d;->J:Ljava/lang/Object;

    iput-object v2, v0, Lq/t;->Y:LK/d;

    :cond_7
    iget-object v2, v0, Lq/t;->Y:LK/d;

    if-eqz v2, :cond_d

    invoke-static {v2}, Lq/t;->u(LK/d;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lq/t;->Y:LK/d;

    iget-object v4, v3, LK/d;->J:Ljava/lang/Object;

    check-cast v4, Lz/Z;

    iget-object v1, v1, Ly/h;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/e0;

    if-nez v5, :cond_8

    new-instance v5, Lz/e0;

    iget-object v3, v3, LK/d;->K:Ljava/lang/Object;

    check-cast v3, Lq/h0;

    invoke-direct {v5, v4, v3}, Lz/e0;-><init>(Lz/Z;Lz/g0;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    const/4 v3, 0x1

    iput-boolean v3, v5, Lz/e0;->c:Z

    iget-object v3, v0, Lq/t;->Y:LK/d;

    iget-object v4, v3, LK/d;->J:Ljava/lang/Object;

    check-cast v4, Lz/Z;

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz/e0;

    if-nez v5, :cond_9

    new-instance v5, Lz/e0;

    iget-object v3, v3, LK/d;->K:Ljava/lang/Object;

    check-cast v3, Lq/h0;

    invoke-direct {v5, v4, v3}, Lz/e0;-><init>(Lz/Z;Lz/g0;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    const/4 v1, 0x1

    iput-boolean v1, v5, Lz/e0;->d:Z

    goto :goto_3

    :cond_a
    const/4 v1, 0x1

    if-ne v5, v1, :cond_b

    if-ne v4, v1, :cond_b

    invoke-virtual/range {p0 .. p0}, Lq/t;->B()V

    goto :goto_3

    :cond_b
    const/4 v1, 0x2

    if-lt v4, v1, :cond_c

    invoke-virtual/range {p0 .. p0}, Lq/t;->B()V

    goto :goto_3

    :cond_c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mMeteringRepeating is ATTACHED, SessionConfig Surfaces: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", CaptureConfig Surfaces: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Camera2CameraImpl"

    invoke-static {v2, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    :goto_3
    return-void
.end method

.method public final j()Ly/h;
    .locals 1

    iget-object v0, p0, Lq/t;->L:Ly/h;

    return-object v0
.end method

.method public final k(Lx/X;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lx/X;->l:Lz/Z;

    iget-object v4, p1, Lx/X;->f:Lz/g0;

    new-instance p1, Lq/m;

    const/4 v5, 0x1

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lq/m;-><init>(Lq/t;Ljava/lang/String;Lz/Z;Lz/g0;I)V

    iget-object v0, p0, Lq/t;->K:LB/k;

    invoke-virtual {v0, p1}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final l()Lz/p;
    .locals 1

    iget-object v0, p0, Lq/t;->N:Lq/j;

    return-object v0
.end method

.method public final m()Lz/n;
    .locals 1

    iget-object v0, p0, Lq/t;->c0:Lz/n;

    return-object v0
.end method

.method public final n(Ljava/util/ArrayList;)V
    .locals 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-static {v0}, Lq/t;->F(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx/X;

    invoke-static {v1}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lq/t;->b0:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Lx/X;->r()V

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance v0, Lq/l;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lq/l;-><init>(Lq/t;Ljava/util/ArrayList;I)V

    iget-object p1, p0, Lq/t;->K:LB/k;

    invoke-virtual {p1, v0}, LB/k;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final o(Ljava/util/ArrayList;)V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    iget-object p1, p0, Lq/t;->N:Lq/j;

    iget-object v1, p1, Lq/j;->K:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget v2, p1, Lq/j;->V:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p1, Lq/j;->V:I

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx/X;

    invoke-static {v2}, Lq/t;->v(Lx/X;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lq/t;->b0:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lx/X;->q()V

    invoke-virtual {v2}, Lx/X;->o()V

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Lq/t;->F(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :try_start_1
    iget-object v0, p0, Lq/t;->K:LB/k;

    new-instance v2, Lq/l;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v1, v3}, Lq/l;-><init>(Lq/t;Ljava/util/ArrayList;I)V

    invoke-virtual {v0, v2}, LB/k;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v1, "Unable to attach use cases."

    invoke-virtual {p0, v1, v0}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p1}, Lq/j;->f()V

    :goto_1
    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final p()V
    .locals 24

    move-object/from16 v7, p0

    iget v0, v7, Lq/t;->h0:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    iget v0, v7, Lq/t;->h0:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_1

    iget v0, v7, Lq/t;->h0:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    iget v0, v7, Lq/t;->R:I

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "closeCamera should only be called in a CLOSING, RELEASING or REOPENING (with error) state. Current state: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v7, Lq/t;->h0:I

    invoke-static {v3}, Lq/q;->h(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " (error: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v7, Lq/t;->R:I

    invoke-static {v3}, Lq/t;->t(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_3

    iget-object v0, v7, Lq/t;->P:Lq/v;

    iget-object v0, v0, Lq/v;->b:Lr/p;

    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->INFO_SUPPORTED_HARDWARE_LEVEL:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v0, v1}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    iget v0, v7, Lq/t;->R:I

    if-nez v0, :cond_3

    new-instance v3, Lq/X;

    iget-object v0, v7, Lq/t;->g0:Lq3/i;

    invoke-direct {v3, v0}, Lq/X;-><init>(Lq3/i;)V

    iget-object v0, v7, Lq/t;->X:Ljava/util/HashSet;

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p0 .. p0}, Lq/t;->C()V

    new-instance v0, Landroid/graphics/SurfaceTexture;

    invoke-direct {v0, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    const/16 v1, 0x280

    const/16 v2, 0x1e0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance v1, Landroid/view/Surface;

    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    new-instance v5, LH/e;

    const/16 v2, 0x13

    invoke-direct {v5, v1, v2, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v4

    sget-object v13, Lz/f;->e:Landroid/util/Range;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lz/O;->a()Lz/O;

    move-result-object v9

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, Lx/S;

    invoke-direct {v15, v1}, Lx/S;-><init>(Landroid/view/Surface;)V

    sget-object v1, Lx/s;->d:Lx/s;

    invoke-static {v15}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v8

    iput-object v1, v8, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v8}, LI0/a;->d()Lz/e;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "Start configAndClose."

    const/4 v8, 0x0

    invoke-virtual {v7, v1, v8}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v1, Lz/Z;

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v10}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v22, Lz/x;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v6, Lz/d0;->b:Lz/d0;

    new-instance v6, Landroid/util/ArrayMap;

    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    move-object/from16 v16, v10

    iget-object v10, v9, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v10}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v18, v10

    move-object/from16 v10, v17

    check-cast v10, Ljava/lang/String;

    move-object/from16 v17, v11

    iget-object v11, v9, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v11, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    invoke-virtual {v6, v10, v11}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v11, v17

    move-object/from16 v10, v18

    goto :goto_2

    :cond_2
    move-object/from16 v17, v11

    new-instance v11, Lz/d0;

    invoke-direct {v11, v6}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    const/4 v6, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    move-object/from16 v9, v22

    move-object/from16 v20, v16

    move-object v10, v12

    move-object/from16 v16, v11

    move-object/from16 v21, v17

    move-object v11, v2

    move/from16 v12, v19

    move-object v2, v14

    move-object v14, v4

    move-object v4, v15

    move v15, v6

    move-object/from16 v17, v18

    invoke-direct/range {v9 .. v17}, Lz/x;-><init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V

    const/16 v23, 0x0

    move-object/from16 v16, v1

    move-object/from16 v17, v8

    move-object/from16 v18, v0

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    move-object/from16 v21, v2

    invoke-direct/range {v16 .. v23}, Lz/Z;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lz/x;Landroid/hardware/camera2/params/InputConfiguration;)V

    iget-object v0, v7, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v7, Lq/t;->a0:Lq/s0;

    invoke-virtual {v2}, Lq/s0;->a()Lq3/i;

    move-result-object v2

    invoke-virtual {v3, v1, v0, v2}, Lq/X;->i(Lz/Z;Landroid/hardware/camera2/CameraDevice;Lq3/i;)LW3/a;

    move-result-object v0

    new-instance v8, LL/v;

    const/4 v6, 0x1

    move-object v1, v8

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v6}, LL/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v1, v7, Lq/t;->K:LB/k;

    invoke-interface {v0, v8, v1}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lq/t;->C()V

    :goto_3
    iget-object v0, v7, Lq/t;->S:Lq/X;

    iget-object v1, v0, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lq/X;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v8, Ljava/util/ArrayList;

    iget-object v2, v0, Lq/X;->b:Ljava/util/ArrayList;

    invoke-direct {v8, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, v0, Lq/X;->b:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_4
    const/4 v8, 0x0

    :goto_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v8, :cond_6

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/x;

    iget-object v1, v1, Lz/x;->e:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/i;

    invoke-virtual {v2}, Lz/i;->a()V

    goto :goto_5

    :cond_6
    return-void

    :goto_6
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final q()Landroid/hardware/camera2/CameraDevice$StateCallback;
    .locals 3

    iget-object v0, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ly/h;->k()Lz/Y;

    move-result-object v0

    invoke-virtual {v0}, Lz/Y;->b()Lz/Z;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, Lz/Z;->b:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, p0, Lq/t;->Z:LP3/j5;

    iget-object v0, v0, LP3/j5;->N:Ljava/lang/Object;

    check-cast v0, Lq/Q;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lq/t;->O:Lq/s;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lq/S;

    invoke-direct {v0}, Landroid/hardware/camera2/CameraDevice$StateCallback;-><init>()V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/camera2/CameraDevice$StateCallback;

    goto :goto_0

    :cond_1
    new-instance v0, Lq/Q;

    invoke-direct {v0, v1}, Lq/Q;-><init>(Ljava/util/ArrayList;)V

    :goto_0
    return-object v0
.end method

.method public final r(Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 3

    invoke-virtual {p0}, Lq/t;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "{"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x3

    const-string v1, "Camera2CameraImpl"

    invoke-static {v0, v1}, LP3/c5;->d(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1, p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    return-void
.end method

.method public final s()V
    .locals 4

    iget v0, p0, Lq/t;->h0:I

    const/4 v1, 0x1

    const/16 v2, 0x8

    const/4 v3, 0x6

    if-eq v0, v2, :cond_1

    iget v0, p0, Lq/t;->h0:I

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v1

    :goto_1
    const/4 v2, 0x0

    invoke-static {v2, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Lq/t;->T:Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    invoke-static {v2, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object v2, p0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    iget v0, p0, Lq/t;->h0:I

    if-ne v0, v3, :cond_2

    invoke-virtual {p0, v1}, Lq/t;->D(I)V

    goto :goto_2

    :cond_2
    iget-object v0, p0, Lq/t;->J:Lr/w;

    iget-object v1, p0, Lq/t;->U:Lq/o;

    iget-object v0, v0, Lr/w;->a:Lk/t;

    invoke-virtual {v0, v1}, Lk/t;->V(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lq/t;->D(I)V

    :goto_2
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lq/t;->P:Lq/v;

    iget-object v2, v2, Lq/v;->a:Ljava/lang/String;

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Camera@%x[id=%s]"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final w()Z
    .locals 1

    iget-object v0, p0, Lq/t;->T:Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lq/t;->X:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final x()Lq/X;
    .locals 3

    iget-object v0, p0, Lq/t;->d0:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    new-instance v1, Lq/X;

    iget-object v2, p0, Lq/t;->g0:Lq3/i;

    invoke-direct {v1, v2}, Lq/X;-><init>(Lq3/i;)V

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final y(Z)V
    .locals 7

    const-string v0, "Unable to open camera due to "

    iget-object v1, p0, Lq/t;->O:Lq/s;

    if-nez p1, :cond_0

    const-wide/16 v2, -0x1

    iget-object p1, v1, Lq/s;->e:LP3/W7;

    iput-wide v2, p1, LP3/W7;->I:J

    :cond_0
    invoke-virtual {v1}, Lq/s;->a()Z

    const-string p1, "Opening camera."

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lq/t;->D(I)V

    const/4 p1, 0x7

    :try_start_0
    iget-object v3, p0, Lq/t;->J:Lr/w;

    iget-object v4, p0, Lq/t;->P:Lq/v;

    iget-object v4, v4, Lq/v;->a:Ljava/lang/String;

    iget-object v5, p0, Lq/t;->K:LB/k;

    invoke-virtual {p0}, Lq/t;->q()Landroid/hardware/camera2/CameraDevice$StateCallback;

    move-result-object v6

    iget-object v3, v3, Lr/w;->a:Lk/t;

    invoke-virtual {v3, v4, v5, v6}, Lk/t;->S(Ljava/lang/String;LB/k;Landroid/hardware/camera2/CameraDevice$StateCallback;)V
    :try_end_0
    .catch Lr/f; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_1

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, p1}, Lq/t;->D(I)V

    invoke-virtual {v1}, Lq/s;->b()V

    goto :goto_2

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/16 v0, 0x2711

    iget v2, v1, Lr/f;->I:I

    if-eq v2, v0, :cond_1

    goto :goto_2

    :cond_1
    new-instance v0, Lx/e;

    invoke-direct {v0, p1, v1}, Lx/e;-><init>(ILjava/lang/Throwable;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1, v0, p1}, Lq/t;->E(ILx/e;Z)V

    :goto_2
    return-void
.end method

.method public final z()V
    .locals 12

    iget v0, p0, Lq/t;->h0:I

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    const/4 v1, 0x0

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v0}, Ly/h;->k()Lz/Y;

    move-result-object v0

    iget-boolean v4, v0, Lz/Y;->j:Z

    if-eqz v4, :cond_7

    iget-boolean v4, v0, Lz/Y;->i:Z

    if-eqz v4, :cond_7

    iget-object v4, p0, Lq/t;->W:Lz/u;

    iget-object v5, p0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v5}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lq/t;->V:LX3/b;

    iget-object v7, p0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v7}, Landroid/hardware/camera2/CameraDevice;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, LX3/b;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lz/u;->d(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Unable to create capture session in camera operating mode = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lq/t;->V:LX3/b;

    iget v2, v2, LX3/b;->I:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iget-object v4, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v4}, Ly/h;->l()Ljava/util/Collection;

    move-result-object v4

    iget-object v5, p0, Lq/t;->I:Ly/h;

    invoke-virtual {v5}, Ly/h;->m()Ljava/util/Collection;

    move-result-object v5

    sget-object v6, Lq/j0;->a:Lz/c;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/Z;

    iget-object v8, v7, Lz/Z;->f:Lz/x;

    iget-object v8, v8, Lz/x;->b:Lz/P;

    sget-object v9, Lq/j0;->a:Lz/c;

    iget-object v8, v8, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v8, v9}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v7}, Lz/Z;->b()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-eq v8, v3, :cond_3

    invoke-virtual {v7}, Lz/Z;->b()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "SessionConfig has stream use case but also contains %d surfaces, abort populateSurfaceToStreamUseCaseMapping()."

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "Camera2CameraImpl"

    invoke-static {v4, v3}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    iget-object v7, v7, Lz/Z;->f:Lz/x;

    iget-object v7, v7, Lz/x;->b:Lz/P;

    iget-object v7, v7, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v7, v9}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v2

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/Z;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz/g0;

    invoke-interface {v8}, Lz/g0;->l()Lz/i0;

    move-result-object v8

    sget-object v10, Lz/i0;->N:Lz/i0;

    if-ne v8, v10, :cond_4

    invoke-virtual {v7}, Lz/Z;->b()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lz/D;

    const-wide/16 v10, 0x1

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v1, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    iget-object v8, v7, Lz/Z;->f:Lz/x;

    iget-object v8, v8, Lz/x;->b:Lz/P;

    iget-object v8, v8, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v8, v9}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-virtual {v7}, Lz/Z;->b()Ljava/util/List;

    move-result-object v8

    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz/D;

    iget-object v7, v7, Lz/Z;->f:Lz/x;

    iget-object v7, v7, Lz/x;->b:Lz/P;

    invoke-virtual {v7, v9}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v1, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_2
    add-int/2addr v5, v3

    goto :goto_1

    :cond_6
    :goto_3
    iget-object v3, p0, Lq/t;->S:Lq/X;

    iget-object v4, v3, Lq/X;->a:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iput-object v1, v3, Lq/X;->o:Ljava/util/HashMap;

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p0, Lq/t;->S:Lq/X;

    invoke-virtual {v0}, Lz/Y;->b()Lz/Z;

    move-result-object v0

    iget-object v3, p0, Lq/t;->Q:Landroid/hardware/camera2/CameraDevice;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, p0, Lq/t;->a0:Lq/s0;

    invoke-virtual {v4}, Lq/s0;->a()Lq3/i;

    move-result-object v4

    invoke-virtual {v1, v0, v3, v4}, Lq/X;->i(Lz/Z;Landroid/hardware/camera2/CameraDevice;Lq3/i;)LW3/a;

    move-result-object v0

    new-instance v1, Lq3/i;

    const/16 v3, 0x17

    invoke-direct {v1, v3, p0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    iget-object v3, p0, Lq/t;->K:LB/k;

    new-instance v4, LC/g;

    invoke-direct {v4, v0, v2, v1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v0, v4, v3}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_7
    const-string v0, "Unable to create capture session due to conflicting configurations"

    invoke-virtual {p0, v0, v1}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
