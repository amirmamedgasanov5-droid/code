.class public abstract LM2/o0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F

.field public static final b:F

.field public static final c:F

.field public static final d:F

.field public static final e:LR/w;

.field public static final f:LR/i0;

.field public static final g:LR/i0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/16 v0, 0xc8

    int-to-float v0, v0

    sput v0, LM2/o0;->a:F

    const/16 v1, 0x190

    int-to-float v1, v1

    sput v1, LM2/o0;->b:F

    sput v0, LM2/o0;->c:F

    const/16 v0, 0x50

    int-to-float v0, v0

    sput v0, LM2/o0;->d:F

    new-instance v0, LQ/U;

    const v1, 0x3edda520

    const v2, 0x3e99999a    # 0.3f

    invoke-direct {v0, v1, v2}, LQ/U;-><init>(FF)V

    new-instance v1, LR/w;

    invoke-direct {v1, v0}, LR/w;-><init>(LR/B;)V

    sput-object v1, LM2/o0;->e:LR/w;

    const v0, 0x3a83126f    # 0.001f

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    new-instance v2, LR/i0;

    const/high16 v3, 0x43160000    # 150.0f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v3, v1}, LR/i0;-><init>(FFLjava/lang/Object;)V

    sput-object v2, LM2/o0;->f:LR/i0;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    new-instance v1, LR/i0;

    const/high16 v2, 0x43340000    # 180.0f

    invoke-direct {v1, v4, v2, v0}, LR/i0;-><init>(FFLjava/lang/Object;)V

    sput-object v1, LM2/o0;->g:LR/i0;

    return-void
.end method

