.class public abstract Lf0/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x28

    int-to-float v0, v0

    invoke-static {v0, v0}, LO3/z;->a(FF)J

    return-void
.end method

.method public static final a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V
    .locals 36

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v0, p16

    move/from16 v15, p17

    move/from16 v14, p18

    move/from16 v13, p19

    const v3, 0x78d0d0fc

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v15, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v15

    goto :goto_1

    :cond_1
    move v3, v15

    :goto_1
    and-int/lit8 v5, v15, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v3, v5

    :cond_3
    and-int/lit16 v5, v15, 0x180

    move-object/from16 v12, p2

    if-nez v5, :cond_5

    invoke-virtual {v0, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v3, v5

    :cond_5
    or-int/lit16 v3, v3, 0x6c00

    const/high16 v5, 0x30000

    and-int v7, v15, v5

    move-object/from16 v11, p5

    if-nez v7, :cond_7

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/high16 v7, 0x20000

    goto :goto_4

    :cond_6
    const/high16 v7, 0x10000

    :goto_4
    or-int/2addr v3, v7

    :cond_7
    and-int/lit8 v7, v13, 0x40

    const/high16 v10, 0x180000

    if-eqz v7, :cond_9

    or-int/2addr v3, v10

    :cond_8
    move-object/from16 v10, p6

    goto :goto_6

    :cond_9
    and-int/2addr v10, v15

    if-nez v10, :cond_8

    move-object/from16 v10, p6

    invoke-virtual {v0, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_a

    const/high16 v16, 0x100000

    goto :goto_5

    :cond_a
    const/high16 v16, 0x80000

    :goto_5
    or-int v3, v3, v16

    :goto_6
    and-int/lit16 v8, v13, 0x80

    const/high16 v17, 0xc00000

    if-eqz v8, :cond_b

    or-int v3, v3, v17

    move-object/from16 v9, p7

    goto :goto_8

    :cond_b
    and-int v17, v15, v17

    move-object/from16 v9, p7

    if-nez v17, :cond_d

    invoke-virtual {v0, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_c

    const/high16 v18, 0x800000

    goto :goto_7

    :cond_c
    const/high16 v18, 0x400000

    :goto_7
    or-int v3, v3, v18

    :cond_d
    :goto_8
    and-int/lit16 v6, v13, 0x100

    const/high16 v19, 0x6000000

    if-eqz v6, :cond_e

    or-int v3, v3, v19

    move/from16 v4, p8

    goto :goto_a

    :cond_e
    and-int v19, v15, v19

    move/from16 v4, p8

    if-nez v19, :cond_10

    invoke-virtual {v0, v4}, Lv0/r;->g(Z)Z

    move-result v20

    if-eqz v20, :cond_f

    const/high16 v20, 0x4000000

    goto :goto_9

    :cond_f
    const/high16 v20, 0x2000000

    :goto_9
    or-int v3, v3, v20

    :cond_10
    :goto_a
    const/high16 v20, 0x30000000

    and-int v20, v15, v20

    if-nez v20, :cond_11

    const/high16 v20, 0x10000000

    or-int v3, v3, v20

    :cond_11
    or-int/lit16 v5, v14, 0xdb6

    and-int/lit16 v4, v14, 0x6000

    if-nez v4, :cond_13

    move-object/from16 v4, p14

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_12

    const/16 v21, 0x4000

    goto :goto_b

    :cond_12
    const/16 v21, 0x2000

    :goto_b
    or-int v5, v5, v21

    goto :goto_c

    :cond_13
    move-object/from16 v4, p14

    :goto_c
    const v21, 0x8000

    and-int v21, v13, v21

    const/high16 v20, 0x30000

    if-eqz v21, :cond_14

    or-int v5, v5, v20

    move-object/from16 v4, p15

    goto :goto_e

    :cond_14
    and-int v20, v14, v20

    move-object/from16 v4, p15

    if-nez v20, :cond_16

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_15

    const/high16 v16, 0x20000

    goto :goto_d

    :cond_15
    const/high16 v16, 0x10000

    :goto_d
    or-int v5, v5, v16

    :cond_16
    :goto_e
    const v16, 0x12492493

    and-int v4, v3, v16

    const v9, 0x12492492

    const/16 v16, 0x1

    if-ne v4, v9, :cond_18

    const v4, 0x12493

    and-int/2addr v4, v5

    const v9, 0x12492

    if-eq v4, v9, :cond_17

    goto :goto_f

    :cond_17
    const/4 v4, 0x0

    goto :goto_10

    :cond_18
    :goto_f
    move/from16 v4, v16

    :goto_10
    and-int/lit8 v9, v3, 0x1

    invoke-virtual {v0, v9, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_34

    invoke-virtual/range {p16 .. p16}, Lv0/r;->W()V

    and-int/lit8 v4, v15, 0x1

    sget-object v9, Lv0/n;->a:Lv0/U;

    const v17, -0x70000001

    const/16 v20, 0x0

    if-eqz v4, :cond_1a

    invoke-virtual/range {p16 .. p16}, Lv0/r;->A()Z

    move-result v4

    if-eqz v4, :cond_19

    goto :goto_11

    :cond_19
    invoke-virtual/range {p16 .. p16}, Lv0/r;->U()V

    and-int v3, v3, v17

    move/from16 v23, p3

    move/from16 v24, p4

    move-object/from16 v10, p6

    move-object/from16 v25, p7

    move/from16 v26, p8

    move/from16 v27, p9

    move/from16 v28, p10

    move-object/from16 v29, p11

    move-object/from16 v30, p12

    move-object/from16 v31, p13

    move-object/from16 v32, p15

    goto/16 :goto_17

    :cond_1a
    :goto_11
    if-eqz v7, :cond_1b

    sget-object v4, Lf0/S;->g:Lf0/S;

    goto :goto_12

    :cond_1b
    move-object/from16 v4, p6

    :goto_12
    if-eqz v8, :cond_1c

    sget-object v7, Lf0/Q;->g:Lf0/Q;

    goto :goto_13

    :cond_1c
    move-object/from16 v7, p7

    :goto_13
    if-eqz v6, :cond_1d

    const/4 v6, 0x0

    goto :goto_14

    :cond_1d
    move/from16 v6, p8

    :goto_14
    if-eqz v6, :cond_1e

    move/from16 v8, v16

    goto :goto_15

    :cond_1e
    const v8, 0x7fffffff

    :goto_15
    and-int v3, v3, v17

    sget-object v17, Lw1/D;->a:LD/c;

    invoke-virtual/range {p16 .. p16}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v9, :cond_1f

    new-instance v10, LY2/d;

    move/from16 p3, v3

    const/16 v3, 0x17

    invoke-direct {v10, v3}, LY2/d;-><init>(I)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_16

    :cond_1f
    move/from16 p3, v3

    :goto_16
    move-object v3, v10

    check-cast v3, LK4/c;

    if-eqz v21, :cond_20

    sget-object v10, Lf0/m;->a:LD0/g;

    move-object/from16 v30, v3

    move/from16 v26, v6

    move-object/from16 v25, v7

    move/from16 v27, v8

    move-object/from16 v32, v10

    move/from16 v23, v16

    move/from16 v28, v23

    move-object/from16 v29, v17

    move-object/from16 v31, v20

    const/16 v24, 0x0

    move/from16 v3, p3

    move-object v10, v4

    goto :goto_17

    :cond_20
    move-object/from16 v32, p15

    move-object/from16 v30, v3

    move-object v10, v4

    move/from16 v26, v6

    move-object/from16 v25, v7

    move/from16 v27, v8

    move/from16 v23, v16

    move/from16 v28, v23

    move-object/from16 v29, v17

    move-object/from16 v31, v20

    const/16 v24, 0x0

    move/from16 v3, p3

    :goto_17
    invoke-virtual/range {p16 .. p16}, Lv0/r;->q()V

    invoke-virtual/range {p16 .. p16}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v9, :cond_21

    new-instance v4, Lw1/u;

    const-wide/16 v6, 0x0

    const/4 v8, 0x6

    invoke-direct {v4, v8, v6, v7, v1}, Lw1/u;-><init>(IJLjava/lang/String;)V

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    check-cast v4, Lv0/Y;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lw1/u;

    iget-wide v7, v6, Lw1/u;->b:J

    new-instance v11, Lw1/u;

    new-instance v12, Lr1/g;

    invoke-direct {v12, v1}, Lr1/g;-><init>(Ljava/lang/String;)V

    iget-object v6, v6, Lw1/u;->c:Lr1/M;

    invoke-direct {v11, v12, v7, v8, v6}, Lw1/u;-><init>(Lr1/g;JLr1/M;)V

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual/range {p16 .. p16}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_22

    if-ne v7, v9, :cond_23

    :cond_22
    new-instance v7, LG0/c;

    const/16 v6, 0x16

    invoke-direct {v7, v11, v6, v4}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v7, LK4/a;

    invoke-static {v7, v0}, Lv0/b;->g(LK4/a;Lv0/r;)V

    and-int/lit8 v6, v3, 0xe

    const/4 v7, 0x4

    if-ne v6, v7, :cond_24

    move/from16 v6, v16

    goto :goto_18

    :cond_24
    const/4 v6, 0x0

    :goto_18
    invoke-virtual/range {p16 .. p16}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_25

    if-ne v7, v9, :cond_26

    :cond_25
    invoke-static/range {p0 .. p0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_26
    check-cast v7, Lv0/Y;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v17, Lw1/k;

    new-instance v6, Lw1/l;

    iget v8, v10, Lf0/S;->a:I

    invoke-direct {v6, v8}, Lw1/l;-><init>(I)V

    const/4 v12, -0x1

    invoke-static {v8, v12}, Lw1/l;->a(II)Z

    move-result v8

    if-nez v8, :cond_27

    goto :goto_19

    :cond_27
    move-object/from16 v6, v20

    :goto_19
    if-eqz v6, :cond_28

    iget v6, v6, Lw1/l;->a:I

    goto :goto_1a

    :cond_28
    const/4 v6, 0x0

    :goto_1a
    iget-object v8, v10, Lf0/S;->b:Ljava/lang/Boolean;

    if-eqz v8, :cond_29

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    goto :goto_1b

    :cond_29
    move/from16 v8, v16

    :goto_1b
    new-instance v12, Lw1/m;

    iget v1, v10, Lf0/S;->c:I

    invoke-direct {v12, v1}, Lw1/m;-><init>(I)V

    move-object/from16 p4, v12

    const/4 v12, 0x0

    invoke-static {v1, v12}, Lw1/m;->a(II)Z

    move-result v1

    if-nez v1, :cond_2a

    move-object/from16 v1, p4

    goto :goto_1c

    :cond_2a
    move-object/from16 v1, v20

    :goto_1c
    if-eqz v1, :cond_2b

    iget v1, v1, Lw1/m;->a:I

    goto :goto_1d

    :cond_2b
    move/from16 v1, v16

    :goto_1d
    new-instance v12, Lw1/j;

    iget v13, v10, Lf0/S;->d:I

    invoke-direct {v12, v13}, Lw1/j;-><init>(I)V

    move-object/from16 p4, v12

    const/4 v12, -0x1

    invoke-static {v13, v12}, Lw1/j;->a(II)Z

    move-result v12

    if-nez v12, :cond_2c

    move-object/from16 v12, p4

    goto :goto_1e

    :cond_2c
    move-object/from16 v12, v20

    :goto_1e
    if-eqz v12, :cond_2d

    iget v12, v12, Lw1/j;->a:I

    goto :goto_1f

    :cond_2d
    move/from16 v12, v16

    :goto_1f
    iget-object v13, v10, Lf0/S;->f:Ly1/b;

    if-nez v13, :cond_2e

    sget-object v13, Ly1/b;->K:Ly1/b;

    :cond_2e
    move-object/from16 p6, v17

    move/from16 p7, v26

    move/from16 p8, v6

    move/from16 p9, v8

    move/from16 p10, v1

    move/from16 p11, v12

    move-object/from16 p12, v13

    invoke-direct/range {p6 .. p12}, Lw1/k;-><init>(ZIZIILy1/b;)V

    xor-int/lit8 v1, v26, 0x1

    if-eqz v26, :cond_2f

    move/from16 v13, v16

    goto :goto_20

    :cond_2f
    move/from16 v13, v28

    :goto_20
    if-eqz v26, :cond_30

    move/from16 v12, v16

    goto :goto_21

    :cond_30
    move/from16 v12, v27

    :goto_21
    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    and-int/lit8 v8, v3, 0x70

    move-object/from16 p3, v10

    const/16 v10, 0x20

    if-ne v8, v10, :cond_31

    move/from16 v10, v16

    goto :goto_22

    :cond_31
    const/4 v10, 0x0

    :goto_22
    or-int/2addr v6, v10

    invoke-virtual/range {p16 .. p16}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_32

    if-ne v8, v9, :cond_33

    :cond_32
    new-instance v8, LE0/f;

    const/16 v6, 0xa

    invoke-direct {v8, v2, v4, v7, v6}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_33
    move-object v4, v8

    check-cast v4, LK4/c;

    and-int/lit16 v6, v3, 0x380

    shr-int/lit8 v7, v3, 0x6

    and-int/lit16 v7, v7, 0x1c00

    or-int/2addr v6, v7

    shl-int/lit8 v7, v5, 0x9

    const v8, 0xe000

    and-int v9, v7, v8

    or-int/2addr v6, v9

    const/high16 v9, 0x70000

    and-int v10, v7, v9

    or-int/2addr v6, v10

    const/high16 v10, 0x380000

    and-int/2addr v10, v7

    or-int/2addr v6, v10

    const/high16 v10, 0x1c00000

    and-int/2addr v7, v10

    or-int v21, v6, v7

    shr-int/lit8 v6, v3, 0xf

    and-int/lit16 v6, v6, 0x380

    and-int/lit16 v7, v3, 0x1c00

    or-int/2addr v6, v7

    and-int/2addr v3, v8

    or-int/2addr v3, v6

    and-int/2addr v5, v9

    or-int v22, v3, v5

    const/16 v19, 0x0

    move-object v3, v11

    move-object/from16 v5, p2

    move-object/from16 v6, p5

    move-object/from16 v7, v29

    move-object/from16 v8, v30

    move-object/from16 v9, v31

    move-object/from16 v33, p3

    move-object/from16 v10, p14

    move v11, v1

    move-object/from16 v14, v17

    move-object/from16 v15, v25

    move/from16 v16, v23

    move/from16 v17, v24

    move-object/from16 v18, v32

    move-object/from16 v20, p16

    invoke-static/range {v3 .. v22}, Lf0/O;->d(Lw1/u;LK4/c;LH0/q;Lr1/N;LD/c;LK4/c;LW/i;LO0/q;ZIILw1/k;Lf0/Q;ZZLK4/f;Lf0/s0;Lv0/r;II)V

    move/from16 v4, v23

    move/from16 v5, v24

    move-object/from16 v8, v25

    move/from16 v9, v26

    move/from16 v10, v27

    move/from16 v11, v28

    move-object/from16 v12, v29

    move-object/from16 v13, v30

    move-object/from16 v14, v31

    move-object/from16 v16, v32

    move-object/from16 v7, v33

    goto :goto_23

    :cond_34
    invoke-virtual/range {p16 .. p16}, Lv0/r;->U()V

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v16, p15

    :goto_23
    invoke-virtual/range {p16 .. p16}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_35

    new-instance v6, Lf0/h;

    move-object v0, v6

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v34, v6

    move-object/from16 v6, p5

    move-object/from16 v35, v15

    move-object/from16 v15, p14

    move/from16 v17, p17

    move/from16 v18, p18

    move/from16 v19, p19

    invoke-direct/range {v0 .. v19}, Lf0/h;-><init>(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;III)V

    move-object/from16 v1, v34

    move-object/from16 v0, v35

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_35
    return-void
.end method
