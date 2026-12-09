.class public abstract Ls0/e0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, Lv0/U;->N:Lv0/U;

    sget-object v1, Ls0/j;->T:Ls0/j;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v0, v1}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, Ls0/e0;->a:Lv0/B;

    return-void
.end method

.method public static final a(Lr1/N;Lv0/r;I)V
    .locals 4

    sget-object v0, LH2/a;->b:LD0/g;

    const v1, -0x1b6f9f5f

    invoke-virtual {p1, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p2, 0x6

    if-nez v1, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, p2

    goto :goto_1

    :cond_1
    move v1, p2

    :goto_1
    and-int/lit8 v2, p2, 0x30

    if-nez v2, :cond_3

    invoke-virtual {p1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    const/16 v3, 0x12

    if-ne v2, v3, :cond_5

    invoke-virtual {p1}, Lv0/r;->D()Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {p1}, Lv0/r;->U()V

    goto :goto_4

    :cond_5
    :goto_3
    sget-object v2, Ls0/e0;->a:Lv0/B;

    invoke-virtual {p1, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lr1/N;

    invoke-virtual {v3, p0}, Lr1/N;->d(Lr1/N;)Lr1/N;

    move-result-object v3

    invoke-virtual {v2, v3}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v2

    and-int/lit8 v1, v1, 0x70

    const/16 v3, 0x8

    or-int/2addr v1, v3

    invoke-static {v2, v0, p1, v1}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    :goto_4
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance v0, LH1/B;

    const/4 v1, 0x3

    invoke-direct {v0, p2, v1, p0}, LH1/B;-><init>(IILjava/lang/Object;)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final b(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V
    .locals 40

    move-wide/from16 v3, p2

    move-object/from16 v0, p21

    move/from16 v14, p22

    move/from16 v15, p23

    move/from16 v13, p24

    const v1, -0x7a7e7926

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v14, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x4

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v14

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v6, v14

    :goto_1
    and-int/lit8 v7, v13, 0x2

    if-eqz v7, :cond_3

    or-int/lit8 v6, v6, 0x30

    :cond_2
    move-object/from16 v10, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v10, v14, 0x30

    if-nez v10, :cond_2

    move-object/from16 v10, p1

    invoke-virtual {v0, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    const/16 v11, 0x20

    goto :goto_2

    :cond_4
    const/16 v11, 0x10

    :goto_2
    or-int/2addr v6, v11

    :goto_3
    and-int/lit16 v11, v14, 0x180

    const/16 v16, 0x80

    if-nez v11, :cond_6

    invoke-virtual {v0, v3, v4}, Lv0/r;->e(J)Z

    move-result v11

    if-eqz v11, :cond_5

    const/16 v11, 0x100

    goto :goto_4

    :cond_5
    move/from16 v11, v16

    :goto_4
    or-int/2addr v6, v11

    :cond_6
    and-int/lit16 v11, v14, 0xc00

    const/16 v17, 0x800

    const/16 v18, 0x400

    move-wide/from16 v8, p4

    if-nez v11, :cond_8

    invoke-virtual {v0, v8, v9}, Lv0/r;->e(J)Z

    move-result v20

    if-eqz v20, :cond_7

    move/from16 v20, v17

    goto :goto_5

    :cond_7
    move/from16 v20, v18

    :goto_5
    or-int v6, v6, v20

    :cond_8
    and-int/lit8 v20, v13, 0x10

    const/16 v21, 0x4000

    const/16 v22, 0x2000

    if-eqz v20, :cond_a

    or-int/lit16 v6, v6, 0x6000

    :cond_9
    move-object/from16 v2, p6

    goto :goto_7

    :cond_a
    and-int/lit16 v2, v14, 0x6000

    if-nez v2, :cond_9

    move-object/from16 v2, p6

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_b

    move/from16 v24, v21

    goto :goto_6

    :cond_b
    move/from16 v24, v22

    :goto_6
    or-int v6, v6, v24

    :goto_7
    and-int/lit8 v24, v13, 0x20

    const/high16 v25, 0x20000

    const/high16 v26, 0x30000

    const/high16 v27, 0x10000

    if-eqz v24, :cond_c

    or-int v6, v6, v26

    move-object/from16 v5, p7

    goto :goto_9

    :cond_c
    and-int v28, v14, v26

    move-object/from16 v5, p7

    if-nez v28, :cond_e

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v29

    if-eqz v29, :cond_d

    move/from16 v29, v25

    goto :goto_8

    :cond_d
    move/from16 v29, v27

    :goto_8
    or-int v6, v6, v29

    :cond_e
    :goto_9
    and-int/lit8 v29, v13, 0x40

    const/high16 v30, 0x80000

    const/high16 v31, 0x100000

    const/high16 v32, 0x180000

    if-eqz v29, :cond_f

    or-int v6, v6, v32

    move-object/from16 v11, p8

    goto :goto_b

    :cond_f
    and-int v33, v14, v32

    move-object/from16 v11, p8

    if-nez v33, :cond_11

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v34

    if-eqz v34, :cond_10

    move/from16 v34, v31

    goto :goto_a

    :cond_10
    move/from16 v34, v30

    :goto_a
    or-int v6, v6, v34

    :cond_11
    :goto_b
    and-int/lit16 v12, v13, 0x80

    const/high16 v35, 0xc00000

    if-eqz v12, :cond_12

    or-int v6, v6, v35

    move-wide/from16 v1, p9

    goto :goto_d

    :cond_12
    and-int v35, v14, v35

    move-wide/from16 v1, p9

    if-nez v35, :cond_14

    invoke-virtual {v0, v1, v2}, Lv0/r;->e(J)Z

    move-result v35

    if-eqz v35, :cond_13

    const/high16 v35, 0x800000

    goto :goto_c

    :cond_13
    const/high16 v35, 0x400000

    :goto_c
    or-int v6, v6, v35

    :cond_14
    :goto_d
    and-int/lit16 v1, v13, 0x100

    const/high16 v2, 0x6000000

    if-eqz v1, :cond_16

    or-int/2addr v6, v2

    :cond_15
    move-object/from16 v2, p11

    goto :goto_f

    :cond_16
    and-int/2addr v2, v14

    if-nez v2, :cond_15

    move-object/from16 v2, p11

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v35

    if-eqz v35, :cond_17

    const/high16 v35, 0x4000000

    goto :goto_e

    :cond_17
    const/high16 v35, 0x2000000

    :goto_e
    or-int v6, v6, v35

    :goto_f
    and-int/lit16 v2, v13, 0x200

    const/high16 v35, 0x30000000

    if-eqz v2, :cond_18

    or-int v6, v6, v35

    move-object/from16 v5, p12

    goto :goto_11

    :cond_18
    and-int v35, v14, v35

    move-object/from16 v5, p12

    if-nez v35, :cond_1a

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v35

    if-eqz v35, :cond_19

    const/high16 v35, 0x20000000

    goto :goto_10

    :cond_19
    const/high16 v35, 0x10000000

    :goto_10
    or-int v6, v6, v35

    :cond_1a
    :goto_11
    and-int/lit16 v5, v13, 0x400

    if-eqz v5, :cond_1b

    or-int/lit8 v23, v15, 0x6

    move-wide/from16 v8, p13

    goto :goto_13

    :cond_1b
    and-int/lit8 v35, v15, 0x6

    move-wide/from16 v8, p13

    if-nez v35, :cond_1d

    invoke-virtual {v0, v8, v9}, Lv0/r;->e(J)Z

    move-result v35

    if-eqz v35, :cond_1c

    const/16 v23, 0x4

    goto :goto_12

    :cond_1c
    const/16 v23, 0x2

    :goto_12
    or-int v23, v15, v23

    goto :goto_13

    :cond_1d
    move/from16 v23, v15

    :goto_13
    and-int/lit16 v8, v13, 0x800

    if-eqz v8, :cond_1e

    or-int/lit8 v23, v23, 0x30

    :goto_14
    move/from16 v9, v23

    goto :goto_16

    :cond_1e
    and-int/lit8 v9, v15, 0x30

    if-nez v9, :cond_20

    move/from16 v9, p15

    invoke-virtual {v0, v9}, Lv0/r;->d(I)Z

    move-result v28

    if-eqz v28, :cond_1f

    const/16 v33, 0x20

    goto :goto_15

    :cond_1f
    const/16 v33, 0x10

    :goto_15
    or-int v23, v23, v33

    goto :goto_14

    :cond_20
    move/from16 v9, p15

    goto :goto_14

    :goto_16
    and-int/lit16 v10, v13, 0x1000

    if-eqz v10, :cond_22

    or-int/lit16 v9, v9, 0x180

    :cond_21
    move/from16 v11, p16

    goto :goto_17

    :cond_22
    and-int/lit16 v11, v15, 0x180

    if-nez v11, :cond_21

    move/from16 v11, p16

    invoke-virtual {v0, v11}, Lv0/r;->g(Z)Z

    move-result v19

    if-eqz v19, :cond_23

    const/16 v16, 0x100

    :cond_23
    or-int v9, v9, v16

    :goto_17
    and-int/lit16 v11, v13, 0x2000

    if-eqz v11, :cond_25

    or-int/lit16 v9, v9, 0xc00

    :cond_24
    move/from16 v3, p17

    goto :goto_19

    :cond_25
    and-int/lit16 v3, v15, 0xc00

    if-nez v3, :cond_24

    move/from16 v3, p17

    invoke-virtual {v0, v3}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_18

    :cond_26
    move/from16 v17, v18

    :goto_18
    or-int v9, v9, v17

    :goto_19
    and-int/lit16 v4, v13, 0x4000

    if-eqz v4, :cond_28

    or-int/lit16 v9, v9, 0x6000

    :cond_27
    move/from16 v3, p18

    goto :goto_1b

    :cond_28
    and-int/lit16 v3, v15, 0x6000

    if-nez v3, :cond_27

    move/from16 v3, p18

    invoke-virtual {v0, v3}, Lv0/r;->d(I)Z

    move-result v16

    if-eqz v16, :cond_29

    goto :goto_1a

    :cond_29
    move/from16 v21, v22

    :goto_1a
    or-int v9, v9, v21

    :goto_1b
    const v16, 0x8000

    and-int v16, v13, v16

    if-eqz v16, :cond_2a

    or-int v9, v9, v26

    move-object/from16 v3, p19

    goto :goto_1d

    :cond_2a
    and-int v17, v15, v26

    move-object/from16 v3, p19

    if-nez v17, :cond_2c

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2b

    goto :goto_1c

    :cond_2b
    move/from16 v25, v27

    :goto_1c
    or-int v9, v9, v25

    :cond_2c
    :goto_1d
    and-int v17, v15, v32

    if-nez v17, :cond_2e

    and-int v17, v13, v27

    move-object/from16 v3, p20

    if-nez v17, :cond_2d

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2d

    move/from16 v30, v31

    :cond_2d
    or-int v9, v9, v30

    goto :goto_1e

    :cond_2e
    move-object/from16 v3, p20

    :goto_1e
    const v17, 0x12492493

    and-int v3, v6, v17

    const v15, 0x12492492

    if-ne v3, v15, :cond_30

    const v3, 0x92493

    and-int/2addr v3, v9

    const v15, 0x92492

    if-ne v3, v15, :cond_30

    invoke-virtual/range {p21 .. p21}, Lv0/r;->D()Z

    move-result v3

    if-nez v3, :cond_2f

    goto :goto_1f

    :cond_2f
    invoke-virtual/range {p21 .. p21}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-wide/from16 v10, p9

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-wide/from16 v22, p13

    move/from16 v16, p15

    move/from16 v17, p16

    move/from16 v18, p17

    move/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    goto/16 :goto_32

    :cond_30
    :goto_1f
    invoke-virtual/range {p21 .. p21}, Lv0/r;->W()V

    and-int/lit8 v3, v14, 0x1

    const v15, -0x380001

    if-eqz v3, :cond_34

    invoke-virtual/range {p21 .. p21}, Lv0/r;->A()Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_20

    :cond_31
    invoke-virtual/range {p21 .. p21}, Lv0/r;->U()V

    and-int v1, v13, v27

    if-eqz v1, :cond_32

    and-int/2addr v9, v15

    :cond_32
    move-object/from16 v3, p1

    move-object/from16 v17, p6

    move-object/from16 v18, p7

    move-object/from16 v19, p8

    move-wide/from16 v20, p9

    move-object/from16 v1, p11

    move-object/from16 v2, p12

    move-wide/from16 v22, p13

    move/from16 v8, p15

    move/from16 v10, p16

    move/from16 v11, p17

    move/from16 v5, p18

    move-object/from16 v7, p19

    :cond_33
    move-object/from16 v4, p20

    goto/16 :goto_2e

    :cond_34
    :goto_20
    if-eqz v7, :cond_35

    sget-object v3, LH0/n;->a:LH0/n;

    goto :goto_21

    :cond_35
    move-object/from16 v3, p1

    :goto_21
    const/4 v7, 0x0

    if-eqz v20, :cond_36

    move-object/from16 v17, v7

    goto :goto_22

    :cond_36
    move-object/from16 v17, p6

    :goto_22
    if-eqz v24, :cond_37

    move-object/from16 v18, v7

    goto :goto_23

    :cond_37
    move-object/from16 v18, p7

    :goto_23
    if-eqz v29, :cond_38

    move-object/from16 v19, v7

    goto :goto_24

    :cond_38
    move-object/from16 v19, p8

    :goto_24
    if-eqz v12, :cond_39

    sget-wide v20, LD1/o;->c:J

    goto :goto_25

    :cond_39
    move-wide/from16 v20, p9

    :goto_25
    if-eqz v1, :cond_3a

    move-object v1, v7

    goto :goto_26

    :cond_3a
    move-object/from16 v1, p11

    :goto_26
    if-eqz v2, :cond_3b

    move-object v2, v7

    goto :goto_27

    :cond_3b
    move-object/from16 v2, p12

    :goto_27
    if-eqz v5, :cond_3c

    sget-wide v22, LD1/o;->c:J

    goto :goto_28

    :cond_3c
    move-wide/from16 v22, p13

    :goto_28
    const/4 v5, 0x1

    if-eqz v8, :cond_3d

    move v8, v5

    goto :goto_29

    :cond_3d
    move/from16 v8, p15

    :goto_29
    if-eqz v10, :cond_3e

    move v10, v5

    goto :goto_2a

    :cond_3e
    move/from16 v10, p16

    :goto_2a
    if-eqz v11, :cond_3f

    const v11, 0x7fffffff

    goto :goto_2b

    :cond_3f
    move/from16 v11, p17

    :goto_2b
    if-eqz v4, :cond_40

    goto :goto_2c

    :cond_40
    move/from16 v5, p18

    :goto_2c
    if-eqz v16, :cond_41

    goto :goto_2d

    :cond_41
    move-object/from16 v7, p19

    :goto_2d
    and-int v4, v13, v27

    if-eqz v4, :cond_33

    sget-object v4, Ls0/e0;->a:Lv0/B;

    invoke-virtual {v0, v4}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lr1/N;

    and-int/2addr v9, v15

    :goto_2e
    invoke-virtual/range {p21 .. p21}, Lv0/r;->q()V

    const v12, -0x6cf36ecd

    invoke-virtual {v0, v12}, Lv0/r;->Z(I)V

    const-wide/16 v15, 0x10

    cmp-long v12, p2, v15

    const/4 v15, 0x0

    if-eqz v12, :cond_42

    move-wide/from16 v24, p2

    goto :goto_30

    :cond_42
    const v12, -0x6cf36bc8

    invoke-virtual {v0, v12}, Lv0/r;->Z(I)V

    invoke-virtual {v4}, Lr1/N;->b()J

    move-result-wide v24

    const-wide/16 v26, 0x10

    cmp-long v12, v24, v26

    if-eqz v12, :cond_43

    goto :goto_2f

    :cond_43
    sget-object v12, Ls0/m;->a:Lv0/B;

    invoke-virtual {v0, v12}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LO0/u;

    iget-wide v12, v12, LO0/u;->a:J

    move-wide/from16 v24, v12

    :goto_2f
    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    :goto_30
    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    if-eqz v2, :cond_44

    iget v12, v2, LC1/k;->a:I

    goto :goto_31

    :cond_44
    const/high16 v12, -0x80000000

    :goto_31
    const v13, 0xfd6f50

    move-object/from16 p6, v4

    move-wide/from16 p7, v24

    move-wide/from16 p9, p4

    move-object/from16 p11, v18

    move-object/from16 p12, v17

    move-object/from16 p13, v19

    move-wide/from16 p14, v20

    move-object/from16 p16, v1

    move/from16 p17, v12

    move-wide/from16 p18, v22

    move/from16 p20, v13

    invoke-static/range {p6 .. p20}, Lr1/N;->e(Lr1/N;JJLv1/y;Lv1/u;Lv1/n;JLC1/l;IJI)Lr1/N;

    move-result-object v12

    and-int/lit8 v6, v6, 0x7e

    shr-int/lit8 v13, v9, 0x6

    and-int/lit16 v13, v13, 0x1c00

    or-int/2addr v6, v13

    shl-int/lit8 v9, v9, 0x9

    const v13, 0xe000

    and-int/2addr v13, v9

    or-int/2addr v6, v13

    const/high16 v13, 0x70000

    and-int/2addr v13, v9

    or-int/2addr v6, v13

    const/high16 v13, 0x380000

    and-int/2addr v13, v9

    or-int/2addr v6, v13

    const/high16 v13, 0x1c00000

    and-int/2addr v9, v13

    or-int/2addr v6, v9

    const/4 v9, 0x0

    move-object/from16 p6, p0

    move-object/from16 p7, v3

    move-object/from16 p8, v12

    move-object/from16 p9, v7

    move/from16 p10, v8

    move/from16 p11, v10

    move/from16 p12, v11

    move/from16 p13, v5

    move-object/from16 p14, v9

    move-object/from16 p15, p21

    move/from16 p16, v6

    invoke-static/range {p6 .. p16}, Lf0/O;->b(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;I)V

    move-object v12, v1

    move-object v13, v2

    move-object v2, v3

    move/from16 v16, v8

    move-object/from16 v8, v18

    move-object/from16 v9, v19

    move/from16 v19, v5

    move/from16 v18, v11

    move-wide/from16 v38, v20

    move-object/from16 v21, v4

    move-object/from16 v20, v7

    move-object/from16 v7, v17

    move/from16 v17, v10

    move-wide/from16 v10, v38

    :goto_32
    invoke-virtual/range {p21 .. p21}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_45

    new-instance v5, Ls0/d0;

    move-object v0, v5

    move-object/from16 v1, p0

    move-wide/from16 v3, p2

    move-object/from16 v36, v5

    move-wide/from16 v5, p4

    move-object/from16 v37, v15

    move-wide/from16 v14, v22

    move/from16 v22, p22

    move/from16 v23, p23

    move/from16 v24, p24

    invoke-direct/range {v0 .. v24}, Ls0/d0;-><init>(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;III)V

    move-object/from16 v1, v36

    move-object/from16 v0, v37

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_45
    return-void
.end method
