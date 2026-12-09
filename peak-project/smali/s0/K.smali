.class public final Ls0/K;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ls0/K;

.field public static final b:F

.field public static final c:F

.field public static final d:LO0/j;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ls0/K;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ls0/K;->a:Ls0/K;

    sget v0, Lu0/h;->e:F

    sput v0, Ls0/K;->b:F

    sput v0, Ls0/K;->c:F

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v0

    sput-object v0, Ls0/K;->d:LO0/j;

    return-void
.end method

.method public static c(LQ0/d;JJJFF)V
    .locals 20

    invoke-static/range {p7 .. p7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p7 .. p7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v2, v5

    or-long v18, v0, v2

    invoke-static/range {p8 .. p8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p8 .. p8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v0, v4

    and-long/2addr v2, v5

    or-long v16, v0, v2

    invoke-static/range {p1 .. p2}, LN0/b;->e(J)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, LO3/X2;->a(FF)J

    move-result-wide v0

    invoke-static/range {p3 .. p4}, LN0/e;->d(J)F

    move-result v2

    invoke-static/range {p3 .. p4}, LN0/e;->b(J)F

    move-result v3

    invoke-static {v2, v3}, LO3/a3;->a(FF)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object v0

    new-instance v1, LN0/d;

    iget v8, v0, LN0/c;->a:F

    iget v9, v0, LN0/c;->b:F

    iget v10, v0, LN0/c;->c:F

    iget v11, v0, LN0/c;->d:F

    move-object v7, v1

    move-wide/from16 v12, v18

    move-wide/from16 v14, v16

    invoke-direct/range {v7 .. v19}, LN0/d;-><init>(FFFFJJJJ)V

    sget-object v0, Ls0/K;->d:LO0/j;

    invoke-static {v0, v1}, LO0/j;->b(LO0/j;LN0/d;)V

    const/16 v7, 0x3c

    const/4 v6, 0x0

    move-object/from16 v2, p0

    move-object v3, v0

    move-wide/from16 v4, p5

    invoke-static/range {v2 .. v7}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V

    iget-object v0, v0, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    return-void
.end method

.method public static d(Ls0/i;)Ls0/C;
    .locals 27

    move-object/from16 v0, p0

    iget-object v1, v0, Ls0/i;->L:Ls0/C;

    if-nez v1, :cond_0

    new-instance v1, Ls0/C;

    sget v2, Lu0/h;->a:F

    const/16 v2, 0x1a

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v3

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v5

    const/16 v7, 0x20

    invoke-static {v0, v7}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v8

    invoke-static {v0, v7}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v10

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v23

    const/16 v2, 0x12

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v12

    const v7, 0x3ec28f5c    # 0.38f

    invoke-static {v12, v13, v7}, LO0/u;->b(JF)J

    move-result-wide v12

    iget-wide v14, v0, Ls0/i;->p:J

    invoke-static {v12, v13, v14, v15}, LO0/q;->m(JJ)J

    move-result-wide v13

    move-wide/from16 v25, v13

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v12

    invoke-static {v12, v13, v7}, LO0/u;->b(JF)J

    move-result-wide v15

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v12

    const v14, 0x3df5c28f    # 0.12f

    invoke-static {v12, v13, v14}, LO0/u;->b(JF)J

    move-result-wide v17

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v12

    invoke-static {v12, v13, v14}, LO0/u;->b(JF)J

    move-result-wide v19

    invoke-static {v0, v2}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v12

    invoke-static {v12, v13, v7}, LO0/u;->b(JF)J

    move-result-wide v21

    move-object v2, v1

    move-wide v7, v8

    move-wide v9, v10

    move-wide/from16 v11, v23

    move-wide/from16 v13, v25

    invoke-direct/range {v2 .. v22}, Ls0/C;-><init>(JJJJJJJJJJ)V

    iput-object v1, v0, Ls0/i;->L:Ls0/C;

    :cond_0
    return-object v1
.end method


# virtual methods
.method public final a(LW/i;LH0/q;Ls0/C;ZJLv0/r;I)V
    .locals 17

    move-object/from16 v2, p1

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v0, p7

    move/from16 v8, p8

    const/4 v1, 0x1

    const v3, -0x114d4821

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v8, 0x6

    const/4 v6, 0x2

    const/4 v7, 0x4

    if-nez v3, :cond_1

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v7

    goto :goto_0

    :cond_0
    move v3, v6

    :goto_0
    or-int/2addr v3, v8

    goto :goto_1

    :cond_1
    move v3, v8

    :goto_1
    or-int/lit8 v3, v3, 0x30

    and-int/lit16 v9, v8, 0x180

    if-nez v9, :cond_3

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    const/16 v9, 0x100

    goto :goto_2

    :cond_2
    const/16 v9, 0x80

    :goto_2
    or-int/2addr v3, v9

    :cond_3
    and-int/lit16 v9, v8, 0xc00

    if-nez v9, :cond_5

    invoke-virtual {v0, v5}, Lv0/r;->g(Z)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x800

    goto :goto_3

    :cond_4
    const/16 v9, 0x400

    :goto_3
    or-int/2addr v3, v9

    :cond_5
    or-int/lit16 v3, v3, 0x6000

    const/high16 v9, 0x30000

    and-int/2addr v9, v8

    if-nez v9, :cond_7

    move-object/from16 v9, p0

    invoke-virtual {v0, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    const/high16 v10, 0x20000

    goto :goto_4

    :cond_6
    const/high16 v10, 0x10000

    :goto_4
    or-int/2addr v3, v10

    goto :goto_5

    :cond_7
    move-object/from16 v9, p0

    :goto_5
    const v10, 0x12493

    and-int/2addr v10, v3

    const v11, 0x12492

    if-ne v10, v11, :cond_9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->D()Z

    move-result v10

    if-nez v10, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v3, p2

    move-wide/from16 v6, p5

    goto/16 :goto_c

    :cond_9
    :goto_6
    invoke-virtual/range {p7 .. p7}, Lv0/r;->W()V

    and-int/lit8 v10, v8, 0x1

    if-eqz v10, :cond_b

    invoke-virtual/range {p7 .. p7}, Lv0/r;->A()Z

    move-result v10

    if-eqz v10, :cond_a

    goto :goto_7

    :cond_a
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v10, p2

    move-wide/from16 v11, p5

    goto :goto_8

    :cond_b
    :goto_7
    sget-object v10, LH0/n;->a:LH0/n;

    sget-wide v11, Ls0/W;->c:J

    :goto_8
    invoke-virtual/range {p7 .. p7}, Lv0/r;->q()V

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-ne v13, v14, :cond_c

    new-instance v13, LF0/v;

    invoke-direct {v13}, LF0/v;-><init>()V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v13, LF0/v;

    and-int/lit8 v3, v3, 0xe

    if-ne v3, v7, :cond_d

    goto :goto_9

    :cond_d
    const/4 v1, 0x0

    :goto_9
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v1, :cond_e

    if-ne v3, v14, :cond_f

    :cond_e
    new-instance v3, Ls0/E;

    const/4 v1, 0x0

    invoke-direct {v3, v2, v13, v1}, Ls0/E;-><init>(LW/i;LF0/v;LB4/d;)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v3, LK4/e;

    invoke-static {v3, v2, v0}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v13}, LF0/v;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_10

    invoke-static {v11, v12}, LD1/h;->b(J)F

    move-result v1

    int-to-float v3, v6

    div-float/2addr v1, v3

    invoke-static {v11, v12}, LD1/h;->a(J)F

    move-result v3

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v13, v1

    const/16 v1, 0x20

    shl-long/2addr v6, v1

    const-wide v15, 0xffffffffL

    and-long/2addr v13, v15

    or-long/2addr v6, v13

    goto :goto_a

    :cond_10
    move-wide v6, v11

    :goto_a
    sget-object v1, Landroidx/compose/foundation/layout/c;->a:Landroidx/compose/foundation/layout/FillElement;

    invoke-static {v6, v7}, LD1/h;->b(J)F

    move-result v1

    invoke-static {v6, v7}, LD1/h;->a(J)F

    move-result v3

    invoke-static {v10, v1, v3}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v1

    invoke-static {v1, v2}, Landroidx/compose/foundation/a;->f(LH0/q;LW/i;)LH0/q;

    move-result-object v1

    if-eqz v5, :cond_11

    iget-wide v6, v4, Ls0/C;->a:J

    goto :goto_b

    :cond_11
    iget-wide v6, v4, Ls0/C;->f:J

    :goto_b
    sget v3, Lu0/h;->a:F

    const/4 v3, 0x5

    invoke-static {v3, v0}, Ls0/B;->a(ILv0/r;)LO0/P;

    move-result-object v3

    invoke-static {v1, v6, v7, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    invoke-static {v1, v0}, LY/c;->d(LH0/q;Lv0/r;)V

    move-object v3, v10

    move-wide v6, v11

    :goto_c
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_12

    new-instance v11, Ls0/F;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Ls0/F;-><init>(Ls0/K;LW/i;LH0/q;Ls0/C;ZJI)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public final b(Ls0/Y;LH0/q;ZLs0/C;LK4/e;LK4/f;FFLv0/r;I)V
    .locals 27

    move-object/from16 v14, p1

    move/from16 v15, p3

    move-object/from16 v13, p4

    move-object/from16 v12, p9

    move/from16 v11, p10

    const v0, 0x2fab503

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    or-int/lit8 v0, v0, 0x30

    and-int/lit16 v1, v11, 0x180

    const/16 v2, 0x100

    if-nez v1, :cond_3

    invoke-virtual {v12, v15}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    const/16 v1, 0x80

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0xc00

    const/16 v3, 0x800

    if-nez v1, :cond_5

    invoke-virtual {v12, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    const/16 v1, 0x400

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v11, 0x6000

    if-nez v1, :cond_6

    or-int/lit16 v0, v0, 0x2000

    :cond_6
    const/high16 v1, 0xdb0000

    or-int/2addr v0, v1

    const/high16 v1, 0x6000000

    and-int/2addr v1, v11

    move-object/from16 v10, p0

    if-nez v1, :cond_8

    invoke-virtual {v12, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/high16 v1, 0x4000000

    goto :goto_4

    :cond_7
    const/high16 v1, 0x2000000

    :goto_4
    or-int/2addr v0, v1

    :cond_8
    const v1, 0x2492493

    and-int/2addr v1, v0

    const v4, 0x2492492

    if-ne v1, v4, :cond_a

    invoke-virtual/range {p9 .. p9}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v3, p2

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move-object v15, v12

    goto/16 :goto_15

    :cond_a
    :goto_5
    invoke-virtual/range {p9 .. p9}, Lv0/r;->W()V

    and-int/lit8 v1, v11, 0x1

    sget-object v4, Lv0/n;->a:Lv0/U;

    const v5, -0xe001

    const/4 v6, 0x1

    const/4 v8, 0x0

    if-eqz v1, :cond_c

    invoke-virtual/range {p9 .. p9}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_6

    :cond_b
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    and-int/2addr v0, v5

    move-object/from16 v9, p2

    move-object/from16 v7, p5

    move-object/from16 v16, p6

    move/from16 v17, p7

    move/from16 v18, p8

    goto :goto_9

    :cond_c
    :goto_6
    sget-object v1, LH0/n;->a:LH0/n;

    and-int/lit16 v7, v0, 0x1c00

    xor-int/lit16 v7, v7, 0xc00

    if-le v7, v3, :cond_d

    invoke-virtual {v12, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e

    :cond_d
    and-int/lit16 v7, v0, 0xc00

    if-ne v7, v3, :cond_f

    :cond_e
    move v3, v6

    goto :goto_7

    :cond_f
    move v3, v8

    :goto_7
    and-int/lit16 v7, v0, 0x380

    if-ne v7, v2, :cond_10

    move v2, v6

    goto :goto_8

    :cond_10
    move v2, v8

    :goto_8
    or-int/2addr v2, v3

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_11

    if-ne v3, v4, :cond_12

    :cond_11
    new-instance v3, Ls0/G;

    invoke-direct {v3, v13, v15}, Ls0/G;-><init>(Ls0/C;Z)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v2, v3

    check-cast v2, LK4/e;

    and-int/2addr v0, v5

    sget-object v3, Ls0/H;->I:Ls0/H;

    sget v5, Ls0/W;->d:F

    sget v7, Ls0/W;->e:F

    move-object v9, v1

    move-object/from16 v16, v3

    move/from16 v17, v5

    move/from16 v18, v7

    move-object v7, v2

    :goto_9
    invoke-virtual/range {p9 .. p9}, Lv0/r;->q()V

    invoke-virtual {v13, v15, v8}, Ls0/C;->a(ZZ)J

    move-result-wide v2

    move-object/from16 p2, v9

    invoke-virtual {v13, v15, v6}, Ls0/C;->a(ZZ)J

    move-result-wide v8

    if-eqz v15, :cond_13

    move-object/from16 p5, v7

    iget-wide v6, v13, Ls0/C;->e:J

    goto :goto_a

    :cond_13
    move-object/from16 p5, v7

    iget-wide v5, v13, Ls0/C;->j:J

    move-wide v6, v5

    :goto_a
    if-eqz v15, :cond_14

    move-wide/from16 p6, v2

    iget-wide v1, v13, Ls0/C;->c:J

    :goto_b
    move-wide v2, v1

    goto :goto_c

    :cond_14
    move-wide/from16 p6, v2

    iget-wide v1, v13, Ls0/C;->h:J

    goto :goto_b

    :goto_c
    const/high16 v1, 0x3f800000    # 1.0f

    move-object/from16 v5, p2

    invoke-static {v5, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    sget v5, Ls0/W;->a:F

    invoke-static {v1, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v20

    sget-object v1, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v12, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    sget-object v5, LD1/m;->J:LD1/m;

    const/16 v21, 0x0

    if-ne v1, v5, :cond_15

    const/high16 v1, 0x43340000    # 180.0f

    move/from16 v22, v1

    goto :goto_d

    :cond_15
    move/from16 v22, v21

    :goto_d
    cmpg-float v1, v22, v21

    if-nez v1, :cond_16

    :goto_e
    move-object/from16 v5, v20

    goto :goto_f

    :cond_16
    const/16 v24, 0x0

    const v25, 0x7feff

    const/16 v21, 0x0

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Landroidx/compose/ui/graphics/a;->c(LH0/q;FFLO0/P;ZI)LH0/q;

    move-result-object v20

    goto :goto_e

    :goto_f
    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move-wide/from16 v10, p6

    invoke-virtual {v12, v10, v11}, Lv0/r;->e(J)Z

    move-result v20

    or-int v1, v1, v20

    invoke-virtual {v12, v8, v9}, Lv0/r;->e(J)Z

    move-result v20

    or-int v1, v1, v20

    invoke-virtual {v12, v6, v7}, Lv0/r;->e(J)Z

    move-result v20

    or-int v1, v1, v20

    invoke-virtual {v12, v2, v3}, Lv0/r;->e(J)Z

    move-result v20

    or-int v1, v1, v20

    const/high16 v20, 0x380000

    move-wide/from16 v21, v2

    and-int v2, v0, v20

    const/high16 v3, 0x100000

    if-ne v2, v3, :cond_17

    const/4 v2, 0x1

    goto :goto_10

    :cond_17
    const/4 v2, 0x0

    :goto_10
    or-int/2addr v1, v2

    const/high16 v2, 0x1c00000

    and-int/2addr v2, v0

    const/high16 v3, 0x800000

    if-ne v2, v3, :cond_18

    const/4 v2, 0x1

    goto :goto_11

    :cond_18
    const/4 v2, 0x0

    :goto_11
    or-int/2addr v1, v2

    move-object/from16 v2, p5

    invoke-virtual {v12, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    const/high16 v3, 0x70000

    and-int/2addr v0, v3

    const/high16 v3, 0x20000

    if-ne v0, v3, :cond_19

    const/4 v0, 0x1

    goto :goto_12

    :cond_19
    const/4 v0, 0x0

    :goto_12
    or-int/2addr v0, v1

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_1b

    if-ne v1, v4, :cond_1a

    goto :goto_13

    :cond_1a
    move-object/from16 v19, p2

    move-object/from16 v20, v2

    move-object/from16 v26, v5

    move-object v15, v12

    goto :goto_14

    :cond_1b
    :goto_13
    new-instance v4, Ls0/I;

    move-object v0, v4

    move-object/from16 v1, p1

    move-object/from16 v20, v2

    move-wide v2, v10

    move-object/from16 v10, p2

    move-object v14, v4

    move-object v11, v5

    move-wide v4, v8

    move-object/from16 v19, v10

    const/4 v10, 0x0

    move-wide/from16 v8, v21

    move v15, v10

    move/from16 v10, v17

    move-object/from16 v26, v11

    move/from16 v11, v18

    move-object v15, v12

    move-object/from16 v12, v20

    move-object/from16 v13, v16

    invoke-direct/range {v0 .. v13}, Ls0/I;-><init>(Ls0/Y;JJJJFFLK4/e;LK4/f;)V

    invoke-virtual {v15, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v14

    :goto_14
    check-cast v1, LK4/c;

    move-object/from16 v2, v26

    const/4 v0, 0x0

    invoke-static {v0, v2, v1, v15}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    move-object/from16 v7, v16

    move/from16 v8, v17

    move/from16 v9, v18

    move-object/from16 v3, v19

    move-object/from16 v6, v20

    :goto_15
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_1c

    new-instance v12, Ls0/J;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Ls0/J;-><init>(Ls0/K;Ls0/Y;LH0/q;ZLs0/C;LK4/e;LK4/f;FFI)V

    iput-object v12, v11, Lv0/p0;->d:LK4/e;

    :cond_1c
    return-void
.end method
