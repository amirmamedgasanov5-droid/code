.class public abstract LX2/r;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LD0/g;

.field public static final b:[I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 5

    new-instance v0, LN2/b;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, LN2/b;-><init>(I)V

    new-instance v1, LD0/g;

    const v2, -0x8a9912d

    const/4 v3, 0x0

    invoke-direct {v1, v2, v0, v3}, LD0/g;-><init>(ILjava/lang/Object;Z)V

    sput-object v1, LX2/r;->a:LD0/g;

    const/16 v0, 0x78

    const/16 v1, 0xb4

    const/4 v2, 0x0

    const/16 v3, 0x3c

    const/16 v4, 0x5a

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, LX2/r;->b:[I

    return-void
.end method

.method public static final a(ILv0/r;)V
    .locals 3

    const v0, 0x6854a891

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    and-int/lit8 v1, p0, 0x1

    invoke-virtual {p1, v1, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p1, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/app/Activity;

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_2

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_3

    :cond_2
    new-instance v2, LX2/h;

    const/4 v1, 0x1

    invoke-direct {v2, v0, v1}, LX2/h;-><init>(Landroid/app/Activity;I)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, LK4/c;

    invoke-static {v0, v2, p1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_2
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_5

    new-instance v0, LI2/d;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_5
    return-void
.end method

.method public static final b(Ljava/lang/String;LK4/e;LK4/e;LK4/a;Lv0/r;I)V
    .locals 82

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move-object/from16 v14, p2

    move-object/from16 v13, p3

    move-object/from16 v12, p4

    move/from16 v11, p5

    const/16 v5, 0x30

    const-string v2, "exercise"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "logSet"

    invoke-static {v15, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "fixSet"

    invoke-static {v14, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "onClose"

    invoke-static {v13, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, -0x18300237

    invoke-virtual {v12, v2}, Lv0/r;->b0(I)Lv0/r;

    const/4 v2, 0x6

    and-int/lit8 v16, v11, 0x6

    if-nez v16, :cond_1

    invoke-virtual {v12, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_0

    const/16 v16, 0x4

    goto :goto_0

    :cond_0
    const/16 v16, 0x2

    :goto_0
    or-int v16, v11, v16

    goto :goto_1

    :cond_1
    move/from16 v16, v11

    :goto_1
    and-int/lit8 v18, v11, 0x30

    if-nez v18, :cond_3

    invoke-virtual {v12, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_2

    const/16 v18, 0x20

    goto :goto_2

    :cond_2
    const/16 v18, 0x10

    :goto_2
    or-int v16, v16, v18

    :cond_3
    and-int/lit16 v1, v11, 0x180

    if-nez v1, :cond_5

    invoke-virtual {v12, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int v16, v16, v1

    :cond_5
    and-int/lit16 v1, v11, 0xc00

    if-nez v1, :cond_7

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int v16, v16, v1

    :cond_7
    move/from16 v1, v16

    and-int/lit16 v2, v1, 0x493

    const/16 v3, 0x492

    if-eq v2, v3, :cond_8

    const/4 v2, 0x1

    :goto_5
    const/4 v3, 0x1

    goto :goto_6

    :cond_8
    const/4 v2, 0x0

    goto :goto_5

    :goto_6
    and-int/lit8 v4, v1, 0x1

    invoke-virtual {v12, v4, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_6d

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v12, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroid/content/Context;

    sget-object v2, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v12, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/view/View;

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v5, v12}, LX2/q;->k(ILv0/r;)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    sget-object v0, Lv0/n;->a:Lv0/U;

    const-string v6, "squat"

    if-ne v5, v0, :cond_9

    invoke-static {v4, v6}, LX2/r;->m(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v12, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v5, Ljava/lang/Float;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_d

    sget-object v7, LX2/q;->a:Ljava/util/List;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_a
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v8, v24

    check-cast v8, LX2/G;

    iget-object v8, v8, LX2/G;->a:Ljava/lang/String;

    invoke-static {v8, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    goto :goto_7

    :cond_b
    const/16 v24, 0x0

    :goto_7
    move-object/from16 v6, v24

    check-cast v6, LX2/G;

    if-eqz v6, :cond_c

    iget v6, v6, LX2/G;->d:F

    goto :goto_8

    :cond_c
    const v6, 0x3fcccccd    # 1.6f

    :goto_8
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_e

    const/4 v7, 0x0

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_9

    :cond_e
    const/4 v7, 0x0

    :goto_9
    check-cast v6, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v0, :cond_f

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v12, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object/from16 v38, v9

    check-cast v38, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_10

    const/4 v7, 0x5

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    move-object/from16 v39, v7

    check-cast v39, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_11

    const/4 v9, 0x0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v12, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_a

    :cond_11
    const/4 v9, 0x0

    :goto_a
    check-cast v7, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v0, :cond_12

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v12, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v10, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    const-wide/16 v24, 0x0

    if-ne v9, v0, :cond_13

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v12, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v9, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v0, :cond_14

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v40, v15

    check-cast v40, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v0, :cond_15

    const/16 v19, 0x0

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object/from16 v41, v15

    check-cast v41, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v0, :cond_16

    sget-object v15, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object/from16 v42, v15

    check-cast v42, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v0, :cond_17

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    move-object/from16 v43, v15

    check-cast v43, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v0, :cond_18

    invoke-static {}, Lv0/b;->s()LF0/v;

    move-result-object v15

    invoke-virtual {v12, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v15, LF0/v;

    move-object/from16 v44, v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_19

    move-object/from16 v45, v6

    const/4 v3, 0x1

    new-array v6, v3, [LK4/e;

    const/4 v3, 0x0

    const/16 v19, 0x0

    aput-object v3, v6, v19

    invoke-virtual {v12, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v3, v6

    goto :goto_b

    :cond_19
    move-object/from16 v24, v3

    move-object/from16 v45, v6

    :goto_b
    move-object v6, v3

    check-cast v6, [LK4/e;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_1a

    new-instance v3, LX2/c;

    move-object/from16 v46, v10

    new-instance v10, LX2/Y;

    new-instance v11, LV2/B0;

    const/4 v13, 0x4

    invoke-direct {v11, v7, v9, v13}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-direct {v10, v5, v8, v11}, LX2/Y;-><init>(Ljava/lang/Float;FLK4/c;)V

    new-instance v11, LX2/x;

    const/4 v13, 0x0

    invoke-direct {v11, v6, v13}, LX2/x;-><init>([LK4/e;I)V

    new-instance v13, LX2/x;

    move-object/from16 v17, v5

    const/4 v5, 0x1

    invoke-direct {v13, v6, v5}, LX2/x;-><init>([LK4/e;I)V

    const/16 v30, 0x4

    const/16 v27, 0x0

    move-object/from16 v24, v3

    move-object/from16 v25, v4

    move-object/from16 v26, v10

    move-object/from16 v28, v11

    move-object/from16 v29, v13

    invoke-direct/range {v24 .. v30}, LX2/c;-><init>(Landroid/content/Context;LX2/Y;LX2/f;LK4/c;LK4/c;I)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_c

    :cond_1a
    move-object/from16 v17, v5

    move-object/from16 v46, v10

    const/4 v5, 0x1

    :goto_c
    move-object v13, v3

    check-cast v13, LX2/c;

    invoke-virtual {v12, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    and-int/lit8 v11, v1, 0x70

    const/16 v10, 0x20

    if-ne v11, v10, :cond_1b

    move/from16 v20, v5

    goto :goto_d

    :cond_1b
    const/16 v20, 0x0

    :goto_d
    or-int v3, v3, v20

    invoke-virtual {v12, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v20

    or-int v3, v3, v20

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v3, :cond_1d

    if-ne v5, v0, :cond_1c

    goto :goto_e

    :cond_1c
    move/from16 v47, v1

    move-object/from16 v48, v2

    move-object/from16 v49, v4

    move/from16 v52, v8

    move-object/from16 v53, v9

    move/from16 v55, v11

    move-object/from16 v56, v13

    move-object/from16 v16, v15

    move-object/from16 v50, v17

    move-object/from16 v18, v44

    move-object/from16 v51, v45

    const/4 v1, 0x0

    const/16 v54, 0x1a

    move-object/from16 v44, v0

    move-object/from16 v17, v6

    move-object/from16 v45, v7

    move-object v0, v12

    goto :goto_f

    :cond_1d
    :goto_e
    new-instance v5, LX2/A;

    move/from16 v47, v1

    const/4 v3, 0x2

    move-object v1, v5

    move-object/from16 v48, v2

    move v2, v8

    move v10, v3

    move-object/from16 v81, v44

    move-object/from16 v44, v0

    move-object/from16 v0, v81

    move-object v3, v15

    move-object/from16 v49, v4

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v4, p1

    move-object v15, v5

    move-object/from16 v50, v17

    move-object/from16 v5, v48

    move-object/from16 v17, v6

    move-object/from16 v51, v45

    move-object v6, v13

    move-object/from16 v45, v7

    move-object/from16 v7, v50

    move/from16 v52, v8

    move-object/from16 v8, v51

    move-object/from16 v53, v9

    move-object/from16 v9, v38

    const/16 v54, 0x1a

    move-object/from16 v10, v45

    move/from16 v55, v11

    move-object/from16 v11, v41

    move-object/from16 v18, v0

    move-object v0, v12

    move-object/from16 v12, v40

    move-object/from16 v56, v13

    move-object/from16 v13, v42

    move-object/from16 v14, v53

    invoke-direct/range {v1 .. v14}, LX2/A;-><init>(FLF0/v;LK4/e;LL2/j;LX2/c;Ljava/lang/Float;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v0, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v5, v15

    const/4 v1, 0x0

    :goto_f
    aput-object v5, v17, v1

    sget-object v1, Lx4/n;->a:Lx4/n;

    move-object/from16 v2, v18

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    move-object/from16 v15, v56

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v14, v44

    if-nez v3, :cond_1f

    if-ne v4, v14, :cond_1e

    goto :goto_10

    :cond_1e
    const/4 v13, 0x2

    goto :goto_11

    :cond_1f
    :goto_10
    new-instance v4, LX2/d;

    const/4 v13, 0x2

    invoke-direct {v4, v2, v15, v13}, LX2/d;-><init>(Landroid/view/View;LX2/c;I)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_11
    check-cast v4, LK4/c;

    invoke-static {v1, v4, v0}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    move/from16 v12, v47

    and-int/lit16 v11, v12, 0x1c00

    const/16 v10, 0x800

    if-ne v11, v10, :cond_20

    const/4 v4, 0x1

    goto :goto_12

    :cond_20
    const/4 v4, 0x0

    :goto_12
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v4, :cond_22

    if-ne v1, v14, :cond_21

    goto :goto_13

    :cond_21
    move-object/from16 v9, p3

    move-object/from16 v8, v51

    const/4 v7, 0x0

    goto :goto_14

    :cond_22
    :goto_13
    new-instance v1, LX2/B;

    move-object/from16 v9, p3

    move-object/from16 v8, v51

    const/4 v7, 0x0

    invoke-direct {v1, v9, v8, v7}, LX2/B;-><init>(LK4/a;Lv0/Y;I)V

    invoke-virtual {v0, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_14
    check-cast v1, LK4/a;

    const/4 v6, 0x1

    invoke-static {v7, v1, v0, v7, v6}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    invoke-static {v8}, LX2/r;->e(Lv0/Y;)I

    move-result v1

    if-ne v1, v13, :cond_23

    move v4, v6

    goto :goto_15

    :cond_23
    move v4, v7

    :goto_15
    invoke-static {v4, v0, v7}, LX2/q;->e(ZLv0/r;I)V

    invoke-static/range {v45 .. v45}, LX2/r;->d(Lv0/Y;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v5, v48

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_25

    if-ne v3, v14, :cond_24

    goto :goto_16

    :cond_24
    move-object/from16 v2, v45

    const/4 v4, 0x0

    goto :goto_17

    :cond_25
    :goto_16
    new-instance v3, LX2/C;

    move-object/from16 v2, v45

    const/4 v4, 0x0

    invoke-direct {v3, v5, v2, v4}, LX2/C;-><init>(LL2/j;Lv0/Y;LB4/d;)V

    invoke-virtual {v0, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_17
    check-cast v3, LK4/e;

    invoke-static {v3, v1, v0}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v8}, LX2/r;->e(Lv0/Y;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v3, v3, v17

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_26

    if-ne v4, v14, :cond_27

    :cond_26
    new-instance v4, LX2/D;

    const/16 v36, 0x0

    move-object/from16 v24, v4

    move-object/from16 v25, v5

    move-object/from16 v26, v15

    move-object/from16 v27, v8

    move-object/from16 v28, v39

    move-object/from16 v29, v50

    move/from16 v30, v52

    move-object/from16 v31, v2

    move-object/from16 v32, v53

    move-object/from16 v33, v38

    move-object/from16 v34, v40

    move-object/from16 v35, v43

    invoke-direct/range {v24 .. v36}, LX2/D;-><init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v0, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_27
    check-cast v4, LK4/e;

    invoke-static {v4, v1, v0}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v8}, LX2/r;->e(Lv0/Y;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface/range {v38 .. v38}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v17

    or-int v1, v1, v17

    move/from16 v13, v55

    const/16 v0, 0x20

    if-ne v13, v0, :cond_28

    move/from16 v17, v6

    goto :goto_18

    :cond_28
    move/from16 v17, v7

    :goto_18
    or-int v1, v1, v17

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v1, :cond_2a

    if-ne v0, v14, :cond_29

    goto :goto_19

    :cond_29
    move-object/from16 v26, v2

    move-object/from16 v57, v3

    move-object/from16 v58, v4

    move-object/from16 v48, v5

    move-object/from16 v51, v8

    move/from16 v27, v10

    move/from16 v59, v11

    move/from16 v60, v12

    move/from16 v61, v13

    move-object/from16 v62, v14

    move-object/from16 v63, v15

    move-object/from16 v28, v16

    const/16 v15, 0x20

    move-object/from16 v14, p4

    goto :goto_1a

    :cond_2a
    :goto_19
    new-instance v0, LX2/E;

    const/16 v17, 0x0

    move-object v1, v0

    move-object/from16 v26, v2

    move-object/from16 v2, v16

    move-object/from16 v57, v3

    move-object v3, v15

    move-object/from16 v58, v4

    const/16 v19, 0x0

    move-object v4, v8

    move-object/from16 v48, v5

    move-object/from16 v5, v38

    move-object/from16 v6, v26

    move/from16 v20, v7

    move-object/from16 v7, v40

    move-object/from16 v51, v8

    move-object/from16 v8, v41

    move-object/from16 v9, v46

    move/from16 v27, v10

    move-object/from16 v10, v42

    move/from16 v59, v11

    move-object/from16 v11, v48

    move/from16 v60, v12

    move-object/from16 v12, v53

    move/from16 v61, v13

    move-object/from16 v13, p1

    move-object/from16 v62, v14

    move-object/from16 v14, v50

    move-object/from16 v63, v15

    move-object/from16 v28, v16

    move/from16 v15, v52

    move-object/from16 v16, v17

    invoke-direct/range {v1 .. v16}, LX2/E;-><init>(LF0/v;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LL2/j;Lv0/Y;LK4/e;Ljava/lang/Float;FLB4/d;)V

    move-object/from16 v14, p4

    const/16 v15, 0x20

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1a
    check-cast v0, LK4/e;

    move-object/from16 v2, v57

    move-object/from16 v1, v58

    invoke-static {v1, v2, v0, v14}, Lv0/b;->f(Ljava/lang/Object;Ljava/lang/Object;LK4/e;Lv0/r;)V

    sget-object v0, LH0/n;->a:LH0/n;

    invoke-static {v0}, Landroidx/compose/foundation/layout/c;->c(LH0/q;)LH0/q;

    move-result-object v1

    sget v2, LO0/u;->h:I

    invoke-static {}, LO0/q;->v()J

    move-result-wide v2

    invoke-static {v2, v3, v1}, Landroidx/compose/foundation/a;->b(JLH0/q;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v13, v62

    if-ne v2, v13, :cond_2b

    new-instance v2, LU2/b;

    const/16 v12, 0x12

    invoke-direct {v2, v12}, LU2/b;-><init>(I)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1b

    :cond_2b
    const/16 v12, 0x12

    :goto_1b
    check-cast v2, LK4/a;

    const/4 v3, 0x3

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v1, v11, v10, v2, v3}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->I:LH0/h;

    invoke-static {v2, v11}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v6

    if-eqz v6, :cond_2c

    invoke-virtual {v14, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1c

    :cond_2c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_1c
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v5

    invoke-static {v5, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v2

    invoke-static {v2, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v4

    if-nez v4, :cond_2d

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2e

    :cond_2d
    invoke-static {v3, v14, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2e
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v2

    invoke-static {v2, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0}, Landroidx/compose/foundation/layout/c;->c(LH0/q;)LH0/q;

    move-result-object v1

    invoke-static {v1}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v1

    invoke-static {v1}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v1

    const/16 v9, 0x18

    int-to-float v2, v9

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v8, LH0/c;->V:LH0/f;

    sget-object v2, LY/i;->c:LY/d;

    const/16 v7, 0x30

    invoke-static {v2, v8, v14, v7}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v6

    if-eqz v6, :cond_2f

    invoke-virtual {v14, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1d

    :cond_2f
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_1d
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v5

    invoke-static {v5, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v2

    invoke-static {v2, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v4

    if-nez v4, :cond_30

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_31

    :cond_30
    invoke-static {v3, v14, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_31
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v2

    invoke-static {v2, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v1, 0x8

    int-to-float v5, v1

    invoke-static {v5}, LY/i;->g(F)LY/g;

    move-result-object v1

    sget-object v6, LH0/c;->S:LH0/g;

    const/16 v2, 0x36

    invoke-static {v1, v6, v14, v2}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v17

    if-eqz v17, :cond_32

    invoke-virtual {v14, v7}, Lv0/r;->k(LK4/a;)V

    goto :goto_1e

    :cond_32
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_1e
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v7

    invoke-static {v7, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v4

    if-nez v4, :cond_33

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v4, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_34

    :cond_33
    invoke-static {v3, v14, v3, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_34
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v21, LO2/b;->f:Lr1/N;

    invoke-static {}, LO2/a;->c()J

    move-result-wide v3

    const/16 v20, 0x0

    const/16 v23, 0x186

    const-string v1, "hands-free"

    const/4 v2, 0x0

    const/16 v7, 0x36

    const-wide/16 v16, 0x0

    move/from16 v64, v5

    move-object/from16 v65, v6

    move-wide/from16 v5, v16

    const/16 v16, 0x0

    move-object/from16 v7, v16

    move-object/from16 v66, v8

    move-object/from16 v8, v16

    move-object/from16 v9, v16

    const-wide/16 v16, 0x0

    move-object/from16 v29, v10

    move-wide/from16 v10, v16

    const/16 v16, 0x0

    move/from16 v30, v12

    move-object/from16 v12, v16

    move-object/from16 v31, v13

    move-object/from16 v13, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v14, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v24, 0x180000

    const v25, 0xfffa

    move-object/from16 v22, p4

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v1, 0xb

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v5

    invoke-static {}, LO0/q;->v()J

    move-result-wide v3

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v1

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    invoke-static {}, LO2/a;->a()J

    move-result-wide v7

    invoke-static {v7, v8, v1}, Landroidx/compose/foundation/a;->b(JLH0/q;)LH0/q;

    move-result-object v1

    const/4 v14, 0x2

    int-to-float v2, v14

    move/from16 v7, v64

    invoke-static {v1, v7, v2}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v2

    const/16 v21, 0x0

    const/16 v23, 0xd86

    const-string v1, "beta"

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move-wide v14, v15

    const/16 v16, 0x0

    const/16 v24, 0x0

    const v25, 0x1fff0

    invoke-static/range {v1 .. v25}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    sget-object v25, LO2/b;->g:Lr1/N;

    invoke-static {}, LO2/a;->b()J

    move-result-wide v2

    move/from16 v15, v60

    const/16 v13, 0xe

    and-int/lit8 v1, v15, 0xe

    or-int/lit16 v1, v1, 0x180

    move/from16 v22, v1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v67, v15

    move/from16 v15, v16

    const/16 v17, 0x1

    const v23, 0x180c00

    const v24, 0xdffa

    move-object/from16 v27, v0

    move-object/from16 v68, v31

    move-object/from16 v0, p0

    move-object/from16 v20, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {}, LY/v;->a()LH0/q;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/foundation/layout/c;->c(LH0/q;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    const/4 v15, 0x0

    invoke-static {v1, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v3

    move-object/from16 v13, p4

    invoke-static {v0, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v5

    if-eqz v5, :cond_35

    invoke-virtual {v13, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_1f

    :cond_35
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_1f
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v4

    invoke-static {v4, v1, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v3, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_36

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_37

    :cond_36
    invoke-static {v2, v13, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_37
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v0, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v51 .. v51}, LX2/r;->e(Lv0/Y;)I

    move-result v0

    const/16 v31, 0xd

    const/16 v14, 0xc

    if-eqz v0, :cond_57

    const/4 v12, 0x1

    if-eq v0, v12, :cond_56

    const/16 v11, 0x64

    const/16 v1, 0xa

    const/16 v32, 0xf

    const/4 v9, 0x2

    if-eq v0, v9, :cond_4f

    const v0, -0x1a400197

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v27 .. v27}, Landroidx/compose/foundation/layout/c;->c(LH0/q;)LH0/q;

    move-result-object v0

    invoke-static/range {p4 .. p4}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v2

    invoke-static {v0, v2}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v0

    int-to-float v1, v1

    invoke-static {v1}, LY/i;->g(F)LY/g;

    move-result-object v1

    sget-object v10, LH0/c;->U:LH0/f;

    const/4 v8, 0x6

    invoke-static {v1, v10, v13, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v5

    if-eqz v5, :cond_38

    invoke-virtual {v13, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_20

    :cond_38
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_20
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v4

    invoke-static {v4, v1, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v3, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_39

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3a

    :cond_39
    invoke-static {v2, v13, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3a
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v0, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, LO2/a;->b()J

    move-result-wide v2

    const/16 v19, 0x0

    const/16 v22, 0x186

    const-string v0, "check your sets"

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x0

    move-object/from16 v8, v16

    const-wide/16 v16, 0x0

    move-object/from16 v69, v10

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move-object/from16 v11, v16

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/high16 v23, 0x180000

    const v24, 0xfffa

    move-object/from16 v20, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {v28 .. v28}, LF0/v;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3b

    const v0, -0x54e07c13

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd86

    const-string v0, "no sets were recorded"

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    move-object/from16 v15, p4

    goto :goto_21

    :cond_3b
    const v0, -0x55821bc0

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_21
    const v0, -0x23c51adc

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {v28 .. v28}, LF0/v;->iterator()Ljava/util/Iterator;

    move-result-object v25

    const/4 v4, 0x0

    :goto_22
    move-object/from16 v0, v25

    check-cast v0, LF0/B;

    invoke-virtual {v0}, LF0/B;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-virtual {v0}, LF0/B;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v13, 0x1

    add-int/lit8 v14, v4, 0x1

    if-ltz v4, :cond_4d

    move-object v12, v0

    check-cast v12, LX2/F;

    move-object/from16 v11, v27

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v11, v9}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v0

    const/16 v1, 0x14

    int-to-float v1, v1

    invoke-static {v1}, Le0/g;->b(F)Le0/f;

    move-result-object v1

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v1, LO2/a;->c:J

    invoke-static {v1, v2, v0}, Landroidx/compose/foundation/a;->b(JLH0/q;)LH0/q;

    move-result-object v0

    const/16 v10, 0x10

    int-to-float v1, v10

    const/16 v8, 0xc

    int-to-float v2, v8

    invoke-static {v0, v1, v2}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v0

    sget-object v1, LY/i;->a:LY/b;

    move-object/from16 v7, v65

    const/16 v6, 0x30

    invoke-static {v1, v7, v15, v6}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v5

    if-eqz v5, :cond_3c

    invoke-virtual {v15, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_23

    :cond_3c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_23
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v4

    invoke-static {v4, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_3d

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3e

    :cond_3d
    invoke-static {v2, v15, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3e
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v0, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    float-to-double v0, v9

    const-wide/16 v2, 0x0

    cmpl-double v0, v0, v2

    if-lez v0, :cond_3f

    goto :goto_24

    :cond_3f
    const-string v0, "invalid weight; must be greater than zero"

    invoke-static {v0}, LZ/a;->a(Ljava/lang/String;)V

    :goto_24
    new-instance v0, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v9, v1}, LO3/y3;->b(FF)F

    move-result v1

    invoke-direct {v0, v1, v13}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    sget-object v1, LY/i;->c:LY/d;

    move-object/from16 v2, v69

    const/4 v3, 0x0

    invoke-static {v1, v2, v15, v3}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v5

    invoke-static {v0, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v16

    if-eqz v16, :cond_40

    invoke-virtual {v15, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_25

    :cond_40
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_25
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v3

    invoke-static {v3, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_41

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_42

    :cond_41
    invoke-static {v4, v15, v4, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_42
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v0, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->b()J

    move-result-wide v16

    move-object/from16 v27, v2

    const/4 v1, 0x0

    move-wide/from16 v2, v16

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/16 v16, 0x0

    move-object/from16 v1, v16

    move/from16 v30, v6

    move-object/from16 v6, v16

    move-object/from16 v31, v7

    move-object/from16 v7, v16

    move/from16 v70, v8

    move-object/from16 v8, v16

    const-wide/16 v16, 0x0

    move/from16 v33, v9

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move-object/from16 v71, v11

    move-object/from16 v11, v16

    move-object/from16 v72, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move/from16 v34, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v15, v72

    iget v0, v15, LX2/F;->d:I

    const v13, -0x69fc218d

    if-lez v0, :cond_43

    const v0, -0x695055a2

    move-object/from16 v14, p4

    invoke-virtual {v14, v0}, Lv0/r;->Z(I)V

    iget v0, v15, LX2/F;->d:I

    invoke-static {v0}, LX2/r;->k(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "rested "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v70 .. v70}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v73, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    move-object/from16 v15, p4

    move-object/from16 v13, v73

    const v0, -0x69fc218d

    goto :goto_26

    :cond_43
    move v0, v13

    move-object/from16 v73, v15

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    move-object/from16 v13, v73

    :goto_26
    iget-boolean v1, v13, LX2/F;->c:Z

    if-eqz v1, :cond_44

    const v0, -0x694e4892

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v70 .. v70}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->a()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd86

    const-string v0, "check this one"

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-object/from16 v72, v13

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    move-object/from16 v15, p4

    goto :goto_27

    :cond_44
    move-object/from16 v72, v13

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_27
    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {v72 .. v72}, LX2/F;->a()I

    move-result v0

    const/4 v13, 0x1

    if-le v0, v13, :cond_45

    move v2, v13

    move-object/from16 v14, v72

    goto :goto_28

    :cond_45
    move-object/from16 v14, v72

    const/4 v2, 0x0

    :goto_28
    invoke-virtual {v15, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v12, v67

    and-int/lit16 v11, v12, 0x380

    const/16 v9, 0x100

    if-ne v11, v9, :cond_46

    move v4, v13

    goto :goto_29

    :cond_46
    const/4 v4, 0x0

    :goto_29
    or-int/2addr v0, v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v10, v68

    if-nez v0, :cond_48

    if-ne v1, v10, :cond_47

    goto :goto_2a

    :cond_47
    move-object/from16 v8, p2

    const/4 v7, 0x0

    goto :goto_2b

    :cond_48
    :goto_2a
    new-instance v1, LX2/y;

    move-object/from16 v8, p2

    const/4 v7, 0x0

    invoke-direct {v1, v14, v8, v7}, LX2/y;-><init>(LX2/F;LK4/e;I)V

    invoke-virtual {v15, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_2b
    move-object v3, v1

    check-cast v3, LK4/a;

    const-string v0, "\u2212"

    const/4 v1, 0x0

    const/16 v5, 0x36

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v14}, LX2/F;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v54 .. v54}, LO3/D;->b(I)J

    move-result-wide v4

    sget v1, LO0/u;->h:I

    invoke-static {}, LO0/q;->x()J

    move-result-wide v2

    const/16 v6, 0xe

    int-to-float v1, v6

    const/4 v6, 0x0

    move-object/from16 v13, v71

    const/4 v15, 0x2

    invoke-static {v1, v6, v15, v13}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v1

    const/16 v20, 0x0

    const/16 v22, 0xdb0

    const/4 v6, 0x0

    const/16 v35, 0xe

    const/16 v16, 0x0

    move/from16 v36, v7

    move-object/from16 v7, v16

    move-object/from16 v8, v16

    const-wide/16 v16, 0x0

    move-object/from16 v74, v10

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move/from16 v75, v11

    move-object/from16 v11, v16

    move/from16 v37, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v76, v13

    move-object/from16 v72, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff0

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {v72 .. v72}, LX2/F;->a()I

    move-result v0

    const/16 v15, 0x64

    move-object/from16 v13, p4

    if-ge v0, v15, :cond_49

    move-object/from16 v0, v72

    const/4 v2, 0x1

    goto :goto_2c

    :cond_49
    move/from16 v2, v36

    move-object/from16 v0, v72

    :goto_2c
    invoke-virtual {v13, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    move/from16 v3, v75

    const/16 v6, 0x100

    if-ne v3, v6, :cond_4a

    const/4 v4, 0x1

    goto :goto_2d

    :cond_4a
    move/from16 v4, v36

    :goto_2d
    or-int/2addr v1, v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v14, v74

    if-nez v1, :cond_4c

    if-ne v3, v14, :cond_4b

    goto :goto_2e

    :cond_4b
    move-object/from16 v12, p2

    const/4 v11, 0x1

    goto :goto_2f

    :cond_4c
    :goto_2e
    new-instance v3, LX2/y;

    move-object/from16 v12, p2

    const/4 v11, 0x1

    invoke-direct {v3, v0, v12, v11}, LX2/y;-><init>(LX2/F;LK4/e;I)V

    invoke-virtual {v13, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_2f
    check-cast v3, LK4/a;

    const-string v0, "+"

    const/4 v1, 0x0

    const/16 v5, 0x36

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    move-object v15, v13

    move-object/from16 v68, v14

    move-object/from16 v69, v27

    move-object/from16 v65, v31

    move/from16 v4, v34

    move/from16 v67, v37

    move-object/from16 v27, v76

    goto/16 :goto_22

    :cond_4d
    invoke-static {}, LP3/v5;->j()V

    throw v29

    :cond_4e
    move-object/from16 v12, p2

    move-object v13, v15

    move-object/from16 v76, v27

    move-object/from16 v14, v68

    const/4 v11, 0x1

    const/16 v36, 0x0

    const/16 v70, 0xc

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    move-object v6, v14

    move-object/from16 v80, v63

    move-object/from16 v79, v76

    move-object v14, v13

    goto/16 :goto_38

    :cond_4f
    move/from16 v70, v14

    move/from16 v36, v15

    move-object/from16 v76, v27

    move-object/from16 v14, v68

    move v15, v11

    move v11, v12

    move-object/from16 v12, p2

    const v0, -0x2dd0db88

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    int-to-float v0, v1

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    move-object/from16 v1, v66

    const/16 v2, 0x36

    invoke-static {v0, v1, v13, v2}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v2

    move-object/from16 v9, v76

    invoke-static {v9, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v5

    if-eqz v5, :cond_50

    invoke-virtual {v13, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_30

    :cond_50
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_30
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v4

    invoke-static {v4, v0, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v0

    invoke-static {v0, v2, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v0

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v2

    if-nez v2, :cond_51

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_52

    :cond_51
    invoke-static {v1, v13, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_52
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v0

    invoke-static {v0, v3, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v38 .. v38}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, v11, :cond_53

    const v0, 0x5ecd836a

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v26 .. v26}, LX2/r;->d(Lv0/Y;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8c

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO0/q;->x()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v15, 0x0

    move-object/from16 v77, v9

    move-wide v9, v15

    const/4 v15, 0x0

    move-object v11, v15

    move-object v12, v15

    const-wide/16 v15, 0x0

    move-object/from16 v78, v14

    move-wide v13, v15

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v22, 0xd86

    const-string v0, "set in progress"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto/16 :goto_31

    :cond_53
    move-object/from16 v77, v9

    move-object/from16 v78, v14

    invoke-virtual/range {v28 .. v28}, LF0/v;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_54

    const v0, 0x5ed18d50

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v30 .. v30}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd86

    const-string v0, "waiting for the set"

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto/16 :goto_31

    :cond_54
    const v0, 0x5ed36708

    move-object/from16 v13, p4

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd86

    const-string v0, "rest"

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v25, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {v43 .. v43}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v4, v0

    if-gez v4, :cond_55

    move/from16 v4, v36

    :cond_55
    invoke-static {v4}, LX2/r;->k(I)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v25 .. v25}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->a()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {v28 .. v28}, LF0/v;->size()I

    move-result v0

    const-string v1, "sets done: "

    invoke-static {v0, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static/range {v32 .. v32}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->b()J

    move-result-wide v2

    const/4 v1, 0x0

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_31
    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd86

    const-string v0, "knock twice on the pocket to finish"

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_32
    move-object/from16 v14, p4

    move-object/from16 v80, v63

    move-object/from16 v79, v77

    move-object/from16 v6, v78

    goto/16 :goto_38

    :cond_56
    move/from16 v70, v14

    move/from16 v36, v15

    move-object/from16 v77, v27

    move-object/from16 v78, v68

    const v0, -0x2dd2b7cb

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v39 .. v39}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v4

    invoke-static {}, LO2/a;->a()J

    move-result-wide v2

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto :goto_32

    :cond_57
    move/from16 v70, v14

    move/from16 v36, v15

    move-object/from16 v77, v27

    move-object/from16 v1, v66

    move-object/from16 v78, v68

    const/16 v2, 0x36

    const v0, -0x2de0fffa

    move-object/from16 v15, p4

    invoke-virtual {v15, v0}, Lv0/r;->Z(I)V

    const/16 v0, 0x10

    int-to-float v3, v0

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    invoke-static {v3, v1, v15, v2}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v1

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v3

    move-object/from16 v11, v77

    invoke-static {v11, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v6

    if-eqz v6, :cond_58

    invoke-virtual {v15, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_33

    :cond_58
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_33
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v5

    invoke-static {v5, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_59

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5a

    :cond_59
    invoke-static {v2, v15, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5a
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v9, v63

    iget-object v1, v9, LX2/c;->f:Landroid/hardware/Sensor;

    if-eqz v1, :cond_5b

    const-string v1, "put the phone in your pocket and start the squats. sets and rest are tracked for you"

    :goto_34
    move-object/from16 v21, v1

    goto :goto_35

    :cond_5b
    const-string v1, "no motion sensor on this phone"

    goto :goto_34

    :goto_35
    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v4

    const/16 v0, 0x17

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v13

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v12

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v16, 0x0

    move-object v0, v9

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move-object/from16 v79, v11

    move-object/from16 v11, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x6

    const v24, 0x1f9f2

    move-object/from16 v80, v0

    move-object/from16 v0, v21

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v31 .. v31}, LO3/D;->b(I)J

    move-result-wide v4

    const/16 v0, 0x13

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v13

    invoke-static {}, LO2/a;->c()J

    move-result-wide v2

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v12

    const/16 v22, 0xd86

    const-string v0, "knock twice on the pocket to finish"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v0, LX2/r;->b:[I

    invoke-interface/range {v46 .. v46}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    aget v1, v0, v1

    if-nez v1, :cond_5c

    const-string v0, "rest signal: off"

    goto :goto_36

    :cond_5c
    invoke-interface/range {v46 .. v46}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    aget v0, v0, v1

    invoke-static {v0}, LX2/r;->k(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "rest signal: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_36
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v6, v78

    if-ne v1, v6, :cond_5d

    new-instance v1, LU2/c;

    move-object/from16 v10, v46

    const/16 v2, 0x18

    invoke-direct {v1, v10, v2}, LU2/c;-><init>(Lv0/Y;I)V

    move-object/from16 v14, p4

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_37

    :cond_5d
    move-object/from16 v14, p4

    :goto_37
    move-object v3, v1

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v5, 0xdb0

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_38
    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    move/from16 v0, v70

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    sget-object v1, LH0/c;->R:LH0/g;

    const/4 v15, 0x6

    invoke-static {v0, v1, v14, v15}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v0

    invoke-static/range {p4 .. p4}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->y()Lv0/l0;

    move-result-object v2

    move-object/from16 v3, v79

    invoke-static {v3, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v5

    if-eqz v5, :cond_5e

    invoke-virtual {v14, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_39

    :cond_5e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_39
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v4

    invoke-static {v4, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v0

    invoke-static {v0, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v0

    invoke-virtual/range {p4 .. p4}, Lv0/r;->C()Z

    move-result v2

    if-nez v2, :cond_5f

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    :cond_5f
    invoke-static {v1, v14, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_60
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v0

    invoke-static {v0, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v51 .. v51}, LX2/r;->e(Lv0/Y;)I

    move-result v0

    if-eqz v0, :cond_6a

    const/4 v1, 0x1

    if-eq v0, v1, :cond_68

    const/4 v2, 0x2

    if-eq v0, v2, :cond_64

    const v0, -0x4348d44e

    invoke-virtual {v14, v0}, Lv0/r;->Z(I)V

    move-object/from16 v2, v49

    invoke-virtual {v14, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v7, v59

    const/16 v3, 0x800

    if-ne v7, v3, :cond_61

    move v4, v1

    goto :goto_3a

    :cond_61
    move/from16 v4, v36

    :goto_3a
    or-int/2addr v0, v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_63

    if-ne v1, v6, :cond_62

    goto :goto_3b

    :cond_62
    move-object/from16 v13, p3

    goto :goto_3c

    :cond_63
    :goto_3b
    new-instance v1, LL2/o;

    move-object/from16 v13, p3

    move-object/from16 v3, v28

    invoke-direct {v1, v3, v13, v2, v15}, LL2/o;-><init>(Ljava/lang/Object;LK4/a;Ljava/lang/Object;I)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_3c
    move-object v3, v1

    check-cast v3, LK4/a;

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-string v0, "done"

    const/16 v5, 0x1b6

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto/16 :goto_3e

    :cond_64
    move-object/from16 v13, p3

    move-object/from16 v3, v28

    const v0, -0x4348ddb9

    invoke-virtual {v14, v0}, Lv0/r;->Z(I)V

    move-object/from16 v5, v80

    invoke-virtual {v14, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move/from16 v4, v61

    const/16 v2, 0x20

    if-ne v4, v2, :cond_65

    move v4, v1

    goto :goto_3d

    :cond_65
    move/from16 v4, v36

    :goto_3d
    or-int/2addr v0, v4

    move-object/from16 v4, v48

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_66

    if-ne v1, v6, :cond_67

    :cond_66
    new-instance v12, LX2/z;

    move-object v0, v12

    move/from16 v1, v52

    move-object v2, v3

    move-object/from16 v3, p1

    move-object/from16 v6, v50

    move-object/from16 v7, v51

    move-object/from16 v8, v38

    move-object/from16 v9, v41

    move-object/from16 v10, v40

    move-object/from16 v11, v42

    move-object v15, v12

    move-object/from16 v12, v26

    move-object/from16 v13, v53

    invoke-direct/range {v0 .. v13}, LX2/z;-><init>(FLF0/v;LK4/e;LL2/j;LX2/c;Ljava/lang/Float;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v14, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v15

    :cond_67
    check-cast v1, LK4/a;

    const-string v0, "hold to finish"

    const/4 v2, 0x6

    invoke-static {v0, v1, v14, v2}, LX2/q;->j(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto :goto_3e

    :cond_68
    const v0, -0x4348e617

    invoke-virtual {v14, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_69

    new-instance v0, LU2/c;

    move-object/from16 v2, v51

    move/from16 v1, v54

    invoke-direct {v0, v2, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_69
    move-object v3, v0

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "cancel"

    const/16 v5, 0xdb6

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    goto :goto_3e

    :cond_6a
    move-object/from16 v2, v51

    move/from16 v7, v59

    move-object/from16 v5, v80

    const/4 v1, 0x1

    const v0, -0x25d6c0e7

    invoke-virtual {v14, v0}, Lv0/r;->Z(I)V

    iget-object v0, v5, LX2/c;->f:Landroid/hardware/Sensor;

    if-eqz v0, :cond_6b

    move/from16 v36, v1

    :cond_6b
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_6c

    new-instance v0, LU2/c;

    const/16 v1, 0x19

    invoke-direct {v0, v2, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6c
    move-object v3, v0

    check-cast v3, LK4/a;

    const-string v0, "start exercise"

    const/4 v1, 0x1

    const/16 v5, 0xc36

    move/from16 v2, v36

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    or-int/lit16 v5, v7, 0x1b6

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "close"

    move-object/from16 v3, p3

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->s()V

    :goto_3e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->r()V

    goto :goto_3f

    :cond_6d
    move-object v14, v12

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_3f
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_6e

    new-instance v8, LD0/c;

    const/4 v6, 0x4

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, LD0/c;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    invoke-virtual {v7, v8}, Lv0/p0;->f(LK4/e;)V

    :cond_6e
    return-void
.end method

.method public static final c(LX2/c;LK4/e;LF0/v;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Z)V
    .locals 13

    move-object v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    iget-object v3, v0, LX2/c;->a:LX2/Y;

    iget v8, v3, LX2/Y;->c:I

    const/4 v4, 0x2

    const/4 v11, 0x0

    if-lt v8, v4, :cond_3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p2}, LF0/v;->isEmpty()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    move-object v7, p1

    invoke-interface {p1, v5, v6}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    new-instance v12, LX2/F;

    const/4 v7, 0x3

    if-lt v8, v7, :cond_2

    iget-object v3, v3, LX2/Y;->t:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v7, v4, :cond_0

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    invoke-static {v3}, Ly4/l;->A(Ljava/util/ArrayList;)F

    move-result v4

    invoke-static {v3}, Ly4/l;->C(Ljava/util/ArrayList;)F

    move-result v3

    const v7, 0x3dcccccd    # 0.1f

    invoke-static {v3, v7}, LO3/y3;->a(FF)F

    move-result v3

    div-float v3, v4, v3

    :goto_0
    const v4, 0x3fe66666    # 1.8f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    goto :goto_1

    :cond_1
    move v9, v11

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    move v9, v3

    :goto_2
    invoke-interface/range {p4 .. p4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v10

    move-object v4, v12

    move v7, v8

    invoke-direct/range {v4 .. v10}, LX2/F;-><init>(JIIZI)V

    move-object v3, p2

    invoke-virtual {p2, v12}, LF0/v;->add(Ljava/lang/Object;)Z

    invoke-virtual/range {p3 .. p3}, LL2/j;->f()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v4, p5

    invoke-interface {v4, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    move-object/from16 v4, p6

    invoke-interface {v4, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_3
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const-wide/16 v3, 0x0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    if-eqz p12, :cond_4

    new-instance v3, LX2/Y;

    new-instance v4, LV2/B0;

    const/4 v5, 0x4

    invoke-direct {v4, v1, v2, v5}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    move-object/from16 v1, p9

    move/from16 v2, p10

    invoke-direct {v3, v1, v2, v4}, LX2/Y;-><init>(Ljava/lang/Float;FLK4/c;)V

    iput-object v3, v0, LX2/c;->a:LX2/Y;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, p11

    invoke-interface {v1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_4
    return-void
.end method

.method public static final d(Lv0/Y;)I
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final e(Lv0/Y;)I
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final f(JJLv0/r;I)V
    .locals 14

    move-wide/from16 v3, p2

    move-object/from16 v0, p4

    const v1, -0x13e2a10e

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, p5, 0x6

    const/4 v2, 0x2

    move-wide v12, p0

    if-nez v1, :cond_1

    invoke-virtual {v0, p0, p1}, Lv0/r;->e(J)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    or-int v1, p5, v1

    goto :goto_1

    :cond_1
    move/from16 v1, p5

    :goto_1
    and-int/lit8 v5, p5, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v0, v3, v4}, Lv0/r;->e(J)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v1, v5

    :cond_3
    and-int/lit8 v5, v1, 0x13

    const/16 v6, 0x12

    const/4 v7, 0x1

    if-eq v5, v6, :cond_4

    move v5, v7

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    and-int/2addr v1, v7

    invoke-virtual {v0, v1, v5}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_a

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v0, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-nez v5, :cond_5

    if-ne v6, v7, :cond_6

    :cond_5
    new-instance v6, LE0/e;

    const/16 v5, 0x13

    invoke-direct {v6, v5, v1}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v6, LK4/c;

    invoke-static {v1, v6, v0}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v7, :cond_7

    new-instance v5, LX2/D0;

    const/4 v6, 0x0

    invoke-direct {v5, v2, v6}, LD4/j;-><init>(ILB4/d;)V

    invoke-virtual {v0, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v5, LK4/e;

    invoke-static {v5, v1, v0}, Lv0/b;->u(LK4/e;Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    const-wide/16 v5, 0x0

    cmp-long v2, v3, v5

    if-lez v2, :cond_8

    move-wide v5, v3

    goto :goto_4

    :cond_8
    move-wide v5, v12

    :goto_4
    sget-object v2, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v8, LO0/u;->b:J

    sget-object v10, LO0/q;->a:LO0/L;

    invoke-static {v2, v8, v9, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v8, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v7, :cond_9

    sget-object v9, LX2/C0;->b:LX2/C0;

    invoke-virtual {v0, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    check-cast v9, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v8, v9}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    sget-object v7, LH0/c;->M:LH0/h;

    new-instance v8, LX2/z0;

    invoke-direct {v8, v5, v6, v1}, LX2/z0;-><init>(JLv0/Y;)V

    const v1, -0x22b07438

    invoke-static {v1, v8, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const/4 v11, 0x4

    const/4 v1, 0x0

    const/16 v10, 0xc30

    move-object v5, v2

    move-object v6, v7

    move v7, v1

    move-object/from16 v9, p4

    invoke-static/range {v5 .. v11}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    goto :goto_5

    :cond_a
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_b

    new-instance v7, LX2/A0;

    move-object v0, v7

    move-wide v1, p0

    move-wide/from16 v3, p2

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LX2/A0;-><init>(JJI)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_b
    return-void
.end method

.method public static final g(Ljava/lang/String;IFLH0/q;Lv0/r;I)V
    .locals 30

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v0, p4

    move/from16 v1, p5

    const v5, -0x340b8283    # -3.2045818E7f

    invoke-virtual {v0, v5}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v5, v1, 0x6

    move-object/from16 v14, p0

    if-nez v5, :cond_1

    invoke-virtual {v0, v14}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const/4 v5, 0x4

    goto :goto_0

    :cond_0
    const/4 v5, 0x2

    :goto_0
    or-int/2addr v5, v1

    goto :goto_1

    :cond_1
    move v5, v1

    :goto_1
    and-int/lit8 v6, v1, 0x30

    if-nez v6, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->d(I)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v5, v6

    :cond_3
    and-int/lit16 v6, v1, 0x180

    if-nez v6, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->c(F)Z

    move-result v6

    if-eqz v6, :cond_4

    const/16 v6, 0x100

    goto :goto_3

    :cond_4
    const/16 v6, 0x80

    :goto_3
    or-int/2addr v5, v6

    :cond_5
    and-int/lit16 v6, v1, 0xc00

    if-nez v6, :cond_7

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x800

    goto :goto_4

    :cond_6
    const/16 v6, 0x400

    :goto_4
    or-int/2addr v5, v6

    :cond_7
    move v15, v5

    and-int/lit16 v5, v15, 0x493

    const/16 v6, 0x492

    const/4 v7, 0x0

    if-eq v5, v6, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    move v5, v7

    :goto_5
    and-int/lit8 v6, v15, 0x1

    invoke-virtual {v0, v6, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v5

    sget-object v6, LH0/c;->M:LH0/h;

    invoke-static {v6, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v7, v0, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-eqz v10, :cond_9

    invoke-virtual {v0, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_9
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_6
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v6, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-nez v11, :cond_a

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_b

    :cond_a
    invoke-static {v7, v0, v7, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, LH0/c;->V:LH0/f;

    sget-object v12, LH0/n;->a:LH0/n;

    sget-object v11, LY/i;->c:LY/d;

    const/16 v13, 0x30

    invoke-static {v11, v5, v0, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v13, v0, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v12, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v14

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-eqz v1, :cond_c

    invoke-virtual {v0, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_7
    invoke-static {v10, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6, v13, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v0, Lv0/r;->S:Z

    if-nez v1, :cond_d

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    :cond_d
    invoke-static {v11, v0, v11, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v7, v14, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shr-int/lit8 v1, v15, 0x3

    and-int/lit8 v1, v1, 0xe

    invoke-static {v2, v0, v1}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v5

    sget-wide v8, LO2/a;->j:J

    invoke-static {v12, v3}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v7

    shl-int/lit8 v1, v15, 0x3

    and-int/lit8 v1, v1, 0x70

    or-int/lit16 v11, v1, 0xc00

    const/4 v1, 0x0

    move-object/from16 v6, p0

    move-object/from16 v10, p4

    move-object v13, v12

    const/4 v14, 0x1

    move v12, v1

    invoke-static/range {v5 .. v12}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    sget-object v25, LO2/b;->k:Lr1/N;

    sget-wide v7, LO0/u;->c:J

    const/4 v1, 0x2

    int-to-float v1, v1

    const/4 v5, 0x0

    invoke-static {v5, v1, v14, v13}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v6

    new-instance v1, LC1/k;

    const/4 v5, 0x3

    invoke-direct {v1, v5}, LC1/k;-><init>(I)V

    and-int/lit8 v5, v15, 0xe

    or-int/lit16 v5, v5, 0x1b0

    move/from16 v27, v5

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v15, 0x0

    move v5, v14

    move-wide v14, v15

    const/16 v16, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const v28, 0x180d80

    const v29, 0xcdf8

    move-object/from16 v5, p0

    move-object/from16 v17, v1

    move-object/from16 v26, p4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_f
    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_10

    new-instance v8, LW2/i;

    const/4 v6, 0x1

    move-object v0, v8

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v6}, LW2/i;-><init>(Ljava/lang/Object;IFLH0/q;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_10
    return-void
.end method

.method public static final h(LN2/a;LD0/g;LK4/a;LK4/c;LH0/q;Lv0/r;I)V
    .locals 43

    move-object/from16 v10, p0

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move-object/from16 v14, p5

    move/from16 v15, p6

    const-string v0, "backdrop"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onAdd"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "onGoTab"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x250b7b29

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v15, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v14, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v15

    goto :goto_1

    :cond_1
    move v0, v15

    :goto_1
    and-int/lit8 v2, v15, 0x30

    move-object/from16 v9, p1

    if-nez v2, :cond_3

    invoke-virtual {v14, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v15, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v14, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/16 v2, 0x100

    goto :goto_3

    :cond_4
    const/16 v2, 0x80

    :goto_3
    or-int/2addr v0, v2

    :cond_5
    and-int/lit16 v2, v15, 0xc00

    if-nez v2, :cond_7

    invoke-virtual {v14, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/16 v2, 0x800

    goto :goto_4

    :cond_6
    const/16 v2, 0x400

    :goto_4
    or-int/2addr v0, v2

    :cond_7
    and-int/lit16 v2, v15, 0x6000

    if-nez v2, :cond_9

    invoke-virtual {v14, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/16 v2, 0x4000

    goto :goto_5

    :cond_8
    const/16 v2, 0x2000

    :goto_5
    or-int/2addr v0, v2

    :cond_9
    and-int/lit16 v2, v0, 0x2493

    const/16 v3, 0x2492

    if-eq v2, v3, :cond_a

    const/4 v2, 0x1

    goto :goto_6

    :cond_a
    const/4 v2, 0x0

    :goto_6
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {v14, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static/range {p5 .. p5}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v6

    invoke-static {v11, v14}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v5

    invoke-static {v12, v14}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Lv0/n;->a:Lv0/U;

    if-ne v3, v4, :cond_b

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v3}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v3

    invoke-virtual {v14, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v3, Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    const/4 v1, 0x0

    if-ne v7, v4, :cond_c

    new-instance v7, LX2/v0;

    invoke-direct {v7, v3, v1}, LX2/v0;-><init>(Lv0/Y;LB4/d;)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v7, LK4/e;

    invoke-static {v7, v8, v14}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_d

    const/high16 v7, 0x438b0000    # 278.0f

    goto :goto_7

    :cond_d
    const/high16 v7, 0x42700000    # 60.0f

    :goto_7
    const v8, 0x3f3851ec    # 0.72f

    move-object/from16 v25, v5

    const/high16 v5, 0x43820000    # 260.0f

    const/4 v9, 0x4

    invoke-static {v8, v5, v1, v9}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    const-string v8, "barWidth"

    invoke-static {v7, v5, v8, v14}, LR/g;->a(FLR/z;Ljava/lang/String;Lv0/r;)Lv0/T0;

    move-result-object v5

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LD1/f;

    iget v7, v7, LD1/f;->I:F

    const/high16 v8, 0x42700000    # 60.0f

    sub-float/2addr v7, v8

    const/high16 v8, 0x435a0000    # 218.0f

    div-float/2addr v7, v8

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v7, v8, v9}, LO3/y3;->d(FFF)F

    move-result v8

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_e

    sget-object v7, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object/from16 v18, v7

    check-cast v18, Lv0/Y;

    invoke-interface/range {v18 .. v18}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_f

    const v7, 0x3f733333    # 0.95f

    goto :goto_8

    :cond_f
    move v7, v9

    :goto_8
    const v9, 0x3f19999a    # 0.6f

    move/from16 v26, v8

    const/high16 v8, 0x44160000    # 600.0f

    const/4 v10, 0x4

    invoke-static {v9, v8, v1, v10}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v11

    const-string v10, "barScale"

    const/16 v1, 0xc30

    invoke-static {v7, v11, v10, v14, v1}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v7

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v4, :cond_10

    sget-object v10, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v14, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    if-eqz v11, :cond_11

    const v11, 0x3f6e147b    # 0.93f

    const/4 v1, 0x4

    :goto_9
    const/4 v12, 0x0

    goto :goto_a

    :cond_11
    const/4 v1, 0x4

    const/high16 v11, 0x3f800000    # 1.0f

    goto :goto_9

    :goto_a
    invoke-static {v9, v8, v12, v1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    const-string v8, "plusScale"

    const/16 v9, 0xc30

    invoke-static {v11, v1, v8, v14, v9}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v11

    const v1, 0x43ab8000    # 343.0f

    invoke-static {v13, v1}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v8, LY/i;->b:LY/b;

    sget-object v9, LH0/c;->S:LH0/g;

    const/16 v12, 0x36

    invoke-static {v8, v9, v14, v12}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v8

    iget-wide v12, v14, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v15, v14, Lv0/r;->S:Z

    if-eqz v15, :cond_12

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_12
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_b
    sget-object v15, Lg1/j;->f:Lg1/h;

    invoke-static {v15, v8, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->e:Lg1/h;

    invoke-static {v8, v12, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    move-object/from16 v27, v10

    iget-boolean v10, v14, Lv0/r;->S:Z

    if-nez v10, :cond_13

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v28, v11

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_14

    goto :goto_c

    :cond_13
    move-object/from16 v28, v11

    :goto_c
    invoke-static {v9, v14, v9, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_14
    sget-object v10, Lg1/j;->d:Lg1/h;

    invoke-static {v10, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, LH0/n;->a:LH0/n;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/f;

    iget v1, v1, LD1/f;->I:F

    const/high16 v9, 0x42700000    # 60.0f

    invoke-static {v11, v1, v9}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v1

    invoke-virtual {v14, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v5, :cond_15

    if-ne v9, v4, :cond_16

    :cond_15
    new-instance v9, LM2/M;

    const/4 v5, 0x7

    invoke-direct {v9, v7, v5}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v14, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v9, LK4/c;

    invoke-static {v1, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-object v9, Lx4/n;->a:Lx4/n;

    invoke-virtual {v14, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v14, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v5, :cond_17

    if-ne v7, v4, :cond_18

    :cond_17
    new-instance v7, LX2/x0;

    const/16 v21, 0x0

    move-object/from16 v16, v7

    move-object/from16 v17, v6

    move-object/from16 v19, v3

    move-object/from16 v20, v2

    invoke-direct/range {v16 .. v21}, LX2/x0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v14, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v7, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v9, v7}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_19

    new-instance v2, LV2/n;

    const/16 v5, 0xf

    invoke-direct {v2, v5}, LV2/n;-><init>(I)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    check-cast v2, LK4/c;

    invoke-static {v1, v2}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-object v7, LH0/c;->I:LH0/h;

    const/4 v5, 0x0

    invoke-static {v7, v5}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    move-object/from16 v16, v6

    iget-wide v5, v14, Lv0/r;->T:J

    invoke-static {v5, v6}, Ljava/lang/Long;->hashCode(J)I

    move-result v5

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v6

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    move-object/from16 v17, v3

    iget-boolean v3, v14, Lv0/r;->S:Z

    if-eqz v3, :cond_1a

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_d

    :cond_1a
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_d
    invoke-static {v15, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v8, v6, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_1b

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    :cond_1b
    invoke-static {v5, v14, v5, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1c
    invoke-static {v10, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    sget-object v5, Le0/g;->a:Le0/f;

    const-wide v29, 0xff8e8e93L

    invoke-static/range {v29 .. v30}, LO0/q;->d(J)J

    move-result-wide v1

    sget-object v31, LN2/n;->j:Lv0/c0;

    invoke-virtual/range {v31 .. v31}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v1, v2, v3}, LO0/u;->b(JF)J

    move-result-wide v18

    invoke-virtual {v6}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v20

    and-int/lit8 v32, v0, 0x7e

    const/16 v21, 0x0

    const/16 v33, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v5

    move-object/from16 v34, v4

    move-object/from16 v35, v17

    move-wide/from16 v3, v18

    move-object/from16 v37, v5

    move-object/from16 v36, v25

    const/16 v17, 0x0

    move-object/from16 v5, v20

    move-object/from16 v23, v10

    move-object/from16 v38, v16

    move-object v10, v6

    move/from16 v6, v21

    move-object/from16 v39, v7

    move/from16 v7, v33

    move-object/from16 v41, v8

    move/from16 v40, v26

    move-object/from16 v8, p5

    move-object/from16 v42, v9

    move/from16 v9, v32

    invoke-static/range {v0 .. v9}, LN2/c;->a(LN2/a;LD0/g;Le0/f;JLH0/q;FZLv0/r;I)V

    const v0, 0x7f070074

    const/4 v9, 0x0

    invoke-static {v0, v14, v9}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v0

    sget-wide v24, LO0/u;->c:J

    sget-object v8, LH0/c;->M:LH0/h;

    invoke-virtual {v10, v11, v8}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v1

    const/16 v2, 0x18

    int-to-float v2, v2

    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v1

    move/from16 v7, v40

    invoke-virtual {v14, v7}, Lv0/r;->c(F)Z

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v6, v34

    if-nez v2, :cond_1d

    if-ne v3, v6, :cond_1e

    :cond_1d
    new-instance v3, LX2/u0;

    const/4 v2, 0x0

    invoke-direct {v3, v2, v7}, LX2/u0;-><init>(IF)V

    invoke-virtual {v14, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v3, LK4/c;

    invoke-static {v1, v3}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    const/16 v16, 0x0

    const-string v1, "menu"

    const/16 v17, 0xc30

    move-wide/from16 v3, v24

    move-object/from16 v5, p5

    move-object v9, v6

    move/from16 v6, v17

    move-object/from16 v22, v11

    move v11, v7

    move/from16 v7, v16

    invoke-static/range {v0 .. v7}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v10}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v0

    move-object/from16 v6, v37

    invoke-static {v0, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual {v14, v11}, Lv0/r;->c(F)Z

    move-result v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_1f

    if-ne v2, v9, :cond_20

    :cond_1f
    new-instance v2, LX2/u0;

    const/4 v1, 0x1

    invoke-direct {v2, v1, v11}, LX2/u0;-><init>(IF)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v2, LK4/c;

    invoke-static {v0, v2}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v8, v1}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v14, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v4, v14, Lv0/r;->S:Z

    if-eqz v4, :cond_21

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_e

    :cond_21
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_e
    invoke-static {v15, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v7, v41

    invoke-static {v7, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_23

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_22

    goto :goto_10

    :cond_22
    :goto_f
    move-object/from16 v11, v23

    goto :goto_11

    :cond_23
    :goto_10
    invoke-static {v1, v14, v1, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_f

    :goto_11
    invoke-static {v11, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Landroidx/compose/foundation/layout/c;->k()LH0/q;

    move-result-object v0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v0, v5}, Landroidx/compose/foundation/layout/c;->b(LH0/q;F)LH0/q;

    move-result-object v0

    sget-object v1, LY/i;->a:LY/b;

    sget-object v2, LH0/c;->R:LH0/g;

    const/4 v3, 0x0

    invoke-static {v1, v2, v14, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v2, v14, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v4, v14, Lv0/r;->S:Z

    if-eqz v4, :cond_24

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_12

    :cond_24
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_12
    invoke-static {v15, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v3, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v14, Lv0/r;->S:Z

    if-nez v1, :cond_25

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    :cond_25
    invoke-static {v2, v14, v2, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_26
    invoke-static {v11, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5}, LY/j0;->a(F)LH0/q;

    move-result-object v3

    const v1, 0x7f07007c

    const/high16 v2, 0x41c00000    # 24.0f

    const-string v0, "home"

    const/16 v16, 0x186

    move-object/from16 v4, p5

    move/from16 v17, v5

    move/from16 v5, v16

    invoke-static/range {v0 .. v5}, LX2/r;->g(Ljava/lang/String;IFLH0/q;Lv0/r;I)V

    invoke-static/range {v17 .. v17}, LY/j0;->a(F)LH0/q;

    move-result-object v3

    const v1, 0x7f07007b

    const-string v0, "progress"

    const/16 v5, 0x186

    invoke-static/range {v0 .. v5}, LX2/r;->g(Ljava/lang/String;IFLH0/q;Lv0/r;I)V

    invoke-static/range {v17 .. v17}, LY/j0;->a(F)LH0/q;

    move-result-object v3

    const v1, 0x7f07007e

    const/high16 v2, 0x41a00000    # 20.0f

    const-string v0, "profile"

    invoke-static/range {v0 .. v5}, LX2/r;->g(Ljava/lang/String;IFLH0/q;Lv0/r;I)V

    const/4 v5, 0x1

    invoke-virtual {v14, v5}, Lv0/r;->p(Z)V

    invoke-virtual {v14, v5}, Lv0/r;->p(Z)V

    invoke-virtual {v14, v5}, Lv0/r;->p(Z)V

    const/high16 v0, 0x40a00000    # 5.0f

    move-object/from16 v3, v22

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v3, v0, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v0, v14, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    invoke-static {v3, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    move-object/from16 v1, v28

    invoke-virtual {v14, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_27

    if-ne v4, v9, :cond_28

    :cond_27
    new-instance v4, LM2/M;

    const/16 v2, 0x8

    invoke-direct {v4, v1, v2}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_28
    check-cast v4, LK4/c;

    invoke-static {v0, v4}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    move-object/from16 v1, v38

    invoke-virtual {v14, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    move-object/from16 v4, v36

    invoke-virtual {v14, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    or-int v2, v2, v16

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_29

    if-ne v5, v9, :cond_2a

    :cond_29
    new-instance v5, LX2/x0;

    const/16 v21, 0x1

    move-object/from16 v16, v5

    move-object/from16 v17, v1

    move-object/from16 v18, v27

    move-object/from16 v19, v35

    move-object/from16 v20, v4

    invoke-direct/range {v16 .. v21}, LX2/x0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v14, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2a
    check-cast v5, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    move-object/from16 v1, v42

    invoke-static {v0, v1, v5}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_2b

    new-instance v1, LV2/n;

    const/16 v2, 0x10

    invoke-direct {v1, v2}, LV2/n;-><init>(I)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2b
    check-cast v1, LK4/c;

    invoke-static {v0, v1}, Lo1/l;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    move-object/from16 v1, v39

    const/4 v9, 0x0

    invoke-static {v1, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v4, v14, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v5, v14, Lv0/r;->S:Z

    if-eqz v5, :cond_2c

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_13

    :cond_2c
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_13
    invoke-static {v15, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v14, Lv0/r;->S:Z

    if-nez v1, :cond_2d

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    :cond_2d
    invoke-static {v2, v14, v2, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2e
    invoke-static {v11, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v29 .. v30}, LO0/q;->d(J)J

    move-result-wide v0

    invoke-virtual/range {v31 .. v31}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v0, v1, v2}, LO0/u;->b(JF)J

    move-result-wide v4

    invoke-virtual {v10}, Landroidx/compose/foundation/layout/a;->d()LH0/q;

    move-result-object v7

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v6

    move-object v13, v3

    move-wide v3, v4

    const/4 v15, 0x1

    move-object v5, v7

    move v6, v12

    move v7, v11

    move-object v11, v8

    move-object/from16 v8, p5

    move v12, v9

    move/from16 v9, v32

    invoke-static/range {v0 .. v9}, LN2/c;->a(LN2/a;LD0/g;Le0/f;JLH0/q;FZLv0/r;I)V

    const v0, 0x7f07007d

    invoke-static {v0, v14, v12}, LP3/V;->a(ILv0/r;I)LT0/b;

    move-result-object v0

    invoke-virtual {v10, v13, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const/4 v7, 0x0

    const-string v1, "add exercise"

    const/16 v6, 0xc30

    move-wide/from16 v3, v24

    move-object/from16 v5, p5

    invoke-static/range {v0 .. v7}, LO3/Q2;->a(LT0/b;Ljava/lang/String;LH0/q;JLv0/r;II)V

    invoke-virtual {v14, v15}, Lv0/r;->p(Z)V

    invoke-virtual {v14, v15}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_2f
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    :goto_14
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_30

    new-instance v9, LR/y0;

    const/4 v7, 0x2

    move-object v0, v9

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v6, p6

    invoke-direct/range {v0 .. v7}, LR/y0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_30
    return-void
.end method

.method public static i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;
    .locals 4

    const-string v0, "c"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, LX2/r;->o(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/f;

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    if-nez v1, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx4/f;

    iget-object v3, v2, Lx4/f;->I:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    sub-int/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v2

    add-int/2addr p1, v2

    goto :goto_1

    :cond_2
    int-to-float p0, p1

    int-to-float p1, v1

    div-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float/2addr p1, p0

    const/high16 p0, 0x42c80000    # 100.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    const/16 p1, 0x64

    invoke-static {p0, v0, p1}, LO3/y3;->e(III)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static j(Landroid/content/Context;Ljava/lang/String;II)V
    .locals 3

    const-string v0, "c"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-static {p0, p1}, LX2/r;->o(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    new-instance v2, Lx4/f;

    invoke-direct {v2, p2, p3}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2}, Ly4/l;->D(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object p2

    const/16 p3, 0x32

    invoke-static {p3, p2}, Ly4/l;->K(ILjava/util/List;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lx4/f;

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iget-object v2, p3, Lx4/f;->I:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object v1

    iget-object p3, p3, Lx4/f;->J:Ljava/lang/Object;

    check-cast p3, Ljava/lang/Number;

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result p3

    invoke-virtual {v1, p3}, Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;

    move-result-object p3

    invoke-virtual {v0, p3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string p2, "autocount"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, "stat_"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static final k(I)Ljava/lang/String;
    .locals 2

    div-int/lit8 v0, p0, 0x3c

    rem-int/lit8 p0, p0, 0x3c

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    invoke-static {v1, p0}, LS4/j;->s(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "exerciseName"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "toLowerCase(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LX2/q;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, LX2/G;

    iget-object v3, v3, LX2/G;->c:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v4}, LS4/j;->l(Ljava/lang/CharSequence;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_3
    move-object v1, v2

    :goto_1
    check-cast v1, LX2/G;

    if-eqz v1, :cond_4

    iget-object v2, v1, LX2/G;->a:Ljava/lang/String;

    :cond_4
    return-object v2
.end method

.method public static m(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Float;
    .locals 1

    const-string v0, "c"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, LX2/r;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    new-instance p1, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p0, v0}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LX2/H;

    iget v0, v0, LX2/H;->a:F

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {p1}, Ly4/l;->H(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Float;

    :goto_1
    return-object p0
.end method

.method public static n(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 11

    sget-object v0, Ly4/s;->I:Ly4/s;

    const-string v1, "smp_"

    const-string v2, "c"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "key"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "autocount"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(I)V

    move v1, v4

    :goto_0
    if-ge v1, p0, :cond_2

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "t"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const-string v6, "k"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    double-to-float v3, v6

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    new-array v7, v6, [F

    move v8, v4

    :goto_1
    if-ge v8, v6, :cond_1

    invoke-virtual {v5, v8}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v9

    double-to-float v9, v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_2

    :cond_1
    new-instance v5, LX2/H;

    invoke-direct {v5, v3, v7}, LX2/H;-><init>(F[F)V

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :goto_2
    invoke-static {p0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    :cond_2
    instance-of p0, p1, Lx4/h;

    if-eqz p0, :cond_3

    goto :goto_3

    :cond_3
    move-object v0, p1

    :goto_3
    check-cast v0, Ljava/util/List;

    return-object v0
.end method

.method public static o(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 7

    sget-object v0, Ly4/s;->I:Ly4/s;

    const-string v1, "stat_"

    const-string v2, "c"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "key"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v3, "autocount"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-direct {v2, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result p0

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(I)V

    move v1, v4

    :goto_0
    if-ge v1, p0, :cond_1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v3, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v6, Lx4/f;

    invoke-direct {v6, v5, v3}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-static {p0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    :cond_1
    instance-of p0, p1, Lx4/h;

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, p1

    :goto_1
    check-cast v0, Ljava/util/List;

    return-object v0
.end method
