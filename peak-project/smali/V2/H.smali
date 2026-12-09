.class public abstract LV2/H;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:LD0/g;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    new-instance v0, LM2/d;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, 0x5a1accd3

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LV2/H;->a:LD0/g;

    new-instance v0, LM2/d;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LM2/d;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x1f500c24

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LV2/H;->b:LD0/g;

    return-void
.end method

.method public static final a(LK4/a;LK4/a;LK4/a;Lv0/r;I)V
    .locals 8

    const-string v0, "onClose"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0xeb338e2

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p4

    goto :goto_1

    :cond_1
    move v0, p4

    :goto_1
    and-int/lit8 v1, p4, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p3, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, p4, 0x180

    if-nez v1, :cond_5

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    if-eq v1, v2, :cond_6

    const/4 v1, 0x1

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p3, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, Lv0/n;->a:Lv0/U;

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p3, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Context;

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-ne v3, v1, :cond_7

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    invoke-virtual {p3, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v3, Lv0/Y;

    sget-object v5, Lx4/n;->a:Lx4/n;

    invoke-virtual {p3, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v6, :cond_8

    if-ne v7, v1, :cond_9

    :cond_8
    new-instance v7, LV2/k;

    invoke-direct {v7, v2, v3, v4}, LV2/k;-><init>(Landroid/content/Context;Lv0/Y;LB4/d;)V

    invoke-virtual {p3, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v7, LK4/e;

    invoke-static {v7, v5, p3}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v1, LV2/h;

    invoke-direct {v1, p1, p0, p2, v3}, LV2/h;-><init>(LK4/a;LK4/a;LK4/a;Lv0/Y;)V

    const v2, -0x5dcda59

    invoke-static {v2, v1, p3}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v1

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/lit16 v0, v0, 0x186

    const-string v2, "admin console"

    invoke-static {v2, p2, v1, p3, v0}, LV2/O;->b(Ljava/lang/String;LK4/a;LD0/g;Lv0/r;I)V

    goto :goto_5

    :cond_a
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_b

    new-instance v6, LD0/d;

    const/4 v5, 0x4

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/a;Lv0/r;I)V
    .locals 31

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v3, p5

    const v1, -0x5969fe4b

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v3, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v3

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v2, v3

    :goto_1
    and-int/lit8 v5, v3, 0x30

    const/16 v6, 0x10

    move-object/from16 v7, p1

    if-nez v5, :cond_3

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    move v5, v6

    :goto_2
    or-int/2addr v2, v5

    :cond_3
    and-int/lit16 v5, v3, 0x180

    move-object/from16 v8, p2

    if-nez v5, :cond_5

    invoke-virtual {v0, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v2, v5

    :cond_5
    and-int/lit16 v5, v3, 0xc00

    if-nez v5, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const/16 v5, 0x800

    goto :goto_4

    :cond_6
    const/16 v5, 0x400

    :goto_4
    or-int/2addr v2, v5

    :cond_7
    and-int/lit16 v5, v2, 0x493

    const/16 v9, 0x492

    const/4 v10, 0x0

    const/4 v14, 0x1

    if-eq v5, v9, :cond_8

    move v5, v14

    goto :goto_5

    :cond_8
    move v5, v10

    :goto_5
    and-int/lit8 v9, v2, 0x1

    invoke-virtual {v0, v9, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_10

    sget-object v5, LH0/n;->a:LH0/n;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v5, v9}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v11

    const/16 v12, 0x18

    int-to-float v12, v12

    invoke-static {v12}, Le0/g;->b(F)Le0/f;

    move-result-object v12

    invoke-static {v11, v12}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v11

    sget-wide v12, LO2/a;->c:J

    sget-object v15, LO0/q;->a:LO0/L;

    invoke-static {v11, v12, v13, v15}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v11

    sget-object v12, LL2/g;->J:LL2/g;

    invoke-static {v11, v10, v12, v4, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v11

    const/16 v12, 0x14

    int-to-float v12, v12

    int-to-float v6, v6

    invoke-static {v11, v12, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v6

    sget-object v11, LY/i;->c:LY/d;

    sget-object v12, LH0/c;->U:LH0/f;

    invoke-static {v11, v12, v0, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v10

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v15, v0, Lv0/r;->S:Z

    if-eqz v15, :cond_9

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_6
    sget-object v15, Lg1/j;->f:Lg1/h;

    invoke-static {v15, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->e:Lg1/h;

    invoke-static {v10, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v14, v0, Lv0/r;->S:Z

    if-nez v14, :cond_a

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v14, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    :cond_a
    invoke-static {v11, v0, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v11

    sget-object v6, LH0/c;->S:LH0/g;

    sget-object v14, LY/i;->a:LY/b;

    const/16 v1, 0x30

    invoke-static {v14, v6, v0, v1}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v3, v0, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v11, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_c

    invoke-virtual {v0, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_7
    invoke-static {v15, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v10, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-nez v1, :cond_d

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    :cond_d
    invoke-static {v3, v0, v3, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v9, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v25, LO2/b;->f:Lr1/N;

    sget-wide v3, LO2/a;->i:J

    const/high16 v1, 0x3f800000    # 1.0f

    float-to-double v9, v1

    const-wide/16 v11, 0x0

    cmpl-double v6, v9, v11

    if-lez v6, :cond_f

    goto :goto_8

    :cond_f
    const-string v6, "invalid weight; must be greater than zero"

    invoke-static {v6}, LZ/a;->a(Ljava/lang/String;)V

    :goto_8
    new-instance v6, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v9, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v1, v9}, LO3/y3;->b(FF)F

    move-result v1

    const/4 v14, 0x1

    invoke-direct {v6, v1, v14}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    and-int/lit8 v1, v2, 0xe

    or-int/lit16 v1, v1, 0x180

    move/from16 v27, v1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move v1, v14

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v28, 0x180000

    const v29, 0xfff8

    move-object/from16 v30, v5

    move-object/from16 v5, p0

    move-wide v7, v3

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v25, LO2/b;->g:Lr1/N;

    sget-wide v7, LO2/a;->g:J

    shr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0xe

    or-int/lit16 v3, v3, 0x180

    move/from16 v27, v3

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v28, 0x180000

    const v29, 0xfffa

    move-object/from16 v5, p2

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    const/4 v3, 0x6

    int-to-float v3, v3

    move-object/from16 v4, v30

    invoke-static {v4, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v0}, LY/c;->d(LH0/q;Lv0/r;)V

    const/16 v3, 0xd

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v9

    const/16 v3, 0x13

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v18

    sget-wide v7, LO2/a;->j:J

    shr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0xd80

    move/from16 v27, v2

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v28, 0x6

    const v29, 0x1fbf2

    move-object/from16 v5, p1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_9

    :cond_10
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_9
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_11

    new-instance v8, LD0/c;

    const/4 v6, 0x3

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, LD0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_11
    return-void
.end method

.method public static final c(LV2/h0;Lv0/r;I)V
    .locals 16

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    const-string v0, "ui"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x6cc4d892

    invoke-virtual {v9, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v10, 0x6

    const/4 v1, 0x4

    const/4 v2, 0x2

    if-nez v0, :cond_1

    invoke-virtual {v9, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    or-int/2addr v0, v10

    goto :goto_1

    :cond_1
    move v0, v10

    :goto_1
    and-int/lit8 v3, v0, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v3, v2, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    move v3, v5

    :goto_2
    and-int/lit8 v6, v0, 0x1

    invoke-virtual {v9, v6, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_19

    sget-object v3, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v9, v3}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v3, v6, :cond_3

    new-instance v3, LJ2/g;

    invoke-direct {v3, v7}, LJ2/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    move-object v11, v3

    check-cast v11, LJ2/g;

    new-instance v3, Lf/a;

    const/4 v12, 0x0

    invoke-direct {v3, v12}, Lf/a;-><init>(I)V

    invoke-virtual {v9, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    and-int/lit8 v0, v0, 0xe

    if-ne v0, v1, :cond_4

    move v13, v4

    goto :goto_3

    :cond_4
    move v13, v5

    :goto_3
    or-int/2addr v12, v13

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v12, :cond_5

    if-ne v13, v6, :cond_6

    :cond_5
    new-instance v13, LL2/n;

    const/16 v12, 0x13

    invoke-direct {v13, v7, v12, v8}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v13, LK4/c;

    invoke-static {v3, v13, v9, v5}, LO3/v4;->a(Lf/a;LK4/c;Lv0/r;I)Lc/i;

    move-result-object v3

    iget-object v12, v8, LV2/h0;->i:Lv0/g0;

    invoke-virtual {v12}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    if-ne v0, v1, :cond_7

    move v13, v4

    goto :goto_4

    :cond_7
    move v13, v5

    :goto_4
    invoke-virtual {v9, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_8

    if-ne v14, v6, :cond_9

    :cond_8
    new-instance v14, LV2/V;

    const/4 v13, 0x0

    invoke-direct {v14, v8, v3, v13}, LV2/V;-><init>(LV2/h0;Lc/i;LB4/d;)V

    invoke-virtual {v9, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v14, LK4/e;

    invoke-static {v14, v12, v9}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v3, v8, LV2/h0;->h:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-nez v3, :cond_b

    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_a

    new-instance v1, LV2/Q;

    const/4 v2, 0x0

    invoke-direct {v1, v8, v10, v2}, LV2/Q;-><init>(LV2/h0;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void

    :cond_b
    if-ne v3, v4, :cond_c

    move v12, v4

    goto :goto_5

    :cond_c
    move v12, v5

    :goto_5
    invoke-virtual {v9, v3}, Lv0/r;->d(I)Z

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v3, :cond_d

    if-ne v13, v6, :cond_f

    :cond_d
    if-eqz v12, :cond_e

    iget-object v3, v8, LV2/h0;->e:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    goto :goto_6

    :cond_e
    iget-object v3, v8, LV2/h0;->f:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :goto_6
    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v13

    invoke-virtual {v9, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object v3, v13

    check-cast v3, Lv0/Y;

    if-eqz v12, :cond_10

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_7

    :cond_10
    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    const-string v14, "<this>"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "@"

    invoke-static {v13, v14}, LS4/q;->i(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_11

    invoke-virtual {v13, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v13

    const-string v14, "substring(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_11
    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "toLowerCase(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_7
    if-eqz v12, :cond_14

    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v4, v2, :cond_13

    const/16 v14, 0x1f

    if-ge v2, v14, :cond_13

    :cond_12
    move v14, v4

    goto :goto_9

    :cond_13
    move v14, v5

    goto :goto_9

    :cond_14
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-gt v2, v14, :cond_13

    const/16 v2, 0x19

    if-ge v14, v2, :cond_13

    move v2, v5

    :goto_8
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v14

    if-ge v2, v14, :cond_12

    invoke-virtual {v13, v2}, Ljava/lang/String;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v15

    if-nez v15, :cond_15

    const/16 v15, 0x5f

    if-eq v14, v15, :cond_15

    const/16 v15, 0x2e

    if-ne v14, v15, :cond_13

    :cond_15
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :goto_9
    if-ne v0, v1, :cond_16

    goto :goto_a

    :cond_16
    move v4, v5

    :goto_a
    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v4, :cond_17

    if-ne v0, v6, :cond_18

    :cond_17
    new-instance v0, LV2/S;

    const/4 v1, 0x0

    invoke-direct {v0, v8, v1}, LV2/S;-><init>(LV2/h0;I)V

    invoke-virtual {v9, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    move-object v15, v0

    check-cast v15, LK4/a;

    new-instance v6, LV2/T;

    move-object v0, v6

    move v1, v12

    move-object v2, v3

    move-object/from16 v3, p0

    move v4, v14

    move-object v5, v11

    move-object v11, v6

    move-object v6, v13

    invoke-direct/range {v0 .. v7}, LV2/T;-><init>(ZLv0/Y;LV2/h0;ZLJ2/g;Ljava/lang/String;Landroid/content/Context;)V

    const v0, -0x1e3cba09

    invoke-static {v0, v11, v9}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v2

    const/4 v5, 0x2

    const/4 v1, 0x0

    const/16 v4, 0x180

    move-object v0, v15

    move-object/from16 v3, p1

    invoke-static/range {v0 .. v5}, LO3/M;->a(LK4/a;LH1/D;LD0/g;Lv0/r;II)V

    goto :goto_b

    :cond_19
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_b
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_1a

    new-instance v1, LV2/Q;

    const/4 v2, 0x1

    invoke-direct {v1, v8, v10, v2}, LV2/Q;-><init>(LV2/h0;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_1a
    return-void
.end method

.method public static final d(ZLK4/a;Lv0/r;I)V
    .locals 33

    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    move/from16 v5, p3

    const v2, -0x3899b738

    invoke-virtual {v4, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v5, 0x6

    const-string v3, "spacing inspector"

    if-nez v2, :cond_1

    invoke-virtual {v4, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v5

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    and-int/lit8 v6, v5, 0x30

    const-string v15, "tap one element, then another: the gaps between them show in dp. also shows each element\'s size."

    const/16 v7, 0x10

    if-nez v6, :cond_3

    invoke-virtual {v4, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    or-int/2addr v2, v6

    :cond_3
    and-int/lit16 v6, v5, 0x180

    if-nez v6, :cond_5

    invoke-virtual {v4, v0}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v2, v6

    :cond_5
    and-int/lit16 v6, v5, 0xc00

    if-nez v6, :cond_7

    invoke-virtual {v4, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_4

    :cond_6
    const/16 v6, 0x400

    :goto_4
    or-int/2addr v2, v6

    :cond_7
    and-int/lit16 v6, v2, 0x493

    const/16 v8, 0x492

    const/4 v9, 0x0

    const/4 v14, 0x1

    if-eq v6, v8, :cond_8

    move v6, v14

    goto :goto_5

    :cond_8
    move v6, v9

    :goto_5
    and-int/lit8 v8, v2, 0x1

    invoke-virtual {v4, v8, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_12

    sget-object v13, LH0/n;->a:LH0/n;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v13, v6}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v8

    const/16 v10, 0x18

    int-to-float v10, v10

    invoke-static {v10}, Le0/g;->b(F)Le0/f;

    move-result-object v10

    invoke-static {v8, v10}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v8

    sget-wide v10, LO2/a;->c:J

    sget-object v12, LO0/q;->a:LO0/L;

    invoke-static {v8, v10, v11, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v8

    sget-object v10, LL2/g;->J:LL2/g;

    invoke-static {v8, v9, v10, v1, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v8

    const/16 v10, 0x14

    int-to-float v10, v10

    int-to-float v7, v7

    invoke-static {v8, v10, v7}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v7

    sget-object v8, LY/i;->c:LY/d;

    sget-object v10, LH0/c;->U:LH0/f;

    invoke-static {v8, v10, v4, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v8

    iget-wide v9, v4, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v7, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v12, v4, Lv0/r;->S:Z

    if-eqz v12, :cond_9

    invoke-virtual {v4, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v8, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v10, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    iget-boolean v14, v4, Lv0/r;->S:Z

    if-nez v14, :cond_a

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v14, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_b

    :cond_a
    invoke-static {v9, v4, v9, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v7, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v13, v7}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v9

    sget-object v7, LH0/c;->S:LH0/g;

    sget-object v14, LY/i;->a:LY/b;

    const/16 v5, 0x30

    invoke-static {v14, v7, v4, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v5

    move-object/from16 v18, v13

    iget-wide v13, v4, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v9, v4}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v14, v4, Lv0/r;->S:Z

    if-eqz v14, :cond_c

    invoke-virtual {v4, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_7
    invoke-static {v12, v5, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v8, v13, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v5, v4, Lv0/r;->S:Z

    if-nez v5, :cond_d

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v5, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    :cond_d
    invoke-static {v7, v4, v7, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v6, v9, v4}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    const/high16 v5, 0x3f800000    # 1.0f

    float-to-double v6, v5

    const-wide/16 v8, 0x0

    cmpl-double v6, v6, v8

    if-lez v6, :cond_f

    goto :goto_8

    :cond_f
    const-string v6, "invalid weight; must be greater than zero"

    invoke-static {v6}, LZ/a;->a(Ljava/lang/String;)V

    :goto_8
    new-instance v14, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v5, v6}, LO3/y3;->b(FF)F

    move-result v5

    const/4 v13, 0x1

    invoke-direct {v14, v5, v13}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    and-int/lit8 v5, v2, 0xe

    or-int/lit16 v5, v5, 0x180

    move/from16 v24, v5

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v5, 0x0

    move/from16 v16, v13

    move-object/from16 v29, v18

    move-object v13, v5

    move-object/from16 v23, v14

    move-object v14, v5

    const-wide/16 v16, 0x0

    move-object/from16 v31, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move/from16 v32, v2

    move-object v2, v3

    move-object/from16 v3, v23

    move-wide/from16 v4, v27

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    if-eqz v0, :cond_10

    const-string v2, "on"

    goto :goto_9

    :cond_10
    const-string v2, "off"

    :goto_9
    sget-object v22, LO2/b;->g:Lr1/N;

    if-eqz v0, :cond_11

    sget-wide v3, LO2/a;->g:J

    :goto_a
    move-wide v4, v3

    goto :goto_b

    :cond_11
    sget-wide v3, LO2/a;->j:J

    goto :goto_a

    :goto_b
    const/16 v21, 0x0

    const/16 v24, 0x0

    const/4 v3, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfffa

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v15, p2

    const/4 v6, 0x1

    invoke-virtual {v15, v6}, Lv0/r;->p(Z)V

    const/4 v2, 0x6

    int-to-float v2, v2

    move-object/from16 v3, v29

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    const/16 v2, 0xd

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v27

    const/16 v2, 0x13

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v29

    sget-wide v4, LO2/a;->j:J

    shr-int/lit8 v2, v32, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0xd80

    move/from16 v24, v2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/4 v3, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v25, 0x6

    const v26, 0x1fbf2

    move-object/from16 v2, v31

    move-wide/from16 v6, v27

    move-wide/from16 v15, v29

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_12
    move-object v2, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_13

    new-instance v3, LV2/i;

    move/from16 v4, p3

    invoke-direct {v3, v0, v1, v4}, LV2/i;-><init>(ZLK4/a;I)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final e(LV2/l;)I
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/l;->e:Ljava/lang/String;

    const-string v1, "kg"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget p0, p0, LV2/l;->f:I

    if-eqz v0, :cond_0

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-float p0, p0

    const v0, 0x400d1889

    mul-float/2addr p0, v0

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    :cond_0
    return p0
.end method

.method public static final f(LV2/l;)I
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LV2/l;->e:Ljava/lang/String;

    const-string v1, "kg"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget p0, p0, LV2/l;->d:I

    if-eqz v0, :cond_0

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    int-to-float p0, p0

    const v0, 0x400d1889

    mul-float/2addr p0, v0

    invoke-static {p0}, LM4/a;->f(F)I

    move-result p0

    :cond_0
    return p0
.end method

.method public static final g(LV2/l;)Ljava/lang/String;
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, LV2/l;->e:Ljava/lang/String;

    const-string v0, "kg"

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "lb"

    :cond_0
    return-object p0
.end method

.method public static h(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 8

    const-string v0, "/rest/v1/support_messages?select=*"

    const/4 v1, 0x0

    :try_start_0
    sget-object v2, LJ2/a;->a:LJ2/a;

    const-string v4, "GET"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&order=created_at.desc&limit=200"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    invoke-virtual/range {v2 .. v7}, LJ2/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lx4/f;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p1, p0, Lx4/f;->I:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    const/16 v0, 0xc8

    if-gt v0, p1, :cond_0

    const/16 v0, 0x12c

    if-ge p1, v0, :cond_0

    iget-object p0, p0, Lx4/f;->J:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, LV2/H;->j(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-object v1
.end method

.method public static final i(Landroid/content/Context;)LO0/g;
    .locals 2

    const-string v0, "context"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "avatar.jpg"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_1

    new-instance v1, LO0/g;

    invoke-direct {v1, p0}, LO0/g;-><init>(Landroid/graphics/Bitmap;)V

    :cond_1
    return-object v1
.end method

.method public static j(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 13

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v12, LV2/T0;

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v4, "getString(...)"

    invoke-static {v5, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "email"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v4, "optString(...)"

    invoke-static {v6, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "name"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v8, "message"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v9, "reply"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    const-string v9, ""

    goto :goto_1

    :cond_0
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_1
    invoke-static {v9}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const-string v10, "status"

    const-string v11, "open"

    invoke-virtual {v3, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "created_at"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v4}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v12

    invoke-direct/range {v4 .. v11}, LV2/T0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method
