.class public abstract LV2/s1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:J

.field public static final synthetic d:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xffff383cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/s1;->a:J

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/s1;->b:J

    const-wide v0, 0xffb87000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LV2/s1;->c:J

    return-void
.end method

.method public static final a(Ljava/lang/String;JJLK4/a;Lv0/r;I)V
    .locals 32

    move-object/from16 v6, p5

    move-object/from16 v14, p6

    move/from16 v11, p7

    const v0, -0x5a49a28d

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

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
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit8 v1, v11, 0x30

    move-wide/from16 v9, p1

    if-nez v1, :cond_3

    invoke-virtual {v14, v9, v10}, Lv0/r;->e(J)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0x180

    move-wide/from16 v7, p3

    if-nez v1, :cond_5

    invoke-virtual {v14, v7, v8}, Lv0/r;->e(J)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v11, 0xc00

    const/16 v13, 0x800

    if-nez v1, :cond_7

    invoke-virtual {v14, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    move v1, v13

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    move v15, v0

    and-int/lit16 v0, v15, 0x493

    const/16 v1, 0x492

    const/4 v5, 0x0

    const/4 v4, 0x1

    if-eq v0, v1, :cond_8

    move v0, v4

    goto :goto_5

    :cond_8
    move v0, v5

    :goto_5
    and-int/lit8 v1, v15, 0x1

    invoke-virtual {v14, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_f

    const/16 v0, 0xc8

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {v0, v5, v1, v2}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    shr-int/lit8 v0, v15, 0x3

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v3, v0, 0x1b0

    const-string v16, "pill"

    move-wide/from16 v0, p1

    move/from16 v17, v3

    move-object/from16 v3, v16

    move v8, v4

    move-object/from16 v4, p6

    move v7, v5

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    sget-object v1, LH0/n;->a:LH0/n;

    const/16 v2, 0x7d

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x3a

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v2, 0x1d

    int-to-float v2, v2

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LO0/u;

    iget-wide v2, v0, LO0/u;->a:J

    sget-object v0, LO0/q;->a:LO0/L;

    invoke-static {v1, v2, v3, v0}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    sget-object v1, LL2/g;->J:LL2/g;

    and-int/lit16 v2, v15, 0x1c00

    if-ne v2, v13, :cond_9

    move v5, v8

    goto :goto_6

    :cond_9
    move v5, v7

    :goto_6
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v5, :cond_a

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_b

    :cond_a
    new-instance v2, LM2/f;

    const/16 v3, 0x10

    invoke-direct {v2, v6, v3}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v2, LK4/a;

    invoke-static {v0, v7, v1, v2, v8}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    invoke-static {v1, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v2, v14, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-eqz v5, :cond_c

    invoke-virtual {v14, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_c
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_7
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v14, Lv0/r;->S:Z

    if-nez v3, :cond_d

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    :cond_d
    invoke-static {v2, v14, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v0, 0xf

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    sget-object v2, Lv1/y;->N:Lv1/y;

    new-instance v3, LC1/k;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, LC1/k;-><init>(I)V

    and-int/lit8 v4, v15, 0xe

    const v5, 0x30c00

    or-int/2addr v4, v5

    and-int/lit16 v5, v15, 0x380

    or-int v29, v4, v5

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/4 v4, 0x0

    move v5, v8

    move-object v8, v4

    const/4 v13, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v25, 0x0

    const/16 v30, 0xc00

    const v31, 0x1ddd2

    move-object/from16 v7, p0

    move-wide/from16 v9, p3

    move-wide v11, v0

    move-object v0, v14

    move-object v14, v2

    move-object/from16 v19, v3

    move-object/from16 v28, p6

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_f
    move-object v0, v14

    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_10

    new-instance v9, LV2/d1;

    move-object v0, v9

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LV2/d1;-><init>(Ljava/lang/String;JJLK4/a;I)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final b(ILH0/q;LK4/c;LK4/c;Lv0/r;)V
    .locals 21

    move/from16 v4, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v0, p4

    const v3, -0x444cfd57

    invoke-virtual {v0, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v4, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v4

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    and-int/lit8 v5, v4, 0x30

    const/16 v6, 0x20

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v6

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v3, v5

    :cond_3
    and-int/lit16 v5, v4, 0x180

    if-nez v5, :cond_5

    move-object/from16 v5, p3

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_3

    :cond_4
    const/16 v7, 0x80

    :goto_3
    or-int/2addr v3, v7

    goto :goto_4

    :cond_5
    move-object/from16 v5, p3

    :goto_4
    and-int/lit16 v7, v3, 0x93

    const/16 v9, 0x92

    if-eq v7, v9, :cond_6

    const/4 v7, 0x1

    goto :goto_5

    :cond_6
    const/4 v7, 0x0

    :goto_5
    and-int/lit8 v9, v3, 0x1

    invoke-virtual {v0, v9, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_19

    sget-object v7, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v0, v7}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v7

    move-object v12, v7

    check-cast v12, Landroid/content/Context;

    invoke-static {}, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->getLocalLifecycleOwner()Lv0/o0;

    move-result-object v7

    invoke-virtual {v0, v7}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/lifecycle/u;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v15, Lv0/n;->a:Lv0/U;

    if-ne v9, v15, :cond_7

    new-instance v9, LL/m;

    invoke-direct {v9, v12}, LL/m;-><init>(Landroid/content/Context;)V

    sget-object v11, LL/k;->J:LL/k;

    invoke-virtual {v9, v11}, LL/m;->setScaleType(LL/k;)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v9, LL/m;

    invoke-static/range {p3 .. p4}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v14

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    const/4 v13, 0x0

    if-ne v11, v15, :cond_8

    invoke-static {v13}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v11, Lv0/Y;

    invoke-virtual {v0, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual {v0, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    or-int v16, v16, v17

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v16, :cond_a

    if-ne v13, v15, :cond_9

    goto :goto_6

    :cond_9
    move-object/from16 v19, v11

    move-object v10, v15

    const/16 v20, 0x0

    goto :goto_7

    :cond_a
    :goto_6
    new-instance v13, LV/m0;

    const/16 v18, 0x1

    move-object/from16 v19, v11

    move-object v11, v13

    move-object v8, v13

    const/16 v20, 0x0

    move-object v13, v7

    move-object/from16 v16, v14

    move-object v14, v9

    move-object v10, v15

    move-object/from16 v15, v19

    move/from16 v17, v18

    invoke-direct/range {v11 .. v17}, LV/m0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v13, v8

    :goto_7
    check-cast v13, LK4/c;

    invoke-static {v7, v13, v0}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v10, :cond_b

    invoke-static/range {v20 .. v20}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v7, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_c

    const/4 v8, 0x0

    invoke-static {v8}, LR/d;->a(F)LR/c;

    move-result-object v8

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v8, LR/c;

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, LN0/b;

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v12, :cond_e

    if-ne v13, v10, :cond_d

    goto :goto_8

    :cond_d
    move-object/from16 v12, v20

    goto :goto_9

    :cond_e
    :goto_8
    new-instance v13, LV2/f1;

    move-object/from16 v12, v20

    invoke-direct {v13, v8, v7, v12}, LV2/f1;-><init>(LR/c;Lv0/Y;LB4/d;)V

    invoke-virtual {v0, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_9
    check-cast v13, LK4/e;

    invoke-static {v13, v11, v0}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    and-int/lit8 v3, v3, 0x70

    if-ne v3, v6, :cond_f

    const/4 v3, 0x1

    goto :goto_a

    :cond_f
    const/4 v3, 0x0

    :goto_a
    or-int/2addr v3, v13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_10

    if-ne v6, v10, :cond_11

    :cond_10
    new-instance v6, LI2/l;

    move-object/from16 v3, v19

    invoke-direct {v6, v9, v2, v3, v7}, LI2/l;-><init>(LL/m;LK4/c;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v6, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v11, v6}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v3

    sget-object v6, LH0/c;->I:LH0/h;

    const/4 v11, 0x0

    invoke-static {v6, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v13, v0, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v3, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v14, Lg1/k;->f:Lg1/j;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v15, v0, Lv0/r;->S:Z

    if-eqz v15, :cond_12

    invoke-virtual {v0, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_12
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_b
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v13, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v13, v0, Lv0/r;->S:Z

    if-nez v13, :cond_13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v13, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_14

    :cond_13
    invoke-static {v11, v0, v11, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_14
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v3, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_15

    if-ne v6, v10, :cond_16

    :cond_15
    new-instance v6, LE0/e;

    const/16 v3, 0xe

    invoke-direct {v6, v3, v9}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v6, LK4/c;

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    const/16 v9, 0x30

    invoke-static {v9, v3, v6, v12, v0}, Landroidx/compose/ui/viewinterop/a;->a(ILH0/q;LK4/c;LK4/c;Lv0/r;)V

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v6, :cond_17

    if-ne v9, v10, :cond_18

    :cond_17
    new-instance v9, LL2/n;

    const/16 v6, 0x16

    invoke-direct {v9, v8, v6, v7}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v9, LK4/c;

    invoke-static {v3, v9}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/4 v6, 0x0

    invoke-static {v3, v0, v6}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_19
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_1a

    new-instance v7, LD0/d;

    const/4 v8, 0x7

    move-object v0, v7

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p0

    move v5, v8

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_1a
    return-void
.end method

.method public static final c(ZZLK4/a;LH0/q;Lv0/r;I)V
    .locals 26

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v15, p5

    const v1, 0x2700072c

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    const/4 v5, 0x4

    if-nez v1, :cond_1

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    const/4 v6, 0x2

    :goto_0
    or-int/2addr v6, v15

    goto :goto_1

    :cond_1
    move/from16 v1, p0

    move v6, v15

    :goto_1
    and-int/lit8 v7, v15, 0x30

    if-nez v7, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v6, v7

    :cond_3
    and-int/lit16 v7, v15, 0x180

    if-nez v7, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_3

    :cond_4
    const/16 v7, 0x80

    :goto_3
    or-int/2addr v6, v7

    :cond_5
    and-int/lit16 v7, v15, 0xc00

    if-nez v7, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_4

    :cond_6
    const/16 v7, 0x400

    :goto_4
    or-int/2addr v6, v7

    :cond_7
    and-int/lit16 v7, v6, 0x493

    const/4 v14, 0x1

    const/16 v8, 0x492

    if-eq v7, v8, :cond_8

    move v7, v14

    goto :goto_5

    :cond_8
    const/4 v7, 0x0

    :goto_5
    and-int/2addr v6, v14

    invoke-virtual {v0, v6, v7}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_1a

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v7, v8, :cond_9

    invoke-static/range {p4 .. p4}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v7

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v7, LU4/w;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x0

    if-ne v10, v8, :cond_a

    invoke-static {v11}, LR/d;->a(F)LR/c;

    move-result-object v10

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v10, LR/c;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v8, :cond_b

    invoke-static {v11}, LR/d;->a(F)LR/c;

    move-result-object v12

    invoke-virtual {v0, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object v11, v12

    check-cast v11, LR/c;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v8, :cond_c

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v12}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v12

    invoke-virtual {v0, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    move-object/from16 v21, v12

    check-cast v21, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v8, :cond_d

    sget-object v12, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v12}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v12

    invoke-virtual {v0, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    move-object/from16 v22, v12

    check-cast v22, Lv0/Y;

    invoke-static {v3, v0}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v12

    invoke-static/range {p0 .. p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-static {v13, v0}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v13

    if-eqz v2, :cond_e

    const-string v16, "reading..."

    :goto_6
    move-object/from16 v25, v16

    goto :goto_8

    :cond_e
    invoke-interface/range {v21 .. v21}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    if-nez v16, :cond_10

    invoke-interface/range {v22 .. v22}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    if-eqz v16, :cond_f

    goto :goto_7

    :cond_f
    const-string v16, "Continue"

    goto :goto_6

    :cond_10
    :goto_7
    const-string v16, "hold to continue"

    goto :goto_6

    :goto_8
    invoke-interface/range {v21 .. v21}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    if-eqz v16, :cond_11

    const v16, 0x3f7851ec    # 0.97f

    move/from16 v14, v16

    goto :goto_9

    :cond_11
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_9
    const v9, 0x3f19999a    # 0.6f

    const/high16 v1, 0x43fa0000    # 500.0f

    const/4 v2, 0x0

    invoke-static {v9, v1, v2, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    const/16 v2, 0xc30

    const-string v5, "holdPress"

    invoke-static {v14, v1, v5, v0, v2}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    const/16 v2, 0xb7

    int-to-float v2, v2

    invoke-static {v4, v2}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v5, 0x3a

    int-to-float v5, v5

    invoke-static {v2, v5}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v5, v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_12

    if-ne v9, v8, :cond_13

    :cond_12
    new-instance v9, LL2/n;

    invoke-direct {v9, v11, v1}, LL2/n;-><init>(LR/c;Lv0/T0;)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v9, LK4/c;

    invoke-static {v2, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/16 v2, 0x1c

    int-to-float v2, v2

    invoke-static {v2}, Le0/g;->b(F)Le0/f;

    move-result-object v2

    invoke-static {v1, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    sget-wide v2, LO2/a;->g:J

    sget-object v5, LO0/q;->a:LO0/L;

    invoke-static {v1, v2, v3, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v2, Lx4/n;->a:Lx4/n;

    invoke-virtual {v0, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v3, v9

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v3, v9

    invoke-virtual {v0, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v3, v9

    invoke-virtual {v0, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v3, v9

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v3, v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v3, :cond_14

    if-ne v9, v8, :cond_15

    :cond_14
    new-instance v9, LV2/m1;

    move-object/from16 v16, v9

    move-object/from16 v17, v6

    move-object/from16 v18, v7

    move-object/from16 v19, v10

    move-object/from16 v20, v13

    move-object/from16 v23, v12

    move-object/from16 v24, v11

    invoke-direct/range {v16 .. v24}, LV2/m1;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LR/c;)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v2, v9}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    const/4 v3, 0x0

    invoke-static {v2, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-eqz v9, :cond_16

    invoke-virtual {v0, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_a

    :cond_16
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_a
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_17

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_18

    :cond_17
    invoke-static {v3, v0, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_18
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v2, LH0/n;->a:LH0/n;

    sget-object v3, LH0/c;->L:LH0/h;

    invoke-virtual {v1, v2, v3}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-virtual {v10}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    sget-wide v2, LV2/s1;->c:J

    invoke-static {v1, v2, v3, v5}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_19

    new-instance v1, LV2/n;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, LV2/n;-><init>(I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object v7, v1

    check-cast v7, LK4/c;

    sget-object v11, LV2/H;->b:LD0/g;

    const-string v9, "holdLabel"

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const v13, 0x186180

    const/16 v14, 0x2a

    move-object/from16 v5, v25

    move-object/from16 v12, p4

    const/4 v1, 0x1

    invoke-static/range {v5 .. v14}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_1a
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_b
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_1b

    new-instance v7, LV2/c1;

    move-object v0, v7

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LV2/c1;-><init>(ZZLK4/a;LH0/q;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_1b
    return-void
.end method

.method public static final d(ZLv0/r;I)V
    .locals 12

    const v0, -0x6d52dbad

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->g(Z)Z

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

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v2, v1, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    move v2, v4

    :goto_2
    and-int/2addr v0, v3

    invoke-virtual {p1, v0, v2}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_8

    if-eqz p0, :cond_3

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    const/16 v2, 0xc8

    const/4 v3, 0x0

    const/4 v5, 0x6

    invoke-static {v2, v4, v3, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/16 v3, 0xc30

    const-string v5, "sweepAlpha"

    invoke-static {v0, v2, v5, p1, v3}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    const-string v2, "sweep"

    invoke-static {v2, p1}, LR/d;->l(Ljava/lang/String;Lv0/r;)LR/I;

    move-result-object v5

    sget-object v2, LR/y;->b:LD/c;

    const/16 v3, 0x44c

    invoke-static {v3, v4, v2, v1}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    sget-object v2, LR/T;->I:LR/T;

    invoke-static {v1, v2}, LR/d;->k(LR/D0;LR/T;)LR/E;

    move-result-object v8

    const/high16 v7, 0x3f800000    # 1.0f

    const-string v9, "sweepT"

    const/4 v6, 0x0

    const/16 v11, 0x71b8

    move-object v10, p1

    invoke-static/range {v5 .. v11}, LR/d;->e(LR/I;FFLR/E;Ljava/lang/String;Lv0/r;I)LR/F;

    move-result-object v1

    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {p1, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-nez v3, :cond_4

    if-ne v5, v6, :cond_5

    :cond_4
    new-instance v5, LM2/M;

    const/4 v3, 0x5

    invoke-direct {v5, v0, v3}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {p1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v5, LK4/c;

    invoke-static {v2, v5}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual {p1, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_6

    if-ne v3, v6, :cond_7

    :cond_6
    new-instance v3, LV2/V0;

    const/4 v2, 0x1

    invoke-direct {v3, v1, v2}, LV2/V0;-><init>(LR/F;I)V

    invoke-virtual {p1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v3, LK4/c;

    invoke-static {v0, v3}, Landroidx/compose/ui/draw/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-static {v0, p1, v4}, LY/l;->a(LH0/q;Lv0/r;I)V

    goto :goto_4

    :cond_8
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_9

    new-instance v0, LV2/a1;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p0}, LV2/a1;-><init>(IIZ)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_9
    return-void
.end method

.method public static final e(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZLv0/r;II)V
    .locals 46

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move/from16 v6, p5

    move-object/from16 v0, p10

    move/from16 v5, p11

    const/16 v2, 0xc00

    const/16 v4, 0x100

    const/16 v32, 0x30

    const/4 v15, 0x1

    const/4 v14, 0x0

    const v7, 0x66e8b180

    invoke-virtual {v0, v7}, Lv0/r;->b0(I)Lv0/r;

    const/4 v13, 0x6

    and-int/lit8 v7, v5, 0x6

    if-nez v7, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x4

    goto :goto_0

    :cond_0
    const/4 v7, 0x2

    :goto_0
    or-int/2addr v7, v5

    goto :goto_1

    :cond_1
    move v7, v5

    :goto_1
    and-int/lit8 v8, v5, 0x30

    move-object/from16 v11, p1

    if-nez v8, :cond_3

    invoke-virtual {v0, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/16 v8, 0x20

    goto :goto_2

    :cond_2
    const/16 v8, 0x10

    :goto_2
    or-int/2addr v7, v8

    :cond_3
    and-int/lit16 v8, v5, 0x180

    if-nez v8, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    move v8, v4

    goto :goto_3

    :cond_4
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v7, v8

    :cond_5
    and-int/lit16 v8, v5, 0xc00

    move-object/from16 v10, p3

    if-nez v8, :cond_7

    invoke-virtual {v0, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_4

    :cond_6
    const/16 v8, 0x400

    :goto_4
    or-int/2addr v7, v8

    :cond_7
    and-int/lit16 v8, v5, 0x6000

    move-object/from16 v9, p4

    if-nez v8, :cond_9

    invoke-virtual {v0, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    const/16 v8, 0x4000

    goto :goto_5

    :cond_8
    const/16 v8, 0x2000

    :goto_5
    or-int/2addr v7, v8

    :cond_9
    const/high16 v8, 0x30000

    and-int/2addr v8, v5

    if-nez v8, :cond_b

    invoke-virtual {v0, v6}, Lv0/r;->g(Z)Z

    move-result v8

    if-eqz v8, :cond_a

    const/high16 v8, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v8, 0x10000

    :goto_6
    or-int/2addr v7, v8

    :cond_b
    const/high16 v8, 0x180000

    and-int/2addr v8, v5

    if-nez v8, :cond_d

    move-object/from16 v8, p6

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_c

    const/high16 v16, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v16, 0x80000

    :goto_7
    or-int v7, v7, v16

    goto :goto_8

    :cond_d
    move-object/from16 v8, p6

    :goto_8
    const/high16 v16, 0xc00000

    and-int v16, v5, v16

    move-object/from16 v13, p7

    if-nez v16, :cond_f

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_e

    const/high16 v17, 0x800000

    goto :goto_9

    :cond_e
    const/high16 v17, 0x400000

    :goto_9
    or-int v7, v7, v17

    :cond_f
    move/from16 v13, p12

    and-int/2addr v4, v13

    const/high16 v17, 0x6000000

    if-eqz v4, :cond_10

    or-int v7, v7, v17

    move-object/from16 v2, p8

    goto :goto_b

    :cond_10
    and-int v17, v5, v17

    move-object/from16 v2, p8

    if-nez v17, :cond_12

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_11

    const/high16 v18, 0x4000000

    goto :goto_a

    :cond_11
    const/high16 v18, 0x2000000

    :goto_a
    or-int v7, v7, v18

    :cond_12
    :goto_b
    const/high16 v18, 0x30000000

    or-int v33, v7, v18

    const v7, 0x12492493

    and-int v7, v33, v7

    const v12, 0x12492492

    if-eq v7, v12, :cond_13

    move v7, v15

    goto :goto_c

    :cond_13
    move v7, v14

    :goto_c
    and-int/lit8 v12, v33, 0x1

    invoke-virtual {v0, v12, v7}, Lv0/r;->R(IZ)Z

    move-result v7

    if-eqz v7, :cond_23

    if-eqz v4, :cond_14

    const/4 v2, 0x0

    :cond_14
    if-eqz v3, :cond_15

    invoke-virtual/range {p2 .. p2}, Ljava/lang/Float;->floatValue()F

    move-result v4

    goto :goto_d

    :cond_15
    const/4 v4, 0x0

    :goto_d
    sget-object v7, LR/y;->a:LR/u;

    const/16 v12, 0x2bc

    const/4 v15, 0x2

    invoke-static {v12, v14, v7, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v12

    const-string v14, "readValue"

    const/16 v15, 0xc00

    invoke-static {v4, v12, v14, v0, v15}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v4

    const-string v12, "breathe"

    invoke-static {v12, v0}, LR/d;->l(Ljava/lang/String;Lv0/r;)LR/I;

    move-result-object v12

    const/16 v14, 0x384

    const/4 v5, 0x0

    const/4 v15, 0x2

    invoke-static {v14, v5, v7, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v7

    sget-object v5, LR/T;->J:LR/T;

    invoke-static {v7, v5}, LR/d;->k(LR/D0;LR/T;)LR/E;

    move-result-object v5

    const/high16 v14, 0x3f800000    # 1.0f

    const-string v17, "breatheAlpha"

    const/high16 v20, 0x3f800000    # 1.0f

    const/16 v21, 0x7038

    move-object v7, v12

    move v8, v14

    move/from16 v9, v20

    move-object v10, v5

    move-object/from16 v11, v17

    move v5, v15

    move-object/from16 v12, p10

    const/4 v15, 0x6

    move/from16 v13, v21

    invoke-static/range {v7 .. v13}, LR/d;->e(LR/I;FFLR/E;Ljava/lang/String;Lv0/r;I)LR/F;

    move-result-object v7

    sget-object v9, LH0/n;->a:LH0/n;

    sget-object v8, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v10, LH0/c;->I:LH0/h;

    const/4 v11, 0x0

    invoke-static {v10, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v10

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p10 .. p10}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v8, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->d0()V

    iget-boolean v13, v0, Lv0/r;->S:Z

    if-eqz v13, :cond_16

    invoke-virtual {v0, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_e

    :cond_16
    invoke-virtual/range {p10 .. p10}, Lv0/r;->n0()V

    :goto_e
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->e:Lg1/h;

    invoke-static {v10, v12, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v15, v0, Lv0/r;->S:Z

    if-nez v15, :cond_17

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v15, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_18

    :cond_17
    invoke-static {v11, v0, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_18
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v27, LO2/b;->f:Lr1/N;

    sget-wide v34, LO2/a;->i:J

    const/16 v8, 0x14

    int-to-float v15, v8

    const/16 v8, 0x17e

    int-to-float v8, v8

    new-instance v11, LD1/f;

    invoke-direct {v11, v8}, LD1/f;-><init>(F)V

    invoke-interface {v1, v11}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LD1/f;

    iget v8, v8, LD1/f;->I:F

    invoke-static {v9, v15, v8}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    move-object/from16 p9, v9

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v11, :cond_1a

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v9, v11, :cond_19

    goto :goto_f

    :cond_19
    const/4 v11, 0x0

    goto :goto_10

    :cond_1a
    :goto_f
    new-instance v9, LV2/V0;

    const/4 v11, 0x0

    invoke-direct {v9, v7, v11}, LV2/V0;-><init>(LR/F;I)V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_10
    check-cast v9, LK4/c;

    invoke-static {v8, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v8

    shr-int/lit8 v7, v33, 0x3

    and-int/lit8 v7, v7, 0xe

    or-int/lit16 v7, v7, 0x180

    move/from16 v29, v7

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v17, 0x0

    move v7, v11

    move-object v9, v12

    move-wide/from16 v11, v17

    const/16 v17, 0x0

    move-object/from16 v36, v13

    move-object/from16 v13, v17

    move-object v7, v14

    move-object/from16 v14, v17

    move/from16 v37, v15

    move-object/from16 v15, v17

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/high16 v30, 0x180000

    const v31, 0xfff8

    move-object/from16 v38, v7

    move-object/from16 v7, p1

    move-object/from16 v39, p9

    move-object/from16 v41, v9

    move-object/from16 v40, v10

    move-wide/from16 v9, v34

    move-object/from16 v28, p10

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const v14, 0x7f754c5c

    if-eqz v3, :cond_1b

    const v7, -0x7f4017b5

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const/high16 v8, 0x42c80000    # 100.0f

    mul-float/2addr v4, v8

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v8

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const/4 v9, 0x1

    invoke-static {v4, v9}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    const-string v8, "%.2f"

    invoke-static {v7, v8, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-array v7, v9, [C

    const/4 v10, 0x0

    aput-char v32, v7, v10

    invoke-static {v4, v7}, LS4/j;->z(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v4

    new-array v7, v9, [C

    const/16 v8, 0x2e

    aput-char v8, v7, v10

    invoke-static {v4, v7}, LS4/j;->z(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v7

    sget-object v15, LO2/b;->b:Lr1/N;

    const/16 v4, 0x16

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v18

    const/16 v27, 0x0

    const/16 v28, 0x0

    const-wide/16 v16, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const v29, 0xfffffd

    invoke-static/range {v15 .. v29}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v27

    sget-object v4, Lv1/y;->O:Lv1/y;

    const/16 v8, 0x1a8

    int-to-float v8, v8

    new-instance v11, LD1/f;

    invoke-direct {v11, v8}, LD1/f;-><init>(F)V

    invoke-interface {v1, v11}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LD1/f;

    iget v8, v8, LD1/f;->I:F

    move/from16 v13, v37

    move-object/from16 v15, v39

    invoke-static {v15, v13, v8}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    const/16 v26, 0x0

    const v29, 0x30180

    const-wide/16 v11, 0x0

    const/16 v16, 0x0

    move/from16 v42, v13

    move-object/from16 v13, v16

    move-object/from16 v43, v15

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v30, 0x0

    const v31, 0xffd8

    move-wide/from16 v9, v34

    move-object v14, v4

    move-object/from16 v28, p10

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    const v7, 0x7f754c5c

    goto :goto_11

    :cond_1b
    move v7, v14

    move/from16 v42, v37

    move-object/from16 v43, v39

    const/4 v4, 0x0

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    :goto_11
    if-eqz v2, :cond_1d

    const v7, -0x7f38d548

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    const/16 v7, 0xb

    invoke-static {v7}, LO3/D;->b(I)J

    move-result-wide v11

    sget-wide v9, LO2/a;->j:J

    if-eqz v3, :cond_1c

    const/16 v7, 0x1c8

    :goto_12
    int-to-float v7, v7

    goto :goto_13

    :cond_1c
    const/16 v7, 0x1a0

    goto :goto_12

    :goto_13
    new-instance v8, LD1/f;

    invoke-direct {v8, v7}, LD1/f;-><init>(F)V

    invoke-interface {v1, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LD1/f;

    iget v7, v7, LD1/f;->I:F

    move/from16 v14, v42

    move-object/from16 v15, v43

    invoke-static {v15, v14, v7}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v20

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v21, 0x0

    const/16 v25, 0xb

    move/from16 v23, v14

    invoke-static/range {v20 .. v25}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v8

    shr-int/lit8 v7, v33, 0x18

    and-int/lit8 v7, v7, 0xe

    or-int/lit16 v7, v7, 0xd80

    move/from16 v29, v7

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/4 v13, 0x0

    const/4 v7, 0x0

    move/from16 v44, v14

    move-object v14, v7

    move-object/from16 v45, v15

    move-object v15, v7

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v30, 0x0

    const v31, 0x1fff0

    move-object v7, v2

    move-object/from16 v28, p10

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    :goto_14
    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_1d
    move/from16 v44, v42

    move-object/from16 v45, v43

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    goto :goto_14

    :goto_15
    const/16 v7, 0x1dd

    int-to-float v7, v7

    new-instance v8, LD1/f;

    invoke-direct {v8, v7}, LD1/f;-><init>(F)V

    invoke-interface {v1, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LD1/f;

    iget v7, v7, LD1/f;->I:F

    move/from16 v9, v44

    move-object/from16 v8, v45

    invoke-static {v8, v9, v7}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v7

    const/4 v8, 0x2

    int-to-float v8, v8

    invoke-static {v8}, LY/i;->g(F)LY/g;

    move-result-object v8

    sget-object v9, LH0/c;->R:LH0/g;

    const/4 v10, 0x6

    invoke-static {v8, v9, v0, v10}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v8

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p10 .. p10}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v7, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual/range {p10 .. p10}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_1e

    move-object/from16 v11, v38

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    :goto_16
    move-object/from16 v11, v36

    goto :goto_17

    :cond_1e
    invoke-virtual/range {p10 .. p10}, Lv0/r;->n0()V

    goto :goto_16

    :goto_17
    invoke-static {v11, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v8, v40

    invoke-static {v8, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_1f

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_20

    :cond_1f
    move-object/from16 v8, v41

    invoke-static {v9, v0, v9, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_20
    invoke-static {v5, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v5, 0x189b850a

    invoke-virtual {v0, v5}, Lv0/r;->Z(I)V

    sget-wide v8, LO2/a;->g:J

    sget-wide v15, LO0/u;->b:J

    shr-int/lit8 v5, v33, 0x9

    and-int/lit8 v7, v5, 0xe

    or-int/lit16 v7, v7, 0x1b0

    and-int/lit16 v5, v5, 0x1c00

    or-int v14, v7, v5

    move-object/from16 v7, p3

    move-wide v10, v15

    move-object/from16 v12, p6

    move-object/from16 v13, p10

    invoke-static/range {v7 .. v14}, LV2/s1;->a(Ljava/lang/String;JJLK4/a;Lv0/r;I)V

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    if-eqz v6, :cond_21

    sget-wide v7, LV2/s1;->a:J

    :goto_18
    move-wide v8, v7

    goto :goto_19

    :cond_21
    sget-wide v7, LV2/s1;->b:J

    goto :goto_18

    :goto_19
    if-eqz v6, :cond_22

    move-wide v10, v15

    goto :goto_1a

    :cond_22
    sget-wide v10, LO0/u;->c:J

    :goto_1a
    shr-int/lit8 v5, v33, 0xc

    and-int/lit16 v14, v5, 0x1c0e

    move-object/from16 v7, p4

    move-object/from16 v12, p7

    move-object/from16 v13, p10

    invoke-static/range {v7 .. v14}, LV2/s1;->a(Ljava/lang/String;JJLK4/a;Lv0/r;I)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    move-object v9, v2

    move v10, v4

    goto :goto_1b

    :cond_23
    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move/from16 v10, p9

    move-object v9, v2

    :goto_1b
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_24

    new-instance v14, LV2/Y0;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, LV2/Y0;-><init>(LK4/c;Ljava/lang/String;Ljava/lang/Float;Ljava/lang/String;Ljava/lang/String;ZLK4/a;LK4/a;Ljava/lang/String;ZII)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_24
    return-void
.end method

.method public static final f(LK4/c;LK4/a;LK4/a;Lv0/r;I)V
    .locals 29

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    move/from16 v11, p4

    const-string v0, "onSaved"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onManual"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onClose"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x12a5c60d

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v12, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v11

    goto :goto_1

    :cond_1
    move v0, v11

    :goto_1
    and-int/lit8 v1, v11, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v11, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    const/16 v3, 0x92

    const/4 v4, 0x1

    if-eq v1, v3, :cond_6

    move v1, v4

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/2addr v0, v4

    invoke-virtual {v12, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_1d

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v12, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v0, v1, :cond_7

    invoke-static/range {p3 .. p3}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v5, v0

    check-cast v5, LU4/w;

    invoke-static/range {p3 .. p3}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_8

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0}, LR/d;->a(F)LR/c;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    move-object v9, v0

    check-cast v9, LR/c;

    sget-object v0, Lx4/n;->a:Lx4/n;

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    const/4 v4, 0x0

    if-nez v7, :cond_9

    if-ne v8, v1, :cond_a

    :cond_9
    new-instance v8, LV2/n1;

    invoke-direct {v8, v9, v4}, LV2/n1;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v12, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v8, LK4/e;

    invoke-static {v8, v0, v12}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_c

    const-string v7, "android.permission.CAMERA"

    invoke-static {v3, v7}, LO3/O2;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    if-nez v7, :cond_b

    const/16 v16, 0x1

    goto :goto_5

    :cond_b
    const/16 v16, 0x0

    :goto_5
    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v7, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_d

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v8

    invoke-virtual {v12, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v8, Lv0/Y;

    new-instance v10, Lf/a;

    const/4 v2, 0x2

    invoke-direct {v10, v2}, Lf/a;-><init>(I)V

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_e

    new-instance v2, LV2/B0;

    const/4 v4, 0x1

    invoke-direct {v2, v7, v8, v4}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v2, LK4/c;

    const/16 v4, 0x30

    invoke-static {v10, v2, v12, v4}, LO3/v4;->a(Lf/a;LK4/c;Lv0/r;I)Lc/i;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_f

    if-ne v4, v1, :cond_10

    :cond_f
    new-instance v4, LV2/o1;

    const/4 v2, 0x0

    invoke-direct {v4, v10, v7, v2}, LV2/o1;-><init>(Lc/i;Lv0/Y;LB4/d;)V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v4, LK4/e;

    invoke-static {v4, v0, v12}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v2, LV2/P;->I:LV2/P;

    if-ne v0, v1, :cond_11

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    move-object/from16 v19, v0

    check-cast v19, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_12

    const/4 v4, 0x0

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_6

    :cond_12
    const/4 v4, 0x0

    :goto_6
    move-object/from16 v20, v0

    check-cast v20, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_13

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    move-object/from16 v21, v0

    check-cast v21, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_14

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v22, v0

    check-cast v22, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_15

    const-string v0, "could not read the scale"

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v23, v0

    check-cast v23, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_16

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    move-object/from16 v24, v10

    int-to-long v10, v4

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v13, v0

    const/16 v0, 0x20

    shl-long/2addr v10, v0

    const-wide v25, 0xffffffffL

    and-long v13, v13, v25

    or-long/2addr v10, v13

    new-instance v0, LN0/b;

    invoke-direct {v0, v10, v11}, LN0/b;-><init>(J)V

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_7

    :cond_16
    move-object/from16 v24, v10

    :goto_7
    move-object v10, v0

    check-cast v10, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_17

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    move-object v11, v0

    check-cast v11, Lv0/Y;

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_18

    const v0, 0x3f59999a    # 0.85f

    goto :goto_8

    :cond_18
    const/4 v0, 0x0

    :goto_8
    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_19

    const/16 v4, 0x28

    goto :goto_9

    :cond_19
    const/16 v4, 0x104

    :goto_9
    const/4 v13, 0x6

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static {v4, v14, v15, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    const/16 v13, 0xc00

    const-string v15, "shutter"

    invoke-static {v0, v4, v15, v12, v13}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v13

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v7}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-interface/range {v19 .. v19}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LV2/P;

    if-ne v0, v2, :cond_1a

    sget-object v0, LV2/P;->M:LV2/P;

    :goto_a
    move-object v2, v0

    goto :goto_b

    :cond_1a
    invoke-interface/range {v19 .. v19}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LV2/P;

    goto :goto_a

    :goto_b
    sget-object v0, LH0/n;->a:LH0/n;

    sget-wide v14, LO0/u;->b:J

    sget-object v4, LO0/q;->a:LO0/L;

    invoke-static {v0, v14, v15, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v4, :cond_1b

    if-ne v8, v1, :cond_1c

    :cond_1b
    new-instance v8, LL2/s;

    const/16 v1, 0xa

    invoke-direct {v8, v9, v1}, LL2/s;-><init>(LR/c;I)V

    invoke-virtual {v12, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    check-cast v8, LK4/c;

    invoke-static {v0, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v15

    new-instance v14, LV2/e1;

    move-object v0, v14

    move-object v1, v2

    move-object v2, v5

    const/16 v8, 0x30

    move-object v4, v6

    move-object v5, v7

    move-object v6, v10

    move-object/from16 v7, v20

    move v10, v8

    move-object v8, v13

    move-object/from16 v17, v9

    move-object/from16 v9, v19

    move-object/from16 v18, v24

    const/4 v13, 0x0

    move-object/from16 v10, v22

    move-object/from16 v12, v21

    move-object/from16 v13, v23

    move-object/from16 v27, v14

    move-object/from16 v14, p0

    move-object/from16 v28, v15

    move-object/from16 v15, v17

    move-object/from16 v16, p2

    move-object/from16 v17, v18

    move-object/from16 v18, p1

    invoke-direct/range {v0 .. v18}, LV2/e1;-><init>(LV2/P;LU4/w;Landroid/content/Context;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/T0;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LK4/c;LR/c;LK4/a;Lc/i;LK4/a;)V

    const v0, 0x12ada2e1

    move-object/from16 v1, p3

    move-object/from16 v2, v27

    invoke-static {v0, v2, v1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    move-object/from16 v4, v28

    const/4 v2, 0x0

    const/16 v3, 0x30

    invoke-static {v4, v0, v1, v3, v2}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_c

    :cond_1d
    move-object v1, v12

    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_1e

    new-instance v7, LD0/d;

    const/16 v5, 0x8

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_1e
    return-void
.end method
