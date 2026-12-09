.class public abstract LM2/a0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:LR/i0;

.field public static final c:LR/i0;

.field public static final d:LR/i0;

.field public static final e:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const v0, 0x40ffa000    # 7.9882812f

    invoke-static {v0}, LO0/q;->c(I)J

    move-result-wide v0

    sput-wide v0, LM2/a0;->a:J

    const-wide v0, 0x80000000L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    const-wide v0, 0xff212124L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    sget-object v0, Le0/g;->a:Le0/f;

    const v0, 0x3f2e147b    # 0.68f

    const/high16 v1, 0x43020000    # 130.0f

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/a0;->b:LR/i0;

    const v0, 0x3f4ccccd    # 0.8f

    const/high16 v1, 0x44020000    # 520.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/a0;->c:LR/i0;

    const/high16 v0, 0x3f000000    # 0.5f

    const/high16 v1, 0x43be0000    # 380.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/a0;->d:LR/i0;

    const v0, 0x3f19999a    # 0.6f

    const/high16 v1, 0x43660000    # 230.0f

    invoke-static {v0, v1, v2, v3}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v0

    sput-object v0, LM2/a0;->e:LR/i0;

    return-void
.end method

.method public static final a(ILK4/c;LK4/a;Ls4/b;LH0/q;Ljava/lang/Integer;Lv0/r;I)V
    .locals 59

    move/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v15, p3

    move-object/from16 v14, p4

    move-object/from16 v13, p5

    move-object/from16 v12, p6

    move/from16 v11, p7

    const/16 v5, 0xc00

    const/4 v9, 0x1

    const-string v0, "onSelect"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onPlus"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x6a09def5

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    const/4 v0, 0x6

    and-int/lit8 v18, v11, 0x6

    if-nez v18, :cond_1

    invoke-virtual {v12, v6}, Lv0/r;->d(I)Z

    move-result v18

    if-eqz v18, :cond_0

    const/16 v18, 0x4

    goto :goto_0

    :cond_0
    const/16 v18, 0x2

    :goto_0
    or-int v18, v11, v18

    goto :goto_1

    :cond_1
    move/from16 v18, v11

    :goto_1
    and-int/lit8 v20, v11, 0x30

    if-nez v20, :cond_3

    invoke-virtual {v12, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    if-eqz v20, :cond_2

    const/16 v20, 0x20

    goto :goto_2

    :cond_2
    const/16 v20, 0x10

    :goto_2
    or-int v18, v18, v20

    :cond_3
    and-int/lit16 v0, v11, 0x180

    if-nez v0, :cond_5

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const/16 v0, 0x100

    goto :goto_3

    :cond_4
    const/16 v0, 0x80

    :goto_3
    or-int v18, v18, v0

    :cond_5
    and-int/lit16 v0, v11, 0xc00

    if-nez v0, :cond_7

    invoke-virtual {v12, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x800

    goto :goto_4

    :cond_6
    const/16 v0, 0x400

    :goto_4
    or-int v18, v18, v0

    :cond_7
    and-int/lit16 v0, v11, 0x6000

    if-nez v0, :cond_9

    invoke-virtual {v12, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/16 v0, 0x4000

    goto :goto_5

    :cond_8
    const/16 v0, 0x2000

    :goto_5
    or-int v18, v18, v0

    :cond_9
    const/high16 v0, 0x30000

    and-int/2addr v0, v11

    if-nez v0, :cond_b

    invoke-virtual {v12, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/high16 v0, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v0, 0x10000

    :goto_6
    or-int v18, v18, v0

    :cond_b
    move/from16 v0, v18

    const v18, 0x12493

    and-int v1, v0, v18

    const v2, 0x12492

    if-eq v1, v2, :cond_c

    move v1, v9

    goto :goto_7

    :cond_c
    const/4 v1, 0x0

    :goto_7
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v12, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-static/range {p6 .. p6}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v2

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v12, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    invoke-interface {v1}, LD1/c;->j()F

    move-result v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-ne v3, v13, :cond_d

    invoke-static/range {p6 .. p6}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v3

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v3, LU4/w;

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    and-int/lit8 v5, v0, 0xe

    invoke-static {v4, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v4

    invoke-static {v7, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v9

    invoke-static {v8, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v7

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v13, :cond_e

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object/from16 v37, v10

    check-cast v37, Lv0/Y;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v13, :cond_f

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object/from16 v38, v10

    check-cast v38, Lv0/Y;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v13, :cond_10

    new-instance v10, Lv0/d0;

    invoke-direct {v10, v6}, Lv0/d0;-><init>(I)V

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v29, v10

    check-cast v29, Lv0/d0;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v13, :cond_11

    int-to-float v10, v6

    const v26, 0x42ad570a    # 86.67f

    mul-float v10, v10, v26

    invoke-static {v10}, LR/d;->a(F)LR/c;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    check-cast v10, LR/c;

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v26

    move/from16 v27, v0

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v26, :cond_13

    if-ne v0, v13, :cond_12

    goto :goto_8

    :cond_12
    move-object/from16 v26, v2

    const/4 v2, 0x3

    goto :goto_9

    :cond_13
    :goto_8
    new-instance v0, LM2/s;

    move-object/from16 v26, v2

    const/4 v2, 0x3

    invoke-direct {v0, v10, v2}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_9
    check-cast v0, LK4/a;

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v19, :cond_15

    if-ne v2, v13, :cond_14

    goto :goto_a

    :cond_14
    move-object/from16 v19, v3

    const/4 v3, 0x4

    goto :goto_b

    :cond_15
    :goto_a
    new-instance v2, LM2/s;

    move-object/from16 v19, v3

    const/4 v3, 0x4

    invoke-direct {v2, v10, v3}, LM2/s;-><init>(LR/c;I)V

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_b
    check-cast v2, LK4/a;

    invoke-static {v0, v2, v12}, LM2/e;->d(LK4/a;LK4/a;Lv0/r;)LM2/L;

    move-result-object v2

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface/range {v37 .. v37}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v21

    move-object/from16 v3, v21

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v21, v2

    const/4 v2, 0x4

    if-ne v5, v2, :cond_16

    const/4 v5, 0x1

    goto :goto_c

    :cond_16
    const/4 v5, 0x0

    :goto_c
    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v30

    or-int v5, v5, v30

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v5, :cond_18

    if-ne v2, v13, :cond_17

    goto :goto_d

    :cond_17
    move-object v11, v0

    move/from16 v39, v1

    move-object v8, v3

    move-object/from16 v22, v4

    move-object/from16 v18, v7

    move-object/from16 v41, v19

    move-object/from16 v40, v26

    move/from16 v6, v27

    const/16 v7, 0xc00

    move-object/from16 v19, v9

    goto :goto_e

    :cond_18
    :goto_d
    new-instance v5, LM2/T;

    const/16 v31, 0x0

    move-object v11, v0

    move/from16 v6, v27

    const/4 v2, 0x6

    const/4 v8, 0x2

    move-object v0, v5

    move/from16 v39, v1

    move/from16 v1, p0

    move v8, v2

    move-object/from16 v40, v26

    move-object v2, v10

    move-object v8, v3

    move-object/from16 v41, v19

    move-object/from16 v3, v37

    move-object/from16 v18, v7

    move-object v7, v4

    move-object/from16 v4, v38

    move-object/from16 v22, v7

    move-object/from16 v19, v9

    const/16 v7, 0xc00

    move-object v9, v5

    move-object/from16 v5, v31

    invoke-direct/range {v0 .. v5}, LM2/T;-><init>(ILR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v12, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v2, v9

    :goto_e
    check-cast v2, LK4/e;

    invoke-static {v11, v8, v2, v12}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    invoke-interface/range {v37 .. v37}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-interface/range {v38 .. v38}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_f

    :cond_19
    const/4 v1, 0x0

    goto :goto_10

    :cond_1a
    :goto_f
    const/4 v1, 0x1

    :goto_10
    if-eqz v1, :cond_1b

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_11

    :cond_1b
    const/4 v2, 0x0

    :goto_11
    if-eqz v1, :cond_1c

    sget-object v1, LM2/a0;->d:LR/i0;

    goto :goto_12

    :cond_1c
    sget-object v1, LM2/a0;->e:LR/i0;

    :goto_12
    const-string v3, "bubbleGrow"

    invoke-static {v2, v1, v3, v12, v7}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    invoke-interface/range {v37 .. v37}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1d

    invoke-virtual/range {v29 .. v29}, Lv0/d0;->h()I

    move-result v2

    goto :goto_13

    :cond_1d
    move/from16 v2, p0

    :goto_13
    invoke-static/range {p6 .. p6}, Ls4/c;->a(Lv0/r;)Ls4/b;

    move-result-object v3

    invoke-static/range {p6 .. p6}, Ls4/c;->a(Lv0/r;)Ls4/b;

    move-result-object v4

    const/16 v5, 0x9

    shr-int/lit8 v7, v6, 0x9

    const-string v5, "backdrop2"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "backdrop3"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v5, v7, 0xe

    const/4 v8, 0x6

    xor-int/2addr v5, v8

    const/4 v11, 0x4

    if-le v5, v11, :cond_1e

    invoke-virtual {v12, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f

    :cond_1e
    and-int/lit8 v5, v7, 0x6

    if-ne v5, v11, :cond_20

    :cond_1f
    const/4 v5, 0x1

    goto :goto_14

    :cond_20
    const/4 v5, 0x0

    :goto_14
    invoke-virtual {v12, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual {v12, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v5, :cond_21

    if-ne v7, v13, :cond_22

    :cond_21
    new-instance v7, Ls4/a;

    invoke-direct {v7, v15, v3, v4}, Ls4/a;-><init>(Ls4/b;Ls4/b;Ls4/b;)V

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    move-object/from16 v43, v7

    check-cast v43, Ls4/a;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_23

    const-string v5, "TabAnim"

    const/4 v7, 0x3

    invoke-static {v5, v7}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_15

    :cond_23
    const/4 v7, 0x3

    :goto_15
    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v33

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_24

    new-instance v5, LN0/b;

    const-wide/16 v8, 0x0

    invoke-direct {v5, v8, v9}, LN0/b;-><init>(J)V

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v5, Lv0/Y;

    const v8, 0x43ab8000    # 343.0f

    invoke-static {v14, v8}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v8

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-static {v9}, LY/i;->g(F)LY/g;

    move-result-object v9

    sget-object v0, LH0/c;->S:LH0/g;

    const/16 v11, 0x36

    invoke-static {v9, v0, v12, v11}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v0

    move-object v9, v8

    iget-wide v7, v12, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v9, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    sget-object v11, Lg1/k;->f:Lg1/j;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v11, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v14, v12, Lv0/r;->S:Z

    if-eqz v14, :cond_25

    invoke-virtual {v12, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_16

    :cond_25
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_16
    sget-object v14, Lg1/j;->f:Lg1/h;

    invoke-static {v14, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v8, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v15, v12, Lv0/r;->S:Z

    if-nez v15, :cond_26

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    move/from16 v50, v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v15, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_27

    goto :goto_17

    :cond_26
    move/from16 v50, v6

    :goto_17
    invoke-static {v7, v12, v7, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_27
    sget-object v6, Lg1/j;->d:Lg1/h;

    invoke-static {v6, v9, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, LH0/n;->a:LH0/n;

    const/high16 v9, 0x438b0000    # 278.0f

    const/high16 v15, 0x42740000    # 61.0f

    invoke-static {v7, v9, v15}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v9

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v13, :cond_28

    new-instance v15, LI2/h;

    move-object/from16 v42, v4

    const/4 v4, 0x2

    invoke-direct {v15, v5, v4}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_18

    :cond_28
    move-object/from16 v42, v4

    :goto_18
    check-cast v15, LK4/c;

    sget v4, LM2/r;->b:I

    const-string v4, "<this>"

    invoke-static {v9, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "onChange"

    invoke-static {v15, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, LF0/p;

    const/4 v5, 0x1

    invoke-direct {v4, v5, v15}, LF0/p;-><init>(ILK4/c;)V

    invoke-static {v9, v4}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v4

    sget-object v15, Lx4/n;->a:Lx4/n;

    move/from16 v9, v39

    invoke-virtual {v12, v9}, Lv0/r;->c(F)Z

    move-result v23

    move-object/from16 v5, v40

    invoke-virtual {v12, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v24

    or-int v23, v23, v24

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v24

    or-int v23, v23, v24

    move/from16 v39, v2

    move-object/from16 v2, v41

    invoke-virtual {v12, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v24

    or-int v23, v23, v24

    move-object/from16 v40, v1

    move-object/from16 v1, v22

    invoke-virtual {v12, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v22

    or-int v22, v23, v22

    move-object/from16 v41, v7

    move-object/from16 v7, v19

    invoke-virtual {v12, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v19

    or-int v19, v22, v19

    move-object/from16 v22, v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v19, :cond_29

    if-ne v3, v13, :cond_2a

    :cond_29
    new-instance v3, LM2/X;

    move-object/from16 v23, v3

    move-object/from16 v24, v5

    move-object/from16 v25, v10

    move-object/from16 v26, v2

    move/from16 v27, v9

    move-object/from16 v28, v37

    move-object/from16 v30, v1

    move-object/from16 v31, v7

    invoke-direct/range {v23 .. v31}, LM2/X;-><init>(LL2/j;LR/c;LU4/w;FLv0/Y;Lv0/d0;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2a
    check-cast v3, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v4, v15, v3}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->I:LH0/h;

    const/4 v4, 0x0

    invoke-static {v2, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    move-object/from16 v26, v5

    iget-wide v4, v12, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v1, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    move-object/from16 v19, v7

    iget-boolean v7, v12, Lv0/r;->S:Z

    if-eqz v7, :cond_2b

    invoke-virtual {v12, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_19

    :cond_2b
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_19
    invoke-static {v14, v3, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0, v5, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v12, Lv0/r;->S:Z

    if-nez v3, :cond_2c

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2d

    :cond_2c
    invoke-static {v4, v12, v4, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2d
    invoke-static {v6, v1, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v13, :cond_2e

    new-instance v3, LB2/a;

    const/16 v4, 0x9

    invoke-direct {v3, v4}, LB2/a;-><init>(I)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2e
    check-cast v3, LK4/a;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v13, :cond_2f

    new-instance v4, LE0/g;

    const/16 v5, 0x12

    invoke-direct {v4, v5}, LE0/g;-><init>(I)V

    invoke-virtual {v12, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2f
    check-cast v4, LK4/c;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_30

    new-instance v5, LE0/g;

    move/from16 v16, v9

    const/16 v9, 0x13

    invoke-direct {v5, v9}, LE0/g;-><init>(I)V

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1a

    :cond_30
    move/from16 v16, v9

    :goto_1a
    check-cast v5, LK4/c;

    const/16 v23, 0xb78

    const/16 v24, 0x0

    move/from16 v51, v16

    move-object v9, v1

    move-object v1, v10

    move-object/from16 v10, p3

    move-object/from16 v52, v11

    move-object v11, v3

    move-object v3, v12

    move-object v12, v4

    move-object v4, v13

    move-object/from16 v13, v24

    move-object/from16 v53, v14

    move-object/from16 v14, v22

    move-object/from16 v54, v15

    move-object v15, v5

    move/from16 v16, v23

    invoke-static/range {v9 .. v16}, Lcom/kyant/backdrop/a;->a(LH0/q;Lr4/a;LK4/a;LK4/c;LK4/c;Ls4/b;LK4/c;I)LH0/q;

    move-result-object v5

    const/4 v9, 0x0

    invoke-static {v5, v3, v9}, LY/l;->a(LH0/q;Lv0/r;I)V

    new-instance v5, LL2/l;

    move/from16 v15, v51

    const/4 v9, 0x2

    invoke-direct {v5, v1, v15, v9}, LL2/l;-><init>(LR/c;FI)V

    move-object/from16 v14, v41

    invoke-static {v14, v5}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    const v13, 0x42c1570a    # 96.67f

    const/high16 v12, 0x42540000    # 53.0f

    invoke-static {v5, v13, v12}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v5

    new-instance v9, LM2/N;

    move-object/from16 v32, v9

    move-object/from16 v34, v1

    move-object/from16 v35, v40

    move-object/from16 v36, v21

    invoke-direct/range {v32 .. v38}, LM2/N;-><init>(ZLR/c;Lv0/T0;LM2/L;Lv0/Y;Lv0/Y;)V

    invoke-static {v5, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_31

    new-instance v9, LE0/g;

    const/16 v10, 0x15

    invoke-direct {v9, v10}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_31
    check-cast v9, LK4/c;

    invoke-static {v5, v9}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    const/4 v9, 0x0

    invoke-static {v5, v3, v9}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-interface/range {v19 .. v19}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LK4/c;

    const/high16 v16, 0x41c00000    # 24.0f

    const/16 v17, 0x0

    const/4 v9, 0x0

    const-string v11, "home"

    const v22, 0x7f07007c

    const v23, 0x36186

    move/from16 v10, v39

    move/from16 v12, v22

    move/from16 v13, v16

    move-object/from16 v55, v14

    move/from16 v14, v17

    move/from16 v56, v15

    move-object v15, v5

    move-object/from16 v16, p6

    move/from16 v17, v23

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    invoke-interface/range {v19 .. v19}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, LK4/c;

    const/high16 v13, 0x41c00000    # 24.0f

    const/4 v14, 0x0

    const/4 v9, 0x1

    const-string v11, "progress"

    const v12, 0x7f07007b

    const v17, 0x36186

    move/from16 v10, v39

    move-object/from16 v16, p6

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    invoke-interface/range {v19 .. v19}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, LK4/c;

    const/high16 v13, 0x41a00000    # 20.0f

    const/4 v14, 0x0

    const/4 v9, 0x2

    const-string v11, "profile"

    const v12, 0x7f07007e

    const v17, 0x36186

    move/from16 v10, v39

    move-object/from16 v16, p6

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_32

    new-instance v9, LE0/g;

    const/16 v10, 0x16

    invoke-direct {v9, v10}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_32
    check-cast v9, LK4/c;

    invoke-static {v5, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    move-object/from16 v9, v42

    invoke-static {v5, v9}, Lcom/kyant/backdrop/backdrops/a;->a(LH0/q;Ls4/b;)LH0/q;

    move-result-object v5

    const/4 v9, 0x0

    invoke-static {v2, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v10

    iget-wide v11, v3, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v5, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v12, v3, Lv0/r;->S:Z

    if-eqz v12, :cond_33

    move-object/from16 v15, v52

    invoke-virtual {v3, v15}, Lv0/r;->k(LK4/a;)V

    :goto_1b
    move-object/from16 v14, v53

    goto :goto_1c

    :cond_33
    move-object/from16 v15, v52

    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    goto :goto_1b

    :goto_1c
    invoke-static {v14, v10, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0, v11, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v10, v3, Lv0/r;->S:Z

    if-nez v10, :cond_34

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_35

    :cond_34
    invoke-static {v9, v3, v9, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_35
    invoke-static {v6, v5, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_36

    new-instance v5, LE0/g;

    const/16 v13, 0x14

    invoke-direct {v5, v13}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1d

    :cond_36
    const/16 v13, 0x14

    :goto_1d
    check-cast v5, LK4/c;

    const/high16 v16, 0x41c00000    # 24.0f

    const/16 v17, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v11, "home"

    const v12, 0x7f07007c

    const v19, 0x1b61b6

    move/from16 v13, v16

    move-object/from16 v57, v14

    move/from16 v14, v17

    move-object/from16 v58, v15

    move-object v15, v5

    move-object/from16 v16, p6

    move/from16 v17, v19

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_37

    new-instance v5, LE0/g;

    const/16 v15, 0x14

    invoke-direct {v5, v15}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1e

    :cond_37
    const/16 v15, 0x14

    :goto_1e
    check-cast v5, LK4/c;

    const/high16 v13, 0x41c00000    # 24.0f

    const/4 v14, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x1

    const-string v11, "progress"

    const v12, 0x7f07007b

    const v17, 0x1b61b6

    move-object v15, v5

    move-object/from16 v16, p6

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v4, :cond_38

    new-instance v5, LE0/g;

    const/16 v9, 0x14

    invoke-direct {v5, v9}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_38
    move-object v15, v5

    check-cast v15, LK4/c;

    const/high16 v13, 0x41a00000    # 20.0f

    const/4 v14, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x2

    const-string v11, "profile"

    const v12, 0x7f07007e

    const v17, 0x1b61b6

    move-object/from16 v16, p6

    invoke-static/range {v9 .. v17}, LM2/a0;->b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V

    const/4 v15, 0x1

    invoke-virtual {v3, v15}, Lv0/r;->p(Z)V

    invoke-virtual {v3, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    move/from16 v9, v56

    invoke-virtual {v3, v9}, Lv0/r;->c(F)Z

    move-result v10

    or-int/2addr v5, v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v5, :cond_39

    if-ne v10, v4, :cond_3a

    :cond_39
    new-instance v10, LL2/l;

    const/4 v5, 0x3

    invoke-direct {v10, v1, v9, v5}, LL2/l;-><init>(LR/c;FI)V

    invoke-virtual {v3, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3a
    check-cast v10, LK4/c;

    move-object/from16 v14, v55

    invoke-static {v14, v10}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const v5, 0x42c1570a    # 96.67f

    const/high16 v9, 0x42540000    # 53.0f

    invoke-static {v1, v5, v9}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v42

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_3b

    new-instance v1, LB2/a;

    const/16 v5, 0xa

    invoke-direct {v1, v5}, LB2/a;-><init>(I)V

    invoke-virtual {v3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3b
    move-object/from16 v44, v1

    check-cast v44, LK4/a;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_3c

    new-instance v1, LE0/g;

    const/16 v5, 0x17

    invoke-direct {v1, v5}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3c
    move-object/from16 v45, v1

    check-cast v45, LK4/c;

    move-object/from16 v1, v40

    invoke-virtual {v3, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    move-object/from16 v9, v21

    invoke-virtual {v3, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v5, v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v5, :cond_3d

    if-ne v10, v4, :cond_3e

    :cond_3d
    new-instance v10, LM2/v;

    invoke-direct {v10, v1, v9, v15}, LM2/v;-><init>(Lv0/T0;LM2/L;I)V

    invoke-virtual {v3, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3e
    move-object/from16 v46, v10

    check-cast v46, LK4/c;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_3f

    new-instance v1, LE0/g;

    const/16 v5, 0x18

    invoke-direct {v1, v5}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3f
    move-object/from16 v48, v1

    check-cast v48, LK4/c;

    const/16 v49, 0xbb8

    const/16 v47, 0x0

    invoke-static/range {v42 .. v49}, Lcom/kyant/backdrop/a;->a(LH0/q;Lr4/a;LK4/a;LK4/c;LK4/c;Ls4/b;LK4/c;I)LH0/q;

    move-result-object v1

    const/4 v5, 0x0

    invoke-static {v1, v3, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v3, v15}, Lv0/r;->p(Z)V

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_40

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    invoke-virtual {v3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_40
    check-cast v1, Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_41

    const v5, 0x3f6e147b    # 0.93f

    goto :goto_1f

    :cond_41
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_1f
    const v9, 0x3f19999a    # 0.6f

    const/high16 v10, 0x44160000    # 600.0f

    const/4 v11, 0x0

    const/4 v12, 0x4

    invoke-static {v9, v10, v11, v12}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v9

    const/16 v10, 0xc30

    const-string v12, "plusScale"

    invoke-static {v5, v9, v12, v3, v10}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v5

    const/high16 v9, 0x42700000    # 60.0f

    invoke-static {v14, v9}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v9

    invoke-virtual {v3, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v10, :cond_42

    if-ne v12, v4, :cond_43

    :cond_42
    new-instance v12, LM2/M;

    invoke-direct {v12, v5, v15}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v3, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_43
    check-cast v12, LK4/c;

    invoke-static {v9, v12}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    move-object/from16 v9, v26

    invoke-virtual {v3, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    move-object/from16 v12, v18

    invoke-virtual {v3, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v10, v13

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v10, :cond_44

    if-ne v13, v4, :cond_45

    :cond_44
    new-instance v13, LM2/Z;

    const/4 v10, 0x0

    invoke-direct {v13, v9, v1, v12, v10}, LM2/Z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v3, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_45
    check-cast v13, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    move-object/from16 v1, v54

    invoke-static {v5, v1, v13}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    move/from16 v13, v50

    and-int/lit16 v5, v13, 0x380

    const/16 v9, 0x100

    if-ne v5, v9, :cond_46

    move v5, v15

    goto :goto_20

    :cond_46
    const/4 v5, 0x0

    :goto_20
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_48

    if-ne v9, v4, :cond_47

    goto :goto_21

    :cond_47
    move-object/from16 v12, p2

    goto :goto_22

    :cond_48
    :goto_21
    new-instance v9, LM2/a;

    move-object/from16 v12, p2

    invoke-direct {v9, v12, v15}, LM2/a;-><init>(LK4/a;I)V

    invoke-virtual {v3, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_22
    check-cast v9, LK4/c;

    invoke-static {v1, v9}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/4 v5, 0x0

    invoke-static {v2, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v9, v3, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v1, v3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v10, v3, Lv0/r;->S:Z

    if-eqz v10, :cond_49

    move-object/from16 v10, v58

    invoke-virtual {v3, v10}, Lv0/r;->k(LK4/a;)V

    :goto_23
    move-object/from16 v10, v57

    goto :goto_24

    :cond_49
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    goto :goto_23

    :goto_24
    invoke-static {v10, v2, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0, v9, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v3, Lv0/r;->S:Z

    if-nez v0, :cond_4a

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b

    :cond_4a
    invoke-static {v5, v3, v5, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_4b
    invoke-static {v6, v1, v3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz p5, :cond_4c

    sget-wide v0, LM2/a0;->a:J

    goto :goto_25

    :cond_4c
    const-wide v0, 0xff8e8e93L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sget-object v2, LN2/n;->j:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v0

    :goto_25
    const/16 v2, 0x12c

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-static {v2, v6, v11, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/16 v5, 0x1b0

    const-string v8, "plusTint"

    move-object v11, v3

    move-object v3, v8

    move v8, v6

    move-object v6, v4

    move-object/from16 v4, p6

    invoke-static/range {v0 .. v5}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v0

    invoke-virtual {v7}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v9

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v6, :cond_4d

    new-instance v1, LB2/a;

    const/16 v2, 0xb

    invoke-direct {v1, v2}, LB2/a;-><init>(I)V

    invoke-virtual {v11, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4d
    check-cast v1, LK4/a;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v6, :cond_4e

    new-instance v2, LE0/g;

    const/16 v3, 0xf

    invoke-direct {v2, v3}, LE0/g;-><init>(I)V

    invoke-virtual {v11, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_26

    :cond_4e
    const/16 v3, 0xf

    :goto_26
    check-cast v2, LK4/c;

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_4f

    if-ne v5, v6, :cond_50

    :cond_4f
    new-instance v5, LM2/M;

    invoke-direct {v5, v0, v8}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v11, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_50
    move-object v0, v5

    check-cast v0, LK4/c;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v16, 0xbf8

    move-object/from16 v10, p3

    move-object v3, v11

    move-object v11, v1

    move-object v12, v2

    move/from16 v18, v13

    move-object v13, v4

    move-object v1, v14

    move-object v14, v5

    move v2, v15

    move-object v15, v0

    invoke-static/range {v9 .. v16}, Lcom/kyant/backdrop/a;->a(LH0/q;Lr4/a;LK4/a;LK4/c;LK4/c;Ls4/b;LK4/c;I)LH0/q;

    move-result-object v0

    invoke-static {v0, v3, v8}, LY/l;->a(LH0/q;Lv0/r;I)V

    sget-object v0, LH0/c;->M:LH0/h;

    invoke-virtual {v7, v1, v0}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v10

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_51

    new-instance v0, LE0/g;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_51
    move-object v11, v0

    check-cast v11, LK4/c;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_52

    new-instance v0, LE0/g;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, LE0/g;-><init>(I)V

    invoke-virtual {v3, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_52
    move-object v14, v0

    check-cast v14, LK4/c;

    sget-object v15, LM2/e;->a:LD0/g;

    const/16 v0, 0xf

    shr-int/lit8 v0, v18, 0xf

    and-int/lit8 v0, v0, 0xe

    const v1, 0x1b6180

    or-int v17, v0, v1

    const/4 v12, 0x0

    const-string v13, "plusContent"

    const/16 v18, 0x8

    move-object/from16 v9, p5

    move-object/from16 v16, p6

    invoke-static/range {v9 .. v18}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-virtual {v3, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v3, v2}, Lv0/r;->p(Z)V

    goto :goto_27

    :cond_53
    move-object v3, v12

    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_27
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_54

    new-instance v9, LM2/y;

    move-object v0, v9

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LM2/y;-><init>(ILK4/c;LK4/a;Ls4/b;LH0/q;Ljava/lang/Integer;I)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_54
    return-void
.end method

.method public static final b(IILjava/lang/String;IFZLK4/c;Lv0/r;I)V
    .locals 28

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v0, p2

    move/from16 v15, p3

    move/from16 v14, p4

    move/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v11, p7

    move/from16 v10, p8

    const v3, -0x1a6dc5a6

    invoke-virtual {v11, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v10, 0x6

    const/4 v9, 0x4

    if-nez v3, :cond_1

    invoke-virtual {v11, v1}, Lv0/r;->d(I)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v9

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v10

    goto :goto_1

    :cond_1
    move v3, v10

    :goto_1
    and-int/lit8 v4, v10, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v11, v2}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v3, v4

    :cond_3
    and-int/lit16 v4, v10, 0x180

    if-nez v4, :cond_5

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const/16 v4, 0x100

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v3, v4

    :cond_5
    and-int/lit16 v4, v10, 0xc00

    if-nez v4, :cond_7

    invoke-virtual {v11, v15}, Lv0/r;->d(I)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x800

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v3, v4

    :cond_7
    and-int/lit16 v4, v10, 0x6000

    if-nez v4, :cond_9

    invoke-virtual {v11, v14}, Lv0/r;->c(F)Z

    move-result v4

    if-eqz v4, :cond_8

    const/16 v4, 0x4000

    goto :goto_5

    :cond_8
    const/16 v4, 0x2000

    :goto_5
    or-int/2addr v3, v4

    :cond_9
    const/high16 v4, 0x30000

    and-int/2addr v4, v10

    if-nez v4, :cond_b

    invoke-virtual {v11, v12}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v4, 0x10000

    :goto_6
    or-int/2addr v3, v4

    :cond_b
    const/high16 v4, 0x180000

    and-int/2addr v4, v10

    if-nez v4, :cond_d

    invoke-virtual {v11, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c

    const/high16 v4, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v4, 0x80000

    :goto_7
    or-int/2addr v3, v4

    :cond_d
    move v5, v3

    const v3, 0x92493

    and-int/2addr v3, v5

    const v4, 0x92492

    if-eq v3, v4, :cond_e

    const/4 v3, 0x1

    goto :goto_8

    :cond_e
    const/4 v3, 0x0

    :goto_8
    and-int/lit8 v4, v5, 0x1

    invoke-virtual {v11, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_1e

    const/high16 v3, 0x3f800000    # 1.0f

    if-nez v12, :cond_10

    if-ne v1, v2, :cond_f

    goto :goto_9

    :cond_f
    sget-wide v6, LO2/a;->j:J

    invoke-static {v6, v7, v3}, LO0/u;->b(JF)J

    move-result-wide v6

    goto :goto_a

    :cond_10
    :goto_9
    sget-wide v6, LO0/u;->c:J

    :goto_a
    const/high16 v4, 0x435c0000    # 220.0f

    const/4 v8, 0x0

    invoke-static {v3, v4, v8, v9}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v8

    const/16 v21, 0x1b0

    const-string v22, "tabTint"

    const/4 v12, 0x1

    move-wide v3, v6

    move v7, v5

    move-object v5, v8

    const/high16 v8, 0x100000

    move-object/from16 v6, v22

    move v10, v7

    const/16 v12, 0x100

    move-object/from16 v7, p7

    const/4 v9, 0x2

    move/from16 v8, v21

    invoke-static/range {v3 .. v8}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v3

    if-ne v1, v9, :cond_11

    const v4, 0x421aae14    # 38.67f

    goto :goto_b

    :cond_11
    const/high16 v4, 0x42100000    # 36.0f

    :goto_b
    if-ne v1, v9, :cond_12

    const/high16 v5, 0x41100000    # 9.0f

    goto :goto_c

    :cond_12
    const/high16 v5, 0x41000000    # 8.0f

    :goto_c
    if-ne v1, v9, :cond_13

    const/high16 v6, 0x41f80000    # 31.0f

    :goto_d
    move v9, v6

    goto :goto_e

    :cond_13
    const/high16 v6, 0x42000000    # 32.0f

    goto :goto_d

    :goto_e
    sget-object v8, LH0/n;->a:LH0/n;

    int-to-float v6, v1

    const v7, 0x42ad570a    # 86.67f

    mul-float/2addr v6, v7

    const/high16 v7, 0x40800000    # 4.0f

    add-float/2addr v6, v7

    invoke-static {v8, v6, v7}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v6

    const/high16 v7, 0x42540000    # 53.0f

    const v12, 0x42c1570a    # 96.67f

    invoke-static {v6, v12, v7}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v6

    and-int/lit16 v7, v10, 0x380

    const/16 v12, 0x100

    if-ne v7, v12, :cond_14

    const/4 v7, 0x1

    goto :goto_f

    :cond_14
    const/4 v7, 0x0

    :goto_f
    const/high16 v12, 0x380000

    and-int/2addr v12, v10

    const/high16 v2, 0x100000

    if-ne v12, v2, :cond_15

    const/4 v2, 0x1

    goto :goto_10

    :cond_15
    const/4 v2, 0x0

    :goto_10
    or-int/2addr v2, v7

    and-int/lit8 v7, v10, 0xe

    const/4 v12, 0x4

    if-ne v7, v12, :cond_16

    const/4 v7, 0x1

    goto :goto_11

    :cond_16
    const/4 v7, 0x0

    :goto_11
    or-int/2addr v2, v7

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v2, :cond_17

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v7, v2, :cond_18

    :cond_17
    new-instance v7, LM2/t;

    const/4 v2, 0x1

    invoke-direct {v7, v0, v13, v1, v2}, LM2/t;-><init>(Ljava/lang/String;LK4/c;II)V

    invoke-virtual {v11, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v7, LK4/c;

    invoke-static {v6, v7}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    sget-object v6, LH0/c;->I:LH0/h;

    const/4 v7, 0x0

    invoke-static {v6, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v12, v11, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v2, v11}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v0, v11, Lv0/r;->S:Z

    if-eqz v0, :cond_19

    invoke-virtual {v11, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_12

    :cond_19
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_12
    sget-object v0, Lg1/j;->f:Lg1/h;

    invoke-static {v0, v6, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v12, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v11, Lv0/r;->S:Z

    if-nez v6, :cond_1a

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v6, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_1b

    :cond_1a
    invoke-static {v7, v11, v7, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1b
    sget-object v0, Lg1/j;->d:Lg1/h;

    invoke-static {v0, v2, v11}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v0, v10, 0x9

    and-int/lit8 v0, v0, 0xe

    invoke-static {v15, v11, v0}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v0

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/u;

    iget-wide v6, v2, LO0/u;->a:J

    invoke-static {v8, v4, v5}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static {v2, v14}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v5

    shr-int/lit8 v2, v10, 0x3

    and-int/lit8 v2, v2, 0x70

    const/4 v12, 0x0

    move-object v3, v0

    move-object/from16 v4, p2

    move-object v0, v8

    move-object/from16 v8, p7

    move v13, v9

    move v9, v2

    move v2, v10

    move v10, v12

    invoke-static/range {v3 .. v10}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    if-nez v1, :cond_1c

    const/16 v3, 0x21

    int-to-float v3, v3

    invoke-static {v0, v3, v13}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v0

    const/4 v4, 0x1

    goto :goto_13

    :cond_1c
    const v3, 0x42c1570a    # 96.67f

    invoke-static {v0, v3}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v3, v13, v4, v0}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v0

    :goto_13
    sget-object v23, LO2/b;->k:Lr1/N;

    sget-wide v5, LO0/u;->c:J

    if-nez v1, :cond_1d

    const/4 v3, 0x5

    goto :goto_14

    :cond_1d
    const/4 v3, 0x3

    :goto_14
    new-instance v12, LC1/k;

    invoke-direct {v12, v3}, LC1/k;-><init>(I)V

    shr-int/lit8 v2, v2, 0x6

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0x180

    move/from16 v25, v2

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    move-object v3, v11

    move-object v11, v2

    const-wide/16 v16, 0x0

    move v2, v4

    move-object/from16 v24, v12

    move-wide/from16 v12, v16

    const/4 v4, 0x0

    move-object v14, v4

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v26, 0xd80

    const v27, 0xcdf8

    move-object v4, v3

    move-object/from16 v3, p2

    move-object v4, v0

    move-object/from16 v15, v24

    move-object/from16 v24, p7

    invoke-static/range {v3 .. v27}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p7

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    goto :goto_15

    :cond_1e
    move-object v0, v11

    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_15
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_1f

    new-instance v10, LM2/O;

    move-object v0, v10

    move/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LM2/O;-><init>(IILjava/lang/String;IFZLK4/c;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_1f
    return-void
.end method
