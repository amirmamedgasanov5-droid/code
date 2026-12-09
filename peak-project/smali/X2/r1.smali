.class public abstract LX2/r1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LO2/a;->m:I

    sget-wide v0, LO2/a;->j:J

    sput-wide v0, LX2/r1;->a:J

    return-void
.end method

.method public static final a(FLY2/i;LY2/g;LX2/U;LK4/a;Lv0/r;I)V
    .locals 25

    move/from16 v1, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    move-object/from16 v0, p5

    move/from16 v15, p6

    const v2, -0x645845fd

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v15, 0x6

    const/4 v3, 0x4

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->c(F)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v15

    goto :goto_1

    :cond_1
    move v2, v15

    :goto_1
    and-int/lit8 v4, v15, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    :cond_3
    and-int/lit16 v4, v15, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v2, v4

    :cond_5
    and-int/lit16 v4, v15, 0xc00

    if-nez v4, :cond_7

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v2, v4

    :cond_7
    and-int/lit16 v4, v15, 0x6000

    move-object/from16 v14, p4

    if-nez v4, :cond_9

    invoke-virtual {v0, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x4000

    goto :goto_5

    :cond_8
    const/16 v4, 0x2000

    :goto_5
    or-int/2addr v2, v4

    :cond_9
    and-int/lit16 v4, v2, 0x2493

    const/16 v7, 0x2492

    const/4 v8, 0x0

    if-eq v4, v7, :cond_a

    const/4 v4, 0x1

    goto :goto_6

    :cond_a
    move v4, v8

    :goto_6
    and-int/lit8 v7, v2, 0x1

    invoke-virtual {v0, v7, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_f

    sget-object v4, Lv0/n;->a:Lv0/U;

    invoke-static/range {p5 .. p5}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v7

    iget-object v12, v10, LY2/g;->c:Ljava/util/List;

    iget-object v13, v10, LY2/g;->b:Ljava/lang/String;

    invoke-virtual {v11, v13, v12}, LX2/U;->b(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v12

    sget-object v13, LX2/P;->a:Lv0/B;

    invoke-virtual {v0, v13}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LX2/Q;

    invoke-virtual {v13}, LX2/Q;->d()Z

    move-result v13

    if-eqz v13, :cond_b

    sget v13, LX2/P;->d:F

    goto :goto_7

    :cond_b
    int-to-float v13, v8

    :goto_7
    const/high16 v6, 0x43d20000    # 420.0f

    const/4 v8, 0x0

    const v5, 0x3f666666    # 0.9f

    invoke-static {v5, v6, v8, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    const-string v5, "keypadPad"

    invoke-static {v13, v3, v5, v0}, LR/g;->a(FLR/z;Ljava/lang/String;Lv0/r;)Lv0/T0;

    move-result-object v3

    sget-object v13, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v5, 0x14

    int-to-float v5, v5

    const/16 v6, 0x8c

    int-to-float v6, v6

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LD1/f;

    iget v3, v3, LD1/f;->I:F

    add-float/2addr v6, v3

    new-instance v8, LY/c0;

    invoke-direct {v8, v5, v1, v5, v6}, LY/c0;-><init>(FFFF)V

    const/16 v3, 0x9

    int-to-float v3, v3

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v19

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    const v5, 0xe000

    and-int/2addr v2, v5

    const/16 v5, 0x4000

    if-ne v2, v5, :cond_c

    const/4 v6, 0x1

    goto :goto_8

    :cond_c
    const/4 v6, 0x0

    :goto_8
    or-int v2, v3, v6

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_e

    if-ne v3, v4, :cond_d

    goto :goto_9

    :cond_d
    move-object/from16 v16, v8

    goto :goto_a

    :cond_e
    :goto_9
    new-instance v6, LP2/K;

    move-object v2, v6

    move-object/from16 v3, p2

    move-object/from16 v4, p1

    move-object/from16 v5, p4

    move-object v1, v6

    move-object v6, v12

    move-object/from16 v16, v8

    move-object/from16 v8, p3

    invoke-direct/range {v2 .. v8}, LP2/K;-><init>(LY2/g;LY2/i;LK4/a;Ljava/util/ArrayList;LL2/j;LX2/U;)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v3, v1

    :goto_a
    move-object/from16 v21, v3

    check-cast v21, LK4/c;

    const/4 v1, 0x0

    const/16 v20, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v23, 0x6006

    const/16 v24, 0x1ea

    move-object v12, v13

    move-object v13, v2

    move-object/from16 v14, v16

    move v15, v3

    move-object/from16 v16, v19

    move/from16 v19, v1

    move-object/from16 v22, p5

    invoke-static/range {v12 .. v24}, LO3/n4;->a(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;Lv0/r;II)V

    goto :goto_b

    :cond_f
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_b
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_10

    new-instance v8, LN2/r;

    move-object v0, v8

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LN2/r;-><init>(FLY2/i;LY2/g;LX2/U;LK4/a;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final b(LK4/a;Lv0/r;I)V
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    const-string v1, "progress"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x567b19d4

    invoke-virtual {v3, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v4, 0x6

    const/4 v2, 0x2

    const/4 v14, 0x4

    if-nez v1, :cond_1

    invoke-virtual {v3, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v14

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v4

    move/from16 v26, v1

    goto :goto_1

    :cond_1
    move/from16 v26, v4

    :goto_1
    and-int/lit8 v1, v26, 0x3

    const/4 v15, 0x1

    const/4 v13, 0x0

    if-eq v1, v2, :cond_2

    move v1, v15

    goto :goto_2

    :cond_2
    move v1, v13

    :goto_2
    and-int/lit8 v2, v26, 0x1

    invoke-virtual {v3, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_c

    const/16 v1, 0x58

    int-to-float v1, v1

    invoke-static {v1}, Le0/g;->b(F)Le0/f;

    move-result-object v1

    sget-object v12, LH0/n;->a:LH0/n;

    const/16 v2, 0x61

    int-to-float v2, v2

    const/16 v5, 0x1f

    int-to-float v5, v5

    invoke-static {v12, v2, v5}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static {v2, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v5, LO2/a;->e:J

    sget-object v10, LO0/q;->a:LO0/L;

    invoke-static {v1, v5, v6, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v5, v3, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v7, v3, Lv0/r;->S:Z

    if-eqz v7, :cond_3

    invoke-virtual {v3, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v6, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v3, Lv0/r;->S:Z

    if-nez v2, :cond_4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    invoke-static {v5, v3, v5, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v13, Lg1/j;->d:Lg1/h;

    invoke-static {v13, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v27, LO2/b;->a:Lr1/N;

    sget-wide v21, LO0/u;->c:J

    const-wide/high16 v1, 0x4023000000000000L    # 9.5

    double-to-float v5, v1

    const/16 v1, 0x8

    int-to-float v1, v1

    invoke-static {v12, v5, v1}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x1b6

    const-string v17, "hold to finish"

    move/from16 v28, v1

    move-object/from16 v1, v17

    const-wide/16 v17, 0x0

    move/from16 v30, v5

    move-object/from16 v29, v6

    move-wide/from16 v5, v17

    const/16 v17, 0x0

    move-object/from16 v31, v7

    move-object/from16 v7, v17

    move-object/from16 v32, v8

    move-object/from16 v8, v17

    move-object/from16 v33, v9

    move-object/from16 v9, v17

    const-wide/16 v17, 0x0

    move-object/from16 v34, v10

    move-object/from16 v35, v11

    move-wide/from16 v10, v17

    const/16 v17, 0x0

    move-object/from16 v36, v12

    move-object/from16 v12, v17

    move-object/from16 v37, v13

    move-object/from16 v13, v17

    const-wide/16 v16, 0x0

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-wide/from16 v3, v21

    move-object/from16 v21, v27

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/high16 v1, 0x3f800000    # 1.0f

    move-object/from16 v2, v36

    invoke-static {v2, v1}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    and-int/lit8 v3, v26, 0xe

    const/4 v4, 0x4

    if-ne v3, v4, :cond_6

    const/4 v15, 0x1

    goto :goto_4

    :cond_6
    const/4 v15, 0x0

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v15, :cond_8

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_7

    goto :goto_5

    :cond_7
    move-object/from16 v4, p1

    goto :goto_6

    :cond_8
    :goto_5
    new-instance v3, LM2/a;

    const/4 v4, 0x6

    invoke-direct {v3, v0, v4}, LM2/a;-><init>(LK4/a;I)V

    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_6
    check-cast v3, LK4/c;

    invoke-static {v1, v3}, Landroidx/compose/ui/draw/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-wide v5, LO2/a;->g:J

    move-object/from16 v3, v34

    invoke-static {v1, v5, v6, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    move-object/from16 v5, v35

    const/4 v3, 0x0

    invoke-static {v5, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v5, v4, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v7, v4, Lv0/r;->S:Z

    if-eqz v7, :cond_9

    move-object/from16 v7, v33

    invoke-virtual {v4, v7}, Lv0/r;->k(LK4/a;)V

    :goto_7
    move-object/from16 v7, v32

    goto :goto_8

    :cond_9
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_7

    :goto_8
    invoke-static {v7, v3, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v3, v31

    invoke-static {v3, v6, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v4, Lv0/r;->S:Z

    if-nez v3, :cond_a

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v3, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    :cond_a
    move-object/from16 v3, v29

    goto :goto_a

    :cond_b
    :goto_9
    move-object/from16 v3, v37

    goto :goto_b

    :goto_a
    invoke-static {v5, v4, v5, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_9

    :goto_b
    invoke-static {v3, v1, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v21, LO0/u;->b:J

    move/from16 v3, v28

    move/from16 v1, v30

    invoke-static {v2, v1, v3}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v20, 0x0

    const/16 v23, 0x1b6

    const-string v1, "hold to finish"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfff8

    move-wide/from16 v3, v21

    move-object/from16 v21, v27

    move-object/from16 v22, p1

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v1, p1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_c
    move-object v1, v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_d

    new-instance v2, LR2/u;

    const/4 v3, 0x7

    move/from16 v4, p2

    invoke-direct {v2, v0, v4, v3}, LR2/u;-><init>(LK4/a;II)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final c(Ljava/lang/String;JLK4/a;Lv0/r;I)V
    .locals 30

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v2, p5

    const v1, 0x6393c099

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v3, v2

    :goto_1
    and-int/lit8 v5, v2, 0x30

    const/16 v6, 0x10

    move-wide/from16 v7, p1

    if-nez v5, :cond_3

    invoke-virtual {v0, v7, v8}, Lv0/r;->e(J)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    move v5, v6

    :goto_2
    or-int/2addr v3, v5

    :cond_3
    and-int/lit16 v5, v2, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v3, v5

    :cond_5
    and-int/lit16 v5, v3, 0x93

    const/16 v9, 0x92

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eq v5, v9, :cond_6

    move v5, v11

    goto :goto_4

    :cond_6
    move v5, v10

    :goto_4
    and-int/lit8 v9, v3, 0x1

    invoke-virtual {v0, v9, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_7

    sget-object v25, LO2/b;->f:Lr1/N;

    sget-object v5, LH0/n;->a:LH0/n;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v5, v9}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v5

    sget-object v9, LL2/g;->J:LL2/g;

    invoke-static {v5, v10, v9, v4, v11}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v5

    int-to-float v6, v6

    const/16 v9, 0x11

    int-to-float v9, v9

    invoke-static {v5, v6, v9}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v6

    and-int/lit8 v5, v3, 0xe

    shl-int/lit8 v3, v3, 0x3

    and-int/lit16 v3, v3, 0x380

    or-int v27, v5, v3

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v28, 0x180000

    const v29, 0xfff8

    move-object/from16 v5, p0

    move-wide/from16 v7, p1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    goto :goto_5

    :cond_7
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_8

    new-instance v7, LX2/T0;

    move-object v0, v7

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LX2/T0;-><init>(Ljava/lang/String;JLK4/a;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final d(ILY2/h;LX2/T;LK4/e;LK4/a;LK4/a;FLH0/q;Lv0/r;I)V
    .locals 60

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v0, p8

    move/from16 v6, p9

    const v9, -0x7de3685a

    invoke-virtual {v0, v9}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v9, v6, 0x6

    if-nez v9, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->d(I)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v9, 0x4

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    :goto_0
    or-int/2addr v9, v6

    goto :goto_1

    :cond_1
    move v9, v6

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
    or-int/2addr v9, v10

    :cond_3
    and-int/lit16 v10, v6, 0x180

    if-nez v10, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    const/16 v10, 0x100

    goto :goto_3

    :cond_4
    const/16 v10, 0x80

    :goto_3
    or-int/2addr v9, v10

    :cond_5
    and-int/lit16 v10, v6, 0xc00

    if-nez v10, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const/16 v10, 0x800

    goto :goto_4

    :cond_6
    const/16 v10, 0x400

    :goto_4
    or-int/2addr v9, v10

    :cond_7
    and-int/lit16 v10, v6, 0x6000

    if-nez v10, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    const/16 v10, 0x4000

    goto :goto_5

    :cond_8
    const/16 v10, 0x2000

    :goto_5
    or-int/2addr v9, v10

    :cond_9
    const/high16 v10, 0x30000

    and-int/2addr v10, v6

    move-object/from16 v14, p5

    if-nez v10, :cond_b

    invoke-virtual {v0, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    const/high16 v10, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v10, 0x10000

    :goto_6
    or-int/2addr v9, v10

    :cond_b
    const/high16 v10, 0x180000

    and-int/2addr v10, v6

    if-nez v10, :cond_d

    invoke-virtual {v0, v7}, Lv0/r;->c(F)Z

    move-result v10

    if-eqz v10, :cond_c

    const/high16 v10, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v10, 0x80000

    :goto_7
    or-int/2addr v9, v10

    :cond_d
    const/high16 v10, 0xc00000

    and-int/2addr v10, v6

    if-nez v10, :cond_f

    invoke-virtual {v0, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_e

    const/high16 v10, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v10, 0x400000

    :goto_8
    or-int/2addr v9, v10

    :cond_f
    const v10, 0x492493

    and-int/2addr v10, v9

    const v11, 0x492492

    if-eq v10, v11, :cond_10

    const/4 v10, 0x1

    goto :goto_9

    :cond_10
    const/4 v10, 0x0

    :goto_9
    and-int/lit8 v11, v9, 0x1

    invoke-virtual {v0, v11, v10}, Lv0/r;->R(IZ)Z

    move-result v10

    if-eqz v10, :cond_3e

    sget-object v10, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v0, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LD1/c;

    const/16 v11, 0x30

    int-to-float v12, v11

    invoke-interface {v10, v12}, LD1/c;->o0(F)F

    move-result v12

    const/16 v11, 0x48

    int-to-float v11, v11

    invoke-interface {v10, v11}, LD1/c;->o0(F)F

    move-result v11

    const/16 v15, 0x28

    int-to-float v15, v15

    invoke-interface {v10, v15}, LD1/c;->o0(F)F

    move-result v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    sget-object v14, Lv0/n;->a:Lv0/U;

    const/16 v34, 0x0

    if-ne v15, v14, :cond_11

    invoke-static/range {v34 .. v34}, LR/d;->a(F)LR/c;

    move-result-object v15

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v15, LR/c;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v14, :cond_12

    invoke-static/range {p8 .. p8}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v13

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v13, LU4/w;

    invoke-static/range {p8 .. p8}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v6

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v14, :cond_13

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v5, Lv0/Y;

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v18

    or-int v17, v17, v18

    invoke-virtual {v0, v11}, Lv0/r;->c(F)Z

    move-result v18

    or-int v17, v17, v18

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    or-int v17, v17, v18

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v17, :cond_14

    if-ne v3, v14, :cond_15

    :cond_14
    new-instance v3, LX2/Q0;

    invoke-direct {v3, v15, v12, v11, v13}, LX2/Q0;-><init>(LR/c;FFLU4/w;)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v3, LK4/c;

    invoke-static {v3, v0}, LV/V;->b(LK4/c;Lv0/r;)LV/a0;

    move-result-object v36

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_16

    new-instance v3, LW/i;

    invoke-direct {v3}, LW/i;-><init>()V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v3, LW/i;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v11}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v11

    const/16 v8, 0x24

    int-to-float v8, v8

    invoke-static {v11, v8}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v35

    sget-object v37, LV/v0;->J:LV/v0;

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v0, v10}, Lv0/r;->c(F)Z

    move-result v17

    or-int v11, v11, v17

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v11, v11, v17

    const/high16 v17, 0x70000

    move-object/from16 v32, v13

    and-int v13, v9, v17

    move/from16 v45, v9

    const/high16 v9, 0x20000

    if-ne v13, v9, :cond_17

    const/4 v9, 0x1

    goto :goto_a

    :cond_17
    const/4 v9, 0x0

    :goto_a
    or-int/2addr v9, v11

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v9, v11

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_18

    if-ne v11, v14, :cond_19

    :cond_18
    new-instance v11, LX2/b1;

    const/16 v23, 0x0

    move-object/from16 v16, v11

    move-object/from16 v17, v15

    move/from16 v18, v10

    move-object/from16 v19, v6

    move-object/from16 v20, p5

    move/from16 v21, v12

    move-object/from16 v22, v5

    invoke-direct/range {v16 .. v23}, LX2/b1;-><init>(LR/c;FLL2/j;LK4/a;FLv0/Y;LB4/d;)V

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object/from16 v42, v11

    check-cast v42, LK4/f;

    const/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v44, 0xbc

    invoke-static/range {v35 .. v44}, LV/V;->a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;

    move-result-object v6

    sget-object v9, LH0/c;->I:LH0/h;

    const/4 v11, 0x0

    invoke-static {v9, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v9

    move/from16 v35, v12

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    move-object/from16 v36, v3

    iget-boolean v3, v0, Lv0/r;->S:Z

    if-eqz v3, :cond_1a

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_1a
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_b
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    move-object/from16 v37, v5

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_1b

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1c

    :cond_1b
    invoke-static {v11, v0, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1c
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v6, LH0/n;->a:LH0/n;

    sget-object v11, LH0/c;->L:LH0/h;

    invoke-virtual {v5, v6, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v5

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v11, :cond_1d

    if-ne v7, v14, :cond_1e

    :cond_1d
    new-instance v7, LL2/s;

    const/16 v11, 0xb

    invoke-direct {v7, v15, v11}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v7, LK4/c;

    invoke-static {v5, v7}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    sget-object v7, LH0/c;->U:LH0/f;

    const/4 v11, 0x1

    invoke-static {v5, v7, v11}, Landroidx/compose/foundation/layout/c;->r(LH0/q;LH0/f;Z)LH0/q;

    move-result-object v5

    sget-object v7, LH0/c;->S:LH0/g;

    sget-object v11, LY/i;->a:LY/b;

    move/from16 v38, v8

    const/16 v8, 0x30

    invoke-static {v11, v7, v0, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v7

    move v8, v10

    iget-wide v10, v0, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    move/from16 v16, v8

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_1f

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_1f
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_c
    invoke-static {v3, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v0, Lv0/r;->S:Z

    if-nez v3, :cond_20

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_21

    :cond_20
    invoke-static {v10, v0, v10, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_21
    invoke-static {v4, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v2, LY2/h;->d:Z

    if-eqz v3, :cond_22

    const-string v3, "working"

    :goto_d
    move-object v9, v3

    goto :goto_e

    :cond_22
    const-string v3, "warm up"

    goto :goto_d

    :goto_e
    sget-object v3, LO2/b;->f:Lr1/N;

    sget-wide v4, LO0/u;->c:J

    const/4 v7, 0x0

    int-to-float v8, v7

    invoke-static {v6, v8}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v8

    sget-object v10, LH0/c;->W:LH0/f;

    const/4 v11, 0x1

    invoke-static {v8, v10, v11}, Landroidx/compose/foundation/layout/c;->r(LH0/q;LH0/f;Z)LH0/q;

    move-result-object v8

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    move/from16 v12, v16

    invoke-virtual {v0, v12}, Lv0/r;->c(F)Z

    move-result v13

    or-int/2addr v10, v13

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v10, :cond_23

    if-ne v13, v14, :cond_24

    :cond_23
    new-instance v13, LL2/l;

    const/16 v10, 0xa

    invoke-direct {v13, v15, v12, v10}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v13, LK4/c;

    invoke-static {v8, v13}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v10

    const/16 v28, 0x0

    const/16 v31, 0x180

    const-wide/16 v12, 0x0

    move-object v8, v14

    move-object/from16 v7, v32

    move-wide v13, v12

    const/4 v12, 0x0

    move-object/from16 v46, v15

    move-object v15, v12

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const v32, 0x180d80

    const v33, 0xcff8

    move/from16 v12, v45

    move/from16 v47, v12

    move/from16 v48, v35

    move-wide v11, v4

    move-object/from16 v29, v3

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget-boolean v9, v2, LY2/h;->d:Z

    if-eqz v9, :cond_25

    const-string v10, "W "

    :goto_f
    move-object v11, v10

    goto :goto_10

    :cond_25
    const-string v10, " "

    invoke-static {v1, v10}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_f

    :goto_10
    sget-object v35, LO2/b;->b:Lr1/N;

    if-eqz v9, :cond_26

    move-wide/from16 v29, v4

    :goto_11
    move/from16 v9, v38

    goto :goto_12

    :cond_26
    sget-wide v9, LX2/r1;->a:J

    move-wide/from16 v29, v9

    goto :goto_11

    :goto_12
    invoke-static {v6, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v10

    const/16 v28, 0x0

    const/16 v31, 0x30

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

    move-object v9, v11

    move-wide/from16 v11, v29

    move-object/from16 v29, v35

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v51, LJ2/e;->a:LJ2/e;

    iget v9, v2, LY2/h;->b:F

    invoke-static {v9}, LJ2/e;->a(F)F

    move-result v9

    invoke-static {}, LJ2/e;->d()Z

    move-result v10

    if-eqz v10, :cond_27

    const v10, 0x44898000    # 1100.0f

    :goto_13
    move v11, v10

    goto :goto_14

    :cond_27
    const/high16 v10, 0x43fa0000    # 500.0f

    goto :goto_13

    :goto_14
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v8, :cond_28

    new-instance v10, LT/d;

    const-class v52, LJ2/e;

    const-string v53, "fmtShown"

    const/16 v50, 0x1

    const-string v54, "fmtShown(F)Ljava/lang/String;"

    const/16 v55, 0x0

    const/16 v56, 0x4

    move-object/from16 v49, v10

    invoke-direct/range {v49 .. v56}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    check-cast v10, LQ4/e;

    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    cmpl-float v13, p6, v34

    if-lez v13, :cond_29

    goto :goto_15

    :cond_29
    const/4 v12, 0x0

    :goto_15
    if-eqz v12, :cond_2a

    invoke-virtual {v12}, Ljava/lang/Number;->floatValue()F

    move-result v12

    invoke-static {v12}, LJ2/e;->a(F)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    move-object/from16 v18, v12

    goto :goto_16

    :cond_2a
    const/16 v18, 0x0

    :goto_16
    move-object v13, v10

    check-cast v13, LK4/c;

    move/from16 v14, v47

    and-int/lit16 v12, v14, 0x1c00

    const/16 v10, 0x800

    if-ne v12, v10, :cond_2b

    const/16 v16, 0x1

    goto :goto_17

    :cond_2b
    const/16 v16, 0x0

    :goto_17
    move/from16 v17, v12

    and-int/lit8 v12, v14, 0x70

    const/16 v10, 0x20

    if-ne v12, v10, :cond_2c

    const/16 v19, 0x1

    goto :goto_18

    :cond_2c
    const/16 v19, 0x0

    :goto_18
    or-int v16, v16, v19

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v16, :cond_2e

    if-ne v10, v8, :cond_2d

    goto :goto_19

    :cond_2d
    move/from16 v19, v12

    move-object/from16 v12, p3

    goto :goto_1a

    :cond_2e
    :goto_19
    new-instance v10, LX2/E0;

    const/4 v15, 0x1

    move/from16 v19, v12

    move-object/from16 v12, p3

    invoke-direct {v10, v12, v2, v15}, LX2/E0;-><init>(LK4/e;LY2/h;I)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1a
    move-object v15, v10

    check-cast v15, LK4/c;

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    move-object/from16 v12, v46

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    or-int v10, v10, v20

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v10, :cond_30

    if-ne v1, v8, :cond_2f

    goto :goto_1b

    :cond_2f
    move-object/from16 v34, v3

    move-object/from16 v3, v37

    goto :goto_1c

    :cond_30
    :goto_1b
    new-instance v1, LX2/c1;

    const/4 v10, 0x1

    move-object/from16 v34, v3

    move-object/from16 v3, v37

    invoke-direct {v1, v7, v3, v12, v10}, LX2/c1;-><init>(LU4/w;Lv0/Y;LR/c;I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1c
    check-cast v1, LK4/a;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v8, :cond_31

    new-instance v10, LV2/n;

    move-object/from16 v46, v12

    const/16 v12, 0x16

    invoke-direct {v10, v12}, LV2/n;-><init>(I)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1d

    :cond_31
    move-object/from16 v46, v12

    :goto_1d
    move-object/from16 v20, v10

    check-cast v20, LK4/c;

    const/16 v21, 0x0

    const v22, 0x300061b0

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x100

    move/from16 v58, v17

    move/from16 v59, v19

    move-object/from16 v57, v46

    move/from16 v37, v14

    move-object v14, v15

    move-object v15, v1

    move-object/from16 v16, v21

    move-object/from16 v17, v20

    move-object/from16 v19, p8

    move/from16 v20, v22

    move/from16 v21, v23

    move/from16 v22, v24

    invoke-static/range {v9 .. v22}, LX2/s0;->b(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;Lv0/r;III)V

    const/16 v28, 0x0

    const/16 v31, 0x186

    const-string v9, " \u00d7 "

    const/4 v10, 0x0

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

    const/16 v26, 0x1

    const/16 v27, 0x0

    const v32, 0x180c00

    const v33, 0xdffa

    move-wide v11, v4

    move-object/from16 v29, v35

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    iget v1, v2, LY2/h;->c:I

    int-to-float v9, v1

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_32

    new-instance v1, LV2/n;

    const/16 v4, 0x17

    invoke-direct {v1, v4}, LV2/n;-><init>(I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_32
    move-object v13, v1

    check-cast v13, LK4/c;

    move/from16 v4, v58

    const/16 v1, 0x800

    if-ne v4, v1, :cond_33

    move/from16 v4, v59

    const/16 v1, 0x20

    const/4 v15, 0x1

    goto :goto_1e

    :cond_33
    move/from16 v4, v59

    const/16 v1, 0x20

    const/4 v15, 0x0

    :goto_1e
    if-ne v4, v1, :cond_34

    const/4 v1, 0x1

    goto :goto_1f

    :cond_34
    const/4 v1, 0x0

    :goto_1f
    or-int/2addr v1, v15

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v1, :cond_36

    if-ne v4, v8, :cond_35

    goto :goto_20

    :cond_35
    move-object/from16 v5, p3

    goto :goto_21

    :cond_36
    :goto_20
    new-instance v4, LX2/E0;

    const/4 v1, 0x0

    move-object/from16 v5, p3

    invoke-direct {v4, v5, v2, v1}, LX2/E0;-><init>(LK4/e;LY2/h;I)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_21
    move-object v14, v4

    check-cast v14, LK4/c;

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move-object/from16 v4, v57

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v1, v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v1, :cond_37

    if-ne v10, v8, :cond_38

    :cond_37
    new-instance v10, LX2/c1;

    const/4 v1, 0x0

    invoke-direct {v10, v7, v3, v4, v1}, LX2/c1;-><init>(LU4/w;Lv0/Y;LR/c;I)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_38
    move-object v15, v10

    check-cast v15, LK4/a;

    const/16 v18, 0x0

    const v20, 0x36db0

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x42c80000    # 100.0f

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x700

    move-object/from16 v19, p8

    invoke-static/range {v9 .. v22}, LX2/s0;->b(FFFZLK4/c;LK4/c;LK4/a;LH0/q;LK4/c;Ljava/lang/Float;Lv0/r;III)V

    shr-int/lit8 v1, v37, 0x6

    and-int/lit8 v1, v1, 0xe

    move-object/from16 v7, p2

    const/4 v9, 0x0

    invoke-static {v7, v9, v0, v1}, LX2/X;->b(LX2/T;LH0/q;Lv0/r;I)V

    const/16 v1, 0x8

    int-to-float v1, v1

    invoke-static {v6, v1}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v0}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-wide v11, LO2/a;->d:J

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move/from16 v9, v48

    invoke-virtual {v0, v9}, Lv0/r;->c(F)Z

    move-result v10

    or-int/2addr v1, v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v1, :cond_39

    if-ne v10, v8, :cond_3a

    :cond_39
    new-instance v10, LL2/l;

    const/16 v1, 0x9

    invoke-direct {v10, v4, v9, v1}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3a
    check-cast v10, LK4/c;

    invoke-static {v6, v10}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v17

    const v1, 0xe000

    and-int v1, v37, v1

    const/16 v4, 0x4000

    if-ne v1, v4, :cond_3b

    const/4 v15, 0x1

    goto :goto_22

    :cond_3b
    const/4 v15, 0x0

    :goto_22
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v15, :cond_3d

    if-ne v1, v8, :cond_3c

    goto :goto_23

    :cond_3c
    move-object/from16 v6, p4

    goto :goto_24

    :cond_3d
    :goto_23
    new-instance v1, LX2/B;

    const/4 v4, 0x1

    move-object/from16 v6, p4

    invoke-direct {v1, v6, v3, v4}, LX2/B;-><init>(LK4/a;Lv0/Y;I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_24
    move-object/from16 v22, v1

    check-cast v22, LK4/a;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x1c

    move-object/from16 v18, v36

    invoke-static/range {v17 .. v23}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v10

    const/16 v28, 0x0

    const/16 v31, 0x186

    const-string v9, "delete"

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1

    const/16 v27, 0x0

    const v32, 0x180c00

    const v33, 0xdff8

    move-object/from16 v29, v34

    move-object/from16 v30, p8

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_25

    :cond_3e
    move-object v7, v3

    move-object v6, v5

    move-object v5, v4

    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    :goto_25
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_3f

    new-instance v11, LX2/F0;

    move-object v0, v11

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LX2/F0;-><init>(ILY2/h;LX2/T;LK4/e;LK4/a;LK4/a;FLH0/q;I)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_3f
    return-void
.end method

.method public static final e(Ljava/lang/String;ZLv0/r;I)V
    .locals 27

    move-object/from16 v2, p0

    move/from16 v3, p1

    move-object/from16 v0, p2

    move/from16 v15, p3

    const-string v1, "text"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x48b569af

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v15

    goto :goto_1

    :cond_1
    move v1, v15

    :goto_1
    and-int/lit8 v4, v15, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v1, v4

    :cond_3
    and-int/lit8 v4, v1, 0x13

    const/4 v13, 0x1

    const/16 v5, 0x12

    const/4 v6, 0x0

    if-eq v4, v5, :cond_4

    move v4, v13

    goto :goto_3

    :cond_4
    move v4, v6

    :goto_3
    and-int/lit8 v5, v1, 0x1

    invoke-virtual {v0, v5, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_a

    sget-object v4, LH0/n;->a:LH0/n;

    const/16 v5, 0x58

    int-to-float v5, v5

    invoke-static {v5}, Le0/g;->b(F)Le0/f;

    move-result-object v5

    invoke-static {v4, v5}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    if-eqz v3, :cond_5

    sget-wide v7, LO2/a;->g:J

    goto :goto_4

    :cond_5
    sget-wide v7, LO2/a;->e:J

    :goto_4
    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v4, v7, v8, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    const/16 v5, 0x8

    int-to-float v5, v5

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->M:LH0/h;

    invoke-static {v5, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-eqz v9, :cond_6

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v0, Lv0/r;->S:Z

    if-nez v7, :cond_7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_8

    :cond_7
    invoke-static {v6, v0, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v20, LO2/b;->a:Lr1/N;

    if-eqz v3, :cond_9

    sget-wide v4, LO0/u;->b:J

    :goto_6
    move-wide/from16 v25, v4

    goto :goto_7

    :cond_9
    sget-wide v4, LO0/u;->c:J

    goto :goto_6

    :goto_7
    and-int/lit8 v22, v1, 0xe

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/high16 v23, 0x180000

    const v24, 0xfffa

    move-object/from16 v0, p0

    move-wide/from16 v2, v25

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_a
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_b

    new-instance v1, LV2/i;

    const/4 v2, 0x1

    move-object/from16 v3, p0

    move/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LV2/i;-><init>(Ljava/lang/Object;ZII)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final f(JJZLK4/a;LH0/q;Lv0/r;I)V
    .locals 23

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v0, p7

    move/from16 v5, p8

    const v1, -0x1c6b13f0

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v5, 0x6

    move-wide/from16 v3, p0

    if-nez v1, :cond_1

    invoke-virtual {v0, v3, v4}, Lv0/r;->e(J)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v5

    goto :goto_1

    :cond_1
    move v1, v5

    :goto_1
    and-int/lit8 v8, v5, 0x30

    move-wide/from16 v14, p2

    if-nez v8, :cond_3

    invoke-virtual {v0, v14, v15}, Lv0/r;->e(J)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v1, v8

    :cond_3
    and-int/lit16 v8, v5, 0x180

    move/from16 v12, p4

    if-nez v8, :cond_5

    invoke-virtual {v0, v12}, Lv0/r;->g(Z)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v1, v8

    :cond_5
    and-int/lit16 v8, v5, 0xc00

    if-nez v8, :cond_7

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_4

    :cond_6
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v1, v8

    :cond_7
    and-int/lit16 v8, v5, 0x6000

    if-nez v8, :cond_9

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    const/16 v8, 0x4000

    goto :goto_5

    :cond_8
    const/16 v8, 0x2000

    :goto_5
    or-int/2addr v1, v8

    :cond_9
    and-int/lit16 v8, v1, 0x2493

    const/4 v13, 0x1

    const/16 v9, 0x2492

    if-eq v8, v9, :cond_a

    move v8, v13

    goto :goto_6

    :cond_a
    const/4 v8, 0x0

    :goto_6
    and-int/2addr v1, v13

    invoke-virtual {v0, v1, v8}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v1, v8, :cond_b

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v1, Lv0/Y;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v8, :cond_c

    const/4 v9, 0x0

    invoke-static {v9}, LR/d;->a(F)LR/c;

    move-result-object v9

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v9, LR/c;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v8, :cond_d

    invoke-static/range {p7 .. p7}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v11

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v11, LU4/w;

    invoke-static/range {p7 .. p7}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v13

    invoke-static/range {p4 .. p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    invoke-static {v10, v0}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v10

    invoke-static {v6, v0}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v8, :cond_e

    new-instance v4, LX2/k1;

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-direct {v4, v6, v5}, LD4/j;-><init>(ILB4/d;)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v4, LK4/e;

    invoke-static {v4, v3, v0}, Lv0/b;->u(LK4/e;Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v3

    sget-object v4, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_f

    if-ne v6, v8, :cond_10

    :cond_f
    new-instance v6, LX2/j1;

    move-object/from16 v16, v6

    move-object/from16 v17, v13

    move-object/from16 v18, v11

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    move-object/from16 v21, v1

    move-object/from16 v22, v2

    invoke-direct/range {v16 .. v22}, LX2/j1;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v7, v4, v6}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    sget-object v4, LH0/c;->I:LH0/h;

    const/4 v5, 0x0

    invoke-static {v4, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_11

    invoke-virtual {v0, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_11
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_7
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13

    :cond_12
    invoke-static {v5, v0, v5, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v8, :cond_14

    new-instance v2, LV2/n;

    const/16 v4, 0x14

    invoke-direct {v2, v4}, LV2/n;-><init>(I)V

    invoke-virtual {v0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v2, LK4/c;

    new-instance v4, LX2/R0;

    move-object v8, v4

    move-wide/from16 v10, p0

    const/4 v5, 0x1

    move-wide/from16 v12, p2

    move-object v14, v3

    invoke-direct/range {v8 .. v14}, LX2/R0;-><init>(LR/c;JJLv0/Y;)V

    const v3, -0x788c0f19

    invoke-static {v3, v4, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v14

    const-string v12, "timerHeader"

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const v16, 0x186180

    const/16 v17, 0x2a

    move-object v8, v1

    move-object v10, v2

    move-object/from16 v15, p7

    invoke-static/range {v8 .. v17}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_15
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_16

    new-instance v10, LX2/S0;

    move-object v0, v10

    move-wide/from16 v1, p0

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LX2/S0;-><init>(JJZLK4/a;LH0/q;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_16
    return-void
.end method

.method public static final g(ILH0/q;LK4/a;Lv0/r;Z)V
    .locals 14

    move v0, p0

    move-object v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    const v1, 0x26840bd

    invoke-virtual {v12, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v0, 0x6

    const/4 v2, 0x2

    const/4 v3, 0x4

    if-nez v1, :cond_1

    invoke-virtual/range {p3 .. p4}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int/2addr v1, v0

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    and-int/lit8 v4, v0, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v1, v4

    :cond_3
    and-int/lit16 v4, v0, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v12, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v1, v4

    :cond_5
    and-int/lit16 v4, v1, 0x93

    const/16 v5, 0x92

    const/4 v6, 0x0

    if-eq v4, v5, :cond_6

    const/4 v4, 0x1

    goto :goto_4

    :cond_6
    move v4, v6

    :goto_4
    and-int/lit8 v5, v1, 0x1

    invoke-virtual {v12, v5, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_9

    const v4, 0x3f59999a    # 0.85f

    const/high16 v5, 0x43be0000    # 380.0f

    const/4 v7, 0x0

    invoke-static {v4, v5, v7, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v4

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v5, v8, :cond_7

    new-instance v5, LV2/n;

    const/16 v9, 0x12

    invoke-direct {v5, v9}, LV2/n;-><init>(I)V

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/c;

    invoke-static {v4, v5}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v4

    const/16 v5, 0x78

    const/4 v9, 0x6

    invoke-static {v5, v6, v7, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    invoke-static {v5, v2}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v5

    invoke-virtual {v4, v5}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v4

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v13, 0x43a00000    # 320.0f

    invoke-static {v5, v13, v7, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v8, :cond_8

    new-instance v5, LV2/n;

    const/16 v8, 0x13

    invoke-direct {v5, v8}, LV2/n;-><init>(I)V

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v5, LK4/c;

    invoke-static {v5, v3}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v3

    const/16 v5, 0xa0

    invoke-static {v5, v6, v7, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    invoke-static {v5, v2}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v2

    invoke-virtual {v3, v2}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v5

    new-instance v2, LV2/B;

    const/4 v3, 0x1

    invoke-direct {v2, v11, v3}, LV2/B;-><init>(LK4/a;I)V

    const v3, -0x67c23c6b

    invoke-static {v3, v2, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    and-int/lit8 v2, v1, 0xe

    const v3, 0x30d80

    or-int/2addr v2, v3

    shr-int/lit8 v1, v1, 0x3

    and-int/lit8 v1, v1, 0x70

    or-int v8, v2, v1

    const/16 v9, 0x10

    const/4 v7, 0x0

    move/from16 v1, p4

    move-object v2, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    move-object/from16 v7, p3

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_9
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_a

    new-instance v2, LX2/P0;

    move/from16 v3, p4

    invoke-direct {v2, v3, v11, p1, p0}, LX2/P0;-><init>(ZLK4/a;LH0/q;I)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final h(ZZLK4/a;LK4/a;LK4/a;LK4/a;LK4/a;Lv0/r;I)V
    .locals 24

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v0, p7

    move/from16 v9, p8

    const v3, -0x4b8009bd

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v9, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->g(Z)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v9

    goto :goto_1

    :cond_1
    move v3, v9

    :goto_1
    and-int/lit8 v4, v9, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v3, v4

    :cond_3
    and-int/lit16 v4, v9, 0x180

    move-object/from16 v10, p2

    if-nez v4, :cond_5

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v3, v4

    :cond_5
    and-int/lit16 v4, v9, 0xc00

    move-object/from16 v11, p3

    if-nez v4, :cond_7

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v3, v4

    :cond_7
    and-int/lit16 v4, v9, 0x6000

    move-object/from16 v12, p4

    if-nez v4, :cond_9

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x4000

    goto :goto_5

    :cond_8
    const/16 v4, 0x2000

    :goto_5
    or-int/2addr v3, v4

    :cond_9
    const/high16 v4, 0x30000

    and-int/2addr v4, v9

    move-object/from16 v13, p5

    if-nez v4, :cond_b

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v4, 0x10000

    :goto_6
    or-int/2addr v3, v4

    :cond_b
    const/high16 v4, 0x180000

    and-int/2addr v4, v9

    move-object/from16 v8, p6

    if-nez v4, :cond_d

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/high16 v4, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v4, 0x80000

    :goto_7
    or-int/2addr v3, v4

    :cond_d
    move v7, v3

    const v3, 0x92493

    and-int/2addr v3, v7

    const v4, 0x92492

    const/4 v5, 0x0

    if-eq v3, v4, :cond_e

    const/4 v3, 0x1

    goto :goto_8

    :cond_e
    move v3, v5

    :goto_8
    and-int/lit8 v4, v7, 0x1

    invoke-virtual {v0, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_18

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_f

    new-instance v3, LW/i;

    invoke-direct {v3}, LW/i;-><init>()V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object v15, v3

    check-cast v15, LW/i;

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v14, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v16, 0x0

    const/16 v20, 0x1c

    move-object/from16 v19, p6

    invoke-static/range {v14 .. v20}, Landroidx/compose/foundation/a;->c(LH0/q;LW/i;LT/b0;ZLo1/g;LK4/a;I)LH0/q;

    move-result-object v4

    sget-object v14, LH0/c;->I:LH0/h;

    invoke-static {v14, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v14

    move v15, v7

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_10

    invoke-virtual {v0, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_10
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_9
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v14, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Lg1/j;->e:Lg1/h;

    invoke-static {v14, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-nez v9, :cond_11

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_12

    :cond_11
    invoke-static {v6, v0, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_12
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    invoke-static {v3}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v3

    sget-object v9, LH0/c;->K:LH0/h;

    invoke-virtual {v4, v3, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v18

    const/16 v3, 0x38

    int-to-float v3, v3

    const/16 v4, 0x14

    int-to-float v4, v4

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x9

    move/from16 v20, v3

    move/from16 v21, v4

    invoke-static/range {v18 .. v23}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v9, 0xdc

    int-to-float v9, v9

    invoke-static {v3, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v4}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {v3, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v3

    sget-wide v9, LO2/a;->f:J

    sget-object v4, LO0/q;->a:LO0/L;

    invoke-static {v3, v9, v10, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    sget-object v4, LY/i;->c:LY/d;

    sget-object v9, LH0/c;->U:LH0/f;

    const/4 v10, 0x0

    invoke-static {v4, v9, v0, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v4

    iget-wide v10, v0, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v3, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_13

    invoke-virtual {v0, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_a

    :cond_13
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_a
    invoke-static {v8, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v0, Lv0/r;->S:Z

    if-nez v4, :cond_14

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15

    :cond_14
    invoke-static {v9, v0, v9, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    invoke-static {v6, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-wide v9, LO0/u;->c:J

    shr-int/lit8 v3, v15, 0x3

    and-int/lit16 v3, v3, 0x380

    or-int/lit8 v8, v3, 0x36

    const-string v3, "close"

    const/4 v11, 0x0

    move-wide v4, v9

    const/4 v14, 0x1

    move-object/from16 v6, p3

    move-object/from16 v7, p7

    invoke-static/range {v3 .. v8}, LX2/r1;->c(Ljava/lang/String;JLK4/a;Lv0/r;I)V

    const v8, -0x31054dd

    if-eqz v2, :cond_16

    const v3, -0x6321f165

    invoke-virtual {v0, v3}, Lv0/r;->Z(I)V

    and-int/lit16 v3, v15, 0x380

    or-int/lit8 v16, v3, 0x36

    const-string v3, "auto count reps \u00b7 beta"

    move-wide v4, v9

    move-object/from16 v6, p2

    move-object/from16 v7, p7

    move v14, v8

    move/from16 v8, v16

    invoke-static/range {v3 .. v8}, LX2/r1;->c(Ljava/lang/String;JLK4/a;Lv0/r;I)V

    :goto_b
    invoke-virtual {v0, v11}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_16
    move v14, v8

    invoke-virtual {v0, v14}, Lv0/r;->Z(I)V

    goto :goto_b

    :goto_c
    if-eqz v1, :cond_17

    const v3, -0x6321e667

    invoke-virtual {v0, v3}, Lv0/r;->Z(I)V

    shr-int/lit8 v3, v15, 0x6

    and-int/lit16 v3, v3, 0x380

    or-int/lit8 v8, v3, 0x36

    const-string v3, "remove exercise"

    move-wide v4, v9

    move-object/from16 v6, p4

    move-object/from16 v7, p7

    invoke-static/range {v3 .. v8}, LX2/r1;->c(Ljava/lang/String;JLK4/a;Lv0/r;I)V

    :goto_d
    invoke-virtual {v0, v11}, Lv0/r;->p(Z)V

    goto :goto_e

    :cond_17
    invoke-virtual {v0, v14}, Lv0/r;->Z(I)V

    goto :goto_d

    :goto_e
    sget-wide v4, LO2/a;->d:J

    shr-int/lit8 v3, v15, 0x9

    and-int/lit16 v3, v3, 0x380

    or-int/lit8 v8, v3, 0x36

    const-string v3, "discard workout"

    move-object/from16 v6, p5

    move-object/from16 v7, p7

    invoke-static/range {v3 .. v8}, LX2/r1;->c(Ljava/lang/String;JLK4/a;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto :goto_f

    :cond_18
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_f
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_19

    new-instance v10, LX2/O0;

    move-object v0, v10

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LX2/O0;-><init>(ZZLK4/a;LK4/a;LK4/a;LK4/a;LK4/a;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_19
    return-void
.end method

.method public static final i(ILK4/a;LK4/c;Lv0/r;)V
    .locals 30

    move/from16 v0, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p3

    const-string v1, "onClose"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onGoTab"

    invoke-static {v14, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x5c051435

    invoke-virtual {v13, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v0, 0x6

    if-nez v1, :cond_1

    invoke-virtual {v13, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v0

    goto :goto_1

    :cond_1
    move v1, v0

    :goto_1
    and-int/lit8 v2, v0, 0x30

    if-nez v2, :cond_3

    invoke-virtual {v13, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v1, v2

    :cond_3
    and-int/lit8 v2, v1, 0x13

    const/4 v12, 0x0

    const/16 v3, 0x12

    const/4 v10, 0x1

    if-eq v2, v3, :cond_4

    move v2, v10

    goto :goto_3

    :cond_4
    move v2, v12

    :goto_3
    and-int/2addr v1, v10

    invoke-virtual {v13, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_2e

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/content/Context;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-ne v1, v9, :cond_5

    new-instance v1, LY2/l;

    invoke-direct {v1, v5}, LY2/l;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v8, v1

    check-cast v8, LY2/l;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_6

    new-instance v1, LY2/i;

    invoke-direct {v1, v8}, LY2/i;-><init>(LY2/l;)V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v7, v1

    check-cast v7, LY2/i;

    invoke-static/range {p3 .. p3}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v24

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_7

    new-instance v1, LJ2/g;

    invoke-direct {v1, v5}, LJ2/g;-><init>(Landroid/content/Context;)V

    new-instance v2, LX2/U;

    invoke-virtual {v8, v12}, LY2/l;->b(Z)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1}, LJ2/g;->e()F

    move-result v4

    new-instance v6, LT/d;

    const-class v19, LJ2/g;

    const-string v20, "bodyKgAt"

    const/16 v17, 0x1

    const-string v21, "bodyKgAt(J)F"

    const/16 v22, 0x0

    const/16 v23, 0x5

    move-object/from16 v16, v6

    move-object/from16 v18, v1

    invoke-direct/range {v16 .. v23}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {v2, v3, v4, v6}, LX2/U;-><init>(Ljava/util/List;FLK4/c;)V

    invoke-virtual {v13, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v2

    :cond_7
    move-object v4, v1

    check-cast v4, LX2/U;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "user"

    const-string v3, "context"

    if-ne v1, v9, :cond_8

    invoke-static {v5, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-virtual {v5, v2, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v6, "rivalEnabled"

    invoke-interface {v1, v6, v10}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_9

    invoke-static {v5, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    invoke-virtual {v5, v2, v12}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    new-instance v1, LW2/d;

    invoke-virtual {v8, v12}, LY2/l;->b(Z)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v5, v2}, LW2/d;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object v3, v1

    check-cast v3, LW2/d;

    invoke-virtual {v7}, LY2/i;->b()LY2/g;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    iget-wide v10, v1, LY2/g;->a:J

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_4

    :cond_a
    move-object v1, v2

    :goto_4
    invoke-virtual {v7}, LY2/i;->b()LY2/g;

    move-result-object v10

    if-eqz v10, :cond_b

    iget-object v10, v10, LY2/g;->c:Ljava/util/List;

    goto :goto_5

    :cond_b
    move-object v10, v2

    :goto_5
    invoke-virtual {v13, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v13, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    or-int v11, v11, v16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_c

    if-ne v12, v9, :cond_d

    :cond_c
    new-instance v12, LX2/l1;

    invoke-direct {v12, v6, v7, v3, v2}, LX2/l1;-><init>(ZLY2/i;LW2/d;LB4/d;)V

    invoke-virtual {v13, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v12, LK4/e;

    invoke-static {v1, v10, v12, v13}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v13, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_e

    if-ne v11, v9, :cond_f

    :cond_e
    new-instance v11, LX2/m1;

    invoke-direct {v11, v6, v3, v2}, LX2/m1;-><init>(ZLW2/d;LB4/d;)V

    invoke-virtual {v13, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v11, LK4/e;

    invoke-static {v11, v1, v13}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v13, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_10

    if-ne v11, v9, :cond_11

    :cond_10
    new-instance v11, LE0/e;

    const/16 v10, 0x14

    invoke-direct {v11, v10, v3}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v13, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v11, LK4/c;

    invoke-static {v1, v11, v13}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v7}, LY2/i;->b()LY2/g;

    move-result-object v1

    if-eqz v1, :cond_13

    iget-object v10, v1, LY2/g;->c:Ljava/util/List;

    iget-object v1, v1, LY2/g;->b:Ljava/lang/String;

    invoke-virtual {v4, v1, v10}, LX2/U;->b(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_12
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_12

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_13
    move-object v10, v2

    :cond_14
    if-nez v10, :cond_15

    sget-object v10, Ly4/s;->I:Ly4/s;

    :cond_15
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    move-object v10, v2

    goto :goto_8

    :cond_16
    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    :cond_17
    const/4 v1, 0x0

    goto :goto_7

    :cond_18
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_19
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_17

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LX2/T;

    sget-object v11, LX2/V;->K:LX2/V;

    iget-object v10, v10, LX2/T;->a:LX2/V;

    if-eq v10, v11, :cond_19

    const/4 v1, 0x1

    :goto_7
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    move-object v10, v1

    :goto_8
    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1a

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    move-object v12, v1

    check-cast v12, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1b

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object/from16 v26, v1

    check-cast v26, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1c

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    move-object/from16 v27, v1

    check-cast v27, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1d

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    move-object/from16 v28, v1

    check-cast v28, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1e

    const-string v1, "tutorial_done"

    iget-object v11, v8, LY2/l;->b:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v11, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v11, 0x1

    xor-int/2addr v1, v11

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_9

    :cond_1e
    const/4 v2, 0x0

    const/4 v11, 0x1

    :goto_9
    move-object/from16 v25, v1

    check-cast v25, Lv0/Y;

    invoke-static {v2, v13}, LX2/r;->a(ILv0/r;)V

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_1f

    new-instance v1, LX2/Q;

    invoke-direct {v1}, LX2/Q;-><init>()V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    move-object v2, v1

    check-cast v2, LX2/Q;

    invoke-interface/range {v25 .. v25}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_21

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_21

    invoke-interface/range {v26 .. v26}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_21

    invoke-virtual {v2}, LX2/Q;->d()Z

    move-result v1

    if-nez v1, :cond_21

    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_20

    goto :goto_a

    :cond_20
    const/4 v1, 0x0

    goto :goto_b

    :cond_21
    :goto_a
    move v1, v11

    :goto_b
    invoke-virtual {v13, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v16, :cond_22

    if-ne v11, v9, :cond_23

    :cond_22
    new-instance v11, LE0/b;

    const/16 v23, 0x3

    move-object/from16 v16, v11

    move-object/from16 v17, v2

    move-object/from16 v18, v8

    move-object/from16 v19, v27

    move-object/from16 v20, v25

    move-object/from16 v21, v12

    move-object/from16 v22, v26

    invoke-direct/range {v16 .. v23}, LE0/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v13, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v11, LK4/a;

    const/4 v14, 0x0

    invoke-static {v1, v11, v13, v14, v14}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    iget-object v1, v7, LY2/i;->f:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LY2/a;

    if-eqz v1, :cond_24

    iget-wide v14, v1, LY2/a;->d:J

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    goto :goto_c

    :cond_24
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {v13, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v13, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v11, :cond_26

    if-ne v14, v9, :cond_25

    goto :goto_d

    :cond_25
    const/4 v11, 0x0

    goto :goto_e

    :cond_26
    :goto_d
    new-instance v14, LX2/n1;

    const/4 v11, 0x0

    invoke-direct {v14, v1, v7, v11}, LX2/n1;-><init>(Ljava/lang/Long;LY2/i;LB4/d;)V

    invoke-virtual {v13, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_e
    check-cast v14, LK4/e;

    invoke-static {v14, v1, v13}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {p3 .. p3}, LN2/c;->e(Lv0/r;)LN2/a;

    move-result-object v14

    sget-object v1, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static/range {p3 .. p3}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v1

    iget-object v1, v1, LY/q0;->e:LY/a;

    invoke-static {v1, v13}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v1

    invoke-virtual {v1}, LY/S;->c()F

    move-result v15

    new-instance v1, LX2/G0;

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    move-object v2, v10

    move-object/from16 v18, v3

    move-object v3, v7

    move/from16 v19, v6

    move-object/from16 v6, p1

    move-object v10, v7

    move-object/from16 v7, v24

    move-object/from16 v20, v8

    move-object v8, v12

    move-object v11, v9

    move-object/from16 v9, v28

    move-object v0, v10

    const/16 v21, 0x1

    move-object/from16 v10, v26

    invoke-direct/range {v1 .. v10}, LX2/G0;-><init>(Ljava/lang/Boolean;LY2/i;LX2/U;Landroid/content/Context;LK4/a;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v1, 0x440007d1

    move-object/from16 v2, v16

    invoke-static {v1, v2, v13}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v10

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-ne v1, v11, :cond_27

    new-instance v1, Lv0/e0;

    invoke-direct {v1, v2, v3}, Lv0/e0;-><init>(J)V

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_27
    move-object v5, v1

    check-cast v5, Lv0/e0;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v11, :cond_28

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v13, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    move-object v9, v1

    check-cast v9, Lv0/Y;

    invoke-interface/range {v27 .. v27}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface/range {v28 .. v28}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-virtual/range {v17 .. v17}, LX2/Q;->d()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface/range {v26 .. v26}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2a

    invoke-interface/range {v25 .. v25}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_2a

    iget-object v1, v0, LY2/i;->e:Lv0/e0;

    invoke-virtual {v1}, Lv0/e0;->h()J

    move-result-wide v6

    cmp-long v1, v6, v2

    if-gtz v1, :cond_29

    goto :goto_f

    :cond_29
    const/4 v1, 0x0

    goto :goto_10

    :cond_2a
    :goto_f
    move/from16 v1, v21

    :goto_10
    invoke-virtual {v5}, Lv0/e0;->h()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v13, v1}, Lv0/r;->g(Z)Z

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_2b

    if-ne v6, v11, :cond_2c

    :cond_2b
    new-instance v6, LX2/o1;

    const/4 v4, 0x0

    invoke-direct {v6, v1, v9, v4}, LX2/o1;-><init>(ZLv0/Y;LB4/d;)V

    invoke-virtual {v13, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2c
    check-cast v6, LK4/e;

    invoke-static {v2, v3, v6, v13}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a:Lv0/B;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/res/Configuration;

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2d

    move/from16 v6, v21

    goto :goto_11

    :cond_2d
    const/4 v6, 0x0

    :goto_11
    sget-object v1, LX2/P;->a:Lv0/B;

    move-object/from16 v8, v17

    invoke-virtual {v1, v8}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v11

    new-instance v7, LX2/H0;

    move-object v1, v7

    move-object/from16 v2, v18

    move-object v3, v0

    move/from16 v4, v19

    move-object v0, v7

    move-object v7, v14

    move-object/from16 v18, v9

    move v9, v15

    move-object v15, v11

    move-object/from16 v11, p2

    move-object v14, v13

    move-object/from16 v13, v26

    move-object/from16 v14, v25

    move-object/from16 v29, v15

    move-object/from16 v15, p1

    move-object/from16 v16, v27

    move-object/from16 v17, v28

    move-object/from16 v19, v20

    invoke-direct/range {v1 .. v19}, LX2/H0;-><init>(LW2/d;LY2/i;ZLv0/e0;ZLN2/a;LX2/Q;FLD0/g;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;LY2/l;)V

    const v1, -0x71a7b70b

    move-object/from16 v2, p3

    invoke-static {v1, v0, v2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x38

    move-object/from16 v3, v29

    invoke-static {v3, v0, v2, v1}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_12

    :cond_2e
    move-object v2, v13

    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_12
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_2f

    new-instance v1, LX2/I0;

    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-direct {v1, v3, v4, v2}, LX2/I0;-><init>(LK4/a;LK4/c;I)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_2f
    return-void
.end method

.method public static final j(Lv0/Y;Z)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static final k(J)Ljava/lang/String;
    .locals 4

    const/16 v0, 0x3e8

    int-to-long v0, v0

    div-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    move-wide p0, v0

    :cond_0
    const/16 v0, 0x3c

    int-to-long v0, v0

    div-long v2, p0, v0

    rem-long/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x2

    invoke-static {p1, p0}, LS4/j;->s(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
