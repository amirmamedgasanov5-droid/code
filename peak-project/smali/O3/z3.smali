.class public abstract LO3/z3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LR/x0;LH0/q;LR/z;LK4/c;LD0/g;Lv0/r;I)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v0, p5

    move/from16 v6, p6

    const/4 v7, 0x1

    const v8, -0x6fe6665e

    invoke-virtual {v0, v8}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v8, v6, 0x6

    if-nez v8, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const/4 v8, 0x4

    goto :goto_0

    :cond_0
    const/4 v8, 0x2

    :goto_0
    or-int/2addr v8, v6

    goto :goto_1

    :cond_1
    move v8, v6

    :goto_1
    and-int/lit8 v10, v6, 0x30

    if-nez v10, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/16 v10, 0x20

    goto :goto_2

    :cond_2
    const/16 v10, 0x10

    :goto_2
    or-int/2addr v8, v10

    :cond_3
    and-int/lit16 v10, v6, 0x180

    if-nez v10, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x100

    goto :goto_3

    :cond_4
    const/16 v10, 0x80

    :goto_3
    or-int/2addr v8, v10

    :cond_5
    or-int/lit16 v8, v8, 0xc00

    and-int/lit16 v10, v6, 0x6000

    if-nez v10, :cond_7

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const/16 v10, 0x4000

    goto :goto_4

    :cond_6
    const/16 v10, 0x2000

    :goto_4
    or-int/2addr v8, v10

    :cond_7
    and-int/lit16 v10, v8, 0x2493

    const/16 v11, 0x2492

    const/4 v12, 0x0

    if-eq v10, v11, :cond_8

    move v10, v7

    goto :goto_5

    :cond_8
    move v10, v12

    :goto_5
    and-int/lit8 v11, v8, 0x1

    invoke-virtual {v0, v11, v10}, Lv0/r;->R(IZ)Z

    move-result v10

    if-eqz v10, :cond_21

    sget-object v10, Lv0/n;->a:Lv0/U;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v10, :cond_9

    sget-object v11, LQ/c;->O:LQ/c;

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v11, LK4/c;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    iget-object v14, v1, LR/x0;->a:LG0/a;

    if-ne v13, v10, :cond_a

    new-instance v13, LF0/v;

    invoke-direct {v13}, LF0/v;-><init>()V

    invoke-virtual {v14}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v13, v15}, LF0/v;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v13, LF0/v;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v10, :cond_b

    sget-object v15, LO/T;->a:[J

    new-instance v15, LO/L;

    invoke-direct {v15}, LO/L;-><init>()V

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v15, LO/L;

    invoke-virtual {v14}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v14

    iget-object v4, v1, LR/x0;->d:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v14, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_16

    const v9, 0x1324f7c8

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    invoke-virtual {v13}, LF0/v;->size()I

    move-result v9

    if-ne v9, v7, :cond_d

    invoke-virtual {v13, v12}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v9, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c

    goto :goto_6

    :cond_c
    const v8, 0x1329ebe0

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v12}, Lv0/r;->p(Z)V

    move v6, v12

    goto/16 :goto_b

    :cond_d
    :goto_6
    const v9, 0x1327049a

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    and-int/lit8 v8, v8, 0xe

    const/4 v9, 0x4

    if-ne v8, v9, :cond_e

    move v8, v7

    goto :goto_7

    :cond_e
    move v8, v12

    :goto_7
    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_f

    if-ne v9, v10, :cond_10

    :cond_f
    new-instance v9, LG1/e;

    const/16 v8, 0x9

    invoke-direct {v9, v8, v1}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v9, LK4/c;

    const-string v8, "predicate"

    invoke-static {v9, v8}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13}, LP3/v5;->c(Ljava/util/List;)I

    move-result v8

    if-ltz v8, :cond_13

    move v10, v12

    move v14, v10

    :goto_8
    invoke-virtual {v13, v10}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v12

    invoke-interface {v9, v12}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-ne v6, v7, :cond_11

    goto :goto_9

    :cond_11
    if-eq v14, v10, :cond_12

    invoke-virtual {v13, v14, v12}, LF0/v;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_12
    add-int/2addr v14, v7

    :goto_9
    if-eq v10, v8, :cond_14

    add-int/2addr v10, v7

    move/from16 v6, p6

    goto :goto_8

    :cond_13
    const/4 v14, 0x0

    :cond_14
    invoke-virtual {v13}, LF0/v;->size()I

    move-result v6

    if-ge v14, v6, :cond_15

    invoke-static {v13}, LP3/v5;->c(Ljava/util/List;)I

    move-result v6

    if-gt v14, v6, :cond_15

    :goto_a
    invoke-virtual {v13, v6}, LF0/v;->remove(I)Ljava/lang/Object;

    if-eq v6, v14, :cond_15

    const/4 v8, -0x1

    add-int/2addr v6, v8

    goto :goto_a

    :cond_15
    invoke-virtual {v15}, LO/L;->a()V

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    :goto_b
    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_16
    move v6, v12

    const v8, 0x132a0320

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    :goto_c
    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v15, v6}, LO/L;->b(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1b

    const v6, 0x132af01b

    invoke-virtual {v0, v6}, Lv0/r;->Z(I)V

    invoke-virtual {v13}, LF0/v;->listIterator()Ljava/util/ListIterator;

    move-result-object v6

    const/4 v8, 0x0

    :goto_d
    move-object v9, v6

    check-cast v9, LF0/B;

    invoke-virtual {v9}, LF0/B;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_18

    invoke-virtual {v9}, LF0/B;->next()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v11, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v11, v10}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_17

    const/4 v6, -0x1

    goto :goto_e

    :cond_17
    add-int/2addr v8, v7

    goto :goto_d

    :cond_18
    const/4 v6, -0x1

    const/4 v8, -0x1

    :goto_e
    if-ne v8, v6, :cond_19

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v13, v4}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_19
    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v13, v8, v4}, LF0/v;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_f
    invoke-virtual {v15}, LO/L;->a()V

    invoke-virtual {v13}, LF0/v;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_10
    if-ge v6, v4, :cond_1a

    invoke-virtual {v13, v6}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v8

    new-instance v9, LQ/D;

    invoke-direct {v9, v1, v3, v8, v5}, LQ/D;-><init>(LR/x0;LR/z;Ljava/lang/Object;LD0/g;)V

    const v10, -0x37b2e7f5

    invoke-static {v10, v9, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v9

    invoke-virtual {v15, v8, v9}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/2addr v6, v7

    goto :goto_10

    :cond_1a
    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_1b
    const/4 v6, 0x0

    const v4, 0x133645e0

    invoke-virtual {v0, v4}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v6}, Lv0/r;->p(Z)V

    :goto_11
    sget-object v4, LH0/c;->I:LH0/h;

    invoke-static {v4, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v8, v0, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_1c

    invoke-virtual {v0, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_12

    :cond_1c
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_12
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_1d

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1e

    :cond_1d
    invoke-static {v6, v0, v6, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v4, -0x4e3e53b8

    invoke-virtual {v0, v4}, Lv0/r;->Z(I)V

    invoke-virtual {v13}, LF0/v;->size()I

    move-result v4

    const/4 v6, 0x0

    :goto_13
    if-ge v6, v4, :cond_20

    invoke-virtual {v13, v6}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v11, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    const/4 v10, 0x0

    const v12, 0x45d4d0b9

    const/4 v14, 0x0

    invoke-virtual {v0, v9, v12, v10, v14}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v15, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LK4/e;

    if-nez v8, :cond_1f

    const v8, 0x74c5d4d0

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    :goto_14
    invoke-virtual {v0, v14}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_1f
    const v9, 0x45d4d551

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v8, v0, v9}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :goto_15
    invoke-virtual {v0, v14}, Lv0/r;->p(Z)V

    add-int/2addr v6, v7

    goto :goto_13

    :cond_20
    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v7}, Lv0/r;->p(Z)V

    move-object v4, v11

    goto :goto_16

    :cond_21
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object/from16 v4, p3

    :goto_16
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_22

    new-instance v8, LG1/r;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LG1/r;-><init>(LR/x0;LH0/q;LR/z;LK4/c;LD0/g;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_22
    return-void
.end method

.method public static final b(Ljava/lang/Object;LH0/q;LR/z;Ljava/lang/String;LD0/g;Lv0/r;I)V
    .locals 15

    move-object v1, p0

    move-object/from16 v4, p3

    move-object/from16 v0, p5

    move/from16 v12, p6

    const v2, -0x1e970fed

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v12, 0x6

    if-nez v2, :cond_2

    and-int/lit8 v2, v12, 0x8

    if-nez v2, :cond_0

    invoke-virtual {v0, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    :goto_1
    or-int/2addr v2, v12

    goto :goto_2

    :cond_2
    move v2, v12

    :goto_2
    or-int/lit8 v2, v2, 0x30

    and-int/lit16 v3, v12, 0x180

    if-nez v3, :cond_4

    move-object/from16 v3, p2

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x100

    goto :goto_3

    :cond_3
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v2, v5

    goto :goto_4

    :cond_4
    move-object/from16 v3, p2

    :goto_4
    and-int/lit16 v5, v12, 0xc00

    if-nez v5, :cond_6

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/16 v5, 0x800

    goto :goto_5

    :cond_5
    const/16 v5, 0x400

    :goto_5
    or-int/2addr v2, v5

    :cond_6
    and-int/lit16 v5, v12, 0x6000

    move-object/from16 v13, p4

    if-nez v5, :cond_8

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const/16 v5, 0x4000

    goto :goto_6

    :cond_7
    const/16 v5, 0x2000

    :goto_6
    or-int/2addr v2, v5

    :cond_8
    and-int/lit16 v5, v2, 0x2493

    const/16 v6, 0x2492

    if-eq v5, v6, :cond_9

    const/4 v5, 0x1

    goto :goto_7

    :cond_9
    const/4 v5, 0x0

    :goto_7
    and-int/lit8 v6, v2, 0x1

    invoke-virtual {v0, v6, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_a

    sget-object v14, LH0/n;->a:LH0/n;

    and-int/lit8 v5, v2, 0xe

    shr-int/lit8 v6, v2, 0x6

    and-int/lit8 v6, v6, 0x70

    or-int/2addr v5, v6

    invoke-static {p0, v4, v0, v5}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v5

    const v6, 0xe3f0

    and-int v11, v2, v6

    const/4 v8, 0x0

    move-object v6, v14

    move-object/from16 v7, p2

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    invoke-static/range {v5 .. v11}, LO3/z3;->a(LR/x0;LH0/q;LR/z;LK4/c;LD0/g;Lv0/r;I)V

    move-object v2, v14

    goto :goto_8

    :cond_a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object/from16 v2, p1

    :goto_8
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_b

    new-instance v9, LG1/r;

    const/4 v7, 0x1

    move-object v0, v9

    move-object v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v7}, LG1/r;-><init>(Ljava/lang/Object;LH0/q;Ljava/lang/Object;Ljava/lang/Object;Lx4/c;II)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method
