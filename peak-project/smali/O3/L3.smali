.class public abstract LO3/L3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LT0/a;Ljava/lang/String;LH0/q;LH0/d;Le1/S;FLO0/n;Lv0/r;I)V
    .locals 16

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p7

    move/from16 v8, p8

    const v1, 0x441d0e20

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v8, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v8

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v4, v8

    :goto_1
    and-int/lit8 v5, v8, 0x30

    const/16 v6, 0x20

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v6

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v8, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_5
    and-int/lit16 v5, v8, 0xc00

    if-nez v5, :cond_7

    move-object/from16 v5, p3

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_4

    :cond_6
    const/16 v7, 0x400

    :goto_4
    or-int/2addr v4, v7

    goto :goto_5

    :cond_7
    move-object/from16 v5, p3

    :goto_5
    and-int/lit16 v7, v8, 0x6000

    if-nez v7, :cond_9

    move-object/from16 v7, p4

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    const/16 v9, 0x4000

    goto :goto_6

    :cond_8
    const/16 v9, 0x2000

    :goto_6
    or-int/2addr v4, v9

    goto :goto_7

    :cond_9
    move-object/from16 v7, p4

    :goto_7
    const/high16 v9, 0x30000

    and-int/2addr v9, v8

    move/from16 v15, p5

    if-nez v9, :cond_b

    invoke-virtual {v0, v15}, Lv0/r;->c(F)Z

    move-result v9

    if-eqz v9, :cond_a

    const/high16 v9, 0x20000

    goto :goto_8

    :cond_a
    const/high16 v9, 0x10000

    :goto_8
    or-int/2addr v4, v9

    :cond_b
    const/high16 v9, 0x180000

    and-int/2addr v9, v8

    move-object/from16 v14, p6

    if-nez v9, :cond_d

    invoke-virtual {v0, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c

    const/high16 v9, 0x100000

    goto :goto_9

    :cond_c
    const/high16 v9, 0x80000

    :goto_9
    or-int/2addr v4, v9

    :cond_d
    const v9, 0x92493

    and-int/2addr v9, v4

    const/4 v13, 0x1

    const v10, 0x92492

    const/4 v11, 0x0

    if-eq v9, v10, :cond_e

    move v9, v13

    goto :goto_a

    :cond_e
    move v9, v11

    :goto_a
    and-int/lit8 v10, v4, 0x1

    invoke-virtual {v0, v10, v9}, Lv0/r;->R(IZ)Z

    move-result v9

    if-eqz v9, :cond_17

    sget-object v12, Lv0/n;->a:Lv0/U;

    sget-object v9, LH0/n;->a:LH0/n;

    if-eqz v2, :cond_12

    const v10, 0x71340604

    invoke-virtual {v0, v10}, Lv0/r;->Z(I)V

    and-int/lit8 v4, v4, 0x70

    if-ne v4, v6, :cond_f

    move v4, v13

    goto :goto_b

    :cond_f
    move v4, v11

    :goto_b
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_10

    if-ne v6, v12, :cond_11

    :cond_10
    new-instance v6, LT/Y;

    const/4 v4, 0x0

    invoke-direct {v6, v4, v2}, LT/Y;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v6, LK4/c;

    invoke-static {v9, v6}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v9

    invoke-virtual {v0, v11}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_12
    const v4, 0x71367242

    invoke-virtual {v0, v4}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v11}, Lv0/r;->p(Z)V

    :goto_c
    invoke-interface {v3, v9}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v4

    invoke-static {v4}, LO3/N2;->b(LH0/q;)LH0/q;

    move-result-object v9

    const/4 v4, 0x2

    move-object/from16 v10, p0

    move-object/from16 v11, p3

    move-object v6, v12

    move-object/from16 v12, p4

    move/from16 v13, p5

    move-object/from16 v14, p6

    move v15, v4

    invoke-static/range {v9 .. v15}, Landroidx/compose/ui/draw/a;->d(LH0/q;LT0/b;LH0/d;Le1/S;FLO0/n;I)LH0/q;

    move-result-object v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v6, :cond_13

    sget-object v9, LT/a0;->a:LT/a0;

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v9, Le1/L;

    iget-wide v10, v0, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_14

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_14
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_d
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-nez v9, :cond_16

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_15

    goto :goto_f

    :cond_15
    :goto_e
    const/4 v4, 0x1

    goto :goto_10

    :cond_16
    :goto_f
    invoke-static {v6, v0, v6, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_e

    :goto_10
    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_17
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_11
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_18

    new-instance v10, LT/Z;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LT/Z;-><init>(LT0/a;Ljava/lang/String;LH0/q;LH0/d;Le1/S;FLO0/n;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_18
    return-void
.end method

.method public static final b(LO0/g;Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 13

    move-object v1, p0

    move-object/from16 v7, p3

    sget-object v6, Le1/i;->a:Le1/S;

    sget-object v8, LH0/c;->M:LH0/h;

    invoke-virtual {v7, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_0

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v2, v0, :cond_1

    :cond_0
    iget-object v0, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iget-object v2, v1, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-long v3, v0

    const/16 v0, 0x20

    shl-long/2addr v3, v0

    int-to-long v9, v2

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    or-long v4, v3, v9

    new-instance v9, LT0/a;

    const-wide/16 v2, 0x0

    move-object v0, v9

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, LT0/a;-><init>(LO0/g;JJ)V

    const/4 v0, 0x1

    iput v0, v9, LT0/a;->h:I

    invoke-virtual {v7, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v9

    :cond_1
    move-object v0, v2

    check-cast v0, LT0/a;

    const v1, 0x3ffff0

    and-int v9, p4, v1

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    move-object v1, p1

    move-object v2, p2

    move-object v3, v8

    move-object v4, v6

    move-object v6, v10

    move-object/from16 v7, p3

    move v8, v9

    invoke-static/range {v0 .. v8}, LO3/L3;->a(LT0/a;Ljava/lang/String;LH0/q;LH0/d;Le1/S;FLO0/n;Lv0/r;I)V

    return-void
.end method
