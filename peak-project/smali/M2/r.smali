.class public abstract LM2/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget-object v0, Le0/g;->a:Le0/f;

    const/high16 v0, 0x33000000

    invoke-static {v0}, LO0/q;->c(I)J

    const-wide v0, 0xff212124L

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LM2/r;->a:J

    return-void
.end method

.method public static final a(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;LD0/g;Lv0/r;II)V
    .locals 21

    move-object/from16 v14, p0

    move-object/from16 v15, p2

    move-object/from16 v13, p6

    move-object/from16 v12, p7

    move-object/from16 v11, p8

    move-object/from16 v10, p10

    move/from16 v9, p11

    move/from16 v8, p12

    const-string v0, "backdrop"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pillOrigin"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "bubbleX"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "jelly"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "grow"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x7134d6f

    invoke-virtual {v10, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v9, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v10, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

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
    and-int/lit8 v3, v9, 0x30

    move-object/from16 v7, p1

    if-nez v3, :cond_3

    invoke-virtual {v10, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v0, v3

    :cond_3
    and-int/lit16 v3, v9, 0x180

    const/16 v16, 0x100

    if-nez v3, :cond_5

    invoke-virtual {v10, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    move/from16 v3, v16

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int/2addr v0, v3

    :cond_5
    and-int/lit16 v3, v9, 0xc00

    if-nez v3, :cond_7

    move-wide/from16 v2, p3

    invoke-virtual {v10, v2, v3}, Lv0/r;->e(J)Z

    move-result v18

    if-eqz v18, :cond_6

    const/16 v18, 0x800

    goto :goto_4

    :cond_6
    const/16 v18, 0x400

    :goto_4
    or-int v0, v0, v18

    goto :goto_5

    :cond_7
    move-wide/from16 v2, p3

    :goto_5
    and-int/lit16 v1, v9, 0x6000

    if-nez v1, :cond_9

    move/from16 v1, p5

    invoke-virtual {v10, v1}, Lv0/r;->c(F)Z

    move-result v19

    if-eqz v19, :cond_8

    const/16 v19, 0x4000

    goto :goto_6

    :cond_8
    const/16 v19, 0x2000

    :goto_6
    or-int v0, v0, v19

    goto :goto_7

    :cond_9
    move/from16 v1, p5

    :goto_7
    const/high16 v19, 0x30000

    and-int v19, v9, v19

    if-nez v19, :cond_b

    const/high16 v4, 0x42740000    # 61.0f

    invoke-virtual {v10, v4}, Lv0/r;->c(F)Z

    move-result v4

    if-eqz v4, :cond_a

    const/high16 v4, 0x20000

    goto :goto_8

    :cond_a
    const/high16 v4, 0x10000

    :goto_8
    or-int/2addr v0, v4

    :cond_b
    const/high16 v4, 0x180000

    and-int/2addr v4, v9

    const/high16 v6, 0x42c00000    # 96.0f

    if-nez v4, :cond_d

    invoke-virtual {v10, v6}, Lv0/r;->c(F)Z

    move-result v4

    if-eqz v4, :cond_c

    const/high16 v4, 0x100000

    goto :goto_9

    :cond_c
    const/high16 v4, 0x80000

    :goto_9
    or-int/2addr v0, v4

    :cond_d
    const/high16 v4, 0xc00000

    and-int/2addr v4, v9

    const/high16 v5, 0x42540000    # 53.0f

    if-nez v4, :cond_f

    invoke-virtual {v10, v5}, Lv0/r;->c(F)Z

    move-result v4

    if-eqz v4, :cond_e

    const/high16 v4, 0x800000

    goto :goto_a

    :cond_e
    const/high16 v4, 0x400000

    :goto_a
    or-int/2addr v0, v4

    :cond_f
    const/high16 v4, 0x6000000

    and-int/2addr v4, v9

    if-nez v4, :cond_11

    const/high16 v4, 0x40800000    # 4.0f

    invoke-virtual {v10, v4}, Lv0/r;->c(F)Z

    move-result v4

    if-eqz v4, :cond_10

    const/high16 v4, 0x4000000

    goto :goto_b

    :cond_10
    const/high16 v4, 0x2000000

    :goto_b
    or-int/2addr v0, v4

    :cond_11
    const/high16 v4, 0x30000000

    and-int/2addr v4, v9

    if-nez v4, :cond_13

    invoke-virtual {v10, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    const/high16 v4, 0x20000000

    goto :goto_c

    :cond_12
    const/high16 v4, 0x10000000

    :goto_c
    or-int/2addr v0, v4

    :cond_13
    and-int/lit8 v4, v8, 0x6

    if-nez v4, :cond_15

    invoke-virtual {v10, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_14

    const/16 v18, 0x4

    goto :goto_d

    :cond_14
    const/16 v18, 0x2

    :goto_d
    or-int v4, v8, v18

    goto :goto_e

    :cond_15
    move v4, v8

    :goto_e
    and-int/lit8 v18, v8, 0x30

    if-nez v18, :cond_17

    invoke-virtual {v10, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_16

    const/16 v19, 0x20

    goto :goto_f

    :cond_16
    const/16 v19, 0x10

    :goto_f
    or-int v4, v4, v19

    :cond_17
    and-int/lit16 v6, v8, 0x180

    if-nez v6, :cond_19

    move-object/from16 v6, p9

    invoke-virtual {v10, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_18

    move/from16 v20, v16

    goto :goto_10

    :cond_18
    const/16 v20, 0x80

    :goto_10
    or-int v4, v4, v20

    goto :goto_11

    :cond_19
    move-object/from16 v6, p9

    :goto_11
    const v16, 0x12492493

    and-int v5, v0, v16

    const/16 v16, 0x1

    const v1, 0x12492492

    if-ne v5, v1, :cond_1b

    and-int/lit16 v1, v4, 0x93

    const/16 v5, 0x92

    if-eq v1, v5, :cond_1a

    goto :goto_12

    :cond_1a
    const/4 v1, 0x0

    goto :goto_13

    :cond_1b
    :goto_12
    move/from16 v1, v16

    :goto_13
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {v10, v5, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v1, v5, :cond_1c

    new-instance v1, LM2/f;

    const/4 v14, 0x0

    invoke-direct {v1, v11, v14}, LM2/f;-><init>(LK4/a;I)V

    invoke-static {v1}, Lv0/b;->m(LK4/a;)Lv0/E;

    move-result-object v1

    invoke-virtual {v10, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    check-cast v1, Lv0/T0;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v5, :cond_1d

    sget-object v14, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v14}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v14

    invoke-virtual {v10, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v14, Lv0/Y;

    sget-object v2, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_1e

    new-instance v3, LM2/o;

    const/4 v6, 0x0

    invoke-direct {v3, v14, v6}, LM2/o;-><init>(Lv0/Y;LB4/d;)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v3, LK4/e;

    invoke-static {v3, v2, v10}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const v3, -0x5f71aa4f

    if-nez v2, :cond_20

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1f

    goto :goto_14

    :cond_1f
    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Lv0/r;->p(Z)V

    move-object v14, v10

    goto/16 :goto_1b

    :cond_20
    :goto_14
    const v2, -0x5f31dc37

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    sget-object v2, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v10, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/c;

    invoke-interface {v2}, LD1/c;->j()F

    move-result v2

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_29

    const v1, 0x708ad6df

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    sget-object v1, LH0/n;->a:LH0/n;

    const/high16 v3, 0xe000000

    and-int/2addr v3, v0

    const/high16 v6, 0x4000000

    if-ne v3, v6, :cond_21

    move/from16 v3, v16

    goto :goto_15

    :cond_21
    const/4 v3, 0x0

    :goto_15
    const/high16 v6, 0x70000000

    and-int/2addr v6, v0

    const/high16 v7, 0x20000000

    if-ne v6, v7, :cond_22

    move/from16 v6, v16

    goto :goto_16

    :cond_22
    const/4 v6, 0x0

    :goto_16
    or-int/2addr v3, v6

    invoke-virtual {v10, v2}, Lv0/r;->c(F)Z

    move-result v6

    or-int/2addr v3, v6

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_23

    if-ne v6, v5, :cond_24

    :cond_23
    new-instance v6, LM2/g;

    const/4 v3, 0x0

    invoke-direct {v6, v13, v2, v3}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v6, LK4/c;

    invoke-static {v1, v6}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/high16 v3, 0x42c00000    # 96.0f

    const/high16 v6, 0x42540000    # 53.0f

    invoke-static {v1, v3, v6}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v1

    and-int/lit8 v3, v4, 0x70

    const/16 v6, 0x20

    if-ne v3, v6, :cond_25

    move/from16 v3, v16

    goto :goto_17

    :cond_25
    const/4 v3, 0x0

    :goto_17
    and-int/lit8 v6, v4, 0xe

    const/4 v7, 0x4

    if-ne v6, v7, :cond_26

    goto :goto_18

    :cond_26
    const/16 v16, 0x0

    :goto_18
    or-int v3, v3, v16

    invoke-virtual {v10, v2}, Lv0/r;->c(F)Z

    move-result v6

    or-int/2addr v3, v6

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v3, :cond_27

    if-ne v6, v5, :cond_28

    :cond_27
    new-instance v6, LM2/h;

    const/4 v3, 0x0

    invoke-direct {v6, v11, v12, v2, v3}, LM2/h;-><init>(LK4/a;LK4/a;FI)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    check-cast v6, LK4/c;

    invoke-static {v1, v6}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v10, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    :goto_19
    invoke-virtual {v10, v2}, Lv0/r;->p(Z)V

    goto :goto_1a

    :cond_29
    const/4 v2, 0x0

    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    goto :goto_19

    :goto_1a
    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v14

    const v1, 0x7ffffffe

    and-int v16, v0, v1

    and-int/lit8 v0, v4, 0x7e

    shl-int/lit8 v1, v4, 0x3

    and-int/lit16 v1, v1, 0x1c00

    or-int v17, v0, v1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p3

    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move v9, v14

    move-object v14, v10

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move/from16 v12, v16

    move/from16 v13, v17

    invoke-static/range {v0 .. v13}, LM2/r;->b(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;ZLD0/g;Lv0/r;II)V

    const/4 v0, 0x0

    invoke-virtual {v14, v0}, Lv0/r;->p(Z)V

    goto :goto_1b

    :cond_2a
    move-object v14, v10

    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    :goto_1b
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_2b

    new-instance v14, LM2/i;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v4, p3

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, LM2/i;-><init>(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;LD0/g;II)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_2b
    return-void
.end method

.method public static final b(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;ZLD0/g;Lv0/r;II)V
    .locals 46

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-wide/from16 v5, p3

    move/from16 v7, p5

    move-object/from16 v2, p6

    move-object/from16 v1, p7

    move-object/from16 v15, p8

    move/from16 v14, p9

    move-object/from16 v13, p10

    move-object/from16 v12, p11

    move/from16 v11, p12

    move/from16 v10, p13

    const v0, -0x79311fca

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v11, 0x6

    move-object/from16 v9, p0

    if-nez v0, :cond_1

    invoke-virtual {v12, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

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
    and-int/lit8 v21, v11, 0x30

    const/16 v22, 0x10

    if-nez v21, :cond_3

    invoke-virtual {v12, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v21

    if-eqz v21, :cond_2

    const/16 v21, 0x20

    goto :goto_2

    :cond_2
    move/from16 v21, v22

    :goto_2
    or-int v0, v0, v21

    :cond_3
    and-int/lit16 v8, v11, 0x180

    const/16 v23, 0x80

    if-nez v8, :cond_5

    invoke-virtual {v12, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    const/16 v8, 0x100

    goto :goto_3

    :cond_4
    move/from16 v8, v23

    :goto_3
    or-int/2addr v0, v8

    :cond_5
    and-int/lit16 v8, v11, 0xc00

    const/16 v25, 0x400

    if-nez v8, :cond_7

    invoke-virtual {v12, v5, v6}, Lv0/r;->e(J)Z

    move-result v8

    if-eqz v8, :cond_6

    const/16 v8, 0x800

    goto :goto_4

    :cond_6
    move/from16 v8, v25

    :goto_4
    or-int/2addr v0, v8

    :cond_7
    and-int/lit16 v8, v11, 0x6000

    if-nez v8, :cond_9

    invoke-virtual {v12, v7}, Lv0/r;->c(F)Z

    move-result v8

    if-eqz v8, :cond_8

    const/16 v8, 0x4000

    goto :goto_5

    :cond_8
    const/16 v8, 0x2000

    :goto_5
    or-int/2addr v0, v8

    :cond_9
    const/high16 v8, 0x30000

    and-int/2addr v8, v11

    const/high16 v5, 0x42740000    # 61.0f

    if-nez v8, :cond_b

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_a

    const/high16 v6, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v6, 0x10000

    :goto_6
    or-int/2addr v0, v6

    :cond_b
    const/high16 v6, 0x180000

    and-int/2addr v6, v11

    const/high16 v8, 0x42c00000    # 96.0f

    if-nez v6, :cond_d

    invoke-virtual {v12, v8}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_c

    const/high16 v6, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v6, 0x80000

    :goto_7
    or-int/2addr v0, v6

    :cond_d
    const/high16 v6, 0xc00000

    and-int/2addr v6, v11

    const/high16 v9, 0x42540000    # 53.0f

    if-nez v6, :cond_f

    invoke-virtual {v12, v9}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_e

    const/high16 v6, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v6, 0x400000

    :goto_8
    or-int/2addr v0, v6

    :cond_f
    const/high16 v6, 0x6000000

    and-int/2addr v6, v11

    if-nez v6, :cond_11

    const/high16 v6, 0x40800000    # 4.0f

    invoke-virtual {v12, v6}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_10

    const/high16 v6, 0x4000000

    goto :goto_9

    :cond_10
    const/high16 v6, 0x2000000

    :goto_9
    or-int/2addr v0, v6

    :cond_11
    const/high16 v6, 0x30000000

    and-int/2addr v6, v11

    if-nez v6, :cond_13

    invoke-virtual {v12, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_12

    const/high16 v6, 0x20000000

    goto :goto_a

    :cond_12
    const/high16 v6, 0x10000000

    :goto_a
    or-int/2addr v0, v6

    :cond_13
    move v6, v0

    and-int/lit8 v0, v10, 0x6

    if-nez v0, :cond_15

    invoke-virtual {v12, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x4

    goto :goto_b

    :cond_14
    const/4 v0, 0x2

    :goto_b
    or-int/2addr v0, v10

    goto :goto_c

    :cond_15
    move v0, v10

    :goto_c
    and-int/lit8 v27, v10, 0x30

    if-nez v27, :cond_17

    invoke-virtual {v12, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v27

    if-eqz v27, :cond_16

    const/16 v22, 0x20

    :cond_16
    or-int v0, v0, v22

    :cond_17
    and-int/lit16 v9, v10, 0x180

    if-nez v9, :cond_19

    invoke-virtual {v12, v14}, Lv0/r;->g(Z)Z

    move-result v9

    if-eqz v9, :cond_18

    const/16 v23, 0x100

    :cond_18
    or-int v0, v0, v23

    :cond_19
    and-int/lit16 v9, v10, 0xc00

    if-nez v9, :cond_1b

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_1a

    const/16 v25, 0x800

    :cond_1a
    or-int v0, v0, v25

    :cond_1b
    move v9, v0

    const v0, 0x12492493

    and-int/2addr v0, v6

    const v8, 0x12492492

    if-ne v0, v8, :cond_1d

    and-int/lit16 v0, v9, 0x493

    const/16 v8, 0x492

    if-eq v0, v8, :cond_1c

    goto :goto_e

    :cond_1c
    const/4 v0, 0x0

    :goto_d
    const/4 v8, 0x1

    goto :goto_f

    :cond_1d
    :goto_e
    const/4 v0, 0x1

    goto :goto_d

    :goto_f
    and-int/lit8 v5, v6, 0x1

    invoke-virtual {v12, v5, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_72

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v12, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v5

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v8, Lv0/n;->a:Lv0/U;

    const/16 v10, 0x21

    const/16 v27, 0x0

    if-ne v0, v8, :cond_20

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v10, :cond_1f

    :try_start_0
    invoke-static {}, LL2/i;->h()V

    invoke-static {}, LL2/i;->b()Landroid/graphics/RuntimeShader;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_10

    :catchall_0
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_10
    instance-of v10, v0, Lx4/h;

    if-eqz v10, :cond_1e

    move-object/from16 v0, v27

    :cond_1e
    invoke-static {v0}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    goto :goto_11

    :cond_1f
    move-object/from16 v0, v27

    :goto_11
    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    invoke-static {v0}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v10

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_23

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v11, 0x21

    if-lt v0, v11, :cond_22

    :try_start_1
    invoke-static {}, LL2/i;->h()V

    invoke-static {}, LL2/i;->b()Landroid/graphics/RuntimeShader;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_12

    :catchall_1
    move-exception v0

    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v0

    :goto_12
    instance-of v11, v0, Lx4/h;

    if-eqz v11, :cond_21

    goto :goto_13

    :cond_21
    move-object/from16 v27, v0

    :goto_13
    invoke-static/range {v27 .. v27}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v27

    :cond_22
    move-object/from16 v0, v27

    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    invoke-static {v0}, LL2/i;->c(Ljava/lang/Object;)Landroid/graphics/RuntimeShader;

    move-result-object v0

    if-eqz v10, :cond_24

    if-eqz v0, :cond_24

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v27

    const/16 v11, 0x20

    shr-long v3, v27, v11

    long-to-int v3, v3

    if-lez v3, :cond_24

    const/4 v3, 0x1

    goto :goto_14

    :cond_24
    const/4 v3, 0x0

    :goto_14
    const/high16 v4, 0x42400000    # 48.0f

    add-float/2addr v4, v7

    sget-object v11, LH0/n;->a:LH0/n;

    const/high16 v27, 0xe000000

    move-object/from16 v28, v0

    and-int v0, v6, v27

    move-object/from16 v27, v10

    const/high16 v10, 0x4000000

    if-ne v0, v10, :cond_25

    const/4 v10, 0x1

    goto :goto_15

    :cond_25
    const/4 v10, 0x0

    :goto_15
    const/high16 v29, 0x70000000

    move/from16 v30, v4

    and-int v4, v6, v29

    move/from16 v29, v6

    const/high16 v6, 0x20000000

    if-ne v4, v6, :cond_26

    const/4 v6, 0x1

    goto :goto_16

    :cond_26
    const/4 v6, 0x0

    :goto_16
    or-int/2addr v6, v10

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v10

    or-int/2addr v6, v10

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v6, :cond_28

    if-ne v10, v8, :cond_27

    goto :goto_17

    :cond_27
    const/4 v6, 0x3

    goto :goto_18

    :cond_28
    :goto_17
    new-instance v10, LM2/g;

    const/4 v6, 0x3

    invoke-direct {v10, v2, v5, v6}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_18
    check-cast v10, LK4/c;

    invoke-static {v11, v10}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v10

    const/high16 v6, 0x42c00000    # 96.0f

    const/high16 v13, 0x42540000    # 53.0f

    invoke-static {v10, v6, v13}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v6

    and-int/lit8 v13, v9, 0x70

    const/16 v10, 0x20

    move/from16 v22, v13

    if-ne v13, v10, :cond_29

    const/4 v10, 0x1

    goto :goto_19

    :cond_29
    const/4 v10, 0x0

    :goto_19
    and-int/lit8 v13, v9, 0xe

    const/4 v7, 0x4

    if-ne v13, v7, :cond_2a

    const/4 v7, 0x1

    goto :goto_1a

    :cond_2a
    const/4 v7, 0x0

    :goto_1a
    or-int/2addr v7, v10

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v10

    or-int/2addr v7, v10

    and-int/lit16 v10, v9, 0x380

    move/from16 v26, v13

    const/16 v13, 0x100

    if-ne v10, v13, :cond_2b

    const/4 v10, 0x1

    goto :goto_1b

    :cond_2b
    const/4 v10, 0x0

    :goto_1b
    or-int/2addr v7, v10

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v7, :cond_2c

    if-ne v10, v8, :cond_2d

    :cond_2c
    new-instance v10, LM2/n;

    invoke-direct {v10, v15, v1, v5, v14}, LM2/n;-><init>(LK4/a;LK4/a;FZ)V

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v10, LK4/c;

    invoke-static {v6, v10}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v6

    sget-object v7, LH0/c;->I:LH0/h;

    const/4 v10, 0x0

    invoke-static {v7, v10}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v13

    iget-wide v14, v12, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v6, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v15, Lg1/k;->f:Lg1/j;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v1, v12, Lv0/r;->S:Z

    if-eqz v1, :cond_2e

    invoke-virtual {v12, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_1c

    :cond_2e
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_1c
    sget-object v1, Lg1/j;->f:Lg1/h;

    invoke-static {v1, v13, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v13, Lg1/j;->e:Lg1/h;

    invoke-static {v13, v14, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v14, Lg1/j;->g:Lg1/h;

    move/from16 v31, v9

    iget-boolean v9, v12, Lv0/r;->S:Z

    if-nez v9, :cond_2f

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    move-object/from16 v32, v13

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v9, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_30

    goto :goto_1d

    :cond_2f
    move-object/from16 v32, v13

    :goto_1d
    invoke-static {v10, v12, v10, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_30
    sget-object v13, Lg1/j;->d:Lg1/h;

    invoke-static {v13, v6, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez v3, :cond_39

    const v3, -0x404a1f63

    invoke-virtual {v12, v3}, Lv0/r;->Z(I)V

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v8, :cond_31

    new-instance v6, LE0/g;

    const/16 v9, 0xb

    invoke-direct {v6, v9}, LE0/g;-><init>(I)V

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_31
    check-cast v6, LK4/c;

    invoke-static {v3, v6}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/4 v6, 0x0

    invoke-static {v3, v12, v6}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-static {v11, v7, v3}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v6

    const/high16 v3, 0x4000000

    if-ne v0, v3, :cond_32

    const/4 v0, 0x1

    :goto_1e
    const/high16 v3, 0x20000000

    goto :goto_1f

    :cond_32
    const/4 v0, 0x0

    goto :goto_1e

    :goto_1f
    if-ne v4, v3, :cond_33

    const/4 v3, 0x1

    goto :goto_20

    :cond_33
    const/4 v3, 0x0

    :goto_20
    or-int/2addr v0, v3

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v0, :cond_34

    if-ne v3, v8, :cond_35

    :cond_34
    new-instance v3, LM2/g;

    const/4 v4, 0x4

    invoke-direct {v3, v2, v5, v4}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_35
    check-cast v3, LK4/c;

    invoke-static {v6, v3}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    move/from16 v6, p5

    const/high16 v3, 0x42740000    # 61.0f

    invoke-static {v0, v6, v3}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {v7, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    iget-wide v9, v12, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v0, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v7, v12, Lv0/r;->S:Z

    if-eqz v7, :cond_36

    invoke-virtual {v12, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_21

    :cond_36
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_21
    invoke-static {v1, v4, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v32

    invoke-static {v10, v5, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v12, Lv0/r;->S:Z

    if-nez v1, :cond_37

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    :cond_37
    invoke-static {v3, v12, v3, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_38
    invoke-static {v13, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v3, 0x9

    shr-int/lit8 v0, v31, 0x9

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v9, p10

    invoke-virtual {v9, v12, v0}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v12, v1}, Lv0/r;->p(Z)V

    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Lv0/r;->p(Z)V

    move-object v3, v8

    move-object v1, v9

    move/from16 v42, v22

    move/from16 v38, v26

    const/4 v2, 0x1

    move v9, v6

    move-object v6, v12

    goto/16 :goto_56

    :cond_39
    move/from16 v6, p5

    move-object/from16 v9, p10

    move-object/from16 v10, v32

    const v3, -0x40415c01

    invoke-virtual {v12, v3}, Lv0/r;->Z(I)V

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    move/from16 v6, v22

    const/16 v9, 0x20

    move/from16 v22, v6

    move/from16 v2, v26

    if-ne v6, v9, :cond_3a

    const/4 v6, 0x4

    const/4 v9, 0x1

    goto :goto_22

    :cond_3a
    const/4 v6, 0x4

    const/4 v9, 0x0

    :goto_22
    if-ne v2, v6, :cond_3b

    const/4 v6, 0x1

    goto :goto_23

    :cond_3b
    const/4 v6, 0x0

    :goto_23
    or-int/2addr v6, v9

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v9

    or-int/2addr v6, v9

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v6, :cond_3d

    if-ne v9, v8, :cond_3c

    goto :goto_24

    :cond_3c
    move-object/from16 v6, p7

    move/from16 v26, v2

    move-object/from16 v32, v8

    move-object/from16 v2, p8

    goto :goto_25

    :cond_3d
    :goto_24
    new-instance v9, LM2/h;

    move-object/from16 v6, p7

    move/from16 v26, v2

    move-object/from16 v32, v8

    const/4 v8, 0x1

    move-object/from16 v2, p8

    invoke-direct {v9, v2, v6, v5, v8}, LM2/h;-><init>(LK4/a;LK4/a;FI)V

    invoke-virtual {v12, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_25
    check-cast v9, LK4/c;

    invoke-static {v3, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/4 v9, 0x0

    invoke-static {v7, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    move-object/from16 v17, v10

    iget-wide v9, v12, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v3, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v2, v12, Lv0/r;->S:Z

    if-eqz v2, :cond_3e

    invoke-virtual {v12, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_26

    :cond_3e
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_26
    invoke-static {v1, v8, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v17

    invoke-static {v2, v10, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v12, Lv0/r;->S:Z

    if-nez v8, :cond_3f

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_40

    :cond_3f
    invoke-static {v9, v12, v9, v14}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_40
    invoke-static {v13, v3, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v3, 0x1

    invoke-static {v11, v7, v3}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v8

    const/high16 v9, 0x4000000

    if-ne v0, v9, :cond_41

    move v9, v3

    :goto_27
    const/high16 v10, 0x20000000

    goto :goto_28

    :cond_41
    const/4 v9, 0x0

    goto :goto_27

    :goto_28
    if-ne v4, v10, :cond_42

    move v10, v3

    goto :goto_29

    :cond_42
    const/4 v10, 0x0

    :goto_29
    or-int/2addr v9, v10

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-nez v9, :cond_44

    move-object/from16 v9, v32

    if-ne v10, v9, :cond_43

    goto :goto_2a

    :cond_43
    move-object/from16 v32, v2

    move-object/from16 v17, v15

    move/from16 v2, v26

    move-object/from16 v15, p6

    goto :goto_2b

    :cond_44
    move-object/from16 v9, v32

    :goto_2a
    new-instance v10, LM2/g;

    const/4 v3, 0x5

    move-object/from16 v32, v2

    move-object/from16 v17, v15

    move/from16 v2, v26

    move-object/from16 v15, p6

    invoke-direct {v10, v15, v5, v3}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_2b
    check-cast v10, LK4/c;

    invoke-static {v8, v10}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/high16 v10, 0x42da0000    # 109.0f

    move/from16 v8, v30

    invoke-static {v3, v8, v10}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v3

    const/high16 v10, 0x4000000

    move-object/from16 v23, v11

    if-ne v0, v10, :cond_45

    const/4 v10, 0x1

    :goto_2c
    const/high16 v11, 0x20000000

    goto :goto_2d

    :cond_45
    const/4 v10, 0x0

    goto :goto_2c

    :goto_2d
    if-ne v4, v11, :cond_46

    const/16 v30, 0x1

    goto :goto_2e

    :cond_46
    const/16 v30, 0x0

    :goto_2e
    or-int v10, v10, v30

    const/high16 v30, 0x380000

    and-int v15, v29, v30

    const/high16 v11, 0x100000

    if-ne v15, v11, :cond_47

    const/4 v11, 0x1

    goto :goto_2f

    :cond_47
    const/4 v11, 0x0

    :goto_2f
    or-int/2addr v10, v11

    invoke-virtual {v12, v5}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v10, v11

    const/high16 v11, 0x1c00000

    and-int v11, v29, v11

    move-object/from16 v33, v13

    const/high16 v13, 0x800000

    if-ne v11, v13, :cond_48

    const/4 v13, 0x1

    goto :goto_30

    :cond_48
    const/4 v13, 0x0

    :goto_30
    or-int/2addr v10, v13

    const/16 v13, 0x20

    move/from16 v45, v22

    move-object/from16 v22, v14

    move/from16 v14, v45

    if-ne v14, v13, :cond_49

    const/16 v24, 0x1

    goto :goto_31

    :cond_49
    const/16 v24, 0x0

    :goto_31
    or-int v10, v10, v24

    const/4 v13, 0x4

    if-ne v2, v13, :cond_4a

    const/16 v20, 0x1

    goto :goto_32

    :cond_4a
    const/16 v20, 0x0

    :goto_32
    or-int v10, v10, v20

    invoke-virtual {v12, v8}, Lv0/r;->c(F)Z

    move-result v20

    or-int v10, v10, v20

    const/high16 v13, 0x42da0000    # 109.0f

    invoke-virtual {v12, v13}, Lv0/r;->c(F)Z

    move-result v26

    or-int v10, v10, v26

    move-object/from16 v13, v27

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v27

    or-int v10, v10, v27

    move/from16 v27, v2

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v10, :cond_4c

    if-ne v2, v9, :cond_4b

    goto :goto_33

    :cond_4b
    move/from16 v30, v8

    move-object/from16 v34, v9

    move/from16 v36, v11

    move/from16 v37, v14

    move/from16 v41, v15

    move-object/from16 v6, v22

    move-object/from16 v35, v23

    move/from16 v38, v27

    move/from16 v16, v31

    move-object/from16 v39, v32

    move-object/from16 v40, v33

    const/16 v18, 0x3

    const/high16 v26, 0x42da0000    # 109.0f

    move-object v15, v12

    move-object/from16 v45, v17

    move/from16 v17, v4

    move-object/from16 v4, v45

    goto :goto_34

    :cond_4c
    :goto_33
    new-instance v2, LM2/j;

    move/from16 v30, v8

    move-object/from16 v34, v9

    const/high16 v9, 0x20000000

    const/4 v10, 0x2

    const/16 v18, 0x3

    move-object v8, v2

    move/from16 v16, v31

    move-object v9, v13

    move v13, v10

    move-object/from16 v19, v32

    const/high16 v26, 0x42da0000    # 109.0f

    move v10, v5

    move/from16 v36, v11

    move-object/from16 v35, v23

    move-object/from16 v11, p6

    move-object/from16 v12, p8

    move/from16 v37, v14

    move-object/from16 v39, v19

    move/from16 v38, v27

    move-object/from16 v40, v33

    move-object/from16 v14, p10

    move-object/from16 v13, p7

    move-object/from16 v6, v22

    move/from16 v14, v30

    move/from16 v41, v15

    move-object/from16 v45, v17

    move/from16 v17, v4

    move-object/from16 v4, v45

    move/from16 v15, v26

    invoke-direct/range {v8 .. v15}, LM2/j;-><init>(Landroid/graphics/RuntimeShader;FLK4/a;LK4/a;LK4/a;FF)V

    move-object/from16 v15, p11

    invoke-virtual {v15, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_34
    check-cast v2, LK4/c;

    invoke-static {v3, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v7, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    iget-wide v9, v15, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v11, v15, Lv0/r;->S:Z

    if-eqz v11, :cond_4d

    invoke-virtual {v15, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_35

    :cond_4d
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_35
    invoke-static {v1, v8, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v14, v39

    invoke-static {v14, v10, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-nez v8, :cond_4f

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4e

    goto :goto_37

    :cond_4e
    :goto_36
    move-object/from16 v13, v40

    goto :goto_38

    :cond_4f
    :goto_37
    invoke-static {v9, v15, v9, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_36

    :goto_38
    invoke-static {v13, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v35

    const/4 v12, 0x1

    invoke-static {v2, v7, v12}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v8

    move/from16 v9, v29

    and-int/lit16 v10, v9, 0x380

    const/16 v11, 0x100

    if-ne v10, v11, :cond_50

    move v10, v12

    goto :goto_39

    :cond_50
    move v10, v3

    :goto_39
    invoke-virtual {v15, v5}, Lv0/r;->c(F)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_52

    move-object/from16 v10, v34

    if-ne v11, v10, :cond_51

    goto :goto_3a

    :cond_51
    move-object/from16 v3, p2

    goto :goto_3b

    :cond_52
    move-object/from16 v10, v34

    :goto_3a
    new-instance v11, LM2/g;

    move-object/from16 v3, p2

    invoke-direct {v11, v3, v5, v12}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v15, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_3b
    check-cast v11, LK4/c;

    invoke-static {v8, v11}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v8

    sget-object v11, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v15, v11}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v12, v19

    check-cast v12, LD1/c;

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v19

    move/from16 v21, v5

    move-object/from16 v22, v6

    const/16 v3, 0x20

    shr-long v5, v19, v3

    long-to-int v5, v5

    invoke-interface {v12, v5}, LD1/c;->L0(I)F

    move-result v5

    invoke-virtual {v15, v11}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LD1/c;

    invoke-virtual/range {p0 .. p0}, LN2/a;->a()J

    move-result-wide v11

    const-wide v19, 0xffffffffL

    and-long v11, v11, v19

    long-to-int v11, v11

    invoke-interface {v6, v11}, LD1/c;->L0(I)F

    move-result v6

    invoke-static {v8, v5, v6}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v5

    sget-object v6, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v10, :cond_53

    sget-object v8, LM2/q;->a:LM2/q;

    invoke-virtual {v15, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_53
    check-cast v8, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v5, v6, v8}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v10, :cond_54

    new-instance v6, LE0/g;

    const/16 v12, 0x9

    invoke-direct {v6, v12}, LE0/g;-><init>(I)V

    invoke-virtual {v15, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_3c

    :cond_54
    const/16 v12, 0x9

    :goto_3c
    check-cast v6, LK4/c;

    sget-object v8, Lo1/l;->a:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v8, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    invoke-direct {v8, v6}, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;-><init>(LK4/c;)V

    invoke-interface {v5, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v7, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    move-object/from16 v40, v13

    iget-wide v12, v15, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v5, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v12, v15, Lv0/r;->S:Z

    if-eqz v12, :cond_55

    invoke-virtual {v15, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_3d

    :cond_55
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_3d
    invoke-static {v1, v8, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14, v11, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-nez v8, :cond_56

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v8, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_57

    :cond_56
    move-object/from16 v13, v22

    goto :goto_3f

    :cond_57
    move-object/from16 v13, v22

    :goto_3e
    move-object/from16 v6, v40

    goto :goto_40

    :goto_3f
    invoke-static {v6, v15, v6, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_3e

    :goto_40
    invoke-static {v6, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v5, v9, 0x3

    and-int/lit8 v5, v5, 0xe

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object/from16 v12, p1

    invoke-virtual {v12, v15, v5}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x1

    invoke-virtual {v15, v5}, Lv0/r;->p(Z)V

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v2, v5, v5}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v8

    move/from16 v11, p5

    const/high16 v5, 0x42740000    # 61.0f

    invoke-static {v8, v11, v5}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v8

    and-int/lit16 v9, v9, 0x1c00

    const/16 v5, 0x800

    if-ne v9, v5, :cond_58

    const/4 v9, 0x1

    goto :goto_41

    :cond_58
    const/4 v9, 0x0

    :goto_41
    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v9, :cond_5a

    if-ne v5, v10, :cond_59

    goto :goto_42

    :cond_59
    move-object/from16 v19, v4

    const/4 v9, 0x0

    move-wide/from16 v3, p3

    goto :goto_43

    :cond_5a
    :goto_42
    new-instance v5, LM2/k;

    move-object/from16 v19, v4

    const/4 v9, 0x0

    move-wide/from16 v3, p3

    invoke-direct {v5, v9, v3, v4}, LM2/k;-><init>(IJ)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_43
    check-cast v5, LK4/c;

    invoke-static {v8, v5}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    invoke-static {v5, v15, v9}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/4 v5, 0x1

    invoke-virtual {v15, v5}, Lv0/r;->p(Z)V

    invoke-static {v2, v7, v5}, Landroidx/compose/foundation/layout/c;->q(LH0/q;LH0/d;Z)LH0/q;

    move-result-object v8

    const/high16 v9, 0x4000000

    if-ne v0, v9, :cond_5b

    move v9, v5

    move/from16 v3, v17

    const/high16 v5, 0x20000000

    goto :goto_44

    :cond_5b
    move/from16 v3, v17

    const/high16 v5, 0x20000000

    const/4 v9, 0x0

    :goto_44
    if-ne v3, v5, :cond_5c

    const/4 v4, 0x1

    goto :goto_45

    :cond_5c
    const/4 v4, 0x0

    :goto_45
    or-int/2addr v4, v9

    move/from16 v9, v21

    invoke-virtual {v15, v9}, Lv0/r;->c(F)Z

    move-result v17

    or-int v4, v4, v17

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_5e

    if-ne v5, v10, :cond_5d

    goto :goto_46

    :cond_5d
    move-object/from16 v4, p6

    move-object/from16 v40, v6

    goto :goto_47

    :cond_5e
    :goto_46
    new-instance v5, LM2/g;

    move-object/from16 v4, p6

    move-object/from16 v40, v6

    const/4 v6, 0x2

    invoke-direct {v5, v4, v9, v6}, LM2/g;-><init>(LK4/a;FI)V

    invoke-virtual {v15, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_47
    check-cast v5, LK4/c;

    invoke-static {v8, v5}, Landroidx/compose/foundation/layout/b;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v5

    move/from16 v8, v26

    move/from16 v6, v30

    invoke-static {v5, v6, v8}, Landroidx/compose/foundation/layout/c;->i(LH0/q;FF)LH0/q;

    move-result-object v5

    const/high16 v8, 0x4000000

    if-ne v0, v8, :cond_5f

    const/4 v0, 0x1

    :goto_48
    const/high16 v8, 0x20000000

    goto :goto_49

    :cond_5f
    const/4 v0, 0x0

    goto :goto_48

    :goto_49
    if-ne v3, v8, :cond_60

    const/4 v3, 0x1

    goto :goto_4a

    :cond_60
    const/4 v3, 0x0

    :goto_4a
    or-int/2addr v0, v3

    move/from16 v8, v41

    const/high16 v3, 0x100000

    if-ne v8, v3, :cond_61

    const/4 v3, 0x1

    goto :goto_4b

    :cond_61
    const/4 v3, 0x0

    :goto_4b
    or-int/2addr v0, v3

    invoke-virtual {v15, v9}, Lv0/r;->c(F)Z

    move-result v3

    or-int/2addr v0, v3

    move/from16 v8, v36

    const/high16 v3, 0x800000

    if-ne v8, v3, :cond_62

    const/4 v3, 0x1

    goto :goto_4c

    :cond_62
    const/4 v3, 0x0

    :goto_4c
    or-int/2addr v0, v3

    move/from16 v8, v37

    const/16 v3, 0x20

    if-ne v8, v3, :cond_63

    const/4 v3, 0x1

    goto :goto_4d

    :cond_63
    const/4 v3, 0x0

    :goto_4d
    or-int/2addr v0, v3

    move/from16 v4, v38

    const/4 v3, 0x4

    if-ne v4, v3, :cond_64

    const/16 v17, 0x1

    goto :goto_4e

    :cond_64
    const/16 v17, 0x0

    :goto_4e
    or-int v0, v0, v17

    invoke-virtual {v15, v6}, Lv0/r;->c(F)Z

    move-result v17

    or-int v0, v0, v17

    const/high16 v3, 0x42da0000    # 109.0f

    invoke-virtual {v15, v3}, Lv0/r;->c(F)Z

    move-result v17

    or-int v0, v0, v17

    move-object/from16 v3, v28

    invoke-virtual {v15, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v0, v0, v17

    move/from16 v37, v8

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v0, :cond_66

    if-ne v8, v10, :cond_65

    goto :goto_4f

    :cond_65
    move/from16 v38, v4

    move-object v3, v10

    move-object/from16 v43, v13

    move-object v4, v14

    move-object v6, v15

    move/from16 v42, v37

    move-object/from16 v44, v40

    const/16 v20, 0x9

    goto :goto_50

    :cond_66
    :goto_4f
    new-instance v0, LM2/j;

    move/from16 v42, v37

    const/high16 v17, 0x42da0000    # 109.0f

    move-object v8, v0

    move/from16 v20, v9

    move-object v9, v3

    move-object v3, v10

    move-object/from16 v10, p6

    move/from16 v11, v20

    const/16 v20, 0x9

    move-object/from16 v12, p8

    move-object/from16 v43, v13

    move-object/from16 v44, v40

    move-object/from16 v13, p7

    move/from16 v38, v4

    move-object v4, v14

    move v14, v6

    move-object v6, v15

    move/from16 v15, v17

    invoke-direct/range {v8 .. v15}, LM2/j;-><init>(Landroid/graphics/RuntimeShader;LK4/a;FLK4/a;LK4/a;FF)V

    invoke-virtual {v6, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_50
    check-cast v8, LK4/c;

    invoke-static {v5, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v3, :cond_67

    new-instance v5, LE0/g;

    const/16 v8, 0xa

    invoke-direct {v5, v8}, LE0/g;-><init>(I)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_67
    check-cast v5, LK4/c;

    new-instance v8, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;

    invoke-direct {v8, v5}, Landroidx/compose/ui/semantics/ClearAndSetSemanticsElement;-><init>(LK4/c;)V

    invoke-interface {v0, v8}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    const/4 v5, 0x0

    invoke-static {v7, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    iget-wide v9, v6, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v0, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v10, v6, Lv0/r;->S:Z

    if-eqz v10, :cond_68

    move-object/from16 v10, v19

    invoke-virtual {v6, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_51

    :cond_68
    move-object/from16 v10, v19

    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_51
    invoke-static {v1, v8, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v9, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v6, Lv0/r;->S:Z

    if-nez v8, :cond_69

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6a

    :cond_69
    move-object/from16 v8, v43

    goto :goto_53

    :cond_6a
    move-object/from16 v8, v43

    :goto_52
    move-object/from16 v5, v44

    goto :goto_54

    :goto_53
    invoke-static {v5, v6, v5, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_52

    :goto_54
    invoke-static {v5, v0, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v0, 0x41c00000    # 24.0f

    invoke-static {v2, v0, v0}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v0

    move/from16 v9, p5

    const/high16 v2, 0x42740000    # 61.0f

    invoke-static {v0, v9, v2}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v7, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v11, v6, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p11 .. p11}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v0, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p11 .. p11}, Lv0/r;->d0()V

    iget-boolean v12, v6, Lv0/r;->S:Z

    if-eqz v12, :cond_6b

    invoke-virtual {v6, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_55

    :cond_6b
    invoke-virtual/range {p11 .. p11}, Lv0/r;->n0()V

    :goto_55
    invoke-static {v1, v7, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v4, v11, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v6, Lv0/r;->S:Z

    if-nez v1, :cond_6c

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6d

    :cond_6c
    invoke-static {v2, v6, v2, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_6d
    invoke-static {v5, v0, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v0, v16, 0x9

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, p10

    invoke-virtual {v1, v6, v0}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    const/4 v4, 0x0

    invoke-virtual {v6, v4}, Lv0/r;->p(Z)V

    :goto_56
    sget-object v0, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    move/from16 v5, v42

    const/16 v4, 0x20

    if-ne v5, v4, :cond_6e

    move v4, v2

    move/from16 v7, v38

    :goto_57
    const/4 v5, 0x4

    goto :goto_58

    :cond_6e
    move/from16 v7, v38

    const/4 v4, 0x0

    goto :goto_57

    :goto_58
    if-ne v7, v5, :cond_6f

    move v5, v2

    goto :goto_59

    :cond_6f
    const/4 v5, 0x0

    :goto_59
    or-int/2addr v4, v5

    invoke-virtual/range {p11 .. p11}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_71

    if-ne v5, v3, :cond_70

    goto :goto_5a

    :cond_70
    move-object/from16 v1, p7

    move-object/from16 v10, p8

    const/4 v3, 0x0

    goto :goto_5b

    :cond_71
    :goto_5a
    new-instance v5, LM2/l;

    move-object/from16 v1, p7

    move-object/from16 v10, p8

    const/4 v3, 0x0

    invoke-direct {v5, v10, v1, v3}, LM2/l;-><init>(LK4/a;LK4/a;I)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_5b
    check-cast v5, LK4/c;

    invoke-static {v0, v5}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    invoke-static {v0, v6, v3}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-virtual {v6, v2}, Lv0/r;->p(Z)V

    goto :goto_5c

    :cond_72
    move v9, v7

    move-object v6, v12

    move-object v10, v15

    invoke-virtual/range {p11 .. p11}, Lv0/r;->U()V

    :goto_5c
    invoke-virtual/range {p11 .. p11}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_73

    new-instance v15, LM2/m;

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-wide/from16 v5, p3

    move/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    move/from16 v13, p12

    move/from16 v14, p13

    invoke-direct/range {v1 .. v14}, LM2/m;-><init>(LN2/a;LD0/g;LK4/a;JFLK4/a;LK4/a;LK4/a;ZLD0/g;II)V

    iput-object v15, v0, Lv0/p0;->d:LK4/e;

    :cond_73
    return-void
.end method

.method public static final c(LK4/a;FLK4/a;LK4/a;FFLandroid/graphics/RuntimeShader;F)V
    .locals 2

    invoke-interface {p0}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    const/high16 v0, 0x40800000    # 4.0f

    add-float/2addr p0, v0

    const/high16 v0, 0x42400000    # 48.0f

    add-float/2addr p0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    add-float/2addr p0, v1

    mul-float/2addr p0, p1

    const/high16 v1, 0x425a0000    # 54.5f

    mul-float/2addr v1, p1

    invoke-static {p6, p0, v1}, LL2/i;->p(Landroid/graphics/RuntimeShader;FF)V

    invoke-interface {p2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    const p2, 0x3ec28f5c    # 0.38f

    mul-float/2addr p0, p2

    const/high16 p2, 0x3f800000    # 1.0f

    add-float/2addr p0, p2

    invoke-interface {p3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {p0, v1}, LM2/e;->b(FF)F

    move-result v1

    invoke-interface {p3}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->floatValue()F

    move-result p3

    invoke-static {p0, p3}, LM2/e;->c(FF)F

    move-result p0

    mul-float/2addr v0, v1

    mul-float/2addr v0, p1

    const/high16 p3, 0x41d40000    # 26.5f

    mul-float/2addr p3, p0

    mul-float/2addr p3, p1

    invoke-static {p6, v0, p3}, LL2/i;->v(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {p6, p3}, LL2/i;->x(Landroid/graphics/RuntimeShader;F)V

    const/high16 p0, 0x41d00000    # 26.0f

    mul-float/2addr p0, p1

    invoke-static {p6, p0}, LL2/i;->z(Landroid/graphics/RuntimeShader;F)V

    const/high16 p0, 0x41880000    # 17.0f

    mul-float/2addr p0, p1

    invoke-static {p6, p0}, LL2/i;->j(Landroid/graphics/RuntimeShader;F)V

    invoke-static {p6}, LL2/i;->i(Landroid/graphics/RuntimeShader;)V

    invoke-static {p6}, LL2/i;->n(Landroid/graphics/RuntimeShader;)V

    const/4 p0, 0x0

    mul-float/2addr p0, p1

    invoke-static {p6, p0}, LL2/i;->o(Landroid/graphics/RuntimeShader;F)V

    invoke-static {p6}, LL2/i;->q(Landroid/graphics/RuntimeShader;)V

    mul-float/2addr p4, p1

    sub-float/2addr p4, p2

    mul-float/2addr p5, p1

    sub-float/2addr p5, p2

    invoke-static {p6, p4, p5}, LL2/i;->k(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {p6, p7}, LL2/i;->r(Landroid/graphics/RuntimeShader;F)V

    sget-object p0, LN2/i;->a:Lv0/c0;

    invoke-virtual {p0}, Lv0/c0;->h()F

    move-result p0

    sget-object p1, LN2/i;->b:Lv0/c0;

    invoke-virtual {p1}, Lv0/c0;->h()F

    move-result p1

    invoke-static {p6, p0, p1}, LL2/i;->s(Landroid/graphics/RuntimeShader;FF)V

    invoke-static {p6}, LL2/i;->t(Landroid/graphics/RuntimeShader;)V

    sget-object p0, LN2/i;->c:Lv0/c0;

    invoke-virtual {p0}, Lv0/c0;->h()F

    move-result p0

    invoke-static {p6, p0}, LL2/i;->u(Landroid/graphics/RuntimeShader;F)V

    return-void
.end method
