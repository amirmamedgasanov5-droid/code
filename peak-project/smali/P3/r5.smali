.class public abstract LP3/r5;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lx2/C;Ljava/lang/String;LH0/q;LH0/d;Ljava/lang/String;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;Lv0/r;II)V
    .locals 21

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p10

    move-object/from16 v14, p11

    const v0, 0x6daffdb6

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p12, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v14, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int v0, p12, v0

    goto :goto_1

    :cond_1
    move/from16 v0, p12

    :goto_1
    and-int/lit8 v3, p12, 0x30

    const/16 v4, 0x20

    if-nez v3, :cond_3

    invoke-virtual {v14, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :cond_3
    or-int/lit16 v0, v0, 0x6d80

    const/high16 v3, 0x30000

    and-int v3, p12, v3

    move-object/from16 v15, p5

    if-nez v3, :cond_5

    invoke-virtual {v14, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/high16 v3, 0x20000

    goto :goto_3

    :cond_4
    const/high16 v3, 0x10000

    :goto_3
    or-int/2addr v0, v3

    :cond_5
    const/high16 v3, 0x180000

    and-int v3, p12, v3

    move-object/from16 v10, p6

    if-nez v3, :cond_7

    invoke-virtual {v14, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/high16 v3, 0x100000

    goto :goto_4

    :cond_6
    const/high16 v3, 0x80000

    :goto_4
    or-int/2addr v0, v3

    :cond_7
    const/high16 v3, 0xc00000

    and-int v3, p12, v3

    move-object/from16 v9, p7

    if-nez v3, :cond_9

    invoke-virtual {v14, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/high16 v3, 0x800000

    goto :goto_5

    :cond_8
    const/high16 v3, 0x400000

    :goto_5
    or-int/2addr v0, v3

    :cond_9
    const/high16 v3, 0x6000000

    and-int v3, p12, v3

    move-object/from16 v8, p8

    if-nez v3, :cond_b

    invoke-virtual {v14, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/high16 v3, 0x4000000

    goto :goto_6

    :cond_a
    const/high16 v3, 0x2000000

    :goto_6
    or-int/2addr v0, v3

    :cond_b
    const/high16 v3, 0x30000000

    or-int/2addr v0, v3

    and-int/lit8 v3, p13, 0x6

    if-nez v3, :cond_d

    invoke-virtual {v14, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    move v3, v2

    goto :goto_7

    :cond_c
    move v3, v1

    :goto_7
    or-int v3, p13, v3

    goto :goto_8

    :cond_d
    move/from16 v3, p13

    :goto_8
    const v5, 0x12492493

    and-int/2addr v5, v0

    const v6, 0x12492492

    if-ne v5, v6, :cond_f

    and-int/lit8 v5, v3, 0x3

    if-ne v5, v1, :cond_f

    invoke-virtual/range {p11 .. p11}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_9

    :cond_e
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v10, p9

    goto/16 :goto_f

    :cond_f
    :goto_9
    invoke-virtual/range {p11 .. p11}, Lv0/r;->W()V

    and-int/lit8 v1, p12, 0x1

    if-eqz v1, :cond_11

    invoke-virtual/range {p11 .. p11}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_a

    :cond_10
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move-object/from16 v7, p4

    move-object/from16 v18, p9

    goto :goto_b

    :cond_11
    :goto_a
    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v5, LH0/c;->I:LH0/h;

    const/4 v6, 0x0

    move-object/from16 v16, v1

    move-object/from16 v17, v5

    move-object v7, v6

    move-object/from16 v18, v7

    :goto_b
    invoke-virtual/range {p11 .. p11}, Lv0/r;->q()V

    const v1, 0xe000

    and-int v5, v0, v1

    const/16 v6, 0x4000

    const/16 v19, 0x0

    if-ne v5, v6, :cond_12

    const/4 v5, 0x1

    goto :goto_c

    :cond_12
    move/from16 v5, v19

    :goto_c
    and-int/lit8 v6, v0, 0x70

    if-ne v6, v4, :cond_13

    const/4 v4, 0x1

    goto :goto_d

    :cond_13
    move/from16 v4, v19

    :goto_d
    or-int/2addr v4, v5

    and-int/lit8 v3, v3, 0xe

    if-ne v3, v2, :cond_14

    const/4 v6, 0x1

    goto :goto_e

    :cond_14
    move/from16 v6, v19

    :goto_e
    or-int v2, v4, v6

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_15

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v3, v2, :cond_16

    :cond_15
    iget-object v2, v11, Lx2/C;->v:Lx2/N;

    new-instance v3, Lx2/A;

    invoke-direct {v3, v2, v12, v7}, Lx2/A;-><init>(Lx2/N;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v13, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v3}, Lx2/A;->c()Lx2/z;

    move-result-object v3

    invoke-virtual {v14, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object v2, v3

    check-cast v2, Lx2/z;

    and-int/lit16 v3, v0, 0x1f8e

    shr-int/lit8 v0, v0, 0x3

    and-int/2addr v1, v0

    or-int/2addr v1, v3

    const/high16 v3, 0x70000

    and-int/2addr v3, v0

    or-int/2addr v1, v3

    const/high16 v3, 0x380000

    and-int/2addr v3, v0

    or-int/2addr v1, v3

    const/high16 v3, 0x1c00000

    and-int/2addr v3, v0

    or-int/2addr v1, v3

    const/high16 v3, 0xe000000

    and-int/2addr v0, v3

    or-int v19, v1, v0

    move-object/from16 v0, p0

    move-object v1, v2

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v20, v7

    move-object/from16 v7, p8

    move-object/from16 v8, v18

    move-object/from16 v9, p11

    move/from16 v10, v19

    invoke-static/range {v0 .. v10}, LP3/r5;->b(Lx2/C;Lx2/z;LH0/q;LH0/d;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;Lv0/r;I)V

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move-object/from16 v10, v18

    move-object/from16 v5, v20

    :goto_f
    invoke-virtual/range {p11 .. p11}, Lv0/r;->t()Lv0/p0;

    move-result-object v14

    if-eqz v14, :cond_17

    new-instance v9, Ly2/r;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object v15, v9

    move-object/from16 v9, p8

    move-object/from16 v11, p10

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, Ly2/r;-><init>(Lx2/C;Ljava/lang/String;LH0/q;LH0/d;Ljava/lang/String;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;II)V

    iput-object v15, v14, Lv0/p0;->d:LK4/e;

    :cond_17
    return-void
.end method

.method public static final b(Lx2/C;Lx2/z;LH0/q;LH0/d;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;Lv0/r;I)V
    .locals 36

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    move-object/from16 v7, p9

    move/from16 v15, p10

    const/4 v14, 0x0

    const/4 v13, 0x1

    const v0, -0x751a66d8

    invoke-virtual {v7, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v15, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v15

    goto :goto_1

    :cond_1
    move v0, v15

    :goto_1
    and-int/lit8 v2, v15, 0x30

    if-nez v2, :cond_3

    invoke-virtual {v7, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v15, 0x180

    move-object/from16 v6, p2

    if-nez v2, :cond_5

    invoke-virtual {v7, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v15, 0xc00

    move-object/from16 v5, p3

    if-nez v2, :cond_7

    invoke-virtual {v7, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x800

    goto :goto_4

    :cond_6
    const/16 v2, 0x400

    :goto_4
    or-int/2addr v0, v2

    :cond_7
    and-int/lit16 v2, v15, 0x6000

    move-object/from16 v4, p4

    if-nez v2, :cond_9

    invoke-virtual {v7, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x4000

    goto :goto_5

    :cond_8
    const/16 v2, 0x2000

    :goto_5
    or-int/2addr v0, v2

    :cond_9
    const/high16 v2, 0x30000

    and-int/2addr v2, v15

    if-nez v2, :cond_b

    move-object/from16 v2, p5

    invoke-virtual {v7, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    const/high16 v16, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v16, 0x10000

    :goto_6
    or-int v0, v0, v16

    goto :goto_7

    :cond_b
    move-object/from16 v2, p5

    :goto_7
    const/high16 v16, 0x180000

    and-int v17, v15, v16

    if-nez v17, :cond_d

    invoke-virtual {v7, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_c

    const/high16 v17, 0x100000

    goto :goto_8

    :cond_c
    const/high16 v17, 0x80000

    :goto_8
    or-int v0, v0, v17

    :cond_d
    const/high16 v17, 0xc00000

    and-int v19, v15, v17

    if-nez v19, :cond_f

    invoke-virtual {v7, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_e

    const/high16 v19, 0x800000

    goto :goto_9

    :cond_e
    const/high16 v19, 0x400000

    :goto_9
    or-int v0, v0, v19

    :cond_f
    const/high16 v19, 0x6000000

    and-int v19, v15, v19

    if-nez v19, :cond_11

    invoke-virtual {v7, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_10

    const/high16 v19, 0x4000000

    goto :goto_a

    :cond_10
    const/high16 v19, 0x2000000

    :goto_a
    or-int v0, v0, v19

    :cond_11
    move v6, v0

    const v0, 0x2492493

    and-int/2addr v0, v6

    const v3, 0x2492492

    if-ne v0, v3, :cond_13

    invoke-virtual/range {p9 .. p9}, Lv0/r;->D()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_b

    :cond_12
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object v1, v7

    move-object v13, v8

    goto/16 :goto_53

    :cond_13
    :goto_b
    invoke-virtual/range {p9 .. p9}, Lv0/r;->W()V

    and-int/lit8 v0, v15, 0x1

    if-eqz v0, :cond_15

    invoke-virtual/range {p9 .. p9}, Lv0/r;->A()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_c

    :cond_14
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    :cond_15
    :goto_c
    invoke-virtual/range {p9 .. p9}, Lv0/r;->q()V

    sget-object v0, Lq2/a;->a:Lv0/o0;

    invoke-virtual {v7, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroidx/lifecycle/u;

    invoke-static/range {p9 .. p9}, Lt2/a;->a(Lv0/r;)Landroidx/lifecycle/d0;

    move-result-object v0

    if-eqz v0, :cond_90

    invoke-interface {v0}, Landroidx/lifecycle/d0;->f()Landroidx/lifecycle/c0;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "viewModelStore"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v8, Lx2/C;->p:Lx2/p;

    new-instance v13, Landroidx/lifecycle/b0;

    sget-object v2, Lx2/p;->c:Ln2/B;

    invoke-direct {v13, v0, v2, v14}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;I)V

    const-class v23, Lx2/p;

    invoke-static/range {v23 .. v23}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object v13

    check-cast v13, Lx2/p;

    invoke-static {v1, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v13, v8, Lx2/C;->g:Ly4/j;

    if-eqz v1, :cond_16

    goto :goto_d

    :cond_16
    invoke-virtual {v13}, Ly4/j;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8f

    new-instance v1, Landroidx/lifecycle/b0;

    const/4 v14, 0x0

    invoke-direct {v1, v0, v2, v14}, Landroidx/lifecycle/b0;-><init>(Landroidx/lifecycle/c0;Landroidx/lifecycle/Y;I)V

    invoke-static/range {v23 .. v23}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/lifecycle/b0;->a(Lkotlin/jvm/internal/e;)Landroidx/lifecycle/W;

    move-result-object v0

    check-cast v0, Lx2/p;

    iput-object v0, v8, Lx2/C;->p:Lx2/p;

    :goto_d
    const-string v0, "graph"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v13}, Ly4/j;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual/range {p0 .. p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/p;->I:Landroidx/lifecycle/p;

    if-eq v0, v1, :cond_17

    goto :goto_e

    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot set a new graph on a NavController with entries on the back stack after the NavController has been destroyed. Please ensure that your NavHost has the same lifetime as your NavController."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_e
    iget-object v0, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v0, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    iget-object v0, v8, Lx2/C;->c:Lx2/z;

    iget-object v2, v8, Lx2/C;->w:Ljava/util/LinkedHashMap;

    if-eqz v0, :cond_1d

    new-instance v14, Ljava/util/ArrayList;

    iget-object v1, v8, Lx2/C;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-direct {v14, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    move-object/from16 v24, v1

    const-string v1, "id"

    invoke-static {v14, v1}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v14

    check-cast v14, Ljava/lang/Iterable;

    invoke-interface {v14}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_10
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v25

    if-eqz v25, :cond_19

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v4, v25

    check-cast v4, Lx2/m;

    const/4 v5, 0x1

    iput-boolean v5, v4, Lx2/m;->d:Z

    move-object/from16 v5, p3

    move-object/from16 v4, p4

    goto :goto_10

    :cond_19
    sget-object v4, Lx2/b;->L:Lx2/b;

    invoke-static {v4}, Lx2/g;->e(LK4/c;)Lx2/F;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v8, v1, v5, v4}, Lx2/C;->s(ILandroid/os/Bundle;Lx2/F;)Z

    move-result v4

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_11
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lx2/m;

    move-object/from16 v25, v5

    const/4 v5, 0x0

    iput-boolean v5, v14, Lx2/m;->d:Z

    move-object/from16 v5, v25

    goto :goto_11

    :cond_1a
    const/4 v5, 0x0

    if-eqz v4, :cond_1b

    const/4 v4, 0x1

    invoke-virtual {v8, v1, v4, v5}, Lx2/C;->o(IZZ)Z

    move-result v1

    :cond_1b
    move-object/from16 v5, p3

    move-object/from16 v4, p4

    move-object/from16 v1, v24

    goto :goto_f

    :cond_1c
    iget v0, v0, Lx2/w;->N:I

    const/4 v1, 0x1

    const/4 v4, 0x0

    invoke-virtual {v8, v0, v1, v4}, Lx2/C;->o(IZZ)Z

    :cond_1d
    iput-object v9, v8, Lx2/C;->c:Lx2/z;

    iget-object v0, v8, Lx2/C;->d:Landroid/os/Bundle;

    iget-object v1, v8, Lx2/C;->v:Lx2/N;

    if-eqz v0, :cond_1e

    const-string v4, "android-support-nav:controller:navigatorState:names"

    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    if-eqz v4, :cond_1e

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_12
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v14, "name"

    invoke-static {v5, v14}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    goto :goto_12

    :cond_1e
    iget-object v0, v8, Lx2/C;->e:[Landroid/os/Parcelable;

    const-string v4, " cannot be found from the current destination "

    iget-object v5, v8, Lx2/C;->a:Landroid/content/Context;

    if-eqz v0, :cond_24

    array-length v14, v0

    const/4 v15, 0x0

    :goto_13
    if-ge v15, v14, :cond_23

    move/from16 v24, v14

    aget-object v14, v0, v15

    move-object/from16 v25, v0

    const-string v0, "null cannot be cast to non-null type androidx.navigation.NavBackStackEntryState"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lx2/l;

    iget v0, v14, Lx2/l;->J:I

    const/4 v12, 0x0

    invoke-virtual {v8, v0, v12}, Lx2/C;->d(ILx2/w;)Lx2/w;

    move-result-object v11

    if-eqz v11, :cond_21

    invoke-virtual/range {p0 .. p0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v0

    iget-object v12, v8, Lx2/C;->p:Lx2/p;

    invoke-virtual {v14, v5, v11, v0, v12}, Lx2/l;->a(Landroid/content/Context;Lx2/w;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v0

    iget-object v11, v11, Lx2/w;->I:Ljava/lang/String;

    invoke-virtual {v1, v11}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v11

    invoke-virtual {v2, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_1f

    new-instance v12, Lx2/m;

    invoke-direct {v12, v8, v11}, Lx2/m;-><init>(Lx2/C;Lx2/M;)V

    invoke-interface {v2, v11, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1f
    check-cast v12, Lx2/m;

    invoke-virtual {v13, v0}, Ly4/j;->addLast(Ljava/lang/Object;)V

    invoke-virtual {v12, v0}, Lx2/m;->a(Lx2/k;)V

    iget-object v11, v0, Lx2/k;->J:Lx2/w;

    iget-object v11, v11, Lx2/w;->J:Lx2/z;

    if-eqz v11, :cond_20

    iget v11, v11, Lx2/w;->N:I

    invoke-virtual {v8, v11}, Lx2/C;->f(I)Lx2/k;

    move-result-object v11

    invoke-virtual {v8, v0, v11}, Lx2/C;->j(Lx2/k;Lx2/k;)V

    :cond_20
    const/4 v11, 0x1

    add-int/2addr v15, v11

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    move/from16 v14, v24

    move-object/from16 v0, v25

    goto :goto_13

    :cond_21
    sget v1, Lx2/w;->Q:I

    invoke-static {v5, v0}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Restoring the Navigation back stack failed: destination "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-eqz v0, :cond_22

    iget-object v14, v0, Lx2/k;->J:Lx2/w;

    goto :goto_14

    :cond_22
    const/4 v14, 0x0

    :goto_14
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_23
    invoke-virtual/range {p0 .. p0}, Lx2/C;->v()V

    const/4 v11, 0x0

    iput-object v11, v8, Lx2/C;->e:[Landroid/os/Parcelable;

    :cond_24
    iget-object v0, v1, Lx2/N;->a:Ljava/util/LinkedHashMap;

    invoke-static {v0}, Ly4/y;->h(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_25
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, Lx2/M;

    iget-boolean v12, v12, Lx2/M;->b:Z

    if-nez v12, :cond_25

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_26
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/M;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-nez v11, :cond_27

    new-instance v11, Lx2/m;

    invoke-direct {v11, v8, v1}, Lx2/m;-><init>(Lx2/C;Lx2/M;)V

    invoke-interface {v2, v1, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_27
    check-cast v11, Lx2/m;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v11, v1, Lx2/M;->a:Lx2/m;

    const/4 v11, 0x1

    iput-boolean v11, v1, Lx2/M;->b:Z

    goto :goto_16

    :cond_28
    iget-object v0, v8, Lx2/C;->c:Lx2/z;

    if-eqz v0, :cond_52

    invoke-virtual {v13}, Ly4/j;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_52

    iget-boolean v0, v8, Lx2/C;->f:Z

    if-nez v0, :cond_50

    iget-object v1, v8, Lx2/C;->b:Landroid/app/Activity;

    if-eqz v1, :cond_50

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    if-nez v2, :cond_29

    goto/16 :goto_33

    :cond_29
    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v11

    const-string v12, "NavController"

    if-eqz v11, :cond_2a

    :try_start_0
    const-string v0, "android-support-nav:controller:deepLinkIds"

    invoke-virtual {v11, v0}, Landroid/os/BaseBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_17

    :catch_0
    move-exception v0

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "handleDeepLink() could not extract deepLink from "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2a
    const/4 v0, 0x0

    :goto_17
    if-eqz v11, :cond_2b

    const-string v14, "android-support-nav:controller:deepLinkArgs"

    invoke-virtual {v11, v14}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v14

    goto :goto_18

    :cond_2b
    const/4 v14, 0x0

    :goto_18
    new-instance v15, Landroid/os/Bundle;

    invoke-direct {v15}, Landroid/os/Bundle;-><init>()V

    move-object/from16 v24, v14

    if-eqz v11, :cond_2c

    const-string v14, "android-support-nav:controller:deepLinkExtras"

    invoke-virtual {v11, v14}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v11

    goto :goto_19

    :cond_2c
    const/4 v11, 0x0

    :goto_19
    if-eqz v11, :cond_2d

    invoke-virtual {v15, v11}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_2d
    if-eqz v0, :cond_2f

    array-length v11, v0

    if-nez v11, :cond_2e

    goto :goto_1a

    :cond_2e
    move-object/from16 v33, v3

    move/from16 v32, v6

    goto/16 :goto_22

    :cond_2f
    :goto_1a
    invoke-virtual {v8, v13}, Lx2/C;->i(Ly4/j;)Lx2/z;

    move-result-object v11

    new-instance v14, LB/d;

    invoke-direct {v14, v2}, LB/d;-><init>(Landroid/content/Intent;)V

    const/4 v10, 0x1

    invoke-virtual {v11, v14, v10, v11}, Lx2/z;->i(LB/d;ZLx2/z;)Lx2/u;

    move-result-object v11

    if-eqz v11, :cond_2e

    iget-object v10, v11, Lx2/u;->I:Lx2/w;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v14, Ly4/j;

    invoke-direct {v14}, Ly4/j;-><init>()V

    move/from16 v32, v6

    move-object v0, v10

    :goto_1b
    iget-object v6, v0, Lx2/w;->J:Lx2/z;

    move-object/from16 v33, v3

    if-eqz v6, :cond_31

    iget v3, v6, Lx2/z;->S:I

    iget v7, v0, Lx2/w;->N:I

    if-eq v3, v7, :cond_30

    goto :goto_1d

    :cond_30
    :goto_1c
    const/4 v3, 0x0

    goto :goto_1e

    :cond_31
    :goto_1d
    invoke-virtual {v14, v0}, Ly4/j;->addFirst(Ljava/lang/Object;)V

    goto :goto_1c

    :goto_1e
    invoke-static {v6, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    goto :goto_1f

    :cond_32
    if-nez v6, :cond_36

    :goto_1f
    invoke-static {v14}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v0, v6}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lx2/w;

    iget v6, v6, Lx2/w;->N:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_33
    const-string v0, "<this>"

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v6, 0x0

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_34

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    const/4 v14, 0x1

    add-int/lit8 v24, v6, 0x1

    aput v7, v0, v6

    move/from16 v6, v24

    goto :goto_21

    :cond_34
    iget-object v3, v11, Lx2/u;->J:Landroid/os/Bundle;

    invoke-virtual {v10, v3}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_35

    invoke-virtual {v15, v3}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_35
    const/4 v3, 0x0

    goto :goto_23

    :cond_36
    move-object/from16 v7, p9

    move-object v0, v6

    move-object/from16 v3, v33

    goto :goto_1b

    :goto_22
    move-object/from16 v3, v24

    :goto_23
    if-eqz v0, :cond_51

    array-length v6, v0

    if-nez v6, :cond_37

    goto/16 :goto_34

    :cond_37
    iget-object v6, v8, Lx2/C;->c:Lx2/z;

    array-length v7, v0

    const/4 v10, 0x0

    :goto_24
    if-ge v10, v7, :cond_3d

    aget v11, v0, v10

    if-nez v10, :cond_39

    iget-object v14, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v14, v14, Lx2/w;->N:I

    if-ne v14, v11, :cond_38

    iget-object v14, v8, Lx2/C;->c:Lx2/z;

    goto :goto_25

    :cond_38
    const/4 v14, 0x0

    :goto_25
    move/from16 v24, v7

    goto :goto_26

    :cond_39
    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move/from16 v24, v7

    const/4 v7, 0x0

    const/4 v14, 0x0

    invoke-virtual {v6, v11, v6, v7, v14}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v25

    move-object/from16 v14, v25

    :goto_26
    if-nez v14, :cond_3a

    sget v6, Lx2/w;->Q:I

    invoke-static {v5, v11}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v6

    goto :goto_28

    :cond_3a
    array-length v7, v0

    const/4 v11, 0x1

    sub-int/2addr v7, v11

    if-eq v10, v7, :cond_3c

    instance-of v7, v14, Lx2/z;

    if-eqz v7, :cond_3c

    check-cast v14, Lx2/z;

    :goto_27
    invoke-static {v14}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v6, v14, Lx2/z;->S:I

    const/4 v7, 0x0

    const/4 v11, 0x0

    invoke-virtual {v14, v6, v14, v11, v7}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v6

    instance-of v6, v6, Lx2/z;

    if-eqz v6, :cond_3b

    iget v6, v14, Lx2/z;->S:I

    invoke-virtual {v14, v6, v14, v11, v7}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v6

    move-object v14, v6

    check-cast v14, Lx2/z;

    goto :goto_27

    :cond_3b
    move-object v6, v14

    :cond_3c
    const/4 v7, 0x1

    add-int/2addr v10, v7

    move/from16 v7, v24

    goto :goto_24

    :cond_3d
    const/4 v6, 0x0

    :goto_28
    if-eqz v6, :cond_3e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Could not find destination "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in the navigation graph, ignoring the deep link from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_34

    :cond_3e
    const-string v6, "android-support-nav:controller:deepLinkIntent"

    invoke-virtual {v15, v6, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    array-length v6, v0

    new-array v7, v6, [Landroid/os/Bundle;

    const/4 v10, 0x0

    :goto_29
    if-ge v10, v6, :cond_40

    new-instance v11, Landroid/os/Bundle;

    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v11, v15}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    if-eqz v3, :cond_3f

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/os/Bundle;

    if-eqz v12, :cond_3f

    invoke-virtual {v11, v12}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_3f
    aput-object v11, v7, v10

    const/4 v11, 0x1

    add-int/2addr v10, v11

    goto :goto_29

    :cond_40
    invoke-virtual {v2}, Landroid/content/Intent;->getFlags()I

    move-result v3

    const/high16 v6, 0x10000000

    and-int/2addr v6, v3

    if-eqz v6, :cond_44

    const v10, 0x8000

    and-int/2addr v3, v10

    if-nez v3, :cond_44

    invoke-virtual {v2, v10}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    if-nez v3, :cond_41

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v3

    :cond_41
    if-eqz v3, :cond_42

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    :try_start_1
    invoke-static {v5, v3}, LO3/L2;->a(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3

    :goto_2a
    if-eqz v3, :cond_42

    invoke-virtual {v0, v4, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    invoke-static {v5, v3}, LO3/L2;->a(Landroid/content/Context;Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v3
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2a

    :catch_1
    move-exception v0

    const-string v1, "TaskStackBuilder"

    const-string v2, "Bad ComponentName while traversing activity parent metadata"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_42
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_43

    const/4 v2, 0x0

    new-array v3, v2, [Landroid/content/Intent;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/content/Intent;

    new-instance v3, Landroid/content/Intent;

    aget-object v4, v0, v2

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    const v4, 0x1000c000

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v3

    aput-object v3, v0, v2

    const/4 v3, 0x0

    invoke-virtual {v5, v0, v3}, Landroid/content/Context;->startActivities([Landroid/content/Intent;Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    invoke-virtual {v1, v2, v2}, Landroid/app/Activity;->overridePendingTransition(II)V

    goto/16 :goto_38

    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No intents added to TaskStackBuilder; cannot startActivities"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_44
    const-string v1, "Deep Linking failed: destination "

    if-eqz v6, :cond_49

    invoke-virtual {v13}, Ly4/j;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_45

    iget-object v2, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v2, v2, Lx2/w;->N:I

    const/4 v3, 0x1

    const/4 v6, 0x0

    invoke-virtual {v8, v2, v3, v6}, Lx2/C;->o(IZZ)Z

    goto :goto_2b

    :cond_45
    const/4 v3, 0x1

    :goto_2b
    const/4 v2, 0x0

    :goto_2c
    array-length v6, v0

    if-ge v2, v6, :cond_48

    aget v6, v0, v2

    add-int/lit8 v10, v2, 0x1

    aget-object v2, v7, v2

    const/4 v3, 0x0

    invoke-virtual {v8, v6, v3}, Lx2/C;->d(ILx2/w;)Lx2/w;

    move-result-object v11

    if-eqz v11, :cond_46

    new-instance v3, LG1/d;

    const/16 v12, 0x10

    invoke-direct {v3, v11, v12, v8}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v3}, Lx2/g;->e(LK4/c;)Lx2/F;

    move-result-object v3

    invoke-virtual {v8, v11, v2, v3}, Lx2/C;->l(Lx2/w;Landroid/os/Bundle;Lx2/F;)V

    move v2, v10

    const/4 v3, 0x1

    goto :goto_2c

    :cond_46
    sget v0, Lx2/w;->Q:I

    invoke-static {v5, v6}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ly4/j;->j()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    if-eqz v0, :cond_47

    iget-object v14, v0, Lx2/k;->J:Lx2/w;

    goto :goto_2d

    :cond_47
    const/4 v14, 0x0

    :goto_2d
    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_48
    const/4 v1, 0x1

    iput-boolean v1, v8, Lx2/C;->f:Z

    goto/16 :goto_38

    :cond_49
    iget-object v2, v8, Lx2/C;->c:Lx2/z;

    array-length v3, v0

    const/4 v4, 0x0

    :goto_2e
    if-ge v4, v3, :cond_4f

    aget v6, v0, v4

    aget-object v10, v7, v4

    if-nez v4, :cond_4a

    iget-object v11, v8, Lx2/C;->c:Lx2/z;

    goto :goto_2f

    :cond_4a
    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-virtual {v2, v6, v2, v12, v11}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v13

    move-object v11, v13

    :goto_2f
    if-eqz v11, :cond_4e

    array-length v6, v0

    const/4 v12, 0x1

    sub-int/2addr v6, v12

    if-eq v4, v6, :cond_4d

    instance-of v6, v11, Lx2/z;

    if-eqz v6, :cond_4c

    check-cast v11, Lx2/z;

    :goto_30
    invoke-static {v11}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v2, v11, Lx2/z;->S:I

    const/4 v6, 0x0

    const/4 v10, 0x0

    invoke-virtual {v11, v2, v11, v10, v6}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v2

    instance-of v2, v2, Lx2/z;

    if-eqz v2, :cond_4b

    iget v2, v11, Lx2/z;->S:I

    invoke-virtual {v11, v2, v11, v10, v6}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lx2/z;

    goto :goto_30

    :cond_4b
    move-object v2, v11

    :cond_4c
    :goto_31
    const/4 v6, 0x1

    goto :goto_32

    :cond_4d
    iget-object v6, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget v6, v6, Lx2/w;->N:I

    new-instance v12, Lx2/F;

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v24, v12

    move/from16 v27, v6

    const/4 v6, 0x1

    move/from16 v28, v6

    const/4 v6, 0x0

    move/from16 v29, v6

    move/from16 v30, v6

    move/from16 v31, v6

    invoke-direct/range {v24 .. v31}, Lx2/F;-><init>(ZZIZZII)V

    invoke-virtual {v8, v11, v10, v12}, Lx2/C;->l(Lx2/w;Landroid/os/Bundle;Lx2/F;)V

    goto :goto_31

    :goto_32
    add-int/2addr v4, v6

    goto :goto_2e

    :cond_4e
    sget v0, Lx2/w;->Q:I

    invoke-static {v5, v6}, Lx2/g;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/IllegalStateException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " cannot be found in graph "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_4f
    const/4 v1, 0x1

    iput-boolean v1, v8, Lx2/C;->f:Z

    goto/16 :goto_38

    :cond_50
    :goto_33
    move-object/from16 v33, v3

    move/from16 v32, v6

    :cond_51
    :goto_34
    iget-object v0, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {v8, v0, v1, v1}, Lx2/C;->l(Lx2/w;Landroid/os/Bundle;Lx2/F;)V

    goto/16 :goto_38

    :cond_52
    move-object/from16 v33, v3

    move/from16 v32, v6

    invoke-virtual/range {p0 .. p0}, Lx2/C;->b()Z

    goto/16 :goto_38

    :cond_53
    move-object/from16 v33, v3

    move/from16 v32, v6

    iget-object v0, v9, Lx2/z;->R:LO/W;

    invoke-virtual {v0}, LO/W;->f()I

    move-result v1

    const/4 v5, 0x0

    :goto_35
    if-ge v5, v1, :cond_56

    invoke-virtual {v0, v5}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/w;

    iget-object v3, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v3, v3, Lx2/z;->R:LO/W;

    invoke-virtual {v3, v5}, LO/W;->d(I)I

    move-result v3

    iget-object v4, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v4, v4, Lx2/z;->R:LO/W;

    iget-boolean v6, v4, LO/W;->I:Z

    if-eqz v6, :cond_54

    invoke-static {v4}, LO/t;->a(LO/W;)V

    :cond_54
    iget-object v6, v4, LO/W;->J:[I

    iget v7, v4, LO/W;->L:I

    invoke-static {v7, v3, v6}, LP/a;->a(II[I)I

    move-result v3

    if-ltz v3, :cond_55

    iget-object v4, v4, LO/W;->K:[Ljava/lang/Object;

    aget-object v6, v4, v3

    aput-object v2, v4, v3

    :cond_55
    const/4 v2, 0x1

    add-int/2addr v5, v2

    goto :goto_35

    :cond_56
    invoke-virtual {v13}, Ljava/util/AbstractList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_36
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    sget v2, Lx2/w;->Q:I

    iget-object v2, v1, Lx2/k;->J:Lx2/w;

    invoke-static {v2}, Lx2/g;->b(Lx2/w;)LR4/g;

    move-result-object v2

    invoke-static {v2}, LR4/i;->d(LR4/g;)Ljava/util/List;

    move-result-object v2

    new-instance v3, LS4/e;

    invoke-direct {v3, v2}, LS4/e;-><init>(Ljava/util/List;)V

    iget-object v2, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v3}, LS4/e;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_37
    move-object v4, v3

    check-cast v4, LF0/G;

    iget-object v4, v4, LF0/G;->J:Ljava/lang/Object;

    check-cast v4, Ljava/util/ListIterator;

    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_59

    invoke-interface {v4}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx2/w;

    iget-object v5, v8, Lx2/C;->c:Lx2/z;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_58

    invoke-static {v2, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_58

    :cond_57
    const/4 v6, 0x0

    goto :goto_37

    :cond_58
    instance-of v5, v2, Lx2/z;

    if-eqz v5, :cond_57

    check-cast v2, Lx2/z;

    iget v4, v4, Lx2/w;->N:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v2, v6, v5}, Lx2/z;->h(ILx2/z;ZLx2/w;)Lx2/w;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_37

    :cond_59
    const/4 v6, 0x0

    const-string v3, "<set-?>"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v2, v1, Lx2/k;->J:Lx2/w;

    goto :goto_36

    :cond_5a
    :goto_38
    const-string v0, "composable"

    iget-object v1, v8, Lx2/C;->v:Lx2/N;

    invoke-virtual {v1, v0}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v0

    instance-of v1, v0, Ly2/i;

    if-eqz v1, :cond_5b

    check-cast v0, Ly2/i;

    goto :goto_39

    :cond_5b
    const/4 v0, 0x0

    :goto_39
    if-nez v0, :cond_5d

    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_5c

    new-instance v13, Ly2/A;

    const/4 v12, 0x1

    move-object v1, v13

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p10

    invoke-direct/range {v1 .. v12}, Ly2/A;-><init>(Lx2/C;Lx2/z;LH0/q;LH0/d;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;II)V

    iput-object v13, v0, Lv0/p0;->d:LK4/e;

    :cond_5c
    return-void

    :cond_5d
    invoke-virtual {v0}, Lx2/M;->b()Lx2/m;

    move-result-object v1

    iget-object v1, v1, Lx2/m;->e:LX4/A;

    move-object/from16 v7, p9

    invoke-static {v1, v7}, Lv0/b;->j(LX4/A;Lv0/r;)Lv0/Y;

    move-result-object v10

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v1, v11, :cond_5e

    new-instance v1, Lv0/c0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lv0/c0;-><init>(F)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5e
    move-object v12, v1

    check-cast v12, Lv0/c0;

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v11, :cond_5f

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5f
    move-object v13, v1

    check-cast v13, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_60

    const/4 v14, 0x1

    goto :goto_3a

    :cond_60
    const/4 v14, 0x0

    :goto_3a
    invoke-virtual {v7, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_61

    if-ne v2, v11, :cond_62

    :cond_61
    new-instance v15, Ly2/s;

    const/4 v6, 0x0

    move-object v1, v15

    move-object v2, v0

    move-object v3, v10

    move-object v4, v12

    move-object v5, v13

    invoke-direct/range {v1 .. v6}, Ly2/s;-><init>(Ly2/i;Lv0/Y;Lv0/c0;Lv0/Y;LB4/d;)V

    invoke-virtual {v7, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v15

    :cond_62
    check-cast v2, LK4/e;

    const/4 v1, 0x0

    invoke-static {v14, v2, v7, v1}, LO3/x4;->a(ZLK4/e;Lv0/r;I)V

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move-object/from16 v2, v33

    invoke-virtual {v7, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_63

    if-ne v3, v11, :cond_64

    :cond_63
    new-instance v3, LG1/d;

    const/16 v1, 0x11

    invoke-direct {v3, v8, v1, v2}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_64
    check-cast v3, LK4/c;

    invoke-static {v2, v3, v7}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-static/range {p9 .. p9}, LE0/p;->e(Lv0/r;)LE0/i;

    move-result-object v14

    iget-object v1, v8, Lx2/C;->j:LX4/A;

    invoke-static {v1, v7}, Lv0/b;->j(LX4/A;Lv0/r;)Lv0/Y;

    move-result-object v1

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v11, :cond_65

    new-instance v2, Lr0/u;

    const/4 v15, 0x1

    invoke-direct {v2, v1, v15}, Lr0/u;-><init>(Lv0/Y;I)V

    invoke-static {v2}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v2

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_3b

    :cond_65
    const/4 v15, 0x1

    :goto_3b
    move-object v6, v2

    check-cast v6, Lv0/T0;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lx2/k;

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v11, :cond_66

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_66
    move-object v4, v1

    check-cast v4, Ljava/util/Map;

    const v1, 0x26f18efc

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    if-eqz v5, :cond_8a

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x380000

    and-int v2, v32, v2

    xor-int v2, v2, v16

    const/high16 v3, 0x100000

    if-le v2, v3, :cond_67

    move-object/from16 v2, p6

    invoke-virtual {v7, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v21

    if-nez v21, :cond_68

    goto :goto_3c

    :cond_67
    move-object/from16 v2, p6

    :goto_3c
    and-int v15, v32, v16

    if-ne v15, v3, :cond_69

    :cond_68
    const/4 v3, 0x1

    goto :goto_3d

    :cond_69
    const/4 v3, 0x0

    :goto_3d
    or-int/2addr v1, v3

    const v3, 0xe000

    and-int v3, v32, v3

    const/16 v15, 0x4000

    if-ne v3, v15, :cond_6a

    const/4 v3, 0x1

    goto :goto_3e

    :cond_6a
    const/4 v3, 0x0

    :goto_3e
    or-int/2addr v1, v3

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_6c

    if-ne v3, v11, :cond_6b

    goto :goto_3f

    :cond_6b
    move-object/from16 v34, v4

    move-object v9, v5

    move-object/from16 v19, v14

    move/from16 v8, v32

    move-object v14, v6

    goto :goto_40

    :cond_6c
    :goto_3f
    new-instance v15, Ly2/B;

    const/16 v16, 0x0

    move-object v1, v15

    move-object v2, v0

    move-object/from16 v3, p6

    move-object/from16 v34, v4

    move-object/from16 v4, p4

    move-object v9, v5

    move-object v5, v13

    move-object/from16 v19, v14

    move/from16 v8, v32

    move-object v14, v6

    move/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Ly2/B;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v3, v15

    :goto_40
    move-object v15, v3

    check-cast v15, LK4/c;

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x1c00000

    and-int/2addr v2, v8

    xor-int v2, v2, v17

    const/high16 v3, 0x800000

    move-object/from16 v6, p7

    if-le v2, v3, :cond_6d

    invoke-virtual {v7, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    :cond_6d
    and-int v2, v8, v17

    if-ne v2, v3, :cond_6f

    :cond_6e
    const/4 v2, 0x1

    goto :goto_41

    :cond_6f
    const/4 v2, 0x0

    :goto_41
    or-int/2addr v1, v2

    const/high16 v2, 0x70000

    and-int/2addr v2, v8

    const/high16 v3, 0x20000

    if-ne v2, v3, :cond_70

    const/4 v2, 0x1

    goto :goto_42

    :cond_70
    const/4 v2, 0x0

    :goto_42
    or-int/2addr v1, v2

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_72

    if-ne v2, v11, :cond_71

    goto :goto_43

    :cond_71
    move-object/from16 v17, v15

    goto :goto_44

    :cond_72
    :goto_43
    new-instance v5, Ly2/B;

    const/16 v16, 0x1

    move-object v1, v5

    move-object v2, v0

    move-object/from16 v3, p7

    move-object/from16 v4, p5

    move-object/from16 v17, v15

    move-object v15, v5

    move-object v5, v13

    move/from16 v6, v16

    invoke-direct/range {v1 .. v6}, Ly2/B;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v15

    :goto_44
    move-object v1, v2

    check-cast v1, LK4/c;

    const/high16 v2, 0xe000000

    and-int/2addr v2, v8

    const/high16 v3, 0x4000000

    if-ne v2, v3, :cond_73

    const/16 v22, 0x1

    goto :goto_45

    :cond_73
    const/16 v22, 0x0

    :goto_45
    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v22, :cond_75

    if-ne v2, v11, :cond_74

    goto :goto_46

    :cond_74
    move-object/from16 v6, p8

    goto :goto_47

    :cond_75
    :goto_46
    new-instance v2, LQ/J;

    const/16 v3, 0x8

    move-object/from16 v6, p8

    invoke-direct {v2, v3, v6}, LQ/J;-><init>(ILK4/c;)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_47
    check-cast v2, LK4/c;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_76

    if-ne v5, v11, :cond_77

    :cond_76
    new-instance v5, LG1/d;

    const/16 v4, 0x12

    invoke-direct {v5, v14, v4, v0}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_77
    check-cast v5, LK4/c;

    invoke-static {v3, v5, v7}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v11, :cond_78

    new-instance v3, LR/f0;

    invoke-direct {v3, v9}, LR/f0;-><init>(Lx2/k;)V

    invoke-virtual {v7, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_78
    check-cast v3, LR/f0;

    const-string v4, "entry"

    sget-object v5, LR/C0;->a:LN2/p;

    invoke-virtual {v7, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v5, :cond_7a

    if-ne v15, v11, :cond_79

    goto :goto_48

    :cond_79
    move/from16 v32, v8

    move-object/from16 v16, v14

    goto :goto_4a

    :cond_7a
    :goto_48
    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v5

    if-eqz v5, :cond_7b

    invoke-virtual {v5}, LF0/h;->e()LK4/c;

    move-result-object v15

    goto :goto_49

    :cond_7b
    const/4 v15, 0x0

    :goto_49
    invoke-static {v5}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v6

    move/from16 v32, v8

    :try_start_2
    new-instance v8, LR/x0;

    move-object/from16 v16, v14

    const/4 v14, 0x0

    invoke-direct {v8, v3, v14, v4}, LR/x0;-><init>(LG0/a;LR/x0;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-static {v5, v6, v15}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    invoke-virtual {v7, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v15, v8

    :goto_4a
    move-object v4, v15

    check-cast v4, LR/x0;

    if-eqz v3, :cond_7e

    const v5, -0x50eb2897

    invoke-virtual {v7, v5}, Lv0/r;->Z(I)V

    iget-object v5, v3, LR/f0;->K:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    iget-object v6, v3, LR/f0;->J:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v7, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v8, :cond_7c

    if-ne v14, v11, :cond_7d

    :cond_7c
    new-instance v14, LR/A0;

    const/4 v8, 0x0

    invoke-direct {v14, v3, v8}, LR/A0;-><init>(LR/f0;LB4/d;)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7d
    check-cast v14, LK4/e;

    invoke-static {v5, v6, v14, v7}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    const/4 v5, 0x0

    invoke-virtual {v7, v5}, Lv0/r;->p(Z)V

    goto :goto_4b

    :cond_7e
    const/4 v5, 0x0

    const v6, -0x50e41da0

    invoke-virtual {v7, v6}, Lv0/r;->Z(I)V

    iget-object v6, v3, LR/f0;->J:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v6, v7, v5}, LR/x0;->a(Ljava/lang/Object;Lv0/r;I)V

    invoke-virtual {v7, v5}, Lv0/r;->p(Z)V

    :goto_4b
    invoke-virtual {v7, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_7f

    if-ne v8, v11, :cond_80

    :cond_7f
    new-instance v8, LR/z0;

    invoke-direct {v8, v4, v5}, LR/z0;-><init>(LR/x0;I)V

    invoke-virtual {v7, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_80
    check-cast v8, LK4/c;

    invoke-static {v4, v8, v7}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-static {v13}, LP3/r5;->c(Lv0/Y;)Z

    move-result v5

    if-eqz v5, :cond_83

    const v5, -0x489d2ea8

    invoke-virtual {v7, v5}, Lv0/r;->Z(I)V

    invoke-virtual {v12}, Lv0/c0;->h()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v7, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v7, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_81

    if-ne v8, v11, :cond_82

    :cond_81
    new-instance v8, Ly2/t;

    const/4 v6, 0x0

    invoke-direct {v8, v3, v10, v12, v6}, Ly2/t;-><init>(LR/f0;Lv0/Y;Lv0/c0;LB4/d;)V

    invoke-virtual {v7, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_82
    check-cast v8, LK4/e;

    invoke-static {v8, v5, v7}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Lv0/r;->p(Z)V

    move-object/from16 v6, v34

    const/4 v3, 0x0

    const/4 v5, 0x0

    goto :goto_4e

    :cond_83
    const v5, -0x48994a6b

    invoke-virtual {v7, v5}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v7, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v7, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_85

    if-ne v6, v11, :cond_84

    goto :goto_4c

    :cond_84
    const/4 v5, 0x0

    goto :goto_4d

    :cond_85
    :goto_4c
    new-instance v6, Ly2/v;

    const/4 v5, 0x0

    invoke-direct {v6, v3, v9, v4, v5}, Ly2/v;-><init>(LR/f0;Lx2/k;LR/x0;LB4/d;)V

    invoke-virtual {v7, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_4d
    check-cast v6, LK4/e;

    invoke-static {v6, v9, v7}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Lv0/r;->p(Z)V

    move-object/from16 v6, v34

    :goto_4e
    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v8, v9

    move-object/from16 v9, v17

    invoke-virtual {v7, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v8, v10

    invoke-virtual {v7, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v8, v10

    invoke-virtual {v7, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v8, v10

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v8, :cond_86

    if-ne v10, v11, :cond_87

    :cond_86
    new-instance v10, Ly2/w;

    move-object/from16 v24, v10

    move-object/from16 v25, v6

    move-object/from16 v26, v0

    move-object/from16 v27, v9

    move-object/from16 v28, v1

    move-object/from16 v29, v2

    move-object/from16 v30, v16

    move-object/from16 v31, v13

    invoke-direct/range {v24 .. v31}, Ly2/w;-><init>(Ljava/util/Map;Ly2/i;LK4/c;LK4/c;LK4/c;Lv0/T0;Lv0/Y;)V

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_87
    move-object v15, v10

    check-cast v15, LK4/c;

    sget-object v17, Ly2/x;->I:Ly2/x;

    new-instance v1, Ly2/y;

    move-object/from16 v8, v16

    move-object/from16 v2, v19

    invoke-direct {v1, v2, v13, v8}, Ly2/y;-><init>(LE0/i;Lv0/Y;Lv0/T0;)V

    const v2, 0x30ebd9dc

    invoke-static {v2, v1, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v18

    shr-int/lit8 v1, v32, 0x3

    and-int/lit8 v1, v1, 0x70

    const v2, 0x36000

    or-int/2addr v1, v2

    move/from16 v2, v32

    and-int/lit16 v2, v2, 0x1c00

    or-int v20, v1, v2

    move-object v13, v4

    move v9, v3

    move-object/from16 v35, v8

    move-object v8, v5

    move-object/from16 v5, v35

    move-object/from16 v14, p2

    move-object/from16 v16, p3

    move-object/from16 v19, p9

    invoke-static/range {v13 .. v20}, Landroidx/compose/animation/a;->a(LR/x0;LH0/q;LK4/c;LH0/d;LK4/c;LD0/g;Lv0/r;I)V

    iget-object v1, v4, LR/x0;->a:LG0/a;

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v10

    iget-object v1, v4, LR/x0;->d:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v12

    invoke-virtual {v7, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    move-object/from16 v13, p0

    invoke-virtual {v7, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_89

    if-ne v2, v11, :cond_88

    goto :goto_4f

    :cond_88
    move-object v15, v7

    goto :goto_50

    :cond_89
    :goto_4f
    new-instance v11, Ly2/z;

    const/4 v14, 0x0

    move-object v1, v11

    move-object v2, v4

    move-object/from16 v3, p0

    move-object v4, v6

    move-object v6, v0

    move-object v15, v7

    move-object v7, v14

    invoke-direct/range {v1 .. v7}, Ly2/z;-><init>(LR/x0;Lx2/C;Ljava/util/Map;Lv0/T0;Ly2/i;LB4/d;)V

    invoke-virtual {v15, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v11

    :goto_50
    check-cast v2, LK4/e;

    invoke-static {v10, v12, v2, v15}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    move-object v1, v15

    goto :goto_51

    :catchall_0
    move-exception v0

    invoke-static {v5, v6, v15}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_8a
    move-object v1, v7

    move-object v13, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_51
    invoke-virtual {v1, v9}, Lv0/r;->p(Z)V

    const-string v0, "dialog"

    iget-object v2, v13, Lx2/C;->v:Lx2/N;

    invoke-virtual {v2, v0}, Lx2/N;->b(Ljava/lang/String;)Lx2/M;

    move-result-object v0

    instance-of v2, v0, Ly2/p;

    if-eqz v2, :cond_8b

    move-object v14, v0

    check-cast v14, Ly2/p;

    goto :goto_52

    :cond_8b
    move-object v14, v8

    :goto_52
    if-nez v14, :cond_8d

    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_8c

    new-instance v14, Ly2/A;

    const/4 v12, 0x2

    move-object v1, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p10

    invoke-direct/range {v1 .. v12}, Ly2/A;-><init>(Lx2/C;Lx2/z;LH0/q;LH0/d;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;II)V

    iput-object v14, v0, Lv0/p0;->d:LK4/e;

    :cond_8c
    return-void

    :cond_8d
    invoke-static {v14, v1, v9}, LP3/l5;->a(Ly2/p;Lv0/r;I)V

    :goto_53
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_8e

    new-instance v14, Ly2/A;

    const/4 v12, 0x0

    move-object v1, v14

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p10

    invoke-direct/range {v1 .. v12}, Ly2/A;-><init>(Lx2/C;Lx2/z;LH0/q;LH0/d;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;II)V

    iput-object v14, v0, Lv0/p0;->d:LK4/e;

    :cond_8e
    return-void

    :cond_8f
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "ViewModelStore should be set before setGraph call"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_90
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "NavHost requires a ViewModelStoreOwner to be provided via LocalViewModelStoreOwner"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final c(Lv0/Y;)Z
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
