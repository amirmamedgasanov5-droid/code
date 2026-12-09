.class public abstract LP3/q0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(ZLC1/j;Lq0/Z;Lv0/r;I)V
    .locals 16

    move/from16 v10, p0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move/from16 v13, p4

    const v0, -0x50245748

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v12, v10}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v13

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    and-int/lit8 v2, v13, 0x30

    const/16 v3, 0x20

    if-nez v2, :cond_3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    invoke-virtual {v12, v2}, Lv0/r;->d(I)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v13, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v0, 0x93

    const/4 v4, 0x1

    const/16 v5, 0x92

    const/4 v6, 0x0

    if-eq v2, v5, :cond_6

    move v2, v4

    goto :goto_4

    :cond_6
    move v2, v6

    :goto_4
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {v12, v5, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_14

    and-int/lit8 v2, v0, 0xe

    if-ne v2, v1, :cond_7

    move v5, v4

    goto :goto_5

    :cond_7
    move v5, v6

    :goto_5
    invoke-virtual {v12, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-nez v5, :cond_8

    if-ne v7, v8, :cond_9

    :cond_8
    new-instance v7, Lq0/U;

    invoke-direct {v7, v11, v10}, Lq0/U;-><init>(Lq0/Z;Z)V

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v7, Lf0/d0;

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-ne v2, v1, :cond_a

    move v1, v4

    goto :goto_6

    :cond_a
    move v1, v6

    :goto_6
    or-int/2addr v1, v5

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_b

    if-ne v2, v8, :cond_c

    :cond_b
    new-instance v2, Lq0/a0;

    invoke-direct {v2, v11, v10}, Lq0/a0;-><init>(Lq0/Z;Z)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v1, v2

    check-cast v1, Lq0/j;

    invoke-virtual/range {p2 .. p2}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-wide v14, v2, Lw1/u;->b:J

    invoke-static {v14, v15}, Lr1/M;->g(J)Z

    move-result v5

    invoke-virtual/range {p2 .. p2}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    if-eqz v10, :cond_d

    iget-wide v14, v2, Lw1/u;->b:J

    shr-long v2, v14, v3

    :goto_7
    long-to-int v2, v2

    goto :goto_8

    :cond_d
    iget-wide v2, v2, Lw1/u;->b:J

    const-wide v14, 0xffffffffL

    and-long/2addr v2, v14

    goto :goto_7

    :goto_8
    iget-object v3, v11, Lq0/Z;->d:Lf0/T;

    if-eqz v3, :cond_11

    invoke-virtual {v3}, Lf0/T;->d()Lf0/v0;

    move-result-object v3

    if-eqz v3, :cond_11

    iget-object v3, v3, Lf0/v0;->a:Lr1/J;

    if-ltz v2, :cond_f

    iget-object v14, v3, Lr1/J;->a:Lr1/I;

    iget-object v14, v14, Lr1/I;->a:Lr1/g;

    iget-object v14, v14, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v14

    if-nez v14, :cond_e

    goto :goto_9

    :cond_e
    iget-object v3, v3, Lr1/J;->b:Lr1/o;

    invoke-virtual {v3, v2}, Lr1/o;->d(I)I

    move-result v14

    iget v15, v3, Lr1/o;->b:I

    sub-int/2addr v15, v4

    iget v9, v3, Lr1/o;->f:I

    sub-int/2addr v9, v4

    invoke-static {v15, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v14, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v3, v4, v6}, Lr1/o;->c(IZ)I

    move-result v6

    if-le v2, v6, :cond_10

    :cond_f
    :goto_9
    const/4 v9, 0x0

    goto :goto_a

    :cond_10
    invoke-virtual {v3, v4}, Lr1/o;->n(I)V

    iget-object v2, v3, Lr1/o;->h:Ljava/util/ArrayList;

    invoke-static {v4, v2}, Lr1/D;->g(ILjava/util/List;)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lr1/q;

    iget-object v3, v2, Lr1/q;->a:Lr1/a;

    iget v2, v2, Lr1/q;->d:I

    sub-int/2addr v4, v2

    iget-object v2, v3, Lr1/a;->d:Ls1/j;

    invoke-virtual {v2, v4}, Ls1/j;->e(I)F

    move-result v3

    invoke-virtual {v2, v4}, Ls1/j;->g(I)F

    move-result v2

    sub-float v9, v3, v2

    :goto_a
    move v6, v9

    goto :goto_b

    :cond_11
    const/4 v6, 0x0

    :goto_b
    sget-object v2, LH0/n;->a:LH0/n;

    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_12

    if-ne v4, v8, :cond_13

    :cond_12
    new-instance v4, LT/q;

    const/4 v3, 0x6

    invoke-direct {v4, v3, v7}, LT/q;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v4, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v7, v4}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v7

    shl-int/lit8 v0, v0, 0x3

    and-int/lit16 v9, v0, 0x3f0

    const-wide/16 v14, 0x0

    move-object v0, v1

    move/from16 v1, p0

    move-object/from16 v2, p1

    move v3, v5

    move-wide v4, v14

    move-object/from16 v8, p3

    invoke-static/range {v0 .. v9}, LP3/j0;->b(Lq0/j;ZLC1/j;ZJFLH0/q;Lv0/r;I)V

    goto :goto_c

    :cond_14
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_15

    new-instance v1, LN2/s;

    move-object/from16 v2, p1

    invoke-direct {v1, v10, v2, v11, v13}, LN2/s;-><init>(ZLC1/j;Lq0/Z;I)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_15
    return-void
.end method

.method public static final b(Lq0/Z;Z)Z
    .locals 4

    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lf0/T;->c()Le1/v;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {v0}, LP3/o0;->a(Le1/v;)LN0/c;

    move-result-object v0

    invoke-virtual {p0, p1}, Lq0/Z;->k(Z)J

    move-result-wide p0

    const/16 v2, 0x20

    shr-long v2, p0, v2

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v3, v0, LN0/c;->a:F

    cmpg-float v3, v3, v2

    if-gtz v3, :cond_0

    iget v3, v0, LN0/c;->c:F

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_0

    const-wide v2, 0xffffffffL

    and-long/2addr p0, v2

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    iget p1, v0, LN0/c;->b:F

    cmpg-float p1, p1, p0

    if-gtz p1, :cond_0

    iget p1, v0, LN0/c;->d:F

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method
