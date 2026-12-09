.class public abstract LO3/o4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;Lv0/r;III)V
    .locals 42

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v15, p2

    move/from16 v14, p3

    move/from16 v13, p4

    move/from16 v12, p6

    move-object/from16 v11, p14

    move/from16 v10, p15

    move/from16 v9, p16

    move/from16 v8, p17

    const/16 v3, 0x400

    const/16 v16, 0x1

    const v5, 0x37213af3

    invoke-virtual {v11, v5}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v5, v10, 0x6

    if-nez v5, :cond_1

    invoke-virtual {v11, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v10

    goto :goto_1

    :cond_1
    move v5, v10

    :goto_1
    and-int/lit8 v17, v10, 0x30

    const/16 v18, 0x10

    if-nez v17, :cond_3

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2

    const/16 v17, 0x20

    goto :goto_2

    :cond_2
    move/from16 v17, v18

    :goto_2
    or-int v5, v5, v17

    :cond_3
    and-int/lit16 v6, v10, 0x180

    const/16 v20, 0x80

    if-nez v6, :cond_5

    invoke-virtual {v11, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    move/from16 v6, v20

    :goto_3
    or-int/2addr v5, v6

    :cond_5
    and-int/lit16 v6, v10, 0xc00

    if-nez v6, :cond_7

    invoke-virtual {v11, v14}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_4

    :cond_6
    move v6, v3

    :goto_4
    or-int/2addr v5, v6

    :cond_7
    and-int/lit16 v6, v10, 0x6000

    if-nez v6, :cond_9

    invoke-virtual {v11, v13}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_8

    const/16 v6, 0x4000

    goto :goto_5

    :cond_8
    const/16 v6, 0x2000

    :goto_5
    or-int/2addr v5, v6

    :cond_9
    const/high16 v6, 0x30000

    and-int/2addr v6, v10

    if-nez v6, :cond_b

    move-object/from16 v6, p5

    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_a

    const/high16 v23, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v23, 0x10000

    :goto_6
    or-int v5, v5, v23

    goto :goto_7

    :cond_b
    move-object/from16 v6, p5

    :goto_7
    const/high16 v23, 0x180000

    and-int v24, v10, v23

    if-nez v24, :cond_d

    invoke-virtual {v11, v12}, Lv0/r;->g(Z)Z

    move-result v24

    if-eqz v24, :cond_c

    const/high16 v24, 0x100000

    goto :goto_8

    :cond_c
    const/high16 v24, 0x80000

    :goto_8
    or-int v5, v5, v24

    :cond_d
    const/high16 v24, 0xc00000

    and-int v25, v10, v24

    move-object/from16 v2, p7

    if-nez v25, :cond_f

    invoke-virtual {v11, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v26

    if-eqz v26, :cond_e

    const/high16 v26, 0x800000

    goto :goto_9

    :cond_e
    const/high16 v26, 0x400000

    :goto_9
    or-int v5, v5, v26

    :cond_f
    const/high16 v26, 0x6000000

    and-int v27, v10, v26

    if-nez v27, :cond_10

    const/high16 v27, 0x2000000

    or-int v5, v5, v27

    :cond_10
    and-int/lit16 v7, v8, 0x200

    const/high16 v28, 0x30000000

    if-eqz v7, :cond_11

    or-int v5, v5, v28

    move-object/from16 v4, p9

    goto :goto_b

    :cond_11
    and-int v29, v10, v28

    move-object/from16 v4, p9

    if-nez v29, :cond_13

    invoke-virtual {v11, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v30

    if-eqz v30, :cond_12

    const/high16 v30, 0x20000000

    goto :goto_a

    :cond_12
    const/high16 v30, 0x10000000

    :goto_a
    or-int v5, v5, v30

    :cond_13
    :goto_b
    and-int/lit16 v2, v8, 0x400

    if-eqz v2, :cond_14

    or-int/lit8 v19, v9, 0x6

    :goto_c
    const/16 v3, 0x800

    goto :goto_e

    :cond_14
    and-int/lit8 v30, v9, 0x6

    move-object/from16 v3, p10

    if-nez v30, :cond_16

    invoke-virtual {v11, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v31

    if-eqz v31, :cond_15

    const/16 v19, 0x4

    goto :goto_d

    :cond_15
    const/16 v19, 0x2

    :goto_d
    or-int v19, v9, v19

    goto :goto_c

    :cond_16
    move/from16 v19, v9

    goto :goto_c

    :goto_e
    and-int/lit16 v4, v8, 0x800

    if-eqz v4, :cond_17

    or-int/lit8 v19, v19, 0x30

    :goto_f
    move/from16 v3, v19

    goto :goto_10

    :cond_17
    and-int/lit8 v3, v9, 0x30

    if-nez v3, :cond_19

    move-object/from16 v3, p11

    invoke-virtual {v11, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v31

    if-eqz v31, :cond_18

    const/16 v18, 0x20

    :cond_18
    or-int v19, v19, v18

    goto :goto_f

    :cond_19
    move-object/from16 v3, p11

    goto :goto_f

    :goto_10
    and-int/lit16 v6, v8, 0x1000

    if-eqz v6, :cond_1a

    or-int/lit16 v3, v3, 0x180

    goto :goto_11

    :cond_1a
    and-int/lit16 v8, v9, 0x180

    if-nez v8, :cond_1c

    move-object/from16 v8, p12

    invoke-virtual {v11, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_1b

    const/16 v20, 0x100

    :cond_1b
    or-int v3, v3, v20

    goto :goto_11

    :cond_1c
    move-object/from16 v8, p12

    :goto_11
    and-int/lit16 v8, v9, 0xc00

    if-nez v8, :cond_1e

    move-object/from16 v8, p13

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_1d

    const/16 v30, 0x800

    goto :goto_12

    :cond_1d
    const/16 v30, 0x400

    :goto_12
    or-int v3, v3, v30

    goto :goto_13

    :cond_1e
    move-object/from16 v8, p13

    :goto_13
    const v18, 0x12492493

    and-int v8, v5, v18

    const v9, 0x12492492

    if-ne v8, v9, :cond_20

    and-int/lit16 v8, v3, 0x493

    const/16 v9, 0x492

    if-eq v8, v9, :cond_1f

    goto :goto_14

    :cond_1f
    const/4 v8, 0x0

    goto :goto_15

    :cond_20
    :goto_14
    move/from16 v8, v16

    :goto_15
    and-int/lit8 v9, v5, 0x1

    invoke-virtual {v11, v9, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_57

    invoke-virtual/range {p14 .. p14}, Lv0/r;->W()V

    and-int/lit8 v8, v10, 0x1

    const v9, -0xe000001

    const/16 v18, 0x0

    if-eqz v8, :cond_22

    invoke-virtual/range {p14 .. p14}, Lv0/r;->A()Z

    move-result v8

    if-eqz v8, :cond_21

    goto :goto_17

    :cond_21
    invoke-virtual/range {p14 .. p14}, Lv0/r;->U()V

    and-int v2, v5, v9

    move/from16 v9, p8

    move-object/from16 v8, p9

    move-object/from16 v7, p10

    move-object/from16 v6, p11

    :goto_16
    move-object/from16 v5, p12

    goto :goto_1b

    :cond_22
    :goto_17
    and-int/2addr v5, v9

    if-eqz v7, :cond_23

    move-object/from16 v7, v18

    goto :goto_18

    :cond_23
    move-object/from16 v7, p9

    :goto_18
    if-eqz v2, :cond_24

    move-object/from16 v2, v18

    goto :goto_19

    :cond_24
    move-object/from16 v2, p10

    :goto_19
    if-eqz v4, :cond_25

    move-object/from16 v4, v18

    goto :goto_1a

    :cond_25
    move-object/from16 v4, p11

    :goto_1a
    if-eqz v6, :cond_26

    move-object v6, v4

    move-object v8, v7

    const/4 v9, 0x0

    move-object v7, v2

    move v2, v5

    move-object/from16 v5, v18

    goto :goto_1b

    :cond_26
    move-object v6, v4

    move-object v8, v7

    const/4 v9, 0x0

    move-object v7, v2

    move v2, v5

    goto :goto_16

    :goto_1b
    invoke-virtual/range {p14 .. p14}, Lv0/r;->q()V

    shr-int/lit8 v19, v2, 0x3

    and-int/lit8 v4, v19, 0xe

    shr-int/lit8 v20, v3, 0x6

    and-int/lit8 v20, v20, 0x70

    or-int v20, v4, v20

    invoke-static/range {p13 .. p14}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    and-int/lit8 v31, v20, 0xe

    xor-int/lit8 v10, v31, 0x6

    const/4 v12, 0x4

    if-le v10, v12, :cond_27

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_28

    :cond_27
    and-int/lit8 v10, v20, 0x6

    if-ne v10, v12, :cond_29

    :cond_28
    move/from16 v10, v16

    goto :goto_1c

    :cond_29
    const/4 v10, 0x0

    :goto_1c
    invoke-virtual/range {p14 .. p14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v20, v7

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-nez v10, :cond_2b

    if-ne v12, v7, :cond_2a

    goto :goto_1d

    :cond_2a
    move-object/from16 v31, v5

    move-object/from16 p8, v6

    goto :goto_1e

    :cond_2b
    :goto_1d
    new-instance v10, La0/c;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    new-instance v12, Lv0/d0;

    move-object/from16 v31, v5

    const v5, 0x7fffffff

    invoke-direct {v12, v5}, Lv0/d0;-><init>(I)V

    iput-object v12, v10, La0/c;->a:Lv0/d0;

    new-instance v12, Lv0/d0;

    invoke-direct {v12, v5}, Lv0/d0;-><init>(I)V

    iput-object v12, v10, La0/c;->b:Lv0/d0;

    new-instance v5, LX2/M0;

    const/4 v12, 0x5

    invoke-direct {v5, v1, v12}, LX2/M0;-><init>(Lv0/Y;I)V

    sget-object v1, Lv0/U;->L:Lv0/U;

    sget-object v12, Lv0/L0;->a:LB/d;

    new-instance v12, Lv0/E;

    invoke-direct {v12, v5, v1}, Lv0/E;-><init>(LK4/a;Lv0/U;)V

    new-instance v5, LL2/o;

    move-object/from16 p8, v6

    const/16 v6, 0x9

    invoke-direct {v5, v12, v0, v10, v6}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v6, Lv0/E;

    invoke-direct {v6, v5, v1}, Lv0/E;-><init>(LK4/a;Lv0/U;)V

    new-instance v12, LZ4/i;

    const-string v38, "getValue()Ljava/lang/Object;"

    const/16 v33, 0x0

    const-class v35, Lv0/T0;

    const-string v37, "value"

    const/16 v34, 0x1

    move-object/from16 v32, v12

    move-object/from16 v36, v6

    invoke-direct/range {v32 .. v38}, LZ4/i;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v11, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1e
    move-object v1, v12

    check-cast v1, LQ4/g;

    const/16 v5, 0x9

    shr-int/lit8 v5, v2, 0x9

    and-int/lit8 v6, v5, 0x70

    or-int/2addr v4, v6

    and-int/lit8 v6, v4, 0xe

    xor-int/lit8 v6, v6, 0x6

    const/4 v10, 0x4

    if-le v6, v10, :cond_2c

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2d

    :cond_2c
    and-int/lit8 v6, v4, 0x6

    if-ne v6, v10, :cond_2e

    :cond_2d
    move/from16 v6, v16

    goto :goto_1f

    :cond_2e
    const/4 v6, 0x0

    :goto_1f
    and-int/lit8 v12, v4, 0x70

    xor-int/lit8 v12, v12, 0x30

    const/16 v10, 0x20

    if-le v12, v10, :cond_2f

    invoke-virtual {v11, v13}, Lv0/r;->g(Z)Z

    move-result v12

    if-nez v12, :cond_30

    :cond_2f
    and-int/lit8 v4, v4, 0x30

    if-ne v4, v10, :cond_31

    :cond_30
    move/from16 v4, v16

    goto :goto_20

    :cond_31
    const/4 v4, 0x0

    :goto_20
    or-int/2addr v4, v6

    invoke-virtual/range {p14 .. p14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_32

    if-ne v6, v7, :cond_33

    :cond_32
    new-instance v6, La0/d;

    invoke-direct {v6, v0, v13}, La0/d;-><init>(La0/s;Z)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_33
    move-object/from16 v21, v6

    check-cast v21, La0/d;

    invoke-virtual/range {p14 .. p14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v7, :cond_34

    invoke-static/range {p14 .. p14}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v4

    invoke-virtual {v11, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_34
    move-object v12, v4

    check-cast v12, LU4/w;

    sget-object v4, Lh1/n0;->g:Lv0/U0;

    invoke-virtual {v11, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, LO0/z;

    sget-object v4, Lh1/n0;->v:Lv0/B;

    invoke-virtual {v11, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_35

    sget-object v4, Lb0/d0;->a:Lb0/h;

    move-object v6, v4

    goto :goto_21

    :cond_35
    move-object/from16 v6, v18

    :goto_21
    const v4, 0xfff0

    and-int/2addr v2, v4

    const/high16 v4, 0x380000

    and-int/2addr v5, v4

    or-int/2addr v2, v5

    shl-int/lit8 v5, v3, 0x12

    const/high16 v18, 0x1c00000

    and-int v32, v5, v18

    or-int v2, v2, v32

    const/high16 v32, 0xe000000

    and-int v5, v5, v32

    or-int/2addr v2, v5

    shl-int/lit8 v3, v3, 0x1b

    const/high16 v5, 0x70000000

    and-int/2addr v3, v5

    or-int/2addr v2, v3

    and-int/lit8 v3, v2, 0x70

    xor-int/lit8 v3, v3, 0x30

    const/16 v5, 0x20

    if-le v3, v5, :cond_36

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    :cond_36
    and-int/lit8 v3, v2, 0x30

    if-ne v3, v5, :cond_38

    :cond_37
    move/from16 v3, v16

    goto :goto_22

    :cond_38
    const/4 v3, 0x0

    :goto_22
    and-int/lit16 v5, v2, 0x380

    xor-int/lit16 v5, v5, 0x180

    const/16 v4, 0x100

    if-le v5, v4, :cond_39

    invoke-virtual {v11, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3a

    :cond_39
    and-int/lit16 v5, v2, 0x180

    if-ne v5, v4, :cond_3b

    :cond_3a
    move/from16 v4, v16

    goto :goto_23

    :cond_3b
    const/4 v4, 0x0

    :goto_23
    or-int/2addr v3, v4

    and-int/lit16 v4, v2, 0x1c00

    xor-int/lit16 v4, v4, 0xc00

    const/16 v5, 0x800

    if-le v4, v5, :cond_3c

    invoke-virtual {v11, v14}, Lv0/r;->g(Z)Z

    move-result v4

    if-nez v4, :cond_3d

    :cond_3c
    and-int/lit16 v4, v2, 0xc00

    if-ne v4, v5, :cond_3e

    :cond_3d
    move/from16 v4, v16

    goto :goto_24

    :cond_3e
    const/4 v4, 0x0

    :goto_24
    or-int/2addr v3, v4

    const v4, 0xe000

    and-int/2addr v4, v2

    xor-int/lit16 v4, v4, 0x6000

    const/16 v5, 0x4000

    if-le v4, v5, :cond_3f

    invoke-virtual {v11, v13}, Lv0/r;->g(Z)Z

    move-result v4

    if-nez v4, :cond_40

    :cond_3f
    and-int/lit16 v4, v2, 0x6000

    if-ne v4, v5, :cond_41

    :cond_40
    move/from16 v4, v16

    goto :goto_25

    :cond_41
    const/4 v4, 0x0

    :goto_25
    or-int/2addr v3, v4

    invoke-virtual {v11, v9}, Lv0/r;->d(I)Z

    move-result v4

    or-int/2addr v3, v4

    const/high16 v4, 0x380000

    and-int/2addr v4, v2

    xor-int v4, v4, v23

    const/high16 v5, 0x100000

    if-le v4, v5, :cond_42

    invoke-virtual {v11, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_43

    :cond_42
    and-int v4, v2, v23

    if-ne v4, v5, :cond_44

    :cond_43
    move/from16 v4, v16

    goto :goto_26

    :cond_44
    const/4 v4, 0x0

    :goto_26
    or-int/2addr v3, v4

    and-int v4, v2, v18

    xor-int v4, v4, v24

    const/high16 v5, 0x800000

    if-le v4, v5, :cond_45

    move-object/from16 v4, p8

    invoke-virtual {v11, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_46

    :cond_45
    and-int v4, v2, v24

    if-ne v4, v5, :cond_47

    :cond_46
    move/from16 v4, v16

    goto :goto_27

    :cond_47
    const/4 v4, 0x0

    :goto_27
    or-int/2addr v3, v4

    and-int v4, v2, v32

    xor-int v4, v4, v26

    const/high16 v5, 0x4000000

    if-le v4, v5, :cond_48

    move-object/from16 v4, v31

    invoke-virtual {v11, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_49

    :cond_48
    and-int v4, v2, v26

    if-ne v4, v5, :cond_4a

    :cond_49
    move/from16 v4, v16

    goto :goto_28

    :cond_4a
    const/4 v4, 0x0

    :goto_28
    or-int/2addr v3, v4

    const/high16 v4, 0x70000000

    and-int/2addr v4, v2

    xor-int v4, v4, v28

    const/high16 v5, 0x20000000

    if-le v4, v5, :cond_4b

    move-object/from16 v4, v20

    invoke-virtual {v11, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-nez v17, :cond_4c

    goto :goto_29

    :cond_4b
    move-object/from16 v4, v20

    :goto_29
    and-int v2, v2, v28

    if-ne v2, v5, :cond_4d

    :cond_4c
    move/from16 v2, v16

    goto :goto_2a

    :cond_4d
    const/4 v2, 0x0

    :goto_2a
    or-int/2addr v2, v3

    invoke-virtual {v11, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual/range {p14 .. p14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_4f

    if-ne v3, v7, :cond_4e

    goto :goto_2b

    :cond_4e
    move-object/from16 v17, p8

    move-object/from16 p9, v1

    move-object/from16 v20, v4

    move-object/from16 v39, v7

    move-object/from16 v23, v8

    move/from16 p8, v9

    move-object v1, v11

    move-object/from16 v18, v31

    goto :goto_2c

    :cond_4f
    :goto_2b
    new-instance v5, La0/l;

    move-object v2, v5

    move-object/from16 v3, p1

    move-object/from16 v17, p8

    move-object/from16 v20, v4

    move-object/from16 v18, v31

    move/from16 v4, p4

    move-object v0, v5

    move-object/from16 v5, p2

    move-object/from16 v22, v6

    move/from16 v6, p3

    move-object/from16 v39, v7

    move-object v7, v1

    move-object/from16 v23, v8

    move-object/from16 v8, v20

    move/from16 p8, v9

    move-object/from16 v9, v18

    move-object/from16 v24, v10

    move/from16 v10, p8

    move-object/from16 p9, v1

    move-object v1, v11

    move-object v11, v12

    move-object/from16 v12, v24

    move-object/from16 v13, v22

    move-object/from16 v14, v23

    move-object/from16 v15, v17

    invoke-direct/range {v2 .. v15}, La0/l;-><init>(La0/s;ZLY/b0;ZLQ4/g;LY/h;LY/f;ILU4/w;LO0/z;Lb0/h;LH0/f;LH0/g;)V

    invoke-virtual {v1, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v3, v0

    :goto_2c
    move-object v0, v3

    check-cast v0, La0/l;

    if-eqz p4, :cond_50

    sget-object v2, LV/v0;->I:LV/v0;

    :goto_2d
    move-object v8, v2

    goto :goto_2e

    :cond_50
    sget-object v2, LV/v0;->J:LV/v0;

    goto :goto_2d

    :goto_2e
    if-eqz p6, :cond_56

    const v2, -0x7bcdd0a8

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    and-int/lit8 v2, v19, 0xe

    xor-int/lit8 v2, v2, 0x6

    const/4 v3, 0x4

    move-object/from16 v11, p1

    if-le v2, v3, :cond_51

    invoke-virtual {v1, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_52

    :cond_51
    and-int/lit8 v2, v19, 0x6

    if-ne v2, v3, :cond_53

    :cond_52
    move/from16 v12, p8

    goto :goto_2f

    :cond_53
    move/from16 v12, p8

    const/16 v16, 0x0

    :goto_2f
    invoke-virtual {v1, v12}, Lv0/r;->d(I)Z

    move-result v2

    or-int v2, v16, v2

    invoke-virtual/range {p14 .. p14}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_54

    move-object/from16 v2, v39

    if-ne v3, v2, :cond_55

    :cond_54
    new-instance v3, La0/e;

    invoke-direct {v3, v11, v12}, La0/e;-><init>(La0/s;I)V

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_55
    check-cast v3, La0/e;

    iget-object v2, v11, La0/s;->o:Lh4/c;

    move/from16 v13, p3

    invoke-static {v3, v2, v13, v8}, Landroidx/compose/foundation/lazy/layout/a;->a(La0/e;Lh4/c;ZLV/v0;)LH0/q;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lv0/r;->p(Z)V

    :goto_30
    move-object v9, v2

    goto :goto_31

    :cond_56
    move-object/from16 v11, p1

    move/from16 v13, p3

    move/from16 v12, p8

    const/4 v3, 0x0

    const v2, -0x7bc74591

    invoke-virtual {v1, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v1, v3}, Lv0/r;->p(Z)V

    sget-object v2, LH0/n;->a:LH0/n;

    goto :goto_30

    :goto_31
    iget-object v2, v11, La0/s;->l:La0/p;

    move-object/from16 v14, p0

    invoke-interface {v14, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    iget-object v3, v11, La0/s;->m:Lb0/e;

    invoke-interface {v2, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    move-object/from16 v3, p9

    move-object/from16 v4, v21

    move-object v5, v8

    move/from16 v6, p6

    move/from16 v7, p3

    invoke-static/range {v2 .. v7}, Landroidx/compose/foundation/lazy/layout/a;->b(LH0/q;LQ4/g;La0/d;LV/v0;ZZ)LH0/q;

    move-result-object v2

    invoke-interface {v2, v9}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    iget-object v3, v11, La0/s;->n:Landroidx/compose/foundation/lazy/layout/b;

    iget-object v3, v3, Landroidx/compose/foundation/lazy/layout/b;->k:LH0/q;

    invoke-interface {v2, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    iget-object v9, v11, La0/s;->g:LW/i;

    const/4 v10, 0x0

    move-object/from16 v3, p1

    move-object v4, v8

    move/from16 v5, p6

    move/from16 v6, p3

    move-object/from16 v7, p5

    move-object v8, v9

    move v9, v10

    move-object/from16 v10, p7

    invoke-static/range {v2 .. v10}, Landroidx/compose/foundation/a;->h(LH0/q;LV/Q0;LV/v0;ZZLV/n;LW/i;ZLT/r;)LH0/q;

    move-result-object v3

    const/4 v7, 0x0

    iget-object v4, v11, La0/s;->p:Lb0/N;

    move-object/from16 v2, p9

    move-object v5, v0

    move-object/from16 v6, p14

    invoke-static/range {v2 .. v7}, Lb0/D;->a(LQ4/g;LH0/q;Lb0/N;La0/l;Lv0/r;I)V

    move v9, v12

    move-object/from16 v12, v17

    move-object/from16 v10, v23

    goto :goto_32

    :cond_57
    move-object v1, v11

    move v13, v14

    move-object/from16 v14, p0

    move-object v11, v0

    invoke-virtual/range {p14 .. p14}, Lv0/r;->U()V

    move/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v20, p10

    move-object/from16 v12, p11

    move-object/from16 v18, p12

    :goto_32
    invoke-virtual/range {p14 .. p14}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_58

    new-instance v8, La0/j;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move-object v14, v8

    move-object/from16 v8, p7

    move-object/from16 v11, v20

    move-object/from16 v13, v18

    move-object/from16 v40, v14

    move-object/from16 v14, p13

    move-object/from16 v41, v15

    move/from16 v15, p15

    move/from16 v16, p16

    move/from16 v17, p17

    invoke-direct/range {v0 .. v17}, La0/j;-><init>(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;III)V

    move-object/from16 v1, v40

    move-object/from16 v0, v41

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_58
    return-void
.end method
