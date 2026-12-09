.class public abstract LW2/s;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:Le0/c;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff141416L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LW2/s;->a:J

    const/16 v0, 0x8

    int-to-float v0, v0

    new-instance v1, Le0/d;

    invoke-direct {v1, v0}, Le0/d;-><init>(F)V

    new-instance v0, Le0/c;

    invoke-direct {v0, v1, v1, v1, v1}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    sput-object v0, LW2/s;->b:Le0/c;

    return-void
.end method

.method public static final a(LW2/c;LH0/q;Lv0/r;I)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    move/from16 v9, p3

    const/16 v2, 0x30

    const v3, 0x9ac625f    # 4.15E-33f

    invoke-virtual {v10, v3}, Lv0/r;->b0(I)Lv0/r;

    const/4 v3, 0x6

    and-int/lit8 v4, v9, 0x6

    if-nez v4, :cond_1

    invoke-virtual {v10, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v9

    goto :goto_1

    :cond_1
    move v4, v9

    :goto_1
    and-int/lit8 v5, v9, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v10, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit8 v5, v4, 0x13

    const/16 v6, 0x12

    const/4 v7, 0x1

    if-eq v5, v6, :cond_4

    move v5, v7

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    and-int/2addr v4, v7

    invoke-virtual {v10, v4, v5}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_c

    int-to-float v12, v3

    new-instance v3, Le0/d;

    invoke-direct {v3, v12}, Le0/d;-><init>(F)V

    new-instance v4, Le0/c;

    invoke-direct {v4, v3, v3, v3, v3}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    sget-wide v5, LW2/s;->a:J

    invoke-static {v1, v5, v6, v4}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v3

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    double-to-float v4, v4

    iget-boolean v5, v0, LW2/c;->e:Z

    if-eqz v5, :cond_5

    const-wide v13, 0xff3a3a3cL

    invoke-static {v13, v14}, LO0/q;->d(J)J

    move-result-wide v13

    goto :goto_4

    :cond_5
    sget-wide v13, LO2/a;->g:J

    :goto_4
    new-instance v6, Le0/d;

    invoke-direct {v6, v12}, Le0/d;-><init>(F)V

    new-instance v8, Le0/c;

    invoke-direct {v8, v6, v6, v6, v6}, Le0/a;-><init>(Le0/b;Le0/b;Le0/b;Le0/b;)V

    invoke-static {v3, v4, v13, v14, v8}, LO3/H3;->a(LH0/q;FJLO0/P;)LH0/q;

    move-result-object v3

    const/4 v4, 0x3

    int-to-float v4, v4

    invoke-static {v3, v12, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->S:LH0/g;

    sget-object v6, LY/i;->a:LY/b;

    invoke-static {v6, v4, v10, v2}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v4

    iget-wide v13, v10, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v13, v10, Lv0/r;->S:Z

    if-eqz v13, :cond_6

    invoke-virtual {v10, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v4, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->e:Lg1/h;

    invoke-static {v4, v8, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v10, Lv0/r;->S:Z

    if-nez v8, :cond_7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v8, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    :cond_7
    invoke-static {v6, v10, v6, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v3, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v5, :cond_9

    sget-object v3, LW2/e;->J:LW2/e;

    goto :goto_6

    :cond_9
    sget-object v3, LW2/e;->I:LW2/e;

    :goto_6
    const/16 v4, 0x16

    int-to-float v4, v4

    const/4 v6, 0x0

    invoke-static {v3, v4, v6, v10, v2}, LW2/l;->a(LW2/e;FLH0/q;Lv0/r;I)V

    if-eqz v5, :cond_a

    const-string v2, "beaten"

    goto :goto_7

    :cond_a
    sget-object v2, LJ2/e;->a:LJ2/e;

    iget v2, v0, LW2/c;->c:F

    invoke-static {v2}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "beat "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00d7 "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, LW2/c;->d:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_7
    sget-object v23, Lv1/n;->K:Lv1/A;

    sget-object v27, Lv1/y;->O:Lv1/y;

    const/16 v3, 0xb

    invoke-static {v3}, LO3/D;->b(I)J

    move-result-wide v28

    if-eqz v5, :cond_b

    sget-wide v3, LO2/a;->j:J

    :goto_8
    move-wide v4, v3

    goto :goto_9

    :cond_b
    sget-wide v3, LO2/a;->g:J

    goto :goto_8

    :goto_9
    sget-object v11, LH0/n;->a:LH0/n;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v13, 0x0

    const/16 v16, 0xe

    invoke-static/range {v11 .. v16}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/16 v22, 0x0

    const v24, 0x30c30

    const/4 v8, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const v26, 0x1ff90

    move-wide/from16 v6, v28

    move-object/from16 v9, v27

    move-object/from16 v10, v23

    move-object/from16 v23, p2

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v2, p2

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lv0/r;->p(Z)V

    goto :goto_a

    :cond_c
    move-object v2, v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_d

    new-instance v3, LD0/e;

    const/16 v4, 0x8

    move/from16 v5, p3

    invoke-direct {v3, v0, v1, v5, v4}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final b(LW2/d;Ljava/lang/String;IZLH0/q;Lv0/r;I)V
    .locals 29

    move-object/from16 v14, p0

    move-object/from16 v15, p1

    move/from16 v13, p2

    move-object/from16 v12, p5

    move/from16 v11, p6

    const-string v0, "controller"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x78067d6a

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    invoke-virtual {v12, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    invoke-virtual {v12, v13}, Lv0/r;->d(I)Z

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

    move/from16 v9, p3

    if-nez v1, :cond_7

    invoke-virtual {v12, v9}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v11, 0x6000

    move-object/from16 v8, p4

    if-nez v1, :cond_9

    invoke-virtual {v12, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x4000

    goto :goto_5

    :cond_8
    const/16 v1, 0x2000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    move v7, v0

    and-int/lit16 v0, v7, 0x2493

    const/16 v3, 0x2492

    const/4 v6, 0x0

    if-eq v0, v3, :cond_a

    const/4 v0, 0x1

    goto :goto_6

    :cond_a
    move v0, v6

    :goto_6
    and-int/lit8 v3, v7, 0x1

    invoke-virtual {v12, v3, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v0, v5, :cond_b

    invoke-static/range {p5 .. p5}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    move-object v4, v0

    check-cast v4, LU4/w;

    invoke-static/range {p5 .. p5}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v3

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_c

    sget-object v0, LW2/f;->O:LW2/f;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v0, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_d

    new-instance v1, Lv0/d0;

    invoke-direct {v1, v6}, Lv0/d0;-><init>(I)V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v1, Lv0/d0;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    const/4 v2, 0x0

    if-ne v10, v5, :cond_e

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v10, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_f

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v6, Lv0/Y;

    move-object/from16 v20, v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_10

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v21, v0

    check-cast v21, Lv0/Y;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_11

    new-instance v0, Lv0/d0;

    move-object/from16 v22, v6

    const/4 v6, 0x0

    invoke-direct {v0, v6}, Lv0/d0;-><init>(I)V

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_7

    :cond_11
    move-object/from16 v22, v6

    const/4 v6, 0x0

    :goto_7
    move-object/from16 v19, v0

    check-cast v19, Lv0/d0;

    invoke-static {v15, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v5, :cond_12

    new-instance v2, Lv0/d0;

    invoke-direct {v2, v13}, Lv0/d0;-><init>(I)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v2, Lv0/d0;

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    and-int/lit16 v6, v7, 0x380

    move-object/from16 v25, v1

    const/16 v1, 0x100

    if-ne v6, v1, :cond_13

    const/4 v1, 0x1

    goto :goto_8

    :cond_13
    const/4 v1, 0x0

    :goto_8
    invoke-virtual {v12, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v1, v6

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v1, v6

    invoke-virtual {v12, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v1, v6

    invoke-virtual {v12, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    or-int/2addr v1, v6

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v1, :cond_15

    if-ne v6, v5, :cond_14

    goto :goto_9

    :cond_14
    move-object/from16 v18, v0

    move-object/from16 v23, v3

    move-object/from16 v26, v4

    move-object/from16 v27, v5

    move/from16 v24, v7

    move-object/from16 v17, v10

    move-object v15, v12

    move-object v14, v13

    goto :goto_a

    :cond_15
    :goto_9
    new-instance v6, LW2/n;

    const/16 v16, 0x0

    move-object/from16 v18, v0

    move-object/from16 v1, v20

    move-object v0, v6

    move/from16 v1, p2

    move-object/from16 v23, v3

    move-object v3, v4

    move-object/from16 v26, v4

    move-object/from16 v4, v21

    move-object/from16 v27, v5

    move-object/from16 v5, p0

    move-object/from16 v28, v6

    move-object/from16 v6, v23

    move/from16 v24, v7

    move-object/from16 v7, v22

    move-object v8, v10

    move-object/from16 v9, v18

    move-object/from16 v17, v10

    move-object/from16 v10, v19

    move-object/from16 v11, v20

    move-object v15, v12

    move-object/from16 v12, v25

    move-object v14, v13

    move-object/from16 v13, v16

    invoke-direct/range {v0 .. v13}, LW2/n;-><init>(ILv0/d0;LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    move-object/from16 v0, v28

    invoke-virtual {v15, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v6, v0

    :goto_a
    check-cast v6, LK4/e;

    invoke-static {v6, v14, v15}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lx4/n;->a:Lx4/n;

    move-object/from16 v1, v26

    invoke-virtual {v15, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v13, p0

    invoke-virtual {v15, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    move-object/from16 v7, v18

    invoke-virtual {v15, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    move-object/from16 v4, v23

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v14, v27

    if-nez v0, :cond_16

    if-ne v2, v14, :cond_17

    :cond_16
    new-instance v11, LW2/o;

    const/16 v16, 0x0

    move-object v0, v11

    move-object/from16 v2, v21

    move-object/from16 v3, p0

    move-object/from16 v5, v22

    move-object/from16 v6, v17

    move-object/from16 v8, v19

    move-object/from16 v9, v20

    move-object/from16 v10, v25

    move-object v13, v11

    move-object/from16 v11, v16

    invoke-direct/range {v0 .. v11}, LW2/o;-><init>(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    invoke-virtual {v15, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v13

    :cond_17
    check-cast v2, LK4/e;

    invoke-static {v2, v12, v15}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v22 .. v22}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v14, :cond_18

    new-instance v1, LW2/p;

    move-object/from16 v2, v20

    move-object/from16 v6, v22

    move-object/from16 v3, v25

    const/4 v4, 0x0

    invoke-direct {v1, v6, v2, v3, v4}, LW2/p;-><init>(Lv0/Y;Lv0/Y;Lv0/d0;LB4/d;)V

    invoke-virtual {v15, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_b

    :cond_18
    move-object/from16 v2, v20

    move-object/from16 v3, v25

    const/4 v4, 0x0

    :goto_b
    check-cast v1, LK4/e;

    invoke-static {v1, v0, v15}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v0, 0xc8

    const/4 v1, 0x6

    const/4 v5, 0x0

    invoke-static {v0, v5, v4, v1}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    const/4 v6, 0x2

    invoke-static {v0, v6}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v7

    const/16 v0, 0x78

    invoke-static {v0, v5, v4, v1}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v0

    invoke-static {v0, v6}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    new-instance v0, LP2/j;

    const/4 v1, 0x2

    move-object/from16 v10, v17

    invoke-direct {v0, v2, v3, v10, v1}, LP2/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v1, 0xeef4392

    invoke-static {v1, v0, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v5

    shr-int/lit8 v0, v24, 0x9

    and-int/lit8 v1, v0, 0xe

    const v2, 0x30d80

    or-int/2addr v1, v2

    and-int/lit8 v0, v0, 0x70

    or-int v8, v1, v0

    const/16 v9, 0x10

    const/4 v6, 0x0

    move/from16 v0, p3

    move-object/from16 v1, p4

    move-object v2, v7

    move-object v3, v4

    move-object v4, v6

    move-object/from16 v6, p5

    move v7, v8

    move v8, v9

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    goto :goto_c

    :cond_19
    move-object v15, v12

    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_1a

    new-instance v8, LP2/d;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/d;-><init>(LW2/d;Ljava/lang/String;IZLH0/q;I)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_1a
    return-void
.end method

.method public static final c(LW2/d;Lv0/r;I)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move/from16 v11, p2

    const-string v1, "controller"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, 0x51c0a0e7

    invoke-virtual {v10, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v11, 0x6

    const/4 v3, 0x2

    if-nez v1, :cond_1

    invoke-virtual {v10, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    or-int/2addr v1, v11

    goto :goto_1

    :cond_1
    move v1, v11

    :goto_1
    and-int/lit8 v4, v1, 0x3

    const/4 v12, 0x1

    const/4 v5, 0x0

    if-eq v4, v3, :cond_2

    move v4, v12

    goto :goto_2

    :cond_2
    move v4, v5

    :goto_2
    and-int/2addr v1, v12

    invoke-virtual {v10, v1, v4}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-static/range {p1 .. p1}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v1

    iget-object v4, v0, LW2/d;->c:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LW2/b;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v6, v7, :cond_3

    invoke-static {v4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v6, Lv0/Y;

    if-eqz v4, :cond_4

    invoke-interface {v6, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_4
    const/4 v8, 0x0

    if-eqz v4, :cond_5

    iget-wide v13, v4, LW2/b;->a:J

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    goto :goto_3

    :cond_5
    move-object v9, v8

    :goto_3
    invoke-virtual {v10, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual {v10, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    invoke-virtual {v10, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_6

    if-ne v14, v7, :cond_7

    :cond_6
    new-instance v14, LW2/r;

    invoke-direct {v14, v4, v1, v0, v8}, LW2/r;-><init>(LW2/b;LL2/j;LW2/d;LB4/d;)V

    invoke-virtual {v10, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v14, LK4/e;

    invoke-static {v14, v9, v10}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, LH0/n;->a:LH0/n;

    sget-object v9, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-object v13, LH0/c;->I:LH0/h;

    invoke-static {v13, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v13

    iget-wide v14, v10, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v15

    invoke-static {v9, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v2, v10, Lv0/r;->S:Z

    if-eqz v2, :cond_8

    invoke-virtual {v10, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_4
    sget-object v2, Lg1/j;->f:Lg1/h;

    invoke-static {v2, v13, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v15, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v10, Lv0/r;->S:Z

    if-nez v3, :cond_9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v3, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    :cond_9
    invoke-static {v14, v10, v14, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v9, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    iget-object v3, v0, LW2/d;->d:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LW2/c;

    if-nez v3, :cond_b

    const v3, 0x4b2af1d0    # 1.1203024E7f

    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    :goto_5
    invoke-virtual {v10, v5}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_b
    const v9, 0x4b2af1d1    # 1.1203025E7f

    invoke-virtual {v10, v9}, Lv0/r;->Z(I)V

    sget-object v9, LH0/c;->K:LH0/h;

    invoke-virtual {v2, v1, v9}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v9

    const/16 v13, -0x14

    int-to-float v13, v13

    const/16 v14, 0x68

    int-to-float v14, v14

    invoke-static {v9, v13, v14}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v9

    invoke-static {v3, v9, v10, v5}, LW2/s;->a(LW2/c;LH0/q;Lv0/r;I)V

    goto :goto_5

    :goto_6
    if-eqz v4, :cond_c

    move v3, v12

    goto :goto_7

    :cond_c
    move v3, v5

    :goto_7
    sget-object v4, LH0/c;->J:LH0/h;

    invoke-virtual {v2, v1, v4}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v2, 0x5a

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-static {v4, v2, v12, v1}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    const/high16 v1, 0x3f400000    # 0.75f

    const/high16 v4, 0x43d20000    # 420.0f

    const/4 v9, 0x4

    invoke-static {v1, v4, v8, v9}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v7, :cond_d

    new-instance v4, LV2/n;

    const/16 v9, 0xc

    invoke-direct {v4, v9}, LV2/n;-><init>(I)V

    invoke-virtual {v10, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v4, LK4/c;

    invoke-static {v1, v4}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v1

    const/16 v4, 0x78

    const/4 v9, 0x6

    invoke-static {v4, v5, v8, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    const/4 v13, 0x2

    invoke-static {v4, v13}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v4

    invoke-virtual {v1, v4}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v4

    const/16 v1, 0xdc

    invoke-static {v1, v5, v8, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v7, :cond_e

    new-instance v13, LV2/n;

    const/16 v7, 0xd

    invoke-direct {v13, v7}, LV2/n;-><init>(I)V

    invoke-virtual {v10, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v13, LK4/c;

    invoke-static {v13, v1}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v1

    const/16 v7, 0xa0

    invoke-static {v7, v5, v8, v9}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    const/4 v7, 0x2

    invoke-static {v5, v7}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v5

    invoke-virtual {v1, v5}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v5

    new-instance v1, LA1/a;

    const/4 v7, 0x6

    invoke-direct {v1, v0, v7, v6}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v6, 0x34050e49

    invoke-static {v6, v1, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/16 v9, 0x10

    const/4 v7, 0x0

    const v8, 0x30d80

    move v1, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    move-object/from16 v7, p1

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    invoke-virtual {v10, v12}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_f
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_10

    new-instance v2, LP2/k;

    const/4 v3, 0x2

    invoke-direct {v2, v11, v3, v0}, LP2/k;-><init>(IILjava/lang/Object;)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final d(LU4/w;Lv0/Y;LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;)V
    .locals 12

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LU4/Y;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0, v1}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    new-instance v0, LW2/q;

    const/4 v11, 0x0

    move-object v2, v0

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    invoke-direct/range {v2 .. v11}, LW2/q;-><init>(LW2/d;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/d0;Lv0/Y;Lv0/d0;LB4/d;)V

    const/4 v2, 0x3

    move-object v3, p0

    invoke-static {p0, v1, v1, v0, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    move-object v1, p1

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-void
.end method
