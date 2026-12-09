.class public abstract LU/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LU/c;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    sget-object v0, LH1/t;->a:Lv0/B;

    new-instance v0, LU/c;

    sget-wide v2, LO0/u;->c:J

    sget-wide v6, LO0/u;->b:J

    const v1, 0x3ec28f5c    # 0.38f

    invoke-static {v6, v7, v1}, LO0/u;->b(JF)J

    move-result-wide v8

    invoke-static {v6, v7, v1}, LO0/u;->b(JF)J

    move-result-wide v10

    move-object v1, v0

    move-wide v4, v6

    invoke-direct/range {v1 .. v11}, LU/c;-><init>(JJJJJ)V

    sput-object v0, LU/j;->a:LU/c;

    return-void
.end method

.method public static final a(LU/c;LH0/q;LD0/g;Lv0/r;I)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v4, p4

    const v5, 0x250a92d0

    invoke-virtual {v0, v5}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v5, v4, 0x6

    if-nez v5, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v4

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    and-int/lit8 v6, v4, 0x30

    if-nez v6, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v5, v6

    :cond_3
    and-int/lit16 v6, v4, 0x180

    if-nez v6, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v5, v6

    :cond_5
    and-int/lit16 v6, v5, 0x93

    const/4 v7, 0x1

    const/16 v8, 0x92

    const/4 v9, 0x0

    if-eq v6, v8, :cond_6

    move v6, v7

    goto :goto_4

    :cond_6
    move v6, v9

    :goto_4
    and-int/lit8 v8, v5, 0x1

    invoke-virtual {v0, v8, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_d

    sget v11, LU/f;->d:F

    sget v6, LU/f;->e:F

    invoke-static {v6}, Le0/g;->b(F)Le0/f;

    move-result-object v12

    int-to-float v6, v9

    invoke-static {v11, v6}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-lez v8, :cond_7

    move v13, v7

    goto :goto_5

    :cond_7
    move v13, v9

    :goto_5
    sget-wide v16, LO0/C;->a:J

    invoke-static {v11, v6}, Ljava/lang/Float;->compare(FF)I

    move-result v6

    if-gtz v6, :cond_9

    if-eqz v13, :cond_8

    goto :goto_6

    :cond_8
    move-object v6, v2

    goto :goto_7

    :cond_9
    :goto_6
    new-instance v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;

    move-object v10, v6

    move-wide/from16 v14, v16

    invoke-direct/range {v10 .. v17}, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;-><init>(FLO0/P;ZJJ)V

    invoke-interface {v2, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v6

    :goto_7
    iget-wide v10, v1, LU/c;->a:J

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v6, v10, v11, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v6

    invoke-static {v6}, Landroidx/compose/foundation/layout/b;->m(LH0/q;)LH0/q;

    move-result-object v6

    sget v8, LU/f;->i:F

    const/4 v10, 0x0

    invoke-static {v10, v8, v7, v6}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v6

    invoke-static/range {p3 .. p3}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v8

    invoke-static {v6, v8}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v6

    shl-int/lit8 v5, v5, 0x3

    and-int/lit16 v5, v5, 0x1c00

    sget-object v8, LY/i;->c:LY/d;

    sget-object v10, LH0/c;->U:LH0/f;

    invoke-static {v8, v10, v0, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v8

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_a

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_a
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_8
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-nez v10, :cond_b

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_c

    :cond_b
    invoke-static {v9, v0, v9, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_c
    sget-object v8, Lg1/j;->d:Lg1/h;

    invoke-static {v8, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, LY/v;->a:LY/v;

    shr-int/lit8 v5, v5, 0x6

    and-int/lit8 v5, v5, 0x70

    or-int/lit8 v5, v5, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v6, v0, v5}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v7}, Lv0/r;->p(Z)V

    goto :goto_9

    :cond_d
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_9
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_e

    new-instance v7, LD0/d;

    const/4 v5, 0x3

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;LD0/g;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b(LH0/q;LU/c;LK4/c;Lv0/r;II)V
    .locals 8

    const v0, -0x55480bb2

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x1

    if-eqz v0, :cond_0

    or-int/lit8 v1, p4, 0x6

    goto :goto_1

    :cond_0
    and-int/lit8 v1, p4, 0x6

    if-nez v1, :cond_2

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p4

    goto :goto_1

    :cond_2
    move v1, p4

    :goto_1
    and-int/lit8 v2, p5, 0x2

    if-eqz v2, :cond_3

    or-int/lit8 v1, v1, 0x30

    goto :goto_3

    :cond_3
    and-int/lit8 v3, p4, 0x30

    if-nez v3, :cond_5

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v1, v3

    :cond_5
    :goto_3
    and-int/lit16 v3, p4, 0x180

    if-nez v3, :cond_7

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x100

    goto :goto_4

    :cond_6
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v1, v3

    :cond_7
    and-int/lit16 v3, v1, 0x93

    const/16 v4, 0x92

    if-eq v3, v4, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    :goto_5
    and-int/lit8 v4, v1, 0x1

    invoke-virtual {p3, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_b

    if-eqz v0, :cond_9

    sget-object p0, LH0/n;->a:LH0/n;

    :cond_9
    if-eqz v2, :cond_a

    sget-object p1, LU/j;->a:LU/c;

    :cond_a
    new-instance v0, LT/d0;

    const/4 v2, 0x1

    invoke-direct {v0, p2, v2, p1}, LT/d0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v2, 0x33468687

    invoke-static {v2, v0, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    shr-int/lit8 v2, v1, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0x180

    shl-int/lit8 v1, v1, 0x3

    and-int/lit8 v1, v1, 0x70

    or-int/2addr v1, v2

    invoke-static {p1, p0, v0, p3, v1}, LU/j;->a(LU/c;LH0/q;LD0/g;Lv0/r;I)V

    :goto_6
    move-object v3, p0

    move-object v4, p1

    goto :goto_7

    :cond_b
    invoke-virtual {p3}, Lv0/r;->U()V

    goto :goto_6

    :goto_7
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p0

    if-eqz p0, :cond_c

    new-instance p1, LU/g;

    move-object v2, p1

    move-object v5, p2

    move v6, p4

    move v7, p5

    invoke-direct/range {v2 .. v7}, LU/g;-><init>(LH0/q;LU/c;LK4/c;II)V

    iput-object p1, p0, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final c(Ljava/lang/String;ZLU/c;LH0/q;LK4/f;LK4/a;Lv0/r;I)V
    .locals 35

    move-object/from16 v12, p0

    move/from16 v13, p1

    move-object/from16 v14, p2

    move-object/from16 v15, p3

    move-object/from16 v11, p4

    move-object/from16 v10, p5

    move-object/from16 v9, p6

    move/from16 v8, p7

    const/4 v0, 0x0

    const/4 v7, 0x1

    const v1, -0x3d3c5ad4

    invoke-virtual {v9, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v8, 0x6

    if-nez v1, :cond_1

    invoke-virtual {v9, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v8

    goto :goto_1

    :cond_1
    move v1, v8

    :goto_1
    and-int/lit8 v3, v8, 0x30

    const/16 v4, 0x20

    if-nez v3, :cond_3

    invoke-virtual {v9, v13}, Lv0/r;->g(Z)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v1, v3

    :cond_3
    and-int/lit16 v3, v8, 0x180

    if-nez v3, :cond_5

    invoke-virtual {v9, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x100

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v1, v3

    :cond_5
    and-int/lit16 v3, v8, 0xc00

    if-nez v3, :cond_7

    invoke-virtual {v9, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x800

    goto :goto_4

    :cond_6
    const/16 v3, 0x400

    :goto_4
    or-int/2addr v1, v3

    :cond_7
    and-int/lit16 v3, v8, 0x6000

    if-nez v3, :cond_9

    invoke-virtual {v9, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v3, 0x4000

    goto :goto_5

    :cond_8
    const/16 v3, 0x2000

    :goto_5
    or-int/2addr v1, v3

    :cond_9
    const/high16 v3, 0x30000

    and-int/2addr v3, v8

    const/high16 v5, 0x20000

    if-nez v3, :cond_b

    invoke-virtual {v9, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    move v3, v5

    goto :goto_6

    :cond_a
    const/high16 v3, 0x10000

    :goto_6
    or-int/2addr v1, v3

    :cond_b
    const v3, 0x12493

    and-int/2addr v3, v1

    const v6, 0x12492

    if-eq v3, v6, :cond_c

    move v3, v7

    goto :goto_7

    :cond_c
    move v3, v0

    :goto_7
    and-int/lit8 v6, v1, 0x1

    invoke-virtual {v9, v6, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_1b

    sget-object v3, LU/f;->f:LH0/g;

    sget-object v6, LY/i;->a:LY/b;

    sget v6, LU/f;->h:F

    invoke-static {v6}, LY/i;->g(F)LY/g;

    move-result-object v7

    and-int/lit8 v2, v1, 0x70

    if-ne v2, v4, :cond_d

    const/4 v2, 0x1

    goto :goto_8

    :cond_d
    move v2, v0

    :goto_8
    const/high16 v4, 0x70000

    and-int/2addr v4, v1

    if-ne v4, v5, :cond_e

    const/4 v4, 0x1

    goto :goto_9

    :cond_e
    move v4, v0

    :goto_9
    or-int/2addr v2, v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_f

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v4, v2, :cond_10

    :cond_f
    new-instance v4, LU/h;

    invoke-direct {v4, v13, v10, v0}, LU/h;-><init>(ZLK4/a;I)V

    invoke-virtual {v9, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LK4/a;

    invoke-static {v15, v13, v12, v4}, Landroidx/compose/foundation/a;->d(LH0/q;ZLjava/lang/String;LK4/a;)LH0/q;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/foundation/layout/c;->n(LH0/q;)LH0/q;

    move-result-object v2

    const/4 v5, 0x0

    const/4 v4, 0x2

    invoke-static {v6, v5, v4, v2}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v2

    const/16 v4, 0x36

    invoke-static {v7, v3, v9, v4}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v4, v9, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v7, v9, Lv0/r;->S:Z

    if-eqz v7, :cond_11

    invoke-virtual {v9, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_a

    :cond_11
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_a
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v3, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v0, v9, Lv0/r;->S:Z

    if-nez v0, :cond_12

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    :cond_12
    invoke-static {v4, v9, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez v11, :cond_14

    const v0, -0x586c6915

    invoke-virtual {v9, v0}, Lv0/r;->Z(I)V

    const/4 v0, 0x0

    invoke-virtual {v9, v0}, Lv0/r;->p(Z)V

    goto/16 :goto_d

    :cond_14
    const v2, -0x586c6914

    invoke-virtual {v9, v2}, Lv0/r;->Z(I)V

    sget-object v19, LH0/n;->a:LH0/n;

    sget v23, LU/f;->j:F

    const/16 v24, 0x2

    const/16 v21, 0x0

    move/from16 v20, v23

    move/from16 v22, v23

    invoke-static/range {v19 .. v24}, Landroidx/compose/foundation/layout/c;->j(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    sget-object v4, LH0/c;->I:LH0/h;

    const/4 v8, 0x0

    invoke-static {v4, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v10, v9, Lv0/r;->T:J

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v2, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v11, v9, Lv0/r;->S:Z

    if-eqz v11, :cond_15

    invoke-virtual {v9, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_15
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_b
    invoke-static {v7, v4, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v3, v10, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v9, Lv0/r;->S:Z

    if-nez v3, :cond_16

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    :cond_16
    invoke-static {v8, v9, v8, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    invoke-static {v0, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v13, :cond_18

    iget-wide v2, v14, LU/c;->c:J

    goto :goto_c

    :cond_18
    iget-wide v2, v14, LU/c;->e:J

    :goto_c
    new-instance v0, LO0/u;

    invoke-direct {v0, v2, v3}, LO0/u;-><init>(J)V

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    move-object/from16 v11, p4

    invoke-interface {v11, v0, v9, v3}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    invoke-virtual {v9, v0}, Lv0/r;->p(Z)V

    invoke-virtual {v9, v2}, Lv0/r;->p(Z)V

    :goto_d
    if-eqz v13, :cond_19

    iget-wide v2, v14, LU/c;->b:J

    :goto_e
    move-wide/from16 v20, v2

    goto :goto_f

    :cond_19
    iget-wide v2, v14, LU/c;->d:J

    goto :goto_e

    :goto_f
    new-instance v2, Lr1/N;

    sget-wide v22, LU/f;->m:J

    sget-object v24, LU/f;->n:Lv1/y;

    sget-wide v26, LU/f;->p:J

    sget v29, LU/f;->g:I

    sget-wide v30, LU/f;->o:J

    const/16 v33, 0x0

    const v34, 0xfd7f78

    const/16 v25, 0x0

    const/16 v28, 0x0

    const/16 v32, 0x0

    move-object/from16 v19, v2

    invoke-direct/range {v19 .. v34}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    const/high16 v0, 0x3f800000    # 1.0f

    float-to-double v3, v0

    const-wide/16 v5, 0x0

    cmpl-double v3, v3, v5

    if-lez v3, :cond_1a

    goto :goto_10

    :cond_1a
    const-string v3, "invalid weight; must be greater than zero"

    invoke-static {v3}, LZ/a;->a(Ljava/lang/String;)V

    :goto_10
    new-instance v3, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v4, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v0, v4}, LO3/y3;->b(FF)F

    move-result v0

    const/4 v7, 0x1

    invoke-direct {v3, v0, v7}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    and-int/lit8 v0, v1, 0xe

    const/high16 v1, 0x180000

    or-int v10, v0, v1

    const/4 v8, 0x0

    const/16 v16, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x3b8

    move-object/from16 v0, p0

    move-object v1, v3

    move-object v3, v4

    move v4, v5

    move v5, v6

    move/from16 v6, v17

    move v7, v8

    move-object/from16 v8, v16

    move-object/from16 v9, p6

    move/from16 v11, v18

    invoke-static/range {v0 .. v11}, Lf0/O;->a(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;II)V

    move-object/from16 v0, p6

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_1b
    move-object v0, v9

    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_11
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_1c

    new-instance v9, LU/i;

    move-object v0, v9

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LU/i;-><init>(Ljava/lang/String;ZLU/c;LH0/q;LK4/f;LK4/a;I)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_1c
    return-void
.end method
