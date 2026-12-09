.class public abstract Ls0/W;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:F

.field public static final c:J

.field public static final d:F

.field public static final e:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, Lu0/h;->d:F

    sput v0, Ls0/W;->a:F

    sget v0, Lu0/h;->c:F

    sput v0, Ls0/W;->b:F

    sget v1, Lu0/h;->b:F

    invoke-static {v0, v1}, LO3/z;->a(FF)J

    move-result-wide v0

    sput-wide v0, Ls0/W;->c:J

    sget v0, Lu0/h;->a:F

    sput v0, Ls0/W;->d:F

    const/4 v0, 0x2

    int-to-float v0, v0

    sput v0, Ls0/W;->e:F

    return-void
.end method

.method public static final a(FLK4/c;LH0/q;ZLK4/a;Ls0/C;LW/i;ILK4/f;LK4/f;LP4/a;Lv0/r;II)V
    .locals 21

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    move/from16 v8, p7

    move-object/from16 v11, p10

    move-object/from16 v0, p11

    move/from16 v10, p12

    const v3, 0x46ffd149

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v10, 0x6

    const/4 v4, 0x2

    if-nez v3, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->c(F)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    or-int/2addr v3, v10

    goto :goto_1

    :cond_1
    move v3, v10

    :goto_1
    and-int/lit8 v7, v10, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v3, v7

    :cond_3
    and-int/lit16 v7, v10, 0x180

    if-nez v7, :cond_5

    move-object/from16 v7, p2

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x100

    goto :goto_3

    :cond_4
    const/16 v9, 0x80

    :goto_3
    or-int/2addr v3, v9

    goto :goto_4

    :cond_5
    move-object/from16 v7, p2

    :goto_4
    and-int/lit16 v9, v10, 0xc00

    if-nez v9, :cond_7

    move/from16 v9, p3

    invoke-virtual {v0, v9}, Lv0/r;->g(Z)Z

    move-result v12

    if-eqz v12, :cond_6

    const/16 v12, 0x800

    goto :goto_5

    :cond_6
    const/16 v12, 0x400

    :goto_5
    or-int/2addr v3, v12

    goto :goto_6

    :cond_7
    move/from16 v9, p3

    :goto_6
    and-int/lit16 v12, v10, 0x6000

    if-nez v12, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_8

    const/16 v12, 0x4000

    goto :goto_7

    :cond_8
    const/16 v12, 0x2000

    :goto_7
    or-int/2addr v3, v12

    :cond_9
    const/high16 v12, 0x30000

    and-int/2addr v12, v10

    move-object/from16 v15, p5

    if-nez v12, :cond_b

    invoke-virtual {v0, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    const/high16 v12, 0x20000

    goto :goto_8

    :cond_a
    const/high16 v12, 0x10000

    :goto_8
    or-int/2addr v3, v12

    :cond_b
    const/high16 v12, 0x180000

    and-int/2addr v12, v10

    move-object/from16 v14, p6

    if-nez v12, :cond_d

    invoke-virtual {v0, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c

    const/high16 v12, 0x100000

    goto :goto_9

    :cond_c
    const/high16 v12, 0x80000

    :goto_9
    or-int/2addr v3, v12

    :cond_d
    const/high16 v12, 0xc00000

    and-int/2addr v12, v10

    if-nez v12, :cond_f

    invoke-virtual {v0, v8}, Lv0/r;->d(I)Z

    move-result v12

    if-eqz v12, :cond_e

    const/high16 v12, 0x800000

    goto :goto_a

    :cond_e
    const/high16 v12, 0x400000

    :goto_a
    or-int/2addr v3, v12

    :cond_f
    const/high16 v12, 0x6000000

    and-int/2addr v12, v10

    if-nez v12, :cond_11

    move-object/from16 v12, p8

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_10

    const/high16 v16, 0x4000000

    goto :goto_b

    :cond_10
    const/high16 v16, 0x2000000

    :goto_b
    or-int v3, v3, v16

    goto :goto_c

    :cond_11
    move-object/from16 v12, p8

    :goto_c
    const/high16 v16, 0x30000000

    and-int v16, v10, v16

    move-object/from16 v15, p9

    if-nez v16, :cond_13

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_12

    const/high16 v16, 0x20000000

    goto :goto_d

    :cond_12
    const/high16 v16, 0x10000000

    :goto_d
    or-int v3, v3, v16

    :cond_13
    and-int/lit8 v16, p13, 0x6

    if-nez v16, :cond_15

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_14

    const/16 v16, 0x4

    goto :goto_e

    :cond_14
    move/from16 v16, v4

    :goto_e
    or-int v16, p13, v16

    goto :goto_f

    :cond_15
    move/from16 v16, p13

    :goto_f
    const v17, 0x12492493

    and-int v6, v3, v17

    const v13, 0x12492492

    if-ne v6, v13, :cond_17

    and-int/lit8 v6, v16, 0x3

    if-ne v6, v4, :cond_17

    invoke-virtual/range {p11 .. p11}, Lv0/r;->D()Z

    move-result v4

    if-nez v4, :cond_16

    goto :goto_10

    :cond_16
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    goto/16 :goto_14

    :cond_17
    :goto_10
    invoke-virtual/range {p11 .. p11}, Lv0/r;->W()V

    and-int/lit8 v4, v10, 0x1

    if-eqz v4, :cond_19

    invoke-virtual/range {p11 .. p11}, Lv0/r;->A()Z

    move-result v4

    if-eqz v4, :cond_18

    goto :goto_11

    :cond_18
    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    :cond_19
    :goto_11
    invoke-virtual/range {p11 .. p11}, Lv0/r;->q()V

    const/high16 v4, 0x1c00000

    and-int/2addr v4, v3

    const/high16 v6, 0x800000

    if-ne v4, v6, :cond_1a

    const/4 v4, 0x1

    goto :goto_12

    :cond_1a
    const/4 v4, 0x0

    :goto_12
    and-int/lit8 v6, v16, 0xe

    xor-int/lit8 v6, v6, 0x6

    const/4 v13, 0x4

    if-le v6, v13, :cond_1b

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1c

    :cond_1b
    and-int/lit8 v6, v16, 0x6

    if-ne v6, v13, :cond_1d

    :cond_1c
    const/4 v6, 0x1

    goto :goto_13

    :cond_1d
    const/4 v6, 0x0

    :goto_13
    or-int/2addr v4, v6

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_1e

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v6, v4, :cond_1f

    :cond_1e
    new-instance v6, Ls0/Y;

    invoke-direct {v6, v1, v8, v5, v11}, Ls0/Y;-><init>(FILK4/a;LP4/a;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    move-object v4, v6

    check-cast v4, Ls0/Y;

    iput-object v5, v4, Ls0/Y;->b:LK4/a;

    iput-object v2, v4, Ls0/Y;->e:LK4/c;

    invoke-virtual {v4, v1}, Ls0/Y;->d(F)V

    shr-int/lit8 v6, v3, 0x3

    and-int/lit16 v6, v6, 0x3f0

    shr-int/lit8 v13, v3, 0x6

    const v16, 0xe000

    and-int v13, v13, v16

    or-int/2addr v6, v13

    shr-int/lit8 v3, v3, 0x9

    const/high16 v13, 0x70000

    and-int/2addr v13, v3

    or-int/2addr v6, v13

    const/high16 v13, 0x380000

    and-int/2addr v3, v13

    or-int v20, v6, v3

    const/4 v3, 0x0

    move-object v12, v4

    move-object/from16 v13, p2

    move/from16 v14, p3

    move-object v15, v3

    move-object/from16 v16, p6

    move-object/from16 v17, p8

    move-object/from16 v18, p9

    move-object/from16 v19, p11

    invoke-static/range {v12 .. v20}, Ls0/W;->c(Ls0/Y;LH0/q;ZLs0/C;LW/i;LK4/f;LK4/f;Lv0/r;I)V

    :goto_14
    invoke-virtual/range {p11 .. p11}, Lv0/r;->t()Lv0/p0;

    move-result-object v14

    if-eqz v14, :cond_20

    new-instance v15, Ls0/P;

    move-object v0, v15

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, p12

    move/from16 v13, p13

    invoke-direct/range {v0 .. v13}, Ls0/P;-><init>(FLK4/c;LH0/q;ZLK4/a;Ls0/C;LW/i;ILK4/f;LK4/f;LP4/a;II)V

    iput-object v15, v14, Lv0/p0;->d:LK4/e;

    :cond_20
    return-void
.end method

.method public static final b(FLK4/c;LH0/q;ZLP4/a;ILK4/a;Ls0/C;LW/i;Lv0/r;I)V
    .locals 24

    move-object/from16 v14, p7

    move-object/from16 v15, p9

    move/from16 v13, p10

    const v0, -0xc0af27b

    invoke-virtual {v15, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    move/from16 v12, p0

    if-nez v0, :cond_1

    invoke-virtual {v15, v12}, Lv0/r;->c(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v13

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    and-int/lit8 v1, v13, 0x30

    move-object/from16 v11, p1

    if-nez v1, :cond_3

    invoke-virtual {v15, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    or-int/lit16 v0, v0, 0xd80

    and-int/lit16 v1, v13, 0x6000

    move-object/from16 v10, p4

    if-nez v1, :cond_5

    invoke-virtual {v15, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x4000

    goto :goto_3

    :cond_4
    const/16 v1, 0x2000

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    const/high16 v1, 0x30000

    or-int/2addr v0, v1

    const/high16 v1, 0x180000

    and-int/2addr v1, v13

    move-object/from16 v9, p6

    if-nez v1, :cond_7

    invoke-virtual {v15, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/high16 v1, 0x100000

    goto :goto_4

    :cond_6
    const/high16 v1, 0x80000

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    const/high16 v1, 0xc00000

    and-int/2addr v1, v13

    if-nez v1, :cond_9

    invoke-virtual {v15, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/high16 v1, 0x800000

    goto :goto_5

    :cond_8
    const/high16 v1, 0x400000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    const/high16 v1, 0x6000000

    or-int/2addr v0, v1

    const v1, 0x2492493

    and-int/2addr v1, v0

    const v2, 0x2492492

    if-ne v1, v2, :cond_b

    invoke-virtual/range {p9 .. p9}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_6

    :cond_a
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v9, p8

    goto/16 :goto_9

    :cond_b
    :goto_6
    invoke-virtual/range {p9 .. p9}, Lv0/r;->W()V

    and-int/lit8 v1, v13, 0x1

    if-eqz v1, :cond_d

    invoke-virtual/range {p9 .. p9}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v16, p2

    move/from16 v8, p3

    move/from16 v17, p5

    move-object/from16 v7, p8

    goto :goto_8

    :cond_d
    :goto_7
    sget-object v1, LH0/n;->a:LH0/n;

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_e

    new-instance v2, LW/i;

    invoke-direct {v2}, LW/i;-><init>()V

    invoke-virtual {v15, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v2, LW/i;

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object/from16 v16, v1

    move-object v7, v2

    move v8, v3

    move/from16 v17, v4

    :goto_8
    invoke-virtual/range {p9 .. p9}, Lv0/r;->q()V

    new-instance v1, Ls0/M;

    invoke-direct {v1, v7, v14, v8}, Ls0/M;-><init>(LW/i;Ls0/C;Z)V

    const v2, 0x125f81c1

    invoke-static {v2, v1, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v18

    new-instance v1, Ls0/N;

    invoke-direct {v1, v14, v8}, Ls0/N;-><init>(Ls0/C;Z)V

    const v2, -0x6ddd853e

    invoke-static {v2, v1, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v19

    and-int/lit8 v1, v0, 0xe

    const/high16 v2, 0x36000000

    or-int/2addr v1, v2

    and-int/lit8 v2, v0, 0x70

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x380

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x1c00

    or-int/2addr v1, v2

    shr-int/lit8 v2, v0, 0x6

    const v3, 0xe000

    and-int/2addr v3, v2

    or-int/2addr v1, v3

    const/high16 v3, 0x70000

    and-int/2addr v3, v2

    or-int/2addr v1, v3

    const/high16 v3, 0x380000

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    shl-int/lit8 v2, v0, 0x6

    const/high16 v3, 0x1c00000

    and-int/2addr v2, v3

    or-int v20, v1, v2

    shr-int/lit8 v0, v0, 0xc

    and-int/lit8 v21, v0, 0xe

    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v16

    move v3, v8

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object v6, v7

    move-object/from16 v22, v7

    move/from16 v7, v17

    move/from16 v23, v8

    move-object/from16 v8, v18

    move-object/from16 v9, v19

    move-object/from16 v10, p4

    move-object/from16 v11, p9

    move/from16 v12, v20

    move/from16 v13, v21

    invoke-static/range {v0 .. v13}, Ls0/W;->a(FLK4/c;LH0/q;ZLK4/a;Ls0/C;LW/i;ILK4/f;LK4/f;LP4/a;Lv0/r;II)V

    move-object/from16 v3, v16

    move/from16 v6, v17

    move-object/from16 v9, v22

    move/from16 v4, v23

    :goto_9
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_f

    new-instance v12, Ls0/O;

    move-object v0, v12

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Ls0/O;-><init>(FLK4/c;LH0/q;ZLP4/a;ILK4/a;Ls0/C;LW/i;I)V

    iput-object v12, v11, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method

.method public static final c(Ls0/Y;LH0/q;ZLs0/C;LW/i;LK4/f;LK4/f;Lv0/r;I)V
    .locals 17

    move-object/from16 v8, p0

    move-object/from16 v9, p7

    move/from16 v10, p8

    const v0, -0x4db7b0d2

    invoke-virtual {v9, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v10, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v9, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v10

    goto :goto_1

    :cond_1
    move v0, v10

    :goto_1
    and-int/lit8 v1, v10, 0x30

    move-object/from16 v11, p1

    if-nez v1, :cond_3

    invoke-virtual {v9, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v10, 0x180

    move/from16 v12, p2

    if-nez v1, :cond_5

    invoke-virtual {v9, v12}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v10, 0xc00

    if-nez v1, :cond_6

    or-int/lit16 v0, v0, 0x400

    :cond_6
    and-int/lit16 v1, v10, 0x6000

    move-object/from16 v13, p4

    if-nez v1, :cond_8

    invoke-virtual {v9, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/16 v1, 0x4000

    goto :goto_4

    :cond_7
    const/16 v1, 0x2000

    :goto_4
    or-int/2addr v0, v1

    :cond_8
    const/high16 v1, 0x30000

    and-int/2addr v1, v10

    move-object/from16 v14, p5

    if-nez v1, :cond_a

    invoke-virtual {v9, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/high16 v1, 0x20000

    goto :goto_5

    :cond_9
    const/high16 v1, 0x10000

    :goto_5
    or-int/2addr v0, v1

    :cond_a
    const/high16 v1, 0x180000

    and-int/2addr v1, v10

    move-object/from16 v15, p6

    if-nez v1, :cond_c

    invoke-virtual {v9, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const/high16 v1, 0x100000

    goto :goto_6

    :cond_b
    const/high16 v1, 0x80000

    :goto_6
    or-int/2addr v0, v1

    :cond_c
    const v1, 0x92493

    and-int/2addr v1, v0

    const v2, 0x92492

    if-ne v1, v2, :cond_e

    invoke-virtual/range {p7 .. p7}, Lv0/r;->D()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v4, p3

    goto :goto_a

    :cond_e
    :goto_7
    invoke-virtual/range {p7 .. p7}, Lv0/r;->W()V

    and-int/lit8 v1, v10, 0x1

    if-eqz v1, :cond_10

    invoke-virtual/range {p7 .. p7}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_8

    :cond_f
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    and-int/lit16 v0, v0, -0x1c01

    move-object/from16 v16, p3

    goto :goto_9

    :cond_10
    :goto_8
    sget-object v1, Ls0/K;->a:Ls0/K;

    sget-object v1, Ls0/k;->a:Lv0/U0;

    invoke-virtual {v9, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls0/i;

    invoke-static {v1}, Ls0/K;->d(Ls0/i;)Ls0/C;

    move-result-object v1

    and-int/lit16 v0, v0, -0x1c01

    move-object/from16 v16, v1

    :goto_9
    invoke-virtual/range {p7 .. p7}, Lv0/r;->q()V

    iget v1, v8, Ls0/Y;->a:I

    if-ltz v1, :cond_12

    shr-int/lit8 v1, v0, 0x3

    and-int/lit8 v2, v1, 0xe

    shl-int/lit8 v3, v0, 0x3

    and-int/lit8 v3, v3, 0x70

    or-int/2addr v2, v3

    and-int/lit16 v0, v0, 0x380

    or-int/2addr v0, v2

    and-int/lit16 v2, v1, 0x1c00

    or-int/2addr v0, v2

    const v2, 0xe000

    and-int/2addr v2, v1

    or-int/2addr v0, v2

    const/high16 v2, 0x70000

    and-int/2addr v1, v2

    or-int v7, v0, v1

    move-object/from16 v0, p1

    move-object/from16 v1, p0

    move/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    invoke-static/range {v0 .. v7}, Ls0/W;->d(LH0/q;Ls0/Y;ZLW/i;LK4/f;LK4/f;Lv0/r;I)V

    move-object/from16 v4, v16

    :goto_a
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_11

    new-instance v7, Ls0/L;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object v11, v7

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Ls0/L;-><init>(Ls0/Y;LH0/q;ZLs0/C;LW/i;LK4/f;LK4/f;I)V

    iput-object v11, v9, Lv0/p0;->d:LK4/e;

    :cond_11
    return-void

    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "steps should be >= 0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final d(LH0/q;Ls0/Y;ZLW/i;LK4/f;LK4/f;Lv0/r;I)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v0, p5

    move-object/from16 v11, p6

    move/from16 v10, p7

    const/4 v8, 0x1

    const v2, 0x52e8d309    # 4.999865E11f

    invoke-virtual {v11, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v10, 0x6

    const/4 v3, 0x4

    if-nez v2, :cond_1

    invoke-virtual {v11, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v10

    goto :goto_1

    :cond_1
    move v2, v10

    :goto_1
    and-int/lit8 v4, v10, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v11, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    :cond_3
    and-int/lit16 v4, v10, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v11, v13}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v2, v4

    :cond_5
    and-int/lit16 v4, v10, 0xc00

    if-nez v4, :cond_7

    invoke-virtual {v11, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v2, v4

    :cond_7
    and-int/lit16 v4, v10, 0x6000

    if-nez v4, :cond_9

    invoke-virtual {v11, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x4000

    goto :goto_5

    :cond_8
    const/16 v4, 0x2000

    :goto_5
    or-int/2addr v2, v4

    :cond_9
    const/high16 v4, 0x30000

    and-int/2addr v4, v10

    if-nez v4, :cond_b

    invoke-virtual {v11, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v4, 0x10000

    :goto_6
    or-int/2addr v2, v4

    :cond_b
    move/from16 v16, v2

    const v2, 0x12493

    and-int v2, v16, v2

    const v4, 0x12492

    if-ne v2, v4, :cond_d

    invoke-virtual/range {p6 .. p6}, Lv0/r;->D()Z

    move-result v2

    if-nez v2, :cond_c

    goto :goto_7

    :cond_c
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    move-object v2, v11

    move-object v10, v12

    goto/16 :goto_e

    :cond_d
    :goto_7
    sget-object v2, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v11, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    sget-object v4, LD1/m;->J:LD1/m;

    if-ne v2, v4, :cond_e

    move v2, v8

    goto :goto_8

    :cond_e
    const/4 v2, 0x0

    :goto_8
    iput-boolean v2, v12, Ls0/Y;->h:Z

    sget-object v2, LH0/n;->a:LH0/n;

    const/4 v4, 0x0

    if-eqz v13, :cond_f

    new-instance v5, Ls0/V;

    invoke-direct {v5, v12, v4}, Ls0/V;-><init>(Ls0/Y;LB4/d;)V

    sget-object v6, La1/B;->a:La1/j;

    new-instance v6, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;

    new-instance v7, La1/A;

    invoke-direct {v7, v5}, La1/A;-><init>(Ls0/V;)V

    invoke-direct {v6, v12, v14, v7, v3}, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;I)V

    move-object v7, v6

    goto :goto_9

    :cond_f
    move-object v7, v2

    :goto_9
    sget-object v5, LV/v0;->J:LV/v0;

    iget-boolean v6, v12, Ls0/Y;->h:Z

    iget-object v3, v12, Ls0/Y;->k:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v17

    invoke-virtual {v11, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_10

    if-ne v9, v4, :cond_11

    :cond_10
    new-instance v9, Lc/j;

    const/4 v3, 0x0

    invoke-direct {v9, v12, v3, v8}, Lc/j;-><init>(Ljava/lang/Object;LB4/d;I)V

    invoke-virtual {v11, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v9, LK4/f;

    const/16 v18, 0x20

    const/16 v19, 0x0

    move-object/from16 v3, p1

    move-object/from16 v20, v4

    move-object v4, v5

    move/from16 v5, p2

    move/from16 v21, v6

    move-object/from16 v6, p3

    move-object/from16 v22, v7

    move/from16 v7, v17

    move-object/from16 v8, v19

    move/from16 v10, v21

    move-object v0, v11

    move/from16 v11, v18

    invoke-static/range {v2 .. v11}, LV/V;->a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;

    move-result-object v2

    sget-object v3, Ls0/r;->a:Lv0/U0;

    sget-object v3, Landroidx/compose/material3/MinimumInteractiveModifier;->a:Landroidx/compose/material3/MinimumInteractiveModifier;

    invoke-interface {v1, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v4

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget v5, Ls0/W;->b:F

    sget v6, Ls0/W;->a:F

    const/16 v9, 0xc

    invoke-static/range {v4 .. v9}, Landroidx/compose/foundation/layout/c;->j(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    new-instance v4, LQ/I;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v12, v13}, LQ/I;-><init>(ILjava/lang/Object;Z)V

    invoke-static {v3, v4}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    sget-object v4, Lt0/c;->b:LH0/q;

    invoke-interface {v3, v4}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v3

    iget-object v4, v12, Ls0/Y;->d:Lv0/c0;

    invoke-virtual {v4}, Lv0/c0;->h()F

    move-result v4

    iget-object v6, v12, Ls0/Y;->c:LP4/a;

    iget v7, v6, LP4/a;->I:F

    new-instance v8, LP4/a;

    iget v6, v6, LP4/a;->J:F

    invoke-direct {v8, v7, v6}, LP4/a;-><init>(FF)V

    new-instance v6, LT/B0;

    iget v7, v12, Ls0/Y;->a:I

    invoke-direct {v6, v4, v8, v7}, LT/B0;-><init>(FLP4/a;I)V

    new-instance v4, Landroidx/compose/ui/semantics/AppendedSemanticsElement;

    invoke-direct {v4, v6, v5}, Landroidx/compose/ui/semantics/AppendedSemanticsElement;-><init>(LK4/c;Z)V

    invoke-interface {v3, v4}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v3

    invoke-static {v3, v13, v14}, Landroidx/compose/foundation/a;->e(LH0/q;ZLW/i;)LH0/q;

    move-result-object v3

    move-object/from16 v6, v22

    invoke-interface {v3, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v3

    invoke-interface {v3, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_12

    move-object/from16 v3, v20

    if-ne v4, v3, :cond_13

    goto :goto_a

    :cond_12
    move-object/from16 v3, v20

    :goto_a
    new-instance v4, Ls0/T;

    invoke-direct {v4, v12}, Ls0/T;-><init>(Ls0/Y;)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v4, Le1/L;

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-eqz v9, :cond_14

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_14
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_b
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-nez v10, :cond_15

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_16

    :cond_15
    invoke-static {v6, v0, v6, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_16
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Ls0/D;->I:Ls0/D;

    invoke-static {v2}, Landroidx/compose/ui/layout/a;->b(Ls0/D;)LH0/q;

    move-result-object v2

    sget-object v10, LH0/c;->V:LH0/f;

    const/4 v11, 0x0

    invoke-static {v2, v10, v11}, Landroidx/compose/foundation/layout/c;->r(LH0/q;LH0/f;Z)LH0/q;

    move-result-object v2

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v10, :cond_17

    if-ne v5, v3, :cond_18

    :cond_17
    new-instance v5, Ls0/Q;

    invoke-direct {v5, v12, v11}, Ls0/Q;-><init>(Ls0/Y;I)V

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v5, LK4/c;

    invoke-static {v2, v5}, Landroidx/compose/ui/layout/a;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-static {v3, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_19

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_19
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_c
    invoke-static {v9, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v0, Lv0/r;->S:Z

    if-nez v5, :cond_1a

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v5, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    :cond_1a
    invoke-static {v10, v0, v10, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1b
    invoke-static {v6, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v2, v16, 0x3

    and-int/lit8 v2, v2, 0xe

    shr-int/lit8 v5, v16, 0x9

    and-int/lit8 v5, v5, 0x70

    or-int/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v10, p1

    invoke-interface {v15, v10, v0, v5}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    sget-object v5, Ls0/D;->J:Ls0/D;

    invoke-static {v5}, Landroidx/compose/ui/layout/a;->b(Ls0/D;)LH0/q;

    move-result-object v5

    const/4 v11, 0x0

    invoke-static {v3, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-eqz v1, :cond_1c

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_1c
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v9, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-nez v1, :cond_1d

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    :cond_1d
    invoke-static {v11, v0, v11, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    invoke-static {v6, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v1, v16, 0xc

    and-int/lit8 v1, v1, 0x70

    or-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object v2, v0

    move-object/from16 v0, p5

    invoke-interface {v0, v10, v2, v1}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    :goto_e
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_1f

    new-instance v9, LQ/v;

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LQ/v;-><init>(LH0/q;Ls0/Y;ZLW/i;LK4/f;LK4/f;I)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_1f
    return-void
.end method

.method public static final e(FFF[F)F
    .locals 9

    array-length v0, p3

    if-nez v0, :cond_0

    const/4 p3, 0x0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    aget v1, p3, v0

    array-length v2, p3

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    if-nez v2, :cond_1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    goto :goto_3

    :cond_1
    invoke-static {p1, p2, v1}, LO3/H;->b(FFF)F

    move-result v4

    sub-float/2addr v4, p0

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    new-instance v5, LP4/e;

    invoke-direct {v5, v3, v2, v3}, LP4/c;-><init>(III)V

    iget v2, v5, LP4/c;->J:I

    if-gt v3, v2, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    move v5, v0

    :goto_0
    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    move v3, v2

    :goto_1
    if-eqz v5, :cond_7

    if-ne v3, v2, :cond_5

    if-eqz v5, :cond_4

    move v5, v0

    move v6, v3

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0

    :cond_5
    add-int/lit8 v6, v3, 0x1

    :goto_2
    aget v3, p3, v3

    invoke-static {p1, p2, v3}, LO3/H;->b(FFF)F

    move-result v7

    sub-float/2addr v7, p0

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Float;->compare(FF)I

    move-result v8

    if-lez v8, :cond_6

    move v1, v3

    move v3, v6

    move v4, v7

    goto :goto_1

    :cond_6
    move v3, v6

    goto :goto_1

    :cond_7
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    :goto_3
    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-static {p1, p2, p0}, LO3/H;->b(FFF)F

    move-result p0

    :cond_8
    return p0
.end method
