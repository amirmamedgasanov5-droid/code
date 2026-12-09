.class public final synthetic LC/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LI1/j;
.implements Lx/U;
.implements Ln/a;
.implements LC/a;
.implements Le/b;
.implements Landroidx/lifecycle/F;
.implements Lz/H;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LC/e;->I:I

    iput-object p2, p0, LC/e;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lq/F;Lz/w;)V
    .locals 0

    .line 2
    const/16 p1, 0x10

    iput p1, p0, LC/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LC/e;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)LW3/a;
    .locals 4

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    iget v1, p0, LC/e;->I:I

    packed-switch v1, :pswitch_data_0

    check-cast p1, Ljava/lang/Boolean;

    check-cast v0, Lq/F;

    .line 1
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, p1}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    iget-wide v1, v0, Lq/F;->f:J

    new-instance p1, LD/c;

    const/16 v3, 0xe

    invoke-direct {p1, v3}, LD/c;-><init>(I)V

    sget-object v3, Lq/K;->h:Ljava/util/Set;

    .line 3
    new-instance v3, Lq/H;

    invoke-direct {v3, v1, v2, p1}, Lq/H;-><init>(JLD/c;)V

    .line 4
    iget-object p1, v0, Lq/F;->c:Lq/j;

    invoke-virtual {p1, v3}, Lq/j;->a(Lq/i;)V

    .line 5
    iget-object p1, v3, Lq/H;->b:LI1/l;

    goto :goto_0

    .line 6
    :cond_0
    sget-object p1, LC/j;->K:LC/j;

    :goto_0
    return-object p1

    .line 7
    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    .line 8
    check-cast v0, Lx/p;

    .line 9
    iget-object p1, v0, Lx/p;->j:LI1/l;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lx/p;

    .line 10
    sget-object v0, LK/e;->e:LK/e;

    iput-object p1, v0, LK/e;->d:Lx/p;

    .line 11
    iget-object p1, p0, LC/e;->J:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p1}, LB/i;->a(Landroid/content/Context;)Landroid/content/Context;

    return-object v0
.end method

