.class public final LG1/d;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    iput p2, p0, LG1/d;->I:I

    iput-object p1, p0, LG1/d;->J:Ljava/lang/Object;

    iput-object p3, p0, LG1/d;->K:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    const-wide v2, 0xffffffffL

    const/16 v0, 0x20

    const/16 v4, 0xc

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget v8, v1, LG1/d;->I:I

    packed-switch v8, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    new-instance v0, LR/K;

    iget-object v2, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v2, Lv0/T0;

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, Ly2/i;

    invoke-direct {v0, v2, v4, v3}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v0

    :pswitch_0
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Lx2/C;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "owner"

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, Landroidx/lifecycle/u;

    invoke-static {v3, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lx2/C;->o:Landroidx/lifecycle/u;

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lx2/C;->o:Landroidx/lifecycle/u;

    iget-object v4, v0, Lx2/C;->s:LC2/a;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v4}, Landroidx/lifecycle/w;->f(Landroidx/lifecycle/t;)V

    :cond_1
    iput-object v3, v0, Lx2/C;->o:Landroidx/lifecycle/u;

    invoke-interface {v3}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    :goto_0
    new-instance v0, LR/w0;

    invoke-direct {v0, v7}, LR/w0;-><init>(I)V

    return-object v0

    :pswitch_1
    move-object/from16 v0, p1

    check-cast v0, Lx2/G;

    const-string v2, "$this$navOptions"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lx2/G;->a:Lx2/E;

    iput v6, v2, Lx2/E;->g:I

    iput v6, v2, Lx2/E;->h:I

    iget-object v2, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v2, Lx2/w;

    instance-of v3, v2, Lx2/z;

    if-eqz v3, :cond_8

    sget v3, Lx2/w;->Q:I

    invoke-static {v2}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v2

    invoke-interface {v2}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    iget-object v4, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v4, Lx2/C;

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/w;

    iget-object v4, v4, Lx2/C;->g:Ly4/j;

    invoke-virtual {v4}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/k;

    if-eqz v4, :cond_3

    iget-object v4, v4, Lx2/k;->J:Lx2/w;

    goto :goto_1

    :cond_3
    move-object v4, v5

    :goto_1
    if-eqz v4, :cond_4

    iget-object v4, v4, Lx2/w;->J:Lx2/z;

    goto :goto_2

    :cond_4
    move-object v4, v5

    :goto_2
    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_4

    :cond_5
    sget v2, Lx2/z;->V:I

    invoke-virtual {v4}, Lx2/C;->g()Lx2/z;

    move-result-object v2

    sget-object v3, Lx2/b;->Q:Lx2/b;

    invoke-static {v3, v2}, LR4/i;->c(LK4/c;Ljava/lang/Object;)LR4/g;

    move-result-object v2

    invoke-interface {v2}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    goto :goto_3

    :cond_6
    check-cast v3, Lx2/w;

    iget v2, v3, Lx2/w;->N:I

    iput v2, v0, Lx2/G;->d:I

    iput-boolean v6, v0, Lx2/G;->f:Z

    iput-boolean v7, v0, Lx2/G;->g:Z

    goto :goto_4

    :cond_7
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v2, "Sequence is empty."

    invoke-direct {v0, v2}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_4
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_2
    move-object/from16 v0, p1

    check-cast v0, Lh1/m;

    iget-object v2, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v2, Lh1/f1;

    iget-boolean v3, v2, Lh1/f1;->K:Z

    if-nez v3, :cond_a

    iget-object v0, v0, Lh1/m;->a:Landroidx/lifecycle/u;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, LD0/g;

    iput-object v3, v2, Lh1/f1;->M:LD0/g;

    iget-object v4, v2, Lh1/f1;->L:Landroidx/lifecycle/w;

    if-nez v4, :cond_9

    iput-object v0, v2, Lh1/f1;->L:Landroidx/lifecycle/w;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    goto :goto_5

    :cond_9
    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v4, Landroidx/lifecycle/p;->K:Landroidx/lifecycle/p;

    invoke-virtual {v0, v4}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_a

    new-instance v0, Lh1/e1;

    invoke-direct {v0, v2, v3, v7}, Lh1/e1;-><init>(Lh1/f1;LD0/g;I)V

    new-instance v3, LD0/g;

    const v4, 0x4f523a4f

    invoke-direct {v3, v4, v0, v7}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    iget-object v0, v2, Lh1/f1;->J:Lv0/x;

    invoke-virtual {v0, v3}, Lv0/x;->B(LK4/e;)V

    :cond_a
    :goto_5
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getNextFocusForwardId()I

    move-result v2

    new-instance v3, LM0/l;

    const/4 v4, 0x3

    invoke-direct {v3, v2, v4}, LM0/l;-><init>(II)V

    move-object v2, v5

    :goto_6
    invoke-static {v0, v3, v2}, Lh1/J;->i(Landroid/view/View;LK4/c;Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_d

    iget-object v4, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v4, Landroid/view/ViewGroup;

    if-ne v0, v4, :cond_b

    goto :goto_7

    :cond_b
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_e

    instance-of v4, v2, Landroid/view/View;

    if-nez v4, :cond_c

    goto :goto_8

    :cond_c
    check-cast v2, Landroid/view/View;

    move-object/from16 v16, v2

    move-object v2, v0

    move-object/from16 v0, v16

    goto :goto_6

    :cond_d
    :goto_7
    move-object v5, v2

    :cond_e
    :goto_8
    iget-object v0, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    if-ne v5, v0, :cond_f

    move v6, v7

    :cond_f
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_4
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Lh1/Y;

    iget-object v0, v0, Lh1/Y;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/Choreographer;

    iget-object v2, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v2, Lh1/X;

    invoke-virtual {v0, v2}, Landroid/view/Choreographer;->removeFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Lh1/W;

    iget-object v2, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v2, Lh1/X;

    iget-object v3, v0, Lh1/W;->M:Ljava/lang/Object;

    monitor-enter v3

    :try_start_0
    iget-object v0, v0, Lh1/W;->O:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit v3

    throw v0

    :pswitch_6
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Lh1/x0;

    iget-object v2, v0, Lh1/x0;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_1
    iput-boolean v7, v0, Lh1/x0;->e:Z

    iget-object v3, v0, Lh1/x0;->d:Lx0/b;

    iget-object v4, v3, Lx0/b;->I:[Ljava/lang/Object;

    iget v3, v3, Lx0/b;->K:I

    :goto_9
    if-ge v6, v3, :cond_11

    aget-object v8, v4, v6

    check-cast v8, Lg1/I0;

    invoke-virtual {v8}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lw1/n;

    if-eqz v8, :cond_10

    iget-object v9, v8, Lw1/n;->b:Lo0/w;

    if-eqz v9, :cond_10

    invoke-virtual {v8, v9}, Lw1/n;->a(Lo0/w;)V

    iput-object v5, v8, Lw1/n;->b:Lo0/w;

    :cond_10
    add-int/2addr v6, v7

    goto :goto_9

    :catchall_1
    move-exception v0

    goto :goto_a

    :cond_11
    iget-object v0, v0, Lh1/x0;->d:Lx0/b;

    invoke-virtual {v0}, Lx0/b;->h()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    monitor-exit v2

    iget-object v0, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v0, Lh1/S;

    iget-object v0, v0, Lh1/S;->J:Lw1/v;

    iget-object v2, v0, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2, v5}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iget-object v0, v0, Lw1/v;->a:Lw1/p;

    invoke-interface {v0}, Lw1/p;->e()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_a
    monitor-exit v2

    throw v0

    :pswitch_7
    move-object/from16 v0, p1

    check-cast v0, LU4/w;

    new-instance v0, Lh1/x0;

    new-instance v2, LH1/G;

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, Lh1/S;

    invoke-direct {v2, v4, v3}, LH1/G;-><init>(ILjava/lang/Object;)V

    iget-object v3, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v3, Lo0/v;

    invoke-direct {v0, v3, v2}, Lh1/x0;-><init>(Lo0/v;LH1/G;)V

    return-object v0

    :pswitch_8
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, Lh1/O;

    invoke-virtual {v2, v3}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    new-instance v2, LR/K;

    const/16 v4, 0xa

    invoke-direct {v2, v0, v4, v3}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v2

    :pswitch_9
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v3, Lh1/N;

    invoke-virtual {v2, v3}, Landroid/content/Context;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    new-instance v2, LR/K;

    const/16 v4, 0x9

    invoke-direct {v2, v0, v4, v3}, LR/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    return-object v2

    :pswitch_a
    move-object/from16 v4, p1

    check-cast v4, Lg1/N;

    iget-object v5, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v5, Le1/b0;

    iget-object v8, v5, Le1/b0;->W:Le1/p;

    iget-object v8, v8, Le1/p;->O:Lv0/d0;

    invoke-virtual {v8}, Lv0/d0;->h()I

    move-result v8

    if-lez v8, :cond_15

    iput-boolean v7, v4, Lg1/N;->I:Z

    iget-object v8, v4, Lg1/N;->L:Lg1/Q;

    invoke-virtual {v8}, Lg1/Q;->Y0()Le1/v;

    move-result-object v9

    iget-wide v10, v4, Lg1/N;->J:J

    const-wide v12, 0x7fffffff7fffffffL

    invoke-static {v10, v11, v12, v13}, LD1/j;->b(JJ)Z

    move-result v10

    if-eqz v10, :cond_12

    const-wide/16 v10, 0x0

    invoke-interface {v9, v10, v11}, Le1/v;->m(J)J

    move-result-wide v10

    invoke-static {v10, v11}, LO3/A;->a(J)J

    move-result-wide v10

    iput-wide v10, v4, Lg1/N;->J:J

    invoke-interface {v9}, Le1/v;->e0()J

    move-result-wide v10

    iput-wide v10, v4, Lg1/N;->K:J

    :cond_12
    invoke-virtual {v8}, Lg1/Q;->a1()Lg1/I;

    move-result-object v8

    iget-object v8, v8, Lg1/I;->n0:Lg1/M;

    invoke-virtual {v8}, Lg1/M;->b()V

    invoke-interface {v9}, Le1/v;->e0()J

    move-result-wide v8

    iget-object v10, v1, LG1/d;->K:Ljava/lang/Object;

    move-object v14, v10

    check-cast v14, Le1/p;

    shr-long v10, v8, v0

    long-to-int v0, v10

    and-long/2addr v2, v8

    long-to-int v2, v2

    sget-object v3, Landroidx/compose/ui/layout/b;->b:[Le1/m0;

    array-length v15, v3

    move v13, v6

    :goto_b
    if-ge v13, v15, :cond_14

    aget-object v8, v3, v13

    iget-object v9, v14, Le1/p;->N:LO/L;

    invoke-virtual {v9, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move-object v12, v9

    check-cast v12, Le1/o0;

    move-object v10, v8

    check-cast v10, Le1/n0;

    iget-object v9, v10, Le1/n0;->c:Le1/o;

    iget-wide v6, v12, Le1/o0;->h:J

    move-object v8, v4

    move-object/from16 p1, v3

    move-object v3, v10

    move-wide v10, v6

    move-object v6, v12

    move v12, v0

    move v7, v13

    move v13, v2

    invoke-static/range {v8 .. v13}, Landroidx/compose/ui/layout/b;->a(Lg1/N;Le1/o;JII)V

    iget-object v8, v6, Le1/o0;->b:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_13

    iget-wide v10, v6, Le1/o0;->j:J

    iget-object v9, v6, Le1/o0;->f:Le1/o;

    move-object v8, v4

    move v12, v0

    move v13, v2

    invoke-static/range {v8 .. v13}, Landroidx/compose/ui/layout/b;->a(Lg1/N;Le1/o;JII)V

    iget-wide v10, v6, Le1/o0;->k:J

    iget-object v9, v6, Le1/o0;->g:Le1/o;

    move-object v8, v4

    move v12, v0

    move v13, v2

    invoke-static/range {v8 .. v13}, Landroidx/compose/ui/layout/b;->a(Lg1/N;Le1/o;JII)V

    :cond_13
    iget-wide v10, v6, Le1/o0;->i:J

    iget-object v9, v3, Le1/n0;->d:Le1/o;

    move-object v8, v4

    move v12, v0

    move v13, v2

    invoke-static/range {v8 .. v13}, Landroidx/compose/ui/layout/b;->a(Lg1/N;Le1/o;JII)V

    const/4 v3, 0x1

    add-int/lit8 v13, v7, 0x1

    move v7, v3

    const/4 v6, 0x0

    move-object/from16 v3, p1

    goto :goto_b

    :cond_14
    iget-object v0, v5, Le1/b0;->W:Le1/p;

    iget-object v0, v0, Le1/p;->P:LO/H;

    invoke-virtual {v0}, LO/H;->h()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-object v0, v5, Le1/b0;->W:Le1/p;

    iget-object v0, v0, Le1/p;->P:LO/H;

    iget-object v2, v0, LO/H;->a:[Ljava/lang/Object;

    iget v0, v0, LO/H;->b:I

    const/4 v6, 0x0

    :goto_c
    if-ge v6, v0, :cond_15

    aget-object v3, v2, v6

    check-cast v3, Lv0/Y;

    iget-object v7, v5, Le1/b0;->W:Le1/p;

    iget-object v7, v7, Le1/p;->Q:LF0/v;

    invoke-virtual {v7, v6}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Le1/o;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    invoke-virtual {v7}, Le1/o;->b()Le1/n;

    move-result-object v8

    iget v9, v3, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    invoke-virtual {v4, v8, v9}, Lg1/N;->c(Le1/n;F)V

    invoke-virtual {v7}, Le1/o;->d()Le1/n;

    move-result-object v8

    iget v9, v3, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    invoke-virtual {v4, v8, v9}, Lg1/N;->c(Le1/n;F)V

    invoke-virtual {v7}, Le1/o;->c()Le1/n;

    move-result-object v8

    iget v9, v3, Landroid/graphics/Rect;->right:I

    int-to-float v9, v9

    invoke-virtual {v4, v8, v9}, Lg1/N;->c(Le1/n;F)V

    invoke-virtual {v7}, Le1/o;->a()Le1/n;

    move-result-object v7

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    int-to-float v3, v3

    invoke-virtual {v4, v7, v3}, Lg1/N;->c(Le1/n;F)V

    const/4 v3, 0x1

    add-int/2addr v6, v3

    goto :goto_c

    :cond_15
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_b
    move-object/from16 v0, p1

    check-cast v0, Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const-string v3, "onTouchEvent"

    iget-object v4, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v4, La1/x;

    if-nez v2, :cond_18

    iget-object v2, v4, La1/x;->a:LG1/g;

    if-eqz v2, :cond_17

    invoke-virtual {v2, v0}, LG1/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object v0, La1/v;->J:La1/v;

    goto :goto_d

    :cond_16
    sget-object v0, La1/v;->K:La1/v;

    :goto_d
    iget-object v2, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v2, LI0/a;

    iput-object v0, v2, LI0/a;->J:Ljava/lang/Object;

    goto :goto_e

    :cond_17
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v5

    :cond_18
    iget-object v2, v4, La1/x;->a:LG1/g;

    if-eqz v2, :cond_19

    invoke-virtual {v2, v0}, LG1/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_e
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :cond_19
    invoke-static {v3}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    throw v5

    :pswitch_c
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Throwable;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, LV4/d;

    iget-object v0, v0, LV4/d;->K:Landroid/os/Handler;

    iget-object v2, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v2, LC/g;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_d
    move-object/from16 v4, p1

    check-cast v4, Le1/W;

    iget-object v6, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v6, LQ/B;

    iget-object v6, v6, LQ/B;->c:Lv0/c0;

    invoke-virtual {v6}, Lv0/c0;->h()F

    move-result v6

    iget-object v7, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v7, Le1/X;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v8, 0x0

    int-to-long v8, v8

    shl-long v10, v8, v0

    and-long/2addr v2, v8

    or-long/2addr v2, v10

    invoke-static {v4, v7}, Le1/W;->c(Le1/W;Le1/X;)V

    iget-wide v8, v7, Le1/X;->M:J

    invoke-static {v2, v3, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v2

    invoke-virtual {v7, v2, v3, v6, v5}, Le1/X;->H0(JFLK4/c;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_e
    move-object/from16 v2, p1

    check-cast v2, Le1/W;

    iget-object v0, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v0, LO0/Q;

    iget-object v6, v0, LO0/Q;->p0:LG1/e;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Le1/X;

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Le1/W;->M(Le1/W;Le1/X;IILK4/c;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_f
    move-object/from16 v2, p1

    check-cast v2, Le1/W;

    iget-object v0, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v0, LO0/o;

    iget-object v6, v0, LO0/o;->W:LK4/c;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Le1/X;

    const/4 v4, 0x0

    const/4 v7, 0x4

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Le1/W;->M(Le1/W;Le1/X;IILK4/c;I)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_10
    move-object/from16 v0, p1

    check-cast v0, Lv0/H;

    iget-object v0, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v0, LH1/J;

    iget-object v2, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v2, LH1/M;

    invoke-virtual {v0, v2}, LH1/J;->setPositionProvider(LH1/M;)V

    invoke-virtual {v0}, LH1/J;->m()V

    new-instance v0, LH1/m;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    return-object v0

    :pswitch_11
    move-object/from16 v0, p1

    check-cast v0, LH0/q;

    iget-object v2, v1, LG1/d;->K:Ljava/lang/Object;

    check-cast v2, LH0/q;

    invoke-interface {v0, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    iget-object v2, v1, LG1/d;->J:Ljava/lang/Object;

    check-cast v2, Lg1/I;

    invoke-virtual {v2, v0}, Lg1/I;->f0(LH0/q;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
