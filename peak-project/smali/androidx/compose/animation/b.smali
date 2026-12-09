.class public abstract Landroidx/compose/animation/b;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;Lv0/r;I)V
    .locals 30

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v0, p7

    move/from16 v14, p8

    const/4 v15, 0x0

    const/4 v13, 0x1

    const/4 v8, 0x6

    const v9, 0x72039c2f

    invoke-virtual {v0, v9}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v9, v14, 0x6

    const/4 v10, 0x4

    if-nez v9, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_0

    move v9, v10

    goto :goto_0

    :cond_0
    const/4 v9, 0x2

    :goto_0
    or-int/2addr v9, v14

    goto :goto_1

    :cond_1
    move v9, v14

    :goto_1
    and-int/lit8 v11, v14, 0x30

    if-nez v11, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/16 v11, 0x20

    goto :goto_2

    :cond_2
    const/16 v11, 0x10

    :goto_2
    or-int/2addr v9, v11

    :cond_3
    and-int/lit16 v11, v14, 0x180

    if-nez v11, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    const/16 v11, 0x100

    goto :goto_3

    :cond_4
    const/16 v11, 0x80

    :goto_3
    or-int/2addr v9, v11

    :cond_5
    and-int/lit16 v11, v14, 0xc00

    if-nez v11, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    const/16 v11, 0x800

    goto :goto_4

    :cond_6
    const/16 v11, 0x400

    :goto_4
    or-int/2addr v9, v11

    :cond_7
    and-int/lit16 v11, v14, 0x6000

    if-nez v11, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    const/16 v11, 0x4000

    goto :goto_5

    :cond_8
    const/16 v11, 0x2000

    :goto_5
    or-int/2addr v9, v11

    :cond_9
    const/high16 v11, 0x30000

    and-int/2addr v11, v14

    if-nez v11, :cond_b

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    const/high16 v11, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v11, 0x10000

    :goto_6
    or-int/2addr v9, v11

    :cond_b
    const/high16 v11, 0x180000

    or-int/2addr v9, v11

    const/high16 v11, 0xc00000

    and-int/2addr v11, v14

    if-nez v11, :cond_d

    invoke-virtual {v0, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_c

    const/high16 v11, 0x800000

    goto :goto_7

    :cond_c
    const/high16 v11, 0x400000

    :goto_7
    or-int/2addr v9, v11

    :cond_d
    move/from16 v16, v9

    const v9, 0x492493

    and-int v9, v16, v9

    const v11, 0x492492

    if-eq v9, v11, :cond_e

    move v9, v13

    goto :goto_8

    :cond_e
    move v9, v15

    :goto_8
    and-int/lit8 v11, v16, 0x1

    invoke-virtual {v0, v11, v9}, Lv0/r;->R(IZ)Z

    move-result v9

    if-eqz v9, :cond_52

    iget-object v9, v1, LR/x0;->d:Lv0/g0;

    invoke-virtual {v9}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v2, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    iget-object v11, v1, LR/x0;->a:LG0/a;

    if-nez v9, :cond_10

    invoke-virtual {v11}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v2, v9}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-nez v9, :cond_10

    invoke-virtual/range {p0 .. p0}, LR/x0;->g()Z

    move-result v9

    if-nez v9, :cond_10

    invoke-virtual/range {p0 .. p0}, LR/x0;->d()Z

    move-result v9

    if-eqz v9, :cond_f

    goto :goto_9

    :cond_f
    const v8, -0xdb7cd6d

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    move-object v5, v3

    goto/16 :goto_24

    :cond_10
    :goto_9
    const v9, -0xdd8f8c3

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    and-int/lit8 v9, v16, 0xe

    or-int/lit8 v12, v9, 0x30

    and-int/lit8 v13, v12, 0xe

    xor-int/lit8 v15, v13, 0x6

    if-le v15, v10, :cond_11

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_12

    :cond_11
    and-int/2addr v12, v8

    if-ne v12, v10, :cond_13

    :cond_12
    const/4 v12, 0x1

    goto :goto_a

    :cond_13
    const/4 v12, 0x0

    :goto_a
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    sget-object v10, Lv0/n;->a:Lv0/U;

    if-nez v12, :cond_14

    if-ne v15, v10, :cond_15

    :cond_14
    invoke-virtual {v11}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v15

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    invoke-virtual/range {p0 .. p0}, LR/x0;->g()Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-virtual {v11}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v15

    :cond_16
    const v11, 0x6defb3b0

    invoke-virtual {v0, v11}, Lv0/r;->Z(I)V

    invoke-static {v1, v2, v15, v0}, Landroidx/compose/animation/b;->f(LR/x0;LK4/c;Ljava/lang/Object;Lv0/r;)LQ/E;

    move-result-object v12

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    iget-object v8, v1, LR/x0;->d:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v0, v11}, Lv0/r;->Z(I)V

    invoke-static {v1, v2, v8, v0}, Landroidx/compose/animation/b;->f(LR/x0;LK4/c;Ljava/lang/Object;Lv0/r;)LQ/E;

    move-result-object v8

    invoke-virtual {v0, v15}, Lv0/r;->p(Z)V

    or-int/lit16 v11, v13, 0xc00

    sget-object v13, LR/C0;->a:LN2/p;

    and-int/lit8 v13, v11, 0xe

    const/4 v15, 0x6

    xor-int/2addr v13, v15

    const/4 v15, 0x4

    if-le v13, v15, :cond_17

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_18

    :cond_17
    const/16 v18, 0x6

    and-int/lit8 v2, v11, 0x6

    if-ne v2, v15, :cond_19

    :cond_18
    const/4 v2, 0x1

    goto :goto_b

    :cond_19
    const/4 v2, 0x0

    :goto_b
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-nez v2, :cond_1a

    if-ne v15, v10, :cond_1b

    :cond_1a
    new-instance v15, LR/x0;

    new-instance v2, LR/L;

    invoke-direct {v2, v12}, LR/L;-><init>(Ljava/lang/Object;)V

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, LR/x0;->c:Ljava/lang/String;

    const-string v3, " > EnterExitTransition"

    invoke-static {v14, v7, v3}, LA/f;->o(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v15, v2, v1, v3}, LR/x0;-><init>(LG0/a;LR/x0;Ljava/lang/String;)V

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object v2, v15

    check-cast v2, LR/x0;

    const/4 v3, 0x4

    if-le v13, v3, :cond_1c

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1d

    :cond_1c
    const/4 v7, 0x6

    and-int/2addr v11, v7

    if-ne v11, v3, :cond_1e

    :cond_1d
    const/4 v3, 0x1

    goto :goto_c

    :cond_1e
    const/4 v3, 0x0

    :goto_c
    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v3, v7

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v3, :cond_1f

    if-ne v7, v10, :cond_20

    :cond_1f
    new-instance v7, LL2/n;

    const/4 v3, 0x6

    invoke-direct {v7, v1, v3, v2}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v7, LK4/c;

    invoke-static {v2, v7, v0}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual/range {p0 .. p0}, LR/x0;->g()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-virtual {v2, v12, v8}, LR/x0;->k(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_d

    :cond_21
    invoke-virtual {v2, v8}, LR/x0;->p(Ljava/lang/Object;)V

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v7, v2, LR/x0;->k:Lv0/g0;

    invoke-virtual {v7, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :goto_d
    invoke-static {v6, v0}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v3

    iget-object v7, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v7

    iget-object v8, v2, LR/x0;->d:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v6, v7, v11}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v11, v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    const/4 v14, 0x0

    if-nez v11, :cond_22

    if-ne v12, v10, :cond_23

    :cond_22
    new-instance v12, LQ/t;

    invoke-direct {v12, v2, v3, v14}, LQ/t;-><init>(LR/x0;Lv0/Y;LB4/d;)V

    invoke-virtual {v0, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v12, LK4/e;

    invoke-static {v12, v7, v0}, Lv0/b;->u(LK4/e;Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v3

    iget-object v7, v2, LR/x0;->a:LG0/a;

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v11

    sget-object v12, LQ/E;->K:LQ/E;

    if-ne v11, v12, :cond_25

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v12, :cond_25

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_24

    goto :goto_e

    :cond_24
    const v2, -0xdb7e4ad

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    move-object/from16 v5, p2

    move-object/from16 v7, p6

    const/4 v1, 0x0

    goto/16 :goto_23

    :cond_25
    :goto_e
    const v3, -0xdc9414d

    invoke-virtual {v0, v3}, Lv0/r;->Z(I)V

    const/4 v3, 0x4

    if-ne v9, v3, :cond_26

    const/4 v3, 0x1

    goto :goto_f

    :cond_26
    const/4 v3, 0x0

    :goto_f
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v3, :cond_27

    if-ne v9, v10, :cond_28

    :cond_27
    new-instance v9, LQ/y;

    invoke-direct {v9}, LQ/y;-><init>()V

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    move-object v3, v9

    check-cast v3, LQ/y;

    sget-object v9, LQ/K;->a:LR/E0;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v10, :cond_29

    sget-object v9, LQ/H;->I:LQ/H;

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    move-object v15, v9

    check-cast v15, LK4/a;

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_2a

    if-ne v11, v10, :cond_2b

    :cond_2a
    invoke-static/range {p3 .. p3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v11, Lv0/Y;

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v12

    sget-object v13, LQ/E;->J:LQ/E;

    if-ne v9, v12, :cond_2d

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v13, :cond_2d

    invoke-virtual {v2}, LR/x0;->g()Z

    move-result v9

    if-eqz v9, :cond_2c

    invoke-interface {v11, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_10

    :cond_2c
    sget-object v9, LQ/P;->b:LQ/P;

    invoke-interface {v11, v9}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_10

    :cond_2d
    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v13, :cond_2e

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LQ/P;

    invoke-virtual {v9, v4}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v9

    invoke-interface {v11, v9}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_2e
    :goto_10
    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, LQ/P;

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_2f

    if-ne v11, v10, :cond_30

    :cond_2f
    invoke-static/range {p4 .. p4}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_30
    check-cast v11, Lv0/Y;

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v14

    if-ne v9, v14, :cond_32

    invoke-virtual {v7}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v13, :cond_32

    invoke-virtual {v2}, LR/x0;->g()Z

    move-result v7

    if-eqz v7, :cond_31

    invoke-interface {v11, v5}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_11

    :cond_31
    sget-object v7, LQ/Q;->b:LQ/Q;

    invoke-interface {v11, v7}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_11

    :cond_32
    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v13, :cond_33

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LQ/Q;

    invoke-virtual {v7, v5}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v7

    invoke-interface {v11, v7}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_33
    :goto_11
    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LQ/Q;

    iget-object v8, v12, LQ/P;->a:LQ/c0;

    iget-object v9, v8, LQ/c0;->b:LQ/a0;

    if-nez v9, :cond_35

    iget-object v9, v7, LQ/Q;->a:LQ/c0;

    iget-object v9, v9, LQ/c0;->b:LQ/a0;

    if-eqz v9, :cond_34

    goto :goto_12

    :cond_34
    const/4 v9, 0x0

    goto :goto_13

    :cond_35
    :goto_12
    const/4 v9, 0x1

    :goto_13
    iget-object v8, v8, LQ/c0;->c:LQ/A;

    if-nez v8, :cond_37

    iget-object v8, v7, LQ/Q;->a:LQ/c0;

    iget-object v8, v8, LQ/c0;->c:LQ/A;

    if-eqz v8, :cond_36

    goto :goto_14

    :cond_36
    const/4 v14, 0x0

    goto :goto_15

    :cond_37
    :goto_14
    const/4 v14, 0x1

    :goto_15
    sget-object v19, LR/d;->p:LR/E0;

    if-eqz v9, :cond_39

    const v8, 0x7fa35c5

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_38

    const-string v8, "Built-in slide"

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_38
    move-object v11, v8

    check-cast v11, Ljava/lang/String;

    const/16 v13, 0x180

    const/16 v20, 0x0

    move-object v8, v2

    move-object/from16 v9, v19

    move-object/from16 v29, v10

    move-object v10, v11

    move-object/from16 v11, p7

    move-object v1, v12

    move v12, v13

    const/4 v4, 0x1

    move/from16 v13, v20

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    move-object/from16 v17, v8

    goto :goto_16

    :cond_39
    move-object/from16 v29, v10

    move-object v1, v12

    const/4 v4, 0x1

    const/4 v9, 0x0

    const v8, 0x7fbd310

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/16 v17, 0x0

    :goto_16
    if-eqz v14, :cond_3b

    const v8, 0x7fd399f

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    sget-object v9, LR/d;->q:LR/E0;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v13, v29

    if-ne v8, v13, :cond_3a

    const-string v8, "Built-in shrink/expand"

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3a
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    const/16 v12, 0x180

    const/16 v20, 0x0

    move-object v8, v2

    move-object/from16 v11, p7

    move-object v4, v13

    move/from16 v13, v20

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    move-object/from16 v27, v8

    goto :goto_17

    :cond_3b
    move-object/from16 v4, v29

    const/4 v9, 0x0

    const v8, 0x7feea87

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/16 v27, 0x0

    :goto_17
    if-eqz v14, :cond_3d

    const v8, 0x8000a21

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v4, :cond_3c

    const-string v8, "Built-in InterruptionHandlingOffset"

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3c
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    const/16 v12, 0x180

    const/4 v13, 0x0

    move-object v8, v2

    move-object/from16 v9, v19

    move-object/from16 v11, p7

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    move-object/from16 v19, v8

    goto :goto_18

    :cond_3d
    const/4 v9, 0x0

    const v8, 0x802a3c7

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/16 v19, 0x0

    :goto_18
    iget-object v8, v1, LQ/P;->a:LQ/c0;

    iget-object v9, v8, LQ/c0;->c:LQ/A;

    if-eqz v9, :cond_3e

    iget-boolean v9, v9, LQ/A;->d:Z

    if-nez v9, :cond_3e

    goto :goto_19

    :cond_3e
    iget-object v9, v7, LQ/Q;->a:LQ/c0;

    iget-object v9, v9, LQ/c0;->c:LQ/A;

    if-eqz v9, :cond_3f

    iget-boolean v9, v9, LQ/A;->d:Z

    if-nez v9, :cond_3f

    goto :goto_19

    :cond_3f
    if-nez v14, :cond_40

    :goto_19
    const/4 v14, 0x1

    goto :goto_1a

    :cond_40
    const/4 v14, 0x0

    :goto_1a
    iget-object v9, v8, LQ/c0;->a:LQ/S;

    if-nez v9, :cond_42

    iget-object v9, v7, LQ/Q;->a:LQ/c0;

    iget-object v9, v9, LQ/c0;->a:LQ/S;

    if-eqz v9, :cond_41

    goto :goto_1b

    :cond_41
    const/4 v13, 0x0

    goto :goto_1c

    :cond_42
    :goto_1b
    const/4 v13, 0x1

    :goto_1c
    iget-object v8, v8, LQ/c0;->d:LQ/X;

    if-nez v8, :cond_44

    iget-object v8, v7, LQ/Q;->a:LQ/c0;

    iget-object v8, v8, LQ/c0;->d:LQ/X;

    if-eqz v8, :cond_43

    goto :goto_1d

    :cond_43
    const/16 v20, 0x0

    goto :goto_1e

    :cond_44
    :goto_1d
    const/16 v20, 0x1

    :goto_1e
    sget-object v21, LR/d;->j:LR/E0;

    if-eqz v13, :cond_46

    const v8, -0x29f40b7d

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v4, :cond_45

    const-string v8, "Built-in alpha"

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_45
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    const/16 v12, 0x180

    const/4 v13, 0x0

    move-object v8, v2

    move-object/from16 v9, v21

    move-object/from16 v11, p7

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    move-object v13, v8

    goto :goto_1f

    :cond_46
    const/4 v9, 0x0

    const v8, -0x29f17598

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/4 v13, 0x0

    :goto_1f
    if-eqz v20, :cond_48

    const v8, -0x29f06d5d

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v4, :cond_47

    const-string v8, "Built-in scale"

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_47
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    const/16 v12, 0x180

    const/16 v22, 0x0

    move-object v8, v2

    move-object/from16 v9, v21

    move-object/from16 v11, p7

    move-object v5, v13

    move/from16 v13, v22

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    move-object v13, v8

    goto :goto_20

    :cond_48
    move-object v5, v13

    const/4 v9, 0x0

    const v8, -0x29edd778

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/4 v13, 0x0

    :goto_20
    if-eqz v20, :cond_49

    const v8, -0x29eca820

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    sget-object v9, LQ/K;->a:LR/E0;

    const-string v10, "TransformOriginInterruptionHandling"

    const/16 v12, 0x180

    const/16 v18, 0x0

    move-object v8, v2

    move-object/from16 v11, p7

    move-object v6, v13

    move/from16 v13, v18

    invoke-static/range {v8 .. v13}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    goto :goto_21

    :cond_49
    move-object v6, v13

    const/4 v9, 0x0

    const v8, -0x29ea06f8

    invoke-virtual {v0, v8}, Lv0/r;->Z(I)V

    invoke-virtual {v0, v9}, Lv0/r;->p(Z)V

    const/4 v8, 0x0

    :goto_21
    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual {v0, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_4a

    if-ne v10, v4, :cond_4b

    :cond_4a
    new-instance v10, LQ/F;

    move-object/from16 v20, v10

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v23, v2

    move-object/from16 v24, v1

    move-object/from16 v25, v7

    move-object/from16 v26, v8

    invoke-direct/range {v20 .. v26}, LQ/F;-><init>(LR/r0;LR/r0;LR/x0;LQ/P;LQ/Q;LR/r0;)V

    invoke-virtual {v0, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4b
    move-object/from16 v28, v10

    check-cast v28, LQ/F;

    sget-object v5, LH0/n;->a:LH0/n;

    invoke-virtual {v0, v14}, Lv0/r;->g(Z)Z

    move-result v6

    invoke-virtual {v0, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_4c

    if-ne v8, v4, :cond_4d

    :cond_4c
    new-instance v8, LQ/I;

    const/4 v6, 0x0

    invoke-direct {v8, v6, v15, v14}, LQ/I;-><init>(ILjava/lang/Object;Z)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4d
    check-cast v8, LK4/c;

    invoke-static {v5, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    new-instance v8, Landroidx/compose/animation/EnterExitTransitionElement;

    move-object/from16 v20, v8

    move-object/from16 v21, v2

    move-object/from16 v22, v27

    move-object/from16 v23, v19

    move-object/from16 v24, v17

    move-object/from16 v25, v1

    move-object/from16 v26, v7

    move-object/from16 v27, v15

    invoke-direct/range {v20 .. v28}, Landroidx/compose/animation/EnterExitTransitionElement;-><init>(LR/x0;LR/r0;LR/r0;LR/r0;LQ/P;LQ/Q;LK4/a;LQ/F;)V

    invoke-interface {v6, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    const v2, -0x715e89

    invoke-virtual {v0, v2}, Lv0/r;->Z(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    invoke-interface {v1, v5}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    move-object/from16 v5, p2

    invoke-interface {v5, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_4e

    new-instance v2, LQ/r;

    invoke-direct {v2, v3}, LQ/r;-><init>(LQ/y;)V

    invoke-virtual {v0, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4e
    check-cast v2, LQ/r;

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_4f

    invoke-virtual {v0, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_22

    :cond_4f
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_22
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v6, v0, Lv0/r;->S:Z

    if-nez v6, :cond_50

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_51

    :cond_50
    invoke-static {v4, v0, v4, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_51
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v1, v16, 0x12

    and-int/lit8 v1, v1, 0x70

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v7, p6

    invoke-virtual {v7, v3, v0, v1}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    :goto_23
    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_24

    :cond_52
    move-object v5, v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_24
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_53

    new-instance v10, LQ/s;

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LQ/s;-><init>(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;I)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_53
    return-void
.end method

.method public static final b(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;I)V
    .locals 16

    move-object/from16 v8, p6

    move/from16 v9, p7

    const v0, 0xdf36d93

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x30

    move/from16 v10, p0

    if-nez v0, :cond_1

    invoke-virtual {v8, v10}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    or-int/2addr v0, v9

    goto :goto_1

    :cond_1
    move v0, v9

    :goto_1
    or-int/lit16 v0, v0, 0x180

    and-int/lit16 v1, v9, 0xc00

    move-object/from16 v11, p2

    if-nez v1, :cond_3

    invoke-virtual {v8, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x800

    goto :goto_2

    :cond_2
    const/16 v1, 0x400

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v9, 0x6000

    move-object/from16 v12, p3

    if-nez v1, :cond_5

    invoke-virtual {v8, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x4000

    goto :goto_3

    :cond_4
    const/16 v1, 0x2000

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    const/high16 v1, 0x30000

    or-int/2addr v0, v1

    const/high16 v1, 0x180000

    and-int/2addr v1, v9

    move-object/from16 v13, p5

    if-nez v1, :cond_7

    invoke-virtual {v8, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/high16 v1, 0x100000

    goto :goto_4

    :cond_6
    const/high16 v1, 0x80000

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    const v1, 0x92491

    and-int/2addr v1, v0

    const v2, 0x92490

    if-eq v1, v2, :cond_8

    const/4 v1, 0x1

    goto :goto_5

    :cond_8
    const/4 v1, 0x0

    :goto_5
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v8, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v14, LH0/n;->a:LH0/n;

    invoke-static/range {p0 .. p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    shr-int/lit8 v2, v0, 0x3

    and-int/lit8 v3, v2, 0xe

    shr-int/lit8 v4, v0, 0xc

    and-int/lit8 v4, v4, 0x70

    or-int/2addr v3, v4

    const-string v15, "AnimatedVisibility"

    invoke-static {v1, v15, v8, v3}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_9

    sget-object v3, LQ/c;->L:LQ/c;

    invoke-virtual {v8, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v3, LK4/c;

    and-int/lit16 v4, v0, 0x380

    or-int/lit8 v4, v4, 0x30

    and-int/lit16 v5, v0, 0x1c00

    or-int/2addr v4, v5

    const v5, 0xe000

    and-int/2addr v0, v5

    or-int/2addr v0, v4

    const/high16 v4, 0x70000

    and-int/2addr v2, v4

    or-int v7, v0, v2

    move-object v0, v1

    move-object v1, v3

    move-object v2, v14

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v7}, Landroidx/compose/animation/b;->e(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LD0/g;Lv0/r;I)V

    move-object v2, v14

    move-object v5, v15

    goto :goto_6

    :cond_a
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    :goto_6
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_b

    new-instance v14, LQ/v;

    move-object v0, v14

    move/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LQ/v;-><init>(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;I)V

    iput-object v14, v8, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V
    .locals 17

    move-object/from16 v8, p6

    move/from16 v9, p7

    const v0, -0x5659dfc5

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x6

    move/from16 v10, p0

    if-nez v0, :cond_1

    invoke-virtual {v8, v10}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v9

    goto :goto_1

    :cond_1
    move v0, v9

    :goto_1
    and-int/lit8 v1, p8, 0x2

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x30

    :cond_2
    move-object/from16 v2, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v2, v9, 0x30

    if-nez v2, :cond_2

    move-object/from16 v2, p1

    invoke-virtual {v8, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x20

    goto :goto_2

    :cond_4
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :goto_3
    and-int/lit16 v3, v9, 0x180

    move-object/from16 v11, p2

    if-nez v3, :cond_6

    invoke-virtual {v8, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x100

    goto :goto_4

    :cond_5
    const/16 v3, 0x80

    :goto_4
    or-int/2addr v0, v3

    :cond_6
    and-int/lit16 v3, v9, 0xc00

    move-object/from16 v12, p3

    if-nez v3, :cond_8

    invoke-virtual {v8, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/16 v3, 0x800

    goto :goto_5

    :cond_7
    const/16 v3, 0x400

    :goto_5
    or-int/2addr v0, v3

    :cond_8
    or-int/lit16 v0, v0, 0x6000

    const/high16 v3, 0x30000

    and-int/2addr v3, v9

    move-object/from16 v13, p5

    if-nez v3, :cond_a

    invoke-virtual {v8, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/high16 v3, 0x20000

    goto :goto_6

    :cond_9
    const/high16 v3, 0x10000

    :goto_6
    or-int/2addr v0, v3

    :cond_a
    const v3, 0x12493

    and-int/2addr v3, v0

    const v4, 0x12492

    if-eq v3, v4, :cond_b

    const/4 v3, 0x1

    goto :goto_7

    :cond_b
    const/4 v3, 0x0

    :goto_7
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {v8, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_e

    if-eqz v1, :cond_c

    sget-object v1, LH0/n;->a:LH0/n;

    move-object v14, v1

    goto :goto_8

    :cond_c
    move-object v14, v2

    :goto_8
    invoke-static/range {p0 .. p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    and-int/lit8 v2, v0, 0xe

    shr-int/lit8 v3, v0, 0x9

    and-int/lit8 v3, v3, 0x70

    or-int/2addr v2, v3

    const-string v15, "AnimatedVisibility"

    invoke-static {v1, v15, v8, v2}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_d

    sget-object v2, LQ/c;->K:LQ/c;

    invoke-virtual {v8, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v2, LK4/c;

    shl-int/lit8 v3, v0, 0x3

    and-int/lit16 v4, v3, 0x380

    or-int/lit8 v4, v4, 0x30

    and-int/lit16 v5, v3, 0x1c00

    or-int/2addr v4, v5

    const v5, 0xe000

    and-int/2addr v3, v5

    or-int/2addr v3, v4

    const/high16 v4, 0x70000

    and-int/2addr v0, v4

    or-int v7, v3, v0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v14

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v7}, Landroidx/compose/animation/b;->e(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LD0/g;Lv0/r;I)V

    move-object v2, v14

    move-object v5, v15

    goto :goto_9

    :cond_e
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    move-object/from16 v5, p4

    :goto_9
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v14

    if-eqz v14, :cond_f

    new-instance v15, LQ/u;

    const/16 v16, 0x0

    move-object v0, v15

    move/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, v16

    invoke-direct/range {v0 .. v9}, LQ/u;-><init>(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;III)V

    iput-object v15, v14, Lv0/p0;->d:LK4/e;

    :cond_f
    return-void
.end method

.method public static final d(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V
    .locals 16

    move-object/from16 v8, p6

    move/from16 v9, p7

    const v0, 0x6b47faab

    invoke-virtual {v8, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x30

    move/from16 v10, p0

    if-nez v0, :cond_1

    invoke-virtual {v8, v10}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    goto :goto_0

    :cond_0
    const/16 v0, 0x10

    :goto_0
    or-int/2addr v0, v9

    goto :goto_1

    :cond_1
    move v0, v9

    :goto_1
    or-int/lit16 v1, v0, 0x180

    and-int/lit8 v2, p8, 0x4

    if-eqz v2, :cond_3

    or-int/lit16 v1, v0, 0xd80

    :cond_2
    move-object/from16 v0, p2

    goto :goto_3

    :cond_3
    and-int/lit16 v0, v9, 0xc00

    if-nez v0, :cond_2

    move-object/from16 v0, p2

    invoke-virtual {v8, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x800

    goto :goto_2

    :cond_4
    const/16 v3, 0x400

    :goto_2
    or-int/2addr v1, v3

    :goto_3
    and-int/lit16 v3, v9, 0x6000

    move-object/from16 v11, p3

    if-nez v3, :cond_6

    invoke-virtual {v8, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/16 v3, 0x4000

    goto :goto_4

    :cond_5
    const/16 v3, 0x2000

    :goto_4
    or-int/2addr v1, v3

    :cond_6
    const/high16 v3, 0x30000

    or-int/2addr v1, v3

    const/high16 v3, 0x180000

    and-int/2addr v3, v9

    move-object/from16 v12, p5

    if-nez v3, :cond_8

    invoke-virtual {v8, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/high16 v3, 0x100000

    goto :goto_5

    :cond_7
    const/high16 v3, 0x80000

    :goto_5
    or-int/2addr v1, v3

    :cond_8
    const v3, 0x92491

    and-int/2addr v3, v1

    const v4, 0x92490

    if-eq v3, v4, :cond_9

    const/4 v3, 0x1

    goto :goto_6

    :cond_9
    const/4 v3, 0x0

    :goto_6
    and-int/lit8 v4, v1, 0x1

    invoke-virtual {v8, v4, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_c

    sget-object v13, LH0/n;->a:LH0/n;

    if-eqz v2, :cond_a

    const/4 v0, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v2}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v2

    const/16 v3, 0xf

    invoke-static {v0, v3}, LQ/K;->b(LR/i0;I)LQ/P;

    move-result-object v0

    invoke-virtual {v2, v0}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v0

    :cond_a
    move-object v14, v0

    invoke-static/range {p0 .. p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    shr-int/lit8 v2, v1, 0x3

    and-int/lit8 v3, v2, 0xe

    shr-int/lit8 v4, v1, 0xc

    and-int/lit8 v4, v4, 0x70

    or-int/2addr v3, v4

    const-string v15, "AnimatedVisibility"

    invoke-static {v0, v15, v8, v3}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v0

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_b

    sget-object v3, LQ/c;->M:LQ/c;

    invoke-virtual {v8, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v3, LK4/c;

    and-int/lit16 v4, v1, 0x380

    or-int/lit8 v4, v4, 0x30

    and-int/lit16 v5, v1, 0x1c00

    or-int/2addr v4, v5

    const v5, 0xe000

    and-int/2addr v1, v5

    or-int/2addr v1, v4

    const/high16 v4, 0x70000

    and-int/2addr v2, v4

    or-int v7, v1, v2

    move-object v1, v3

    move-object v2, v13

    move-object v3, v14

    move-object/from16 v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-static/range {v0 .. v7}, Landroidx/compose/animation/b;->e(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LD0/g;Lv0/r;I)V

    move-object v2, v13

    move-object v3, v14

    move-object v5, v15

    goto :goto_7

    :cond_c
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    move-object v3, v0

    :goto_7
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_d

    new-instance v14, LQ/u;

    const/4 v15, 0x1

    move-object v0, v14

    move/from16 v1, p0

    move-object/from16 v4, p3

    move-object/from16 v6, p5

    move/from16 v7, p7

    move/from16 v8, p8

    move v9, v15

    invoke-direct/range {v0 .. v9}, LQ/u;-><init>(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;III)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method

.method public static final e(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LD0/g;Lv0/r;I)V
    .locals 17

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p6

    move/from16 v13, p7

    const v0, 0x65b46798

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v12, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v13

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    and-int/lit8 v2, v13, 0x30

    const/16 v3, 0x20

    if-nez v2, :cond_3

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v13, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v12, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v13, 0xc00

    move-object/from16 v14, p3

    if-nez v2, :cond_7

    invoke-virtual {v12, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x800

    goto :goto_4

    :cond_6
    const/16 v2, 0x400

    :goto_4
    or-int/2addr v0, v2

    :cond_7
    and-int/lit16 v2, v13, 0x6000

    move-object/from16 v15, p4

    if-nez v2, :cond_9

    invoke-virtual {v12, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x4000

    goto :goto_5

    :cond_8
    const/16 v2, 0x2000

    :goto_5
    or-int/2addr v0, v2

    :cond_9
    const/high16 v2, 0x30000

    and-int v4, v13, v2

    move-object/from16 v8, p5

    if-nez v4, :cond_b

    invoke-virtual {v12, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v4, 0x10000

    :goto_6
    or-int/2addr v0, v4

    :cond_b
    const v4, 0x12493

    and-int/2addr v4, v0

    const/4 v5, 0x1

    const v6, 0x12492

    const/4 v7, 0x0

    if-eq v4, v6, :cond_c

    move v4, v5

    goto :goto_7

    :cond_c
    move v4, v7

    :goto_7
    and-int/lit8 v6, v0, 0x1

    invoke-virtual {v12, v6, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_12

    and-int/lit8 v4, v0, 0x70

    if-ne v4, v3, :cond_d

    move v3, v5

    goto :goto_8

    :cond_d
    move v3, v7

    :goto_8
    and-int/lit8 v6, v0, 0xe

    if-ne v6, v1, :cond_e

    goto :goto_9

    :cond_e
    move v5, v7

    :goto_9
    or-int v1, v3, v5

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v1, :cond_f

    if-ne v3, v5, :cond_10

    :cond_f
    new-instance v3, LQ/w;

    invoke-direct {v3, v10, v9}, LQ/w;-><init>(LK4/c;LR/x0;)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v3, LK4/f;

    invoke-static {v11, v3}, Landroidx/compose/ui/layout/a;->a(LH0/q;LK4/f;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_11

    sget-object v1, LQ/i;->K:LQ/i;

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_11
    move-object v5, v1

    check-cast v5, LK4/e;

    or-int v1, v6, v2

    or-int/2addr v1, v4

    and-int/lit16 v2, v0, 0x1c00

    or-int/2addr v1, v2

    const v2, 0xe000

    and-int/2addr v2, v0

    or-int/2addr v1, v2

    const/high16 v2, 0x1c00000

    shl-int/lit8 v0, v0, 0x6

    and-int/2addr v0, v2

    or-int v16, v1, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v3

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, v16

    invoke-static/range {v0 .. v8}, Landroidx/compose/animation/b;->a(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LK4/e;LD0/g;Lv0/r;I)V

    goto :goto_a

    :cond_12
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_a
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_13

    new-instance v12, LQ/h;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LQ/h;-><init>(LR/x0;LK4/c;LH0/q;LQ/P;LQ/Q;LD0/g;I)V

    iput-object v12, v8, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method

.method public static final f(LR/x0;LK4/c;Ljava/lang/Object;Lv0/r;)LQ/E;
    .locals 6

    const/4 v0, 0x0

    const v1, -0x192ea059

    const/4 v2, 0x0

    invoke-virtual {p3, p0, v1, v0, v2}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {p0}, LR/x0;->g()Z

    move-result v0

    sget-object v1, LQ/E;->I:LQ/E;

    sget-object v3, LQ/E;->K:LQ/E;

    sget-object v4, LQ/E;->J:LQ/E;

    iget-object p0, p0, LR/x0;->a:LG0/a;

    if-eqz v0, :cond_1

    const v0, -0xca519e1

    invoke-virtual {p3, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p3, v2}, Lv0/r;->p(Z)V

    invoke-interface {p1, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    move-object v1, v4

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, LG0/a;->o()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_6

    move-object v1, v3

    goto :goto_1

    :cond_1
    const v0, -0xca0eb0c

    invoke-virtual {p3, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v0, v5, :cond_2

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p3, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v0, Lv0/Y;

    invoke-virtual {p0}, LG0/a;->o()Ljava/lang/Object;

    move-result-object p0

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, p0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_3
    invoke-interface {p1, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_4

    move-object v1, v4

    goto :goto_0

    :cond_4
    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_5

    move-object v1, v3

    :cond_5
    :goto_0
    invoke-virtual {p3, v2}, Lv0/r;->p(Z)V

    :cond_6
    :goto_1
    invoke-virtual {p3, v2}, Lv0/r;->p(Z)V

    return-object v1
.end method
