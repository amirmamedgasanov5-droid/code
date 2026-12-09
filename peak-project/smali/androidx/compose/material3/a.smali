.class public abstract Landroidx/compose/material3/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:F

.field public static final c:F

.field public static final d:F

.field public static final e:F

.field public static final f:LR/g0;

.field public static final g:LR/D0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    sget v0, Lu0/i;->b:F

    sput v0, Landroidx/compose/material3/a;->a:F

    sget v1, Lu0/i;->g:F

    sput v1, Landroidx/compose/material3/a;->b:F

    sget v1, Lu0/i;->f:F

    sput v1, Landroidx/compose/material3/a;->c:F

    sget v1, Lu0/i;->d:F

    sput v1, Landroidx/compose/material3/a;->d:F

    sub-float/2addr v1, v0

    const/4 v0, 0x2

    int-to-float v0, v0

    div-float/2addr v1, v0

    sput v1, Landroidx/compose/material3/a;->e:F

    new-instance v0, LR/g0;

    invoke-direct {v0}, LR/g0;-><init>()V

    sput-object v0, Landroidx/compose/material3/a;->f:LR/g0;

    new-instance v0, LR/D0;

    const/16 v1, 0x64

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2, v3}, LR/D0;-><init>(ILR/x;I)V

    sput-object v0, Landroidx/compose/material3/a;->g:LR/D0;

    return-void
.end method

