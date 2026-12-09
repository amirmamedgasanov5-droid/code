.class public final Le1/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/j;


# instance fields
.field public final I:Lg1/I;

.field public J:Lv0/u;

.field public K:Le1/j0;

.field public L:I

.field public M:I

.field public final N:LO/L;

.field public final O:LO/L;

.field public final P:Le1/C;

.field public final Q:Le1/z;

.field public final R:LO/L;

.field public final S:LO/a0;

.field public final T:LO/L;

.field public final U:Lx0/b;

.field public V:I

.field public W:I

.field public final X:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lg1/I;Le1/j0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/H;->I:Lg1/I;

    iput-object p2, p0, Le1/H;->K:Le1/j0;

    sget-object p1, LO/T;->a:[J

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Le1/H;->N:LO/L;

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Le1/H;->O:LO/L;

    new-instance p1, Le1/C;

    invoke-direct {p1, p0}, Le1/C;-><init>(Le1/H;)V

    iput-object p1, p0, Le1/H;->P:Le1/C;

    new-instance p1, Le1/z;

    invoke-direct {p1, p0}, Le1/z;-><init>(Le1/H;)V

    iput-object p1, p0, Le1/H;->Q:Le1/z;

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Le1/H;->R:LO/L;

    new-instance p1, LO/a0;

    invoke-direct {p1}, LO/a0;-><init>()V

    iput-object p1, p0, Le1/H;->S:LO/a0;

    new-instance p1, LO/L;

    invoke-direct {p1}, LO/L;-><init>()V

    iput-object p1, p0, Le1/H;->T:LO/L;

    new-instance p1, Lx0/b;

    const/16 p2, 0x10

    new-array p2, p2, [Ljava/lang/Object;

    invoke-direct {p1, p2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, Le1/H;->U:Lx0/b;

    const-string p1, "Asking for intrinsic measurements of SubcomposeLayout layouts is not supported. This includes components that are built on top of SubcomposeLayout, such as lazy lists, BoxWithConstraints, TabRow, etc. To mitigate this:\n- if intrinsic measurements are used to achieve \'match parent\' sizing, consider replacing the parent of the component with a custom layout which controls the order in which children are measured, making intrinsic measurement not needed\n- adding a size modifier to the component, in order to fast return the queried intrinsic measurement."

    iput-object p1, p0, Le1/H;->X:Ljava/lang/String;

    return-void
.end method

.method public static a(Le1/A;)V
    .locals 5

    iget-object v0, p0, Le1/A;->f:Lv0/i0;

    if-eqz v0, :cond_3

    iget-object v1, v0, Lv0/i0;->h:Ljava/util/concurrent/atomic/AtomicReference;

    sget-object v2, Lv0/j0;->J:Lv0/j0;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iget-object v1, v0, Lv0/i0;->j:LD0/n;

    iget-object v2, v1, LD0/n;->g:Ljava/lang/Object;

    check-cast v2, LO/M;

    invoke-virtual {v2}, LO/M;->h()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget-object v2, v1, LD0/n;->g:Ljava/lang/Object;

    check-cast v2, LO/M;

    sget-object v4, LO/U;->a:LO/M;

    new-instance v4, LO/M;

    invoke-direct {v4}, LO/M;-><init>()V

    iput-object v4, v1, LD0/n;->g:Ljava/lang/Object;

    iget-object v4, v1, LD0/n;->c:Ljava/lang/Object;

    check-cast v4, Lx0/b;

    invoke-virtual {v4}, Lx0/b;->h()V

    goto :goto_0

    :cond_0
    move-object v2, v3

    :goto_0
    invoke-virtual {v1}, LD0/n;->b()V

    iget-object v0, v0, Lv0/i0;->a:Lv0/x;

    iput-object v3, v0, Lv0/x;->Y:Lv0/i0;

    if-eqz v2, :cond_1

    iget-object v1, v0, Lv0/x;->c0:LD0/n;

    iput-object v2, v1, LD0/n;->i:Ljava/lang/Object;

    const/4 v1, 0x2

    iput v1, v0, Lv0/x;->e0:I

    :cond_1
    iput-object v3, p0, Le1/A;->f:Lv0/i0;

    iget-object v0, p0, Le1/A;->c:Lv0/x;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lv0/x;->m()V

    :cond_2
    iput-object v3, p0, Le1/A;->c:Lv0/x;

    :cond_3
    return-void
.end method


# virtual methods
.method public final b(I)V
    .locals 13

    const/4 v0, 0x0

    iput v0, p0, Le1/H;->V:I

    iget-object v1, p0, Le1/H;->I:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->o()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LO/F;

    iget-object v3, v2, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget v3, v3, Lx0/b;->K:I

    iget v4, p0, Le1/H;->W:I

    sub-int/2addr v3, v4

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-gt p1, v3, :cond_7

    iget-object v5, p0, Le1/H;->S:LO/a0;

    invoke-virtual {v5}, LO/a0;->clear()V

    if-gt p1, v3, :cond_0

    move v5, p1

    :goto_0
    invoke-virtual {v2, v5}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/I;

    iget-object v7, p0, Le1/H;->N:LO/L;

    invoke-virtual {v7, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v6, Le1/A;

    iget-object v6, v6, Le1/A;->a:Ljava/lang/Object;

    iget-object v7, p0, Le1/H;->S:LO/a0;

    iget-object v7, v7, LO/a0;->J:Ljava/lang/Object;

    check-cast v7, LO/I;

    invoke-virtual {v7, v6}, LO/I;->a(Ljava/lang/Object;)Z

    if-eq v5, v3, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    iget-object v2, p0, Le1/H;->K:Le1/j0;

    iget-object v5, p0, Le1/H;->S:LO/a0;

    invoke-interface {v2, v5}, Le1/j0;->f(LO/a0;)V

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, LF0/h;->e()LK4/c;

    move-result-object v5

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    invoke-static {v2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v6

    move v7, v0

    :goto_2
    if-lt v3, p1, :cond_6

    :try_start_0
    move-object v8, v1

    check-cast v8, LO/F;

    invoke-virtual {v8, v3}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lg1/I;

    iget-object v9, p0, Le1/H;->N:LO/L;

    invoke-virtual {v9, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v9, Le1/A;

    iget-object v10, v9, Le1/A;->a:Ljava/lang/Object;

    iget-object v11, p0, Le1/H;->S:LO/a0;

    iget-object v11, v11, LO/a0;->J:Ljava/lang/Object;

    check-cast v11, LO/I;

    invoke-virtual {v11, v10}, LO/I;->c(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    iget v11, p0, Le1/H;->V:I

    add-int/2addr v11, v4

    iput v11, p0, Le1/H;->V:I

    iget-object v11, v9, Le1/A;->g:Lv0/g0;

    invoke-virtual {v11}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_5

    iget-object v8, v8, Lg1/I;->n0:Lg1/M;

    iget-object v11, v8, Lg1/M;->p:Lg1/a0;

    sget-object v12, Lg1/G;->K:Lg1/G;

    iput-object v12, v11, Lg1/a0;->T:Lg1/G;

    iget-object v8, v8, Lg1/M;->q:Lg1/W;

    if-eqz v8, :cond_2

    iput-object v12, v8, Lg1/W;->R:Lg1/G;

    :cond_2
    invoke-virtual {p0, v9, v0}, Le1/H;->f(Le1/A;Z)V

    iget-boolean v8, v9, Le1/A;->h:Z

    if-eqz v8, :cond_5

    move v7, v4

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_4

    :cond_3
    iget-object v11, p0, Le1/H;->I:Lg1/I;

    iput-boolean v4, v11, Lg1/I;->X:Z

    iget-object v12, p0, Le1/H;->N:LO/L;

    invoke-virtual {v12, v8}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v9, Le1/A;->c:Lv0/x;

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lv0/x;->m()V

    :cond_4
    iget-object v8, p0, Le1/H;->I:Lg1/I;

    invoke-virtual {v8, v3, v4}, Lg1/I;->S(II)V

    iput-boolean v0, v11, Lg1/I;->X:Z

    :cond_5
    :goto_3
    iget-object v8, p0, Le1/H;->O:LO/L;

    invoke-virtual {v8, v10}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :goto_4
    invoke-static {v2, v6, v5}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1

    :cond_6
    invoke-static {v2, v6, v5}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    goto :goto_5

    :cond_7
    move v7, v0

    :goto_5
    if-eqz v7, :cond_9

    sget-object p1, LF0/q;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_1
    sget-object v1, LF0/q;->j:LF0/c;

    iget-object v1, v1, LF0/d;->h:LO/M;

    if-eqz v1, :cond_8

    invoke-virtual {v1}, LO/M;->h()Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v1, v4, :cond_8

    move v0, v4

    goto :goto_6

    :catchall_1
    move-exception v0

    goto :goto_7

    :cond_8
    :goto_6
    monitor-exit p1

    if-eqz v0, :cond_9

    invoke-static {}, LF0/q;->a()V

    goto :goto_8

    :goto_7
    monitor-exit p1

    throw v0

    :cond_9
    :goto_8
    invoke-virtual {p0}, Le1/H;->d()V

    return-void
.end method

.method public final c()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Le1/H;->e(Z)V

    return-void
.end method

.method public final d()V
    .locals 4

    iget-object v0, p0, Le1/H;->I:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->o()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    iget-object v0, v0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    iget-object v1, p0, Le1/H;->N:LO/L;

    iget v2, v1, LO/L;->e:I

    if-ne v2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Inconsistency between the count of nodes tracked by the state ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v1, LO/L;->e:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") and the children count on the SubcomposeLayout ("

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "). Are you trying to use the state of the disposed SubcomposeLayout?"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_0
    iget v1, p0, Le1/H;->V:I

    sub-int v1, v0, v1

    iget v2, p0, Le1/H;->W:I

    sub-int/2addr v1, v2

    if-ltz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "Incorrect state. Total children "

    const-string v2, ". Reusable children "

    invoke-static {v1, v0, v2}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Le1/H;->V:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ". Precomposed children "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Le1/H;->W:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_1
    iget-object v0, p0, Le1/H;->R:LO/L;

    iget v1, v0, LO/L;->e:I

    iget v2, p0, Le1/H;->W:I

    if-ne v1, v2, :cond_2

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Incorrect state. Precomposed children "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Le1/H;->W:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ". Map size "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, v0, LO/L;->e:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method public final e(Z)V
    .locals 10

    const/4 v0, 0x0

    iput v0, p0, Le1/H;->W:I

    iget-object v1, p0, Le1/H;->R:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    iget-object v1, p0, Le1/H;->I:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->o()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LO/F;

    iget-object v2, v2, LO/F;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    iget v2, v2, Lx0/b;->K:I

    iget v3, p0, Le1/H;->V:I

    if-eq v3, v2, :cond_4

    iput v2, p0, Le1/H;->V:I

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, LF0/h;->e()LK4/c;

    move-result-object v4

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-static {v3}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v5

    :goto_1
    if-ge v0, v2, :cond_3

    :try_start_0
    move-object v6, v1

    check-cast v6, LO/F;

    invoke-virtual {v6, v0}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/I;

    iget-object v7, p0, Le1/H;->N:LO/L;

    invoke-virtual {v7, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/A;

    if-eqz v7, :cond_2

    iget-object v8, v7, Le1/A;->g:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_2

    iget-object v6, v6, Lg1/I;->n0:Lg1/M;

    iget-object v8, v6, Lg1/M;->p:Lg1/a0;

    sget-object v9, Lg1/G;->K:Lg1/G;

    iput-object v9, v8, Lg1/a0;->T:Lg1/G;

    iget-object v6, v6, Lg1/M;->q:Lg1/W;

    if-eqz v6, :cond_1

    iput-object v9, v6, Lg1/W;->R:Lg1/G;

    :cond_1
    invoke-virtual {p0, v7, p1}, Le1/H;->f(Le1/A;Z)V

    sget-object v6, Le1/d0;->a:Le1/S;

    iput-object v6, v7, Le1/A;->a:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :goto_3
    invoke-static {v3, v5, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1

    :cond_3
    invoke-static {v3, v5, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iget-object p1, p0, Le1/H;->O:LO/L;

    invoke-virtual {p1}, LO/L;->a()V

    :cond_4
    invoke-virtual {p0}, Le1/H;->d()V

    return-void
.end method

.method public final f(Le1/A;Z)V
    .locals 2

    if-nez p2, :cond_0

    iget-boolean v0, p1, Le1/A;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Le1/A;->g:Lv0/g0;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p1, Le1/A;->g:Lv0/g0;

    :goto_0
    iget-object v0, p1, Le1/A;->f:Lv0/i0;

    if-eqz v0, :cond_1

    invoke-static {p1}, Le1/H;->a(Le1/A;)V

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_2

    iget-object p1, p1, Le1/A;->c:Lv0/x;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lv0/x;->l()V

    goto :goto_1

    :cond_2
    iget-object p2, p0, Le1/H;->I:Lg1/I;

    invoke-static {p2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object p2

    check-cast p2, Lh1/v;

    invoke-virtual {p2}, Lh1/v;->getOutOfFrameExecutor()Lg1/q0;

    move-result-object p2

    if-eqz p2, :cond_4

    new-instance v0, LH1/G;

    const/4 v1, 0x7

    invoke-direct {v0, v1, p1}, LH1/G;-><init>(ILjava/lang/Object;)V

    check-cast p2, Lh1/v;

    invoke-virtual {p2}, Landroid/view/View;->getHandler()Landroid/os/Handler;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance p2, LG1/a;

    const/16 v1, 0x11

    invoke-direct {p2, v1, v0}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->postAtFrontOfQueue(Ljava/lang/Runnable;)Z

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "schedule is called when outOfFrameExecutor is not available (view is detached)"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    iget-boolean p2, p1, Le1/A;->h:Z

    if-nez p2, :cond_5

    iget-object p1, p1, Le1/A;->c:Lv0/x;

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lv0/x;->l()V

    :cond_5
    :goto_1
    return-void
.end method

.method public final g(Lg1/I;Ljava/lang/Object;ZLK4/e;)V
    .locals 11

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Le1/H;->N:LO/L;

    invoke-virtual {v2, p1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    new-instance v3, Le1/A;

    sget-object v5, Le1/h;->a:LD0/g;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object p2, v3, Le1/A;->a:Ljava/lang/Object;

    iput-object v5, v3, Le1/A;->b:LK4/e;

    iput-object v4, v3, Le1/A;->c:Lv0/x;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object p2

    iput-object p2, v3, Le1/A;->g:Lv0/g0;

    invoke-virtual {v2, p1, v3}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    check-cast v3, Le1/A;

    iget-object p2, v3, Le1/A;->b:LK4/e;

    if-eq p2, p4, :cond_1

    move p2, v0

    goto :goto_0

    :cond_1
    move p2, v1

    :goto_0
    iget-object v2, v3, Le1/A;->f:Lv0/i0;

    if-eqz v2, :cond_6

    if-eqz p2, :cond_2

    invoke-static {v3}, Le1/H;->a(Le1/A;)V

    goto :goto_4

    :cond_2
    if-eqz p3, :cond_3

    return-void

    :cond_3
    iget-object v2, v3, Le1/A;->f:Lv0/i0;

    if-eqz v2, :cond_6

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5}, LF0/h;->e()LK4/c;

    move-result-object v6

    goto :goto_1

    :cond_4
    move-object v6, v4

    :goto_1
    invoke-static {v5}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v7

    :try_start_0
    iget-object v8, p0, Le1/H;->I:Lg1/I;

    iput-boolean v0, v8, Lg1/I;->X:Z

    :goto_2
    invoke-virtual {v2}, Lv0/i0;->c()Z

    move-result v9

    if-nez v9, :cond_5

    new-instance v9, LD/c;

    const/16 v10, 0xb

    invoke-direct {v9, v10}, LD/c;-><init>(I)V

    invoke-virtual {v2, v9}, Lv0/i0;->f(LD/c;)Z

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Lv0/i0;->a()V

    iput-object v4, v3, Le1/A;->f:Lv0/i0;

    iput-boolean v1, v8, Lg1/I;->X:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v5, v7, v6}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    goto :goto_4

    :goto_3
    invoke-static {v5, v7, v6}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1

    :cond_6
    :goto_4
    iget-object v2, v3, Le1/A;->c:Lv0/x;

    if-eqz v2, :cond_8

    iget-object v5, v2, Lv0/x;->L:Ljava/lang/Object;

    monitor-enter v5

    :try_start_1
    iget-object v2, v2, Lv0/x;->V:LO/L;

    iget v2, v2, LO/L;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-lez v2, :cond_7

    move v2, v0

    goto :goto_5

    :cond_7
    move v2, v1

    :goto_5
    monitor-exit v5

    goto :goto_6

    :catchall_1
    move-exception p1

    monitor-exit v5

    throw p1

    :cond_8
    move v2, v0

    :goto_6
    if-nez p2, :cond_9

    if-nez v2, :cond_9

    iget-boolean p2, v3, Le1/A;->d:Z

    if-eqz p2, :cond_14

    :cond_9
    iput-object p4, v3, Le1/A;->b:LK4/e;

    iget-object p2, v3, Le1/A;->f:Lv0/i0;

    if-nez p2, :cond_a

    goto :goto_7

    :cond_a
    const-string p2, "new subcompose call while paused composition is still active"

    invoke-static {p2}, Ld1/a;->a(Ljava/lang/String;)V

    :goto_7
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object p2

    if-eqz p2, :cond_b

    invoke-virtual {p2}, LF0/h;->e()LK4/c;

    move-result-object v4

    :cond_b
    invoke-static {p2}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object p4

    :try_start_2
    iget-object v2, p0, Le1/H;->I:Lg1/I;

    iput-boolean v0, v2, Lg1/I;->X:Z

    iget-object v5, v3, Le1/A;->c:Lv0/x;

    iget-object v6, p0, Le1/H;->J:Lv0/u;

    if-eqz v6, :cond_15

    if-eqz v5, :cond_d

    iget v7, v5, Lv0/x;->e0:I

    const/4 v8, 0x3

    if-ne v7, v8, :cond_c

    move v7, v0

    goto :goto_8

    :cond_c
    move v7, v1

    :goto_8
    if-eqz v7, :cond_f

    :cond_d
    if-eqz p3, :cond_e

    sget-object v5, Lh1/g1;->a:Landroid/view/ViewGroup$LayoutParams;

    new-instance v5, Lg1/H0;

    invoke-direct {v5, p1}, Lg1/H0;-><init>(Lg1/I;)V

    new-instance p1, Lv0/x;

    invoke-direct {p1, v6, v5}, Lv0/x;-><init>(Lv0/u;Lg1/H0;)V

    :goto_9
    move-object v5, p1

    goto :goto_a

    :cond_e
    sget-object v5, Lh1/g1;->a:Landroid/view/ViewGroup$LayoutParams;

    new-instance v5, Lg1/H0;

    invoke-direct {v5, p1}, Lg1/H0;-><init>(Lg1/I;)V

    new-instance p1, Lv0/x;

    invoke-direct {p1, v6, v5}, Lv0/x;-><init>(Lv0/u;Lg1/H0;)V

    goto :goto_9

    :cond_f
    :goto_a
    iput-object v5, v3, Le1/A;->c:Lv0/x;

    iget-object p1, v3, Le1/A;->b:LK4/e;

    iget-object v6, p0, Le1/H;->I:Lg1/I;

    invoke-static {v6}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v6

    check-cast v6, Lh1/v;

    invoke-virtual {v6}, Lh1/v;->getOutOfFrameExecutor()Lg1/q0;

    move-result-object v6

    if-eqz v6, :cond_10

    iput-boolean v1, v3, Le1/A;->h:Z

    goto :goto_b

    :cond_10
    iput-boolean v0, v3, Le1/A;->h:Z

    new-instance v6, LH1/r;

    const/4 v7, 0x2

    invoke-direct {v6, v3, v7, p1}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p1, LD0/g;

    const v7, 0x5ad8c84e

    invoke-direct {p1, v7, v6, v0}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    :goto_b
    if-eqz p3, :cond_12

    iget-boolean p3, v3, Le1/A;->e:Z

    if-eqz p3, :cond_11

    invoke-virtual {v5}, Lv0/x;->i()Z

    invoke-virtual {v5}, Lv0/x;->q()V

    invoke-virtual {v5, v0, p1}, Lv0/x;->k(ZLK4/e;)Lv0/i0;

    move-result-object p1

    iput-object p1, v3, Le1/A;->f:Lv0/i0;

    goto :goto_c

    :cond_11
    invoke-virtual {v5}, Lv0/x;->i()Z

    move-result p3

    invoke-virtual {v5, p3, p1}, Lv0/x;->k(ZLK4/e;)Lv0/i0;

    move-result-object p1

    iput-object p1, v3, Le1/A;->f:Lv0/i0;

    goto :goto_c

    :cond_12
    iget-boolean p3, v3, Le1/A;->e:Z

    if-eqz p3, :cond_13

    invoke-virtual {v5}, Lv0/x;->i()Z

    invoke-virtual {v5}, Lv0/x;->q()V

    iget-object p3, v5, Lv0/x;->d0:Lv0/r;

    const/16 v6, 0x64

    iput v6, p3, Lv0/r;->z:I

    iput-boolean v0, p3, Lv0/r;->y:Z

    iget-object v0, v5, Lv0/x;->I:Lv0/u;

    invoke-virtual {v0, v5, p1}, Lv0/u;->a(Lv0/x;LK4/e;)V

    invoke-virtual {p3}, Lv0/r;->u()V

    goto :goto_c

    :cond_13
    invoke-virtual {v5, p1}, Lv0/x;->B(LK4/e;)V

    :goto_c
    iput-boolean v1, v3, Le1/A;->e:Z

    iput-boolean v1, v2, Lg1/I;->X:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-static {p2, p4, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    iput-boolean v1, v3, Le1/A;->d:Z

    :cond_14
    return-void

    :catchall_2
    move-exception p1

    goto :goto_d

    :cond_15
    :try_start_3
    const-string p1, "parent composition reference not set"

    invoke-static {p1}, Ld1/a;->c(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_d
    invoke-static {p2, p4, v4}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p1
.end method

.method public final h()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Le1/H;->I:Lg1/I;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lg1/I;->X:Z

    iget-object v2, v0, Le1/H;->N:LO/L;

    iget-object v3, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v4, v2, LO/L;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    const/4 v6, 0x0

    if-ltz v5, :cond_3

    move v7, v6

    :goto_0
    aget-wide v8, v4, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_2

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v3, v13

    check-cast v13, Le1/A;

    iget-object v13, v13, Le1/A;->c:Lv0/x;

    if-eqz v13, :cond_0

    invoke-virtual {v13}, Lv0/x;->m()V

    :cond_0
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    if-ne v10, v11, :cond_3

    :cond_2
    if-eq v7, v5, :cond_3

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v1}, Lg1/I;->R()V

    iput-boolean v6, v1, Lg1/I;->X:Z

    invoke-virtual {v2}, LO/L;->a()V

    iget-object v1, v0, Le1/H;->O:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    iput v6, v0, Le1/H;->W:I

    iput v6, v0, Le1/H;->V:I

    iget-object v1, v0, Le1/H;->R:LO/L;

    invoke-virtual {v1}, LO/L;->a()V

    invoke-virtual/range {p0 .. p0}, Le1/H;->d()V

    return-void
.end method

.method public final i(Ljava/lang/Object;)Lg1/I;
    .locals 12

    iget v0, p0, Le1/H;->V:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, p0, Le1/H;->I:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->o()Ljava/util/List;

    move-result-object v2

    check-cast v2, LO/F;

    iget-object v3, v2, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget v3, v3, Lx0/b;->K:I

    iget v4, p0, Le1/H;->W:I

    sub-int/2addr v3, v4

    iget v4, p0, Le1/H;->V:I

    sub-int v4, v3, v4

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    move v6, v3

    :goto_0
    iget-object v7, p0, Le1/H;->N:LO/L;

    const/4 v8, -0x1

    if-lt v6, v4, :cond_2

    invoke-virtual {v2, v6}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lg1/I;

    invoke-virtual {v7, v9}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v9, Le1/A;

    iget-object v9, v9, Le1/A;->a:Ljava/lang/Object;

    invoke-virtual {v9, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1

    move v9, v6

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, -0x1

    goto :goto_0

    :cond_2
    move v9, v8

    :goto_1
    if-ne v9, v8, :cond_6

    :goto_2
    if-lt v3, v4, :cond_5

    invoke-virtual {v2, v3}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lg1/I;

    invoke-virtual {v7, v6}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v6, Le1/A;

    iget-object v10, v6, Le1/A;->a:Ljava/lang/Object;

    sget-object v11, Le1/d0;->a:Le1/S;

    if-eq v10, v11, :cond_4

    iget-object v11, p0, Le1/H;->K:Le1/j0;

    invoke-interface {v11, p1, v10}, Le1/j0;->g(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    :goto_3
    iput-object p1, v6, Le1/A;->a:Ljava/lang/Object;

    move v6, v3

    move v9, v6

    goto :goto_4

    :cond_5
    move v6, v3

    :cond_6
    :goto_4
    if-ne v9, v8, :cond_7

    goto :goto_5

    :cond_7
    if-eq v6, v4, :cond_8

    iput-boolean v5, v0, Lg1/I;->X:Z

    invoke-virtual {v0, v6, v4, v5}, Lg1/I;->L(III)V

    const/4 p1, 0x0

    iput-boolean p1, v0, Lg1/I;->X:Z

    :cond_8
    iget p1, p0, Le1/H;->V:I

    add-int/2addr p1, v8

    iput p1, p0, Le1/H;->V:I

    invoke-virtual {v2, v4}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lg1/I;

    invoke-virtual {v7, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast p1, Le1/A;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p1, Le1/A;->g:Lv0/g0;

    iput-boolean v5, p1, Le1/A;->e:Z

    iput-boolean v5, p1, Le1/A;->d:Z

    :goto_5
    return-object v1
.end method
