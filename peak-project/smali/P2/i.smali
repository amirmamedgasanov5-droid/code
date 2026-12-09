.class public abstract LP2/i;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final c:Le0/f;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff34c759L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/i;->a:J

    const-wide v0, 0xffff383cL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LP2/i;->b:J

    const/16 v0, 0x18

    int-to-float v0, v0

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    sput-object v0, LP2/i;->c:Le0/f;

    return-void
.end method

.method public static final a(LP2/b;LT/H0;ILK4/c;LK4/c;LK4/c;Lv0/r;I)V
    .locals 16

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move/from16 v12, p7

    const-string v0, "data"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scroll"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onTab"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onOpen"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x5c99a115

    invoke-virtual {v11, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v12, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v11, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v12

    goto :goto_1

    :cond_1
    move v0, v12

    :goto_1
    and-int/lit8 v1, v12, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v11, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v12, 0x180

    move/from16 v13, p2

    if-nez v1, :cond_5

    invoke-virtual {v11, v13}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v12, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v12, 0x6000

    move-object/from16 v14, p4

    if-nez v1, :cond_9

    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/16 v1, 0x4000

    goto :goto_5

    :cond_8
    const/16 v1, 0x2000

    :goto_5
    or-int/2addr v0, v1

    :cond_9
    const/high16 v1, 0x30000

    and-int/2addr v1, v12

    if-nez v1, :cond_b

    invoke-virtual {v11, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const/high16 v1, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v1, 0x10000

    :goto_6
    or-int/2addr v0, v1

    :cond_b
    const v1, 0x12493

    and-int/2addr v1, v0

    const v2, 0x12492

    const/4 v15, 0x1

    if-eq v1, v2, :cond_c

    move v1, v15

    goto :goto_7

    :cond_c
    const/4 v1, 0x0

    :goto_7
    and-int/2addr v0, v15

    invoke-virtual {v11, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_d

    new-instance v6, LP2/f;

    move-object v0, v6

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p0

    move-object/from16 v4, p5

    move-object/from16 v5, p4

    move-object v15, v6

    move-object/from16 v6, p3

    invoke-direct/range {v0 .. v6}, LP2/f;-><init>(LT/H0;ILP2/b;LK4/c;LK4/c;LK4/c;)V

    const v0, -0x13549e41

    invoke-static {v0, v15, v11}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x30

    const/4 v3, 0x1

    invoke-static {v1, v0, v11, v2, v3}, LL2/e;->a(LH0/q;LD0/g;Lv0/r;II)V

    goto :goto_8

    :cond_d
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_e

    new-instance v15, LM2/y;

    move-object v0, v15

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LM2/y;-><init>(LP2/b;LT/H0;ILK4/c;LK4/c;LK4/c;I)V

    iput-object v15, v11, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V
    .locals 33

    move/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v3, p5

    const-string v1, "onClick"

    invoke-static {v4, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x3cd3d31e

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v3, 0x6

    if-nez v1, :cond_1

    move-object/from16 v1, p0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v3

    goto :goto_1

    :cond_1
    move-object/from16 v1, p0

    move v5, v3

    :goto_1
    and-int/lit8 v6, v3, 0x30

    if-nez v6, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v5, v6

    :cond_3
    and-int/lit8 v6, p6, 0x4

    if-eqz v6, :cond_5

    or-int/lit16 v5, v5, 0x180

    :cond_4
    move-object/from16 v7, p2

    goto :goto_4

    :cond_5
    and-int/lit16 v7, v3, 0x180

    if-nez v7, :cond_4

    move-object/from16 v7, p2

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x100

    goto :goto_3

    :cond_6
    const/16 v8, 0x80

    :goto_3
    or-int/2addr v5, v8

    :goto_4
    and-int/lit16 v8, v3, 0xc00

    if-nez v8, :cond_8

    invoke-virtual {v0, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    const/16 v8, 0x800

    goto :goto_5

    :cond_7
    const/16 v8, 0x400

    :goto_5
    or-int/2addr v5, v8

    :cond_8
    move v13, v5

    and-int/lit16 v5, v13, 0x493

    const/16 v8, 0x492

    const/4 v14, 0x0

    if-eq v5, v8, :cond_9

    const/4 v5, 0x1

    goto :goto_6

    :cond_9
    move v5, v14

    :goto_6
    and-int/lit8 v8, v13, 0x1

    invoke-virtual {v0, v8, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_15

    const/4 v10, 0x0

    if-eqz v6, :cond_a

    move-object v9, v10

    goto :goto_7

    :cond_a
    move-object v9, v7

    :goto_7
    if-eqz v2, :cond_b

    sget-wide v5, LO2/a;->g:J

    goto :goto_8

    :cond_b
    sget-wide v5, LO2/a;->f:J

    :goto_8
    const/16 v8, 0xdc

    const/4 v7, 0x6

    invoke-static {v8, v14, v10, v7}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v16

    const/16 v17, 0x1b0

    const-string v18, "chipBg"

    move v15, v7

    move-object/from16 v7, v16

    move v11, v8

    move-object/from16 v8, v18

    move-object/from16 v30, v9

    move-object/from16 v9, p4

    move-object v12, v10

    move/from16 v10, v17

    invoke-static/range {v5 .. v10}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v17

    if-eqz v2, :cond_c

    sget-wide v5, LO0/u;->b:J

    goto :goto_9

    :cond_c
    sget-wide v5, LO0/u;->c:J

    :goto_9
    invoke-static {v11, v14, v12, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v7

    const/16 v10, 0x1b0

    const-string v8, "chipFg"

    move-object/from16 v9, p4

    invoke-static/range {v5 .. v10}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v5

    sget-object v6, LH0/n;->a:LH0/n;

    and-int/lit16 v7, v13, 0x1c00

    const/16 v8, 0x800

    if-ne v7, v8, :cond_d

    const/4 v7, 0x1

    goto :goto_a

    :cond_d
    move v7, v14

    :goto_a
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_e

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v8, v7, :cond_f

    :cond_e
    new-instance v8, LM2/f;

    const/4 v7, 0x4

    invoke-direct {v8, v4, v7}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v8, LK4/a;

    const/4 v7, 0x3

    invoke-static {v6, v14, v12, v8, v7}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v7

    const/16 v8, 0x1e

    int-to-float v8, v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v7

    move-object/from16 v8, v30

    if-eqz v8, :cond_10

    iget v9, v8, LD1/f;->I:F

    invoke-static {v6, v9}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v9

    goto :goto_b

    :cond_10
    move-object v9, v6

    :goto_b
    invoke-interface {v7, v9}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v7

    const/16 v9, 0xf

    int-to-float v9, v9

    invoke-static {v9}, Le0/g;->b(F)Le0/f;

    move-result-object v9

    invoke-static {v7, v9}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    invoke-interface/range {v17 .. v17}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LO0/u;

    iget-wide v9, v9, LO0/u;->a:J

    sget-object v11, LO0/q;->a:LO0/L;

    invoke-static {v7, v9, v10, v11}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v7

    if-nez v8, :cond_11

    const-wide/high16 v9, 0x402f000000000000L    # 15.5

    double-to-float v9, v9

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v9, v10, v11, v6}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v6

    :cond_11
    invoke-interface {v7, v6}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v6

    sget-object v7, LH0/c;->M:LH0/h;

    invoke-static {v7, v14}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v9, v0, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v6, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v12, v0, Lv0/r;->S:Z

    if-eqz v12, :cond_12

    invoke-virtual {v0, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_c

    :cond_12
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_c
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v10, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-nez v10, :cond_13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_14

    :cond_13
    invoke-static {v9, v0, v9, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_14
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v25, LO2/b;->f:Lr1/N;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LO0/u;

    iget-wide v14, v5, LO0/u;->a:J

    and-int/lit8 v27, v13, 0xe

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/4 v6, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v30, v14

    const/4 v7, 0x1

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v28, 0x180000

    const v29, 0xfffa

    move-object/from16 v5, p0

    move-object/from16 v32, v8

    move-wide/from16 v7, v30

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Lv0/r;->p(Z)V

    goto :goto_d

    :cond_15
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    move-object/from16 v32, v7

    :goto_d
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_16

    new-instance v8, LP2/d;

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, v32

    move-object/from16 v4, p3

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/d;-><init>(Ljava/lang/String;ZLD1/f;LK4/a;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_16
    return-void
.end method

.method public static final c(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;Lv0/r;II)V
    .locals 36

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v0, p7

    move/from16 v3, p8

    const v1, 0x1b082d6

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
    and-int/lit8 v4, v3, 0x30

    if-nez v4, :cond_3

    move-object/from16 v4, p1

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    const/16 v7, 0x20

    goto :goto_2

    :cond_2
    const/16 v7, 0x10

    :goto_2
    or-int/2addr v2, v7

    goto :goto_3

    :cond_3
    move-object/from16 v4, p1

    :goto_3
    and-int/lit16 v7, v3, 0x180

    move-wide/from16 v9, p2

    if-nez v7, :cond_5

    invoke-virtual {v0, v9, v10}, Lv0/r;->e(J)Z

    move-result v7

    if-eqz v7, :cond_4

    const/16 v7, 0x100

    goto :goto_4

    :cond_4
    const/16 v7, 0x80

    :goto_4
    or-int/2addr v2, v7

    :cond_5
    and-int/lit16 v7, v3, 0xc00

    if-nez v7, :cond_7

    invoke-virtual {v0, v5}, Lv0/r;->g(Z)Z

    move-result v7

    if-eqz v7, :cond_6

    const/16 v7, 0x800

    goto :goto_5

    :cond_6
    const/16 v7, 0x400

    :goto_5
    or-int/2addr v2, v7

    :cond_7
    and-int/lit16 v7, v3, 0x6000

    if-nez v7, :cond_9

    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const/16 v7, 0x4000

    goto :goto_6

    :cond_8
    const/16 v7, 0x2000

    :goto_6
    or-int/2addr v2, v7

    :cond_9
    and-int/lit8 v7, p9, 0x20

    const/high16 v8, 0x20000

    const/high16 v11, 0x30000

    if-eqz v7, :cond_b

    or-int/2addr v2, v11

    :cond_a
    move-object/from16 v11, p6

    goto :goto_8

    :cond_b
    and-int/2addr v11, v3

    if-nez v11, :cond_a

    move-object/from16 v11, p6

    invoke-virtual {v0, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_c

    move v12, v8

    goto :goto_7

    :cond_c
    const/high16 v12, 0x10000

    :goto_7
    or-int/2addr v2, v12

    :goto_8
    const v12, 0x12493

    and-int/2addr v12, v2

    const v13, 0x12492

    const/4 v15, 0x0

    if-eq v12, v13, :cond_d

    const/4 v12, 0x1

    goto :goto_9

    :cond_d
    move v12, v15

    :goto_9
    and-int/lit8 v13, v2, 0x1

    invoke-virtual {v0, v13, v12}, Lv0/r;->R(IZ)Z

    move-result v12

    if-eqz v12, :cond_17

    const/4 v12, 0x0

    if-eqz v7, :cond_e

    move-object v7, v12

    goto :goto_a

    :cond_e
    move-object v7, v11

    :goto_a
    sget-object v13, LH0/n;->a:LH0/n;

    if-eqz v7, :cond_12

    const v11, 0x579b43ec

    invoke-virtual {v0, v11}, Lv0/r;->Z(I)V

    const/high16 v11, 0x70000

    and-int/2addr v11, v2

    if-ne v11, v8, :cond_f

    const/4 v8, 0x1

    goto :goto_b

    :cond_f
    move v8, v15

    :goto_b
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v8, :cond_10

    sget-object v8, Lv0/n;->a:Lv0/U;

    if-ne v11, v8, :cond_11

    :cond_10
    new-instance v11, LM2/f;

    const/4 v8, 0x3

    invoke-direct {v11, v7, v8}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v11, LK4/a;

    const/4 v8, 0x3

    invoke-static {v13, v15, v12, v11, v8}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v8

    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_12
    const v8, 0x579b475e

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    move-object v8, v13

    :goto_c
    invoke-interface {v6, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v8

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v11}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v8

    const/16 v11, 0x43

    int-to-float v11, v11

    invoke-static {v8, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v8

    sget-object v11, LP2/i;->c:Le0/f;

    invoke-static {v8, v11}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v8

    sget-wide v11, LO2/a;->c:J

    sget-object v14, LO0/q;->a:LO0/L;

    invoke-static {v8, v11, v12, v14}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v8

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v11

    iget-wide v3, v0, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v8, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v14, v0, Lv0/r;->S:Z

    if-eqz v14, :cond_13

    invoke-virtual {v0, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_13
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_d
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->e:Lg1/h;

    invoke-static {v11, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-nez v11, :cond_14

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_15

    :cond_14
    invoke-static {v3, v0, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v27, LO2/b;->f:Lr1/N;

    sget-wide v32, LO2/a;->i:J

    const/16 v4, 0xf

    int-to-float v4, v4

    invoke-static {v13, v4, v4}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    and-int/lit8 v11, v2, 0xe

    or-int/lit16 v11, v11, 0x1b0

    move/from16 v29, v11

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v11, 0x0

    const/4 v14, 0x0

    move-object/from16 v34, v13

    move-object v13, v14

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const v30, 0x180c00

    const v31, 0xdff8

    move-object/from16 v35, v7

    move-object/from16 v7, p0

    move-wide/from16 v9, v32

    move-object/from16 v28, p7

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v27, LO2/b;->e:Lr1/N;

    const/16 v7, 0x28

    int-to-float v7, v7

    move-object/from16 v9, v34

    invoke-static {v9, v4, v7}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    shr-int/lit8 v7, v2, 0x3

    and-int/lit8 v7, v7, 0xe

    or-int/lit8 v7, v7, 0x30

    and-int/lit16 v2, v2, 0x380

    or-int v29, v7, v2

    const/16 v25, 0x0

    const/16 v26, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const v30, 0x180c00

    const v31, 0xdff8

    move-object/from16 v7, p1

    move-object v2, v9

    move-wide/from16 v9, p2

    move-object/from16 v28, p7

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    if-eqz v5, :cond_16

    const v7, -0x47135a2b

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    const v7, 0x7f070074

    const/4 v15, 0x0

    invoke-static {v7, v0, v15}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v7

    sget-wide v10, LO2/a;->j:J

    sget-object v8, LH0/c;->K:LH0/h;

    invoke-virtual {v3, v2, v8}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x9

    move/from16 v19, v4

    move/from16 v20, v4

    invoke-static/range {v17 .. v22}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    const/16 v3, 0x18

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v9

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/16 v13, 0xc30

    move-object/from16 v12, p7

    invoke-static/range {v7 .. v14}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    :goto_e
    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    const/4 v2, 0x1

    goto :goto_f

    :cond_16
    const/4 v15, 0x0

    const v2, -0x478a914e

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    goto :goto_e

    :goto_f
    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    move-object/from16 v7, v35

    goto :goto_10

    :cond_17
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object v7, v11

    :goto_10
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_18

    new-instance v11, LP2/e;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    move/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LP2/e;-><init>(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;II)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_18
    return-void
.end method
