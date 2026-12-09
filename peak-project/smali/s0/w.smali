.class public abstract Ls0/w;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lr0/h;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Lr0/h;

    const v1, 0x3da3d70a    # 0.08f

    const v2, 0x3dcccccd    # 0.1f

    const v3, 0x3e23d70a    # 0.16f

    invoke-direct {v0, v3, v2, v1, v2}, Lr0/h;-><init>(FFFF)V

    sput-object v0, Ls0/w;->a:Lr0/h;

    return-void
.end method

.method public static final a(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V
    .locals 19

    move-object/from16 v2, p1

    move/from16 v14, p2

    move-object/from16 v15, p4

    move-object/from16 v1, p6

    move-object/from16 v0, p7

    move-object/from16 v13, p8

    move-object/from16 v12, p9

    move/from16 v11, p10

    const v3, 0x26c01063

    invoke-virtual {v12, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v11, 0x6

    const/4 v4, 0x4

    move-object/from16 v10, p0

    if-nez v3, :cond_1

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int v3, v11, v4

    goto :goto_1

    :cond_1
    move v3, v11

    :goto_1
    and-int/lit8 v4, v11, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v12, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v3, v4

    :cond_3
    and-int/lit16 v4, v11, 0x180

    const/16 v5, 0x100

    if-nez v4, :cond_5

    invoke-virtual {v12, v14}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v3, v5

    :cond_5
    and-int/lit16 v4, v11, 0xc00

    move-object/from16 v9, p3

    if-nez v4, :cond_7

    invoke-virtual {v12, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v3, v4

    :cond_7
    and-int/lit16 v4, v11, 0x6000

    if-nez v4, :cond_9

    invoke-virtual {v12, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    and-int/2addr v4, v11

    move-object/from16 v8, p5

    if-nez v4, :cond_b

    invoke-virtual {v12, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    and-int/2addr v4, v11

    const/4 v5, 0x0

    if-nez v4, :cond_d

    invoke-virtual {v12, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/high16 v4, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v4, 0x80000

    :goto_7
    or-int/2addr v3, v4

    :cond_d
    const/high16 v4, 0xc00000

    and-int/2addr v4, v11

    if-nez v4, :cond_f

    invoke-virtual {v12, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    const/high16 v4, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v4, 0x400000

    :goto_8
    or-int/2addr v3, v4

    :cond_f
    const/high16 v4, 0x6000000

    and-int/2addr v4, v11

    if-nez v4, :cond_11

    invoke-virtual {v12, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_10

    const/high16 v4, 0x4000000

    goto :goto_9

    :cond_10
    const/high16 v4, 0x2000000

    :goto_9
    or-int/2addr v3, v4

    :cond_11
    const/high16 v4, 0x30000000

    and-int/2addr v4, v11

    if-nez v4, :cond_13

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    const/high16 v4, 0x20000000

    goto :goto_a

    :cond_12
    const/high16 v4, 0x10000000

    :goto_a
    or-int/2addr v3, v4

    :cond_13
    const v4, 0x12492493

    and-int/2addr v3, v4

    const v4, 0x12492492

    if-ne v3, v4, :cond_15

    invoke-virtual/range {p9 .. p9}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_14

    goto :goto_b

    :cond_14
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object v15, v12

    goto/16 :goto_11

    :cond_15
    :goto_b
    invoke-virtual/range {p9 .. p9}, Lv0/r;->W()V

    and-int/lit8 v3, v11, 0x1

    if-eqz v3, :cond_17

    invoke-virtual/range {p9 .. p9}, Lv0/r;->A()Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_c

    :cond_16
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    :cond_17
    :goto_c
    invoke-virtual/range {p9 .. p9}, Lv0/r;->q()V

    const v3, -0xe413d8f

    invoke-virtual {v12, v3}, Lv0/r;->Z(I)V

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-nez v0, :cond_19

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_18

    new-instance v4, LW/i;

    invoke-direct {v4}, LW/i;-><init>()V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v4, LW/i;

    move-object/from16 v16, v4

    goto :goto_d

    :cond_19
    move-object/from16 v16, v0

    :goto_d
    const/4 v3, 0x0

    invoke-virtual {v12, v3}, Lv0/r;->p(Z)V

    if-eqz v14, :cond_1a

    iget-wide v4, v15, Ls0/a;->a:J

    :goto_e
    move-wide v6, v4

    goto :goto_f

    :cond_1a
    iget-wide v4, v15, Ls0/a;->c:J

    goto :goto_e

    :goto_f
    if-eqz v14, :cond_1b

    iget-wide v4, v15, Ls0/a;->b:J

    goto :goto_10

    :cond_1b
    iget-wide v4, v15, Ls0/a;->d:J

    :goto_10
    const v3, -0xe4123e0

    invoke-virtual {v12, v3}, Lv0/r;->Z(I)V

    const/4 v3, 0x0

    invoke-virtual {v12, v3}, Lv0/r;->p(Z)V

    int-to-float v0, v3

    sget-object v3, Ls0/f;->I:Ls0/f;

    invoke-static {v2, v3}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v18

    new-instance v3, Ls0/g;

    invoke-direct {v3, v4, v5, v1, v13}, Ls0/g;-><init>(JLY/b0;LD0/g;)V

    const v1, 0x3902db2e

    invoke-static {v1, v3, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/4 v3, 0x0

    int-to-float v3, v3

    sget-object v2, Ls0/a0;->a:Lv0/B;

    invoke-virtual {v12, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v8, v17

    check-cast v8, LD1/f;

    iget v8, v8, LD1/f;->I:F

    add-float/2addr v8, v3

    sget-object v3, Ls0/m;->a:Lv0/B;

    new-instance v9, LO0/u;

    invoke-direct {v9, v4, v5}, LO0/u;-><init>(J)V

    invoke-virtual {v3, v9}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v3

    new-instance v4, LD1/f;

    invoke-direct {v4, v8}, LD1/f;-><init>(F)V

    invoke-virtual {v2, v4}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v2

    filled-new-array {v3, v2}, [Lq/u0;

    move-result-object v2

    new-instance v9, Ls0/Z;

    move-object v3, v9

    move-object/from16 v4, v18

    move-object/from16 v5, p3

    move-object v14, v9

    move-object/from16 v9, v16

    move/from16 v10, p2

    move-object/from16 v11, p0

    move-object v15, v12

    move v12, v0

    move-object v13, v1

    invoke-direct/range {v3 .. v13}, Ls0/Z;-><init>(LH0/q;LO0/P;JFLW/i;ZLK4/a;FLD0/g;)V

    const v0, 0x4c46b75c    # 5.209227E7f

    invoke-static {v0, v14, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/16 v1, 0x38

    invoke-static {v2, v0, v15, v1}, Lv0/b;->b([Lq/u0;LD0/g;Lv0/r;I)V

    :goto_11
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v12

    if-eqz v12, :cond_1c

    new-instance v13, Ls0/h;

    const/4 v11, 0x0

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p10

    invoke-direct/range {v0 .. v11}, Ls0/h;-><init>(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;II)V

    iput-object v13, v12, Lv0/p0;->d:LK4/e;

    :cond_1c
    return-void
.end method

.method public static final b(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V
    .locals 24

    move-object/from16 v11, p9

    move/from16 v12, p10

    const/4 v0, 0x1

    const v1, -0x7d8d8bca

    invoke-virtual {v11, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v12, 0x6

    move-object/from16 v13, p0

    if-nez v1, :cond_1

    invoke-virtual {v11, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v12

    goto :goto_1

    :cond_1
    move v1, v12

    :goto_1
    or-int/lit16 v2, v1, 0x1b0

    and-int/lit16 v3, v12, 0xc00

    if-nez v3, :cond_2

    or-int/lit16 v2, v1, 0x5b0

    :cond_2
    and-int/lit16 v1, v12, 0x6000

    if-nez v1, :cond_3

    or-int/lit16 v2, v2, 0x2000

    :cond_3
    const/high16 v1, 0x6db0000

    or-int/2addr v1, v2

    const/high16 v2, 0x30000000

    and-int/2addr v2, v12

    move-object/from16 v14, p8

    if-nez v2, :cond_5

    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/high16 v2, 0x20000000

    goto :goto_2

    :cond_4
    const/high16 v2, 0x10000000

    :goto_2
    or-int/2addr v1, v2

    :cond_5
    const v2, 0x12492493

    and-int/2addr v2, v1

    const v3, 0x12492492

    if-ne v2, v3, :cond_7

    invoke-virtual/range {p9 .. p9}, Lv0/r;->D()Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    goto/16 :goto_6

    :cond_7
    :goto_3
    invoke-virtual/range {p9 .. p9}, Lv0/r;->W()V

    and-int/lit8 v2, v12, 0x1

    const v3, -0xfc01

    if-eqz v2, :cond_9

    invoke-virtual/range {p9 .. p9}, Lv0/r;->A()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    and-int v0, v1, v3

    move-object/from16 v15, p1

    move/from16 v16, p2

    move-object/from16 v17, p3

    move-object/from16 v18, p4

    move-object/from16 v19, p5

    move-object/from16 v20, p6

    move-object/from16 v21, p7

    goto :goto_5

    :cond_9
    :goto_4
    sget-object v2, LH0/n;->a:LH0/n;

    sget-object v4, Ls0/b;->a:LY/c0;

    const/4 v4, 0x5

    invoke-static {v4, v11}, Ls0/B;->a(ILv0/r;)LO0/P;

    move-result-object v4

    sget-object v5, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v11, v5}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ls0/i;

    iget-object v6, v5, Ls0/i;->K:Ls0/a;

    if-nez v6, :cond_a

    new-instance v6, Ls0/a;

    sget-wide v20, LO0/u;->f:J

    const/16 v7, 0x1a

    invoke-static {v5, v7}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v18

    const/16 v7, 0x12

    invoke-static {v5, v7}, Ls0/k;->a(Ls0/i;I)J

    move-result-wide v7

    const v9, 0x3ec28f5c    # 0.38f

    invoke-static {v7, v8, v9}, LO0/u;->b(JF)J

    move-result-wide v22

    move-object v15, v6

    move-wide/from16 v16, v20

    invoke-direct/range {v15 .. v23}, Ls0/a;-><init>(JJJJ)V

    iput-object v6, v5, Ls0/i;->K:Ls0/a;

    :cond_a
    and-int/2addr v1, v3

    sget-object v3, Ls0/b;->a:LY/c0;

    const/4 v5, 0x0

    move/from16 v16, v0

    move v0, v1

    move-object v15, v2

    move-object/from16 v20, v3

    move-object/from16 v17, v4

    move-object/from16 v19, v5

    move-object/from16 v21, v19

    move-object/from16 v18, v6

    :goto_5
    invoke-virtual/range {p9 .. p9}, Lv0/r;->q()V

    const v1, 0x7ffffffe

    and-int v10, v0, v1

    move-object/from16 v0, p0

    move-object v1, v15

    move/from16 v2, v16

    move-object/from16 v3, v17

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    invoke-static/range {v0 .. v10}, Ls0/w;->a(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;Lv0/r;I)V

    move-object v2, v15

    move/from16 v3, v16

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v19

    move-object/from16 v7, v20

    move-object/from16 v8, v21

    :goto_6
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_b

    new-instance v11, Ls0/h;

    const/16 v16, 0x1

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v9, p8

    move/from16 v10, p10

    move-object v12, v11

    move/from16 v11, v16

    invoke-direct/range {v0 .. v11}, Ls0/h;-><init>(LK4/a;LH0/q;ZLO0/P;Ls0/a;Ls0/w;LY/b0;LW/i;LD0/g;II)V

    iput-object v12, v15, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method
