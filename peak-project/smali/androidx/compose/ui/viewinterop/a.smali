.class public abstract Landroidx/compose/ui/viewinterop/a;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ILH0/q;LK4/c;LK4/c;Lv0/r;)V
    .locals 9

    const v0, -0x6a521d79

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p0, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p4, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p0

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    and-int/lit8 v1, p0, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p4, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    or-int/lit16 v0, v0, 0x180

    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p4, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v8, LG1/c;->M:LG1/c;

    and-int/lit8 v1, v0, 0xe

    or-int/lit16 v1, v1, 0xc00

    and-int/lit8 v2, v0, 0x70

    or-int/2addr v1, v2

    const v2, 0xe000

    shl-int/lit8 v0, v0, 0x6

    and-int/2addr v0, v2

    or-int v6, v1, v0

    const/4 v2, 0x0

    move-object v0, p2

    move-object v1, p1

    move-object v3, v8

    move-object v4, v8

    move-object v5, p4

    invoke-static/range {v0 .. v6}, Landroidx/compose/ui/viewinterop/a;->b(LK4/c;LH0/q;LK4/c;LK4/c;LK4/c;Lv0/r;I)V

    move-object v3, v8

    goto :goto_4

    :cond_5
    invoke-virtual {p4}, Lv0/r;->U()V

    move-object v3, p3

    :goto_4
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_6

    new-instance v7, LG1/p;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p2

    move-object v2, p1

    move v4, p0

    invoke-direct/range {v0 .. v5}, LG1/p;-><init>(Ljava/lang/Object;LH0/q;Lx4/c;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final b(LK4/c;LH0/q;LK4/c;LK4/c;LK4/c;Lv0/r;I)V
    .locals 21

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move/from16 v12, p6

    const v0, -0xabaf393

    invoke-virtual {v11, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v12, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v11, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v12

    goto :goto_1

    :cond_1
    move v0, v12

    :goto_1
    and-int/lit8 v1, v12, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v11, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    or-int/lit16 v0, v0, 0x180

    and-int/lit16 v1, v12, 0xc00

    if-nez v1, :cond_5

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x800

    goto :goto_3

    :cond_4
    const/16 v1, 0x400

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v12, 0x6000

    if-nez v1, :cond_7

    invoke-virtual {v11, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x4000

    goto :goto_4

    :cond_6
    const/16 v1, 0x2000

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v0, 0x2493

    const/16 v2, 0x2492

    if-eq v1, v2, :cond_8

    const/4 v1, 0x1

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    :goto_5
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v11, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_11

    iget-wide v1, v11, Lv0/r;->T:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v15

    sget-object v1, Landroidx/compose/ui/viewinterop/FocusGroupPropertiesElement;->a:Landroidx/compose/ui/viewinterop/FocusGroupPropertiesElement;

    invoke-interface {v8, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/focus/FocusTargetNode$FocusTargetElement;->a:Landroidx/compose/ui/focus/FocusTargetNode$FocusTargetElement;

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    sget-object v3, Landroidx/compose/ui/viewinterop/FocusTargetPropertiesElement;->a:Landroidx/compose/ui/viewinterop/FocusTargetPropertiesElement;

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-static {v1, v11}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v11, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, LD1/c;

    sget-object v1, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v11, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, LD1/m;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    sget-object v1, Lq2/a;->a:Lv0/o0;

    invoke-virtual {v11, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroidx/lifecycle/u;

    sget-object v1, LB2/b;->a:Lv0/o0;

    invoke-virtual {v11, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LA2/f;

    const v14, 0x4e5e438f    # 9.3224237E8f

    invoke-virtual {v11, v14}, Lv0/r;->Z(I)V

    and-int/lit8 v0, v0, 0xe

    iget-wide v13, v11, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    sget-object v14, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v11, v14}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/Context;

    move-object/from16 p2, v3

    invoke-static/range {p5 .. p5}, Lv0/b;->w(Lv0/r;)Lv0/q;

    move-result-object v3

    move-object/from16 v16, v1

    sget-object v1, LE0/m;->a:Lv0/U0;

    invoke-virtual {v11, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LE0/k;

    move-object/from16 v17, v2

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v11, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    and-int/lit8 v19, v0, 0xe

    move-object/from16 v20, v4

    xor-int/lit8 v4, v19, 0x6

    move-object/from16 v19, v5

    const/4 v5, 0x4

    if-le v4, v5, :cond_9

    invoke-virtual {v11, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    :cond_9
    and-int/lit8 v0, v0, 0x6

    if-ne v0, v5, :cond_b

    :cond_a
    const/4 v0, 0x1

    goto :goto_6

    :cond_b
    const/4 v0, 0x0

    :goto_6
    or-int v0, v18, v0

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual {v11, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual {v11, v13}, Lv0/r;->d(I)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual {v11, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v0, v4

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v0, :cond_d

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v4, v0, :cond_c

    goto :goto_7

    :cond_c
    move-object/from16 v7, p2

    move-object v13, v6

    move-object/from16 v12, v16

    move-object/from16 v14, v17

    move-object/from16 v9, v19

    move-object/from16 v8, v20

    goto :goto_8

    :cond_d
    :goto_7
    new-instance v5, LG1/s;

    move-object v0, v5

    move-object/from16 v4, v16

    move-object/from16 v16, v1

    move-object v1, v14

    move-object/from16 v14, v17

    move-object/from16 v17, v2

    move-object/from16 v2, p0

    move-object/from16 v7, p2

    move-object v12, v4

    move-object/from16 v8, v20

    move-object/from16 v4, v16

    move-object v10, v5

    move-object/from16 v9, v19

    move v5, v13

    move-object v13, v6

    move-object/from16 v6, v17

    invoke-direct/range {v0 .. v6}, LG1/s;-><init>(Landroid/content/Context;LK4/c;Lv0/q;LE0/k;ILandroid/view/View;)V

    invoke-virtual {v11, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v10

    :goto_8
    check-cast v4, LK4/a;

    const/16 v0, 0x7d

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v11, v1, v0, v1, v2}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    iput-boolean v2, v11, Lv0/r;->r:Z

    iget-boolean v0, v11, Lv0/r;->S:Z

    if-eqz v0, :cond_e

    invoke-virtual {v11, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_e
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_9
    sget-object v0, Lg1/k;->f:Lg1/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v7, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->L:LG1/q;

    invoke-static {v0, v13, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->M:LG1/q;

    invoke-static {v0, v9, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->N:LG1/q;

    invoke-static {v0, v14, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->O:LG1/q;

    invoke-static {v0, v12, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->P:LG1/q;

    invoke-static {v0, v8, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v11, Lv0/r;->S:Z

    if-nez v2, :cond_f

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    :cond_f
    invoke-static {v15, v11, v15, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v0, LG1/q;->J:LG1/q;

    move-object/from16 v5, p4

    invoke-static {v0, v5, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LG1/q;->K:LG1/q;

    move-object/from16 v4, p3

    invoke-static {v0, v4, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v0, 0x1

    invoke-virtual {v11, v0}, Lv0/r;->p(Z)V

    const/4 v0, 0x0

    invoke-virtual {v11, v0}, Lv0/r;->p(Z)V

    move-object v3, v1

    goto :goto_a

    :cond_11
    move-object v4, v9

    move-object v5, v10

    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object/from16 v3, p2

    :goto_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_12

    new-instance v9, LG1/r;

    const/4 v7, 0x0

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v7}, LG1/r;-><init>(Ljava/lang/Object;LH0/q;Ljava/lang/Object;Ljava/lang/Object;Lx4/c;II)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final c(Lg1/I;)LG1/w;
    .locals 0

    iget-object p0, p0, Lg1/I;->V:LG1/w;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "Required value was null."

    invoke-static {p0}, LA/f;->e(Ljava/lang/String;)LD2/c;

    move-result-object p0

    throw p0
.end method