.method public b(LI1/i;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, LC/e;->I:I

    sparse-switch v0, :sswitch_data_0

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lo4/b;

    iput-object p1, v0, Lo4/b;->e:Ljava/lang/Object;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "WaitForRepeatingRequestStart["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_0
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/H;

    iput-object p1, v0, Lq/H;->a:LI1/i;

    const-string p1, "waitFor3AResult"

    return-object p1

    :sswitch_1
    new-instance v0, Lq/E;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, Lq/E;-><init>(ILI1/i;)V

    iget-object p1, p0, LC/e;->J:Ljava/lang/Object;

    check-cast p1, Lz/w;

    invoke-virtual {p1, v0}, Lz/w;->b(Lz/i;)V

    const-string p1, "submitStillCapture"

    return-object p1

    :sswitch_2
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/z;

    iget-object v1, v0, Lq/z;->a:Lq/j;

    iget-object v1, v1, Lq/j;->O:Lq/e0;

    iget-boolean v2, v1, Lq/e0;->d:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    new-instance v1, LF0/i;

    const-string v2, "Camera is not active."

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    goto :goto_0

    :cond_0
    new-instance v2, Lz/w;

    invoke-direct {v2}, Lz/w;-><init>()V

    iget v4, v1, Lq/e0;->m:I

    iput v4, v2, Lz/w;->c:I

    iput-boolean v3, v2, Lz/w;->f:Z

    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v4

    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Lp/b;->F(Landroid/hardware/camera2/CaptureRequest$Key;)Lz/c;

    move-result-object v5

    invoke-virtual {v4, v5, v6}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    new-instance v5, Lp/b;

    invoke-static {v4}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v4

    invoke-direct {v5, v4}, Lq/p;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v5}, Lz/w;->c(Lz/A;)V

    new-instance v4, Lq/E;

    const/4 v5, 0x1

    invoke-direct {v4, v5, p1}, Lq/E;-><init>(ILI1/i;)V

    invoke-virtual {v2, v4}, Lz/w;->b(Lz/i;)V

    iget-object p1, v1, Lq/e0;->a:Lq/j;

    invoke-virtual {v2}, Lz/w;->d()Lz/x;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1, v1}, Lq/j;->t(Ljava/util/List;)V

    :goto_0
    iget-object p1, v0, Lq/z;->b:LY/B;

    iput-boolean v3, p1, LY/B;->b:Z

    const-string p1, "AePreCapture"

    return-object p1

    :sswitch_3
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LH/e;

    const/16 v2, 0xe

    invoke-direct {v1, v0, v2, p1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, v0, Lq/j;->J:LB/k;

    invoke-virtual {p1, v1}, LB/k;->execute(Ljava/lang/Runnable;)V

    const-string p1, "updateSessionConfigAsync"

    return-object p1

    :sswitch_4
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, LL/x;

    iget-object v0, v0, LL/x;->k:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    const-string p1, "textureViewImpl_waitForNextFrame"

    return-object p1

    :sswitch_5
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, LH/s;

    iput-object p1, v0, LH/s;->S:LI1/i;

    const-string p1, "SurfaceOutputImpl close future complete"

    return-object p1

    :sswitch_6
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, LH/q;

    iput-object p1, v0, LH/q;->p:LI1/i;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "SettableFuture hashCode: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :sswitch_7
    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v0

    const/4 v1, 0x0

    iget-object v2, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v2, LW3/a;

    invoke-static {v1, v2, p1, v0}, LC/h;->e(ZLW3/a;LI1/i;LB/a;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "nonCancellationPropagating["

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_7
        0x2 -> :sswitch_6
        0x3 -> :sswitch_5
        0x8 -> :sswitch_4
        0xb -> :sswitch_3
        0xe -> :sswitch_2
        0x10 -> :sswitch_1
        0x11 -> :sswitch_0
    .end sparse-switch
.end method

.method public c(Lx/i;)V
    .locals 4

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    iget v2, p1, Lx/i;->b:I

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LH/d;

    iget v3, v3, LH/d;->f:I

    sub-int/2addr v2, v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LH/d;

    iget-boolean v3, v3, LH/d;->g:Z

    if-eqz v3, :cond_0

    neg-int v2, v2

    :cond_0
    sget-object v3, LA/r;->a:Landroid/graphics/RectF;

    rem-int/lit16 v2, v2, 0x168

    add-int/lit16 v2, v2, 0x168

    rem-int/lit16 v2, v2, 0x168

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LH/r;

    const/4 v3, -0x1

    invoke-virtual {v1, v2, v3}, LH/r;->f(II)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public d(Lz/I;)V
    .locals 3

    iget v0, p0, LC/e;->I:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, LK/d;

    const-string v1, "Failed to acquire latest image"

    :try_start_0
    invoke-interface {p1}, Lz/I;->d()Lx/B;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, LK/d;->o(Lx/B;)V

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :cond_0
    new-instance p1, Lx/z;

    const/4 v2, 0x0

    invoke-direct {p1, v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v0, p1}, LK/d;->r(Lx/z;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :goto_0
    new-instance v2, Lx/z;

    invoke-direct {v2, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, LK/d;->r(Lx/z;)V

    :goto_1
    return-void

    :pswitch_1
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lx/E;

    iget-object v1, v0, Lx/E;->I:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    iget v2, v0, Lx/E;->K:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v0, Lx/E;->K:I

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0, p1}, Lx/E;->m(Lz/I;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1

    :pswitch_2
    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/x0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_3
    invoke-interface {p1}, Lz/I;->d()Lx/B;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v0, v0, Lq/x0;->b:LB/d;

    invoke-virtual {v0, p1}, LB/d;->i(Lx/B;)V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_2

    :catch_1
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to acquire latest image IllegalStateException = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ZslControlImpl"

    invoke-static {v0, p1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public e()V
    .locals 9

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, LK4/e;

    sget-object v1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    sget-object v2, LF0/q;->h:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    const-string v3, "<this>"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v4, 0x0

    move v5, v4

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    const/4 v7, 0x1

    if-nez v5, :cond_1

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    move v5, v7

    move v7, v4

    :cond_1
    if-eqz v7, :cond_0

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_2
    sput-object v3, LF0/q;->h:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :goto_1
    monitor-exit v1

    throw v0
.end method

.method public g(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/c;

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public s(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LC/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/u;

    invoke-virtual {v0, p1}, Landroidx/lifecycle/E;->j(Ljava/lang/Object;)V

    return-void
.end method
