.class public final LJ0/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/f;
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final I:Lh1/v;

.field public final J:LM0/g;

.field public K:Lk1/a;

.field public final L:Ljava/util/ArrayList;

.field public final M:J

.field public N:LJ0/a;

.field public O:Z

.field public final P:LW4/c;

.field public final Q:Landroid/os/Handler;

.field public R:LO/y;

.field public S:J

.field public final T:LO/y;

.field public U:Lh1/I0;

.field public V:Z

.field public final W:LG1/a;


# direct methods
.method public constructor <init>(Lh1/v;LM0/g;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LJ0/d;->I:Lh1/v;

    iput-object p2, p0, LJ0/d;->J:LM0/g;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, LJ0/d;->L:Ljava/util/ArrayList;

    const-wide/16 v0, 0x64

    iput-wide v0, p0, LJ0/d;->M:J

    sget-object p2, LJ0/a;->I:LJ0/a;

    iput-object p2, p0, LJ0/d;->N:LJ0/a;

    const/4 p2, 0x1

    iput-boolean p2, p0, LJ0/d;->O:Z

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p2, v1, v0}, LW4/j;->a(IILW4/a;)LW4/c;

    move-result-object p2

    iput-object p2, p0, LJ0/d;->P:LW4/c;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, LJ0/d;->Q:Landroid/os/Handler;

    sget-object p2, LO/n;->a:LO/y;

    const-string v0, "null cannot be cast to non-null type androidx.collection.IntObjectMap<V of androidx.collection.IntObjectMapKt.intObjectMapOf>"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, LJ0/d;->R:LO/y;

    new-instance v1, LO/y;

    invoke-direct {v1}, LO/y;-><init>()V

    iput-object v1, p0, LJ0/d;->T:LO/y;

    new-instance v1, Lh1/I0;

    invoke-virtual {p1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object p1

    invoke-virtual {p1}, Lo1/q;->a()Lo1/o;

    move-result-object p1

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p1, p2}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    iput-object v1, p0, LJ0/d;->U:Lh1/I0;

    new-instance p1, LG1/a;

    const/16 p2, 0xa

    invoke-direct {p1, p2, p0}, LG1/a;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, LJ0/d;->W:LG1/a;

    return-void
.end method


