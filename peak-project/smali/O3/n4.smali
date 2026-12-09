.class public abstract LO3/n4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;Lv0/r;II)V
    .locals 25

    move-object/from16 v14, p10

    move/from16 v13, p11

    const v0, 0x3335543

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    move-object/from16 v10, p0

    if-nez v0, :cond_1

    invoke-virtual {v14, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    if-nez v1, :cond_2

    or-int/lit8 v0, v0, 0x10

    :cond_2
    and-int/lit16 v1, v13, 0x180

    move-object/from16 v9, p2

    if-nez v1, :cond_4

    invoke-virtual {v14, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x100

    goto :goto_2

    :cond_3
    const/16 v1, 0x80

    :goto_2
    or-int/2addr v0, v1

    :cond_4
    or-int/lit16 v0, v0, 0xc00

    and-int/lit16 v1, v13, 0x6000

    if-nez v1, :cond_7

    and-int/lit8 v1, p12, 0x10

    if-nez v1, :cond_5

    move-object/from16 v1, p4

    invoke-virtual {v14, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x4000

    goto :goto_3

    :cond_5
    move-object/from16 v1, p4

    :cond_6
    const/16 v2, 0x2000

    :goto_3
    or-int/2addr v0, v2

    goto :goto_4

    :cond_7
    move-object/from16 v1, p4

    :goto_4
    const/high16 v2, 0x30000

    or-int/2addr v2, v0

    const/high16 v3, 0x180000

    and-int/2addr v3, v13

    if-nez v3, :cond_8

    const/high16 v2, 0xb0000

    or-int/2addr v2, v0

    :cond_8
    const/high16 v0, 0xc00000

    or-int/2addr v0, v2

    const/high16 v3, 0x6000000

    and-int/2addr v3, v13

    if-nez v3, :cond_9

    const/high16 v0, 0x2c00000

    or-int/2addr v0, v2

    :cond_9
    const/high16 v2, 0x30000000

    and-int/2addr v2, v13

    move-object/from16 v7, p9

    if-nez v2, :cond_b

    invoke-virtual {v14, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/high16 v2, 0x20000000

    goto :goto_5

    :cond_a
    const/high16 v2, 0x10000000

    :goto_5
    or-int/2addr v0, v2

    :cond_b
    const v2, 0x12492493

    and-int/2addr v2, v0

    const v3, 0x12492492

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v2, v3, :cond_c

    move v2, v5

    goto :goto_6

    :cond_c
    move v2, v4

    :goto_6
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {v14, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual/range {p10 .. p10}, Lv0/r;->W()V

    and-int/lit8 v2, v13, 0x1

    const v3, -0xe380001

    const v6, -0xe071

    if-eqz v2, :cond_f

    invoke-virtual/range {p10 .. p10}, Lv0/r;->A()Z

    move-result v2

    if-eqz v2, :cond_d

    goto :goto_7

    :cond_d
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    and-int/lit8 v2, v0, -0x71

    and-int/lit8 v4, p12, 0x10

    if-eqz v4, :cond_e

    and-int v2, v0, v6

    :cond_e
    and-int v0, v2, v3

    move-object/from16 v18, p1

    move/from16 v19, p3

    move-object/from16 v21, p5

    move-object/from16 v22, p6

    move/from16 v23, p7

    move-object/from16 v24, p8

    move-object/from16 v20, v1

    goto :goto_8

    :cond_f
    :goto_7
    invoke-static/range {p10 .. p10}, La0/v;->a(Lv0/r;)La0/s;

    move-result-object v2

    and-int/lit8 v8, v0, -0x71

    and-int/lit8 v11, p12, 0x10

    if-eqz v11, :cond_10

    sget-object v1, LY/i;->c:LY/d;

    and-int v8, v0, v6

    :cond_10
    sget-object v0, LH0/c;->U:LH0/f;

    invoke-static/range {p10 .. p10}, LO3/X3;->a(Lv0/r;)LV/n;

    move-result-object v6

    invoke-static/range {p10 .. p10}, LT/u0;->a(Lv0/r;)LT/r;

    move-result-object v11

    and-int/2addr v3, v8

    move-object/from16 v21, v0

    move-object/from16 v20, v1

    move-object/from16 v18, v2

    move v0, v3

    move/from16 v19, v4

    move/from16 v23, v5

    move-object/from16 v22, v6

    move-object/from16 v24, v11

    :goto_8
    invoke-virtual/range {p10 .. p10}, Lv0/r;->q()V

    and-int/lit8 v1, v0, 0xe

    or-int/lit16 v1, v1, 0x6000

    and-int/lit16 v2, v0, 0x380

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x1c00

    or-int/2addr v1, v2

    shr-int/lit8 v2, v0, 0x3

    const/high16 v3, 0x380000

    and-int/2addr v2, v3

    or-int/2addr v1, v2

    shl-int/lit8 v2, v0, 0xc

    const/high16 v3, 0x70000000

    and-int/2addr v2, v3

    or-int v15, v1, v2

    shr-int/lit8 v1, v0, 0xc

    and-int/lit8 v1, v1, 0xe

    shr-int/lit8 v0, v0, 0x12

    and-int/lit16 v0, v0, 0x1c00

    or-int v16, v1, v0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v4, 0x1

    const/4 v8, 0x0

    const/16 v17, 0x1900

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p2

    move/from16 v3, v19

    move-object/from16 v5, v22

    move/from16 v6, v23

    move-object/from16 v7, v24

    move-object/from16 v9, v21

    move-object/from16 v10, v20

    move-object/from16 v13, p9

    move-object/from16 v14, p10

    invoke-static/range {v0 .. v17}, LO3/o4;->a(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;Lv0/r;III)V

    move-object/from16 v2, v18

    move/from16 v4, v19

    move-object/from16 v5, v20

    move-object/from16 v6, v21

    move-object/from16 v7, v22

    move/from16 v8, v23

    move-object/from16 v9, v24

    goto :goto_9

    :cond_11
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move-object v5, v1

    :goto_9
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_12

    new-instance v14, LV2/Y0;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v10, p9

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, LV2/Y0;-><init>(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;II)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final b(LH0/q;La0/s;LY/b0;ZLY/f;LH0/g;LV/n;ZLT/r;LK4/c;Lv0/r;I)V
    .locals 24

    move-object/from16 v14, p10

    move/from16 v13, p11

    const v0, -0x705086e1

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    move-object/from16 v12, p0

    if-nez v0, :cond_1

    invoke-virtual {v14, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    if-nez v1, :cond_2

    or-int/lit8 v0, v0, 0x10

    :cond_2
    and-int/lit16 v1, v13, 0x180

    move-object/from16 v11, p2

    if-nez v1, :cond_4

    invoke-virtual {v14, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x100

    goto :goto_2

    :cond_3
    const/16 v1, 0x80

    :goto_2
    or-int/2addr v0, v1

    :cond_4
    or-int/lit16 v0, v0, 0xc00

    and-int/lit16 v1, v13, 0x6000

    move-object/from16 v7, p4

    if-nez v1, :cond_6

    invoke-virtual {v14, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0x4000

    goto :goto_3

    :cond_5
    const/16 v1, 0x2000

    :goto_3
    or-int/2addr v0, v1

    :cond_6
    const/high16 v1, 0x30000

    or-int/2addr v1, v0

    const/high16 v2, 0x180000

    and-int/2addr v2, v13

    if-nez v2, :cond_7

    const/high16 v1, 0xb0000

    or-int/2addr v1, v0

    :cond_7
    const/high16 v0, 0xc00000

    or-int/2addr v0, v1

    const/high16 v2, 0x6000000

    and-int/2addr v2, v13

    if-nez v2, :cond_8

    const/high16 v0, 0x2c00000

    or-int/2addr v0, v1

    :cond_8
    const/high16 v1, 0x30000000

    and-int/2addr v1, v13

    move-object/from16 v6, p9

    if-nez v1, :cond_a

    invoke-virtual {v14, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const/high16 v1, 0x20000000

    goto :goto_4

    :cond_9
    const/high16 v1, 0x10000000

    :goto_4
    or-int/2addr v0, v1

    :cond_a
    const v1, 0x12492493

    and-int/2addr v1, v0

    const v2, 0x12492492

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_b

    move v1, v4

    goto :goto_5

    :cond_b
    move v1, v3

    :goto_5
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v14, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-virtual/range {p10 .. p10}, Lv0/r;->W()V

    and-int/lit8 v1, v13, 0x1

    const v2, -0xe380071

    if-eqz v1, :cond_d

    invoke-virtual/range {p10 .. p10}, Lv0/r;->A()Z

    move-result v1

    if-eqz v1, :cond_c

    goto :goto_6

    :cond_c
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    and-int/2addr v0, v2

    move-object/from16 v18, p1

    move/from16 v19, p3

    move-object/from16 v20, p5

    move-object/from16 v21, p6

    move/from16 v22, p7

    move-object/from16 v23, p8

    goto :goto_7

    :cond_d
    :goto_6
    invoke-static/range {p10 .. p10}, La0/v;->a(Lv0/r;)La0/s;

    move-result-object v1

    sget-object v5, LH0/c;->R:LH0/g;

    invoke-static/range {p10 .. p10}, LO3/X3;->a(Lv0/r;)LV/n;

    move-result-object v8

    invoke-static/range {p10 .. p10}, LT/u0;->a(Lv0/r;)LT/r;

    move-result-object v9

    and-int/2addr v0, v2

    move-object/from16 v18, v1

    move/from16 v19, v3

    move/from16 v22, v4

    move-object/from16 v20, v5

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    :goto_7
    invoke-virtual/range {p10 .. p10}, Lv0/r;->q()V

    and-int/lit8 v1, v0, 0xe

    or-int/lit16 v1, v1, 0x6000

    and-int/lit16 v2, v0, 0x380

    or-int/2addr v1, v2

    and-int/lit16 v2, v0, 0x1c00

    or-int/2addr v1, v2

    shr-int/lit8 v2, v0, 0x3

    const/high16 v3, 0x380000

    and-int/2addr v2, v3

    or-int v15, v1, v2

    shr-int/lit8 v1, v0, 0xc

    and-int/lit8 v1, v1, 0x70

    shr-int/lit8 v2, v0, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/2addr v1, v2

    shr-int/lit8 v0, v0, 0x12

    and-int/lit16 v0, v0, 0x1c00

    or-int v16, v1, v0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/16 v17, 0x700

    move-object/from16 v0, p0

    move-object/from16 v1, v18

    move-object/from16 v2, p2

    move/from16 v3, v19

    move-object/from16 v5, v21

    move/from16 v6, v22

    move-object/from16 v7, v23

    move-object/from16 v11, v20

    move-object/from16 v12, p4

    move-object/from16 v13, p9

    move-object/from16 v14, p10

    invoke-static/range {v0 .. v17}, LO3/o4;->a(LH0/q;La0/s;LY/b0;ZZLV/n;ZLT/r;ILH0/f;LY/h;LH0/g;LY/f;LK4/c;Lv0/r;III)V

    move-object/from16 v2, v18

    move/from16 v4, v19

    move-object/from16 v6, v20

    move-object/from16 v7, v21

    move/from16 v8, v22

    move-object/from16 v9, v23

    goto :goto_8

    :cond_e
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    :goto_8
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v12

    if-eqz v12, :cond_f

    new-instance v13, La0/b;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v10, p9

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, La0/b;-><init>(LH0/q;La0/s;LY/b0;ZLY/f;LH0/g;LV/n;ZLT/r;LK4/c;I)V

    iput-object v13, v12, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method
