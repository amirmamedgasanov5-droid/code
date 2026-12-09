.class public abstract LV2/g0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:Le0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-wide v0, LO2/a;->j:J

    sput-wide v0, LV2/g0;->a:J

    const/16 v0, 0x18

    int-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, LV2/g0;->b:Le0/f;

    return-void
.end method

.method public static final a(LD0/g;Lv0/r;I)V
    .locals 8

    const v0, -0x1bc6adf5

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v2, LV2/g0;->b:Le0/f;

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v5, LO2/a;->c:J

    sget-object v2, LO0/q;->a:LO0/L;

    invoke-static {v1, v5, v6, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const-wide v5, 0x4014333333333333L    # 5.05

    double-to-float v2, v5

    const/4 v5, 0x0

    invoke-static {v5, v2, v3, v1}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    sget-object v2, LY/i;->c:LY/d;

    sget-object v5, LH0/c;->U:LH0/f;

    invoke-static {v2, v5, p1, v4}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    iget-wide v4, p1, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v7, p1, Lv0/r;->S:Z

    if-eqz v7, :cond_3

    invoke-virtual {p1, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v5, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v5, p1, Lv0/r;->S:Z

    if-nez v5, :cond_4

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    :cond_4
    invoke-static {v4, p1, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v3}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_6
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_7

    new-instance v0, LV2/c0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, v1}, LV2/c0;-><init>(LD0/g;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method

.method public static final b(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;Lv0/r;II)V
    .locals 42

    move-object/from16 v8, p7

    move-object/from16 v7, p8

    move/from16 v6, p9

    const v0, 0x284f6f78

    invoke-virtual {v7, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v6, 0x6

    move-object/from16 v5, p0

    if-nez v0, :cond_1

    invoke-virtual {v7, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v6

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    and-int/lit8 v1, p10, 0x2

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x30

    :cond_2
    move-object/from16 v2, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v2, v6, 0x30

    if-nez v2, :cond_2

    move-object/from16 v2, p1

    invoke-virtual {v7, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :goto_3
    and-int/lit8 v3, p10, 0x4

    if-eqz v3, :cond_6

    or-int/lit16 v0, v0, 0x180

    :cond_5
    move/from16 v4, p2

    goto :goto_5

    :cond_6
    and-int/lit16 v4, v6, 0x180

    if-nez v4, :cond_5

    move/from16 v4, p2

    invoke-virtual {v7, v4}, Lv0/r;->g(Z)Z

    move-result v9

    if-eqz v9, :cond_7

    const/16 v9, 0x100

    goto :goto_4

    :cond_7
    const/16 v9, 0x80

    :goto_4
    or-int/2addr v0, v9

    :goto_5
    and-int/lit8 v9, p10, 0x8

    if-eqz v9, :cond_9

    or-int/lit16 v0, v0, 0xc00

    :cond_8
    move/from16 v10, p3

    goto :goto_7

    :cond_9
    and-int/lit16 v10, v6, 0xc00

    if-nez v10, :cond_8

    move/from16 v10, p3

    invoke-virtual {v7, v10}, Lv0/r;->g(Z)Z

    move-result v11

    if-eqz v11, :cond_a

    const/16 v11, 0x800

    goto :goto_6

    :cond_a
    const/16 v11, 0x400

    :goto_6
    or-int/2addr v0, v11

    :goto_7
    or-int/lit16 v11, v0, 0x6000

    and-int/lit8 v12, p10, 0x20

    if-eqz v12, :cond_c

    const v11, 0x36000

    or-int/2addr v11, v0

    :cond_b
    move/from16 v0, p5

    goto :goto_9

    :cond_c
    const/high16 v0, 0x30000

    and-int/2addr v0, v6

    if-nez v0, :cond_b

    move/from16 v0, p5

    invoke-virtual {v7, v0}, Lv0/r;->g(Z)Z

    move-result v13

    if-eqz v13, :cond_d

    const/high16 v13, 0x20000

    goto :goto_8

    :cond_d
    const/high16 v13, 0x10000

    :goto_8
    or-int/2addr v11, v13

    :goto_9
    and-int/lit8 v13, p10, 0x40

    const/high16 v14, 0x180000

    if-eqz v13, :cond_f

    or-int/2addr v11, v14

    :cond_e
    move/from16 v14, p6

    goto :goto_b

    :cond_f
    and-int/2addr v14, v6

    if-nez v14, :cond_e

    move/from16 v14, p6

    invoke-virtual {v7, v14}, Lv0/r;->g(Z)Z

    move-result v15

    if-eqz v15, :cond_10

    const/high16 v15, 0x100000

    goto :goto_a

    :cond_10
    const/high16 v15, 0x80000

    :goto_a
    or-int/2addr v11, v15

    :goto_b
    const/high16 v15, 0xc00000

    and-int/2addr v15, v6

    const/high16 v0, 0x800000

    if-nez v15, :cond_12

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_11

    move v15, v0

    goto :goto_c

    :cond_11
    const/high16 v15, 0x400000

    :goto_c
    or-int/2addr v11, v15

    :cond_12
    move/from16 v34, v11

    const v11, 0x492493

    and-int v11, v34, v11

    const v15, 0x492492

    const/4 v6, 0x0

    const/4 v14, 0x1

    if-eq v11, v15, :cond_13

    move v11, v14

    goto :goto_d

    :cond_13
    move v11, v6

    :goto_d
    and-int/lit8 v15, v34, 0x1

    invoke-virtual {v7, v15, v11}, Lv0/r;->R(IZ)Z

    move-result v11

    if-eqz v11, :cond_25

    if-eqz v1, :cond_14

    const/4 v1, 0x0

    move-object/from16 v35, v1

    goto :goto_e

    :cond_14
    move-object/from16 v35, v2

    :goto_e
    if-eqz v3, :cond_15

    move/from16 v36, v6

    goto :goto_f

    :cond_15
    move/from16 v36, v4

    :goto_f
    if-eqz v9, :cond_16

    move/from16 v37, v6

    goto :goto_10

    :cond_16
    move/from16 v37, v10

    :goto_10
    if-eqz v12, :cond_17

    move/from16 v38, v6

    goto :goto_11

    :cond_17
    move/from16 v38, p5

    :goto_11
    if-eqz v13, :cond_18

    move/from16 v39, v6

    goto :goto_12

    :cond_18
    move/from16 v39, p6

    :goto_12
    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x37

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    if-eqz v8, :cond_1c

    const v3, 0x5231a22b

    invoke-virtual {v7, v3}, Lv0/r;->Z(I)V

    sget-object v3, LL2/g;->J:LL2/g;

    const/high16 v4, 0x1c00000

    and-int v4, v34, v4

    if-ne v4, v0, :cond_19

    move v0, v14

    goto :goto_13

    :cond_19
    move v0, v6

    :goto_13
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v0, :cond_1a

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v4, v0, :cond_1b

    :cond_1a
    new-instance v4, LM2/f;

    const/16 v0, 0xc

    invoke-direct {v4, v8, v0}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v7, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v4, LK4/a;

    invoke-static {v1, v6, v3, v4, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_1c
    const v0, 0x5231a920

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    move-object v0, v1

    :goto_14
    invoke-interface {v2, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v7, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v10, v7, Lv0/r;->S:Z

    if-eqz v10, :cond_1d

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_1d
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_15
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v4, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v4, v7, Lv0/r;->S:Z

    if-nez v4, :cond_1e

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v4, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    :cond_1e
    invoke-static {v3, v7, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1f
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v0, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v2, LO2/b;->g:Lr1/N;

    sget-wide v3, LV2/g0;->a:J

    if-eqz v38, :cond_20

    sget-wide v9, LO2/a;->d:J

    :goto_16
    move-wide v11, v9

    goto :goto_17

    :cond_20
    if-eqz v37, :cond_21

    sget-wide v9, LO2/a;->i:J

    goto :goto_16

    :cond_21
    move-wide v11, v3

    :goto_17
    sget-object v9, LH0/c;->L:LH0/h;

    invoke-virtual {v0, v1, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v9

    const/16 v10, 0x14

    int-to-float v10, v10

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xe

    move-object/from16 p1, v9

    move/from16 p2, v10

    move/from16 p3, v16

    move/from16 p4, v13

    move/from16 p5, v15

    move/from16 p6, v17

    invoke-static/range {p1 .. p6}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v10

    and-int/lit8 v31, v34, 0xe

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v15, 0x0

    move v9, v14

    move-wide v13, v15

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/high16 v32, 0x180000

    const v33, 0xfff8

    move-object/from16 v9, p0

    move-object/from16 v29, v2

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v11, LH0/c;->N:LH0/h;

    const v12, -0x15790370

    if-eqz v35, :cond_22

    const v9, -0x14941b25

    invoke-virtual {v7, v9}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v1, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v9

    const-wide v13, 0x4034800000000000L    # 20.5

    double-to-float v10, v13

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xb

    move-object/from16 p1, v9

    move/from16 p2, v15

    move/from16 p3, v13

    move/from16 p4, v10

    move/from16 p5, v14

    move/from16 p6, v16

    invoke-static/range {p1 .. p6}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v9

    const/16 v10, 0xb4

    int-to-float v10, v10

    invoke-static {v9, v10}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v10

    new-instance v9, LC1/k;

    const/4 v13, 0x6

    invoke-direct {v9, v13}, LC1/k;-><init>(I)V

    shr-int/lit8 v13, v34, 0x3

    and-int/lit8 v13, v13, 0xe

    or-int/lit16 v13, v13, 0x180

    move/from16 v31, v13

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x2

    const/16 v25, 0x0

    const/16 v26, 0x1

    const v32, 0x180c30

    const v33, 0xd5f8

    move-object/from16 v21, v9

    move-object/from16 v9, v35

    move-object/from16 v40, v11

    move-wide v11, v3

    move-object/from16 v29, v2

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    const v11, -0x15790370

    goto :goto_18

    :cond_22
    move-object/from16 v40, v11

    move v11, v12

    invoke-virtual {v7, v11}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    :goto_18
    if-eqz v39, :cond_23

    const v9, -0x148e5478

    invoke-virtual {v7, v9}, Lv0/r;->Z(I)V

    sget-wide v29, LO2/a;->g:J

    move-object/from16 v12, v40

    invoke-virtual {v0, v1, v12}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v9

    const/16 v10, 0x16

    int-to-float v10, v10

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0xb

    move-object/from16 p1, v9

    move/from16 p2, v15

    move/from16 p3, v13

    move/from16 p4, v10

    move/from16 p5, v14

    move/from16 p6, v16

    invoke-static/range {p1 .. p6}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v10

    const/16 v28, 0x0

    const/16 v31, 0x186

    const-string v9, "\u2713"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/high16 v32, 0x180000

    const v33, 0xfff8

    move-object/from16 v41, v12

    move-wide/from16 v11, v29

    move-object/from16 v29, v2

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    const v2, -0x15790370

    goto :goto_19

    :cond_23
    move v2, v11

    move-object/from16 v41, v40

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v6}, Lv0/r;->p(Z)V

    :goto_19
    if-eqz v36, :cond_24

    const v2, -0x148b7eff

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    const v2, 0x7f070074

    invoke-static {v2, v7, v6}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v2

    move-object/from16 v9, v41

    invoke-virtual {v0, v1, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v0

    const-wide v9, 0x40324ccccccccccdL    # 18.3

    double-to-float v1, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v12, 0xb

    move-object/from16 p1, v0

    move/from16 p2, v11

    move/from16 p3, v9

    move/from16 p4, v1

    move/from16 p5, v10

    move/from16 p6, v12

    invoke-static/range {p1 .. p6}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v0

    const/16 v1, 0x18

    int-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v1, 0x0

    const/16 v11, 0x30

    move-object v0, v2

    move-object v2, v9

    move-object/from16 v5, p8

    move v9, v6

    move v6, v11

    move-object v11, v7

    move v7, v10

    invoke-static/range {v0 .. v7}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    :goto_1a
    invoke-virtual {v11, v9}, Lv0/r;->p(Z)V

    const/4 v0, 0x1

    goto :goto_1b

    :cond_24
    move v9, v6

    move-object v11, v7

    invoke-virtual {v11, v2}, Lv0/r;->Z(I)V

    goto :goto_1a

    :goto_1b
    invoke-virtual {v11, v0}, Lv0/r;->p(Z)V

    move v5, v9

    move-object/from16 v2, v35

    move/from16 v3, v36

    move/from16 v4, v37

    move/from16 v6, v38

    move/from16 v7, v39

    goto :goto_1c

    :cond_25
    move-object v11, v7

    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move v3, v4

    move v4, v10

    :goto_1c
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_26

    new-instance v12, LV2/d0;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v8, p7

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, LV2/d0;-><init>(Ljava/lang/String;Ljava/lang/String;ZZZZZLK4/a;II)V

    iput-object v12, v11, Lv0/p0;->d:LK4/e;

    :cond_26
    return-void
.end method

.method public static final c(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;Lv0/r;II)V
    .locals 17

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p11

    move/from16 v11, p12

    const-string v0, "scroll"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOpenRewards"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onSignOut"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x6c1a5016

    invoke-virtual {v15, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    const/4 v1, 0x4

    move-object/from16 v10, p0

    if-nez v0, :cond_1

    invoke-virtual {v15, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit8 v3, v11, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v15, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :cond_3
    and-int/lit16 v3, v11, 0x180

    if-nez v3, :cond_5

    invoke-virtual {v15, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x100

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v0, v3

    :cond_5
    and-int/lit16 v3, v11, 0xc00

    if-nez v3, :cond_7

    invoke-virtual {v15, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x800

    goto :goto_4

    :cond_6
    const/16 v3, 0x400

    :goto_4
    or-int/2addr v0, v3

    :cond_7
    and-int/lit16 v3, v11, 0x6000

    move-object/from16 v9, p4

    if-nez v3, :cond_9

    invoke-virtual {v15, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v3, 0x4000

    goto :goto_5

    :cond_8
    const/16 v3, 0x2000

    :goto_5
    or-int/2addr v0, v3

    :cond_9
    const/high16 v3, 0x30000

    and-int/2addr v3, v11

    move-object/from16 v8, p5

    if-nez v3, :cond_b

    invoke-virtual {v15, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/high16 v3, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v3, 0x10000

    :goto_6
    or-int/2addr v0, v3

    :cond_b
    const/high16 v3, 0x180000

    and-int/2addr v3, v11

    move-object/from16 v7, p6

    if-nez v3, :cond_d

    invoke-virtual {v15, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/high16 v3, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v3, 0x80000

    :goto_7
    or-int/2addr v0, v3

    :cond_d
    const/high16 v3, 0xc00000

    and-int/2addr v3, v11

    move-object/from16 v6, p7

    if-nez v3, :cond_f

    invoke-virtual {v15, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const/high16 v3, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v3, 0x400000

    :goto_8
    or-int/2addr v0, v3

    :cond_f
    const/high16 v3, 0x6000000

    and-int/2addr v3, v11

    move-object/from16 v5, p8

    if-nez v3, :cond_11

    invoke-virtual {v15, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/high16 v3, 0x4000000

    goto :goto_9

    :cond_10
    const/high16 v3, 0x2000000

    :goto_9
    or-int/2addr v0, v3

    :cond_11
    const/high16 v3, 0x30000000

    and-int/2addr v3, v11

    move-object/from16 v4, p9

    if-nez v3, :cond_13

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12

    const/high16 v3, 0x20000000

    goto :goto_a

    :cond_12
    const/high16 v3, 0x10000000

    :goto_a
    or-int/2addr v0, v3

    :cond_13
    and-int/lit8 v3, p13, 0x6

    if-nez v3, :cond_15

    move-object/from16 v3, p10

    invoke-virtual {v15, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_14

    goto :goto_b

    :cond_14
    const/4 v1, 0x2

    :goto_b
    or-int v1, p13, v1

    goto :goto_c

    :cond_15
    move-object/from16 v3, p10

    move/from16 v1, p13

    :goto_c
    const v16, 0x12492493

    and-int v2, v0, v16

    const v3, 0x12492492

    const/4 v12, 0x1

    if-ne v2, v3, :cond_17

    and-int/lit8 v1, v1, 0x3

    const/4 v2, 0x2

    if-eq v1, v2, :cond_16

    goto :goto_d

    :cond_16
    const/4 v1, 0x0

    goto :goto_e

    :cond_17
    :goto_d
    move v1, v12

    :goto_e
    and-int/2addr v0, v12

    invoke-virtual {v15, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_18

    new-instance v3, LV2/X;

    move-object v0, v3

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v12, v3

    move-object/from16 v3, p2

    move-object/from16 v4, p8

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    move-object/from16 v11, p3

    invoke-direct/range {v0 .. v11}, LV2/X;-><init>(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;)V

    const v0, -0x38b61b3e

    invoke-static {v0, v12, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    const/4 v3, 0x1

    invoke-static {v1, v0, v15, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_f

    :cond_18
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    :goto_f
    invoke-virtual/range {p11 .. p11}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_19

    new-instance v12, LV2/Y;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object v14, v12

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, LV2/Y;-><init>(LV2/h0;LT/H0;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;LK4/a;II)V

    iput-object v14, v15, Lv0/p0;->d:LK4/e;

    :cond_19
    return-void
.end method

.method public static final d(LV2/h0;)I
    .locals 0

    iget-object p0, p0, LV2/h0;->a:Lv0/g0;

    invoke-virtual {p0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final e(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;Lv0/r;II)V
    .locals 38

    move/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p4

    move-object/from16 v8, p5

    move/from16 v7, p6

    const v0, 0x4e1fec5e    # 6.70767E8f

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v7, 0x6

    const/4 v14, 0x4

    move-object/from16 v15, p0

    if-nez v0, :cond_1

    invoke-virtual {v8, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v14

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v7

    goto :goto_1

    :cond_1
    move v0, v7

    :goto_1
    and-int/lit8 v1, v7, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v8, v9}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v7, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v8, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit8 v1, p7, 0x8

    if-eqz v1, :cond_6

    or-int/lit16 v0, v0, 0xc00

    goto :goto_6

    :cond_6
    and-int/lit16 v2, v7, 0xc00

    if-nez v2, :cond_9

    if-nez p3, :cond_7

    const/4 v2, -0x1

    goto :goto_4

    :cond_7
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    :goto_4
    invoke-virtual {v8, v2}, Lv0/r;->d(I)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x800

    goto :goto_5

    :cond_8
    const/16 v2, 0x400

    :goto_5
    or-int/2addr v0, v2

    :cond_9
    :goto_6
    and-int/lit16 v2, v7, 0x6000

    if-nez v2, :cond_b

    invoke-virtual {v8, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/16 v2, 0x4000

    goto :goto_7

    :cond_a
    const/16 v2, 0x2000

    :goto_7
    or-int/2addr v0, v2

    :cond_b
    move v13, v0

    and-int/lit16 v0, v13, 0x2493

    const/16 v2, 0x2492

    const/4 v5, 0x0

    const/4 v4, 0x1

    if-eq v0, v2, :cond_c

    move v0, v4

    goto :goto_8

    :cond_c
    move v0, v5

    :goto_8
    and-int/lit8 v2, v13, 0x1

    invoke-virtual {v8, v2, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_1c

    if-eqz v1, :cond_d

    sget-object v0, LV2/L;->I:LV2/L;

    move-object v3, v0

    goto :goto_9

    :cond_d
    move-object/from16 v3, p3

    :goto_9
    if-nez v9, :cond_f

    sget-object v0, LV2/L;->J:LV2/L;

    if-ne v3, v0, :cond_e

    goto :goto_a

    :cond_e
    sget-wide v0, LV2/g0;->a:J

    goto :goto_b

    :cond_f
    :goto_a
    sget-wide v0, LO2/a;->i:J

    :goto_b
    const/16 v2, 0xc8

    const/4 v7, 0x0

    const/4 v6, 0x6

    invoke-static {v2, v5, v7, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/16 v16, 0x1b0

    const-string v17, "headerColor"

    move-object/from16 v37, v3

    move-object/from16 v3, v17

    move v6, v4

    move-object/from16 v4, p5

    move v6, v5

    move/from16 v5, v16

    invoke-static/range {v0 .. v5}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    if-eqz v9, :cond_10

    const/high16 v1, 0x42b40000    # 90.0f

    goto :goto_c

    :cond_10
    const/4 v1, 0x0

    :goto_c
    const v2, 0x3f4ccccd    # 0.8f

    const/high16 v3, 0x43be0000    # 380.0f

    invoke-static {v2, v3, v7, v14}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    const/16 v3, 0xc30

    const-string v4, "chev"

    invoke-static {v1, v2, v4, v8, v3}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    sget-object v2, LH0/n;->a:LH0/n;

    sget-object v3, LY/i;->c:LY/d;

    sget-object v4, LH0/c;->U:LH0/f;

    invoke-static {v3, v4, v8, v6}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v4, v8, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v6, v8, Lv0/r;->S:Z

    if-eqz v6, :cond_11

    invoke-virtual {v8, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_11
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_d
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v8, Lv0/r;->S:Z

    if-nez v12, :cond_12

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v12, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_13

    :cond_12
    invoke-static {v4, v8, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v7, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v2, v9}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v12, 0x37

    int-to-float v12, v12

    invoke-static {v7, v12}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v7

    sget-object v12, LL2/g;->J:LL2/g;

    and-int/lit16 v9, v13, 0x380

    move/from16 v17, v13

    const/16 v13, 0x100

    if-ne v9, v13, :cond_14

    const/4 v9, 0x1

    goto :goto_e

    :cond_14
    const/4 v9, 0x0

    :goto_e
    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-nez v9, :cond_15

    if-ne v13, v11, :cond_16

    :cond_15
    new-instance v13, LM2/f;

    const/16 v9, 0xa

    invoke-direct {v13, v10, v9}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v8, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v13, LK4/a;

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-static {v7, v9, v12, v13, v10}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v7

    sget-object v12, LH0/c;->I:LH0/h;

    invoke-static {v12, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v12

    move-object v9, v11

    iget-wide v10, v8, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v7, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v13, v8, Lv0/r;->S:Z

    if-eqz v13, :cond_17

    invoke-virtual {v8, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_17
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_f
    invoke-static {v6, v12, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v3, v11, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v8, Lv0/r;->S:Z

    if-nez v3, :cond_18

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    :cond_18
    invoke-static {v10, v8, v10, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    invoke-static {v4, v7, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v4, LO2/b;->g:Lr1/N;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LO0/u;

    iget-wide v5, v5, LO0/u;->a:J

    sget-object v7, LH0/c;->L:LH0/h;

    invoke-virtual {v3, v2, v7}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v18

    const/16 v7, 0x14

    int-to-float v7, v7

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v20, 0x0

    const/16 v23, 0xe

    move/from16 v19, v7

    invoke-static/range {v18 .. v23}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v13

    move/from16 v10, v17

    and-int/lit8 v34, v10, 0xe

    const/16 v30, 0x0

    const/16 v31, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/high16 v35, 0x180000

    const v36, 0xfff8

    move-object/from16 v12, p0

    const/4 v11, 0x4

    move-wide v14, v5

    move-object/from16 v32, v4

    move-object/from16 v33, p5

    invoke-static/range {v12 .. v36}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const v4, 0x7f070074

    const/4 v6, 0x0

    invoke-static {v4, v8, v6}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v4

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v12, v0, LO0/u;->a:J

    sget-object v0, LH0/c;->N:LH0/h;

    invoke-virtual {v3, v2, v0}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v14

    const-wide v2, 0x40324ccccccccccdL    # 18.3

    double-to-float v0, v2

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v19, 0xb

    move/from16 v17, v0

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v0

    const/16 v2, 0x18

    int-to-float v2, v2

    invoke-static {v0, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {v8, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_1a

    move-object v2, v9

    if-ne v3, v2, :cond_1b

    :cond_1a
    new-instance v3, LM2/M;

    const/4 v2, 0x4

    invoke-direct {v3, v1, v2}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v8, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v3, LK4/c;

    invoke-static {v0, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/16 v9, 0x30

    move-object v0, v4

    move-wide v3, v12

    move-object/from16 v5, p5

    move v13, v6

    const/4 v12, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x6

    move v6, v9

    const/4 v9, 0x0

    invoke-static/range {v0 .. v7}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v8, v14}, Lv0/r;->p(Z)V

    const v0, 0x3f59999a    # 0.85f

    const/high16 v1, 0x43a00000    # 320.0f

    invoke-static {v0, v1, v9, v11}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    const/16 v1, 0xe

    invoke-static {v0, v1}, LQ/K;->b(LR/i0;I)LQ/P;

    move-result-object v0

    const/16 v2, 0xdc

    invoke-static {v2, v13, v9, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v12}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v2

    invoke-virtual {v0, v2}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v2

    const/high16 v0, 0x43d20000    # 420.0f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v0, v9, v11}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    invoke-static {v0, v1}, LQ/K;->h(LR/i0;I)LQ/Q;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v1, v13, v9, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-static {v1, v12}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v1

    invoke-virtual {v0, v1}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v3

    new-instance v0, LL2/c;

    const/4 v1, 0x1

    move-object/from16 v9, p4

    invoke-direct {v0, v9, v1}, LL2/c;-><init>(LD0/g;I)V

    const v1, -0x52de19b0

    invoke-static {v1, v0, v8}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    and-int/lit8 v0, v10, 0x70

    const v1, 0x186c06

    or-int v7, v1, v0

    const/4 v1, 0x0

    const/4 v4, 0x0

    const/16 v10, 0x12

    move/from16 v0, p1

    move-object/from16 v6, p5

    move-object v11, v8

    move v8, v10

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->d(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    invoke-virtual {v11, v14}, Lv0/r;->p(Z)V

    move-object/from16 v4, v37

    goto :goto_10

    :cond_1c
    move-object v9, v11

    move-object v11, v8

    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move-object/from16 v4, p3

    :goto_10
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_1d

    new-instance v10, LV2/W;

    move-object v0, v10

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LV2/W;-><init>(Ljava/lang/String;ZLK4/a;LV2/L;LD0/g;II)V

    iput-object v10, v8, Lv0/p0;->d:LK4/e;

    :cond_1d
    return-void
.end method