.method public static final a(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;Lv0/r;II)V
    .locals 34

    move/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v15, p2

    move-object/from16 v14, p4

    move/from16 v13, p7

    move/from16 v12, p8

    move-object/from16 v11, p10

    move/from16 v10, p11

    const-string v0, "onValueChange"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "range"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "selectedStyle"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x10eba7ab

    invoke-virtual {v11, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v10, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v11, v6}, Lv0/r;->d(I)Z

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
    and-int/lit8 v1, v10, 0x30

    if-nez v1, :cond_3

    invoke-virtual {v11, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v10, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v11, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v10, 0xc00

    move-object/from16 v4, p3

    if-nez v1, :cond_7

    invoke-virtual {v11, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit16 v1, v10, 0x6000

    if-nez v1, :cond_9

    invoke-virtual {v11, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    and-int/2addr v1, v10

    if-nez v1, :cond_b

    move/from16 v1, p5

    invoke-virtual {v11, v1}, Lv0/r;->c(F)Z

    move-result v16

    if-eqz v16, :cond_a

    const/high16 v16, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v16, 0x10000

    :goto_6
    or-int v0, v0, v16

    goto :goto_7

    :cond_b
    move/from16 v1, p5

    :goto_7
    and-int/lit8 v16, p12, 0x40

    const/high16 v18, 0x180000

    if-eqz v16, :cond_c

    or-int v0, v0, v18

    move-object/from16 v2, p6

    goto :goto_9

    :cond_c
    and-int v18, v10, v18

    move-object/from16 v2, p6

    if-nez v18, :cond_e

    invoke-virtual {v11, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v19

    if-eqz v19, :cond_d

    const/high16 v19, 0x100000

    goto :goto_8

    :cond_d
    const/high16 v19, 0x80000

    :goto_8
    or-int v0, v0, v19

    :cond_e
    :goto_9
    const/high16 v19, 0xc00000

    and-int v19, v10, v19

    if-nez v19, :cond_10

    invoke-virtual {v11, v13}, Lv0/r;->c(F)Z

    move-result v19

    if-eqz v19, :cond_f

    const/high16 v19, 0x800000

    goto :goto_a

    :cond_f
    const/high16 v19, 0x400000

    :goto_a
    or-int v0, v0, v19

    :cond_10
    const/high16 v19, 0x6000000

    and-int v19, v10, v19

    if-nez v19, :cond_12

    invoke-virtual {v11, v12}, Lv0/r;->c(F)Z

    move-result v19

    if-eqz v19, :cond_11

    const/high16 v19, 0x4000000

    goto :goto_b

    :cond_11
    const/high16 v19, 0x2000000

    :goto_b
    or-int v0, v0, v19

    :cond_12
    const/high16 v19, 0x30000000

    or-int v0, v0, v19

    const v19, 0x12492493

    and-int v3, v0, v19

    const v8, 0x12492492

    if-eq v3, v8, :cond_13

    const/4 v3, 0x1

    goto :goto_c

    :cond_13
    const/4 v3, 0x0

    :goto_c
    and-int/lit8 v8, v0, 0x1

    invoke-virtual {v11, v8, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_31

    if-eqz v16, :cond_14

    const-string v2, ""

    :cond_14
    move-object/from16 v22, v2

    sget-object v8, LH0/n;->a:LH0/n;

    sget-object v2, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v11, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/c;

    sget v3, LM2/o0;->d:F

    invoke-interface {v2, v3}, LD1/c;->o0(F)F

    move-result v3

    invoke-static/range {p10 .. p10}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v2

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v9, v5, :cond_15

    invoke-static/range {p10 .. p10}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v9

    invoke-virtual {v11, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    check-cast v9, LU4/w;

    move/from16 v24, v0

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_16

    invoke-static {v6, v15}, LO3/y3;->f(ILP4/b;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {v0}, LR/d;->a(F)LR/c;

    move-result-object v0

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v0, LR/c;

    const/16 v1, 0x40

    move/from16 p6, v3

    const/4 v3, 0x6

    const/4 v6, 0x0

    invoke-static {v1, v11, v3, v6}, Lr1/D;->j(ILv0/r;II)Lr1/L;

    move-result-object v3

    invoke-static {v7, v11}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v5, :cond_17

    move-object/from16 v21, v3

    const/4 v6, 0x1

    new-array v3, v6, [F

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v25

    check-cast v25, Ljava/lang/Number;

    invoke-virtual/range {v25 .. v25}, Ljava/lang/Number;->floatValue()F

    move-result v25

    const/16 v23, 0x0

    aput v25, v3, v23

    invoke-virtual {v11, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_d

    :cond_17
    move-object/from16 v21, v3

    move-object/from16 p9, v6

    const/4 v6, 0x1

    const/16 v23, 0x0

    move-object/from16 v3, p9

    :goto_d
    check-cast v3, [F

    move-object/from16 p9, v3

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v5, :cond_18

    new-array v3, v6, [Z

    aput-boolean v23, v3, v23

    invoke-virtual {v11, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v3, [Z

    invoke-virtual {v11, v15}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v25

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v25, :cond_19

    if-ne v6, v5, :cond_1a

    :cond_19
    new-instance v6, LM2/c0;

    invoke-direct {v6, v0, v15, v2}, LM2/c0;-><init>(LR/c;LP4/e;LL2/j;)V

    invoke-virtual {v11, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v6, LM2/c0;

    invoke-virtual {v11, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v25

    invoke-virtual {v11, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v26

    or-int v25, v25, v26

    invoke-virtual {v11, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v26

    or-int v25, v25, v26

    invoke-virtual {v11, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v26

    or-int v25, v25, v26

    move-object/from16 v26, v0

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v25, :cond_1c

    if-ne v0, v5, :cond_1b

    goto :goto_e

    :cond_1b
    move/from16 v29, p6

    move-object/from16 v31, p9

    move-object/from16 v28, v1

    move-object/from16 v18, v2

    move-object/from16 v32, v3

    move-object v7, v5

    move-object/from16 v30, v21

    move/from16 v27, v24

    goto :goto_f

    :cond_1c
    :goto_e
    new-instance v0, LM2/g0;

    const/16 v25, 0x0

    move/from16 v27, v24

    move-object/from16 v24, v0

    move-object/from16 v28, v1

    move-object/from16 v1, v26

    move-object/from16 v18, v2

    move-object/from16 v2, p2

    move/from16 v29, p6

    move-object/from16 v31, p9

    move-object/from16 v32, v3

    move-object/from16 v30, v21

    move-object/from16 v3, v18

    move-object/from16 v4, v28

    move-object v7, v5

    move-object/from16 v5, v25

    invoke-direct/range {v0 .. v5}, LM2/g0;-><init>(LR/c;LP4/e;LL2/j;Lv0/Y;LB4/d;)V

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_f
    check-cast v0, LK4/e;

    move-object/from16 v5, v26

    invoke-static {v0, v5, v11}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    move/from16 v3, v27

    and-int/lit8 v0, v3, 0xe

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1d

    const/4 v0, 0x1

    goto :goto_10

    :cond_1d
    const/4 v0, 0x0

    :goto_10
    invoke-virtual {v11, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v2, v31

    invoke-virtual {v11, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_1f

    if-ne v1, v7, :cond_1e

    goto :goto_11

    :cond_1e
    move-object/from16 v31, v2

    move/from16 v33, v3

    move-object v10, v4

    move-object/from16 p9, v6

    move-object/from16 p6, v8

    move-object v6, v5

    goto :goto_12

    :cond_1f
    :goto_11
    new-instance v1, LM2/h0;

    const/16 v17, 0x0

    move-object v0, v1

    move-object/from16 p6, v8

    move-object v8, v1

    move/from16 v1, p0

    move-object/from16 v31, v2

    move-object/from16 v2, p2

    move/from16 v33, v3

    move-object v3, v5

    move-object v10, v4

    move-object/from16 v4, v31

    move-object/from16 p9, v6

    move-object v6, v5

    move-object/from16 v5, v17

    invoke-direct/range {v0 .. v5}, LM2/h0;-><init>(ILP4/e;LR/c;[FLB4/d;)V

    invoke-virtual {v11, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v8

    :goto_12
    check-cast v1, LK4/e;

    invoke-static {v1, v10, v11}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v5, v31

    invoke-virtual {v11, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v4, v29

    invoke-virtual {v11, v4}, Lv0/r;->c(F)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v11, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v3, v32

    invoke-virtual {v11, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move-object/from16 v1, v18

    invoke-virtual {v11, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {v11, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {v11, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_21

    if-ne v2, v7, :cond_20

    goto :goto_13

    :cond_20
    move-object/from16 v0, p6

    move/from16 v29, v4

    move-object/from16 v31, v5

    move-object/from16 p6, v9

    move-object v4, v11

    move v5, v12

    move-object v1, v15

    goto :goto_14

    :cond_21
    :goto_13
    new-instance v2, LM2/d0;

    move-object/from16 v10, p6

    const/high16 v0, 0x100000

    move-object v8, v2

    move-object/from16 p6, v9

    move-object v9, v5

    move-object v0, v10

    move v10, v4

    move/from16 v29, v4

    move-object v4, v11

    move-object/from16 v11, p2

    move-object/from16 v31, v5

    move v5, v12

    move-object v12, v3

    move-object v13, v1

    move-object/from16 v14, p6

    move-object v1, v15

    move-object v15, v6

    invoke-direct/range {v8 .. v15}, LM2/d0;-><init>([FFLP4/e;[ZLL2/j;LU4/w;LR/c;)V

    invoke-virtual {v4, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_14
    check-cast v2, LK4/c;

    invoke-static {v2, v4}, LV/V;->b(LK4/c;Lv0/r;)LV/a0;

    move-result-object v17

    const/4 v15, 0x0

    const/4 v2, 0x1

    invoke-static {v15, v5, v2, v0}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v8

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v8, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget v14, LM2/o0;->b:F

    invoke-static {v2, v14}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v8, Lx4/n;->a:Lx4/n;

    move-object/from16 v9, p6

    invoke-virtual {v4, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v4, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    move-object/from16 v11, p9

    invoke-virtual {v4, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    or-int/2addr v10, v12

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v10, :cond_22

    if-ne v12, v7, :cond_23

    :cond_22
    new-instance v12, LM2/Z;

    const/4 v10, 0x1

    invoke-direct {v12, v9, v6, v11, v10}, LM2/Z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v4, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v12, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v8, v12}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v18

    sget-object v19, LV/v0;->I:LV/v0;

    invoke-virtual {v4, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    move-object/from16 v8, v31

    invoke-virtual {v4, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v2, v9

    invoke-virtual {v4, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v2, v9

    invoke-virtual {v4, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v2, v9

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v2, :cond_25

    if-ne v9, v7, :cond_24

    goto :goto_15

    :cond_24
    move-object v12, v0

    move-object/from16 v32, v3

    move-object v15, v4

    move/from16 v13, v29

    goto :goto_16

    :cond_25
    :goto_15
    new-instance v9, LM2/l0;

    const/4 v10, 0x0

    move-object v12, v0

    const/high16 v13, 0x100000

    move-object v0, v9

    move-object v2, v1

    move-object v1, v6

    move-object v2, v8

    move-object/from16 v32, v3

    move-object/from16 v3, p2

    move-object v15, v4

    move/from16 v13, v29

    move-object/from16 v4, v32

    move-object v5, v10

    invoke-direct/range {v0 .. v5}, LM2/l0;-><init>(LR/c;[FLP4/e;[ZLB4/d;)V

    invoke-virtual {v15, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_16
    move-object v0, v9

    check-cast v0, LK4/f;

    move-object/from16 v3, v32

    invoke-virtual {v15, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v15, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    invoke-virtual {v15, v13}, Lv0/r;->c(F)Z

    move-result v2

    or-int/2addr v1, v2

    move-object/from16 v2, v28

    invoke-virtual {v15, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v1, v4

    invoke-virtual {v15, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v1, v4

    move-object/from16 v4, p2

    invoke-virtual {v15, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v1, v5

    invoke-virtual {v15, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v1, v5

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_27

    if-ne v5, v7, :cond_26

    goto :goto_17

    :cond_26
    move-object/from16 v20, v7

    move-object v3, v12

    move v7, v14

    move-object v1, v15

    const/4 v4, 0x0

    goto :goto_18

    :cond_27
    :goto_17
    new-instance v5, LM2/m0;

    const/16 v16, 0x0

    move-object v1, v8

    move-object v8, v5

    move-object v9, v3

    move-object v10, v11

    move v11, v13

    move-object v3, v12

    move-object v12, v6

    move-object/from16 v20, v7

    const/high16 v7, 0x100000

    move-object/from16 v13, p2

    move v7, v14

    move-object v14, v1

    move-object v1, v15

    const/4 v4, 0x0

    move-object v15, v2

    invoke-direct/range {v8 .. v16}, LM2/m0;-><init>([ZLM2/c0;FLR/c;LP4/e;[FLv0/Y;LB4/d;)V

    invoke-virtual {v1, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_18
    move-object v15, v5

    check-cast v15, LK4/f;

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v2, 0x9c

    move-object/from16 v8, v18

    move-object/from16 v9, v17

    move-object/from16 v10, v19

    move-object v14, v0

    move/from16 v17, v2

    invoke-static/range {v8 .. v17}, LV/V;->a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;

    move-result-object v0

    sget-object v2, LH0/c;->I:LH0/h;

    const/4 v5, 0x0

    invoke-static {v2, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v8, v1, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p10 .. p10}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v0, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p10 .. p10}, Lv0/r;->d0()V

    iget-boolean v11, v1, Lv0/r;->S:Z

    if-eqz v11, :cond_28

    invoke-virtual {v1, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_19

    :cond_28
    invoke-virtual/range {p10 .. p10}, Lv0/r;->n0()V

    :goto_19
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v2, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v9, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v1, Lv0/r;->S:Z

    if-nez v9, :cond_29

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_2a

    :cond_29
    invoke-static {v8, v1, v8, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2a
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v0, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move/from16 v0, p7

    const/4 v2, 0x2

    invoke-static {v0, v4, v2, v3}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    sget v4, LM2/o0;->a:F

    invoke-static {v2, v4, v7}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v2

    invoke-static {v2}, LO3/N2;->b(LH0/q;)LH0/q;

    move-result-object v2

    invoke-virtual {v1, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    const v7, 0xe000

    move/from16 v8, v33

    and-int/2addr v7, v8

    const/16 v9, 0x4000

    if-ne v7, v9, :cond_2b

    const/4 v7, 0x1

    goto :goto_1a

    :cond_2b
    move v7, v5

    :goto_1a
    or-int/2addr v4, v7

    const/high16 v7, 0x380000

    and-int/2addr v7, v8

    const/high16 v9, 0x100000

    if-ne v7, v9, :cond_2c

    const/4 v7, 0x1

    goto :goto_1b

    :cond_2c
    move v7, v5

    :goto_1b
    or-int/2addr v4, v7

    move-object/from16 v7, v30

    invoke-virtual {v1, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v4, v9

    move-object/from16 v15, p2

    invoke-virtual {v1, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v4, v9

    const/high16 v9, 0x70000

    and-int/2addr v9, v8

    const/high16 v10, 0x20000

    if-ne v9, v10, :cond_2d

    const/4 v9, 0x1

    goto :goto_1c

    :cond_2d
    move v9, v5

    :goto_1c
    or-int/2addr v4, v9

    and-int/lit16 v8, v8, 0x1c00

    const/16 v9, 0x800

    if-ne v8, v9, :cond_2e

    const/4 v8, 0x1

    goto :goto_1d

    :cond_2e
    move v8, v5

    :goto_1d
    or-int/2addr v4, v8

    invoke-virtual/range {p10 .. p10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v4, :cond_2f

    move-object/from16 v4, v20

    if-ne v8, v4, :cond_30

    :cond_2f
    new-instance v4, LM2/d0;

    move-object v8, v4

    move-object v9, v6

    move-object/from16 v10, p4

    move-object/from16 v11, v22

    move-object v12, v7

    move-object/from16 v13, p2

    move/from16 v14, p5

    move-object/from16 v15, p3

    invoke-direct/range {v8 .. v15}, LM2/d0;-><init>(LR/c;Lr1/N;Ljava/lang/String;Lr1/L;LP4/e;FLjava/lang/String;)V

    invoke-virtual {v1, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_30
    check-cast v8, LK4/c;

    invoke-static {v5, v2, v8, v1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    move-object v10, v3

    move-object/from16 v7, v22

    goto :goto_1e

    :cond_31
    move-object v1, v11

    move v0, v13

    invoke-virtual/range {p10 .. p10}, Lv0/r;->U()V

    move-object/from16 v10, p9

    move-object v7, v2

    :goto_1e
    invoke-virtual/range {p10 .. p10}, Lv0/r;->t()Lv0/p0;

    move-result-object v13

    if-eqz v13, :cond_32

    new-instance v14, LM2/e0;

    move-object v0, v14

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p5

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v11, p11

    move/from16 v12, p12

    invoke-direct/range {v0 .. v12}, LM2/e0;-><init>(ILK4/c;LP4/e;Ljava/lang/String;Lr1/N;FLjava/lang/String;FFLH0/q;II)V

    iput-object v14, v13, Lv0/p0;->d:LK4/e;

    :cond_32
    return-void
.end method

.method public static final b(LQ0/d;Lr1/L;Ljava/lang/String;Lr1/N;JFZFF)V
    .locals 15

    invoke-static/range {p1 .. p3}, Lr1/L;->a(Lr1/L;Ljava/lang/String;Lr1/N;)Lr1/J;

    move-result-object v2

    const/16 v0, 0x20

    iget-wide v3, v2, Lr1/J;->c:J

    if-eqz p7, :cond_0

    shr-long v5, v3, v0

    long-to-int v1, v5

    int-to-float v1, v1

    sub-float v1, p6, v1

    goto :goto_0

    :cond_0
    move/from16 v1, p6

    :goto_0
    invoke-interface {p0}, LQ0/d;->B0()LB/d;

    move-result-object v8

    invoke-virtual {v8}, LB/d;->s()J

    move-result-wide v9

    invoke-virtual {v8}, LB/d;->j()LO0/s;

    move-result-object v5

    invoke-interface {v5}, LO0/s;->g()V

    :try_start_0
    iget-object v5, v8, LB/d;->J:Ljava/lang/Object;

    check-cast v5, LC/f;

    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static/range {p8 .. p8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v11, v11

    shl-long/2addr v6, v0

    const-wide v13, 0xffffffffL

    and-long/2addr v11, v13

    or-long/2addr v6, v11

    move/from16 v11, p9

    invoke-virtual {v5, v11, v11, v6, v7}, LC/f;->u(FFJ)V

    and-long/2addr v3, v13

    long-to-int v3, v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, p8, v3

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v4, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    shl-long v0, v4, v0

    and-long v3, v6, v13

    or-long v5, v0, v3

    const/16 v7, 0xf8

    move-object v1, p0

    move-wide/from16 v3, p4

    invoke-static/range {v1 .. v7}, Lr1/D;->e(LQ0/d;Lr1/J;JJI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v8, v9, v10}, LA/f;->v(LB/d;J)V

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v8, v9, v10}, LA/f;->v(LB/d;J)V

    throw v0
.end method

.method public static final c(LQ0/d;FFFJF)V
    .locals 17

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    const-wide v5, 0xffffffffL

    and-long/2addr v2, v5

    or-long v10, v0, v2

    add-float v0, p1, p2

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    invoke-static/range {p6 .. p6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    shl-long/2addr v0, v4

    and-long/2addr v2, v5

    or-long v12, v0, v2

    const/16 v16, 0x1e0

    const/4 v15, 0x1

    move-object/from16 v7, p0

    move-wide/from16 v8, p4

    move/from16 v14, p3

    invoke-static/range {v7 .. v16}, LQ0/d;->F(LQ0/d;JJJFII)V

    return-void
.end method
