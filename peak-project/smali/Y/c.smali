.class public abstract LY/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LY/b;

.field public static final b:LY/b;

.field public static final c:Lf1/f;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, LY/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LY/b;-><init>(I)V

    sput-object v0, LY/c;->a:LY/b;

    new-instance v0, LY/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LY/b;-><init>(I)V

    sput-object v0, LY/c;->b:LY/b;

    new-instance v0, LU2/b;

    const/16 v1, 0x14

    invoke-direct {v0, v1}, LU2/b;-><init>(I)V

    new-instance v1, Lf1/f;

    invoke-direct {v1, v0}, Lf1/f;-><init>(LK4/a;)V

    sput-object v1, LY/c;->c:Lf1/f;

    return-void
.end method

.method public static final a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V
    .locals 12

    move-object v1, p0

    move-object v4, p3

    move-object/from16 v0, p4

    move/from16 v5, p5

    const v2, 0x16a877ea

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v5, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v5

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    and-int/lit8 v3, p6, 0x2

    if-eqz v3, :cond_3

    or-int/lit8 v2, v2, 0x30

    :cond_2
    move-object v6, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v6, v5, 0x30

    if-nez v6, :cond_2

    move-object v6, p1

    invoke-virtual {v0, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x20

    goto :goto_2

    :cond_4
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v2, v7

    :goto_3
    or-int/lit16 v2, v2, 0x180

    and-int/lit16 v7, v5, 0xc00

    const/16 v8, 0x800

    if-nez v7, :cond_6

    invoke-virtual {v0, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    move v7, v8

    goto :goto_4

    :cond_5
    const/16 v7, 0x400

    :goto_4
    or-int/2addr v2, v7

    :cond_6
    and-int/lit16 v7, v2, 0x493

    const/16 v9, 0x492

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eq v7, v9, :cond_7

    move v7, v10

    goto :goto_5

    :cond_7
    move v7, v11

    :goto_5
    and-int/lit8 v9, v2, 0x1

    invoke-virtual {v0, v9, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_c

    if-eqz v3, :cond_8

    sget-object v3, LH0/c;->I:LH0/h;

    goto :goto_6

    :cond_8
    move-object v3, v6

    :goto_6
    invoke-static {v3, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    and-int/lit16 v7, v2, 0x1c00

    if-ne v7, v8, :cond_9

    goto :goto_7

    :cond_9
    move v10, v11

    :goto_7
    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v7, v10

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_a

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_b

    :cond_a
    new-instance v8, LX2/f;

    const/4 v7, 0x1

    invoke-direct {v8, v6, v7, p3}, LX2/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v8, LK4/e;

    and-int/lit8 v2, v2, 0xe

    invoke-static {p0, v8, v0, v2}, Le1/d0;->a(LH0/q;LK4/e;Lv0/r;I)V

    move-object v2, v3

    move v3, v11

    goto :goto_8

    :cond_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    move v3, p2

    move-object v2, v6

    :goto_8
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_d

    new-instance v8, LP2/d;

    move-object v0, v8

    move-object v1, p0

    move-object v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/d;-><init>(LH0/q;LH0/d;ZLD0/g;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final b(LH0/q;LY/f;LY/h;LH0/g;IILD0/g;Lv0/r;I)V
    .locals 19

    move-object/from16 v10, p7

    move/from16 v11, p8

    const v0, -0x4dacdb7f

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    move-object/from16 v12, p0

    if-nez v0, :cond_1

    invoke-virtual {v10, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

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
    and-int/lit8 v1, v11, 0x30

    move-object/from16 v13, p1

    if-nez v1, :cond_3

    invoke-virtual {v10, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0x180

    move-object/from16 v14, p2

    if-nez v1, :cond_5

    invoke-virtual {v10, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    const v1, 0x36c00

    or-int/2addr v0, v1

    const/high16 v1, 0x180000

    and-int v2, v11, v1

    move-object/from16 v15, p6

    if-nez v2, :cond_7

    invoke-virtual {v10, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/high16 v2, 0x100000

    goto :goto_4

    :cond_6
    const/high16 v2, 0x80000

    :goto_4
    or-int/2addr v0, v2

    :cond_7
    const v2, 0x92493

    and-int/2addr v2, v0

    const v3, 0x92492

    if-eq v2, v3, :cond_8

    const/4 v2, 0x1

    goto :goto_5

    :cond_8
    const/4 v2, 0x0

    :goto_5
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {v10, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_9

    sget-object v16, LH0/c;->R:LH0/g;

    sget-object v6, LY/M;->M:LY/M;

    and-int/lit8 v2, v0, 0xe

    or-int/2addr v1, v2

    and-int/lit8 v2, v0, 0x70

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x380

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x1c00

    or-int/2addr v1, v2

    const v2, 0xe000

    and-int/2addr v2, v0

    or-int/2addr v1, v2

    const/high16 v2, 0x70000

    and-int/2addr v2, v0

    or-int/2addr v1, v2

    shl-int/lit8 v0, v0, 0x3

    const/high16 v2, 0x1c00000

    and-int/2addr v0, v2

    or-int v9, v1, v0

    const v17, 0x7fffffff

    const v18, 0x7fffffff

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, v16

    move/from16 v4, v17

    move/from16 v5, v18

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-static/range {v0 .. v9}, LY/c;->c(LH0/q;LY/f;LY/h;LH0/g;IILY/M;LD0/g;Lv0/r;I)V

    move-object/from16 v4, v16

    move/from16 v5, v17

    move/from16 v6, v18

    goto :goto_6

    :cond_9
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    :goto_6
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_a

    new-instance v10, LY/D;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LY/D;-><init>(LH0/q;LY/f;LY/h;LH0/g;IILD0/g;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final c(LH0/q;LY/f;LY/h;LH0/g;IILY/M;LD0/g;Lv0/r;I)V
    .locals 21

    move-object/from16 v1, p0

    move-object/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move/from16 v14, p4

    move/from16 v15, p5

    move-object/from16 v0, p6

    move-object/from16 v10, p7

    move-object/from16 v9, p8

    move/from16 v8, p9

    const v2, -0x749f38e1

    invoke-virtual {v9, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v8, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v9, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v8

    goto :goto_1

    :cond_1
    move v2, v8

    :goto_1
    and-int/lit8 v4, v8, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v9, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v2, v4

    :cond_3
    and-int/lit16 v4, v8, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v9, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v2, v4

    :cond_5
    and-int/lit16 v4, v8, 0xc00

    if-nez v4, :cond_7

    invoke-virtual {v9, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v2, v4

    :cond_7
    and-int/lit16 v4, v8, 0x6000

    if-nez v4, :cond_9

    invoke-virtual {v9, v14}, Lv0/r;->d(I)Z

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

    and-int/2addr v4, v8

    if-nez v4, :cond_b

    invoke-virtual {v9, v15}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v4, 0x10000

    :goto_6
    or-int/2addr v2, v4

    :cond_b
    const/high16 v4, 0x180000

    and-int/2addr v4, v8

    const/high16 v6, 0x100000

    if-nez v4, :cond_d

    invoke-virtual {v9, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    move v4, v6

    goto :goto_7

    :cond_c
    const/high16 v4, 0x80000

    :goto_7
    or-int/2addr v2, v4

    :cond_d
    const/high16 v4, 0xc00000

    and-int/2addr v4, v8

    if-nez v4, :cond_f

    invoke-virtual {v9, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e

    const/high16 v4, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v4, 0x400000

    :goto_8
    or-int/2addr v2, v4

    :cond_f
    move/from16 v18, v2

    const v2, 0x492493

    and-int v2, v18, v2

    const v4, 0x492492

    const/16 v19, 0x0

    if-eq v2, v4, :cond_10

    const/4 v2, 0x1

    goto :goto_9

    :cond_10
    move/from16 v2, v19

    :goto_9
    and-int/lit8 v4, v18, 0x1

    invoke-virtual {v9, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_31

    const/high16 v2, 0x380000

    and-int v4, v18, v2

    if-ne v4, v6, :cond_11

    const/4 v2, 0x1

    goto :goto_a

    :cond_11
    move/from16 v2, v19

    :goto_a
    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-nez v2, :cond_12

    if-ne v5, v3, :cond_13

    :cond_12
    new-instance v5, LY/J;

    iget v2, v0, LY/H;->I:I

    iget v6, v0, LY/H;->J:I

    invoke-direct {v5, v2, v6}, LY/J;-><init>(II)V

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    move-object v6, v5

    check-cast v6, LY/J;

    shr-int/lit8 v2, v18, 0x3

    and-int/lit8 v5, v2, 0xe

    xor-int/lit8 v5, v5, 0x6

    const/4 v7, 0x4

    if-le v5, v7, :cond_14

    invoke-virtual {v9, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    :cond_14
    and-int/lit8 v5, v2, 0x6

    if-ne v5, v7, :cond_16

    :cond_15
    const/4 v5, 0x1

    goto :goto_b

    :cond_16
    move/from16 v5, v19

    :goto_b
    and-int/lit8 v7, v2, 0x70

    xor-int/lit8 v7, v7, 0x30

    move/from16 v20, v4

    const/16 v4, 0x20

    if-le v7, v4, :cond_17

    invoke-virtual {v9, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_18

    :cond_17
    and-int/lit8 v7, v2, 0x30

    if-ne v7, v4, :cond_19

    :cond_18
    const/4 v4, 0x1

    goto :goto_c

    :cond_19
    move/from16 v4, v19

    :goto_c
    or-int/2addr v4, v5

    and-int/lit16 v5, v2, 0x380

    xor-int/lit16 v5, v5, 0x180

    const/16 v7, 0x100

    if-le v5, v7, :cond_1a

    invoke-virtual {v9, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1b

    :cond_1a
    and-int/lit16 v5, v2, 0x180

    if-ne v5, v7, :cond_1c

    :cond_1b
    const/4 v5, 0x1

    goto :goto_d

    :cond_1c
    move/from16 v5, v19

    :goto_d
    or-int/2addr v4, v5

    and-int/lit16 v5, v2, 0x1c00

    xor-int/lit16 v5, v5, 0xc00

    const/16 v7, 0x800

    if-le v5, v7, :cond_1d

    invoke-virtual {v9, v14}, Lv0/r;->d(I)Z

    move-result v5

    if-nez v5, :cond_1e

    :cond_1d
    and-int/lit16 v5, v2, 0xc00

    if-ne v5, v7, :cond_1f

    :cond_1e
    const/4 v5, 0x1

    goto :goto_e

    :cond_1f
    move/from16 v5, v19

    :goto_e
    or-int/2addr v4, v5

    const v5, 0xe000

    and-int/2addr v5, v2

    xor-int/lit16 v5, v5, 0x6000

    const/16 v7, 0x4000

    if-le v5, v7, :cond_20

    invoke-virtual {v9, v15}, Lv0/r;->d(I)Z

    move-result v5

    if-nez v5, :cond_21

    :cond_20
    and-int/lit16 v2, v2, 0x6000

    if-ne v2, v7, :cond_22

    :cond_21
    const/4 v2, 0x1

    goto :goto_f

    :cond_22
    move/from16 v2, v19

    :goto_f
    or-int/2addr v2, v4

    invoke-virtual {v9, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_24

    if-ne v4, v3, :cond_23

    goto :goto_10

    :cond_23
    move-object v11, v3

    move-object/from16 v17, v6

    move-object v14, v9

    move-object v15, v10

    move/from16 v12, v20

    goto :goto_11

    :cond_24
    :goto_10
    invoke-interface/range {p1 .. p1}, LY/f;->a()F

    move-result v5

    new-instance v7, LY/w;

    invoke-direct {v7, v13}, LY/w;-><init>(LH0/g;)V

    invoke-interface/range {p2 .. p2}, LY/h;->a()F

    move-result v16

    new-instance v4, LY/L;

    move-object v2, v4

    move-object v11, v3

    move-object/from16 v3, p1

    move-object v13, v4

    move/from16 v12, v20

    move-object/from16 v4, p2

    const/high16 v14, 0x800000

    move-object/from16 v17, v6

    const/high16 v14, 0x100000

    move-object v6, v7

    move/from16 v7, v16

    move/from16 v8, p4

    move-object v14, v9

    move/from16 v9, p5

    move-object v15, v10

    move-object/from16 v10, v17

    invoke-direct/range {v2 .. v10}, LY/L;-><init>(LY/f;LY/h;FLY/w;FIILY/J;)V

    invoke-virtual {v14, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v13

    :goto_11
    check-cast v4, LY/L;

    const/high16 v2, 0x100000

    if-ne v12, v2, :cond_25

    const/4 v2, 0x1

    goto :goto_12

    :cond_25
    move/from16 v2, v19

    :goto_12
    const/high16 v3, 0x1c00000

    and-int v3, v18, v3

    const/high16 v5, 0x800000

    if-ne v3, v5, :cond_26

    const/4 v3, 0x1

    goto :goto_13

    :cond_26
    move/from16 v3, v19

    :goto_13
    or-int/2addr v2, v3

    const/high16 v3, 0x70000

    and-int v3, v18, v3

    const/high16 v5, 0x20000

    if-ne v3, v5, :cond_27

    const/4 v3, 0x1

    goto :goto_14

    :cond_27
    move/from16 v3, v19

    :goto_14
    or-int/2addr v2, v3

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_28

    if-ne v3, v11, :cond_2b

    :cond_28
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, LY/F;

    const/4 v5, 0x0

    invoke-direct {v2, v5, v15}, LY/F;-><init>(ILjava/lang/Object;)V

    new-instance v5, LD0/g;

    const v6, -0x471afb91

    const/4 v7, 0x1

    invoke-direct {v5, v6, v2, v7}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, LY/H;->K:Ljava/lang/Object;

    check-cast v2, LK4/c;

    move-object/from16 v5, v17

    if-eqz v2, :cond_29

    invoke-interface {v2, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/e;

    :cond_29
    iget-object v2, v0, LY/H;->L:Ljava/lang/Object;

    check-cast v2, LK4/c;

    if-eqz v2, :cond_2a

    invoke-interface {v2, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/e;

    :cond_2a
    invoke-virtual {v14, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v3, Ljava/util/List;

    new-instance v2, LH0/m;

    const/4 v5, 0x5

    invoke-direct {v2, v5, v3}, LH0/m;-><init>(ILjava/lang/Object;)V

    new-instance v3, LD0/g;

    const v5, 0x4bcece3c    # 2.7106424E7f

    const/4 v6, 0x1

    invoke-direct {v3, v5, v2, v6}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v14, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_2c

    if-ne v5, v11, :cond_2d

    :cond_2c
    new-instance v5, Le1/Q;

    invoke-direct {v5, v4}, Le1/Q;-><init>(LY/L;)V

    invoke-virtual {v14, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v5, Le1/L;

    iget-wide v6, v14, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p8 .. p8}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p8 .. p8}, Lv0/r;->d0()V

    iget-boolean v8, v14, Lv0/r;->S:Z

    if-eqz v8, :cond_2e

    invoke-virtual {v14, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_2e
    invoke-virtual/range {p8 .. p8}, Lv0/r;->n0()V

    :goto_15
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v5, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-nez v5, :cond_2f

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_30

    :cond_2f
    invoke-static {v2, v14, v2, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_30
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v14, v2}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Lv0/r;->p(Z)V

    goto :goto_16

    :cond_31
    move-object v14, v9

    move-object v15, v10

    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    :goto_16
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_32

    new-instance v11, LY/E;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LY/E;-><init>(LH0/q;LY/f;LY/h;LH0/g;IILY/M;LD0/g;I)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_32
    return-void
.end method

.method public static final d(LH0/q;Lv0/r;)V
    .locals 5

    sget-object v0, LY/k;->c:LY/k;

    iget-wide v1, p1, Lv0/r;->T:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-static {p0, p1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object p0

    invoke-virtual {p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    sget-object v3, Lg1/k;->f:Lg1/j;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    iget-object v4, p1, Lv0/r;->a:Lg1/H0;

    invoke-virtual {p1}, Lv0/r;->d0()V

    iget-boolean v4, p1, Lv0/r;->S:Z

    if-eqz v4, :cond_0

    invoke-virtual {p1, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lv0/r;->n0()V

    :goto_0
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, v0, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v2, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, p0, p1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object p0, Lg1/j;->g:Lg1/h;

    iget-boolean v0, p1, Lv0/r;->S:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    invoke-static {v1, p1, v1, p0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Lv0/r;->p(Z)V

    return-void
.end method

.method public static final e(LY/a;Lv0/r;)LY/S;
    .locals 2

    new-instance v0, LY/S;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {p1, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LD1/c;

    invoke-direct {v0, p0, p1}, LY/S;-><init>(LY/a;LD1/c;)V

    return-object v0
.end method

.method public static f(JLY/W;)J
    .locals 4

    sget-object v0, LY/W;->I:LY/W;

    if-ne p2, v0, :cond_0

    invoke-static {p0, p1}, LD1/a;->j(J)I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, LD1/a;->i(J)I

    move-result v1

    :goto_0
    if-ne p2, v0, :cond_1

    invoke-static {p0, p1}, LD1/a;->h(J)I

    move-result v2

    goto :goto_1

    :cond_1
    invoke-static {p0, p1}, LD1/a;->g(J)I

    move-result v2

    :goto_1
    if-ne p2, v0, :cond_2

    invoke-static {p0, p1}, LD1/a;->i(J)I

    move-result v3

    goto :goto_2

    :cond_2
    invoke-static {p0, p1}, LD1/a;->j(J)I

    move-result v3

    :goto_2
    if-ne p2, v0, :cond_3

    invoke-static {p0, p1}, LD1/a;->g(J)I

    move-result p0

    goto :goto_3

    :cond_3
    invoke-static {p0, p1}, LD1/a;->h(J)I

    move-result p0

    :goto_3
    invoke-static {v1, v2, v3, p0}, LD1/b;->a(IIII)J

    move-result-wide p0

    return-wide p0
.end method

.method public static g(IJ)J
    .locals 2

    invoke-static {p1, p2}, LD1/a;->h(J)I

    move-result v0

    and-int/lit8 p0, p0, 0x4

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, LD1/a;->i(J)I

    move-result p0

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    invoke-static {p1, p2}, LD1/a;->g(J)I

    move-result p1

    invoke-static {v1, v0, p0, p1}, LD1/b;->a(IIII)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final h(Le1/K;)LY/f0;
    .locals 1

    invoke-interface {p0}, Le1/K;->U()Ljava/lang/Object;

    move-result-object p0

    instance-of v0, p0, LY/f0;

    if-eqz v0, :cond_0

    check-cast p0, LY/f0;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static final i(LY/f0;)F
    .locals 0

    if-eqz p0, :cond_0

    iget p0, p0, LY/f0;->a:F

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final j(LY/e0;IIIIILe1/N;Ljava/util/List;[Le1/X;II[II)Le1/M;
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p7

    move/from16 v9, p10

    int-to-long v5, v3

    sub-int v7, v9, p9

    new-array v8, v7, [I

    const/4 v10, 0x0

    move/from16 v12, p9

    move/from16 v16, v10

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    :goto_0
    if-ge v12, v9, :cond_5

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v11, v18

    check-cast v11, Le1/K;

    invoke-static {v11}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v18

    invoke-static/range {v18 .. v18}, LY/c;->i(LY/f0;)F

    move-result v18

    cmpl-float v19, v18, v10

    if-lez v19, :cond_0

    add-float v16, v16, v18

    add-int/lit8 v13, v13, 0x1

    move/from16 v20, v7

    goto :goto_4

    :cond_0
    sub-int v15, v1, v14

    aget-object v18, p8, v12

    if-nez v18, :cond_3

    const v10, 0x7fffffff

    if-ne v1, v10, :cond_1

    move/from16 v20, v7

    const/4 v7, 0x0

    const v10, 0x7fffffff

    goto :goto_1

    :cond_1
    move/from16 v20, v7

    if-gez v15, :cond_2

    const/4 v7, 0x0

    const/4 v10, 0x0

    goto :goto_1

    :cond_2
    move v10, v15

    const/4 v7, 0x0

    :goto_1
    invoke-interface {v0, v7, v10, v2, v7}, LY/e0;->i(IIIZ)J

    move-result-wide v9

    invoke-interface {v11, v9, v10}, Le1/K;->q(J)Le1/X;

    move-result-object v18

    :goto_2
    move-object/from16 v7, v18

    goto :goto_3

    :cond_3
    move/from16 v20, v7

    goto :goto_2

    :goto_3
    invoke-interface {v0, v7}, LY/e0;->f(Le1/X;)I

    move-result v9

    invoke-interface {v0, v7}, LY/e0;->d(Le1/X;)I

    move-result v10

    sub-int v11, v12, p9

    aput v9, v8, v11

    sub-int v11, v15, v9

    if-gez v11, :cond_4

    const/4 v11, 0x0

    :cond_4
    invoke-static {v3, v11}, Ljava/lang/Math;->min(II)I

    move-result v15

    add-int/2addr v9, v15

    add-int/2addr v14, v9

    move/from16 v11, v17

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v17

    aput-object v7, p8, v12

    :goto_4
    add-int/lit8 v12, v12, 0x1

    move/from16 v9, p10

    move/from16 v7, v20

    const/4 v10, 0x0

    goto :goto_0

    :cond_5
    move/from16 v20, v7

    move/from16 v11, v17

    if-nez v13, :cond_6

    sub-int/2addr v14, v15

    move/from16 v12, p10

    move-object/from16 v16, v8

    const/4 v7, 0x0

    goto/16 :goto_d

    :cond_6
    const v3, 0x7fffffff

    if-eq v1, v3, :cond_7

    move v3, v1

    goto :goto_5

    :cond_7
    move/from16 v3, p1

    :goto_5
    const/4 v7, 0x1

    sub-int/2addr v13, v7

    int-to-long v9, v13

    mul-long/2addr v5, v9

    sub-int/2addr v3, v14

    int-to-long v9, v3

    sub-long/2addr v9, v5

    const-wide/16 v12, 0x0

    cmp-long v3, v9, v12

    if-gez v3, :cond_8

    move-wide v9, v12

    :cond_8
    long-to-float v3, v9

    div-float v3, v3, v16

    move/from16 v13, p9

    move/from16 v12, p10

    :goto_6
    if-ge v13, v12, :cond_9

    invoke-interface {v4, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Le1/K;

    invoke-static {v15}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v15

    invoke-static {v15}, LY/c;->i(LY/f0;)F

    move-result v15

    mul-float/2addr v15, v3

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    move-object/from16 v16, v8

    int-to-long v7, v15

    sub-long/2addr v9, v7

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v8, v16

    const/4 v7, 0x1

    goto :goto_6

    :cond_9
    move-object/from16 v16, v8

    move/from16 v8, p9

    const/4 v7, 0x0

    :goto_7
    if-ge v8, v12, :cond_f

    aget-object v13, p8, v8

    if-nez v13, :cond_e

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Le1/K;

    invoke-static {v13}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v15

    invoke-static {v15}, LY/c;->i(LY/f0;)F

    move-result v17

    const/16 v18, 0x0

    cmpl-float v19, v17, v18

    if-lez v19, :cond_a

    goto :goto_8

    :cond_a
    const-string v19, "All weights <= 0 should have placeables"

    invoke-static/range {v19 .. v19}, LZ/a;->b(Ljava/lang/String;)V

    :goto_8
    invoke-static {v9, v10}, Ljava/lang/Long;->signum(J)I

    move-result v4

    move-wide/from16 v21, v5

    int-to-long v5, v4

    sub-long/2addr v9, v5

    mul-float v17, v17, v3

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/2addr v5, v4

    const/4 v4, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-eqz v15, :cond_b

    iget-boolean v4, v15, LY/f0;->b:Z

    goto :goto_9

    :cond_b
    const/4 v4, 0x1

    :goto_9
    if-eqz v4, :cond_c

    const v4, 0x7fffffff

    if-eq v5, v4, :cond_d

    move v6, v5

    :goto_a
    const/4 v15, 0x1

    goto :goto_b

    :cond_c
    const v4, 0x7fffffff

    :cond_d
    const/4 v6, 0x0

    goto :goto_a

    :goto_b
    invoke-interface {v0, v6, v5, v2, v15}, LY/e0;->i(IIIZ)J

    move-result-wide v5

    invoke-interface {v13, v5, v6}, Le1/K;->q(J)Le1/X;

    move-result-object v5

    invoke-interface {v0, v5}, LY/e0;->f(Le1/X;)I

    move-result v6

    invoke-interface {v0, v5}, LY/e0;->d(Le1/X;)I

    move-result v13

    sub-int v17, v8, p9

    aput v6, v16, v17

    add-int/2addr v7, v6

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v6

    aput-object v5, p8, v8

    move v11, v6

    goto :goto_c

    :cond_e
    move-wide/from16 v21, v5

    const v4, 0x7fffffff

    const/4 v15, 0x1

    const/16 v18, 0x0

    :goto_c
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, p7

    move-wide/from16 v5, v21

    goto :goto_7

    :cond_f
    move-wide/from16 v21, v5

    int-to-long v2, v7

    add-long v2, v2, v21

    long-to-int v7, v2

    sub-int/2addr v1, v14

    if-gez v7, :cond_10

    const/4 v7, 0x0

    :cond_10
    if-le v7, v1, :cond_11

    move v7, v1

    :cond_11
    :goto_d
    add-int/2addr v7, v14

    move/from16 v1, p1

    if-gez v7, :cond_12

    const/4 v7, 0x0

    :cond_12
    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    move/from16 v1, p2

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v11, v1}, Ljava/lang/Math;->max(II)I

    move-result v5

    move/from16 v1, v20

    new-array v3, v1, [I

    move-object/from16 v2, p6

    move-object/from16 v1, v16

    invoke-interface {v0, v4, v2, v1, v3}, LY/e0;->b(ILe1/N;[I[I)V

    move-object/from16 v0, p0

    move-object/from16 v1, p8

    move-object/from16 v6, p11

    move/from16 v7, p12

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-interface/range {v0 .. v9}, LY/e0;->j([Le1/X;Le1/N;[III[IIII)Le1/M;

    move-result-object v0

    return-object v0
.end method

.method public static final k(Le1/K;LY/L;JLK4/c;)V
    .locals 2

    invoke-static {p0}, LY/c;->h(Le1/K;)LY/f0;

    move-result-object v0

    invoke-static {v0}, LY/c;->i(LY/f0;)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-nez v0, :cond_0

    invoke-static {p0}, LY/c;->h(Le1/K;)LY/f0;

    invoke-interface {p0, p2, p3}, Le1/K;->q(J)Le1/X;

    move-result-object p0

    invoke-interface {p4, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Le1/X;->F0()I

    invoke-virtual {p0}, Le1/X;->C0()I

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const p1, 0x7fffffff

    invoke-interface {p0, p1}, Le1/K;->m0(I)I

    move-result p1

    invoke-interface {p0, p1}, Le1/K;->z0(I)I

    :goto_0
    return-void
.end method

.method public static final l(LH0/q;)LH0/q;
    .locals 2

    new-instance v0, LY/r0;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LY/r0;-><init>(I)V

    invoke-static {p0, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final m(LH0/q;)LH0/q;
    .locals 2

    new-instance v0, LY/r0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LY/r0;-><init>(I)V

    invoke-static {p0, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object p0

    return-object p0
.end method

.method public static final n(J)J
    .locals 3

    invoke-static {p0, p1}, LD1/a;->j(J)I

    move-result v0

    invoke-static {p0, p1}, LD1/a;->h(J)I

    move-result v1

    invoke-static {p0, p1}, LD1/a;->i(J)I

    move-result v2

    invoke-static {p0, p1}, LD1/a;->g(J)I

    move-result p0

    invoke-static {v0, v1, v2, p0}, LD1/b;->a(IIII)J

    move-result-wide p0

    return-wide p0
.end method

.method public static final o(LN1/b;)LY/T;
    .locals 4

    new-instance v0, LY/T;

    iget v1, p0, LN1/b;->a:I

    iget v2, p0, LN1/b;->d:I

    iget v3, p0, LN1/b;->b:I

    iget p0, p0, LN1/b;->c:I

    invoke-direct {v0, v1, v3, p0, v2}, LY/T;-><init>(IIII)V

    return-object v0
.end method