.method public static final a(ZLK4/c;LH0/q;LK4/e;ZLs0/b0;LW/i;Lv0/r;I)V
    .locals 20

    move-object/from16 v6, p1

    move-object/from16 v15, p7

    const/4 v0, 0x1

    sget-object v7, LH0/c;->M:LH0/h;

    const v1, 0x5e33f474

    invoke-virtual {v15, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p8, 0x6

    const/4 v2, 0x2

    move/from16 v14, p0

    if-nez v1, :cond_1

    invoke-virtual {v15, v14}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int v1, p8, v1

    goto :goto_1

    :cond_1
    move/from16 v1, p8

    :goto_1
    and-int/lit8 v3, p8, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v15, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v1, v3

    :cond_3
    or-int/lit16 v1, v1, 0x6d80

    const/high16 v3, 0x30000

    and-int v3, p8, v3

    move-object/from16 v13, p5

    if-nez v3, :cond_5

    invoke-virtual {v15, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/high16 v3, 0x20000

    goto :goto_3

    :cond_4
    const/high16 v3, 0x10000

    :goto_3
    or-int/2addr v1, v3

    :cond_5
    const/high16 v3, 0x180000

    or-int v8, v1, v3

    const v1, 0x92493

    and-int/2addr v1, v8

    const v3, 0x92492

    if-ne v1, v3, :cond_7

    invoke-virtual/range {p7 .. p7}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v7, p6

    goto/16 :goto_8

    :cond_7
    :goto_4
    invoke-virtual/range {p7 .. p7}, Lv0/r;->W()V

    and-int/lit8 v1, p8, 0x1

    sget-object v3, LH0/n;->a:LH0/n;

    if-eqz v1, :cond_9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v12, p2

    move-object/from16 v16, p3

    move/from16 v17, p4

    move-object/from16 v18, p6

    goto :goto_6

    :cond_9
    :goto_5
    const/4 v1, 0x0

    move/from16 v17, v0

    move-object/from16 v16, v1

    move-object/from16 v18, v16

    move-object v12, v3

    :goto_6
    invoke-virtual/range {p7 .. p7}, Lv0/r;->q()V

    const v0, 0x2eb3c1f3

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    if-nez v18, :cond_b

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_a

    new-instance v0, LW/i;

    invoke-direct {v0}, LW/i;-><init>()V

    invoke-virtual {v15, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v0, LW/i;

    move-object/from16 v19, v0

    goto :goto_7

    :cond_b
    move-object/from16 v19, v18

    :goto_7
    const/4 v9, 0x0

    invoke-virtual {v15, v9}, Lv0/r;->p(Z)V

    if-eqz v6, :cond_c

    sget-object v0, Ls0/r;->a:Lv0/U0;

    sget-object v0, Landroidx/compose/material3/MinimumInteractiveModifier;->a:Landroidx/compose/material3/MinimumInteractiveModifier;

    new-instance v4, Lo1/g;

    invoke-direct {v4, v2}, Lo1/g;-><init>(I)V

    move/from16 v1, p0

    move-object/from16 v2, v19

    move/from16 v3, v17

    move-object/from16 v5, p1

    invoke-static/range {v0 .. v5}, Landroidx/compose/foundation/selection/a;->a(Landroidx/compose/material3/MinimumInteractiveModifier;ZLW/i;ZLo1/g;LK4/c;)LH0/q;

    move-result-object v3

    :cond_c
    invoke-interface {v12, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    invoke-static {v0, v7, v9}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v0

    sget v1, Landroidx/compose/material3/a;->c:F

    sget v2, Landroidx/compose/material3/a;->d:F

    invoke-static {v0, v1, v2}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v7

    sget v0, Lu0/i;->a:F

    const/4 v0, 0x5

    invoke-static {v0, v15}, Ls0/B;->a(ILv0/r;)LO0/P;

    move-result-object v0

    shl-int/lit8 v1, v8, 0x3

    and-int/lit8 v2, v1, 0x70

    shr-int/lit8 v3, v8, 0x6

    and-int/lit16 v4, v3, 0x380

    or-int/2addr v2, v4

    and-int/lit16 v3, v3, 0x1c00

    or-int/2addr v2, v3

    const v3, 0xe000

    and-int/2addr v1, v3

    or-int/2addr v1, v2

    move/from16 v8, p0

    move/from16 v9, v17

    move-object/from16 v10, p5

    move-object/from16 v11, v16

    move-object v3, v12

    move-object/from16 v12, v19

    move-object v13, v0

    move-object/from16 v14, p7

    move v15, v1

    invoke-static/range {v7 .. v15}, Landroidx/compose/material3/a;->b(LH0/q;ZZLs0/b0;LK4/e;LW/i;LO0/P;Lv0/r;I)V

    move-object/from16 v4, v16

    move/from16 v5, v17

    move-object/from16 v7, v18

    :goto_8
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_d

    new-instance v10, Ls0/c0;

    move-object v0, v10

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v6, p5

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Ls0/c0;-><init>(ZLK4/c;LH0/q;LK4/e;ZLs0/b0;LW/i;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final b(LH0/q;ZZLs0/b0;LK4/e;LW/i;LO0/P;Lv0/r;I)V
    .locals 18

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v0, p7

    move/from16 v8, p8

    const v9, -0x5f0405ca

    invoke-virtual {v0, v9}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v9, v8, 0x6

    if-nez v9, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    const/4 v9, 0x4

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    :goto_0
    or-int/2addr v9, v8

    goto :goto_1

    :cond_1
    move v9, v8

    :goto_1
    and-int/lit8 v12, v8, 0x30

    if-nez v12, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v12

    if-eqz v12, :cond_2

    const/16 v12, 0x20

    goto :goto_2

    :cond_2
    const/16 v12, 0x10

    :goto_2
    or-int/2addr v9, v12

    :cond_3
    and-int/lit16 v12, v8, 0x180

    if-nez v12, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->g(Z)Z

    move-result v12

    if-eqz v12, :cond_4

    const/16 v12, 0x100

    goto :goto_3

    :cond_4
    const/16 v12, 0x80

    :goto_3
    or-int/2addr v9, v12

    :cond_5
    and-int/lit16 v12, v8, 0xc00

    if-nez v12, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    const/16 v12, 0x800

    goto :goto_4

    :cond_6
    const/16 v12, 0x400

    :goto_4
    or-int/2addr v9, v12

    :cond_7
    and-int/lit16 v12, v8, 0x6000

    if-nez v12, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    const/16 v12, 0x4000

    goto :goto_5

    :cond_8
    const/16 v12, 0x2000

    :goto_5
    or-int/2addr v9, v12

    :cond_9
    const/high16 v12, 0x30000

    and-int/2addr v12, v8

    if-nez v12, :cond_b

    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    const/high16 v12, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v12, 0x10000

    :goto_6
    or-int/2addr v9, v12

    :cond_b
    const/high16 v12, 0x180000

    and-int/2addr v12, v8

    if-nez v12, :cond_d

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c

    const/high16 v12, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v12, 0x80000

    :goto_7
    or-int/2addr v9, v12

    :cond_d
    const v12, 0x92493

    and-int/2addr v12, v9

    const v13, 0x92492

    if-ne v12, v13, :cond_f

    invoke-virtual/range {p7 .. p7}, Lv0/r;->D()Z

    move-result v12

    if-nez v12, :cond_e

    goto :goto_8

    :cond_e
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    goto/16 :goto_11

    :cond_f
    :goto_8
    if-eqz v3, :cond_11

    if-eqz v2, :cond_10

    iget-wide v12, v4, Ls0/b0;->b:J

    goto :goto_9

    :cond_10
    iget-wide v12, v4, Ls0/b0;->f:J

    goto :goto_9

    :cond_11
    if-eqz v2, :cond_12

    iget-wide v12, v4, Ls0/b0;->j:J

    goto :goto_9

    :cond_12
    iget-wide v12, v4, Ls0/b0;->n:J

    :goto_9
    if-eqz v3, :cond_14

    if-eqz v2, :cond_13

    iget-wide v14, v4, Ls0/b0;->a:J

    goto :goto_a

    :cond_13
    iget-wide v14, v4, Ls0/b0;->e:J

    goto :goto_a

    :cond_14
    if-eqz v2, :cond_15

    iget-wide v14, v4, Ls0/b0;->i:J

    goto :goto_a

    :cond_15
    iget-wide v14, v4, Ls0/b0;->m:J

    :goto_a
    sget v16, Lu0/i;->a:F

    const/4 v10, 0x5

    invoke-static {v10, v0}, Ls0/B;->a(ILv0/r;)LO0/P;

    move-result-object v10

    sget v11, Lu0/i;->e:F

    if-eqz v3, :cond_17

    move/from16 v17, v9

    if-eqz v2, :cond_16

    iget-wide v8, v4, Ls0/b0;->c:J

    goto :goto_b

    :cond_16
    iget-wide v8, v4, Ls0/b0;->g:J

    goto :goto_b

    :cond_17
    move/from16 v17, v9

    if-eqz v2, :cond_18

    iget-wide v8, v4, Ls0/b0;->k:J

    goto :goto_b

    :cond_18
    iget-wide v8, v4, Ls0/b0;->o:J

    :goto_b
    invoke-static {v1, v11, v8, v9, v10}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v8

    invoke-static {v8, v12, v13, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v8

    sget-object v9, LH0/c;->I:LH0/h;

    const/4 v10, 0x0

    invoke-static {v9, v10}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v9

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v8, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-eqz v10, :cond_19

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_19
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_c
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v9, Lg1/j;->e:Lg1/h;

    invoke-static {v9, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-nez v1, :cond_1a

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    :cond_1a
    invoke-static {v11, v0, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1b
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v8, LH0/n;->a:LH0/n;

    sget-object v11, LH0/c;->L:LH0/h;

    invoke-virtual {v4, v8, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v4

    new-instance v8, Landroidx/compose/material3/ThumbElement;

    invoke-direct {v8, v6, v2}, Landroidx/compose/material3/ThumbElement;-><init>(LW/i;Z)V

    invoke-interface {v4, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v4

    sget v8, Lu0/i;->c:F

    const/4 v11, 0x2

    int-to-float v11, v11

    div-float/2addr v8, v11

    const/16 v11, 0x36

    const/4 v2, 0x4

    invoke-static {v8, v0, v11, v2}, Ls0/x;->a(FLv0/r;II)LT/b0;

    move-result-object v2

    invoke-static {v4, v6, v2}, Landroidx/compose/foundation/c;->a(LH0/q;LW/i;LT/b0;)LH0/q;

    move-result-object v2

    invoke-static {v2, v14, v15, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v4, LH0/c;->M:LH0/h;

    const/4 v8, 0x0

    invoke-static {v4, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v14, v0, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v14, v0, Lv0/r;->S:Z

    if-eqz v14, :cond_1c

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_1c
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v10, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v9, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v0, Lv0/r;->S:Z

    if-nez v4, :cond_1d

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v4, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1e

    :cond_1d
    invoke-static {v8, v0, v8, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    invoke-static {v1, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x4558f502

    invoke-virtual {v0, v1}, Lv0/r;->Z(I)V

    if-eqz v5, :cond_22

    if-eqz v3, :cond_20

    move-object/from16 v4, p3

    if-eqz p1, :cond_1f

    iget-wide v1, v4, Ls0/b0;->d:J

    goto :goto_e

    :cond_1f
    iget-wide v1, v4, Ls0/b0;->h:J

    goto :goto_e

    :cond_20
    move-object/from16 v4, p3

    if-eqz p1, :cond_21

    iget-wide v1, v4, Ls0/b0;->l:J

    goto :goto_e

    :cond_21
    iget-wide v1, v4, Ls0/b0;->p:J

    :goto_e
    sget-object v8, Ls0/m;->a:Lv0/B;

    new-instance v9, LO0/u;

    invoke-direct {v9, v1, v2}, LO0/u;-><init>(J)V

    invoke-virtual {v8, v9}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v1

    shr-int/lit8 v2, v17, 0x9

    and-int/lit8 v2, v2, 0x70

    const/16 v8, 0x8

    or-int/2addr v2, v8

    invoke-static {v1, v5, v0, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    :goto_f
    const/4 v1, 0x0

    goto :goto_10

    :cond_22
    move-object/from16 v4, p3

    goto :goto_f

    :goto_10
    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    :goto_11
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_23

    new-instance v10, Ls0/c0;

    move-object v0, v10

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Ls0/c0;-><init>(LH0/q;ZZLs0/b0;LK4/e;LW/i;LO0/P;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_23
    return-void
.end method
