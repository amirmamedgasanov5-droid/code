.class public final Ly/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx/u;


# instance fields
.field public final I:Ljava/util/ArrayDeque;

.field public final J:Lx/w;

.field public K:LP3/j5;

.field public L:Ly/l;

.field public final M:Ljava/util/ArrayList;

.field public N:Z


# direct methods
.method public constructor <init>(Lx/w;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Ly/o;->I:Ljava/util/ArrayDeque;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly/o;->N:Z

    invoke-static {}, LE3/h;->a()V

    iput-object p1, p0, Ly/o;->J:Lx/w;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ly/o;->M:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    invoke-static {}, LE3/h;->a()V

    new-instance v0, Lx/z;

    const-string v1, "Camera is closed."

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Ly/o;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ly/f;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, LH/e;

    const/16 v6, 0x1d

    invoke-direct {v5, v4, v6, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v4, v4, Ly/f;->b:Ljava/util/concurrent/Executor;

    invoke-interface {v4, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->clear()V

    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Ly/o;->M:Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly/l;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v4, v3, Ly/l;->d:LI1/l;

    iget-object v4, v4, LI1/l;->J:LI1/k;

    invoke-virtual {v4}, LI1/h;->isDone()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, LE3/h;->a()V

    const/4 v4, 0x1

    iput-boolean v4, v3, Ly/l;->g:Z

    iget-object v5, v3, Ly/l;->h:LC/b;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v5, v4}, LC/b;->cancel(Z)Z

    iget-object v4, v3, Ly/l;->e:LI1/i;

    invoke-virtual {v4, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    iget-object v4, v3, Ly/l;->f:LI1/i;

    invoke-virtual {v4, v2}, LI1/i;->a(Ljava/lang/Object;)Z

    invoke-static {}, LE3/h;->a()V

    iget-object v3, v3, Ly/l;->a:Ly/f;

    new-instance v4, LH/e;

    const/16 v5, 0x1d

    invoke-direct {v4, v3, v5, v0}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v3, v3, Ly/f;->b:Ljava/util/concurrent/Executor;

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final b()V
    .locals 18

    move-object/from16 v1, p0

    const/4 v0, 0x1

    const/4 v2, 0x0

    invoke-static {}, LE3/h;->a()V

    const-string v3, "TakePictureManager"

    const-string v4, "Issue the next TakePictureRequest."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v3, v1, Ly/o;->L:Ly/l;

    if-eqz v3, :cond_0

    const-string v0, "TakePictureManager"

    const-string v2, "There is already a request in-flight."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_0
    iget-boolean v3, v1, Ly/o;->N:Z

    if-eqz v3, :cond_1

    const-string v0, "TakePictureManager"

    const-string v2, "The class is paused."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    iget-object v3, v1, Ly/o;->K:LP3/j5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v3, v3, LP3/j5;->K:Ljava/lang/Object;

    check-cast v3, LK/d;

    invoke-virtual {v3}, LK/d;->g()I

    move-result v3

    if-nez v3, :cond_2

    const-string v0, "TakePictureManager"

    const-string v2, "Too many acquire images. Close image to be able to process next."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_2
    iget-object v3, v1, Ly/o;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ly/f;

    if-nez v3, :cond_3

    const-string v0, "TakePictureManager"

    const-string v2, "No new request."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_3
    new-instance v11, Ly/l;

    invoke-direct {v11, v3, v1}, Ly/l;-><init>(Ly/f;Ly/o;)V

    iget-object v4, v1, Ly/o;->L:Ly/l;

    if-eqz v4, :cond_4

    move v4, v0

    goto :goto_0

    :cond_4
    move v4, v2

    :goto_0
    xor-int/2addr v4, v0

    const/4 v5, 0x0

    invoke-static {v5, v4}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object v11, v1, Ly/o;->L:Ly/l;

    invoke-static {}, LE3/h;->a()V

    iget-object v4, v11, Ly/l;->c:LI1/l;

    new-instance v5, Ly/n;

    invoke-direct {v5, v1, v2}, Ly/n;-><init>(Ly/o;I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v6

    iget-object v4, v4, LI1/l;->J:LI1/k;

    invoke-virtual {v4, v5, v6}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object v4, v1, Ly/o;->M:Ljava/util/ArrayList;

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, LE3/h;->a()V

    iget-object v4, v11, Ly/l;->d:LI1/l;

    new-instance v5, LH/e;

    const/16 v6, 0x1c

    invoke-direct {v5, v1, v6, v11}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v6

    iget-object v4, v4, LI1/l;->J:LI1/k;

    invoke-virtual {v4, v5, v6}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object v4, v1, Ly/o;->K:LP3/j5;

    invoke-static {}, LE3/h;->a()V

    iget-object v10, v11, Ly/l;->c:LI1/l;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    new-instance v5, Lz/y;

    invoke-direct {v5}, Lz/y;-><init>()V

    filled-new-array {v5}, [Lz/y;

    move-result-object v5

    new-instance v6, Lx/r;

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v6, v5}, Lx/r;-><init>(Ljava/util/List;)V

    sget-object v5, Lz/E;->L:Lz/c;

    iget-object v7, v4, LP3/j5;->I:Ljava/lang/Object;

    check-cast v7, Lz/E;

    invoke-interface {v7, v5, v6}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lx/r;

    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Lx/r;->a:Ljava/util/List;

    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz/y;

    new-instance v9, Lz/w;

    invoke-direct {v9}, Lz/w;-><init>()V

    iget-object v13, v4, LP3/j5;->J:Ljava/lang/Object;

    check-cast v13, Lz/x;

    iget v14, v13, Lz/x;->c:I

    iput v14, v9, Lz/w;->c:I

    iget-object v13, v13, Lz/x;->b:Lz/P;

    invoke-virtual {v9, v13}, Lz/w;->c(Lz/A;)V

    iget-object v13, v3, Ly/f;->i:Ljava/util/List;

    invoke-virtual {v9, v13}, Lz/w;->a(Ljava/util/Collection;)V

    iget-object v13, v4, LP3/j5;->N:Ljava/lang/Object;

    check-cast v13, Ly/a;

    iget-object v14, v13, Ly/a;->b:Lx/S;

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v15, v9, Lz/w;->a:Ljava/util/HashSet;

    invoke-virtual {v15, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/16 v14, 0x100

    iget v15, v13, Ly/a;->d:I

    if-ne v15, v14, :cond_8

    sget-object v14, LE/b;->a:Lq/p;

    const-class v15, LE/c;

    invoke-virtual {v14, v15}, Lq/p;->B(Ljava/lang/Class;)Lz/S;

    move-result-object v14

    check-cast v14, LE/c;

    if-eqz v14, :cond_5

    sget-object v14, Lz/x;->i:Lz/c;

    goto :goto_2

    :cond_5
    sget-object v14, Lz/x;->i:Lz/c;

    iget v15, v3, Ly/f;->f:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    iget-object v0, v9, Lz/w;->b:Lz/N;

    invoke-virtual {v0, v14, v15}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :goto_2
    sget-object v0, Lz/x;->j:Lz/c;

    iget-object v14, v3, Ly/f;->d:Landroid/graphics/Rect;

    iget-object v15, v13, Ly/a;->c:Landroid/util/Size;

    sget-object v16, LA/r;->a:Landroid/graphics/RectF;

    iget v2, v14, Landroid/graphics/Rect;->left:I

    if-nez v2, :cond_6

    iget v2, v14, Landroid/graphics/Rect;->top:I

    if-nez v2, :cond_6

    invoke-virtual {v14}, Landroid/graphics/Rect;->width()I

    move-result v2

    move-object/from16 v17, v4

    invoke-virtual {v15}, Landroid/util/Size;->getWidth()I

    move-result v4

    if-ne v2, v4, :cond_7

    invoke-virtual {v14}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-virtual {v15}, Landroid/util/Size;->getHeight()I

    move-result v4

    goto :goto_3

    :cond_6
    move-object/from16 v17, v4

    :cond_7
    :goto_3
    iget v2, v3, Ly/f;->g:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v4, v9, Lz/w;->b:Lz/N;

    invoke-virtual {v4, v0, v2}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    goto :goto_4

    :cond_8
    move-object/from16 v17, v4

    :goto_4
    iget-object v0, v8, Lz/y;->a:Lz/x;

    iget-object v0, v0, Lz/x;->b:Lz/P;

    invoke-virtual {v9, v0}, Lz/w;->c(Lz/A;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v0, v9, Lz/w;->g:Lz/O;

    iget-object v0, v0, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v0, v6, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v13, Ly/a;->a:Lz/i;

    invoke-virtual {v9, v0}, Lz/w;->b(Lz/i;)V

    invoke-virtual {v9}, Lz/w;->d()Lz/x;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v17

    const/4 v0, 0x1

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_9
    new-instance v0, Lq/p;

    invoke-direct {v0, v12, v11}, Lq/p;-><init>(Ljava/util/ArrayList;Ly/l;)V

    new-instance v2, Ly/j;

    iget v7, v3, Ly/f;->g:I

    iget-object v8, v3, Ly/f;->e:Landroid/graphics/Matrix;

    iget-object v6, v3, Ly/f;->d:Landroid/graphics/Rect;

    iget v9, v3, Ly/f;->f:I

    move-object v3, v2

    move-object v4, v5

    move-object v5, v6

    move v6, v9

    move-object v9, v11

    invoke-direct/range {v3 .. v10}, Ly/j;-><init>(Lx/r;Landroid/graphics/Rect;IILandroid/graphics/Matrix;Ly/l;LI1/l;)V

    iget-object v3, v1, Ly/o;->K:LP3/j5;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    iget-object v3, v3, LP3/j5;->N:Ljava/lang/Object;

    check-cast v3, Ly/a;

    iget-object v3, v3, Ly/a;->g:LH/l;

    invoke-virtual {v3, v2}, LH/l;->a(Ljava/lang/Object;)V

    invoke-static {}, LE3/h;->a()V

    iget-object v2, v1, Ly/o;->J:Lx/w;

    iget-object v2, v2, Lx/w;->I:Ljava/lang/Object;

    check-cast v2, Lx/y;

    iget-object v3, v2, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v3

    :try_start_0
    iget-object v4, v2, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_a

    monitor-exit v3

    goto :goto_5

    :catchall_0
    move-exception v0

    goto :goto_7

    :cond_a
    iget-object v4, v2, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Lx/y;->A()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_5
    iget-object v2, v1, Ly/o;->J:Lx/w;

    iget-object v2, v2, Lx/w;->I:Ljava/lang/Object;

    check-cast v2, Lx/y;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v2}, Lx/X;->c()Lz/p;

    move-result-object v3

    iget v4, v2, Lx/y;->m:I

    iget v2, v2, Lx/y;->o:I

    invoke-interface {v3, v12, v4, v2}, Lz/p;->k(Ljava/util/ArrayList;II)LW3/a;

    move-result-object v2

    new-instance v3, LD/c;

    const/16 v4, 0x1a

    invoke-direct {v3, v4}, LD/c;-><init>(I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v4

    new-instance v5, Lq3/i;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v3}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {v2, v5, v4}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object v2

    new-instance v3, Ly/h;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v4, v0}, Ly/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    new-instance v4, LC/g;

    const/4 v5, 0x0

    invoke-direct {v4, v2, v5, v3}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v4, v0}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-static {}, LE3/h;->a()V

    iget-object v0, v11, Ly/l;->h:LC/b;

    if-nez v0, :cond_b

    move v0, v6

    goto :goto_6

    :cond_b
    move v0, v5

    :goto_6
    const-string v3, "CaptureRequestFuture can only be set once."

    invoke-static {v3, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object v2, v11, Ly/l;->h:LC/b;

    return-void

    :goto_7
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final h(Lx/v;)V
    .locals 2

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object p1

    new-instance v0, Ly/n;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Ly/n;-><init>(Ly/o;I)V

    invoke-virtual {p1, v0}, LB/f;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
