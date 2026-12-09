.class public abstract LX2/s0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x18

    int-to-float v0, v0

    sput v0, LX2/s0;->a:F

    return-void
.end method

.method public static final a(FFFLK4/c;JLv0/r;I)V
    .locals 38

    move/from16 v1, p0

    move-object/from16 v4, p3

    move-object/from16 v0, p6

    move/from16 v3, p7

    const-string v2, "format"

    invoke-static {v4, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x376b989f

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v3, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->c(F)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v3

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    and-int/lit8 v5, v3, 0x30

    const/high16 v8, 0x3f800000    # 1.0f

    if-nez v5, :cond_3

    invoke-virtual {v0, v8}, Lv0/r;->c(F)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v2, v5

    :cond_3
    and-int/lit16 v5, v3, 0x180

    if-nez v5, :cond_5

    move/from16 v5, p1

    invoke-virtual {v0, v5}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v2, v6

    goto :goto_4

    :cond_5
    move/from16 v5, p1

    :goto_4
    and-int/lit16 v6, v3, 0xc00

    move/from16 v14, p2

    if-nez v6, :cond_7

    invoke-virtual {v0, v14}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_5

    :cond_6
    const/16 v6, 0x400

    :goto_5
    or-int/2addr v2, v6

    :cond_7
    and-int/lit16 v6, v3, 0x6000

    if-nez v6, :cond_9

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    const/16 v6, 0x4000

    goto :goto_6

    :cond_8
    const/16 v6, 0x2000

    :goto_6
    or-int/2addr v2, v6

    :cond_9
    const/high16 v6, 0x30000

    and-int/2addr v6, v3

    move-wide/from16 v12, p4

    if-nez v6, :cond_b

    invoke-virtual {v0, v12, v13}, Lv0/r;->e(J)Z

    move-result v6

    if-eqz v6, :cond_a

    const/high16 v6, 0x20000

    goto :goto_7

    :cond_a
    const/high16 v6, 0x10000

    :goto_7
    or-int/2addr v2, v6

    :cond_b
    const v6, 0x12493

    and-int/2addr v6, v2

    const v9, 0x12492

    const/4 v11, 0x0

    if-eq v6, v9, :cond_c

    const/4 v6, 0x1

    goto :goto_8

    :cond_c
    move v6, v11

    :goto_8
    and-int/lit8 v9, v2, 0x1

    invoke-virtual {v0, v9, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_17

    sget-object v6, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v0, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LD1/c;

    sget v9, LX2/s0;->a:F

    invoke-interface {v6, v9}, LD1/c;->o0(F)F

    move-result v9

    invoke-static/range {p0 .. p0}, LM4/a;->f(F)I

    move-result v10

    int-to-float v6, v10

    sub-float v14, v1, v6

    sget-object v7, LH0/c;->L:LH0/h;

    sget-object v15, LH0/n;->a:LH0/n;

    invoke-static {v7, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v15, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v13

    sget-object v18, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-eqz v1, :cond_d

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_d
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_9
    sget-object v1, Lg1/j;->f:Lg1/h;

    invoke-static {v1, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v0, Lv0/r;->S:Z

    if-nez v7, :cond_e

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f

    :cond_e
    invoke-static {v11, v0, v11, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_f
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v13, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v6, v1

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-interface {v4, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/String;

    sget-object v26, LO2/b;->b:Lr1/N;

    invoke-virtual {v0, v14}, Lv0/r;->c(F)Z

    move-result v6

    invoke-virtual {v0, v9}, Lv0/r;->c(F)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-nez v6, :cond_10

    if-ne v8, v13, :cond_11

    :cond_10
    new-instance v8, LX2/Z;

    const/4 v6, 0x0

    invoke-direct {v8, v14, v9, v6}, LX2/Z;-><init>(FFI)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v8, LK4/c;

    invoke-static {v15, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    shr-int/lit8 v2, v2, 0x9

    and-int/lit16 v2, v2, 0x380

    move/from16 v27, v2

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v11, 0x0

    move v8, v9

    move/from16 v30, v10

    move-wide v9, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v17, 0x0

    move v1, v12

    move-object/from16 v12, v17

    move-object v1, v13

    move-object/from16 v13, v17

    const-wide/16 v17, 0x0

    move/from16 v33, v14

    move-object/from16 v34, v15

    move-wide/from16 v14, v17

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const v28, 0x180c00

    const v29, 0xdff8

    move-object v5, v7

    move/from16 v36, v8

    const/high16 v31, 0x3f800000    # 1.0f

    move-wide/from16 v7, p4

    move-object/from16 v25, v26

    move-object/from16 v26, p6

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const v5, 0x70dabca8

    invoke-virtual {v0, v5}, Lv0/r;->Z(I)V

    const/4 v5, -0x1

    const/4 v7, 0x1

    filled-new-array {v5, v7}, [I

    move-result-object v32

    const/4 v5, 0x2

    const/4 v8, 0x0

    :goto_a
    if-ge v8, v5, :cond_16

    aget v6, v32, v8

    add-int v10, v30, v6

    invoke-static/range {p1 .. p1}, LM4/a;->f(F)I

    move-result v9

    if-lt v10, v9, :cond_15

    invoke-static/range {p2 .. p2}, LM4/a;->f(F)I

    move-result v9

    if-gt v10, v9, :cond_15

    const v9, -0x5580fb39

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    int-to-float v9, v10

    mul-float v9, v9, v31

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v4, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v25, v9

    check-cast v25, Ljava/lang/String;

    sget-object v26, LO2/b;->b:Lr1/N;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_12

    new-instance v9, LN2/b;

    const/4 v10, 0x4

    invoke-direct {v9, v10}, LN2/b;-><init>(I)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v9, LK4/f;

    move-object/from16 v14, v34

    invoke-static {v14, v9}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object v9

    invoke-virtual {v0, v6}, Lv0/r;->d(I)Z

    move-result v10

    move/from16 v15, v33

    invoke-virtual {v0, v15}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v10, v11

    move/from16 v13, v36

    invoke-virtual {v0, v13}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_13

    if-ne v11, v1, :cond_14

    :cond_13
    new-instance v11, LX2/a0;

    invoke-direct {v11, v15, v13, v6}, LX2/a0;-><init>(FFI)V

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v11, LK4/c;

    invoke-static {v9, v11}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    move/from16 v33, v13

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-object/from16 v35, v14

    move/from16 v34, v15

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const v28, 0x180d80

    const v29, 0xcff8

    move/from16 v36, v5

    move-object/from16 v5, v25

    move/from16 v37, v8

    move-wide/from16 v7, p4

    move-object/from16 v25, v26

    move-object/from16 v26, p6

    move/from16 v27, v2

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v5, 0x0

    :goto_b
    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_15
    move/from16 v37, v8

    move-object/from16 v35, v34

    move/from16 v34, v33

    move/from16 v33, v36

    move/from16 v36, v5

    const/4 v5, 0x0

    const v6, -0x561de623

    invoke-virtual {v0, v6}, Lv0/r;->Z(I)V

    goto :goto_b

    :goto_c
    add-int/lit8 v8, v37, 0x1

    move/from16 v5, v36

    const/4 v7, 0x1

    move/from16 v36, v33

    move/from16 v33, v34

    move-object/from16 v34, v35

    goto/16 :goto_a

    :cond_16
    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_17
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_d
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_18

    new-instance v9, LX2/b0;

    move-object v0, v9

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-wide/from16 v5, p4

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LX2/b0;-><init>(FFFLK4/c;JI)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_18
    return-void
.end method

.method public static final b(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;Lv0/r;III)V
    .locals 59

    move/from16 v14, p0

    move/from16 v15, p1

    move/from16 v13, p2

    move-object/from16 v12, p4

    move-object/from16 v11, p5

    move-object/from16 v10, p6

    move-object/from16 v9, p10

    move/from16 v8, p11

    move/from16 v7, p13

    const-string v0, "format"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onChange"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTap"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x2f06d930

    invoke-virtual {v9, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v8, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v9, v14}, Lv0/r;->c(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v8

    goto :goto_1

    :cond_1
    move v0, v8

    :goto_1
    and-int/lit8 v1, v8, 0x30

    const/high16 v4, 0x3f800000    # 1.0f

    if-nez v1, :cond_3

    invoke-virtual {v9, v4}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v8, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v9, v15}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v8, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {v9, v13}, Lv0/r;->c(F)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v8, 0x6000

    if-nez v1, :cond_9

    move/from16 v1, p3

    invoke-virtual {v9, v1}, Lv0/r;->g(Z)Z

    move-result v18

    if-eqz v18, :cond_8

    const/16 v18, 0x4000

    goto :goto_5

    :cond_8
    const/16 v18, 0x2000

    :goto_5
    or-int v0, v0, v18

    goto :goto_6

    :cond_9
    move/from16 v1, p3

    :goto_6
    const/high16 v18, 0x30000

    and-int v18, v8, v18

    if-nez v18, :cond_b

    invoke-virtual {v9, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_a

    const/high16 v18, 0x20000

    goto :goto_7

    :cond_a
    const/high16 v18, 0x10000

    :goto_7
    or-int v0, v0, v18

    :cond_b
    const/high16 v18, 0x180000

    and-int v18, v8, v18

    if-nez v18, :cond_d

    invoke-virtual {v9, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_c

    const/high16 v18, 0x100000

    goto :goto_8

    :cond_c
    const/high16 v18, 0x80000

    :goto_8
    or-int v0, v0, v18

    :cond_d
    const/high16 v18, 0xc00000

    and-int v18, v8, v18

    if-nez v18, :cond_f

    invoke-virtual {v9, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_e

    const/high16 v18, 0x800000

    goto :goto_9

    :cond_e
    const/high16 v18, 0x400000

    :goto_9
    or-int v0, v0, v18

    :cond_f
    const/high16 v18, 0x6000000

    or-int v18, v0, v18

    and-int/lit16 v2, v7, 0x200

    if-eqz v2, :cond_11

    const/high16 v18, 0x36000000

    or-int v18, v0, v18

    :cond_10
    move-object/from16 v0, p8

    :goto_a
    move/from16 v4, v18

    goto :goto_c

    :cond_11
    const/high16 v0, 0x30000000

    and-int/2addr v0, v8

    if-nez v0, :cond_10

    move-object/from16 v0, p8

    invoke-virtual {v9, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v22

    if-eqz v22, :cond_12

    const/high16 v22, 0x20000000

    goto :goto_b

    :cond_12
    const/high16 v22, 0x10000000

    :goto_b
    or-int v18, v18, v22

    goto :goto_a

    :goto_c
    and-int/lit16 v3, v7, 0x400

    if-eqz v3, :cond_13

    or-int/lit8 v23, p12, 0x6

    move-object/from16 v6, p9

    move/from16 v24, v23

    goto :goto_e

    :cond_13
    and-int/lit8 v23, p12, 0x6

    move-object/from16 v6, p9

    if-nez v23, :cond_15

    invoke-virtual {v9, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_14

    const/16 v24, 0x4

    goto :goto_d

    :cond_14
    const/16 v24, 0x2

    :goto_d
    or-int v24, p12, v24

    goto :goto_e

    :cond_15
    move/from16 v24, p12

    :goto_e
    const v25, 0x12492493

    and-int v5, v4, v25

    const v12, 0x12492492

    if-ne v5, v12, :cond_17

    and-int/lit8 v5, v24, 0x3

    const/4 v12, 0x2

    if-eq v5, v12, :cond_16

    goto :goto_f

    :cond_16
    const/4 v5, 0x0

    goto :goto_10

    :cond_17
    const/4 v12, 0x2

    :goto_f
    const/4 v5, 0x1

    :goto_10
    and-int/lit8 v12, v4, 0x1

    invoke-virtual {v9, v12, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_3c

    sget-object v12, LH0/n;->a:LH0/n;

    if-eqz v2, :cond_18

    const/16 v42, 0x0

    goto :goto_11

    :cond_18
    move-object/from16 v42, v0

    :goto_11
    if-eqz v3, :cond_19

    const/16 v43, 0x0

    goto :goto_12

    :cond_19
    move-object/from16 v43, v6

    :goto_12
    invoke-static/range {p10 .. p10}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v6

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v0, v3, :cond_1a

    invoke-static/range {p10 .. p10}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    move-object v2, v0

    check-cast v2, LU4/w;

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    invoke-static {v11, v9}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v8

    invoke-static {v10, v9}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v5

    move-object/from16 p8, v5

    const/high16 v22, 0x3f800000    # 1.0f

    div-float v5, v15, v22

    div-float v15, v13, v22

    move-object/from16 p9, v0

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1b

    div-float v0, v14, v22

    invoke-static {v0}, LR/d;->a(F)LR/c;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object/from16 v28, v2

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, LR/c;->i(Ljava/lang/Float;Ljava/lang/Float;)V

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_13

    :cond_1b
    move-object/from16 v28, v2

    :goto_13
    move-object v2, v0

    check-cast v2, LR/c;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1c

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    move-object/from16 v41, v0

    check-cast v41, Lv0/Y;

    sget-object v0, LX2/P;->a:Lv0/B;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, LX2/Q;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1d

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    move/from16 v29, v5

    iget-object v5, v1, LX2/Q;->a:Lv0/g0;

    invoke-virtual {v5}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_1e

    const/16 v44, 0x1

    goto :goto_14

    :cond_1e
    const/16 v44, 0x0

    :goto_14
    invoke-static/range {v44 .. v44}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {v5, v9}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v5

    move-object/from16 v30, v0

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_1f

    const/high16 v22, 0x3f800000    # 1.0f

    div-float v0, v14, v22

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_15

    :cond_1f
    const/high16 v22, 0x3f800000    # 1.0f

    :goto_15
    move-object/from16 v37, v0

    check-cast v37, Lv0/Y;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_20

    const-wide/16 v31, 0x0

    invoke-static/range {v31 .. v32}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    move-object/from16 v39, v0

    check-cast v39, Lv0/Y;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_21

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    move-object/from16 v38, v0

    check-cast v38, Lv0/Y;

    invoke-static/range {p0 .. p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v9, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v31

    move-object/from16 v32, v5

    and-int/lit8 v5, v4, 0xe

    move-object/from16 v33, v0

    const/4 v0, 0x4

    if-ne v5, v0, :cond_22

    const/4 v0, 0x1

    goto :goto_16

    :cond_22
    const/4 v0, 0x0

    :goto_16
    or-int v0, v31, v0

    move/from16 v31, v5

    and-int/lit8 v5, v4, 0x70

    move/from16 v34, v4

    const/16 v4, 0x20

    if-ne v5, v4, :cond_23

    const/16 v16, 0x1

    goto :goto_17

    :cond_23
    const/16 v16, 0x0

    :goto_17
    or-int v0, v0, v16

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v0, :cond_25

    if-ne v4, v3, :cond_24

    goto :goto_18

    :cond_24
    move-object/from16 v51, p8

    move-object/from16 v45, p9

    move-object/from16 v48, v1

    move-object/from16 p9, v2

    move-object/from16 v50, v3

    move/from16 v55, v5

    move-object/from16 v18, v6

    move/from16 v16, v22

    move-object/from16 v49, v28

    move/from16 v52, v29

    move-object/from16 v46, v30

    move/from16 v54, v31

    move-object/from16 v53, v32

    move-object/from16 v47, v33

    move/from16 v14, v34

    const/4 v7, 0x0

    goto :goto_19

    :cond_25
    :goto_18
    new-instance v4, LX2/g0;

    const/16 v35, 0x0

    move-object/from16 v45, p9

    move-object/from16 v46, v30

    move-object/from16 v47, v33

    move-object v0, v4

    move-object/from16 v48, v1

    move-object v1, v2

    move-object/from16 p9, v2

    move-object/from16 v49, v28

    move/from16 v2, p0

    move-object/from16 v50, v3

    move-object/from16 v3, v41

    move-object/from16 v18, v6

    move/from16 v16, v22

    move/from16 v14, v34

    move-object v6, v4

    move-object/from16 v4, v37

    move-object/from16 v51, p8

    move/from16 v55, v5

    move/from16 v52, v29

    move/from16 v54, v31

    move-object/from16 v53, v32

    const/4 v7, 0x0

    move-object/from16 v5, v35

    invoke-direct/range {v0 .. v5}, LX2/g0;-><init>(LR/c;FLv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v9, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v6

    :goto_19
    check-cast v4, LK4/e;

    move-object/from16 v0, v47

    invoke-static {v4, v0, v9}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v41 .. v41}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_27

    if-eqz v44, :cond_26

    goto :goto_1a

    :cond_26
    sget-wide v0, LO0/u;->c:J

    goto :goto_1b

    :cond_27
    :goto_1a
    sget-wide v0, LO2/a;->g:J

    :goto_1b
    const/16 v2, 0xa0

    const/4 v3, 0x6

    const/4 v6, 0x0

    invoke-static {v2, v6, v7, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/16 v5, 0x1b0

    const-string v3, "spinColor"

    move-object/from16 v4, p10

    invoke-static/range {v0 .. v5}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v20

    sget v0, LX2/s0;->a:F

    move-object/from16 v1, v45

    invoke-interface {v1, v0}, LD1/c;->o0(F)F

    move-result v7

    invoke-interface/range {v41 .. v41}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual/range {p9 .. p9}, LR/c;->f()Z

    move-result v0

    if-nez v0, :cond_28

    const/16 v22, 0x1

    goto :goto_1c

    :cond_28
    move/from16 v22, v6

    :goto_1c
    const/16 v0, 0x24

    int-to-float v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, v1, v2, v12}, Landroidx/compose/foundation/layout/c;->g(FFILH0/q;)LH0/q;

    move-result-object v26

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v5, v50

    if-ne v0, v5, :cond_29

    new-instance v0, LW/i;

    invoke-direct {v0}, LW/i;-><init>()V

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    move-object/from16 v27, v0

    check-cast v27, LW/i;

    move-object/from16 v4, v53

    invoke-virtual {v9, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v3, v51

    invoke-virtual {v9, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v2, v48

    invoke-virtual {v9, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v1, v46

    invoke-virtual {v9, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v28

    or-int v0, v0, v28

    const/high16 v28, 0x70000

    and-int v6, v14, v28

    const/high16 v1, 0x20000

    if-ne v6, v1, :cond_2a

    const/4 v1, 0x1

    goto :goto_1d

    :cond_2a
    const/4 v1, 0x0

    :goto_1d
    or-int/2addr v0, v1

    move/from16 v1, v54

    const/4 v6, 0x4

    if-ne v1, v6, :cond_2b

    const/4 v1, 0x1

    goto :goto_1e

    :cond_2b
    const/4 v1, 0x0

    :goto_1e
    or-int/2addr v0, v1

    const v17, 0xe000

    and-int v1, v14, v17

    const/16 v6, 0x4000

    if-ne v1, v6, :cond_2c

    const/4 v1, 0x1

    goto :goto_1f

    :cond_2c
    const/4 v1, 0x0

    :goto_1f
    or-int/2addr v0, v1

    and-int/lit16 v1, v14, 0x380

    const/16 v6, 0x100

    if-ne v1, v6, :cond_2d

    const/4 v1, 0x1

    goto :goto_20

    :cond_2d
    const/4 v1, 0x0

    :goto_20
    or-int/2addr v0, v1

    and-int/lit16 v1, v14, 0x1c00

    const/16 v6, 0x800

    if-ne v1, v6, :cond_2e

    const/4 v1, 0x1

    goto :goto_21

    :cond_2e
    const/4 v1, 0x0

    :goto_21
    or-int/2addr v0, v1

    move-object/from16 v6, v49

    invoke-virtual {v9, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v1, p9

    invoke-virtual {v9, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    or-int v0, v0, v19

    move/from16 p7, v14

    move/from16 p8, v15

    move/from16 v15, v55

    const/16 v14, 0x20

    if-ne v15, v14, :cond_2f

    const/16 v19, 0x1

    goto :goto_22

    :cond_2f
    const/16 v19, 0x0

    :goto_22
    or-int v0, v0, v19

    invoke-virtual {v9, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v19

    or-int v0, v0, v19

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v0, :cond_31

    if-ne v14, v5, :cond_30

    goto :goto_23

    :cond_30
    move-object/from16 p9, v1

    move-object/from16 v45, v2

    move-object/from16 v53, v4

    move-object/from16 v56, v5

    move-object/from16 v49, v6

    move/from16 v58, v7

    move-object/from16 v46, v12

    move/from16 v55, v15

    move-object/from16 v57, v18

    move-object/from16 v18, v8

    move-object v15, v9

    goto :goto_24

    :cond_31
    :goto_23
    new-instance v14, LX2/c0;

    move-object v0, v14

    move-object/from16 p9, v1

    move-object/from16 v19, v46

    move-object v1, v2

    move-object/from16 v45, v2

    move-object/from16 v2, v19

    move-object/from16 v19, v3

    move-object/from16 v3, p4

    move-object/from16 v53, v4

    move/from16 v4, p0

    move-object/from16 v56, v5

    move/from16 v5, p3

    move-object/from16 v49, v6

    move-object/from16 v57, v18

    const/16 v18, 0x0

    move-object/from16 v6, v53

    move/from16 v58, v7

    move-object/from16 v7, v19

    move-object/from16 v18, v8

    move/from16 v8, p1

    move/from16 v55, v15

    move-object v15, v9

    move/from16 v9, p2

    move-object/from16 v10, v49

    move-object/from16 v11, p9

    move-object/from16 v46, v12

    move-object/from16 v12, v37

    move-object/from16 v13, v18

    invoke-direct/range {v0 .. v13}, LX2/c0;-><init>(LX2/Q;Ljava/lang/Object;LK4/c;FZLv0/Y;Lv0/Y;FFLU4/w;LR/c;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v15, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_24
    move-object/from16 v31, v14

    check-cast v31, LK4/a;

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v28, 0x0

    const/16 v32, 0x1c

    invoke-static/range {v26 .. v32}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v0

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object/from16 v2, v53

    invoke-virtual {v15, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    move-object/from16 v4, p9

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v3, v5

    move-object/from16 v5, v49

    invoke-virtual {v15, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v3, v6

    move/from16 v6, v52

    invoke-virtual {v15, v6}, Lv0/r;->c(F)Z

    move-result v7

    or-int/2addr v3, v7

    move/from16 v7, p8

    invoke-virtual {v15, v7}, Lv0/r;->c(F)Z

    move-result v8

    or-int/2addr v3, v8

    move/from16 v9, v55

    const/16 v8, 0x20

    if-ne v9, v8, :cond_32

    const/4 v12, 0x1

    goto :goto_25

    :cond_32
    const/4 v12, 0x0

    :goto_25
    or-int/2addr v3, v12

    and-int/lit8 v8, v24, 0xe

    const/4 v10, 0x4

    if-ne v8, v10, :cond_33

    const/4 v12, 0x1

    goto :goto_26

    :cond_33
    const/4 v12, 0x0

    :goto_26
    or-int/2addr v3, v12

    move-object/from16 v8, v57

    invoke-virtual {v15, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v3, v10

    const/high16 v10, 0x70000000

    and-int v10, p7, v10

    const/high16 v11, 0x20000000

    if-ne v10, v11, :cond_34

    const/4 v12, 0x1

    goto :goto_27

    :cond_34
    const/4 v12, 0x0

    :goto_27
    or-int/2addr v3, v12

    move-object/from16 v10, v18

    invoke-virtual {v15, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v3, v11

    move/from16 v11, v58

    invoke-virtual {v15, v11}, Lv0/r;->c(F)Z

    move-result v12

    or-int/2addr v3, v12

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v3, :cond_35

    move-object/from16 v3, v56

    if-ne v12, v3, :cond_36

    :cond_35
    new-instance v12, LX2/q0;

    move-object/from16 v27, v12

    move-object/from16 v28, v4

    move-object/from16 v29, v5

    move/from16 v30, v11

    move-object/from16 v31, v2

    move/from16 v32, v6

    move/from16 v33, v7

    move-object/from16 v34, v43

    move-object/from16 v35, v8

    move-object/from16 v36, v42

    move-object/from16 v40, v10

    invoke-direct/range {v27 .. v41}, LX2/q0;-><init>(LR/c;LU4/w;FLv0/Y;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v15, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_36
    check-cast v12, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v1, v12}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->L:LH0/h;

    const/4 v8, 0x0

    invoke-static {v1, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v2, v15, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p10 .. p10}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->d0()V

    iget-boolean v10, v15, Lv0/r;->S:Z

    if-eqz v10, :cond_37

    invoke-virtual {v15, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_28

    :cond_37
    invoke-virtual/range {p10 .. p10}, Lv0/r;->n0()V

    :goto_28
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_38

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39

    :cond_38
    invoke-static {v2, v15, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_39
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v44, :cond_3a

    const v0, 0x55873906

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {v45 .. v45}, LX2/Q;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15, v8}, LX2/P;->a(Ljava/lang/String;Lv0/r;I)V

    invoke-virtual {v15, v8}, Lv0/r;->p(Z)V

    move-object/from16 v10, p4

    :goto_29
    const/4 v0, 0x1

    goto/16 :goto_2a

    :cond_3a
    if-eqz v22, :cond_3b

    const v0, 0x5b622406

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-static/range {p0 .. p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    move-object/from16 v10, p4

    invoke-interface {v10, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Ljava/lang/String;

    sget-object v36, LO2/b;->b:Lr1/N;

    invoke-interface/range {v20 .. v20}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v0, v0, LO0/u;->a:J

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v17, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v29, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v34, 0x0

    const v39, 0x180c00

    const v40, 0xdffa

    move-wide/from16 v18, v0

    move-object/from16 v37, p10

    invoke-static/range {v16 .. v40}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v15, v8}, Lv0/r;->p(Z)V

    goto :goto_29

    :cond_3b
    move-object/from16 v10, p4

    const v0, 0x55875847

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v4}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface/range {v20 .. v20}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LO0/u;

    iget-wide v4, v1, LO0/u;->a:J

    shr-int/lit8 v1, p7, 0x3

    and-int v1, v1, v17

    or-int/2addr v9, v1

    move v1, v6

    move v2, v7

    move-object/from16 v3, p4

    move-object/from16 v6, p10

    move v7, v9

    invoke-static/range {v0 .. v7}, LX2/s0;->a(FFFLK4/c;JLv0/r;I)V

    invoke-virtual {v15, v8}, Lv0/r;->p(Z)V

    goto :goto_29

    :goto_2a
    invoke-virtual {v15, v0}, Lv0/r;->p(Z)V

    move-object/from16 v9, v42

    move-object/from16 v8, v46

    goto :goto_2b

    :cond_3c
    move-object/from16 v10, p4

    move-object v15, v9

    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move-object/from16 v8, p7

    move-object v9, v0

    move-object/from16 v43, v6

    :goto_2b
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v14

    if-eqz v14, :cond_3d

    new-instance v15, LX2/d0;

    move-object v0, v15

    move/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v10, v43

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, LX2/d0;-><init>(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;III)V

    iput-object v15, v14, Lv0/p0;->d:LK4/e;

    :cond_3d
    return-void
.end method

.method public static final c(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;)V
    .locals 16

    move-object/from16 v0, p5

    move-object/from16 v1, p6

    move-object/from16 v2, p9

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-virtual/range {p0 .. p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    invoke-static {v6}, LM4/a;->f(F)I

    move-result v6

    invoke-static/range {p1 .. p1}, LM4/a;->f(F)I

    move-result v7

    invoke-static/range {p2 .. p2}, LM4/a;->f(F)I

    move-result v8

    invoke-static {v6, v7, v8}, LO3/y3;->e(III)I

    move-result v6

    invoke-interface/range {p7 .. p7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    if-eq v6, v7, :cond_9

    invoke-interface/range {p7 .. p7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, p3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v9, p7

    invoke-interface {v9, v8}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    invoke-interface/range {p8 .. p8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v10, :cond_0

    const-wide/32 v10, 0x8583b00

    goto :goto_0

    :cond_0
    const-wide/32 v10, 0x55d4a80

    :goto_0
    if-eqz p4, :cond_1

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Float;->floatValue()F

    move-result v12

    cmpg-float v7, v7, v12

    if-gez v7, :cond_1

    int-to-float v7, v6

    mul-float v7, v7, p3

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Float;->floatValue()F

    move-result v12

    cmpl-float v7, v7, v12

    if-ltz v7, :cond_1

    invoke-virtual/range {p5 .. p5}, LL2/j;->g()V

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_5

    :cond_1
    invoke-interface/range {p9 .. p9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    sub-long v12, v8, v12

    cmp-long v7, v12, v10

    if-lez v7, :cond_8

    if-eqz v1, :cond_7

    int-to-float v7, v6

    mul-float v7, v7, p3

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-interface {v1, v7}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-object v7, v0, LL2/j;->b:Landroid/os/Vibrator;

    if-eqz v7, :cond_6

    iget-boolean v10, v0, LL2/j;->c:Z

    if-eqz v10, :cond_6

    invoke-virtual {v7}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result v10

    if-nez v10, :cond_2

    goto :goto_3

    :cond_2
    const/4 v0, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v10}, LO3/y3;->d(FFF)F

    move-result v0

    const/16 v1, 0x3c

    int-to-float v1, v1

    const/16 v10, 0xc3

    int-to-float v10, v10

    mul-float/2addr v10, v0

    add-float/2addr v10, v1

    float-to-int v1, v10

    const/16 v10, 0xff

    invoke-static {v1, v5, v10}, LO3/y3;->e(III)I

    move-result v1

    const/4 v10, 0x6

    int-to-float v10, v10

    const/16 v11, 0x1a

    int-to-float v11, v11

    mul-float/2addr v11, v0

    add-float/2addr v11, v10

    float-to-long v10, v11

    const/high16 v12, 0x3e800000    # 0.25f

    cmpg-float v0, v0, v12

    if-gez v0, :cond_3

    invoke-static {v10, v11, v1}, Landroid/os/VibrationEffect;->createOneShot(JI)Landroid/os/VibrationEffect;

    move-result-object v0

    goto :goto_2

    :cond_3
    int-to-long v12, v4

    div-long v12, v10, v12

    const-wide/16 v14, 0x6

    cmp-long v0, v12, v14

    if-gez v0, :cond_4

    move-wide v12, v14

    :cond_4
    const/4 v0, 0x4

    new-array v0, v0, [J

    const-wide/16 v14, 0x0

    aput-wide v14, v0, v3

    aput-wide v10, v0, v5

    const-wide/16 v10, 0xa

    aput-wide v10, v0, v4

    const/4 v4, 0x3

    aput-wide v12, v0, v4

    int-to-float v4, v1

    const v10, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v10

    float-to-int v4, v4

    if-ge v4, v5, :cond_5

    goto :goto_1

    :cond_5
    move v5, v4

    :goto_1
    filled-new-array {v3, v1, v3, v5}, [I

    move-result-object v1

    const/4 v3, -0x1

    invoke-static {v0, v1, v3}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object v0

    :goto_2
    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v7, v0}, LL2/j;->h(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    goto :goto_4

    :cond_6
    :goto_3
    invoke-virtual/range {p5 .. p5}, LL2/j;->d()V

    goto :goto_4

    :cond_7
    invoke-virtual/range {p5 .. p5}, LL2/j;->d()V

    :goto_4
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_8
    :goto_5
    invoke-interface/range {p10 .. p10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/c;

    int-to-float v1, v6

    mul-float v1, v1, p3

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-interface {v0, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public static final d(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LD4/c;)Ljava/lang/Object;
    .locals 20

    move/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v0, p11

    instance-of v1, v0, LX2/r0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, LX2/r0;

    iget v2, v1, LX2/r0;->X:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, LX2/r0;->X:I

    :goto_0
    move-object v14, v1

    goto :goto_1

    :cond_0
    new-instance v1, LX2/r0;

    invoke-direct {v1, v0}, LD4/c;-><init>(LB4/d;)V

    goto :goto_0

    :goto_1
    iget-object v0, v14, LX2/r0;->W:Ljava/lang/Object;

    sget-object v15, LC4/a;->I:LC4/a;

    iget v1, v14, LX2/r0;->X:I

    const/4 v11, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v11, :cond_1

    iget v1, v14, LX2/r0;->V:F

    iget v2, v14, LX2/r0;->U:F

    iget v3, v14, LX2/r0;->T:F

    iget-object v4, v14, LX2/r0;->S:Lv0/T0;

    iget-object v5, v14, LX2/r0;->R:Lv0/Y;

    iget-object v6, v14, LX2/r0;->Q:Lv0/Y;

    iget-object v7, v14, LX2/r0;->P:Lv0/Y;

    iget-object v8, v14, LX2/r0;->O:LK4/c;

    iget-object v9, v14, LX2/r0;->N:LL2/j;

    iget-object v10, v14, LX2/r0;->M:Ljava/lang/Float;

    iget-object v11, v14, LX2/r0;->L:LR/c;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move v13, v2

    move v12, v3

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0, v12, v13}, LO3/y3;->d(FFF)F

    move-result v0

    invoke-virtual/range {p0 .. p0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    sub-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    new-instance v10, Ljava/lang/Float;

    invoke-direct {v10, v0}, Ljava/lang/Float;-><init>(F)V

    const/high16 v0, 0x43a00000    # 320.0f

    const/4 v1, 0x4

    const v2, 0x3f59999a    # 0.85f

    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v16

    new-instance v17, LX2/f0;

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v18, v10

    move-object/from16 v10, p9

    move-object/from16 p11, v15

    move v15, v11

    move-object/from16 v11, p10

    invoke-direct/range {v0 .. v11}, LX2/f0;-><init>(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    move-object/from16 v0, p0

    iput-object v0, v14, LX2/r0;->L:LR/c;

    move-object/from16 v1, p4

    iput-object v1, v14, LX2/r0;->M:Ljava/lang/Float;

    move-object/from16 v9, p5

    iput-object v9, v14, LX2/r0;->N:LL2/j;

    move-object/from16 v10, p6

    iput-object v10, v14, LX2/r0;->O:LK4/c;

    move-object/from16 v11, p7

    iput-object v11, v14, LX2/r0;->P:Lv0/Y;

    move-object/from16 v8, p8

    iput-object v8, v14, LX2/r0;->Q:Lv0/Y;

    move-object/from16 v7, p9

    iput-object v7, v14, LX2/r0;->R:Lv0/Y;

    move-object/from16 v6, p10

    iput-object v6, v14, LX2/r0;->S:Lv0/T0;

    iput v12, v14, LX2/r0;->T:F

    iput v13, v14, LX2/r0;->U:F

    move/from16 v5, p3

    iput v5, v14, LX2/r0;->V:F

    iput v15, v14, LX2/r0;->X:I

    const/4 v15, 0x4

    const/16 v19, 0x0

    move-object/from16 v2, p0

    move-object/from16 v3, v18

    move-object/from16 v4, v16

    move-object/from16 v5, v19

    move-object/from16 v6, v17

    move-object v7, v14

    move v8, v15

    invoke-static/range {v2 .. v8}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v3, p11

    if-ne v2, v3, :cond_4

    move-object v15, v3

    goto :goto_3

    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v9, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    :cond_4
    move-object/from16 v6, p8

    move-object/from16 v5, p9

    move-object/from16 v4, p10

    move-object v8, v10

    move-object v7, v11

    move-object v11, v0

    move-object v10, v1

    move/from16 v1, p3

    :goto_2
    move-object/from16 p0, v11

    move/from16 p1, v12

    move/from16 p2, v13

    move/from16 p3, v1

    move-object/from16 p4, v10

    move-object/from16 p5, v9

    move-object/from16 p6, v8

    move-object/from16 p7, v7

    move-object/from16 p8, v6

    move-object/from16 p9, v5

    move-object/from16 p10, v4

    invoke-static/range {p0 .. p10}, LX2/s0;->c(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;)V

    sget-object v15, Lx4/n;->a:Lx4/n;

    :goto_3
    return-object v15
.end method
