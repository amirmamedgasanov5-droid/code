.class public abstract Lf0/O;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lf0/L;

.field public static final b:La1/a;

.field public static final c:LV1/g;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    new-instance v0, Lf0/L;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lf0/L;-><init>(I)V

    sput-object v0, Lf0/O;->a:Lf0/L;

    new-instance v0, La1/a;

    const/16 v1, 0x3fe

    invoke-direct {v0, v1}, La1/a;-><init>(I)V

    sput-object v0, Lf0/O;->b:La1/a;

    new-instance v0, LV1/g;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, LV1/g;-><init>(II)V

    sput-object v0, Lf0/O;->c:LV1/g;

    return-void
.end method

.method public static final a(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;II)V
    .locals 25

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v15, p2

    move/from16 v14, p6

    move-object/from16 v13, p9

    move/from16 v12, p10

    move/from16 v11, p11

    const v0, -0x3e089999

    invoke-virtual {v13, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v12, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v13, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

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
    and-int/lit8 v2, v12, 0x30

    if-nez v2, :cond_3

    invoke-virtual {v13, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v12, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v13, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit8 v2, v11, 0x8

    if-eqz v2, :cond_7

    or-int/lit16 v0, v0, 0xc00

    :cond_6
    move-object/from16 v4, p3

    goto :goto_5

    :cond_7
    and-int/lit16 v4, v12, 0xc00

    if-nez v4, :cond_6

    move-object/from16 v4, p3

    invoke-virtual {v13, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    const/16 v5, 0x800

    goto :goto_4

    :cond_8
    const/16 v5, 0x400

    :goto_4
    or-int/2addr v0, v5

    :goto_5
    and-int/lit8 v5, v11, 0x10

    if-eqz v5, :cond_a

    or-int/lit16 v0, v0, 0x6000

    :cond_9
    move/from16 v6, p4

    goto :goto_7

    :cond_a
    and-int/lit16 v6, v12, 0x6000

    if-nez v6, :cond_9

    move/from16 v6, p4

    invoke-virtual {v13, v6}, Lv0/r;->d(I)Z

    move-result v7

    if-eqz v7, :cond_b

    const/16 v7, 0x4000

    goto :goto_6

    :cond_b
    const/16 v7, 0x2000

    :goto_6
    or-int/2addr v0, v7

    :goto_7
    and-int/lit8 v7, v11, 0x20

    const/high16 v8, 0x30000

    if-eqz v7, :cond_d

    or-int/2addr v0, v8

    :cond_c
    move/from16 v8, p5

    goto :goto_9

    :cond_d
    and-int/2addr v8, v12

    if-nez v8, :cond_c

    move/from16 v8, p5

    invoke-virtual {v13, v8}, Lv0/r;->g(Z)Z

    move-result v16

    if-eqz v16, :cond_e

    const/high16 v16, 0x20000

    goto :goto_8

    :cond_e
    const/high16 v16, 0x10000

    :goto_8
    or-int v0, v0, v16

    :goto_9
    const/high16 v16, 0x180000

    and-int v16, v12, v16

    if-nez v16, :cond_10

    invoke-virtual {v13, v14}, Lv0/r;->d(I)Z

    move-result v16

    if-eqz v16, :cond_f

    const/high16 v16, 0x100000

    goto :goto_a

    :cond_f
    const/high16 v16, 0x80000

    :goto_a
    or-int v0, v0, v16

    :cond_10
    and-int/lit16 v3, v11, 0x80

    const/high16 v17, 0xc00000

    if-eqz v3, :cond_11

    or-int v0, v0, v17

    move/from16 v1, p7

    goto :goto_c

    :cond_11
    and-int v17, v12, v17

    move/from16 v1, p7

    if-nez v17, :cond_13

    invoke-virtual {v13, v1}, Lv0/r;->d(I)Z

    move-result v18

    if-eqz v18, :cond_12

    const/high16 v18, 0x800000

    goto :goto_b

    :cond_12
    const/high16 v18, 0x400000

    :goto_b
    or-int v0, v0, v18

    :cond_13
    :goto_c
    and-int/lit16 v1, v11, 0x100

    const/high16 v18, 0x6000000

    if-eqz v1, :cond_14

    or-int v0, v0, v18

    move-object/from16 v4, p8

    goto :goto_e

    :cond_14
    and-int v18, v12, v18

    move-object/from16 v4, p8

    if-nez v18, :cond_16

    invoke-virtual {v13, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_15

    const/high16 v18, 0x4000000

    goto :goto_d

    :cond_15
    const/high16 v18, 0x2000000

    :goto_d
    or-int v0, v0, v18

    :cond_16
    :goto_e
    const/high16 v18, 0x30000000

    or-int v0, v0, v18

    const v18, 0x12492493

    and-int v4, v0, v18

    const v12, 0x12492492

    const/4 v6, 0x0

    if-eq v4, v12, :cond_17

    const/4 v4, 0x1

    goto :goto_f

    :cond_17
    move v4, v6

    :goto_f
    and-int/lit8 v12, v0, 0x1

    invoke-virtual {v13, v12, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_2d

    const/4 v4, 0x0

    if-eqz v2, :cond_18

    move-object/from16 v21, v4

    goto :goto_10

    :cond_18
    move-object/from16 v21, p3

    :goto_10
    if-eqz v5, :cond_19

    const/16 v22, 0x1

    goto :goto_11

    :cond_19
    move/from16 v22, p4

    :goto_11
    if-eqz v7, :cond_1a

    const/16 v23, 0x1

    goto :goto_12

    :cond_1a
    move/from16 v23, v8

    :goto_12
    if-eqz v3, :cond_1b

    const/4 v12, 0x1

    goto :goto_13

    :cond_1b
    move/from16 v12, p7

    :goto_13
    if-eqz v1, :cond_1c

    move-object/from16 v24, v4

    goto :goto_14

    :cond_1c
    move-object/from16 v24, p8

    :goto_14
    invoke-static {v12, v14}, Lf0/O;->u(II)V

    sget-object v1, Lq0/K;->a:Lv0/B;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2c

    const v1, 0x154642bf

    invoke-virtual {v13, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v13, v6}, Lv0/r;->p(Z)V

    sget-object v1, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lv1/m;

    and-int/lit8 v1, v0, 0xe

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x70

    or-int/2addr v0, v1

    sget-object v1, Lf0/l;->a:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/util/concurrent/Executor;

    if-eqz v8, :cond_27

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_27

    const/16 v2, 0x8

    if-lt v1, v2, :cond_27

    const/16 v2, 0x3e8

    if-ge v1, v2, :cond_27

    sget-object v1, Lf0/l;->b:Ljava/lang/Boolean;

    if-nez v1, :cond_1e

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_1d

    const/4 v1, 0x1

    goto :goto_15

    :cond_1d
    move v1, v6

    :goto_15
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lf0/l;->b:Ljava/lang/Boolean;

    :cond_1e
    sget-object v1, Lf0/l;->b:Ljava/lang/Boolean;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_27

    const v1, 0x4ac3871f    # 6407055.5f

    invoke-virtual {v13, v1}, Lv0/r;->Z(I)V

    sget-object v1, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, LD1/m;

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, LD1/c;

    and-int/lit8 v1, v0, 0x70

    xor-int/lit8 v1, v1, 0x30

    const/16 v3, 0x20

    if-le v1, v3, :cond_1f

    :try_start_0
    invoke-virtual {v13, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    :cond_1f
    and-int/lit8 v1, v0, 0x30

    if-ne v1, v3, :cond_21

    :cond_20
    const/4 v1, 0x1

    goto :goto_16

    :cond_21
    move v1, v6

    :goto_16
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    move-result v3

    invoke-virtual {v13, v3}, Lv0/r;->d(I)Z

    move-result v3

    or-int/2addr v1, v3

    and-int/lit8 v3, v0, 0xe

    xor-int/lit8 v3, v3, 0x6

    const/4 v5, 0x4

    if-le v3, v5, :cond_22

    invoke-virtual {v13, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_23

    :cond_22
    and-int/lit8 v0, v0, 0x6

    if-ne v0, v5, :cond_24

    :cond_23
    const/4 v0, 0x1

    goto :goto_17

    :cond_24
    move v0, v6

    :goto_17
    or-int/2addr v0, v1

    invoke-virtual {v13, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v13, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_25

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_26

    :cond_25
    new-instance v5, LV2/b1;

    move-object v0, v5

    move-object/from16 v1, p2

    move-object/from16 v3, p0

    move-object v6, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, LV2/b1;-><init>(Lr1/N;LD1/m;Ljava/lang/String;LD1/c;Lv1/m;)V

    invoke-virtual {v13, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v6

    :cond_26
    check-cast v1, Ljava/lang/Runnable;

    invoke-interface {v8, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Lv0/r;->p(Z)V

    const/4 v0, 0x0

    goto :goto_18

    :cond_27
    const v0, 0x4ad0c8a7    # 6841427.5f

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    const/4 v0, 0x0

    invoke-virtual {v13, v0}, Lv0/r;->p(Z)V

    :goto_18
    if-nez v21, :cond_28

    const v1, 0x1554ef13

    invoke-virtual {v13, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v13, v0}, Lv0/r;->p(Z)V

    new-instance v8, Landroidx/compose/foundation/text/modifiers/TextStringSimpleElement;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object v3, v7

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v6, p6

    move v7, v12

    move-object v11, v8

    move-object/from16 v8, v24

    invoke-direct/range {v0 .. v8}, Landroidx/compose/foundation/text/modifiers/TextStringSimpleElement;-><init>(Ljava/lang/String;Lr1/N;Lv1/m;IZIILO0/v;)V

    invoke-interface {v10, v11}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    move-object v1, v0

    move v4, v12

    move-object v0, v13

    const/4 v3, 0x1

    goto :goto_19

    :cond_28
    const v0, 0x154b1c71

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    new-instance v0, Lr1/g;

    invoke-direct {v0, v9}, Lr1/g;-><init>(Ljava/lang/String;)V

    sget-object v1, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {v13, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv1/m;

    new-instance v2, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;

    move-object v11, v2

    move v4, v12

    const/4 v3, 0x1

    move-object v12, v0

    move-object v0, v13

    move-object/from16 v13, p2

    move-object v14, v1

    move-object/from16 v15, v21

    move/from16 v16, v22

    move/from16 v17, v23

    move/from16 v18, p6

    move/from16 v19, v4

    move-object/from16 v20, v24

    invoke-direct/range {v11 .. v20}, Landroidx/compose/foundation/text/modifiers/TextAnnotatedStringElement;-><init>(Lr1/g;Lr1/N;Lv1/m;LK4/c;IZIILO0/v;)V

    sget-object v1, LH0/n;->a:LH0/n;

    invoke-interface {v10, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/r;->p(Z)V

    :goto_19
    sget-object v2, Lf0/E;->a:Lf0/E;

    iget-wide v5, v0, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-static {v1, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p9 .. p9}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    sget-object v7, Lg1/k;->f:Lg1/j;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p9 .. p9}, Lv0/r;->d0()V

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-eqz v8, :cond_29

    invoke-virtual {v0, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_1a

    :cond_29
    invoke-virtual/range {p9 .. p9}, Lv0/r;->n0()V

    :goto_1a
    sget-object v7, Lg1/j;->f:Lg1/h;

    invoke-static {v7, v2, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v2, v0, Lv0/r;->S:Z

    if-nez v2, :cond_2a

    invoke-virtual/range {p9 .. p9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    :cond_2a
    invoke-static {v5, v0, v5, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2b
    invoke-virtual {v0, v3}, Lv0/r;->p(Z)V

    move v8, v4

    move-object/from16 v4, v21

    move/from16 v5, v22

    move/from16 v6, v23

    goto :goto_1b

    :cond_2c
    new-instance v0, Ljava/lang/ClassCastException;

    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    throw v0

    :cond_2d
    move-object v0, v13

    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v24, p8

    move v6, v8

    move/from16 v8, p7

    :goto_1b
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v12

    if-eqz v12, :cond_2e

    new-instance v13, Lf0/k;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v7, p6

    move-object/from16 v9, v24

    move/from16 v10, p10

    move/from16 v11, p11

    invoke-direct/range {v0 .. v11}, Lf0/k;-><init>(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;II)V

    iput-object v13, v12, Lv0/p0;->d:LK4/e;

    :cond_2e
    return-void
.end method

.method public static final b(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;I)V
    .locals 19

    move-object/from16 v12, p9

    move/from16 v13, p10

    const v0, -0x46bd8e2e

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    move-object/from16 v14, p0

    if-nez v0, :cond_1

    invoke-virtual {v12, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v13

    goto :goto_1

    :cond_1
    move v0, v13

    :goto_1
    and-int/lit8 v1, v13, 0x30

    move-object/from16 v15, p1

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
    and-int/lit16 v1, v13, 0x180

    move-object/from16 v11, p2

    if-nez v1, :cond_5

    invoke-virtual {v12, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v13, 0xc00

    move-object/from16 v10, p3

    if-nez v1, :cond_7

    invoke-virtual {v12, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v13, 0x6000

    move/from16 v9, p4

    if-nez v1, :cond_9

    invoke-virtual {v12, v9}, Lv0/r;->d(I)Z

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

    and-int/2addr v1, v13

    move/from16 v8, p5

    if-nez v1, :cond_b

    invoke-virtual {v12, v8}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_a

    const/high16 v1, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v1, 0x10000

    :goto_6
    or-int/2addr v0, v1

    :cond_b
    const/high16 v1, 0x180000

    and-int/2addr v1, v13

    move/from16 v7, p6

    if-nez v1, :cond_d

    invoke-virtual {v12, v7}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_c

    const/high16 v1, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v1, 0x80000

    :goto_7
    or-int/2addr v0, v1

    :cond_d
    const/high16 v1, 0xc00000

    and-int/2addr v1, v13

    move/from16 v6, p7

    if-nez v1, :cond_f

    invoke-virtual {v12, v6}, Lv0/r;->d(I)Z

    move-result v1

    if-eqz v1, :cond_e

    const/high16 v1, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v1, 0x400000

    :goto_8
    or-int/2addr v0, v1

    :cond_f
    const/high16 v1, 0x6000000

    or-int/2addr v0, v1

    const v1, 0x2492493

    and-int/2addr v1, v0

    const v2, 0x2492492

    if-eq v1, v2, :cond_10

    const/4 v1, 0x1

    goto :goto_9

    :cond_10
    const/4 v1, 0x0

    :goto_9
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v12, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_11

    const v1, 0xffffffe

    and-int v16, v0, v1

    const/16 v17, 0x200

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, v18

    move-object/from16 v9, p9

    move/from16 v10, v16

    move/from16 v11, v17

    invoke-static/range {v0 .. v11}, Lf0/O;->a(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;Lv0/r;II)V

    move-object/from16 v9, v18

    goto :goto_a

    :cond_11
    invoke-virtual/range {p9 .. p9}, Lv0/r;->U()V

    move-object/from16 v9, p8

    :goto_a
    invoke-virtual/range {p9 .. p9}, Lv0/r;->t()Lv0/p0;

    move-result-object v11

    if-eqz v11, :cond_12

    new-instance v12, Lf0/j;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lf0/j;-><init>(Ljava/lang/String;LH0/q;Lr1/N;LK4/c;IZIILO0/v;I)V

    iput-object v12, v11, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method

.method public static final c(Lq0/Z;LD0/g;Lv0/r;I)V
    .locals 8

    const v0, 0x7c0599e6

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/16 v2, 0x12

    const/4 v3, 0x0

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    move v1, v3

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_6

    const v1, -0x702c2f6c

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p0}, Lq0/Z;->j()Z

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, LH0/n;->a:LH0/n;

    goto :goto_4

    :cond_5
    new-instance v1, Lq0/O;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v4}, Lq0/O;-><init>(Lq0/Z;LB4/d;I)V

    invoke-static {v1}, Landroidx/compose/foundation/text/contextmenu/modifier/a;->b(Lq0/O;)LH0/q;

    move-result-object v1

    iget-object v4, p0, Lq0/Z;->x:LC/f;

    new-instance v5, Lq0/O;

    const/4 v6, 0x1

    invoke-direct {v5, p0, v2, v6}, Lq0/O;-><init>(Lq0/Z;LB4/d;I)V

    new-instance v6, Lq0/P;

    const/4 v7, 0x0

    invoke-direct {v6, p0, v2, v7}, Lq0/P;-><init>(Ljava/lang/Object;LB4/d;I)V

    new-instance v2, Lf0/n;

    const/4 v7, 0x2

    invoke-direct {v2, p0, v7}, Lf0/n;-><init>(Lq0/Z;I)V

    invoke-static {v1, v4, v5, v6, v2}, Landroidx/compose/foundation/text/contextmenu/modifier/a;->c(LH0/q;LC/f;Lq0/O;Lq0/P;Lf0/n;)LH0/q;

    move-result-object v1

    :goto_4
    and-int/lit8 v0, v0, 0x70

    invoke-static {v1, p1, p2, v0}, LP2/c;->b(LH0/q;LD0/g;Lv0/r;I)V

    invoke-virtual {p2, v3}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_6
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_7

    new-instance v0, LD0/e;

    const/16 v1, 0xe

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;LD0/g;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_7
    return-void
.end method

.method public static final d(Lw1/u;LK4/c;LH0/q;Lr1/N;LD/c;LK4/c;LW/i;LO0/q;ZIILw1/k;Lf0/Q;ZZLK4/f;Lf0/s0;Lv0/r;II)V
    .locals 83

    move-object/from16 v15, p0

    move-object/from16 v14, p1

    move-object/from16 v13, p2

    move-object/from16 v12, p3

    move-object/from16 v11, p4

    move-object/from16 v10, p6

    move-object/from16 v9, p7

    move/from16 v8, p8

    move/from16 v7, p9

    move-object/from16 v6, p11

    move-object/from16 v5, p12

    move/from16 v4, p13

    move/from16 v3, p14

    move-object/from16 v2, p17

    move/from16 v1, p18

    move/from16 v0, p19

    const v3, 0x1d9f981

    invoke-virtual {v2, v3}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v3, v1, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v2, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v3, v1

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    and-int/lit8 v23, v1, 0x30

    const/16 v24, 0x10

    if-nez v23, :cond_3

    invoke-virtual {v2, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v23

    if-eqz v23, :cond_2

    const/16 v23, 0x20

    goto :goto_2

    :cond_2
    move/from16 v23, v24

    :goto_2
    or-int v3, v3, v23

    :cond_3
    const/16 v15, 0x180

    and-int/lit16 v14, v1, 0x180

    const/16 v25, 0x100

    if-nez v14, :cond_5

    invoke-virtual {v2, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_4

    move/from16 v14, v25

    goto :goto_3

    :cond_4
    const/16 v14, 0x80

    :goto_3
    or-int/2addr v3, v14

    :cond_5
    and-int/lit16 v14, v1, 0xc00

    const/16 v26, 0x400

    if-nez v14, :cond_7

    invoke-virtual {v2, v12}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    const/16 v14, 0x800

    goto :goto_4

    :cond_6
    move/from16 v14, v26

    :goto_4
    or-int/2addr v3, v14

    :cond_7
    and-int/lit16 v14, v1, 0x6000

    const/16 v28, 0x2000

    if-nez v14, :cond_9

    invoke-virtual {v2, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_8

    const/16 v14, 0x4000

    goto :goto_5

    :cond_8
    move/from16 v14, v28

    :goto_5
    or-int/2addr v3, v14

    :cond_9
    const/high16 v14, 0x30000

    and-int v30, v1, v14

    const/high16 v31, 0x20000

    const/high16 v32, 0x10000

    move-object/from16 v15, p5

    if-nez v30, :cond_b

    invoke-virtual {v2, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v33

    if-eqz v33, :cond_a

    move/from16 v33, v31

    goto :goto_6

    :cond_a
    move/from16 v33, v32

    :goto_6
    or-int v3, v3, v33

    :cond_b
    const/high16 v33, 0x180000

    and-int v34, v1, v33

    if-nez v34, :cond_d

    invoke-virtual {v2, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v34

    if-eqz v34, :cond_c

    const/high16 v34, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v34, 0x80000

    :goto_7
    or-int v3, v3, v34

    :cond_d
    const/high16 v34, 0xc00000

    and-int v34, v1, v34

    if-nez v34, :cond_f

    invoke-virtual {v2, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v34

    if-eqz v34, :cond_e

    const/high16 v34, 0x800000

    goto :goto_8

    :cond_e
    const/high16 v34, 0x400000

    :goto_8
    or-int v3, v3, v34

    :cond_f
    const/high16 v34, 0x6000000

    and-int v34, v1, v34

    if-nez v34, :cond_11

    invoke-virtual {v2, v8}, Lv0/r;->g(Z)Z

    move-result v34

    if-eqz v34, :cond_10

    const/high16 v34, 0x4000000

    goto :goto_9

    :cond_10
    const/high16 v34, 0x2000000

    :goto_9
    or-int v3, v3, v34

    :cond_11
    const/high16 v34, 0x30000000

    and-int v34, v1, v34

    if-nez v34, :cond_13

    invoke-virtual {v2, v7}, Lv0/r;->d(I)Z

    move-result v34

    if-eqz v34, :cond_12

    const/high16 v34, 0x20000000

    goto :goto_a

    :cond_12
    const/high16 v34, 0x10000000

    :goto_a
    or-int v3, v3, v34

    :cond_13
    and-int/lit8 v34, v0, 0x6

    move/from16 v14, p10

    if-nez v34, :cond_15

    invoke-virtual {v2, v14}, Lv0/r;->d(I)Z

    move-result v35

    if-eqz v35, :cond_14

    const/16 v35, 0x4

    goto :goto_b

    :cond_14
    const/16 v35, 0x2

    :goto_b
    or-int v35, v0, v35

    goto :goto_c

    :cond_15
    move/from16 v35, v0

    :goto_c
    and-int/lit8 v36, v0, 0x30

    if-nez v36, :cond_17

    invoke-virtual {v2, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v36

    if-eqz v36, :cond_16

    const/16 v24, 0x20

    :cond_16
    or-int v35, v35, v24

    :cond_17
    const/16 v9, 0x180

    and-int/lit16 v10, v0, 0x180

    if-nez v10, :cond_19

    invoke-virtual {v2, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_18

    goto :goto_d

    :cond_18
    const/16 v25, 0x80

    :goto_d
    or-int v35, v35, v25

    :cond_19
    and-int/lit16 v10, v0, 0xc00

    if-nez v10, :cond_1b

    invoke-virtual {v2, v4}, Lv0/r;->g(Z)Z

    move-result v10

    if-eqz v10, :cond_1a

    const/16 v26, 0x800

    :cond_1a
    or-int v35, v35, v26

    :cond_1b
    and-int/lit16 v10, v0, 0x6000

    if-nez v10, :cond_1d

    move/from16 v10, p14

    invoke-virtual {v2, v10}, Lv0/r;->g(Z)Z

    move-result v16

    if-eqz v16, :cond_1c

    const/16 v28, 0x4000

    :cond_1c
    or-int v35, v35, v28

    :goto_e
    const/high16 v16, 0x30000

    goto :goto_f

    :cond_1d
    move/from16 v10, p14

    goto :goto_e

    :goto_f
    and-int v16, v0, v16

    move-object/from16 v4, p15

    if-nez v16, :cond_1f

    invoke-virtual {v2, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1e

    goto :goto_10

    :cond_1e
    move/from16 v31, v32

    :goto_10
    or-int v35, v35, v31

    :cond_1f
    or-int v4, v35, v33

    const v16, 0x12492493

    and-int v9, v3, v16

    const v0, 0x12492492

    if-ne v9, v0, :cond_21

    const v0, 0x92493

    and-int/2addr v0, v4

    const v9, 0x92492

    if-eq v0, v9, :cond_20

    goto :goto_12

    :cond_20
    move/from16 v16, v4

    const/4 v0, 0x0

    :goto_11
    const/4 v9, 0x1

    goto :goto_13

    :cond_21
    :goto_12
    move/from16 v16, v4

    const/4 v0, 0x1

    goto :goto_11

    :goto_13
    and-int/lit8 v4, v3, 0x1

    invoke-virtual {v2, v4, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-virtual/range {p17 .. p17}, Lv0/r;->W()V

    and-int/lit8 v0, v1, 0x1

    if-eqz v0, :cond_23

    invoke-virtual/range {p17 .. p17}, Lv0/r;->A()Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_14

    :cond_22
    invoke-virtual/range {p17 .. p17}, Lv0/r;->U()V

    move-object/from16 v24, p16

    goto :goto_15

    :cond_23
    :goto_14
    const/16 v24, 0x0

    :goto_15
    invoke-virtual/range {p17 .. p17}, Lv0/r;->q()V

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v0, v4, :cond_24

    new-instance v0, LM0/r;

    invoke-direct {v0}, LM0/r;-><init>()V

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v0, LM0/r;

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v4, :cond_25

    sget-object v9, Lo0/u;->a:Lo0/t;

    new-instance v9, Lo0/e;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_25
    check-cast v9, Lo0/e;

    move-object/from16 p16, v0

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_26

    new-instance v0, Lw1/v;

    invoke-direct {v0, v9}, Lw1/v;-><init>(Lw1/p;)V

    invoke-virtual {v2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_26
    check-cast v0, Lw1/v;

    move-object/from16 v26, v0

    sget-object v0, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LD1/c;

    move-object/from16 v27, v0

    sget-object v0, Lh1/n0;->k:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv1/m;

    move-object/from16 v28, v0

    sget-object v0, Lq0/h0;->a:Lv0/B;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lq0/g0;

    iget-wide v14, v0, Lq0/g0;->b:J

    sget-object v0, Lh1/n0;->i:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LM0/j;

    move-object/from16 v31, v0

    sget-object v0, Lh1/n0;->t:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/R0;

    move-object/from16 v32, v0

    sget-object v0, Lh1/n0;->p:Lv0/U0;

    invoke-virtual {v2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/J0;

    sget-object v1, LV/v0;->I:LV/v0;

    const/4 v5, 0x1

    if-ne v7, v5, :cond_27

    if-nez v8, :cond_27

    iget-boolean v5, v6, Lw1/k;->a:Z

    if-eqz v5, :cond_27

    sget-object v5, LV/v0;->J:LV/v0;

    goto :goto_16

    :cond_27
    move-object v5, v1

    :goto_16
    if-nez v24, :cond_2a

    const v6, -0xcbd7952

    invoke-virtual {v2, v6}, Lv0/r;->Z(I)V

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lf0/s0;->g:Lo0/p;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    invoke-virtual {v2, v8}, Lv0/r;->d(I)Z

    move-result v8

    move-object/from16 v33, v9

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_28

    if-ne v9, v4, :cond_29

    :cond_28
    new-instance v9, LA2/e;

    const/16 v8, 0x14

    invoke-direct {v9, v8, v5}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_29
    check-cast v9, LK4/a;

    const/4 v8, 0x0

    invoke-static {v6, v7, v9, v2, v8}, LE0/p;->c([Ljava/lang/Object;Lo0/p;LK4/a;Lv0/r;I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf0/s0;

    invoke-virtual {v2, v8}, Lv0/r;->p(Z)V

    move-object v9, v6

    goto :goto_17

    :cond_2a
    move-object/from16 v33, v9

    const/4 v8, 0x0

    const v6, -0xcbd7dae

    invoke-virtual {v2, v6}, Lv0/r;->Z(I)V

    invoke-virtual {v2, v8}, Lv0/r;->p(Z)V

    move-object/from16 v9, v24

    :goto_17
    iget-object v6, v9, Lf0/s0;->f:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LV/v0;

    if-eq v6, v5, :cond_2c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    if-ne v5, v1, :cond_2b

    const-string v1, "only single-line, non-wrap text fields can scroll horizontally"

    goto :goto_18

    :cond_2b
    const-string v1, "single-line, non-wrap text fields can only scroll horizontally"

    :goto_18
    const-string v2, "Mismatching scroller orientation; "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    and-int/lit8 v7, v3, 0xe

    const/4 v5, 0x4

    if-ne v7, v5, :cond_2d

    const/4 v1, 0x1

    goto :goto_19

    :cond_2d
    move v1, v8

    :goto_19
    const v18, 0xe000

    and-int v3, v3, v18

    const/16 v6, 0x4000

    if-ne v3, v6, :cond_2e

    const/4 v3, 0x1

    goto :goto_1a

    :cond_2e
    move v3, v8

    :goto_1a
    or-int/2addr v1, v3

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v6, p0

    iget-object v13, v6, Lw1/u;->c:Lr1/M;

    iget-object v10, v6, Lw1/u;->a:Lr1/g;

    if-nez v1, :cond_30

    if-ne v3, v4, :cond_2f

    goto :goto_1b

    :cond_2f
    move/from16 v36, v7

    move-object/from16 v35, v9

    goto/16 :goto_1d

    :cond_30
    :goto_1b
    invoke-static {v11, v10}, Lf0/O;->l(LD/c;Lr1/g;)Lw1/C;

    move-result-object v1

    if-eqz v13, :cond_31

    iget-object v3, v1, Lw1/C;->b:LV1/g;

    sget v20, Lr1/M;->c:I

    iget-wide v5, v13, Lr1/M;->a:J

    move-object/from16 v35, v9

    const/16 v23, 0x20

    shr-long v8, v5, v23

    long-to-int v8, v8

    invoke-virtual {v3, v8}, LV1/g;->a(I)I

    const-wide v37, 0xffffffffL

    and-long v5, v5, v37

    long-to-int v5, v5

    invoke-virtual {v3, v5}, LV1/g;->a(I)I

    invoke-static {v8, v5}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    new-instance v8, Lr1/d;

    iget-object v1, v1, Lw1/C;->a:Lr1/g;

    invoke-direct {v8, v1}, Lr1/d;-><init>(Lr1/g;)V

    new-instance v1, Lr1/E;

    move-object/from16 v37, v1

    sget-object v54, LC1/l;->c:LC1/l;

    const/16 v51, 0x0

    const v56, 0xefff

    const-wide/16 v38, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const-wide/16 v47, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const-wide/16 v52, 0x0

    const/16 v55, 0x0

    invoke-direct/range {v37 .. v56}, Lr1/E;-><init>(JJLv1/y;Lv1/u;Lv1/v;Lv1/n;Ljava/lang/String;JLC1/a;LC1/p;Ly1/b;JLC1/l;LO0/O;I)V

    iget-object v9, v8, Lr1/d;->J:Ljava/util/ArrayList;

    move/from16 v36, v7

    new-instance v7, Lr1/c;

    const-string v11, ""

    invoke-direct {v7, v1, v6, v5, v11}, Lr1/c;-><init>(Ljava/lang/Object;IILjava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Lr1/d;->b()Lr1/g;

    move-result-object v1

    new-instance v5, Lw1/C;

    invoke-direct {v5, v1, v3}, Lw1/C;-><init>(Lr1/g;LV1/g;)V

    move-object v3, v5

    goto :goto_1c

    :cond_31
    move/from16 v36, v7

    move-object/from16 v35, v9

    move-object v3, v1

    :goto_1c
    invoke-virtual {v2, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1d
    move-object v11, v3

    check-cast v11, Lw1/C;

    iget-object v9, v11, Lw1/C;->a:Lr1/g;

    iget-object v8, v11, Lw1/C;->b:LV1/g;

    invoke-virtual/range {p17 .. p17}, Lv0/r;->z()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_7b

    iget v1, v7, Lv0/p0;->b:I

    const/4 v3, 0x1

    or-int/2addr v1, v3

    iput v1, v7, Lv0/p0;->b:I

    invoke-virtual {v2, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Ly4/s;->I:Ly4/s;

    if-nez v1, :cond_33

    if-ne v5, v4, :cond_32

    goto :goto_1e

    :cond_32
    move-object/from16 v57, p16

    move-object/from16 v64, v4

    move-object/from16 p16, v6

    move-object/from16 v68, v8

    move/from16 v63, v16

    move-object/from16 v58, v26

    move-object/from16 v59, v31

    move-object/from16 v60, v32

    move-object/from16 v69, v33

    move-object/from16 v70, v35

    move/from16 v66, v36

    move-object/from16 v16, v11

    move-object v11, v9

    move-object v9, v2

    goto :goto_1f

    :cond_33
    :goto_1e
    new-instance v5, Lf0/T;

    new-instance v1, Lf0/c0;

    const/16 v22, 0x1

    const/16 v37, 0x1

    const v38, 0x7fffffff

    move-object/from16 v57, p16

    move-object/from16 v61, v0

    move-object/from16 v58, v26

    move-object/from16 v59, v31

    move-object/from16 v60, v32

    move-object v0, v1

    move-object/from16 v62, v1

    move-object v1, v9

    move-object/from16 v2, p3

    move/from16 v3, v38

    move-object/from16 v64, v4

    move/from16 v63, v16

    move/from16 v4, v22

    move-object/from16 v65, v5

    move/from16 v5, p8

    move-object/from16 p16, v6

    move/from16 v6, v37

    move-object/from16 v67, v7

    move/from16 v66, v36

    move-object/from16 v7, v27

    move-object/from16 v68, v8

    move-object/from16 v8, v28

    move-object/from16 v16, v11

    move-object/from16 v69, v33

    move-object/from16 v70, v35

    move-object v11, v9

    move-object/from16 v9, p16

    invoke-direct/range {v0 .. v9}, Lf0/c0;-><init>(Lr1/g;Lr1/N;IIZILD1/c;Lv1/m;Ljava/util/List;)V

    move-object/from16 v0, v61

    move-object/from16 v3, v62

    move-object/from16 v2, v65

    move-object/from16 v1, v67

    invoke-direct {v2, v3, v1, v0}, Lf0/T;-><init>(Lf0/c0;Lv0/p0;Lh1/J0;)V

    move-object/from16 v9, p17

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v5, v2

    :goto_1f
    move-object v8, v5

    check-cast v8, Lf0/T;

    move-object/from16 v7, p1

    iput-object v7, v8, Lf0/T;->u:LK4/c;

    iput-wide v14, v8, Lf0/T;->z:J

    iget-object v0, v8, Lf0/T;->r:Lf0/P;

    move-object/from16 v15, p12

    iput-object v15, v0, Lf0/P;->b:Lf0/Q;

    move-object/from16 v14, v59

    iput-object v14, v0, Lf0/P;->c:LM0/j;

    iput-object v10, v8, Lf0/T;->j:Lr1/g;

    iget-object v0, v8, Lf0/T;->a:Lf0/c0;

    iget-object v1, v0, Lf0/c0;->a:Lr1/g;

    invoke-static {v1, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v6, 0x1

    const v3, 0x7fffffff

    const/4 v4, 0x1

    if-eqz v1, :cond_38

    iget-object v1, v0, Lf0/c0;->b:Lr1/N;

    invoke-static {v1, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_38

    iget-boolean v1, v0, Lf0/c0;->e:Z

    move/from16 v5, p8

    if-ne v1, v5, :cond_37

    iget v1, v0, Lf0/c0;->f:I

    invoke-static {v1, v6}, LO3/u;->a(II)Z

    move-result v1

    if-eqz v1, :cond_37

    iget v1, v0, Lf0/c0;->c:I

    if-ne v1, v3, :cond_37

    iget v1, v0, Lf0/c0;->d:I

    if-ne v1, v4, :cond_37

    iget-object v1, v0, Lf0/c0;->g:LD1/c;

    move-object/from16 v2, v27

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_36

    iget-object v1, v0, Lf0/c0;->i:Ljava/util/List;

    move-object/from16 v6, p16

    invoke-static {v1, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object v1, v0, Lf0/c0;->h:Lv1/m;

    move-object/from16 p16, v6

    move-object/from16 v6, v28

    if-eq v1, v6, :cond_34

    goto :goto_22

    :cond_34
    move-object/from16 v20, v2

    move-object v11, v9

    move-object v9, v8

    goto :goto_23

    :cond_35
    move-object/from16 p16, v6

    :cond_36
    :goto_20
    move-object/from16 v6, v28

    goto :goto_22

    :cond_37
    :goto_21
    move-object/from16 v2, v27

    goto :goto_20

    :cond_38
    move/from16 v5, p8

    goto :goto_21

    :goto_22
    new-instance v19, Lf0/c0;

    move-object/from16 v0, v19

    move-object v1, v11

    move-object/from16 v20, v2

    move-object/from16 v2, p3

    move/from16 v5, p8

    move-object/from16 v17, p16

    move-object v11, v6

    const/4 v6, 0x1

    move-object/from16 v7, v20

    move-object/from16 v71, v8

    move-object v8, v11

    move-object v11, v9

    move-object/from16 v9, v17

    invoke-direct/range {v0 .. v9}, Lf0/c0;-><init>(Lr1/g;Lr1/N;IIZILD1/c;Lv1/m;Ljava/util/List;)V

    move-object/from16 v9, v71

    :goto_23
    iget-object v1, v9, Lf0/T;->a:Lf0/c0;

    const/4 v8, 0x1

    if-eq v1, v0, :cond_39

    iput-boolean v8, v9, Lf0/T;->p:Z

    :cond_39
    iput-object v0, v9, Lf0/T;->a:Lf0/c0;

    iget-object v0, v9, Lf0/T;->e:Lw1/B;

    iget-object v1, v9, Lf0/T;->d:Lk/t;

    iget-object v2, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v2, Lw1/h;

    invoke-virtual {v2}, Lw1/h;->c()Lr1/M;

    move-result-object v2

    invoke-static {v13, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Lw1/u;

    iget-object v3, v3, Lw1/u;->a:Lr1/g;

    iget-object v3, v3, Lr1/g;->J:Ljava/lang/String;

    iget-object v4, v10, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    move-object/from16 v7, p0

    iget-wide v4, v7, Lw1/u;->b:J

    if-nez v3, :cond_3a

    new-instance v3, Lw1/h;

    invoke-direct {v3, v10, v4, v5}, Lw1/h;-><init>(Lr1/g;J)V

    iput-object v3, v1, Lk/t;->K:Ljava/lang/Object;

    move v3, v8

    move-object/from16 v71, v9

    :goto_24
    const/4 v6, 0x0

    goto :goto_25

    :cond_3a
    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Lw1/u;

    move-object/from16 v71, v9

    iget-wide v8, v3, Lw1/u;->b:J

    invoke-static {v8, v9, v4, v5}, Lr1/M;->b(JJ)Z

    move-result v3

    if-nez v3, :cond_3b

    iget-object v3, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, Lw1/h;

    invoke-static {v4, v5}, Lr1/M;->f(J)I

    move-result v6

    invoke-static {v4, v5}, Lr1/M;->e(J)I

    move-result v8

    invoke-virtual {v3, v6, v8}, Lw1/h;->f(II)V

    const/4 v3, 0x0

    const/4 v6, 0x1

    goto :goto_25

    :cond_3b
    const/4 v3, 0x0

    goto :goto_24

    :goto_25
    const/4 v8, -0x1

    if-nez v13, :cond_3c

    iget-object v9, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v9, Lw1/h;

    iput v8, v9, Lw1/h;->d:I

    iput v8, v9, Lw1/h;->e:I

    goto :goto_26

    :cond_3c
    iget-wide v9, v13, Lr1/M;->a:J

    invoke-static {v9, v10}, Lr1/M;->c(J)Z

    move-result v13

    if-nez v13, :cond_3d

    iget-object v13, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v13, Lw1/h;

    invoke-static {v9, v10}, Lr1/M;->f(J)I

    move-result v8

    invoke-static {v9, v10}, Lr1/M;->e(J)I

    move-result v9

    invoke-virtual {v13, v8, v9}, Lw1/h;->e(II)V

    :cond_3d
    :goto_26
    const-wide/16 v8, 0x0

    if-nez v3, :cond_3f

    if-nez v6, :cond_3e

    if-nez v2, :cond_3e

    goto :goto_27

    :cond_3e
    move-object v6, v7

    const/4 v2, 0x0

    const/4 v13, 0x3

    goto :goto_28

    :cond_3f
    :goto_27
    iget-object v2, v1, Lk/t;->K:Ljava/lang/Object;

    check-cast v2, Lw1/h;

    const/4 v3, -0x1

    iput v3, v2, Lw1/h;->d:I

    iput v3, v2, Lw1/h;->e:I

    const/4 v2, 0x0

    const/4 v13, 0x3

    invoke-static {v7, v2, v8, v9, v13}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v6

    :goto_28
    iget-object v3, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v3, Lw1/u;

    iput-object v6, v1, Lk/t;->J:Ljava/lang/Object;

    if-eqz v0, :cond_40

    invoke-virtual {v0, v3, v6}, Lw1/B;->a(Lw1/u;Lw1/u;)V

    :cond_40
    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v10, v64

    if-ne v0, v10, :cond_41

    new-instance v0, Lf0/w0;

    invoke-direct {v0}, Lf0/w0;-><init>()V

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_41
    move-object v6, v0

    check-cast v6, Lf0/w0;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-boolean v3, v6, Lf0/w0;->f:Z

    if-nez v3, :cond_43

    iget-object v3, v6, Lf0/w0;->e:Ljava/lang/Long;

    if-eqz v3, :cond_42

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :cond_42
    const/16 v3, 0x1388

    int-to-long v2, v3

    add-long/2addr v8, v2

    cmp-long v2, v0, v8

    if-lez v2, :cond_44

    :cond_43
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, v6, Lf0/w0;->e:Ljava/lang/Long;

    invoke-virtual {v6, v7}, Lf0/w0;->a(Lw1/u;)V

    :cond_44
    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_45

    invoke-static/range {p17 .. p17}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v0

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_45
    move-object v9, v0

    check-cast v9, LU4/w;

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_46

    new-instance v0, Lc0/b;

    invoke-direct {v0}, Lc0/b;-><init>()V

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_46
    move-object v8, v0

    check-cast v8, Lc0/b;

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v10, :cond_47

    new-instance v0, Lq0/Z;

    invoke-direct {v0, v6}, Lq0/Z;-><init>(Lf0/w0;)V

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_47
    move-object v3, v0

    check-cast v3, Lq0/Z;

    move-object/from16 v2, v68

    iput-object v2, v3, Lq0/Z;->b:LV1/g;

    move-object/from16 v1, v71

    iget-object v0, v1, Lf0/T;->v:Lf0/q;

    iput-object v0, v3, Lq0/Z;->c:LK4/c;

    iput-object v1, v3, Lq0/Z;->d:Lf0/T;

    iget-object v0, v3, Lq0/Z;->e:Lv0/g0;

    invoke-virtual {v0, v7}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    new-instance v0, Lr1/M;

    invoke-direct {v0, v4, v5}, Lr1/M;-><init>(J)V

    iput-object v0, v3, Lq0/Z;->v:Lr1/M;

    sget-object v0, Lh1/n0;->f:Lv0/U0;

    invoke-virtual {v11, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/i0;

    iput-object v0, v3, Lq0/Z;->g:Lh1/i0;

    iput-object v9, v3, Lq0/Z;->h:LU4/w;

    sget-object v0, Lh1/n0;->q:Lv0/U0;

    invoke-virtual {v11, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lh1/L0;

    sget-object v0, Lh1/n0;->l:Lv0/U0;

    invoke-virtual {v11, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LW0/a;

    iput-object v0, v3, Lq0/Z;->j:LW0/a;

    move-object/from16 v5, v57

    iput-object v5, v3, Lq0/Z;->k:LM0/r;

    const/16 v17, 0x1

    xor-int/lit8 v19, p14, 0x1

    invoke-static/range {v19 .. v19}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v4, v3, Lq0/Z;->l:Lv0/g0;

    invoke-virtual {v4, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-static/range {p13 .. p13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object v4, v3, Lq0/Z;->m:Lv0/g0;

    invoke-virtual {v4, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    const v0, 0x753aa269

    invoke-virtual {v11, v0}, Lv0/r;->Z(I)V

    iget-object v0, v12, Lr1/N;->a:Lr1/E;

    iget-object v0, v0, Lr1/E;->k:Ly1/b;

    sget-object v4, Lq0/s;->a:Lv0/U0;

    sget-object v4, Lq0/u;->I:Lq0/u;

    const v13, 0x19a9604b

    invoke-virtual {v11, v13}, Lv0/r;->Z(I)V

    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    move-object/from16 v57, v5

    const/16 v5, 0x1c

    if-ge v13, v5, :cond_48

    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lv0/r;->p(Z)V

    move-object/from16 p16, v6

    move v4, v13

    const/4 v0, 0x0

    goto :goto_29

    :cond_48
    const/4 v13, 0x0

    sget-object v5, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v11, v5}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    sget-object v13, Lq0/s;->a:Lv0/U0;

    invoke-virtual {v11, v13}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LB4/i;

    invoke-virtual {v11, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v21

    invoke-virtual {v11, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v22

    or-int v21, v21, v22

    invoke-virtual {v11, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v22

    or-int v21, v21, v22

    move-object/from16 p16, v6

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v21, :cond_49

    if-ne v6, v10, :cond_4a

    :cond_49
    sget-object v6, Lq0/s;->b:LM2/d;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lq0/r;

    invoke-direct {v6, v13, v5, v4, v0}, Lq0/r;-><init>(LB4/i;Landroid/content/Context;Lq0/u;Ly1/b;)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4a
    move-object v0, v6

    check-cast v0, Lq0/r;

    const/4 v4, 0x0

    invoke-virtual {v11, v4}, Lv0/r;->p(Z)V

    :goto_29
    iput-object v0, v3, Lq0/Z;->i:Lq0/r;

    invoke-virtual {v11, v4}, Lv0/r;->p(Z)V

    sget-object v13, LH0/n;->a:LH0/n;

    invoke-virtual {v11, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v6, v63

    and-int/lit16 v5, v6, 0x1c00

    const/16 v4, 0x800

    if-ne v5, v4, :cond_4b

    move/from16 v4, v17

    goto :goto_2a

    :cond_4b
    const/4 v4, 0x0

    :goto_2a
    or-int/2addr v0, v4

    and-int v4, v6, v18

    move-object/from16 v71, v1

    const/16 v1, 0x4000

    if-ne v4, v1, :cond_4c

    move/from16 v1, v17

    goto :goto_2b

    :cond_4c
    const/4 v1, 0x0

    :goto_2b
    or-int/2addr v0, v1

    move-object/from16 v1, v58

    invoke-virtual {v11, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    or-int v0, v0, v18

    move/from16 v12, v66

    const/4 v15, 0x4

    if-ne v12, v15, :cond_4d

    move/from16 v18, v17

    goto :goto_2c

    :cond_4d
    const/16 v18, 0x0

    :goto_2c
    or-int v0, v0, v18

    and-int/lit8 v18, v6, 0x70

    xor-int/lit8 v15, v18, 0x30

    move-object/from16 v58, v1

    const/16 v1, 0x20

    if-le v15, v1, :cond_4f

    move-object/from16 v1, p11

    invoke-virtual {v11, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_4e

    goto :goto_2d

    :cond_4e
    move/from16 v18, v4

    goto :goto_2e

    :cond_4f
    move-object/from16 v1, p11

    :goto_2d
    and-int/lit8 v1, v6, 0x30

    move/from16 v18, v4

    const/16 v4, 0x20

    if-ne v1, v4, :cond_50

    :goto_2e
    move/from16 v1, v17

    goto :goto_2f

    :cond_50
    const/4 v1, 0x0

    :goto_2f
    or-int/2addr v0, v1

    invoke-virtual {v11, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_52

    if-ne v1, v10, :cond_51

    goto :goto_30

    :cond_51
    move-object/from16 v26, p16

    move-object/from16 v68, v2

    move-object/from16 v22, v3

    move/from16 v72, v5

    move/from16 v25, v6

    move-object/from16 v17, v8

    move-object/from16 v21, v9

    move-object/from16 v73, v10

    move/from16 v66, v12

    move-object/from16 v59, v14

    move/from16 p16, v15

    move-object/from16 v14, v57

    move-object/from16 v15, p6

    goto :goto_31

    :cond_52
    :goto_30
    new-instance v4, Lf0/p;

    move-object v0, v4

    move-object/from16 v59, v14

    move-object/from16 v21, v71

    move-object/from16 v14, p11

    move-object/from16 v1, v21

    move-object/from16 v68, v2

    move/from16 v2, p13

    move-object/from16 v22, v3

    move/from16 v3, p14

    move/from16 v66, v12

    move-object v12, v4

    move-object/from16 v4, v58

    move/from16 v72, v5

    move-object/from16 v14, v57

    move-object/from16 v5, p0

    move-object/from16 v26, p16

    move/from16 v25, v6

    move-object/from16 v6, p11

    move-object/from16 v7, v68

    move-object/from16 v17, v8

    move-object/from16 v8, v22

    move/from16 p16, v15

    move-object/from16 v15, v21

    move-object/from16 v21, v9

    move-object/from16 v73, v10

    move-object/from16 v71, v15

    move-object/from16 v15, p6

    move-object/from16 v10, v17

    invoke-direct/range {v0 .. v10}, Lf0/p;-><init>(Lf0/T;ZZLw1/v;Lw1/u;Lw1/k;LV1/g;Lq0/Z;LU4/w;Lc0/b;)V

    invoke-virtual {v11, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v12

    :goto_31
    check-cast v1, LK4/c;

    invoke-static {v13, v14}, Landroidx/compose/ui/focus/a;->a(LH0/q;LM0/r;)LH0/q;

    move-result-object v0

    invoke-static {v0, v1}, Landroidx/compose/ui/focus/a;->b(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    move/from16 v12, p13

    invoke-static {v0, v12, v15}, Landroidx/compose/foundation/a;->e(LH0/q;ZLW/i;)LH0/q;

    move-result-object v10

    if-eqz v12, :cond_53

    if-nez p14, :cond_53

    const/4 v3, 0x1

    goto :goto_32

    :cond_53
    const/4 v3, 0x0

    :goto_32
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0, v11}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v9

    sget-object v7, Lx4/n;->a:Lx4/n;

    invoke-virtual {v11, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v8, v71

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v6, v58

    invoke-virtual {v11, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v5, v22

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move/from16 v4, p16

    const/16 v1, 0x20

    move-object/from16 v22, v14

    move-object/from16 v14, p11

    if-le v4, v1, :cond_54

    invoke-virtual {v11, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_55

    :cond_54
    and-int/lit8 v2, v25, 0x30

    if-ne v2, v1, :cond_56

    :cond_55
    const/4 v3, 0x1

    goto :goto_33

    :cond_56
    const/4 v3, 0x0

    :goto_33
    or-int/2addr v0, v3

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v3, v73

    if-nez v0, :cond_58

    if-ne v1, v3, :cond_57

    goto :goto_34

    :cond_57
    move-object v14, v3

    move/from16 v74, v4

    move-object/from16 v75, v6

    move-object/from16 v28, v9

    move-object/from16 p16, v10

    move-object v9, v5

    goto :goto_35

    :cond_58
    :goto_34
    new-instance v2, Lf0/s;

    const/16 v27, 0x0

    move-object v0, v2

    move-object v1, v8

    move-object/from16 p16, v10

    move-object v10, v2

    move-object v2, v9

    move-object v14, v3

    move-object v3, v6

    move/from16 v74, v4

    move-object v4, v5

    move-object/from16 v28, v9

    move-object v9, v5

    move-object/from16 v5, p11

    move-object/from16 v75, v6

    move-object/from16 v6, v27

    invoke-direct/range {v0 .. v6}, Lf0/s;-><init>(Lf0/T;Lv0/Y;Lw1/v;Lq0/Z;Lw1/k;LB4/d;)V

    invoke-virtual {v11, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v10

    :goto_35
    check-cast v1, LK4/e;

    invoke-static {v1, v7, v11}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_59

    if-ne v1, v14, :cond_5a

    :cond_59
    new-instance v1, Lf0/q;

    const/4 v0, 0x0

    invoke-direct {v1, v8, v0}, Lf0/q;-><init>(Lf0/T;I)V

    invoke-virtual {v11, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5a
    check-cast v1, LK4/c;

    const v0, 0x845fed

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v2, LT2/F;

    const/4 v10, 0x1

    invoke-direct {v2, v10, v1}, LT2/F;-><init>(ILK4/c;)V

    invoke-static {v13, v0, v2}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v7

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v2, v18

    const/16 v1, 0x4000

    if-ne v2, v1, :cond_5b

    move v3, v10

    goto :goto_36

    :cond_5b
    const/4 v3, 0x0

    :goto_36
    or-int/2addr v0, v3

    move/from16 v6, v72

    const/16 v1, 0x800

    if-ne v6, v1, :cond_5c

    move v3, v10

    goto :goto_37

    :cond_5c
    const/4 v3, 0x0

    :goto_37
    or-int/2addr v0, v3

    move-object/from16 v5, v68

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_5e

    if-ne v1, v14, :cond_5d

    goto :goto_38

    :cond_5d
    move-object/from16 v68, v5

    move/from16 v76, v6

    goto :goto_39

    :cond_5e
    :goto_38
    new-instance v4, Lf0/r;

    move-object v0, v4

    move-object v1, v8

    move-object/from16 v2, v22

    move/from16 v3, p14

    move-object v10, v4

    move/from16 v4, p13

    move-object/from16 v68, v5

    move-object v5, v9

    move/from16 v76, v6

    move-object/from16 v6, v68

    invoke-direct/range {v0 .. v6}, Lf0/r;-><init>(Lf0/T;LM0/r;ZZLq0/Z;LV1/g;)V

    invoke-virtual {v11, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v10

    :goto_39
    check-cast v1, LK4/c;

    if-eqz v12, :cond_5f

    new-instance v0, LT/d0;

    const/4 v10, 0x2

    invoke-direct {v0, v1, v10, v15}, LT/d0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v7, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v7

    goto :goto_3a

    :cond_5f
    const/4 v10, 0x2

    :goto_3a
    new-instance v0, LP2/b0;

    iget-object v1, v9, Lq0/Z;->z:LT3/h;

    iget-object v2, v9, Lq0/Z;->y:Lq0/U;

    const/4 v6, 0x5

    invoke-direct {v0, v1, v6, v2}, LP2/b0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v3, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v2, v0, v4}, Landroidx/compose/ui/input/pointer/SuspendPointerInputElement;-><init>(Ljava/lang/Object;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;I)V

    invoke-interface {v7, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    sget-object v1, La1/o;->a:La1/n;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/compose/ui/input/pointer/PointerHoverIconModifierElement;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroidx/compose/ui/input/pointer/PointerHoverIconModifierElement;-><init>(Z)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v7

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v5, v66

    if-ne v5, v4, :cond_60

    const/4 v3, 0x1

    goto :goto_3b

    :cond_60
    const/4 v3, 0x0

    :goto_3b
    or-int/2addr v0, v3

    move-object/from16 v4, v68

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_62

    if-ne v1, v14, :cond_61

    goto :goto_3c

    :cond_61
    move-object/from16 v3, p0

    goto :goto_3d

    :cond_62
    :goto_3c
    new-instance v1, LE0/f;

    const/16 v0, 0xb

    move-object/from16 v3, p0

    invoke-direct {v1, v8, v3, v4, v0}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v11, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_3d
    check-cast v1, LK4/c;

    invoke-static {v13, v1}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v18

    invoke-virtual {v11, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v2, v76

    const/16 v1, 0x800

    if-ne v2, v1, :cond_63

    const/4 v1, 0x1

    goto :goto_3e

    :cond_63
    const/4 v1, 0x0

    :goto_3e
    or-int/2addr v0, v1

    move-object/from16 v2, v60

    invoke-virtual {v11, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    const/4 v1, 0x4

    if-ne v5, v1, :cond_64

    const/4 v1, 0x1

    goto :goto_3f

    :cond_64
    const/4 v1, 0x0

    :goto_3f
    or-int/2addr v0, v1

    invoke-virtual {v11, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_66

    if-ne v1, v14, :cond_65

    goto :goto_40

    :cond_65
    move-object/from16 v27, v2

    move-object v15, v3

    move-object/from16 v68, v4

    move/from16 v77, v5

    goto :goto_41

    :cond_66
    :goto_40
    new-instance v1, LM2/N;

    move-object v0, v1

    move-object v10, v1

    move-object v1, v8

    move-object/from16 v27, v2

    move/from16 v2, p13

    move-object v15, v3

    move-object/from16 v3, v27

    move-object/from16 v68, v4

    move-object v4, v9

    move/from16 v77, v5

    move-object/from16 v5, p0

    move-object/from16 v6, v68

    invoke-direct/range {v0 .. v6}, LM2/N;-><init>(Lf0/T;ZLh1/R0;Lq0/Z;Lw1/u;LV1/g;)V

    invoke-virtual {v11, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v10

    :goto_41
    check-cast v1, LK4/c;

    invoke-static {v13, v1}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v29

    new-instance v10, Landroidx/compose/foundation/text/input/internal/CoreTextFieldSemanticsModifier;

    move-object v0, v10

    move-object/from16 v1, v16

    move-object/from16 v2, p0

    move-object v3, v8

    move/from16 v4, p14

    move/from16 v5, p13

    move-object/from16 v6, v68

    move-object/from16 v16, v10

    move-object v10, v7

    move-object v7, v9

    move-object/from16 v30, v10

    move-object v10, v8

    move-object/from16 v8, p11

    move-object/from16 v64, v14

    move-object v14, v9

    move-object/from16 v9, v22

    invoke-direct/range {v0 .. v9}, Landroidx/compose/foundation/text/input/internal/CoreTextFieldSemanticsModifier;-><init>(Lw1/C;Lw1/u;Lf0/T;ZZLV1/g;Lq0/Z;Lw1/k;LM0/r;)V

    if-eqz v12, :cond_68

    if-nez p14, :cond_68

    move-object/from16 v0, v27

    check-cast v0, Lh1/z0;

    iget-object v0, v0, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, v10, Lf0/T;->A:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    iget-wide v0, v0, Lr1/M;->a:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    if-eqz v0, :cond_68

    iget-object v0, v10, Lf0/T;->B:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lr1/M;

    iget-wide v0, v0, Lr1/M;->a:J

    invoke-static {v0, v1}, Lr1/M;->c(J)Z

    move-result v0

    if-nez v0, :cond_67

    goto :goto_42

    :cond_67
    const/4 v3, 0x1

    goto :goto_43

    :cond_68
    :goto_42
    const/4 v3, 0x0

    :goto_43
    if-eqz v3, :cond_69

    new-instance v0, Lf0/f0;

    move-object/from16 v9, p7

    move-object/from16 v8, v68

    invoke-direct {v0, v9, v10, v15, v8}, Lf0/f0;-><init>(LO0/q;Lf0/T;Lw1/u;LV1/g;)V

    invoke-static {v13, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    move-object/from16 v22, v0

    goto :goto_44

    :cond_69
    move-object/from16 v9, p7

    move-object/from16 v8, v68

    move-object/from16 v22, v13

    :goto_44
    invoke-virtual {v11, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_6b

    move-object/from16 v0, v64

    if-ne v1, v0, :cond_6a

    goto :goto_45

    :cond_6a
    const/4 v7, 0x0

    goto :goto_46

    :cond_6b
    move-object/from16 v0, v64

    :goto_45
    new-instance v1, Lf0/n;

    const/4 v7, 0x0

    invoke-direct {v1, v14, v7}, Lf0/n;-><init>(Lq0/Z;I)V

    invoke-virtual {v11, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_46
    check-cast v1, LK4/c;

    invoke-static {v14, v1, v11}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-virtual {v11, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move-object/from16 v2, v75

    invoke-virtual {v11, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    move/from16 v3, v77

    const/4 v4, 0x4

    if-ne v3, v4, :cond_6c

    const/4 v3, 0x1

    goto :goto_47

    :cond_6c
    move v3, v7

    :goto_47
    or-int/2addr v1, v3

    move/from16 v4, v74

    const/16 v3, 0x20

    move-object/from16 v6, p11

    move-object v5, v0

    if-le v4, v3, :cond_6d

    invoke-virtual {v11, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    :cond_6d
    and-int/lit8 v0, v25, 0x30

    if-ne v0, v3, :cond_6f

    :cond_6e
    const/4 v3, 0x1

    goto :goto_48

    :cond_6f
    move v3, v7

    :goto_48
    or-int v0, v1, v3

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_71

    if-ne v1, v5, :cond_70

    goto :goto_49

    :cond_70
    move-object v15, v5

    goto :goto_4a

    :cond_71
    :goto_49
    new-instance v4, LI2/k;

    const/16 v23, 0x7

    move-object v0, v4

    move-object v1, v10

    move-object/from16 v3, p0

    move-object v7, v4

    move-object/from16 v4, p11

    move-object v15, v5

    move/from16 v5, v23

    invoke-direct/range {v0 .. v5}, LI2/k;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v11, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v7

    :goto_4a
    check-cast v1, LK4/c;

    invoke-static {v6, v1, v11}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    move/from16 v7, p9

    const/4 v0, 0x1

    if-ne v7, v0, :cond_72

    const/4 v5, 0x1

    goto :goto_4b

    :cond_72
    const/4 v5, 0x0

    :goto_4b
    iget v4, v6, Lw1/k;->e:I

    new-instance v3, Lf0/l0;

    iget-object v2, v10, Lf0/T;->v:Lf0/q;

    move-object v0, v3

    move-object v1, v10

    move-object/from16 v23, v2

    move-object v2, v14

    move-object v12, v3

    move-object/from16 v3, p0

    move/from16 v25, v4

    move/from16 v4, v19

    move-object/from16 v19, v14

    move-object v14, v6

    move-object v6, v8

    const/16 v31, 0x0

    move-object/from16 v7, v26

    move-object/from16 v26, v8

    move-object/from16 v8, v23

    move/from16 v9, v25

    invoke-direct/range {v0 .. v9}, Lf0/l0;-><init>(Lf0/T;Lq0/Z;Lw1/u;ZZLV1/g;Lf0/w0;Lf0/q;I)V

    invoke-static {v13, v12}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    const/4 v1, 0x7

    iget v2, v14, Lw1/k;->d:I

    invoke-static {v2, v1}, Lw1/m;->a(II)Z

    move-result v1

    if-nez v1, :cond_73

    const/16 v1, 0x8

    invoke-static {v2, v1}, Lw1/m;->a(II)Z

    move-result v1

    if-nez v1, :cond_73

    const/4 v3, 0x1

    goto :goto_4c

    :cond_73
    move/from16 v3, v31

    :goto_4c
    invoke-interface/range {v28 .. v28}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {v11, v3}, Lv0/r;->g(Z)Z

    move-result v2

    move-object/from16 v9, v69

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_74

    if-ne v4, v15, :cond_75

    :cond_74
    new-instance v4, Ld0/a;

    invoke-direct {v4, v3, v9}, Ld0/a;-><init>(ZLo0/e;)V

    invoke-virtual {v11, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_75
    check-cast v4, LK4/a;

    invoke-static {v1, v3, v4}, Landroidx/compose/foundation/text/handwriting/a;->a(ZZLK4/a;)LH0/q;

    move-result-object v1

    sget-object v2, Lf0/g;->a:Lv0/B;

    invoke-virtual {v11, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LO0/u;

    iget-wide v2, v2, LO0/u;->a:J

    invoke-virtual {v11, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v11, v2, v3}, Lv0/r;->e(J)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual/range {p17 .. p17}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_77

    if-ne v5, v15, :cond_76

    goto :goto_4d

    :cond_76
    const/4 v4, 0x1

    goto :goto_4e

    :cond_77
    :goto_4d
    new-instance v5, Lb0/s;

    const/4 v4, 0x1

    invoke-direct {v5, v10, v2, v3, v4}, Lb0/s;-><init>(Ljava/lang/Object;JI)V

    invoke-virtual {v11, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_4e
    check-cast v5, LK4/c;

    invoke-static {v13, v5}, Landroidx/compose/ui/draw/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    move-object/from16 v15, p2

    invoke-interface {v15, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    move-object/from16 v12, v19

    invoke-static {v2, v9, v10, v12}, Landroidx/compose/foundation/text/input/internal/a;->a(LH0/q;Lo0/e;Lf0/T;Lq0/Z;)LH0/q;

    move-result-object v2

    invoke-interface {v2, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    move-object/from16 v2, p16

    invoke-interface {v1, v2}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v1

    new-instance v2, LF0/a;

    move-object/from16 v3, v59

    const/4 v5, 0x5

    invoke-direct {v2, v3, v5, v10}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v1, v2}, Landroidx/compose/ui/input/key/a;->b(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    new-instance v2, LF0/a;

    const/4 v3, 0x4

    invoke-direct {v2, v10, v3, v12}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v1, v2}, Landroidx/compose/ui/input/key/a;->b(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    invoke-interface {v1, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, Lf0/r0;

    move-object/from16 v9, p6

    move/from16 v8, p13

    move-object/from16 v6, v70

    invoke-direct {v1, v6, v8, v9}, Lf0/r0;-><init>(Lf0/s0;ZLW/i;)V

    invoke-static {v0, v1}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v0

    move-object/from16 v1, v30

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    new-instance v1, LV2/w0;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v10}, LV2/w0;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Landroidx/compose/ui/layout/a;->c(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    new-instance v1, LX2/f;

    move-object/from16 v2, v21

    const/4 v3, 0x3

    invoke-direct {v1, v12, v3, v2}, LX2/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0, v1}, Landroidx/compose/foundation/text/contextmenu/modifier/a;->a(LH0/q;LX2/f;)LH0/q;

    move-result-object v7

    if-eqz v8, :cond_78

    invoke-virtual {v10}, Lf0/T;->b()Z

    move-result v0

    if-eqz v0, :cond_78

    iget-object v0, v10, Lf0/T;->q:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_78

    move-object/from16 v0, v27

    check-cast v0, Lh1/z0;

    iget-object v0, v0, Lh1/z0;->a:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_78

    move/from16 v31, v4

    :cond_78
    if-eqz v31, :cond_7a

    invoke-static {}, LT/k0;->a()Z

    move-result v0

    if-nez v0, :cond_79

    goto :goto_4f

    :cond_79
    new-instance v0, Lf0/u0;

    const/4 v1, 0x4

    invoke-direct {v0, v1, v12}, Lf0/u0;-><init>(ILjava/lang/Object;)V

    invoke-static {v13, v0}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v13

    :cond_7a
    :goto_4f
    new-instance v5, Lf0/w;

    move-object v0, v5

    move-object/from16 v1, p15

    move-object v2, v10

    move-object/from16 v3, p3

    move/from16 v4, p10

    move-object v10, v5

    move/from16 v5, p9

    move-object/from16 v78, v7

    move-object/from16 v7, p0

    move-object/from16 v8, p4

    move-object/from16 v9, v22

    move-object/from16 v79, v10

    move-object/from16 v10, v18

    move-object/from16 v11, v29

    move-object/from16 v16, v12

    move-object v12, v13

    move-object/from16 v13, v17

    move-object/from16 v15, v16

    move-object v14, v15

    move-object/from16 v80, v15

    move/from16 v15, v31

    move/from16 v16, p14

    move-object/from16 v17, p5

    move-object/from16 v18, v26

    move-object/from16 v19, v20

    invoke-direct/range {v0 .. v19}, Lf0/w;-><init>(LK4/f;Lf0/T;Lr1/N;IILf0/s0;Lw1/u;LD/c;LH0/q;LH0/q;LH0/q;LH0/q;Lc0/b;Lq0/Z;ZZLK4/c;LV1/g;LD1/c;)V

    const v0, -0x308d4209

    move-object/from16 v1, p17

    move-object/from16 v2, v79

    invoke-static {v0, v2, v1}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    move-object/from16 v3, v78

    move-object/from16 v2, v80

    const/16 v4, 0x180

    invoke-static {v3, v2, v0, v1, v4}, Lf0/O;->e(LH0/q;Lq0/Z;LD0/g;Lv0/r;I)V

    move-object/from16 v17, v24

    goto :goto_50

    :cond_7b
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no recompose scope found"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7c
    move-object v1, v2

    invoke-virtual/range {p17 .. p17}, Lv0/r;->U()V

    move-object/from16 v17, p16

    :goto_50
    invoke-virtual/range {p17 .. p17}, Lv0/r;->t()Lv0/p0;

    move-result-object v15

    if-eqz v15, :cond_7d

    new-instance v14, Lf0/o;

    move-object v0, v14

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move-object/from16 v12, p11

    move-object/from16 v13, p12

    move-object/from16 v81, v14

    move/from16 v14, p13

    move-object/from16 v82, v15

    move/from16 v15, p14

    move-object/from16 v16, p15

    move/from16 v18, p18

    move/from16 v19, p19

    invoke-direct/range {v0 .. v19}, Lf0/o;-><init>(Lw1/u;LK4/c;LH0/q;Lr1/N;LD/c;LK4/c;LW/i;LO0/q;ZIILw1/k;Lf0/Q;ZZLK4/f;Lf0/s0;II)V

    move-object/from16 v1, v81

    move-object/from16 v0, v82

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_7d
    return-void
.end method

.method public static final e(LH0/q;Lq0/Z;LD0/g;Lv0/r;I)V
    .locals 8

    const v0, 0x795d8dec

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p4, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p3, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    const/4 v3, 0x1

    if-eq v1, v2, :cond_6

    move v1, v3

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p3, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, LH0/c;->I:LH0/h;

    invoke-static {v1, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v4, p3, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {p0, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v7, p3, Lv0/r;->S:Z

    if-eqz v7, :cond_7

    invoke-virtual {p3, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_7
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_5
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v4, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v4, p3, Lv0/r;->S:Z

    if-nez v4, :cond_8

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    :cond_8
    invoke-static {v2, p3, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v5, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0x7e

    invoke-static {p1, p2, p3, v0}, Lf0/O;->c(Lq0/Z;LD0/g;Lv0/r;I)V

    invoke-virtual {p3, v3}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_a
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_6
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_b

    new-instance v6, LD0/d;

    const/16 v5, 0xb

    move-object v0, v6

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;LD0/g;II)V

    iput-object v6, p3, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final f(Lq0/Z;ZLv0/r;I)V
    .locals 10

    const v0, 0x25552d88

    invoke-virtual {p2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p3, 0x6

    if-nez v0, :cond_1

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, p3

    goto :goto_1

    :cond_1
    move v0, p3

    :goto_1
    and-int/lit8 v1, p3, 0x30

    const/16 v2, 0x20

    if-nez v1, :cond_3

    invoke-virtual {p2, p1}, Lv0/r;->g(Z)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit8 v1, v0, 0x13

    const/4 v3, 0x1

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-eq v1, v4, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v5

    :goto_3
    and-int/lit8 v4, v0, 0x1

    invoke-virtual {p2, v4, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_f

    if-eqz p1, :cond_e

    const v1, 0x5b2e7f11

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    iget-object v1, p0, Lq0/Z;->d:Lf0/T;

    const/4 v4, 0x0

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lf0/T;->d()Lf0/v0;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v1, v1, Lf0/v0;->a:Lr1/J;

    iget-object v6, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v6, :cond_5

    iget-boolean v6, v6, Lf0/T;->p:Z

    goto :goto_4

    :cond_5
    move v6, v3

    :goto_4
    if-nez v6, :cond_6

    move-object v4, v1

    :cond_6
    if-nez v4, :cond_8

    const v0, 0x5b336eeb

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    :cond_7
    :goto_5
    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto/16 :goto_9

    :cond_8
    const v1, 0x5b336eec

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v1

    iget-wide v6, v1, Lw1/u;->b:J

    invoke-static {v6, v7}, Lr1/M;->c(J)Z

    move-result v1

    if-nez v1, :cond_b

    const v1, 0x7dc11ac6

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    iget-object v1, p0, Lq0/Z;->b:LV1/g;

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v6

    iget-wide v6, v6, Lw1/u;->b:J

    shr-long/2addr v6, v2

    long-to-int v2, v6

    invoke-virtual {v1, v2}, LV1/g;->a(I)I

    iget-object v1, p0, Lq0/Z;->b:LV1/g;

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v6

    iget-wide v6, v6, Lw1/u;->b:J

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    long-to-int v6, v6

    invoke-virtual {v1, v6}, LV1/g;->a(I)I

    invoke-virtual {v4, v2}, Lr1/J;->a(I)LC1/j;

    move-result-object v1

    sub-int/2addr v6, v3

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v4, v2}, Lr1/J;->a(I)LC1/j;

    move-result-object v2

    iget-object v4, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v4, :cond_9

    iget-object v4, v4, Lf0/T;->m:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-ne v4, v3, :cond_9

    const v4, 0x7dc77b9a

    invoke-virtual {p2, v4}, Lv0/r;->Z(I)V

    shl-int/lit8 v4, v0, 0x6

    and-int/lit16 v4, v4, 0x380

    or-int/lit8 v4, v4, 0x6

    invoke-static {v3, v1, p0, p2, v4}, LP3/q0;->a(ZLC1/j;Lq0/Z;Lv0/r;I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_9
    const v1, 0x7dcb87ae

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    :goto_6
    iget-object v1, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v1, :cond_a

    iget-object v1, v1, Lf0/T;->n:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-ne v1, v3, :cond_a

    const v1, 0x7dcccf7b

    invoke-virtual {p2, v1}, Lv0/r;->Z(I)V

    shl-int/lit8 v0, v0, 0x6

    and-int/lit16 v0, v0, 0x380

    or-int/lit8 v0, v0, 0x6

    invoke-static {v5, v2, p0, p2, v0}, LP3/q0;->a(ZLC1/j;Lq0/Z;Lv0/r;I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_a
    const v0, 0x7dd0d7ce    # 3.4699993E37f

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    :goto_7
    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_b
    const v0, 0x7dd12d0e

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    :goto_8
    iget-object v0, p0, Lq0/Z;->d:Lf0/T;

    if-eqz v0, :cond_7

    iget-object v1, p0, Lq0/Z;->t:Lw1/u;

    iget-object v1, v1, Lw1/u;->a:Lr1/g;

    iget-object v1, v1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-object v2, v2, Lw1/u;->a:Lr1/g;

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, v0, Lf0/T;->l:Lv0/g0;

    if-nez v1, :cond_c

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v2, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_c
    invoke-virtual {v0}, Lf0/T;->b()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lq0/Z;->r()V

    goto/16 :goto_5

    :cond_d
    invoke-virtual {p0}, Lq0/Z;->o()V

    goto/16 :goto_5

    :goto_9
    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    goto :goto_a

    :cond_e
    const v0, 0x768ee72a

    invoke-virtual {p2, v0}, Lv0/r;->Z(I)V

    invoke-virtual {p2, v5}, Lv0/r;->p(Z)V

    invoke-virtual {p0}, Lq0/Z;->o()V

    goto :goto_a

    :cond_f
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_a
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_10

    new-instance v0, LV2/i;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, p3, v1}, LV2/i;-><init>(Ljava/lang/Object;ZII)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final g(Lq0/Z;Lv0/r;I)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    const/4 v9, 0x3

    const/4 v1, 0x4

    const v2, -0x5597ad88

    invoke-virtual {v7, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v8, 0x6

    const/4 v3, 0x2

    if-nez v2, :cond_1

    invoke-virtual {v7, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    or-int/2addr v2, v8

    goto :goto_1

    :cond_1
    move v2, v8

    :goto_1
    and-int/lit8 v4, v2, 0x3

    const/4 v5, 0x1

    const/4 v10, 0x0

    if-eq v4, v3, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    move v4, v10

    :goto_2
    and-int/2addr v2, v5

    invoke-virtual {v7, v2, v4}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_d

    iget-object v2, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v2, :cond_c

    iget-object v2, v2, Lf0/T;->o:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-ne v2, v5, :cond_c

    invoke-virtual/range {p0 .. p0}, Lq0/Z;->m()Lr1/g;

    move-result-object v2

    if-eqz v2, :cond_c

    iget-object v2, v2, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_c

    const v2, -0x7de79b68

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-nez v2, :cond_3

    if-ne v4, v5, :cond_4

    :cond_3
    new-instance v4, Lq0/S;

    invoke-direct {v4, v0}, Lq0/S;-><init>(Lq0/Z;)V

    invoke-virtual {v7, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    check-cast v4, Lf0/d0;

    sget-object v2, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v7, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/c;

    iget-object v6, v0, Lq0/Z;->b:LV1/g;

    invoke-virtual/range {p0 .. p0}, Lq0/Z;->n()Lw1/u;

    move-result-object v11

    iget-wide v11, v11, Lw1/u;->b:J

    sget v13, Lr1/M;->c:I

    const/16 v13, 0x20

    shr-long/2addr v11, v13

    long-to-int v11, v11

    invoke-virtual {v6, v11}, LV1/g;->a(I)I

    iget-object v6, v0, Lq0/Z;->d:Lf0/T;

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lf0/T;->d()Lf0/v0;

    move-result-object v6

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    :goto_3
    invoke-static {v6}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v6, v6, Lf0/v0;->a:Lr1/J;

    iget-object v12, v6, Lr1/J;->a:Lr1/I;

    iget-object v12, v12, Lr1/I;->a:Lr1/g;

    iget-object v12, v12, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    invoke-static {v11, v10, v12}, LO3/y3;->e(III)I

    move-result v11

    invoke-virtual {v6, v11}, Lr1/J;->c(I)LN0/c;

    move-result-object v6

    sget v11, Lf0/g0;->a:F

    invoke-interface {v2, v11}, LD1/c;->o0(F)F

    move-result v2

    int-to-float v11, v3

    div-float/2addr v2, v11

    iget v11, v6, LN0/c;->a:F

    add-float/2addr v2, v11

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v11, v2

    iget v2, v6, LN0/c;->d:F

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v14, v2

    shl-long/2addr v11, v13

    const-wide v16, 0xffffffffL

    and-long v13, v14, v16

    or-long/2addr v11, v13

    invoke-virtual {v7, v11, v12}, Lv0/r;->e(J)Z

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v2, :cond_6

    if-ne v6, v5, :cond_7

    :cond_6
    new-instance v6, Lf0/z;

    invoke-direct {v6, v11, v12}, Lf0/z;-><init>(J)V

    invoke-virtual {v7, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object v2, v6

    check-cast v2, Lq0/j;

    sget-object v6, LH0/n;->a:LH0/n;

    invoke-virtual {v7, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual {v7, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_8

    if-ne v14, v5, :cond_9

    :cond_8
    new-instance v14, LP2/b0;

    invoke-direct {v14, v4, v1, v0}, LP2/b0;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v14, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v6, v4, v14}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    invoke-virtual {v7, v11, v12}, Lv0/r;->e(J)Z

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v4, :cond_a

    if-ne v6, v5, :cond_b

    :cond_a
    new-instance v6, LM2/k;

    invoke-direct {v6, v3, v11, v12}, LM2/k;-><init>(IJ)V

    invoke-virtual {v7, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v6, LK4/c;

    invoke-static {v1, v6}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v3

    const/4 v6, 0x0

    const-wide/16 v4, 0x0

    move-object v1, v2

    move-object v2, v3

    move-wide v3, v4

    move-object/from16 v5, p1

    invoke-static/range {v1 .. v6}, Lf0/e;->a(Lq0/j;LH0/q;JLv0/r;I)V

    invoke-virtual {v7, v10}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_c
    const v1, -0x7dd3a296

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v10}, Lv0/r;->p(Z)V

    goto :goto_4

    :cond_d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_4
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v1

    if-eqz v1, :cond_e

    new-instance v2, LP2/k;

    invoke-direct {v2, v8, v9, v0}, LP2/k;-><init>(IILjava/lang/Object;)V

    iput-object v2, v1, Lv0/p0;->d:LK4/e;

    :cond_e
    return-void
.end method

.method public static final h(Le1/W;ILw1/C;Lr1/J;ZI)LN0/c;
    .locals 1

    if-eqz p3, :cond_0

    iget-object p2, p2, Lw1/C;->b:LV1/g;

    invoke-virtual {p2, p1}, LV1/g;->a(I)I

    invoke-virtual {p3, p1}, Lr1/J;->c(I)LN0/c;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, LN0/c;->e:LN0/c;

    :goto_0
    sget p2, Lf0/g0;->a:F

    invoke-interface {p0, p2}, LD1/c;->A(F)I

    move-result p0

    iget p2, p1, LN0/c;->a:F

    if-eqz p4, :cond_1

    int-to-float p3, p5

    sub-float/2addr p3, p2

    int-to-float v0, p0

    sub-float/2addr p3, v0

    goto :goto_1

    :cond_1
    move p3, p2

    :goto_1
    if-eqz p4, :cond_2

    int-to-float p0, p5

    sub-float/2addr p0, p2

    goto :goto_2

    :cond_2
    int-to-float p0, p0

    add-float/2addr p0, p2

    :goto_2
    new-instance p2, LN0/c;

    iget p4, p1, LN0/c;->b:F

    iget p1, p1, LN0/c;->d:F

    invoke-direct {p2, p3, p4, p0, p1}, LN0/c;-><init>(FFFF)V

    return-object p2
.end method

.method public static final i(ILandroid/view/KeyEvent;)Z
    .locals 2

    invoke-static {p1}, LY0/c;->a(Landroid/view/KeyEvent;)J

    move-result-wide v0

    const/16 p1, 0x20

    shr-long/2addr v0, p1

    long-to-int p1, v0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final j(F)I
    .locals 2

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static final k(Lf0/T;)V
    .locals 6

    iget-object v0, p0, Lf0/T;->e:Lw1/B;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, p0, Lf0/T;->d:Lk/t;

    iget-object v2, v2, Lk/t;->J:Ljava/lang/Object;

    check-cast v2, Lw1/u;

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    invoke-static {v2, v1, v3, v4, v5}, Lw1/u;->a(Lw1/u;Lr1/g;JI)Lw1/u;

    move-result-object v2

    iget-object v3, p0, Lf0/T;->v:Lf0/q;

    invoke-virtual {v3, v2}, Lf0/q;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v0, Lw1/B;->a:Lw1/v;

    iget-object v3, v2, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_0
    invoke-virtual {v3, v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v0, v2, Lw1/v;->a:Lw1/p;

    invoke-interface {v0}, Lw1/p;->e()V

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v0, :cond_0

    :cond_2
    :goto_0
    iput-object v1, p0, Lf0/T;->e:Lw1/B;

    return-void
.end method

.method public static final l(LD/c;Lr1/g;)Lw1/C;
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    iget-object v0, p1, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x64

    invoke-static {p0, v2}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_0

    invoke-static {v5, v1, v5}, Lf0/O;->v(III)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    invoke-static {p0, v1, p0}, Lf0/O;->v(III)V

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :goto_1
    if-ge v4, v2, :cond_1

    invoke-static {v4, p0, v4}, Lf0/O;->w(III)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    invoke-static {v1, p0, v1}, Lf0/O;->w(III)V

    new-instance p0, Lw1/C;

    new-instance v1, LV1/g;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-direct {v1, v2, v0}, LV1/g;-><init>(II)V

    invoke-direct {p0, p1, v1}, Lw1/C;-><init>(Lr1/g;LV1/g;)V

    return-object p0
.end method

.method public static final m(ILjava/lang/String;)I
    .locals 11

    invoke-static {}, Lf0/O;->q()Li2/i;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Li2/i;->c()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_0

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    const-string v2, "Not initialized yet"

    invoke-static {v2, v4}, LO3/S3;->e(Ljava/lang/String;Z)V

    const-string v2, "charSequence cannot be null"

    invoke-static {p1, v2}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Li2/i;->e:Li2/f;

    iget-object v4, v0, Li2/f;->b:LB/d;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, -0x1

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt p0, v2, :cond_1

    goto :goto_1

    :cond_1
    instance-of v2, p1, Landroid/text/Spanned;

    if-eqz v2, :cond_2

    move-object v2, p1

    check-cast v2, Landroid/text/Spanned;

    add-int/lit8 v5, p0, 0x1

    const-class v6, Li2/w;

    invoke-interface {v2, p0, v5, v6}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Li2/w;

    array-length v6, v5

    if-lez v6, :cond_2

    aget-object v3, v5, v3

    invoke-interface {v2, v3}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    move-result v2

    goto :goto_2

    :cond_2
    add-int/lit8 v2, p0, -0x10

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v3, p0, 0x10

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v7

    new-instance v10, Li2/o;

    invoke-direct {v10, p0}, Li2/o;-><init>(I)V

    const v8, 0x7fffffff

    const/4 v9, 0x1

    move-object v5, p1

    invoke-virtual/range {v4 .. v10}, LB/d;->x(Ljava/lang/CharSequence;IIIZLi2/n;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Li2/o;

    iget v2, v2, Li2/o;->K:I

    goto :goto_2

    :cond_3
    :goto_1
    move v2, v0

    :goto_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-ne v2, v0, :cond_4

    goto :goto_3

    :cond_4
    move-object v1, v3

    :cond_5
    :goto_3
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_6
    invoke-static {}, Ljava/text/BreakIterator;->getCharacterInstance()Ljava/text/BreakIterator;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/text/BreakIterator;->following(I)I

    move-result p0

    return p0
.end method

.method public static final n(Ljava/lang/CharSequence;I)I
    .locals 3

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    :goto_0
    if-ge p1, v0, :cond_1

    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    return p0
.end method

.method public static final o(Ljava/lang/CharSequence;I)I
    .locals 2

    :goto_0
    if-lez p1, :cond_1

    add-int/lit8 v0, p1, -0x1

    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    return p1

    :cond_0
    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static final p(ILjava/lang/String;)I
    .locals 4

    invoke-static {}, Lf0/O;->q()Li2/i;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    add-int/lit8 v2, p0, -0x1

    const/4 v3, 0x0

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0, p1, v2}, Li2/i;->b(Ljava/lang/CharSequence;I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :cond_1
    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_2
    invoke-static {}, Ljava/text/BreakIterator;->getCharacterInstance()Ljava/text/BreakIterator;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/text/BreakIterator;->setText(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/text/BreakIterator;->preceding(I)I

    move-result p0

    return p0
.end method

.method public static final q()Li2/i;
    .locals 4

    invoke-static {}, Li2/i;->d()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v0

    invoke-virtual {v0}, Li2/i;->c()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    move-object v1, v0

    :cond_0
    return-object v1
.end method

.method public static final r(Lf0/T;Lw1/u;LV1/g;)V
    .locals 11

    invoke-static {}, Li4/b;->q()LF0/h;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LF0/h;->e()LK4/c;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0}, Li4/b;->r(LF0/h;)LF0/h;

    move-result-object v2

    :try_start_0
    invoke-virtual {p0}, Lf0/T;->d()Lf0/v0;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_1

    invoke-static {v0, v2, v1}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    return-void

    :cond_1
    :try_start_1
    iget-object v8, p0, Lf0/T;->e:Lw1/B;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v8, :cond_2

    invoke-static {v0, v2, v1}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    return-void

    :cond_2
    :try_start_2
    invoke-virtual {p0}, Lf0/T;->c()Le1/v;

    move-result-object v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v7, :cond_3

    invoke-static {v0, v2, v1}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    return-void

    :cond_3
    :try_start_3
    iget-object v5, p0, Lf0/T;->a:Lf0/c0;

    iget-object v6, v3, Lf0/v0;->a:Lr1/J;

    invoke-virtual {p0}, Lf0/T;->b()Z

    move-result v9

    move-object v4, p1

    move-object v10, p2

    invoke-static/range {v4 .. v10}, Lf0/O;->s(Lw1/u;Lf0/c0;Lr1/J;Le1/v;Lw1/B;ZLV1/g;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-static {v0, v2, v1}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    return-void

    :catchall_0
    move-exception p0

    invoke-static {v0, v2, v1}, Li4/b;->t(LF0/h;LF0/h;LK4/c;)V

    throw p0
.end method

.method public static s(Lw1/u;Lf0/c0;Lr1/J;Le1/v;Lw1/B;ZLV1/g;)V
    .locals 5

    if-nez p5, :cond_0

    return-void

    :cond_0
    iget-wide v0, p0, Lw1/u;->b:J

    invoke-static {v0, v1}, Lr1/M;->e(J)I

    move-result p0

    invoke-virtual {p6, p0}, LV1/g;->a(I)I

    sget-object p5, Lf0/h0;->a:Ljava/lang/String;

    iget-object p5, p2, Lr1/J;->a:Lr1/I;

    iget-object p5, p5, Lr1/I;->a:Lr1/g;

    iget-object p5, p5, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p5

    const-wide v0, 0xffffffffL

    if-ge p0, p5, :cond_1

    invoke-virtual {p2, p0}, Lr1/J;->b(I)LN0/c;

    move-result-object p0

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p2, p0}, Lr1/J;->b(I)LN0/c;

    move-result-object p0

    goto :goto_0

    :cond_2
    iget-object p0, p1, Lf0/c0;->g:LD1/c;

    iget-object p2, p1, Lf0/c0;->h:Lv1/m;

    iget-object p1, p1, Lf0/c0;->b:Lr1/N;

    invoke-static {p1, p0, p2}, Lf0/h0;->b(Lr1/N;LD1/c;Lv1/m;)J

    move-result-wide p0

    new-instance p2, LN0/c;

    and-long/2addr p0, v0

    long-to-int p0, p0

    int-to-float p0, p0

    const/4 p1, 0x0

    const/high16 p5, 0x3f800000    # 1.0f

    invoke-direct {p2, p1, p1, p5, p0}, LN0/c;-><init>(FFFF)V

    move-object p0, p2

    :goto_0
    iget p1, p0, LN0/c;->a:F

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long p5, p2

    iget p2, p0, LN0/c;->b:F

    invoke-static {p2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr p5, v4

    and-long/2addr v2, v0

    or-long/2addr p5, v2

    invoke-interface {p3, p5, p6}, Le1/v;->j0(J)J

    move-result-wide p5

    shr-long v2, p5, v4

    long-to-int p3, v2

    invoke-static {p3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p3

    and-long/2addr p5, v0

    long-to-int p5, p5

    invoke-static {p5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p5

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p3

    int-to-long v2, p3

    invoke-static {p5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p3

    int-to-long p5, p3

    shl-long/2addr v2, v4

    and-long/2addr p5, v0

    or-long/2addr p5, v2

    iget p3, p0, LN0/c;->c:F

    sub-float/2addr p3, p1

    iget p0, p0, LN0/c;->d:F

    sub-float/2addr p0, p2

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    invoke-static {p0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p0

    int-to-long v2, p0

    shl-long p0, p1, v4

    and-long p2, v2, v0

    or-long/2addr p0, p2

    invoke-static {p5, p6, p0, p1}, LO3/Y2;->a(JJ)LN0/c;

    move-result-object p0

    iget-object p1, p4, Lw1/B;->a:Lw1/v;

    iget-object p1, p1, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lw1/B;

    invoke-static {p1, p4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p4, Lw1/B;->b:Lw1/p;

    invoke-interface {p1, p0}, Lw1/p;->f(LN0/c;)V

    :cond_3
    return-void
.end method

.method public static final t(Lw1/v;Lf0/T;Lw1/u;Lw1/k;LV1/g;)V
    .locals 5

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LE0/f;

    iget-object v2, p1, Lf0/T;->d:Lk/t;

    iget-object v3, p1, Lf0/T;->v:Lf0/q;

    const/16 v4, 0xc

    invoke-direct {v1, v2, v3, v0, v4}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v2, p0, Lw1/v;->a:Lw1/p;

    iget-object v3, p1, Lf0/T;->w:Lf0/q;

    invoke-interface {v2, p2, p3, v1, v3}, Lw1/p;->a(Lw1/u;Lw1/k;LE0/f;Lf0/q;)V

    new-instance p3, Lw1/B;

    invoke-direct {p3, p0, v2}, Lw1/B;-><init>(Lw1/v;Lw1/p;)V

    iget-object p0, p0, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0, p3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iput-object p3, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iput-object p3, p1, Lf0/T;->e:Lw1/B;

    invoke-static {p1, p2, p4}, Lf0/O;->r(Lf0/T;Lw1/u;LV1/g;)V

    return-void
.end method

.method public static final u(II)V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-lez p0, :cond_0

    if-lez p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "both minLines "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " and maxLines "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " must be greater than zero"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LX/a;->a(Ljava/lang/String;)V

    :cond_1
    if-gt p0, p1, :cond_2

    move v0, v1

    :cond_2
    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "minLines "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " must be less than or equal to maxLines "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LX/a;->a(Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static final v(III)V
    .locals 2

    const/4 v0, 0x0

    if-ltz p0, :cond_0

    if-gt p0, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OffsetMapping.originalToTransformed returned invalid mapping: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " -> "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is not in range of transformed text [0, "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LX/a;->c(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public static final w(III)V
    .locals 2

    const/4 v0, 0x0

    if-ltz p0, :cond_0

    if-gt p0, p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-nez v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OffsetMapping.transformedToOriginal returned invalid mapping: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " -> "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " is not in range of original text [0, "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p0, 0x5d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, LX/a;->c(Ljava/lang/String;)V

    :cond_1
    return-void
.end method
