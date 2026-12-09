.class public final synthetic LH/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LH/s;Ljava/util/concurrent/atomic/AtomicReference;)V
    .locals 1

    .line 1
    const/4 v0, 0x3

    iput v0, p0, LH/e;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LH/e;->K:Ljava/lang/Object;

    iput-object p2, p0, LH/e;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, LH/e;->I:I

    iput-object p1, p0, LH/e;->J:Ljava/lang/Object;

    iput-object p3, p0, LH/e;->K:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    const/16 v0, 0x1b

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget v4, p0, LH/e;->I:I

    packed-switch v4, :pswitch_data_0

    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Ly/f;

    iget-object v0, v0, Ly/f;->c:LV2/x0;

    if-eqz v0, :cond_1

    const-string v1, "exception"

    iget-object v3, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v3, Lx/z;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, LV2/x0;->a:LU4/g;

    invoke-virtual {v0}, LU4/g;->u()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, v2}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_0
    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "One and only one callback is allowed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Ly/o;

    iget-object v0, v0, Ly/o;->M:Ljava/util/ArrayList;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Ly/l;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void

    :pswitch_1
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    iget-object v0, v0, Ly/j;->e:Ly/l;

    invoke-static {}, LE3/h;->a()V

    iget-boolean v1, v0, Ly/l;->g:Z

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, v0, Ly/l;->c:LI1/l;

    iget-object v1, v1, LI1/l;->J:LI1/k;

    invoke-virtual {v1}, LI1/h;->isDone()Z

    move-result v1

    const-string v2, "onImageCaptured() must be called before onFinalResult()"

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Ly/l;->a()V

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lx/z;

    invoke-static {}, LE3/h;->a()V

    iget-object v0, v0, Ly/l;->a:Ly/f;

    new-instance v2, LH/e;

    const/16 v3, 0x1d

    invoke-direct {v2, v0, v3, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Ly/f;->b:Ljava/util/concurrent/Executor;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :pswitch_2
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Ly/j;

    iget-object v0, v0, Ly/j;->e:Ly/l;

    invoke-static {}, LE3/h;->a()V

    iget-boolean v2, v0, Ly/l;->g:Z

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    iget-object v2, v0, Ly/l;->c:LI1/l;

    iget-object v2, v2, LI1/l;->J:LI1/k;

    invoke-virtual {v2}, LI1/h;->isDone()Z

    move-result v2

    const-string v3, "onImageCaptured() must be called before onFinalResult()"

    invoke-static {v3, v2}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Ly/l;->a()V

    iget-object v0, v0, Ly/l;->a:Ly/f;

    new-instance v2, Ly/p;

    iget-object v3, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v3, Lx/B;

    invoke-direct {v2, v0, v1, v3}, Ly/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Ly/f;->b:Ljava/util/concurrent/Executor;

    invoke-interface {v0, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :goto_1
    return-void

    :pswitch_3
    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, Ly/i;

    iget-object v2, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v2, Ly/e;

    iget-object v3, v2, Ly/e;->a:Ly/j;

    :try_start_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1, v2}, Ly/i;->a(Ly/e;)Lx/B;

    move-result-object v1

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v2

    new-instance v4, LH/e;

    const/16 v5, 0x1a

    invoke-direct {v4, v3, v5, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, LB/f;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Lx/z; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_5

    :catch_0
    move-exception v1

    goto :goto_2

    :catch_1
    move-exception v1

    goto :goto_3

    :catch_2
    move-exception v1

    goto :goto_4

    :goto_2
    new-instance v2, Lx/z;

    const-string v4, "Processing failed."

    invoke-direct {v2, v4, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v1

    new-instance v4, LH/e;

    invoke-direct {v4, v3, v0, v2}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v4}, LB/f;->execute(Ljava/lang/Runnable;)V

    goto :goto_5

    :goto_3
    new-instance v2, Lx/z;

    const-string v4, "Processing failed due to low memory."

    invoke-direct {v2, v4, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v1

    new-instance v4, LH/e;

    invoke-direct {v4, v3, v0, v2}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v4}, LB/f;->execute(Ljava/lang/Runnable;)V

    goto :goto_5

    :goto_4
    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v2

    new-instance v4, LH/e;

    invoke-direct {v4, v3, v0, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4}, LB/f;->execute(Ljava/lang/Runnable;)V

    :goto_5
    return-void

    :pswitch_4
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lx/I;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lx/V;

    invoke-interface {v0, v1}, Lx/I;->m(Lx/V;)V

    return-void

    :pswitch_5
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lx/E;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lz/H;

    invoke-interface {v1, v0}, Lz/H;->d(Lz/I;)V

    return-void

    :pswitch_6
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LT3/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lz/H;

    invoke-interface {v1, v0}, Lz/H;->d(Lz/I;)V

    return-void

    :pswitch_7
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Use case "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " INACTIVE"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v2}, Lq/t;->r(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v2, v0, Lq/t;->I:Ly/h;

    iget-object v2, v2, Ly/h;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/LinkedHashMap;

    invoke-interface {v2, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_6

    :cond_4
    invoke-virtual {v2, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/e0;

    iput-boolean v1, v3, Lz/e0;->d:Z

    iget-boolean v1, v3, Lz/e0;->c:Z

    if-nez v1, :cond_5

    invoke-interface {v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_6
    invoke-virtual {v0}, Lq/t;->J()V

    return-void

    :pswitch_8
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/t;

    iget-object v1, v0, Lq/t;->Y:LK/d;

    iget-object v2, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v2, LI1/i;

    if-nez v1, :cond_6

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_6
    invoke-static {v1}, Lq/t;->u(LK/d;)Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Lq/t;->I:Ly/h;

    invoke-virtual {v0, v1}, Ly/h;->q(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v2, v0}, LI1/i;->a(Ljava/lang/Object;)Z

    :goto_7
    return-void

    :pswitch_9
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    return-void

    :pswitch_a
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/h;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v0, v0, Lq/h;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lq/i;

    iget-object v4, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v4, Landroid/hardware/camera2/TotalCaptureResult;

    invoke-interface {v3, v4}, Lq/i;->e(Landroid/hardware/camera2/TotalCaptureResult;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_8
    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    invoke-interface {v0, v1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    :cond_9
    return-void

    :pswitch_b
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, LN3/v;

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, Lz/i;

    invoke-virtual {v1, v0}, Lz/i;->c(LN3/v;)V

    return-void

    :pswitch_c
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, Lz/m;

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, Lz/i;

    invoke-virtual {v1, v0}, Lz/i;->b(Lz/m;)V

    return-void

    :pswitch_d
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/j;

    iget-object v0, v0, Lq/j;->e0:LL/d;

    iget-object v1, v0, LL/d;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/HashSet;

    iget-object v2, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v2, Lz/i;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v0, v0, LL/d;->c:Ljava/lang/Object;

    check-cast v0, Landroid/util/ArrayMap;

    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_e
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq/j;

    invoke-virtual {v0}, Lq/j;->u()J

    move-result-wide v1

    new-instance v4, Lq/f;

    invoke-direct {v4, v0, v1, v2}, Lq/f;-><init>(Lq/j;J)V

    invoke-static {v4}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, LI1/i;

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v2

    invoke-static {v3, v0, v1, v2}, LC/h;->e(ZLW3/a;LI1/i;LB/a;)V

    return-void

    :pswitch_f
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lb/n;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lb/D;

    sget v2, Lb/n;->a0:I

    new-instance v2, LU2/e;

    invoke-direct {v2, v1, v3, v0}, LU2/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Lb/n;->I:Landroidx/lifecycle/w;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    return-void

    :pswitch_10
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Typeface;

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, LM1/b;

    invoke-virtual {v1, v0}, LM1/b;->h(Landroid/graphics/Typeface;)V

    return-void

    :pswitch_11
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LL/x;

    iget-object v1, v0, LL/x;->h:Lx/V;

    if-eqz v1, :cond_a

    iget-object v3, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v3, Lx/V;

    if-ne v1, v3, :cond_a

    iput-object v2, v0, LL/x;->h:Lx/V;

    iput-object v2, v0, LL/x;->g:LI1/l;

    :cond_a
    iget-object v1, v0, LL/x;->l:LL/c;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, LL/c;->d()V

    iput-object v2, v0, LL/x;->l:LL/c;

    :cond_b
    return-void

    :pswitch_12
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, LL/m;

    iget-object v0, v0, LL/m;->S:Lq3/i;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Lx/V;

    invoke-virtual {v0, v1}, Lq3/i;->m(Lx/V;)V

    return-void

    :pswitch_13
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/q;

    iget-boolean v0, v0, Lkotlin/jvm/internal/q;->I:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, LI2/k;

    invoke-virtual {v1, v0}, LI2/k;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_14
    const-string v0, "delete failed ("

    new-instance v2, Lkotlin/jvm/internal/q;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, v2, Lkotlin/jvm/internal/q;->I:Z

    :try_start_1
    sget-object v3, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->b()Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    iget-object v5, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v5, Landroid/content/Context;

    if-eqz v4, :cond_e

    :try_start_2
    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, LJ2/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_d

    const-string v4, "POST"

    const-string v6, "/rest/v1/rpc/delete_my_account"

    const-string v7, "{}"

    sget-object v8, Ly4/t;->I:Ly4/t;

    invoke-static {v4, v6, v7, v3, v8}, LJ2/a;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Lx4/f;

    move-result-object v3

    iget-object v3, v3, Lx4/f;->I:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/16 v4, 0xc8

    if-gt v4, v3, :cond_c

    const/16 v4, 0x12c

    if-ge v3, v4, :cond_c

    goto :goto_9

    :cond_c
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v4

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v3, "not signed in"

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    :goto_9
    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "workout"

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "history"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "current"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v3, "goals"

    invoke-virtual {v0, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v5}, LJ2/a;->i(Landroid/content/Context;)V

    const-string v0, "game"

    const-string v3, "rival"

    const-string v4, "autocount"

    filled-new-array {v0, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v5, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    goto :goto_a

    :catch_3
    iput-boolean v1, v2, Lkotlin/jvm/internal/q;->I:Z

    :cond_f
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, LH/e;

    iget-object v3, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v3, LI2/k;

    const/16 v4, 0x9

    invoke-direct {v1, v3, v4, v2}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_15
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/q;

    iget-boolean v0, v0, Lkotlin/jvm/internal/q;->I:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, LZ2/d;

    invoke-virtual {v1, v0}, LZ2/d;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_16
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, LK4/a;

    sget-object v3, LJ2/a;->a:LJ2/a;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v5, LJ2/a;->d:Lv0/g0;

    invoke-virtual {v5, v4}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :try_start_3
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3, v0}, LJ2/a;->k(Landroid/content/Context;)V

    invoke-static {v2}, LJ2/a;->g(Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v5, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :goto_b
    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_c

    :catchall_0
    move-exception v0

    goto :goto_d

    :catch_4
    move-exception v0

    :try_start_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_10

    const-string v0, "sync failed"

    :cond_10
    invoke-static {v0}, LJ2/a;->g(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v2, LJ2/a;->d:Lv0/g0;

    invoke-virtual {v2, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_b

    :goto_c
    return-void

    :goto_d
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v3, LJ2/a;->d:Lv0/g0;

    invoke-virtual {v3, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    throw v0

    :pswitch_17
    new-instance v0, Lkotlin/jvm/internal/q;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, v0, Lkotlin/jvm/internal/q;->I:Z

    sget-object v2, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->b()Z

    move-result v3

    iget-object v4, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v4, Landroid/content/Context;

    if-eqz v3, :cond_12

    :try_start_5
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, LJ2/a;->k(Landroid/content/Context;)V

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "workout"

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "history"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "current"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "goals"

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {v4}, LJ2/a;->i(Landroid/content/Context;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_5

    goto :goto_e

    :catch_5
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_11

    const-string v2, "sync failed"

    :cond_11
    invoke-static {v2}, LJ2/a;->g(Ljava/lang/String;)V

    iput-boolean v1, v0, Lkotlin/jvm/internal/q;->I:Z

    goto :goto_e

    :cond_12
    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v4}, LJ2/a;->i(Landroid/content/Context;)V

    :goto_e
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, LH/e;

    iget-object v3, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v3, LZ2/d;

    const/4 v4, 0x7

    invoke-direct {v2, v3, v4, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :pswitch_18
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LJ0/d;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, Landroid/util/LongSparseArray;

    invoke-static {v0, v1}, LO3/G2;->a(LJ0/d;Landroid/util/LongSparseArray;)V

    return-void

    :pswitch_19
    iget-object v0, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v0, LH/s;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LU1/a;

    new-instance v2, Lx/g;

    invoke-direct {v2, v0}, Lx/g;-><init>(LH/s;)V

    invoke-interface {v1, v2}, LU1/a;->a(Ljava/lang/Object;)V

    return-void

    :pswitch_1a
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget v1, v0, LH/k;->i:I

    add-int/2addr v1, v3

    iput v1, v0, LH/k;->i:I

    new-instance v1, Landroid/graphics/SurfaceTexture;

    iget-object v2, v0, LH/k;->a:LH/m;

    invoke-virtual {v2, v3}, LH/m;->d(Z)V

    invoke-virtual {v2}, LH/m;->c()V

    iget v2, v2, LH/m;->i:I

    invoke-direct {v1, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iget-object v2, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v2, Lx/V;

    iget-object v3, v2, Lx/V;->b:Landroid/util/Size;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-virtual {v1, v4, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    new-instance v3, Landroid/view/Surface;

    invoke-direct {v3, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    new-instance v4, LH/j;

    invoke-direct {v4, v0, v1, v3}, LH/j;-><init>(LH/k;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V

    iget-object v5, v0, LH/k;->c:LB/f;

    invoke-virtual {v2, v3, v5, v4}, Lx/V;->a(Landroid/view/Surface;Ljava/util/concurrent/Executor;LU1/a;)V

    iget-object v2, v0, LH/k;->d:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    return-void

    :pswitch_1b
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget-object v0, v0, LH/k;->k:Ljava/util/ArrayList;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, LH/a;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_1c
    iget-object v0, p0, LH/e;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    iget-object v1, p0, LH/e;->K:Ljava/lang/Object;

    check-cast v1, LH/s;

    iget-object v2, v0, LH/k;->c:LB/f;

    new-instance v4, LD/d;

    invoke-direct {v4, v0, v3, v1}, LD/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v5, v1, LH/s;->I:Ljava/lang/Object;

    monitor-enter v5

    :try_start_6
    iput-object v2, v1, LH/s;->O:LB/f;

    iput-object v4, v1, LH/s;->N:LD/d;

    iget-boolean v2, v1, LH/s;->P:Z

    monitor-exit v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-eqz v2, :cond_13

    invoke-virtual {v1}, LH/s;->c()V

    :cond_13
    iget-object v2, v1, LH/s;->J:Landroid/view/Surface;

    iget-object v4, v0, LH/k;->a:LH/m;

    invoke-virtual {v4, v3}, LH/m;->d(Z)V

    invoke-virtual {v4}, LH/m;->c()V

    iget-object v3, v4, LH/m;->b:Ljava/util/HashMap;

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    sget-object v4, LH/m;->t:LH/b;

    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    iget-object v0, v0, LH/k;->h:Ljava/util/LinkedHashMap;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :catchall_1
    move-exception v0

    :try_start_7
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
