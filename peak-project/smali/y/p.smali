.class public final synthetic Ly/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, Ly/p;->I:I

    iput-object p1, p0, Ly/p;->J:Ljava/lang/Object;

    iput-object p3, p0, Ly/p;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    iget v0, p0, Ly/p;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Ly/p;->J:Ljava/lang/Object;

    check-cast v0, Lz/K;

    iget-object v1, v0, Lz/K;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v1, p0, Ly/p;->K:Ljava/lang/Object;

    check-cast v1, Lz/L;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lz/K;->J:LL/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lz/L;->a:Lz/r;

    sget-object v2, Lz/r;->N:Lz/r;

    sget-object v3, LL/l;->I:LL/l;

    if-eq v1, v2, :cond_3

    sget-object v2, Lz/r;->O:Lz/r;

    if-eq v1, v2, :cond_3

    sget-object v2, Lz/r;->P:Lz/r;

    if-eq v1, v2, :cond_3

    sget-object v2, Lz/r;->Q:Lz/r;

    if-ne v1, v2, :cond_1

    goto :goto_0

    :cond_1
    sget-object v2, Lz/r;->K:Lz/r;

    if-eq v1, v2, :cond_2

    sget-object v2, Lz/r;->L:Lz/r;

    if-eq v1, v2, :cond_2

    sget-object v2, Lz/r;->J:Lz/r;

    if-ne v1, v2, :cond_4

    :cond_2
    iget-boolean v1, v0, LL/e;->a:Z

    if-nez v1, :cond_4

    invoke-virtual {v0, v3}, LL/e;->c(LL/l;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, LL/c;

    iget-object v3, v0, LL/e;->b:Ljava/lang/Object;

    check-cast v3, Lz/q;

    const/4 v4, 0x0

    invoke-direct {v2, v0, v3, v1, v4}, LL/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v2

    invoke-static {v2}, LC/d;->b(LW3/a;)LC/d;

    move-result-object v2

    new-instance v4, LL/b;

    invoke-direct {v4, v0}, LL/b;-><init>(LL/e;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2, v4, v5}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object v2

    new-instance v4, LL/b;

    invoke-direct {v4, v0}, LL/b;-><init>(LL/e;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v5

    new-instance v6, Lq3/i;

    const/4 v7, 0x1

    invoke-direct {v6, v7, v4}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v6, v5}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object v2

    iput-object v2, v0, LL/e;->f:Ljava/lang/Object;

    new-instance v4, LB/d;

    const/4 v5, 0x6

    invoke-direct {v4, v0, v1, v3, v5}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    new-instance v3, LC/g;

    const/4 v5, 0x0

    invoke-direct {v3, v2, v5, v4}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3, v1}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, LL/e;->a:Z

    goto :goto_1

    :cond_3
    :goto_0
    invoke-virtual {v0, v3}, LL/e;->c(LL/l;)V

    iget-boolean v1, v0, LL/e;->a:Z

    if-eqz v1, :cond_4

    const/4 v1, 0x0

    iput-boolean v1, v0, LL/e;->a:Z

    iget-object v2, v0, LL/e;->f:Ljava/lang/Object;

    check-cast v2, LC/d;

    if-eqz v2, :cond_4

    invoke-interface {v2, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    const/4 v1, 0x0

    iput-object v1, v0, LL/e;->f:Ljava/lang/Object;

    :cond_4
    :goto_1
    return-void

    :pswitch_0
    iget-object v0, p0, Ly/p;->J:Ljava/lang/Object;

    check-cast v0, Ly/h;

    iget-object v0, v0, Ly/h;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/lifecycle/E;

    iget-object v1, p0, Ly/p;->K:Ljava/lang/Object;

    check-cast v1, Lz/K;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/C;->i(Landroidx/lifecycle/F;)V

    return-void

    :pswitch_1
    iget-object v0, p0, Ly/p;->J:Ljava/lang/Object;

    check-cast v0, LC/l;

    invoke-virtual {v0}, LC/l;->isDone()Z

    move-result v1

    if-nez v1, :cond_5

    new-instance v1, Ljava/util/concurrent/TimeoutException;

    const-string v2, "Cannot complete surfaceList within 5000"

    invoke-direct {v1, v2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ly/p;->K:Ljava/lang/Object;

    check-cast v2, LI1/i;

    invoke-virtual {v2, v1}, LI1/i;->b(Ljava/lang/Throwable;)Z

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, LC/l;->cancel(Z)Z

    :cond_5
    return-void

    :pswitch_2
    iget-object v0, p0, Ly/p;->J:Ljava/lang/Object;

    check-cast v0, Lz/D;

    iget-object v1, p0, Ly/p;->K:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v2, v0, Lz/D;->e:LI1/l;

    invoke-virtual {v2}, LI1/l;->get()Ljava/lang/Object;

    const-string v2, "Surface terminated"

    sget-object v3, Lz/D;->n:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    move-result v3

    sget-object v4, Lz/D;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    invoke-virtual {v0, v3, v4, v2}, Lz/D;->e(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v2

    const-string v3, "DeferrableSurface"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unexpected surface termination for "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "\nStack Trace:\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, LP3/c5;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lz/D;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_1
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "DeferrableSurface %s [closed: %b, use_count: %s] terminated with unexpected exception."

    iget-boolean v5, v0, Lz/D;->c:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget v6, v0, Lz/D;->b:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v0, v5, v6}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :pswitch_3
    iget-object v0, p0, Ly/p;->J:Ljava/lang/Object;

    check-cast v0, Ly/f;

    iget-object v0, v0, Ly/f;->c:LV2/x0;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Ly/p;->K:Ljava/lang/Object;

    check-cast v1, Lx/B;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_2
    invoke-interface {v1}, Lx/B;->o()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-interface {v1}, Lx/B;->j()Lx/A;

    move-result-object v3

    invoke-interface {v3}, Lx/A;->d()I

    move-result v3

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v3, v3

    invoke-virtual {v7, v3}, Landroid/graphics/Matrix;->postRotate(F)Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x1

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v3, "createBitmap(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    invoke-static {v2}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v2

    :goto_2
    instance-of v3, v2, Lx4/h;

    if-eqz v3, :cond_7

    const/4 v2, 0x0

    :cond_7
    check-cast v2, Landroid/graphics/Bitmap;

    invoke-interface {v1}, Ljava/lang/AutoCloseable;->close()V

    iget-object v0, v0, LV2/x0;->a:LU4/g;

    invoke-virtual {v0}, LU4/g;->u()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v0, v2}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_8
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
