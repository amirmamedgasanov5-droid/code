.class public abstract LO3/U2;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V
    .locals 47

    move-object/from16 v1, p0

    move-object/from16 v0, p21

    move/from16 v15, p22

    move/from16 v14, p23

    move/from16 v13, p24

    const-string v2, "text"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, -0x1d467203

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v15, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v15

    goto :goto_1

    :cond_1
    move v2, v15

    :goto_1
    and-int/lit8 v5, v13, 0x2

    if-eqz v5, :cond_3

    or-int/lit8 v2, v2, 0x30

    :cond_2
    move-object/from16 v8, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v8, v15, 0x30

    if-nez v8, :cond_2

    move-object/from16 v8, p1

    invoke-virtual {v0, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x20

    goto :goto_2

    :cond_4
    const/16 v9, 0x10

    :goto_2
    or-int/2addr v2, v9

    :goto_3
    and-int/lit8 v9, v13, 0x4

    if-eqz v9, :cond_5

    or-int/lit16 v2, v2, 0x180

    move-wide/from16 v3, p2

    goto :goto_5

    :cond_5
    and-int/lit16 v12, v15, 0x180

    move-wide/from16 v3, p2

    if-nez v12, :cond_7

    invoke-virtual {v0, v3, v4}, Lv0/r;->e(J)Z

    move-result v17

    if-eqz v17, :cond_6

    const/16 v17, 0x100

    goto :goto_4

    :cond_6
    const/16 v17, 0x80

    :goto_4
    or-int v2, v2, v17

    :cond_7
    :goto_5
    and-int/lit8 v17, v13, 0x8

    const/16 v19, 0x400

    if-eqz v17, :cond_8

    or-int/lit16 v2, v2, 0xc00

    move-wide/from16 v10, p4

    goto :goto_7

    :cond_8
    and-int/lit16 v7, v15, 0xc00

    move-wide/from16 v10, p4

    if-nez v7, :cond_a

    invoke-virtual {v0, v10, v11}, Lv0/r;->e(J)Z

    move-result v22

    if-eqz v22, :cond_9

    const/16 v22, 0x800

    goto :goto_6

    :cond_9
    move/from16 v22, v19

    :goto_6
    or-int v2, v2, v22

    :cond_a
    :goto_7
    or-int/lit16 v7, v2, 0x6000

    and-int/lit8 v23, v13, 0x20

    const v24, 0x36000

    const/high16 v26, 0x10000

    if-eqz v23, :cond_c

    or-int v7, v2, v24

    :cond_b
    move-object/from16 v2, p7

    goto :goto_9

    :cond_c
    const/high16 v2, 0x30000

    and-int/2addr v2, v15

    if-nez v2, :cond_b

    move-object/from16 v2, p7

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_d

    const/high16 v27, 0x20000

    goto :goto_8

    :cond_d
    move/from16 v27, v26

    :goto_8
    or-int v7, v7, v27

    :goto_9
    and-int/lit8 v27, v13, 0x40

    const/high16 v28, 0x80000

    const/high16 v29, 0x100000

    const/high16 v30, 0x180000

    if-eqz v27, :cond_e

    or-int v7, v7, v30

    move-object/from16 v6, p8

    goto :goto_b

    :cond_e
    and-int v31, v15, v30

    move-object/from16 v6, p8

    if-nez v31, :cond_10

    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v32

    if-eqz v32, :cond_f

    move/from16 v32, v29

    goto :goto_a

    :cond_f
    move/from16 v32, v28

    :goto_a
    or-int v7, v7, v32

    :cond_10
    :goto_b
    const/high16 v32, 0x6c00000

    or-int v32, v7, v32

    and-int/lit16 v12, v13, 0x200

    if-eqz v12, :cond_12

    const/high16 v32, 0x36c00000

    or-int v32, v7, v32

    :cond_11
    move-object/from16 v7, p12

    goto :goto_d

    :cond_12
    const/high16 v7, 0x30000000

    and-int/2addr v7, v15

    if-nez v7, :cond_11

    move-object/from16 v7, p12

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v34

    if-eqz v34, :cond_13

    const/high16 v34, 0x20000000

    goto :goto_c

    :cond_13
    const/high16 v34, 0x10000000

    :goto_c
    or-int v32, v32, v34

    :goto_d
    and-int/lit16 v1, v13, 0x400

    if-eqz v1, :cond_14

    or-int/lit8 v16, v14, 0x6

    move-wide/from16 v2, p13

    goto :goto_f

    :cond_14
    and-int/lit8 v34, v14, 0x6

    move-wide/from16 v2, p13

    if-nez v34, :cond_16

    invoke-virtual {v0, v2, v3}, Lv0/r;->e(J)Z

    move-result v4

    if-eqz v4, :cond_15

    const/16 v25, 0x4

    goto :goto_e

    :cond_15
    const/16 v25, 0x2

    :goto_e
    or-int v16, v14, v25

    goto :goto_f

    :cond_16
    move/from16 v16, v14

    :goto_f
    and-int/lit16 v4, v13, 0x800

    if-eqz v4, :cond_18

    or-int/lit8 v16, v16, 0x30

    move/from16 v2, p15

    :cond_17
    :goto_10
    move/from16 v3, v16

    goto :goto_12

    :cond_18
    and-int/lit8 v25, v14, 0x30

    move/from16 v2, p15

    if-nez v25, :cond_17

    invoke-virtual {v0, v2}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_19

    const/16 v18, 0x20

    goto :goto_11

    :cond_19
    const/16 v18, 0x10

    :goto_11
    or-int v16, v16, v18

    goto :goto_10

    :goto_12
    and-int/lit16 v2, v13, 0x1000

    if-eqz v2, :cond_1b

    or-int/lit16 v3, v3, 0x180

    :cond_1a
    move/from16 v6, p16

    goto :goto_14

    :cond_1b
    and-int/lit16 v6, v14, 0x180

    if-nez v6, :cond_1a

    move/from16 v6, p16

    invoke-virtual {v0, v6}, Lv0/r;->g(Z)Z

    move-result v16

    if-eqz v16, :cond_1c

    const/16 v21, 0x100

    goto :goto_13

    :cond_1c
    const/16 v21, 0x80

    :goto_13
    or-int v3, v3, v21

    :goto_14
    and-int/lit16 v6, v13, 0x2000

    if-eqz v6, :cond_1e

    or-int/lit16 v3, v3, 0xc00

    :cond_1d
    move/from16 v7, p17

    goto :goto_15

    :cond_1e
    and-int/lit16 v7, v14, 0xc00

    if-nez v7, :cond_1d

    move/from16 v7, p17

    invoke-virtual {v0, v7}, Lv0/r;->d(I)Z

    move-result v16

    if-eqz v16, :cond_1f

    const/16 v19, 0x800

    :cond_1f
    or-int v3, v3, v19

    :goto_15
    or-int v3, v3, v24

    and-int v16, v14, v30

    if-nez v16, :cond_21

    and-int v16, v13, v26

    move-object/from16 v7, p20

    if-nez v16, :cond_20

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_20

    move/from16 v28, v29

    :cond_20
    or-int v3, v3, v28

    goto :goto_16

    :cond_21
    move-object/from16 v7, p20

    :goto_16
    const v16, 0x12492493

    and-int v7, v32, v16

    const v8, 0x12492492

    const/16 v18, 0x0

    if-ne v7, v8, :cond_23

    const v7, 0x92493

    and-int/2addr v7, v3

    const v8, 0x92492

    if-eq v7, v8, :cond_22

    goto :goto_17

    :cond_22
    move/from16 v7, v18

    goto :goto_18

    :cond_23
    :goto_17
    const/4 v7, 0x1

    :goto_18
    and-int/lit8 v8, v32, 0x1

    invoke-virtual {v0, v8, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_3d

    invoke-virtual/range {p21 .. p21}, Lv0/r;->W()V

    and-int/lit8 v7, v15, 0x1

    const v8, -0x380001

    if-eqz v7, :cond_26

    invoke-virtual/range {p21 .. p21}, Lv0/r;->A()Z

    move-result v7

    if-eqz v7, :cond_24

    goto :goto_19

    :cond_24
    invoke-virtual/range {p21 .. p21}, Lv0/r;->U()V

    and-int v1, v13, v26

    if-eqz v1, :cond_25

    and-int/2addr v3, v8

    :cond_25
    move-object/from16 v1, p1

    move-wide/from16 v27, p2

    move-object/from16 v29, p6

    move-object/from16 v30, p7

    move-object/from16 v34, p8

    move-wide/from16 v35, p9

    move-object/from16 v37, p11

    move-object/from16 v38, p12

    move-wide/from16 v39, p13

    move/from16 v41, p16

    move/from16 v9, p17

    move/from16 v42, p18

    move-object/from16 v8, p19

    move-object/from16 v6, p20

    move-wide v11, v10

    move/from16 v10, p15

    goto/16 :goto_25

    :cond_26
    :goto_19
    if-eqz v5, :cond_27

    sget-object v5, LH0/n;->a:LH0/n;

    goto :goto_1a

    :cond_27
    move-object/from16 v5, p1

    :goto_1a
    if-eqz v9, :cond_28

    sget-wide v19, LO0/u;->g:J

    goto :goto_1b

    :cond_28
    move-wide/from16 v19, p2

    :goto_1b
    if-eqz v17, :cond_29

    sget-wide v9, LD1/o;->c:J

    goto :goto_1c

    :cond_29
    move-wide v9, v10

    :goto_1c
    const/4 v7, 0x0

    if-eqz v23, :cond_2a

    move-object v11, v7

    goto :goto_1d

    :cond_2a
    move-object/from16 v11, p7

    :goto_1d
    if-eqz v27, :cond_2b

    move-object/from16 v17, v7

    goto :goto_1e

    :cond_2b
    move-object/from16 v17, p8

    :goto_1e
    sget-wide v21, LD1/o;->c:J

    if-eqz v12, :cond_2c

    move-object v12, v7

    goto :goto_1f

    :cond_2c
    move-object/from16 v12, p12

    :goto_1f
    if-eqz v1, :cond_2d

    move-wide/from16 v23, v21

    goto :goto_20

    :cond_2d
    move-wide/from16 v23, p13

    :goto_20
    if-eqz v4, :cond_2e

    const/4 v1, 0x1

    goto :goto_21

    :cond_2e
    move/from16 v1, p15

    :goto_21
    if-eqz v2, :cond_2f

    const/4 v2, 0x1

    goto :goto_22

    :cond_2f
    move/from16 v2, p16

    :goto_22
    if-eqz v6, :cond_30

    const v4, 0x7fffffff

    goto :goto_23

    :cond_30
    move/from16 v4, p17

    :goto_23
    and-int v6, v13, v26

    if-eqz v6, :cond_31

    sget-object v6, Ls0/e0;->a:Lv0/B;

    invoke-virtual {v0, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lr1/N;

    and-int/2addr v3, v8

    :goto_24
    move/from16 v41, v2

    move-object v8, v7

    move-object/from16 v29, v8

    move-object/from16 v37, v29

    move-object/from16 v30, v11

    move-object/from16 v38, v12

    move-object/from16 v34, v17

    move-wide/from16 v27, v19

    move-wide/from16 v35, v21

    move-wide/from16 v39, v23

    const/16 v42, 0x1

    move-wide v11, v9

    move v10, v1

    move v9, v4

    move-object v1, v5

    goto :goto_25

    :cond_31
    move-object/from16 v6, p20

    goto :goto_24

    :goto_25
    invoke-virtual/range {p21 .. p21}, Lv0/r;->q()V

    invoke-static/range {p0 .. p0}, LK2/c;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-wide v4, LD1/o;->c:J

    invoke-static {v11, v12, v4, v5}, LD1/o;->a(JJ)Z

    move-result v7

    if-nez v7, :cond_32

    move-object/from16 v17, v6

    move-wide v6, v11

    goto :goto_26

    :cond_32
    iget-object v7, v6, Lr1/N;->a:Lr1/E;

    move-object/from16 v17, v6

    iget-wide v6, v7, Lr1/E;->b:J

    :goto_26
    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v19

    invoke-virtual {v0, v6, v7}, Lv0/r;->e(J)Z

    move-result v20

    or-int v19, v19, v20

    move-wide/from16 v22, v11

    invoke-virtual/range {p21 .. p21}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    sget-object v12, Lv0/n;->a:Lv0/U;

    if-nez v19, :cond_33

    if-ne v11, v12, :cond_34

    :cond_33
    new-instance v11, Lv0/c0;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v13}, Lv0/c0;-><init>(F)V

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_34
    check-cast v11, Lv0/c0;

    const/4 v13, 0x1

    invoke-static {v10, v13}, LO3/u;->a(II)Z

    move-result v16

    if-eqz v16, :cond_36

    if-eq v9, v13, :cond_35

    if-nez v41, :cond_36

    :cond_35
    invoke-static {v6, v7, v4, v5}, LD1/o;->a(JJ)Z

    move-result v4

    if-nez v4, :cond_36

    move v4, v13

    goto :goto_27

    :cond_36
    move/from16 v4, v18

    :goto_27
    if-eqz v4, :cond_38

    invoke-virtual {v11}, Lv0/c0;->h()F

    move-result v5

    const/high16 v16, 0x3f800000    # 1.0f

    cmpg-float v5, v5, v16

    if-gez v5, :cond_38

    invoke-virtual {v11}, Lv0/c0;->h()F

    move-result v5

    const-wide v19, 0xff00000000L

    and-long v13, v6, v19

    const-wide/16 v19, 0x0

    cmp-long v19, v13, v19

    if-nez v19, :cond_37

    const-string v19, "Cannot perform operation for Unspecified type."

    invoke-static/range {v19 .. v19}, LD1/i;->a(Ljava/lang/String;)V

    :cond_37
    invoke-static {v6, v7}, LD1/o;->c(J)F

    move-result v6

    mul-float/2addr v6, v5

    invoke-static {v13, v14, v6}, LO3/D;->c(JF)J

    move-result-wide v5

    move-wide v6, v5

    goto :goto_28

    :cond_38
    move-wide/from16 v6, v22

    :goto_28
    const/high16 v5, 0x70000

    and-int/2addr v5, v3

    const/high16 v13, 0x20000

    if-ne v5, v13, :cond_39

    const/4 v5, 0x1

    goto :goto_29

    :cond_39
    move/from16 v5, v18

    :goto_29
    invoke-virtual {v0, v4}, Lv0/r;->g(Z)Z

    move-result v13

    or-int/2addr v5, v13

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v5, v13

    and-int/lit16 v13, v3, 0x1c00

    const/16 v14, 0x800

    if-ne v13, v14, :cond_3a

    const/16 v16, 0x1

    goto :goto_2a

    :cond_3a
    move/from16 v16, v18

    :goto_2a
    or-int v5, v5, v16

    invoke-virtual/range {p21 .. p21}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v5, :cond_3b

    if-ne v13, v12, :cond_3c

    :cond_3b
    new-instance v13, LL2/u;

    invoke-direct {v13, v8, v4, v9, v11}, LL2/u;-><init>(LK4/c;ZILv0/c0;)V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3c
    move-object/from16 v21, v13

    check-cast v21, LK4/c;

    const v4, 0x7fffe3f0

    and-int v24, v32, v4

    const v4, 0x38fffe

    and-int v25, v3, v4

    const/16 v26, 0x0

    move-object v3, v1

    move-wide/from16 v4, v27

    move-object/from16 v31, v17

    move-object/from16 v32, v8

    move-object/from16 v8, v29

    move/from16 v33, v9

    move-object/from16 v9, v30

    move/from16 v43, v10

    move-object/from16 v10, v34

    move-wide/from16 v44, v22

    move-wide/from16 v11, v35

    move-object/from16 v13, v37

    move-object/from16 v14, v38

    move-wide/from16 v15, v39

    move/from16 v17, v43

    move/from16 v18, v41

    move/from16 v19, v33

    move/from16 v20, v42

    move-object/from16 v22, v31

    move-object/from16 v23, p21

    invoke-static/range {v2 .. v26}, Ls0/e0;->b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object v2, v1

    move-wide/from16 v3, v27

    move-object/from16 v7, v29

    move-object/from16 v8, v30

    move-object/from16 v21, v31

    move-object/from16 v20, v32

    move/from16 v18, v33

    move-object/from16 v9, v34

    move-wide/from16 v10, v35

    move-object/from16 v12, v37

    move-object/from16 v13, v38

    move-wide/from16 v14, v39

    move/from16 v17, v41

    move/from16 v19, v42

    move/from16 v16, v43

    move-wide/from16 v5, v44

    goto :goto_2b

    :cond_3d
    invoke-virtual/range {p21 .. p21}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v14, p13

    move/from16 v16, p15

    move/from16 v17, p16

    move/from16 v18, p17

    move/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    move-wide v5, v10

    move-wide/from16 v10, p9

    :goto_2b
    invoke-virtual/range {p21 .. p21}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_3e

    new-instance v0, LL2/v;

    move-object/from16 p1, v0

    move-object/from16 v46, v1

    move-object/from16 v1, p0

    move/from16 v22, p22

    move/from16 v23, p23

    move/from16 v24, p24

    invoke-direct/range {v0 .. v24}, LL2/v;-><init>(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;III)V

    move-object/from16 v1, p1

    move-object/from16 v0, v46

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_3e
    return-void
.end method
