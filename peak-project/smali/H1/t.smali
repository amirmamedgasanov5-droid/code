.class public abstract LH1/t;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lv0/B;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    sget-object v0, LH1/g;->K:LH1/g;

    sget-object v1, Lv0/U;->N:Lv0/U;

    new-instance v2, Lv0/B;

    invoke-direct {v2, v1, v0}, Lv0/B;-><init>(Lv0/K0;LK4/a;)V

    sput-object v2, LH1/t;->a:Lv0/B;

    return-void
.end method

.method public static final a(LH1/M;LK4/a;LH1/N;LD0/g;Lv0/r;II)V
    .locals 25

    move-object/from16 v8, p0

    move-object/from16 v9, p4

    move/from16 v10, p5

    const v0, -0x699ff8ef

    invoke-virtual {v9, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v10, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v9, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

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
    and-int/lit8 v1, p6, 0x2

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x30

    :cond_2
    move-object/from16 v2, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v2, v10, 0x30

    if-nez v2, :cond_2

    move-object/from16 v2, p1

    invoke-virtual {v9, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :goto_3
    and-int/lit16 v3, v10, 0x180

    move-object/from16 v15, p2

    if-nez v3, :cond_6

    invoke-virtual {v9, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x100

    goto :goto_4

    :cond_5
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v0, v3

    :cond_6
    and-int/lit16 v3, v10, 0xc00

    move-object/from16 v14, p3

    if-nez v3, :cond_8

    invoke-virtual {v9, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0x800

    goto :goto_5

    :cond_7
    const/16 v3, 0x400

    :goto_5
    or-int/2addr v0, v3

    :cond_8
    move v7, v0

    and-int/lit16 v0, v7, 0x493

    const/4 v6, 0x1

    const/16 v3, 0x492

    const/4 v5, 0x0

    if-eq v0, v3, :cond_9

    move v0, v6

    goto :goto_6

    :cond_9
    move v0, v5

    :goto_6
    and-int/lit8 v3, v7, 0x1

    invoke-virtual {v9, v3, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_21

    if-eqz v1, :cond_a

    const/16 v21, 0x0

    goto :goto_7

    :cond_a
    move-object/from16 v21, v2

    :goto_7
    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/view/View;

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, LD1/c;

    sget-object v0, LH1/t;->a:Lv0/B;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    sget-object v0, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v9, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, LD1/m;

    invoke-static/range {p4 .. p4}, Lv0/b;->w(Lv0/r;)Lv0/q;

    move-result-object v1

    invoke-static/range {p3 .. p4}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v0

    new-array v4, v5, [Ljava/lang/Object;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v5, v11, :cond_b

    sget-object v5, LH1/g;->L:LH1/g;

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v5, LK4/a;

    invoke-static {v4, v5, v9}, LE0/p;->b([Ljava/lang/Object;LK4/a;Lv0/r;)Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v20, v4

    check-cast v20, Ljava/util/UUID;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v11, :cond_c

    new-instance v5, LH1/J;

    move-object v4, v0

    move-object v0, v5

    move-object v13, v1

    move-object/from16 v1, v21

    move-object/from16 p1, v2

    move-object/from16 v2, p2

    move-object/from16 v22, v3

    move-object v12, v4

    move-object/from16 v4, v16

    move-object v10, v5

    const/16 v23, 0x0

    move-object/from16 v5, v17

    move v8, v6

    move-object/from16 v6, p0

    move/from16 v24, v7

    move-object/from16 v7, v20

    invoke-direct/range {v0 .. v7}, LH1/J;-><init>(LK4/a;LH1/N;Ljava/lang/String;Landroid/view/View;LD1/c;LH1/M;Ljava/util/UUID;)V

    new-instance v0, LH1/r;

    const/4 v1, 0x0

    invoke-direct {v0, v10, v1, v12}, LH1/r;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v1, LD0/g;

    const v2, -0x11bbdae4

    invoke-direct {v1, v2, v0, v8}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v10, v13, v1}, LH1/J;->i(Lv0/u;LK4/e;)V

    invoke-virtual {v9, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v10

    goto :goto_8

    :cond_c
    move-object/from16 p1, v2

    move-object/from16 v22, v3

    move v8, v6

    move/from16 v24, v7

    const/16 v23, 0x0

    :goto_8
    check-cast v4, LH1/J;

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v1, v24

    and-int/lit8 v2, v1, 0x70

    const/16 v3, 0x20

    if-ne v2, v3, :cond_d

    move v6, v8

    goto :goto_9

    :cond_d
    move/from16 v6, v23

    :goto_9
    or-int/2addr v0, v6

    and-int/lit16 v3, v1, 0x380

    const/16 v5, 0x100

    if-ne v3, v5, :cond_e

    move v6, v8

    goto :goto_a

    :cond_e
    move/from16 v6, v23

    :goto_a
    or-int/2addr v0, v6

    move-object/from16 v5, v22

    invoke-virtual {v9, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v0, v6

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    invoke-virtual {v9, v6}, Lv0/r;->d(I)Z

    move-result v6

    or-int/2addr v0, v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v0, :cond_f

    if-ne v6, v11, :cond_10

    :cond_f
    new-instance v6, LH1/k;

    const/16 v20, 0x0

    move-object v14, v6

    move-object v15, v4

    move-object/from16 v16, v21

    move-object/from16 v17, p2

    move-object/from16 v18, v5

    move-object/from16 v19, p1

    invoke-direct/range {v14 .. v20}, LH1/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v6, LK4/c;

    invoke-static {v4, v6, v9}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    const/16 v6, 0x20

    if-ne v2, v6, :cond_11

    move v6, v8

    goto :goto_b

    :cond_11
    move/from16 v6, v23

    :goto_b
    or-int/2addr v0, v6

    const/16 v2, 0x100

    if-ne v3, v2, :cond_12

    move v6, v8

    goto :goto_c

    :cond_12
    move/from16 v6, v23

    :goto_c
    or-int/2addr v0, v6

    invoke-virtual {v9, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    invoke-virtual {v9, v2}, Lv0/r;->d(I)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_13

    if-ne v2, v11, :cond_14

    :cond_13
    new-instance v2, LH1/l;

    move-object v14, v2

    move-object v15, v4

    move-object/from16 v16, v21

    move-object/from16 v17, p2

    move-object/from16 v18, v5

    move-object/from16 v19, p1

    invoke-direct/range {v14 .. v19}, LH1/l;-><init>(LH1/J;LK4/a;LH1/N;Ljava/lang/String;LD1/m;)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v2, LK4/a;

    invoke-static {v2, v9}, Lv0/b;->g(LK4/a;Lv0/r;)V

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    and-int/lit8 v1, v1, 0xe

    const/4 v2, 0x4

    if-ne v1, v2, :cond_15

    move v6, v8

    goto :goto_d

    :cond_15
    move/from16 v6, v23

    :goto_d
    or-int/2addr v0, v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_17

    if-ne v1, v11, :cond_16

    goto :goto_e

    :cond_16
    move-object/from16 v3, p0

    move v2, v8

    goto :goto_f

    :cond_17
    :goto_e
    new-instance v1, LG1/d;

    const/4 v0, 0x1

    move-object/from16 v3, p0

    move v2, v8

    invoke-direct {v1, v4, v0, v3}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_f
    check-cast v1, LK4/c;

    invoke-static {v3, v1, v9}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_18

    if-ne v1, v11, :cond_19

    :cond_18
    new-instance v1, LH1/n;

    const/4 v0, 0x0

    invoke-direct {v1, v4, v0}, LH1/n;-><init>(LH1/J;LB4/d;)V

    invoke-virtual {v9, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    check-cast v1, LK4/e;

    invoke-static {v1, v4, v9}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LH0/n;->a:LH0/n;

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_1a

    if-ne v5, v11, :cond_1b

    :cond_1a
    new-instance v5, LH1/o;

    const/4 v1, 0x0

    invoke-direct {v5, v4, v1}, LH1/o;-><init>(LH1/J;I)V

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v5, LK4/c;

    invoke-static {v0, v5}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual {v9, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    invoke-virtual {v9, v5}, Lv0/r;->d(I)Z

    move-result v5

    or-int/2addr v1, v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_1c

    if-ne v5, v11, :cond_1d

    :cond_1c
    new-instance v5, LH1/p;

    move-object/from16 v1, p1

    invoke-direct {v5, v4, v1}, LH1/p;-><init>(LH1/J;LD1/m;)V

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v5, Le1/L;

    iget-wide v6, v9, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v7, v9, Lv0/r;->S:Z

    if-eqz v7, :cond_1e

    invoke-virtual {v9, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_10

    :cond_1e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_10
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v5, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v4, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v9, Lv0/r;->S:Z

    if-nez v5, :cond_1f

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_20

    :cond_1f
    invoke-static {v1, v9, v1, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_20
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v9, v2}, Lv0/r;->p(Z)V

    move-object/from16 v2, v21

    goto :goto_11

    :cond_21
    move-object v3, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_11
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_22

    new-instance v8, LH1/q;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LH1/q;-><init>(LH1/M;LK4/a;LH1/N;LD0/g;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_22
    return-void
.end method

.method public static final b(Landroid/view/View;)Z
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/WindowManager$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    iget p0, p0, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 p0, p0, 0x2000

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method
