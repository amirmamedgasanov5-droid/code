.class public abstract LP3/j0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lq0/j;LH0/d;LD0/g;Lv0/r;I)V
    .locals 11

    const v0, -0x40fab302

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_2

    and-int/lit8 v0, p4, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, p4

    goto :goto_2

    :cond_2
    move v0, p4

    :goto_2
    and-int/lit8 v2, p4, 0x30

    const/16 v3, 0x20

    if-nez v2, :cond_4

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    const/16 v2, 0x10

    :goto_3
    or-int/2addr v0, v2

    :cond_4
    and-int/lit16 v2, p4, 0x180

    if-nez v2, :cond_6

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/16 v2, 0x100

    goto :goto_4

    :cond_5
    const/16 v2, 0x80

    :goto_4
    or-int/2addr v0, v2

    :cond_6
    and-int/lit16 v2, v0, 0x93

    const/4 v4, 0x1

    const/16 v5, 0x92

    const/4 v6, 0x0

    if-eq v2, v5, :cond_7

    move v2, v4

    goto :goto_5

    :cond_7
    move v2, v6

    :goto_5
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {p3, v5, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_d

    and-int/lit8 v2, v0, 0x70

    if-ne v2, v3, :cond_8

    move v2, v4

    goto :goto_6

    :cond_8
    move v2, v6

    :goto_6
    and-int/lit8 v3, v0, 0xe

    if-eq v3, v1, :cond_a

    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_9

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto :goto_7

    :cond_9
    move v4, v6

    :cond_a
    :goto_7
    or-int v1, v2, v4

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_b

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_c

    :cond_b
    new-instance v2, Lq0/i;

    invoke-direct {v2, p1, p0}, Lq0/i;-><init>(LH0/d;Lq0/j;)V

    invoke-virtual {p3, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v3, v2

    check-cast v3, Lq0/i;

    new-instance v1, LH1/N;

    sget-object v8, LH1/O;->I:LH1/O;

    const/4 v7, 0x1

    const/4 v9, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v10, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, LH1/N;-><init>(ZZZLH1/O;ZZ)V

    shl-int/lit8 v0, v0, 0x3

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v8, v0, 0x180

    const/4 v9, 0x2

    const/4 v4, 0x0

    move-object v5, v1

    move-object v6, p2

    move-object v7, p3

    invoke-static/range {v3 .. v9}, LH1/t;->a(LH1/M;LK4/a;LH1/N;LD0/g;Lv0/r;II)V

    goto :goto_8

    :cond_d
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_8
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_e

    new-instance v6, LD0/d;

    const/16 v5, 0xe

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;LD0/g;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b(Lq0/j;ZLC1/j;ZJFLH0/q;Lv0/r;I)V
    .locals 17

    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v9, p2

    move/from16 v10, p3

    move-object/from16 v11, p7

    move-object/from16 v12, p8

    move/from16 v13, p9

    const/4 v0, 0x1

    const v1, -0x1bcadee8

    invoke-virtual {v12, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v13, 0x6

    const/4 v2, 0x4

    if-nez v1, :cond_2

    and-int/lit8 v1, v13, 0x8

    if-nez v1, :cond_0

    invoke-virtual {v12, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    :goto_1
    or-int/2addr v1, v13

    goto :goto_2

    :cond_2
    move v1, v13

    :goto_2
    and-int/lit8 v3, v13, 0x30

    if-nez v3, :cond_4

    invoke-virtual {v12, v8}, Lv0/r;->g(Z)Z

    move-result v3

    if-eqz v3, :cond_3

    const/16 v3, 0x20

    goto :goto_3

    :cond_3
    const/16 v3, 0x10

    :goto_3
    or-int/2addr v1, v3

    :cond_4
    and-int/lit16 v3, v13, 0x180

    if-nez v3, :cond_6

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    invoke-virtual {v12, v3}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x100

    goto :goto_4

    :cond_5
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v1, v3

    :cond_6
    and-int/lit16 v3, v13, 0xc00

    if-nez v3, :cond_8

    invoke-virtual {v12, v10}, Lv0/r;->g(Z)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0x800

    goto :goto_5

    :cond_7
    const/16 v3, 0x400

    :goto_5
    or-int/2addr v1, v3

    :cond_8
    and-int/lit16 v3, v13, 0x6000

    if-nez v3, :cond_9

    or-int/lit16 v1, v1, 0x2000

    :cond_9
    const/high16 v3, 0x180000

    and-int/2addr v3, v13

    if-nez v3, :cond_b

    invoke-virtual {v12, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/high16 v3, 0x100000

    goto :goto_6

    :cond_a
    const/high16 v3, 0x80000

    :goto_6
    or-int/2addr v1, v3

    :cond_b
    const v3, 0x82493

    and-int/2addr v3, v1

    const v5, 0x82492

    const/4 v6, 0x0

    if-eq v3, v5, :cond_c

    move v3, v0

    goto :goto_7

    :cond_c
    move v3, v6

    :goto_7
    and-int/lit8 v5, v1, 0x1

    invoke-virtual {v12, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_1d

    invoke-virtual/range {p8 .. p8}, Lv0/r;->W()V

    and-int/lit8 v3, v13, 0x1

    const v5, -0xe001

    if-eqz v3, :cond_e

    invoke-virtual/range {p8 .. p8}, Lv0/r;->A()Z

    move-result v3

    if-eqz v3, :cond_d

    goto :goto_8

    :cond_d
    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    and-int/2addr v1, v5

    move-wide/from16 v14, p4

    goto :goto_9

    :cond_e
    :goto_8
    and-int/2addr v1, v5

    const-wide v14, 0x7fc000007fc00000L    # 2.247117487993712E307

    :goto_9
    invoke-virtual/range {p8 .. p8}, Lv0/r;->q()V

    sget-object v3, LC1/j;->J:LC1/j;

    sget-object v5, LC1/j;->I:LC1/j;

    if-eqz v8, :cond_12

    sget v16, Lq0/G;->a:F

    if-ne v9, v5, :cond_f

    if-eqz v10, :cond_10

    :cond_f
    if-ne v9, v3, :cond_11

    if-eqz v10, :cond_11

    :cond_10
    move v3, v0

    goto :goto_a

    :cond_11
    move v3, v6

    :goto_a
    move v5, v3

    goto :goto_c

    :cond_12
    sget v16, Lq0/G;->a:F

    if-ne v9, v5, :cond_13

    if-eqz v10, :cond_14

    :cond_13
    if-ne v9, v3, :cond_15

    if-eqz v10, :cond_15

    :cond_14
    move v3, v0

    goto :goto_b

    :cond_15
    move v3, v6

    :goto_b
    if-nez v3, :cond_16

    move v5, v0

    goto :goto_c

    :cond_16
    move v5, v6

    :goto_c
    if-eqz v5, :cond_17

    sget-object v3, LH0/a;->b:LH0/e;

    goto :goto_d

    :cond_17
    sget-object v3, LH0/a;->a:LH0/e;

    :goto_d
    and-int/lit8 v4, v1, 0xe

    if-eq v4, v2, :cond_19

    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_18

    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    goto :goto_e

    :cond_18
    move v2, v6

    goto :goto_f

    :cond_19
    :goto_e
    move v2, v0

    :goto_f
    and-int/lit8 v1, v1, 0x70

    const/16 v0, 0x20

    if-ne v1, v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_10

    :cond_1a
    move v0, v6

    :goto_10
    or-int/2addr v0, v2

    invoke-virtual {v12, v5}, Lv0/r;->g(Z)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p8 .. p8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_1b

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_1c

    :cond_1b
    new-instance v1, Lq0/a;

    invoke-direct {v1, v7, v8, v5}, Lq0/a;-><init>(Lq0/j;ZZ)V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    check-cast v1, LK4/c;

    invoke-static {v11, v1}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    sget-object v0, Lh1/n0;->s:Lv0/U0;

    invoke-virtual {v12, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lh1/O0;

    new-instance v2, Lq0/e;

    move-object v0, v2

    move-object v9, v2

    move-object v8, v3

    move-wide v2, v14

    move v10, v4

    move v4, v5

    move-object v5, v6

    move-object/from16 v6, p0

    invoke-direct/range {v0 .. v6}, Lq0/e;-><init>(Lh1/O0;JZLH0/q;Lq0/j;)V

    const v0, 0x515e2041

    invoke-static {v0, v9, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    or-int/lit16 v1, v10, 0x180

    invoke-static {v7, v8, v0, v12, v1}, LP3/j0;->a(Lq0/j;LH0/d;LD0/g;Lv0/r;I)V

    move-wide v5, v14

    goto :goto_11

    :cond_1d
    invoke-virtual/range {p8 .. p8}, Lv0/r;->U()V

    move-wide/from16 v5, p4

    :goto_11
    invoke-virtual/range {p8 .. p8}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_1e

    new-instance v12, Lq0/b;

    move-object v0, v12

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lq0/b;-><init>(Lq0/j;ZLC1/j;ZJFLH0/q;I)V

    iput-object v12, v10, Lv0/p0;->d:LK4/e;

    :cond_1e
    return-void
.end method

.method public static final c(ILH0/q;LK4/a;Lv0/r;Z)V
    .locals 4

    const v0, 0x7ddd909a

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p0, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p0

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    and-int/lit8 v1, p0, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p0, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p4}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v0, 0x93

    const/16 v2, 0x92

    const/4 v3, 0x1

    if-eq v1, v2, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/2addr v0, v3

    invoke-virtual {p3, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_7

    sget v0, Lq0/G;->a:F

    sget v1, Lq0/G;->b:F

    invoke-static {p1, v0, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    new-instance v1, Lq0/f;

    invoke-direct {v1, p2, p4}, Lq0/f;-><init>(LK4/a;Z)V

    invoke-static {v0, v1}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    invoke-static {v0, p3}, LY/c;->d(LH0/q;Lv0/r;)V

    goto :goto_5

    :cond_7
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_8

    new-instance v0, LX2/P0;

    invoke-direct {v0, p1, p2, p4, p0}, LX2/P0;-><init>(LH0/q;LK4/a;ZI)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final d(LL0/e;F)LO0/g;
    .locals 25

    move-object/from16 v0, p0

    move/from16 v3, p1

    float-to-double v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    mul-int/lit8 v1, v1, 0x2

    sget-object v2, LP3/k0;->a:LO0/g;

    sget-object v4, LP3/k0;->b:LO0/b;

    sget-object v5, LP3/k0;->c:LQ0/b;

    if-eqz v2, :cond_1

    if-eqz v4, :cond_1

    iget-object v6, v2, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    if-gt v1, v7, :cond_1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    if-le v1, v6, :cond_0

    goto :goto_1

    :cond_0
    :goto_0
    move-object v8, v2

    move-object v9, v4

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v2, 0x1

    invoke-static {v1, v1, v2}, LO0/q;->f(III)LO0/g;

    move-result-object v2

    sput-object v2, LP3/k0;->a:LO0/g;

    invoke-static {v2}, LO0/q;->a(LO0/g;)LO0/b;

    move-result-object v4

    sput-object v4, LP3/k0;->b:LO0/b;

    goto :goto_0

    :goto_2
    if-nez v5, :cond_2

    new-instance v1, LQ0/b;

    invoke-direct {v1}, LQ0/b;-><init>()V

    sput-object v1, LP3/k0;->c:LQ0/b;

    goto :goto_3

    :cond_2
    move-object v1, v5

    :goto_3
    iget-object v2, v0, LL0/e;->I:LL0/b;

    invoke-interface {v2}, LL0/b;->getLayoutDirection()LD1/m;

    move-result-object v2

    iget-object v4, v8, LO0/g;->a:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v10, v4

    const/16 v4, 0x20

    shl-long/2addr v5, v4

    const-wide v19, 0xffffffffL

    and-long v10, v10, v19

    or-long/2addr v5, v10

    iget-object v7, v1, LQ0/b;->I:LQ0/a;

    iget-object v15, v7, LQ0/a;->a:LD1/c;

    iget-object v13, v7, LQ0/a;->b:LD1/m;

    iget-object v14, v7, LQ0/a;->c:LO0/s;

    iget-wide v11, v7, LQ0/a;->d:J

    iput-object v0, v7, LQ0/a;->a:LD1/c;

    iput-object v2, v7, LQ0/a;->b:LD1/m;

    iput-object v9, v7, LQ0/a;->c:LO0/s;

    iput-wide v5, v7, LQ0/a;->d:J

    invoke-virtual {v9}, LO0/b;->g()V

    sget-wide v5, LO0/u;->b:J

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v16

    const-wide/16 v21, 0x0

    const/4 v0, 0x0

    const/16 v18, 0x3a

    move-object v10, v1

    move-wide/from16 v23, v11

    move-wide v11, v5

    move-object v6, v13

    move-object v5, v14

    move-wide/from16 v13, v21

    move-object v2, v15

    move-wide/from16 v15, v16

    move-object/from16 v17, v0

    invoke-static/range {v10 .. v18}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    const-wide v21, 0xff000000L

    invoke-static/range {v21 .. v22}, LO0/q;->d(J)J

    move-result-wide v11

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v13, v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    move-object/from16 p0, v2

    int-to-long v2, v0

    shl-long/2addr v13, v4

    and-long v2, v2, v19

    or-long v15, v13, v2

    const-wide/16 v13, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x78

    move-object v10, v1

    invoke-static/range {v10 .. v18}, LQ0/d;->J0(LQ0/d;JJJLQ0/g;I)V

    invoke-static/range {v21 .. v22}, LO0/q;->d(J)J

    move-result-wide v2

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v10, v0

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v12, v0

    shl-long/2addr v10, v4

    and-long v12, v12, v19

    or-long/2addr v10, v12

    const/16 v12, 0x78

    const/4 v13, 0x0

    move-object v0, v1

    move-object/from16 v14, p0

    move-wide v1, v2

    move/from16 v3, p1

    move-object v15, v5

    move-wide v4, v10

    move-object v10, v6

    move-object v6, v13

    move-object v11, v7

    move v7, v12

    invoke-static/range {v0 .. v7}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    invoke-virtual {v9}, LO0/b;->b()V

    iput-object v14, v11, LQ0/a;->a:LD1/c;

    iput-object v10, v11, LQ0/a;->b:LD1/m;

    iput-object v15, v11, LQ0/a;->c:LO0/s;

    move-wide/from16 v0, v23

    iput-wide v0, v11, LQ0/a;->d:J

    return-object v8
.end method
