.class public abstract LV2/S0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/S0;->a:J

    return-void
.end method

.method public static final a(Ljava/lang/String;ZLK4/a;Lv0/r;II)V
    .locals 32

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v2, p4

    const v1, 0x683cf88d

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v4, v2

    :goto_1
    and-int/lit8 v5, p5, 0x2

    const/16 v6, 0x20

    if-eqz v5, :cond_3

    or-int/lit8 v4, v4, 0x30

    :cond_2
    move/from16 v7, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v7, v2, 0x30

    if-nez v7, :cond_2

    move/from16 v7, p1

    invoke-virtual {v0, v7}, Lv0/r;->g(Z)Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v6

    goto :goto_2

    :cond_4
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v4, v8

    :goto_3
    and-int/lit16 v8, v2, 0x180

    const/16 v9, 0x100

    if-nez v8, :cond_6

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    move v8, v9

    goto :goto_4

    :cond_5
    const/16 v8, 0x80

    :goto_4
    or-int/2addr v4, v8

    :cond_6
    and-int/lit16 v8, v4, 0x93

    const/16 v10, 0x92

    const/4 v15, 0x1

    const/4 v11, 0x0

    if-eq v8, v10, :cond_7

    move v8, v15

    goto :goto_5

    :cond_7
    move v8, v11

    :goto_5
    and-int/lit8 v10, v4, 0x1

    invoke-virtual {v0, v10, v8}, Lv0/r;->R(IZ)Z

    move-result v8

    if-eqz v8, :cond_12

    if-eqz v5, :cond_8

    move v7, v15

    :cond_8
    sget-object v5, LH0/n;->a:LH0/n;

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v8

    invoke-static {v5, v8}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v5

    if-eqz v7, :cond_9

    sget-wide v12, LO2/a;->g:J

    goto :goto_6

    :cond_9
    const-wide v12, 0xff2a2a2eL

    invoke-static {v12, v13}, LO0/q;->d(J)J

    move-result-wide v12

    :goto_6
    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v5, v12, v13, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v5

    and-int/lit8 v8, v4, 0x70

    if-ne v8, v6, :cond_a

    move v6, v15

    goto :goto_7

    :cond_a
    move v6, v11

    :goto_7
    and-int/lit16 v8, v4, 0x380

    if-ne v8, v9, :cond_b

    move v8, v15

    goto :goto_8

    :cond_b
    move v8, v11

    :goto_8
    or-int/2addr v6, v8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_c

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v8, v6, :cond_d

    :cond_c
    new-instance v8, LU/h;

    const/4 v6, 0x1

    invoke-direct {v8, v7, v3, v6}, LU/h;-><init>(ZLK4/a;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v8, LK4/a;

    const/4 v6, 0x3

    const/4 v9, 0x0

    invoke-static {v5, v11, v9, v8, v6}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v5

    const/16 v6, 0x16

    int-to-float v6, v6

    const/16 v8, 0xc

    int-to-float v8, v8

    invoke-static {v5, v6, v8}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v5

    sget-object v6, LH0/c;->I:LH0/h;

    invoke-static {v6, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v8, v0, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_e

    invoke-virtual {v0, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_e
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_9
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-nez v9, :cond_f

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    :cond_f
    invoke-static {v8, v0, v8, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v24, LO2/b;->f:Lr1/N;

    if-eqz v7, :cond_11

    sget-wide v5, LO0/u;->b:J

    :goto_a
    move-wide/from16 v29, v5

    goto :goto_b

    :cond_11
    sget-wide v5, LO2/a;->j:J

    goto :goto_a

    :goto_b
    and-int/lit8 v26, v4, 0xe

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v5, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v4, 0x0

    move v6, v15

    move-object v15, v4

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v27, 0x0

    const v28, 0xfffa

    move-object/from16 v4, p0

    move/from16 v31, v7

    move-wide/from16 v6, v29

    move-object/from16 v25, p3

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_12
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    move/from16 v31, v7

    :goto_c
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_13

    new-instance v7, LV2/A0;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, v31

    move-object/from16 v3, p2

    move/from16 v4, p4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LV2/A0;-><init>(Ljava/lang/String;ZLK4/a;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final b(LK4/a;Lv0/r;I)V
    .locals 10

    const-string v0, "onClose"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x6b77e466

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

    if-eq v2, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p1, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_8

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p1, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_3

    invoke-static {p1}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, LU4/w;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    if-ne v4, v3, :cond_4

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v4

    invoke-virtual {p1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v4, Lv0/Y;

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_5

    sget-object v6, Ly4/t;->I:Ly4/t;

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {p1, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v6, Lv0/Y;

    sget-object v7, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_6

    if-ne v9, v3, :cond_7

    :cond_6
    new-instance v9, LV2/D0;

    invoke-direct {v9, v1, v4, v5}, LV2/D0;-><init>(Landroid/content/Context;Lv0/Y;LB4/d;)V

    invoke-virtual {p1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v9, LK4/e;

    invoke-static {v9, v7, p1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v3, LV2/h;

    invoke-direct {v3, v2, v1, v4, v6}, LV2/h;-><init>(LU4/w;Landroid/content/Context;Lv0/Y;Lv0/Y;)V

    const v1, -0x64cfbadd

    invoke-static {v1, v3, p1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    shl-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v0, v0, 0x186

    const-string v2, "support inbox"

    invoke-static {v2, p0, v1, p1, v0}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_3

    :cond_8
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_9

    new-instance v0, LR2/u;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p2, v1}, LR2/u;-><init>(LK4/a;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final c(Ljava/lang/String;LK4/c;Ljava/lang/String;ILv0/r;II)V
    .locals 36

    move-object/from16 v2, p1

    move-object/from16 v0, p4

    move/from16 v1, p5

    const v3, 0x22428b3e

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v1, 0x6

    const/4 v4, 0x2

    move-object/from16 v7, p0

    if-nez v3, :cond_1

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    or-int/2addr v3, v1

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    and-int/lit8 v5, v1, 0x30

    const/16 v6, 0x10

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    move v5, v6

    :goto_2
    or-int/2addr v3, v5

    :cond_3
    and-int/lit16 v5, v1, 0x180

    if-nez v5, :cond_5

    move-object/from16 v5, p2

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/16 v9, 0x100

    goto :goto_3

    :cond_4
    const/16 v9, 0x80

    :goto_3
    or-int/2addr v3, v9

    goto :goto_4

    :cond_5
    move-object/from16 v5, p2

    :goto_4
    and-int/lit8 v9, p6, 0x8

    if-eqz v9, :cond_7

    or-int/lit16 v3, v3, 0xc00

    :cond_6
    move/from16 v10, p3

    goto :goto_6

    :cond_7
    and-int/lit16 v10, v1, 0xc00

    if-nez v10, :cond_6

    move/from16 v10, p3

    invoke-virtual {v0, v10}, Lv0/r;->d(I)Z

    move-result v11

    if-eqz v11, :cond_8

    const/16 v11, 0x800

    goto :goto_5

    :cond_8
    const/16 v11, 0x400

    :goto_5
    or-int/2addr v3, v11

    :goto_6
    and-int/lit16 v11, v3, 0x493

    const/16 v12, 0x492

    if-eq v11, v12, :cond_9

    const/4 v11, 0x1

    goto :goto_7

    :cond_9
    const/4 v11, 0x0

    :goto_7
    and-int/lit8 v12, v3, 0x1

    invoke-virtual {v0, v12, v11}, Lv0/r;->R(IZ)Z

    move-result v11

    if-eqz v11, :cond_12

    if-eqz v9, :cond_a

    const/16 v9, 0x6e

    move v12, v9

    goto :goto_8

    :cond_a
    move v12, v10

    :goto_8
    sget-object v13, LH0/n;->a:LH0/n;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v13, v11}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v9

    const/16 v10, 0x14

    int-to-float v10, v10

    invoke-static {v10}, Le0/g;->b(F)Le0/f;

    move-result-object v10

    invoke-static {v9, v10}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v9

    sget-wide v14, LO2/a;->c:J

    sget-object v10, LO0/q;->a:LO0/L;

    invoke-static {v9, v14, v15, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v9

    int-to-float v6, v6

    invoke-static {v9, v6}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v6

    int-to-float v9, v12

    const/4 v10, 0x0

    invoke-static {v9, v10, v4, v6}, Landroidx/compose/foundation/layout/c;->g(FFILH0/q;)LH0/q;

    move-result-object v4

    sget-object v6, LH0/c;->I:LH0/h;

    const/4 v14, 0x0

    invoke-static {v6, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v15, Lg1/k;->f:Lg1/j;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_b

    invoke-virtual {v0, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_b
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_9
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_c

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_d

    :cond_c
    invoke-static {v9, v0, v9, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v28, 0xf

    if-nez v4, :cond_e

    const v4, -0x5b989816

    invoke-virtual {v0, v4}, Lv0/r;->Z(I)V

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v31, LO2/a;->j:J

    shr-int/lit8 v4, v3, 0x6

    and-int/lit8 v4, v4, 0xe

    or-int/lit16 v4, v4, 0xc00

    move/from16 v25, v4

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v6, 0x0

    move v8, v11

    move-object v11, v6

    const-wide/16 v17, 0x0

    move/from16 v33, v12

    move-object v6, v13

    move-wide/from16 v12, v17

    const/4 v15, 0x0

    move-object v14, v15

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v26, 0x0

    const v27, 0x1fff2

    move/from16 v34, v3

    move-object/from16 v3, p2

    move-object/from16 v35, v6

    move-wide/from16 v5, v31

    move-wide/from16 v7, v29

    move-object/from16 v24, p4

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v3, 0x0

    :goto_a
    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_e
    move/from16 v34, v3

    move/from16 v33, v12

    move-object/from16 v35, v13

    move v3, v14

    const v4, -0x5be1b076

    invoke-virtual {v0, v4}, Lv0/r;->Z(I)V

    goto :goto_a

    :goto_b
    new-instance v23, Lr1/N;

    sget-wide v6, LO0/u;->c:J

    invoke-static/range {v28 .. v28}, LO3/D;->b(I)J

    move-result-wide v8

    const/16 v4, 0x15

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v16

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const v20, 0xfdfffc

    move-object/from16 v5, v23

    invoke-direct/range {v5 .. v20}, Lr1/N;-><init>(JJLv1/y;Lv1/n;JLC1/l;IJLr1/w;LC1/i;I)V

    new-instance v8, LO0/S;

    sget-wide v4, LO2/a;->g:J

    invoke-direct {v8, v4, v5}, LO0/S;-><init>(J)V

    move-object/from16 v4, v35

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v5

    and-int/lit8 v4, v34, 0x70

    const/16 v6, 0x20

    if-ne v4, v6, :cond_f

    const/4 v15, 0x1

    goto :goto_c

    :cond_f
    move v15, v3

    :goto_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v15, :cond_10

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_11

    :cond_10
    new-instance v3, LF0/p;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v2}, LF0/p;-><init>(ILK4/c;)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    move-object v4, v3

    check-cast v4, LK4/c;

    const v3, 0x30180

    and-int/lit8 v6, v34, 0xe

    or-int v20, v6, v3

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v21, 0x0

    const v22, 0xbfd8

    move-object/from16 v3, p0

    move-object/from16 v17, v8

    move-object/from16 v8, v23

    move-object/from16 v19, p4

    invoke-static/range {v3 .. v22}, Lf0/i;->a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    move/from16 v4, v33

    goto :goto_d

    :cond_12
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    move v4, v10

    :goto_d
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_13

    new-instance v8, LS2/e;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LS2/e;-><init>(Ljava/lang/String;LK4/c;Ljava/lang/String;III)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final d(LK4/a;Lv0/r;I)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const/4 v3, 0x1

    const-string v5, "onClose"

    invoke-static {v0, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v5, 0x3118a447

    invoke-virtual {v1, v5}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v5, v2, 0x6

    const/4 v6, 0x2

    if-nez v5, :cond_1

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    or-int/2addr v5, v2

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    and-int/lit8 v7, v5, 0x3

    if-eq v7, v6, :cond_2

    move v6, v3

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    and-int/2addr v3, v5

    invoke-virtual {v1, v3, v6}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-object v3, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v1, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    move-object v9, v3

    check-cast v9, Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v3, v6, :cond_3

    invoke-static/range {p1 .. p1}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v3

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v8, v3

    check-cast v8, LU4/w;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v6, :cond_4

    new-instance v3, LJ2/g;

    invoke-direct {v3, v9}, LJ2/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v7, v3

    check-cast v7, LJ2/g;

    sget-object v3, LJ2/a;->a:LJ2/a;

    sget-object v3, LJ2/a;->f:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v10, 0x0

    const-string v11, ""

    if-nez v3, :cond_5

    const-string v3, "email"

    iget-object v12, v7, LJ2/g;->b:Landroid/content/SharedPreferences;

    invoke-interface {v12, v3, v10}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_5

    move-object v3, v11

    :cond_5
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v6, :cond_6

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v12

    invoke-virtual {v1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v14, v12

    check-cast v14, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v6, :cond_7

    invoke-static {v11}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v12

    invoke-virtual {v1, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v12, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v6, :cond_8

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v13}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v13

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v13, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v6, :cond_9

    invoke-static {v11}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v1, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v15, Lv0/Y;

    sget-object v11, Lx4/n;->a:Lx4/n;

    invoke-virtual {v1, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual {v1, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v16, :cond_a

    if-ne v4, v6, :cond_b

    :cond_a
    new-instance v4, LV2/N0;

    invoke-direct {v4, v9, v3, v14, v10}, LV2/N0;-><init>(Landroid/content/Context;Ljava/lang/String;Lv0/Y;LB4/d;)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v4, LK4/e;

    invoke-static {v4, v11, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v4, LV2/z0;

    move-object v6, v4

    move-object v10, v3

    move-object v11, v12

    move-object v12, v15

    invoke-direct/range {v6 .. v14}, LV2/z0;-><init>(LJ2/g;LU4/w;Landroid/content/Context;Ljava/lang/String;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    const v3, -0x52a316e2

    invoke-static {v3, v4, v1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    shl-int/lit8 v4, v5, 0x3

    and-int/lit8 v4, v4, 0x70

    or-int/lit16 v4, v4, 0x186

    const-string v5, "support"

    invoke-static {v5, v0, v3, v1, v4}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_3

    :cond_c
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_3
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_d

    new-instance v3, LR2/u;

    const/4 v4, 0x4

    invoke-direct {v3, v0, v2, v4}, LR2/u;-><init>(LK4/a;II)V

    iput-object v3, v1, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final e(Landroid/content/Context;Lv0/Y;LD4/c;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p2, LV2/L0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LV2/L0;

    iget v1, v0, LV2/L0;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV2/L0;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV2/L0;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, LV2/L0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV2/L0;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, LV2/L0;->L:Lv0/Y;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p2, LU4/F;->b:Lb5/d;

    new-instance v2, LV2/M0;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, LV2/M0;-><init>(Landroid/content/Context;LB4/d;)V

    iput-object p1, v0, LV2/L0;->L:Lv0/Y;

    iput v3, v0, LV2/L0;->N:I

    invoke-static {p2, v2, v0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    check-cast p2, Ljava/util/List;

    invoke-interface {p1, p2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_2
    return-object v1
.end method

.method public static final f(Landroid/content/Context;Ljava/lang/String;Lv0/Y;LD4/c;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p3, LV2/Q0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV2/Q0;

    iget v1, v0, LV2/Q0;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV2/Q0;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LV2/Q0;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LV2/Q0;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV2/Q0;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p2, v0, LV2/Q0;->L:Lv0/Y;

    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object p3, LJ2/a;->a:LJ2/a;

    invoke-static {}, LJ2/a;->b()Z

    move-result p3

    if-nez p3, :cond_3

    :goto_1
    move-object v1, v3

    goto :goto_3

    :cond_3
    sget-object p3, LU4/F;->b:Lb5/d;

    new-instance v2, LV2/R0;

    const/4 v5, 0x0

    invoke-direct {v2, p0, p1, v5}, LV2/R0;-><init>(Landroid/content/Context;Ljava/lang/String;LB4/d;)V

    iput-object p2, v0, LV2/Q0;->L:Lv0/Y;

    iput v4, v0, LV2/Q0;->N:I

    invoke-static {p3, v2, v0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_2
    check-cast p3, Ljava/util/List;

    invoke-interface {p2, p3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_1

    :goto_3
    return-object v1
.end method
