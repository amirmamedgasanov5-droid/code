.class public abstract Lk0/l;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LH1/N;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    new-instance v7, LH1/N;

    const/16 v0, 0xe

    const/4 v1, 0x1

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    sget-object v4, LH1/O;->I:LH1/O;

    const/4 v5, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v6, 0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, LH1/N;-><init>(ZZZLH1/O;ZZ)V

    sput-object v7, Lk0/l;->a:LH1/N;

    return-void
.end method

.method public static final a(Li0/g;Li0/c;Lv0/r;I)V
    .locals 8

    const v0, 0x71816bae

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_2

    and-int/lit8 v0, p3, 0x8

    if-nez v0, :cond_0

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    const/4 v0, 0x2

    :goto_1
    or-int/2addr v0, p3

    goto :goto_2

    :cond_2
    move v0, p3

    :goto_2
    and-int/lit8 v2, p3, 0x30

    if-nez v2, :cond_4

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x20

    goto :goto_3

    :cond_3
    const/16 v2, 0x10

    :goto_3
    or-int/2addr v0, v2

    :cond_4
    and-int/lit8 v2, v0, 0x13

    const/4 v3, 0x1

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-eq v2, v4, :cond_5

    move v2, v3

    goto :goto_4

    :cond_5
    move v2, v5

    :goto_4
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p2, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_b

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1c

    if-lt v2, v4, :cond_6

    const v2, -0x3c2b2dd8

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p2, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_6
    const v2, -0x3c2a6e08

    invoke-virtual {p2, v2}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    const/4 v2, 0x0

    :goto_5
    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    and-int/lit8 v6, v0, 0xe

    if-eq v6, v1, :cond_8

    and-int/lit8 v0, v0, 0x8

    if-eqz v0, :cond_7

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_6

    :cond_7
    move v3, v5

    :cond_8
    :goto_6
    or-int v0, v4, v3

    invoke-virtual {p2, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_9

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_a

    :cond_9
    new-instance v1, LE0/f;

    const/16 v0, 0xe

    invoke-direct {v1, p1, v2, p0, v0}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    move-object v4, v1

    check-cast v4, LK4/c;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x3

    move-object v5, p2

    invoke-static/range {v2 .. v7}, LU/j;->b(LH0/q;LU/c;LK4/c;Lv0/r;II)V

    goto :goto_7

    :cond_b
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_7
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_c

    new-instance v0, LD0/e;

    const/16 v1, 0xf

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final b(IJLv0/r;I)V
    .locals 18

    move-wide/from16 v4, p1

    move-object/from16 v0, p3

    const v1, -0x49eca00d

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p4, 0x6

    const/4 v2, 0x4

    if-nez v1, :cond_1

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int v3, p4, v3

    goto :goto_1

    :cond_1
    move/from16 v1, p0

    move/from16 v3, p4

    :goto_1
    and-int/lit8 v6, p4, 0x30

    const/16 v7, 0x20

    if-nez v6, :cond_3

    invoke-virtual {v0, v4, v5}, Lv0/r;->e(J)Z

    move-result v6

    if-eqz v6, :cond_2

    move v6, v7

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v3, v6

    :cond_3
    and-int/lit8 v6, v3, 0x13

    const/4 v8, 0x1

    const/16 v9, 0x12

    const/4 v10, 0x0

    if-eq v6, v9, :cond_4

    move v6, v8

    goto :goto_3

    :cond_4
    move v6, v10

    :goto_3
    and-int/lit8 v9, v3, 0x1

    invoke-virtual {v0, v9, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_e

    sget-object v6, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v0, v6}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    and-int/lit8 v11, v3, 0xe

    if-ne v11, v2, :cond_5

    move v2, v8

    goto :goto_4

    :cond_5
    move v2, v10

    :goto_4
    or-int/2addr v2, v9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v11, Lv0/n;->a:Lv0/U;

    const/4 v12, -0x1

    if-nez v2, :cond_6

    if-ne v9, v11, :cond_7

    :cond_6
    filled-new-array/range {p0 .. p0}, [I

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    invoke-virtual {v2, v10, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ne v2, v12, :cond_9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_8

    new-instance v7, Lk0/k;

    const/4 v3, 0x0

    move-object v0, v7

    move/from16 v1, p0

    move/from16 v2, p4

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lk0/k;-><init>(IIIJ)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void

    :cond_9
    invoke-static {v2, v0, v10}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v12

    and-int/lit8 v2, v3, 0x70

    if-ne v2, v7, :cond_a

    goto :goto_5

    :cond_a
    move v8, v10

    :goto_5
    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v8, :cond_b

    if-ne v2, v11, :cond_d

    :cond_b
    const-wide/16 v2, 0x10

    cmp-long v2, v4, v2

    if-nez v2, :cond_c

    const/4 v2, 0x0

    goto :goto_6

    :cond_c
    new-instance v2, LO0/n;

    const/4 v3, 0x5

    invoke-direct {v2, v3, v4, v5}, LO0/n;-><init>(IJ)V

    :goto_6
    invoke-virtual {v0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    move-object/from16 v16, v2

    check-cast v16, LO0/n;

    sget-object v2, LH0/n;->a:LH0/n;

    sget v3, LU/f;->j:F

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v11

    sget-object v14, Le1/i;->b:Le1/S;

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x16

    invoke-static/range {v11 .. v17}, Landroidx/compose/ui/draw/a;->d(LH0/q;LT0/b;LH0/d;Le1/S;FLO0/n;I)LH0/q;

    move-result-object v2

    invoke-static {v2, v0, v10}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_7

    :cond_e
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_f

    new-instance v7, Lk0/k;

    const/4 v3, 0x1

    move-object v0, v7

    move/from16 v1, p0

    move/from16 v2, p4

    move-wide/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lk0/k;-><init>(IIIJ)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method

.method public static final c(Li0/g;Lm0/e;LK4/a;Lv0/r;I)V
    .locals 14

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v11, p4

    const v4, -0x799dedcc

    invoke-virtual {v0, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v11, 0x6

    const/4 v5, 0x4

    if-nez v4, :cond_2

    and-int/lit8 v4, v11, 0x8

    if-nez v4, :cond_0

    invoke-virtual {v0, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    :goto_0
    if-eqz v4, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    const/4 v4, 0x2

    :goto_1
    or-int/2addr v4, v11

    goto :goto_2

    :cond_2
    move v4, v11

    :goto_2
    and-int/lit8 v6, v11, 0x30

    const/16 v7, 0x20

    if-nez v6, :cond_5

    and-int/lit8 v6, v11, 0x40

    if-nez v6, :cond_3

    invoke-virtual {v0, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    goto :goto_3

    :cond_3
    invoke-virtual {v0, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    :goto_3
    if-eqz v6, :cond_4

    move v6, v7

    goto :goto_4

    :cond_4
    const/16 v6, 0x10

    :goto_4
    or-int/2addr v4, v6

    :cond_5
    and-int/lit16 v6, v11, 0x180

    if-nez v6, :cond_7

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x100

    goto :goto_5

    :cond_6
    const/16 v6, 0x80

    :goto_5
    or-int/2addr v4, v6

    :cond_7
    and-int/lit16 v6, v4, 0x93

    const/4 v8, 0x1

    const/16 v9, 0x92

    const/4 v10, 0x0

    if-eq v6, v9, :cond_8

    move v6, v8

    goto :goto_6

    :cond_8
    move v6, v10

    :goto_6
    and-int/lit8 v9, v4, 0x1

    invoke-virtual {v0, v9, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_11

    and-int/lit8 v6, v4, 0x70

    if-eq v6, v7, :cond_a

    and-int/lit8 v6, v4, 0x40

    if-eqz v6, :cond_9

    invoke-virtual {v0, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_7

    :cond_9
    move v6, v10

    goto :goto_8

    :cond_a
    :goto_7
    move v6, v8

    :goto_8
    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-nez v6, :cond_b

    if-ne v7, v9, :cond_c

    :cond_b
    new-instance v7, Lk0/n;

    new-instance v6, LC/f;

    new-instance v12, LG0/c;

    const/16 v13, 0x18

    invoke-direct {v12, p1, v13, v3}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 v13, 0x0

    invoke-direct {v6, v12, v13}, LC/f;-><init>(LK4/a;LK4/e;)V

    invoke-direct {v7, v6}, Lk0/n;-><init>(LC/f;)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object v6, v7

    check-cast v6, Lk0/n;

    and-int/lit8 v7, v4, 0xe

    if-eq v7, v5, :cond_e

    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_d

    invoke-virtual {v0, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    goto :goto_9

    :cond_d
    move v8, v10

    :cond_e
    :goto_9
    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v8, :cond_f

    if-ne v4, v9, :cond_10

    :cond_f
    new-instance v4, LA2/e;

    const/16 v5, 0x17

    invoke-direct {v4, v5, p0}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object v5, v4

    check-cast v5, LK4/a;

    new-instance v4, LY/p;

    const/4 v7, 0x3

    invoke-direct {v4, p1, v7, p0}, LY/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v7, 0x4e63add6    # 9.5495514E8f

    invoke-static {v7, v4, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v7

    const/4 v10, 0x0

    sget-object v8, Lk0/l;->a:LH1/N;

    const/16 v9, 0xd80

    move-object v4, v6

    move-object v6, v8

    move-object/from16 v8, p3

    invoke-static/range {v4 .. v10}, LH1/t;->a(LH1/M;LK4/a;LH1/N;LD0/g;Lv0/r;II)V

    goto :goto_a

    :cond_11
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_12

    new-instance v7, LD0/d;

    const/16 v5, 0xc

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final d(LH0/q;LD0/g;Lv0/r;I)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x2

    const v2, 0x52f9d6eb

    invoke-virtual {p2, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, p3, 0x6

    if-nez v2, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    or-int/2addr v2, p3

    goto :goto_1

    :cond_1
    move v2, p3

    :goto_1
    and-int/lit8 v3, p3, 0x30

    if-nez v3, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    if-eq v3, v4, :cond_4

    move v3, v0

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/2addr v0, v2

    invoke-virtual {p2, v0, v3}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lm0/g;->a:Lv0/B;

    sget-object v3, Lk0/j;->a:LD0/g;

    and-int/lit8 v3, v2, 0xe

    or-int/lit16 v3, v3, 0x1b0

    shl-int/lit8 v2, v2, 0x6

    and-int/lit16 v2, v2, 0x1c00

    or-int/2addr v2, v3

    invoke-static {p0, v0, p1, p2, v2}, LP3/U;->a(LH0/q;Lv0/B;LD0/g;Lv0/r;I)V

    goto :goto_4

    :cond_5
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_6

    new-instance v0, Lk0/h;

    invoke-direct {v0, p0, p1, p3, v1}, Lk0/h;-><init>(LH0/q;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method
