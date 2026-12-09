.class public abstract LO3/M;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LK4/a;LH1/D;LD0/g;Lv0/r;II)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p3

    move/from16 v9, p4

    const v0, 0x3145f7ad

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v8, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v9

    goto :goto_1

    :cond_1
    move v0, v9

    :goto_1
    and-int/lit8 v1, p5, 0x2

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x30

    :cond_2
    move-object/from16 v2, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v2, v9, 0x30

    if-nez v2, :cond_2

    move-object/from16 v2, p1

    invoke-virtual {v8, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :goto_3
    and-int/lit16 v3, v9, 0x180

    move-object/from16 v12, p2

    if-nez v3, :cond_6

    invoke-virtual {v8, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x100

    goto :goto_4

    :cond_5
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v0, v3

    :cond_6
    move v13, v0

    and-int/lit16 v0, v13, 0x93

    const/16 v3, 0x92

    const/4 v15, 0x0

    if-eq v0, v3, :cond_7

    const/4 v0, 0x1

    goto :goto_5

    :cond_7
    move v0, v15

    :goto_5
    and-int/lit8 v3, v13, 0x1

    invoke-virtual {v8, v3, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz v1, :cond_8

    new-instance v0, LH1/D;

    invoke-direct {v0}, LH1/D;-><init>()V

    move-object v6, v0

    goto :goto_6

    :cond_8
    move-object v6, v2

    :goto_6
    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v8, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/view/View;

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v8, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, LD1/c;

    sget-object v0, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v8, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, LD1/m;

    invoke-static/range {p3 .. p3}, Lv0/b;->w(Lv0/r;)Lv0/q;

    move-result-object v2

    invoke-static/range {p2 .. p3}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    new-array v0, v15, [Ljava/lang/Object;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v15, v11, :cond_9

    sget-object v15, LH1/g;->J:LH1/g;

    invoke-virtual {v8, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v15, LK4/a;

    invoke-static {v0, v15, v8}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Ljava/util/UUID;

    invoke-virtual {v8, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v8, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    or-int v0, v0, v16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v0, :cond_b

    if-ne v10, v11, :cond_a

    goto :goto_7

    :cond_a
    move-object/from16 p1, v4

    move-object v12, v6

    const/4 v3, 0x1

    goto :goto_9

    :cond_b
    :goto_7
    new-instance v10, LH1/F;

    move-object v0, v10

    move-object v14, v1

    move-object/from16 v1, p0

    move-object v9, v2

    move-object v2, v6

    move-object/from16 p1, v4

    move-object v12, v6

    move-object v6, v15

    invoke-direct/range {v0 .. v6}, LH1/F;-><init>(LK4/a;LH1/D;Landroid/view/View;LD1/m;LD1/c;Ljava/util/UUID;)V

    new-instance v0, LH0/m;

    const/4 v1, 0x1

    invoke-direct {v0, v1, v14}, LH0/m;-><init>(ILjava/lang/Object;)V

    new-instance v1, LD0/g;

    const v2, 0x14ae31cc

    const/4 v3, 0x1

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    iget-object v0, v10, LH1/F;->O:LH1/C;

    invoke-virtual {v0, v9}, Lh1/a;->setParentCompositionContext(Lv0/u;)V

    iget-object v2, v0, LH1/C;->R:Lv0/g0;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput-boolean v3, v0, LH1/C;->V:Z

    iget-object v1, v0, Lh1/a;->L:Lv0/u;

    if-nez v1, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_8

    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "createComposition requires either a parent reference or the View to be attachedto a window. Attach the View or call setParentCompositionReference."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    :goto_8
    invoke-virtual {v0}, Lh1/a;->c()V

    invoke-virtual {v8, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_9
    check-cast v10, LH1/F;

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {v8, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_e

    if-ne v2, v11, :cond_f

    :cond_e
    new-instance v2, LH1/a;

    const/4 v1, 0x0

    invoke-direct {v2, v10, v1}, LH1/a;-><init>(LH1/F;LB4/d;)V

    invoke-virtual {v8, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v2, LK4/e;

    invoke-static {v2, v0, v8}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v8, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_10

    if-ne v1, v11, :cond_11

    :cond_10
    new-instance v1, LH1/c;

    const/4 v0, 0x0

    invoke-direct {v1, v10, v0}, LH1/c;-><init>(LH1/F;I)V

    invoke-virtual {v8, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v1, LK4/c;

    invoke-static {v10, v1, v8}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v8, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    and-int/lit8 v1, v13, 0xe

    const/4 v2, 0x4

    if-ne v1, v2, :cond_12

    move v1, v3

    goto :goto_a

    :cond_12
    const/4 v1, 0x0

    :goto_a
    or-int/2addr v0, v1

    and-int/lit8 v1, v13, 0x70

    const/16 v2, 0x20

    if-ne v1, v2, :cond_13

    move v14, v3

    goto :goto_b

    :cond_13
    const/4 v14, 0x0

    :goto_b
    or-int/2addr v0, v14

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    invoke-virtual {v8, v1}, Lv0/r;->d(I)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_14

    if-ne v1, v11, :cond_15

    :cond_14
    new-instance v1, LH1/d;

    move-object/from16 v0, p1

    invoke-direct {v1, v10, v7, v12, v0}, LH1/d;-><init>(LH1/F;LK4/a;LH1/D;LD1/m;)V

    invoke-virtual {v8, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v1, LK4/a;

    invoke-static {v1, v8}, Lv0/b;->g(LK4/a;Lv0/r;)V

    move-object v2, v12

    goto :goto_c

    :cond_16
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_17

    new-instance v8, LH1/e;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LH1/e;-><init>(LK4/a;LH1/D;LD0/g;II)V

    iput-object v8, v6, Lv0/p0;->d:LK4/e;

    :cond_17
    return-void
.end method

.method public static final b(LH0/q;LK4/e;Lv0/r;I)V
    .locals 8

    const v0, 0x4100086b

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    const/4 v3, 0x1

    if-eq v1, v2, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_5

    sget-object v1, LH1/i;->b:LH1/i;

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, Le1/L;

    shr-int/lit8 v2, v0, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0x180

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/2addr v0, v2

    iget-wide v4, p2, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {p0, p2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    shl-int/lit8 v0, v0, 0x6

    and-int/lit16 v0, v0, 0x380

    or-int/lit8 v0, v0, 0x6

    invoke-virtual {p2}, Lv0/r;->d0()V

    iget-boolean v7, p2, Lv0/r;->S:Z

    if-eqz v7, :cond_6

    invoke-virtual {p2, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_6
    invoke-virtual {p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v1, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v4, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v4, p2, Lv0/r;->S:Z

    if-nez v4, :cond_7

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    :cond_7
    invoke-static {v2, p2, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v5, p2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v0, v0, 0x6

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, p2, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_9
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_a

    new-instance v0, LH1/j;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p3, v1}, LH1/j;-><init>(LH0/q;LK4/e;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method
