.class public abstract Lb0/D;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:[Lb0/y;

.field public static final b:LR1/b;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Lb0/y;

    sput-object v0, Lb0/D;->a:[Lb0/y;

    new-instance v0, LR1/b;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LR1/b;-><init>(I)V

    sput-object v0, Lb0/D;->b:LR1/b;

    return-void
.end method

.method public static final a(LQ4/g;LH0/q;Lb0/N;La0/l;Lv0/r;I)V
    .locals 8

    const v0, 0x3ee63d6d

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p4, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p5

    goto :goto_1

    :cond_1
    move v0, p5

    :goto_1
    and-int/lit8 v1, p5, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p4, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p5, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p4, p2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, p5, 0xc00

    if-nez v1, :cond_8

    and-int/lit16 v1, p5, 0x1000

    if-nez v1, :cond_6

    invoke-virtual {p4, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_4

    :cond_6
    invoke-virtual {p4, p3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    :goto_4
    if-eqz v1, :cond_7

    const/16 v1, 0x800

    goto :goto_5

    :cond_7
    const/16 v1, 0x400

    :goto_5
    or-int/2addr v0, v1

    :cond_8
    and-int/lit16 v1, v0, 0x493

    const/16 v2, 0x492

    const/4 v3, 0x1

    if-eq v1, v2, :cond_9

    move v1, v3

    goto :goto_6

    :cond_9
    const/4 v1, 0x0

    :goto_6
    and-int/2addr v0, v3

    invoke-virtual {p4, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {p0, p4}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v0

    new-instance v1, Landroidx/compose/foundation/lazy/layout/c;

    invoke-direct {v1, p2, p1, p3, v0}, Landroidx/compose/foundation/lazy/layout/c;-><init>(Lb0/N;LH0/q;La0/l;Lv0/Y;)V

    const v0, -0x379ecb6b

    invoke-static {v0, v1, p4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v0, p4, v1}, Lb0/D;->c(LD0/g;Lv0/r;I)V

    goto :goto_7

    :cond_a
    invoke-virtual {p4}, Lv0/r;->U()V

    :goto_7
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p4

    if-eqz p4, :cond_b

    new-instance v7, LD0/c;

    const/4 v6, 0x5

    move-object v0, v7

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p5

    invoke-direct/range {v0 .. v6}, LD0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, p4, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final b(Ljava/lang/Object;ILb0/K;LD0/g;Lv0/r;I)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v1, p4

    move/from16 v6, p5

    const v2, 0x340208e3

    invoke-virtual {v1, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v6, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v6

    goto :goto_1

    :cond_1
    move v2, v6

    :goto_1
    and-int/lit8 v7, v6, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v1, v3}, Lv0/r;->d(I)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v2, v7

    :cond_3
    and-int/lit16 v7, v6, 0x180

    if-nez v7, :cond_5

    invoke-virtual {v1, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_3

    :cond_4
    const/16 v7, 0x80

    :goto_3
    or-int/2addr v2, v7

    :cond_5
    and-int/lit16 v7, v6, 0xc00

    if-nez v7, :cond_7

    invoke-virtual {v1, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_4

    :cond_6
    const/16 v7, 0x400

    :goto_4
    or-int/2addr v2, v7

    :cond_7
    and-int/lit16 v7, v2, 0x493

    const/16 v8, 0x492

    if-eq v7, v8, :cond_8

    const/4 v7, 0x1

    goto :goto_5

    :cond_8
    const/4 v7, 0x0

    :goto_5
    and-int/lit8 v8, v2, 0x1

    invoke-virtual {v1, v8, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_11

    invoke-virtual {v1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v1, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v7, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    sget-object v9, Lv0/n;->a:Lv0/U;

    if-nez v7, :cond_9

    if-ne v8, v9, :cond_a

    :cond_9
    new-instance v8, Lb0/J;

    invoke-direct {v8, v0, v4}, Lb0/J;-><init>(Ljava/lang/Object;Lb0/K;)V

    invoke-virtual {v1, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v8, Lb0/J;

    iput v3, v8, Lb0/J;->c:I

    iget-object v7, v8, Lb0/J;->g:Lv0/g0;

    sget-object v10, Le1/V;->a:Lv0/B;

    invoke-virtual {v1, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lb0/J;

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v12

    if-eqz v12, :cond_b

    invoke-virtual {v12}, LF0/h;->e()LK4/c;

    move-result-object v14

    goto :goto_6

    :cond_b
    const/4 v14, 0x0

    :goto_6
    invoke-static {v12}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v15

    :try_start_0
    invoke-virtual {v7}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Lb0/J;

    if-eq v11, v13, :cond_e

    invoke-virtual {v7, v11}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget v7, v8, Lb0/J;->d:I

    if-lez v7, :cond_e

    iget-object v7, v8, Lb0/J;->e:Lb0/J;

    if-eqz v7, :cond_c

    invoke-virtual {v7}, Lb0/J;->b()V

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_9

    :cond_c
    :goto_7
    if-eqz v11, :cond_d

    invoke-virtual {v11}, Lb0/J;->a()Lb0/J;

    goto :goto_8

    :cond_d
    const/4 v11, 0x0

    :goto_8
    iput-object v11, v8, Lb0/J;->e:Lb0/J;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_e
    invoke-static {v12, v15, v14}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v7, :cond_f

    if-ne v11, v9, :cond_10

    :cond_f
    new-instance v11, LE0/e;

    const/16 v7, 0x1b

    invoke-direct {v11, v7, v8}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v11, LK4/c;

    invoke-static {v8, v11, v1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v10, v8}, Lv0/B;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v7

    shr-int/lit8 v2, v2, 0x6

    and-int/lit8 v2, v2, 0x70

    const/16 v8, 0x8

    or-int/2addr v2, v8

    invoke-static {v7, v5, v1, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_a

    :goto_9
    invoke-static {v12, v15, v14}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw v0

    :cond_11
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_12

    new-instance v8, LU/g;

    move-object v1, v8

    move-object/from16 v2, p0

    move/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p5

    invoke-direct/range {v1 .. v6}, LU/g;-><init>(Ljava/lang/Object;ILb0/K;LD0/g;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final c(LD0/g;Lv0/r;I)V
    .locals 9

    const v0, -0x2a4a252b

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v1, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    move v1, v3

    :goto_2
    and-int/2addr v0, v4

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, LE0/m;->a:Lv0/U0;

    invoke-virtual {p1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LE0/k;

    invoke-static {p1}, LE0/p;->e(Lv0/r;)LE0/i;

    move-result-object v2

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    new-instance v5, LB4/b;

    const/16 v6, 0xf

    invoke-direct {v5, v6}, LB4/b;-><init>(I)V

    new-instance v6, LZ2/d;

    const/4 v7, 0x3

    invoke-direct {v6, v1, v7, v2}, LZ2/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v7, Lo0/p;

    const/4 v8, 0x3

    invoke-direct {v7, v5, v8, v6}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {p1, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v5, v6

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_3

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_4

    :cond_3
    new-instance v6, LG0/c;

    const/16 v5, 0x15

    invoke-direct {v6, v1, v5, v2}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v6, LK4/a;

    invoke-static {v4, v7, v6, p1, v3}, LE0/p;->c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lb0/W;

    invoke-virtual {v0, v1}, Lv0/U0;->a(Ljava/lang/Object;)Lq/u0;

    move-result-object v0

    new-instance v2, LY/p;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3, v1}, LY/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v1, -0x189b31eb

    invoke-static {v1, v2, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x38

    invoke-static {v0, v1, p1, v2}, Lv0/b;->a(Lq/u0;LK4/e;Lv0/r;I)V

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_6

    new-instance v0, LV2/c0;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p2, v1}, LV2/c0;-><init>(LD0/g;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final d(La0/i;Ljava/lang/Object;ILjava/lang/Object;Lv0/r;I)V
    .locals 7

    const v0, 0x55d242fd

    invoke-virtual {p4, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p5, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p4, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p5

    goto :goto_1

    :cond_1
    move v0, p5

    :goto_1
    and-int/lit8 v1, p5, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p4, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p5, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p4, p2}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, p5, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {p4, p3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v0, 0x493

    const/16 v2, 0x492

    const/4 v3, 0x1

    if-eq v1, v2, :cond_8

    move v1, v3

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    :goto_5
    and-int/2addr v0, v3

    invoke-virtual {p4, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_9

    move-object v0, p1

    check-cast v0, LE0/d;

    new-instance v1, Lb0/G;

    invoke-direct {v1, p2, p0, p3}, Lb0/G;-><init>(ILa0/i;Ljava/lang/Object;)V

    const v2, 0x3a785bde

    invoke-static {v2, v1, p4}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    const/16 v2, 0x30

    invoke-interface {v0, p3, v1, p4, v2}, LE0/d;->a(Ljava/lang/Object;LD0/g;Lv0/r;I)V

    goto :goto_6

    :cond_9
    invoke-virtual {p4}, Lv0/r;->U()V

    :goto_6
    invoke-virtual {p4}, Lv0/r;->t()Lv0/p0;

    move-result-object p4

    if-eqz p4, :cond_a

    new-instance v6, LU/g;

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, LU/g;-><init>(La0/i;Ljava/lang/Object;ILjava/lang/Object;I)V

    iput-object v6, p4, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final e(ILx0/b;)I
    .locals 5

    iget v0, p1, Lx0/b;->K:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :cond_0
    :goto_0
    if-ge v1, v0, :cond_3

    sub-int v2, v0, v1

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v1

    iget-object v3, p1, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v4, v3, v2

    check-cast v4, Lb0/i;

    iget v4, v4, Lb0/i;->a:I

    if-ne v4, p0, :cond_1

    :goto_1
    move v1, v2

    goto :goto_2

    :cond_1
    if-ge v4, p0, :cond_2

    add-int/lit8 v1, v2, 0x1

    aget-object v3, v3, v1

    check-cast v3, Lb0/i;

    iget v3, v3, Lb0/i;->a:I

    if-ge p0, v3, :cond_0

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v2, -0x1

    goto :goto_0

    :cond_3
    :goto_2
    return v1
.end method

.method public static final f(ILa0/i;Ljava/lang/Object;)I
    .locals 1

    if-eqz p2, :cond_2

    invoke-virtual {p1}, La0/i;->c()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, La0/i;->c()I

    move-result v0

    if-ge p0, v0, :cond_1

    invoke-virtual {p1, p0}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p0

    :cond_1
    iget-object p1, p1, La0/i;->d:LF0/A;

    invoke-virtual {p1, p2}, LF0/A;->e(Ljava/lang/Object;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_2

    return p1

    :cond_2
    :goto_0
    return p0
.end method