# virtual methods
.method public final a(LD4/c;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p1, LJ0/c;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LJ0/c;

    iget v1, v0, LJ0/c;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LJ0/c;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LJ0/c;

    invoke-direct {v0, p0, p1}, LJ0/c;-><init>(LJ0/d;LD4/c;)V

    :goto_0
    iget-object p1, v0, LJ0/c;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LJ0/c;->O:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v2, v0, LJ0/c;->L:LW4/b;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object v2, v0, LJ0/c;->L:LW4/b;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LJ0/d;->P:LW4/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, LW4/b;

    invoke-direct {v2, p1}, LW4/b;-><init>(LW4/c;)V

    :cond_4
    :goto_1
    iput-object v2, v0, LJ0/c;->L:LW4/b;

    iput v4, v0, LJ0/c;->O:I

    invoke-virtual {v2, v0}, LW4/b;->a(LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-virtual {v2}, LW4/b;->c()Ljava/lang/Object;

    invoke-virtual {p0}, LJ0/d;->e()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, LJ0/d;->f()V

    :cond_6
    iget-boolean p1, p0, LJ0/d;->V:Z

    if-nez p1, :cond_7

    iput-boolean v4, p0, LJ0/d;->V:Z

    iget-object p1, p0, LJ0/d;->Q:Landroid/os/Handler;

    iget-object v5, p0, LJ0/d;->W:LG1/a;

    invoke-virtual {p1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_7
    iput-object v2, v0, LJ0/c;->L:LW4/b;

    iput v3, v0, LJ0/c;->O:I

    iget-wide v5, p0, LJ0/d;->M:J

    invoke-static {v5, v6, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_8
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final b(LO/m;)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, LO/m;->b:[I

    iget-object v3, v1, LO/m;->a:[J

    array-length v4, v3

    add-int/lit8 v4, v4, -0x2

    if-ltz v4, :cond_14

    const/4 v6, 0x0

    :goto_0
    aget-wide v7, v3, v6

    not-long v9, v7

    const/4 v11, 0x7

    shl-long/2addr v9, v11

    and-long/2addr v9, v7

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v9, v12

    cmp-long v9, v9, v12

    if-eqz v9, :cond_13

    sub-int v9, v6, v4

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v9, v9, 0x8

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v9, :cond_12

    const-wide/16 v15, 0xff

    and-long v17, v7, v15

    const-wide/16 v19, 0x80

    cmp-long v17, v17, v19

    if-gez v17, :cond_11

    shl-int/lit8 v17, v6, 0x3

    add-int v17, v17, v14

    aget v5, v2, v17

    iget-object v15, v0, LJ0/d;->T:LO/y;

    invoke-virtual {v15, v5}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lh1/I0;

    invoke-virtual {v1, v5}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lo1/p;

    const/16 v16, 0x0

    if-eqz v5, :cond_0

    iget-object v5, v5, Lo1/p;->a:Lo1/o;

    goto :goto_2

    :cond_0
    move-object/from16 v5, v16

    :goto_2
    if-eqz v5, :cond_10

    iget v10, v5, Lo1/o;->g:I

    iget-object v5, v5, Lo1/o;->d:Lo1/j;

    if-nez v15, :cond_8

    iget-object v15, v5, Lo1/j;->I:LO/L;

    iget-object v12, v15, LO/L;->b:[Ljava/lang/Object;

    iget-object v13, v15, LO/L;->a:[J

    array-length v15, v13

    add-int/lit8 v15, v15, -0x2

    move-object/from16 v26, v2

    if-ltz v15, :cond_6

    const/4 v11, 0x0

    :goto_3
    aget-wide v1, v13, v11

    move-object/from16 v27, v3

    move/from16 v28, v4

    not-long v3, v1

    const/16 v25, 0x7

    shl-long v3, v3, v25

    and-long/2addr v3, v1

    const-wide v23, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v3, v3, v23

    cmp-long v3, v3, v23

    if-eqz v3, :cond_5

    sub-int v3, v11, v15

    not-int v3, v3

    ushr-int/lit8 v3, v3, 0x1f

    const/16 v4, 0x8

    rsub-int/lit8 v3, v3, 0x8

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v3, :cond_4

    const-wide/16 v21, 0xff

    and-long v29, v1, v21

    cmp-long v29, v29, v19

    if-gez v29, :cond_3

    shl-int/lit8 v29, v11, 0x3

    add-int v29, v29, v4

    aget-object v29, v12, v29

    move-object/from16 v30, v12

    move-object/from16 v12, v29

    check-cast v12, Lo1/w;

    sget-object v29, Lo1/t;->a:Lo1/w;

    move-object/from16 v29, v13

    sget-object v13, Lo1/t;->z:Lo1/w;

    invoke-static {v12, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-static {v5, v13}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    if-eqz v12, :cond_1

    invoke-static {v12}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lr1/g;

    goto :goto_5

    :cond_1
    move-object/from16 v12, v16

    :goto_5
    invoke-static {v12}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v10, v12}, LJ0/d;->h(ILjava/lang/String;)V

    :cond_2
    :goto_6
    const/16 v12, 0x8

    goto :goto_7

    :cond_3
    move-object/from16 v30, v12

    move-object/from16 v29, v13

    goto :goto_6

    :goto_7
    shr-long/2addr v1, v12

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v13, v29

    move-object/from16 v12, v30

    goto :goto_4

    :cond_4
    move-object/from16 v30, v12

    move-object/from16 v29, v13

    const/16 v12, 0x8

    if-ne v3, v12, :cond_7

    goto :goto_8

    :cond_5
    move-object/from16 v30, v12

    move-object/from16 v29, v13

    :goto_8
    if-eq v11, v15, :cond_7

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, v27

    move/from16 v4, v28

    move-object/from16 v13, v29

    move-object/from16 v12, v30

    goto/16 :goto_3

    :cond_6
    move-object/from16 v27, v3

    move/from16 v28, v4

    :cond_7
    move/from16 v29, v14

    const-wide v23, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v25, 0x7

    goto/16 :goto_10

    :cond_8
    move-object/from16 v26, v2

    move-object/from16 v27, v3

    move/from16 v28, v4

    iget-object v1, v5, Lo1/j;->I:LO/L;

    iget-object v2, v1, LO/L;->b:[Ljava/lang/Object;

    iget-object v1, v1, LO/L;->a:[J

    array-length v3, v1

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_7

    const/4 v4, 0x0

    :goto_9
    aget-wide v11, v1, v4

    move/from16 v29, v14

    not-long v13, v11

    const/16 v25, 0x7

    shl-long v13, v13, v25

    and-long/2addr v13, v11

    const-wide v23, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v13, v13, v23

    cmp-long v13, v13, v23

    if-eqz v13, :cond_e

    sub-int v13, v4, v3

    not-int v13, v13

    ushr-int/lit8 v13, v13, 0x1f

    const/16 v14, 0x8

    rsub-int/lit8 v13, v13, 0x8

    const/4 v14, 0x0

    :goto_a
    if-ge v14, v13, :cond_d

    const-wide/16 v21, 0xff

    and-long v30, v11, v21

    cmp-long v30, v30, v19

    if-gez v30, :cond_c

    shl-int/lit8 v30, v4, 0x3

    add-int v30, v30, v14

    aget-object v30, v2, v30

    move-object/from16 v31, v1

    move-object/from16 v1, v30

    check-cast v1, Lo1/w;

    sget-object v30, Lo1/t;->a:Lo1/w;

    move-object/from16 v30, v2

    sget-object v2, Lo1/t;->z:Lo1/w;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v15, Lh1/I0;->a:Lo1/j;

    invoke-static {v1, v2}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_9

    invoke-static {v1}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lr1/g;

    goto :goto_b

    :cond_9
    move-object/from16 v1, v16

    :goto_b
    invoke-static {v5, v2}, Lo1/r;->d(Lo1/j;Lo1/w;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_a

    invoke-static {v2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/g;

    goto :goto_c

    :cond_a
    move-object/from16 v2, v16

    :goto_c
    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, LJ0/d;->h(ILjava/lang/String;)V

    :cond_b
    :goto_d
    const/16 v1, 0x8

    goto :goto_e

    :cond_c
    move-object/from16 v31, v1

    move-object/from16 v30, v2

    goto :goto_d

    :goto_e
    shr-long/2addr v11, v1

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, v30

    move-object/from16 v1, v31

    goto :goto_a

    :cond_d
    move-object/from16 v31, v1

    move-object/from16 v30, v2

    const/16 v1, 0x8

    const-wide/16 v21, 0xff

    if-ne v13, v1, :cond_f

    goto :goto_f

    :cond_e
    move-object/from16 v31, v1

    move-object/from16 v30, v2

    const-wide/16 v21, 0xff

    :goto_f
    if-eq v4, v3, :cond_f

    add-int/lit8 v4, v4, 0x1

    move/from16 v14, v29

    move-object/from16 v2, v30

    move-object/from16 v1, v31

    goto/16 :goto_9

    :cond_f
    :goto_10
    const/16 v1, 0x8

    goto :goto_11

    :cond_10
    const-string v1, "no value for specified key"

    invoke-static {v1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object v1

    throw v1

    :cond_11
    move-object/from16 v26, v2

    move-object/from16 v27, v3

    move/from16 v28, v4

    move/from16 v25, v11

    move-wide/from16 v23, v12

    move/from16 v29, v14

    move v1, v10

    :goto_11
    shr-long/2addr v7, v1

    add-int/lit8 v14, v29, 0x1

    move v10, v1

    move-wide/from16 v12, v23

    move/from16 v11, v25

    move-object/from16 v2, v26

    move-object/from16 v3, v27

    move/from16 v4, v28

    move-object/from16 v1, p1

    goto/16 :goto_1

    :cond_12
    move-object/from16 v26, v2

    move-object/from16 v27, v3

    move/from16 v28, v4

    move v1, v10

    if-ne v9, v1, :cond_14

    move/from16 v4, v28

    goto :goto_12

    :cond_13
    move-object/from16 v26, v2

    move-object/from16 v27, v3

    :goto_12
    if-eq v6, v4, :cond_14

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v26

    move-object/from16 v3, v27

    goto/16 :goto_0

    :cond_14
    return-void
.end method

.method public final c(Lo1/o;LK4/e;)V
    .locals 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lo1/o;

    invoke-virtual {p0}, LJ0/d;->d()LO/m;

    move-result-object v5

    iget v4, v4, Lo1/o;->g:I

    invoke-virtual {v5, v4}, LO/m;->a(I)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4, v3}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final d()LO/m;
    .locals 2

    iget-boolean v0, p0, LJ0/d;->O:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, LJ0/d;->O:Z

    iget-object v0, p0, LJ0/d;->I:Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v0

    invoke-static {v0}, Lo1/r;->b(Lo1/q;)LO/y;

    move-result-object v0

    iput-object v0, p0, LJ0/d;->R:LO/y;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, LJ0/d;->S:J

    :cond_0
    iget-object v0, p0, LJ0/d;->R:LO/y;

    return-object v0
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, LJ0/d;->K:Lk1/a;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final f()V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    iget-object v2, p0, LJ0/d;->K:Lk1/a;

    if-nez v2, :cond_0

    return-void

    :cond_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-ge v3, v4, :cond_1

    return-void

    :cond_1
    iget-object v3, p0, LJ0/d;->L:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v6, v0

    :goto_0
    iget-object v7, v2, Lk1/a;->a:Ljava/lang/Object;

    if-ge v6, v5, :cond_5

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LJ0/e;

    iget-object v9, v8, LJ0/e;->c:LJ0/f;

    invoke-virtual {v9}, Ljava/lang/Enum;->ordinal()I

    move-result v9

    if-eqz v9, :cond_3

    if-ne v9, v1, :cond_2

    iget v8, v8, LJ0/e;->a:I

    int-to-long v8, v8

    invoke-virtual {v2, v8, v9}, Lk1/a;->a(J)Landroid/view/autofill/AutofillId;

    move-result-object v8

    if-eqz v8, :cond_4

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v4, :cond_4

    invoke-static {v7}, LW1/c;->f(Ljava/lang/Object;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v7

    invoke-static {v7, v8}, LK1/f;->e(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/autofill/AutofillId;)V

    goto :goto_1

    :cond_2
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_3
    iget-object v8, v8, LJ0/e;->d:LC/f;

    if-eqz v8, :cond_4

    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v9, v4, :cond_4

    invoke-static {v7}, LW1/c;->f(Ljava/lang/Object;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v7

    iget-object v8, v8, LC/f;->J:Ljava/lang/Object;

    check-cast v8, Landroid/view/ViewStructure;

    invoke-static {v7, v8}, LK1/f;->d(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/ViewStructure;)V

    :cond_4
    :goto_1
    add-int/2addr v6, v1

    goto :goto_0

    :cond_5
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v5, v4, :cond_6

    invoke-static {v7}, LW1/c;->f(Ljava/lang/Object;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v4

    iget-object v2, v2, Lk1/a;->b:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v2

    new-array v1, v1, [J

    const-wide/high16 v5, -0x8000000000000000L

    aput-wide v5, v1, v0

    invoke-static {v4, v2, v1}, LK1/f;->g(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/autofill/AutofillId;[J)V

    :cond_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    :cond_7
    return-void
.end method

.method public final g(Lo1/o;Lh1/I0;)V
    .locals 5

    new-instance v0, LH1/r;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1, p0}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p0, p1, v0}, LJ0/d;->c(Lo1/o;LK4/e;)V

    const/4 p2, 0x4

    const/4 v0, 0x1

    invoke-static {p1, v0, p2}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo1/o;

    invoke-virtual {p0}, LJ0/d;->d()LO/m;

    move-result-object v2

    iget v3, v1, Lo1/o;->g:I

    invoke-virtual {v2, v3}, LO/m;->a(I)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, LJ0/d;->T:LO/y;

    iget v3, v1, Lo1/o;->g:I

    invoke-virtual {v2, v3}, LO/m;->a(I)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3}, LO/m;->b(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    check-cast v2, Lh1/I0;

    invoke-virtual {p0, v1, v2}, LJ0/d;->g(Lo1/o;Lh1/I0;)V

    goto :goto_1

    :cond_0
    const-string p1, "node not present in pruned tree before this change"

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final h(ILjava/lang/String;)V
    .locals 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v2, p0, LJ0/d;->K:Lk1/a;

    if-nez v2, :cond_1

    return-void

    :cond_1
    int-to-long v3, p1

    invoke-virtual {v2, v3, v4}, Lk1/a;->a(J)Landroid/view/autofill/AutofillId;

    move-result-object p1

    if-eqz p1, :cond_3

    if-lt v0, v1, :cond_2

    iget-object v0, v2, Lk1/a;->a:Ljava/lang/Object;

    invoke-static {v0}, LW1/c;->f(Ljava/lang/Object;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v0

    invoke-static {v0, p1, p2}, LK1/f;->f(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/autofill/AutofillId;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    const-string p1, "Invalid content capture ID"

    invoke-static {p1}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p1

    throw p1
.end method

.method public final j(ILo1/o;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, LJ0/d;->e()Z

    move-result v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    iget-object v2, v1, Lo1/o;->d:Lo1/j;

    sget-object v3, Lo1/t;->B:Lo1/w;

    iget-object v2, v2, Lo1/j;->I:LO/L;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    move-object v3, v4

    :cond_1
    check-cast v3, Ljava/lang/Boolean;

    iget-object v5, v0, LJ0/d;->N:LJ0/a;

    sget-object v6, LJ0/a;->I:LJ0/a;

    if-ne v5, v6, :cond_3

    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    sget-object v3, Lo1/i;->l:Lo1/w;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    move-object v2, v4

    :cond_2
    check-cast v2, Lo1/a;

    if-eqz v2, :cond_5

    iget-object v2, v2, Lo1/a;->b:Lx4/c;

    check-cast v2, LK4/c;

    if-eqz v2, :cond_5

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    goto :goto_0

    :cond_3
    iget-object v5, v0, LJ0/d;->N:LJ0/a;

    sget-object v6, LJ0/a;->J:LJ0/a;

    if-ne v5, v6, :cond_5

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v3, Lo1/i;->l:Lo1/w;

    invoke-virtual {v2, v3}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_4

    move-object v2, v4

    :cond_4
    check-cast v2, Lo1/a;

    if-eqz v2, :cond_5

    iget-object v2, v2, Lo1/a;->b:Lx4/c;

    check-cast v2, LK4/c;

    if-eqz v2, :cond_5

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    :cond_5
    :goto_0
    iget-object v2, v0, LJ0/d;->K:Lk1/a;

    if-nez v2, :cond_6

    :goto_1
    move-object/from16 v20, v4

    goto/16 :goto_4

    :cond_6
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1d

    if-ge v3, v5, :cond_7

    goto :goto_1

    :cond_7
    iget-object v6, v0, LJ0/d;->I:Lh1/v;

    invoke-virtual {v6}, Landroid/view/View;->getAutofillId()Landroid/view/autofill/AutofillId;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Lo1/o;->l()Lo1/o;

    move-result-object v7

    if-eqz v7, :cond_8

    iget v6, v7, Lo1/o;->g:I

    int-to-long v6, v6

    invoke-virtual {v2, v6, v7}, Lk1/a;->a(J)Landroid/view/autofill/AutofillId;

    move-result-object v6

    if-nez v6, :cond_8

    goto :goto_1

    :cond_8
    iget v7, v1, Lo1/o;->g:I

    int-to-long v8, v7

    if-lt v3, v5, :cond_9

    iget-object v2, v2, Lk1/a;->a:Ljava/lang/Object;

    invoke-static {v2}, LW1/c;->f(Ljava/lang/Object;)Landroid/view/contentcapture/ContentCaptureSession;

    move-result-object v2

    invoke-static {v2, v6, v8, v9}, LK1/f;->c(Landroid/view/contentcapture/ContentCaptureSession;Landroid/view/autofill/AutofillId;J)Landroid/view/ViewStructure;

    move-result-object v2

    new-instance v3, LC/f;

    const/16 v5, 0x19

    invoke-direct {v3, v5, v2}, LC/f;-><init>(ILjava/lang/Object;)V

    goto :goto_2

    :cond_9
    move-object v3, v4

    :goto_2
    if-nez v3, :cond_a

    goto :goto_1

    :cond_a
    sget-object v2, Lo1/t;->I:Lo1/w;

    iget-object v5, v1, Lo1/o;->d:Lo1/j;

    iget-object v6, v5, Lo1/j;->I:LO/L;

    invoke-virtual {v6, v2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_1

    :cond_b
    iget-object v2, v3, LC/f;->J:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Landroid/view/ViewStructure;

    invoke-virtual {v8}, Landroid/view/ViewStructure;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_c

    const-string v9, "android.view.contentcapture.EventTimestamp"

    iget-wide v10, v0, LJ0/d;->S:J

    invoke-virtual {v2, v9, v10, v11}, Landroid/os/BaseBundle;->putLong(Ljava/lang/String;J)V

    const-string v9, "android.view.ViewStructure.extra.EXTRA_VIEW_NODE_INDEX"

    move/from16 v10, p1

    invoke-virtual {v2, v9, v10}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    :cond_c
    sget-object v2, Lo1/t;->x:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_d

    move-object v2, v4

    :cond_d
    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_e

    invoke-virtual {v8, v7, v4, v4, v2}, Landroid/view/ViewStructure;->setId(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_e
    sget-object v2, Lo1/t;->l:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_f

    move-object v2, v4

    :cond_f
    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_10

    const-string v2, "android.widget.ViewGroup"

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    :cond_10
    sget-object v2, Lo1/t;->z:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_11

    move-object v2, v4

    :cond_11
    move-object v9, v2

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_12

    const-string v2, "android.widget.TextView"

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v14, 0x3e

    const-string v10, "\n"

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v14}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setText(Ljava/lang/CharSequence;)V

    :cond_12
    sget-object v2, Lo1/t;->D:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_13

    move-object v2, v4

    :cond_13
    check-cast v2, Lr1/g;

    if-eqz v2, :cond_14

    const-string v7, "android.widget.EditText"

    invoke-virtual {v8, v7}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setText(Ljava/lang/CharSequence;)V

    :cond_14
    sget-object v2, Lo1/t;->a:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_15

    move-object v2, v4

    :cond_15
    move-object v9, v2

    check-cast v9, Ljava/util/List;

    if-eqz v9, :cond_16

    const/4 v12, 0x0

    const/16 v14, 0x3e

    const-string v10, "\n"

    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-static/range {v9 .. v14}, LF1/a;->a(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_16
    sget-object v2, Lo1/t;->w:Lo1/w;

    invoke-virtual {v6, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_17

    move-object v2, v4

    :cond_17
    check-cast v2, Lo1/g;

    if-eqz v2, :cond_18

    iget v2, v2, Lo1/g;->a:I

    invoke-static {v2}, Lh1/J;->u(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-virtual {v8, v2}, Landroid/view/ViewStructure;->setClassName(Ljava/lang/String;)V

    :cond_18
    invoke-static {v5}, Lh1/J;->n(Lo1/j;)Lr1/J;

    move-result-object v2

    if-eqz v2, :cond_19

    iget-object v2, v2, Lr1/J;->a:Lr1/I;

    iget-object v5, v2, Lr1/I;->b:Lr1/N;

    iget-object v5, v5, Lr1/N;->a:Lr1/E;

    iget-wide v5, v5, Lr1/E;->b:J

    invoke-static {v5, v6}, LD1/o;->c(J)F

    move-result v5

    iget-object v2, v2, Lr1/I;->g:LD1/c;

    invoke-interface {v2}, LD1/c;->j()F

    move-result v6

    mul-float/2addr v6, v5

    invoke-interface {v2}, LD1/c;->L()F

    move-result v2

    mul-float/2addr v2, v6

    const/4 v5, 0x0

    invoke-virtual {v8, v2, v5, v5, v5}, Landroid/view/ViewStructure;->setTextStyle(FIII)V

    :cond_19
    invoke-virtual/range {p2 .. p2}, Lo1/o;->d()Lg1/j0;

    move-result-object v2

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Lg1/j0;->t1()LH0/p;

    move-result-object v5

    iget-boolean v5, v5, LH0/p;->V:Z

    if-eqz v5, :cond_1a

    move-object v4, v2

    :cond_1a
    if-eqz v4, :cond_1b

    invoke-virtual {v1, v4}, Lo1/o;->a(Lg1/j0;)LN0/c;

    move-result-object v2

    goto :goto_3

    :cond_1b
    sget-object v2, LN0/c;->e:LN0/c;

    :goto_3
    iget v4, v2, LN0/c;->a:F

    float-to-int v9, v4

    iget v5, v2, LN0/c;->b:F

    float-to-int v10, v5

    iget v6, v2, LN0/c;->c:F

    sub-float/2addr v6, v4

    float-to-int v13, v6

    iget v2, v2, LN0/c;->d:F

    sub-float/2addr v2, v5

    float-to-int v14, v2

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual/range {v8 .. v14}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    move-object/from16 v20, v3

    :goto_4
    if-nez v20, :cond_1c

    goto :goto_5

    :cond_1c
    iget-object v2, v0, LJ0/d;->L:Ljava/util/ArrayList;

    new-instance v3, LJ0/e;

    iget-wide v4, v0, LJ0/d;->S:J

    sget-object v19, LJ0/f;->I:LJ0/f;

    iget v6, v1, Lo1/o;->g:I

    move-object v15, v3

    move/from16 v16, v6

    move-wide/from16 v17, v4

    invoke-direct/range {v15 .. v20}, LJ0/e;-><init>(IJLJ0/f;LC/f;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5
    new-instance v2, LH0/m;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v0}, LH0/m;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, LJ0/d;->c(Lo1/o;LK4/e;)V

    return-void
.end method

.method public final k(Lo1/o;)V
    .locals 8

    invoke-virtual {p0}, LJ0/d;->e()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v2, p1, Lo1/o;->g:I

    iget-object v0, p0, LJ0/d;->L:Ljava/util/ArrayList;

    new-instance v7, LJ0/e;

    iget-wide v3, p0, LJ0/d;->S:J

    sget-object v5, LJ0/f;->J:LJ0/f;

    const/4 v6, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, LJ0/e;-><init>(IJLJ0/f;LC/f;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/o;

    invoke-virtual {p0, v2}, LJ0/d;->k(Lo1/o;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final l()V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, LJ0/d;->T:LO/y;

    invoke-virtual {v1}, LO/y;->c()V

    invoke-virtual/range {p0 .. p0}, LJ0/d;->d()LO/m;

    move-result-object v2

    iget-object v3, v2, LO/m;->b:[I

    iget-object v4, v2, LO/m;->c:[Ljava/lang/Object;

    iget-object v2, v2, LO/m;->a:[J

    array-length v5, v2

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_3

    const/4 v7, 0x0

    :goto_0
    aget-wide v8, v2, v7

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

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v10, :cond_1

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_0

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget v14, v3, v13

    aget-object v13, v4, v13

    check-cast v13, Lo1/p;

    new-instance v15, Lh1/I0;

    iget-object v13, v13, Lo1/p;->a:Lo1/o;

    invoke-virtual/range {p0 .. p0}, LJ0/d;->d()LO/m;

    move-result-object v6

    invoke-direct {v15, v13, v6}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    invoke-virtual {v1, v14, v15}, LO/y;->h(ILjava/lang/Object;)V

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
    new-instance v1, Lh1/I0;

    iget-object v2, v0, LJ0/d;->I:Lh1/v;

    invoke-virtual {v2}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v2

    invoke-virtual {v2}, Lo1/q;->a()Lo1/o;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, LJ0/d;->d()LO/m;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lh1/I0;-><init>(Lo1/o;LO/m;)V

    iput-object v1, v0, LJ0/d;->U:Lh1/I0;

    return-void
.end method

.method public final onStart(Landroidx/lifecycle/u;)V
    .locals 1

    iget-object p1, p0, LJ0/d;->J:LM0/g;

    invoke-virtual {p1}, LM0/g;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk1/a;

    iput-object p1, p0, LJ0/d;->K:Lk1/a;

    iget-object p1, p0, LJ0/d;->I:Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object p1

    invoke-virtual {p1}, Lo1/q;->a()Lo1/o;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p0, v0, p1}, LJ0/d;->j(ILo1/o;)V

    invoke-virtual {p0}, LJ0/d;->f()V

    return-void
.end method

.method public final onStop(Landroidx/lifecycle/u;)V
    .locals 0

    iget-object p1, p0, LJ0/d;->I:Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object p1

    invoke-virtual {p1}, Lo1/q;->a()Lo1/o;

    move-result-object p1

    invoke-virtual {p0, p1}, LJ0/d;->k(Lo1/o;)V

    invoke-virtual {p0}, LJ0/d;->f()V

    const/4 p1, 0x0

    iput-object p1, p0, LJ0/d;->K:Lk1/a;

    return-void
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    iget-object p1, p0, LJ0/d;->Q:Landroid/os/Handler;

    iget-object v0, p0, LJ0/d;->W:LG1/a;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, LJ0/d;->K:Lk1/a;

    return-void
.end method
