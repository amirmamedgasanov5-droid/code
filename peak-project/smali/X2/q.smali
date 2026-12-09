.class public abstract LX2/q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    new-instance v0, LX2/G;

    const-string v1, "\u043f\u0440\u0438\u0441\u0435\u0434"

    const-string v2, "squat"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const v3, 0x4019999a    # 2.4f

    invoke-direct {v0, v2, v2, v1, v3}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v1, LX2/G;

    const-string v2, "\u0436\u0438\u043c \u043d\u043e\u0433"

    const-string v4, "leg press"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v5, "leg_press"

    invoke-direct {v1, v5, v4, v2, v3}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v2, LX2/G;

    const-string v4, "\u0441\u0442\u0430\u043d\u043e\u0432\u0430\u044f"

    const-string v5, "deadlift"

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v2, v5, v5, v4, v3}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v3, LX2/G;

    const-string v4, "\u0431\u0438\u0446\u0435\u043f\u0441"

    const-string v5, "\u0441\u0433\u0438\u0431\u0430\u043d"

    const-string v6, "curl"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const v5, 0x3fb33333    # 1.4f

    const-string v7, "biceps curl"

    invoke-direct {v3, v6, v7, v4, v5}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v4, LX2/G;

    const-string v5, "chin"

    const-string v6, "\u043f\u043e\u0434\u0442\u044f\u0433"

    const-string v7, "pull-up"

    const-string v8, "pull up"

    const-string v9, "pullup"

    filled-new-array {v7, v8, v9, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const-string v6, "pull_up"

    const v8, 0x3fe66666    # 1.8f

    invoke-direct {v4, v6, v7, v5, v8}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v5, LX2/G;

    const-string v6, "pushup"

    const-string v7, "\u043e\u0442\u0436\u0438\u043c"

    const-string v9, "push-up"

    const-string v10, "push up"

    filled-new-array {v9, v10, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const v7, 0x3f99999a    # 1.2f

    const-string v10, "push_up"

    invoke-direct {v5, v10, v9, v6, v7}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v6, LX2/G;

    const-string v7, "\u0436\u0438\u043c \u043b\u0435\u0436"

    const-string v9, "bench"

    filled-new-array {v9, v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    const-string v10, "bench press"

    invoke-direct {v6, v9, v10, v7, v8}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    new-instance v7, LX2/G;

    const-string v9, "\u0436\u0438\u043c \u0441\u0442\u043e\u044f"

    const-string v10, "\u0430\u0440\u043c\u0435\u0439\u0441\u043a"

    const-string v11, "overhead"

    const-string v12, "shoulder press"

    const-string v13, "military"

    filled-new-array {v11, v12, v13, v9, v10}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    const-string v10, "ohp"

    invoke-direct {v7, v10, v12, v9, v8}, LX2/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;F)V

    filled-new-array/range {v0 .. v7}, [LX2/G;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, LX2/q;->a:Ljava/util/List;

    return-void
.end method

.method public static final a(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;Lv0/r;II)V
    .locals 63

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v0, p2

    move-object/from16 v1, p4

    move/from16 v6, p5

    const-string v4, "exercise"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "onUse"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "onClose"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, -0x13542351

    invoke-virtual {v1, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v6, 0x6

    if-nez v4, :cond_1

    invoke-virtual {v1, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v6

    goto :goto_1

    :cond_1
    move v4, v6

    :goto_1
    and-int/lit8 v5, v6, 0x30

    const/16 v29, 0x10

    if-nez v5, :cond_3

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    move/from16 v5, v29

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v6, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_5
    and-int/lit8 v5, p6, 0x8

    if-eqz v5, :cond_7

    or-int/lit16 v4, v4, 0xc00

    :cond_6
    move-object/from16 v8, p3

    goto :goto_5

    :cond_7
    and-int/lit16 v8, v6, 0xc00

    if-nez v8, :cond_6

    move-object/from16 v8, p3

    invoke-virtual {v1, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    const/16 v9, 0x800

    goto :goto_4

    :cond_8
    const/16 v9, 0x400

    :goto_4
    or-int/2addr v4, v9

    :goto_5
    and-int/lit16 v9, v4, 0x493

    const/16 v10, 0x492

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-eq v9, v10, :cond_9

    move v9, v13

    goto :goto_6

    :cond_9
    move v9, v14

    :goto_6
    and-int/lit8 v10, v4, 0x1

    invoke-virtual {v1, v10, v9}, Lv0/r;->R(IZ)Z

    move-result v9

    if-eqz v9, :cond_4c

    if-eqz v5, :cond_a

    const/16 v30, 0x0

    goto :goto_7

    :cond_a
    move-object/from16 v30, v8

    :goto_7
    sget-object v5, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v1, v5}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    sget-object v8, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v1, v8}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    invoke-static/range {p4 .. p4}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v12

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    sget-object v11, Lv0/n;->a:Lv0/U;

    if-ne v10, v11, :cond_b

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v1, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v10, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v11, :cond_c

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v15

    invoke-virtual {v1, v15}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v15, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    const/4 v7, 0x3

    if-ne v9, v11, :cond_d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    move-object/from16 v31, v9

    check-cast v31, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v11, :cond_e

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    move-object/from16 v32, v9

    check-cast v32, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v11, :cond_f

    const-wide/16 v16, 0x0

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v9, Lv0/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v11, :cond_10

    new-array v7, v13, [I

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v7, [I

    invoke-static {v14, v1}, LX2/q;->k(ILv0/r;)V

    invoke-static {v10}, LX2/q;->b(Lv0/Y;)I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_11

    const/4 v13, 0x1

    goto :goto_8

    :cond_11
    const/4 v13, 0x0

    :goto_8
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v11, :cond_12

    new-instance v14, LU2/b;

    const/16 v0, 0x11

    invoke-direct {v14, v0}, LU2/b;-><init>(I)V

    invoke-virtual {v1, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v14, LK4/a;

    const/16 v0, 0x30

    const/4 v2, 0x0

    invoke-static {v13, v14, v1, v0, v2}, LO3/w4;->a(ZLK4/a;Lv0/r;II)V

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_13

    const/4 v13, 0x1

    goto :goto_9

    :cond_13
    move v13, v2

    :goto_9
    invoke-static {v13, v1, v2}, LX2/q;->e(ZLv0/r;I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v11, :cond_16

    if-nez v30, :cond_14

    invoke-static/range {p0 .. p0}, LX2/r;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a

    :cond_14
    move-object/from16 v2, v30

    :goto_a
    if-eqz v2, :cond_15

    invoke-static {v5, v2}, LX2/r;->m(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v2

    goto :goto_b

    :cond_15
    const/4 v2, 0x0

    :goto_b
    invoke-virtual {v1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    check-cast v2, Ljava/lang/Float;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v11, :cond_1b

    new-instance v13, LX2/Y;

    if-nez v30, :cond_17

    invoke-static/range {p0 .. p0}, LX2/r;->l(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v14, v16

    goto :goto_c

    :cond_17
    move-object/from16 v14, v30

    :goto_c
    sget-object v16, LX2/q;->a:Ljava/util/List;

    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_d
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_19

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, LX2/G;

    iget-object v0, v0, LX2/G;->a:Ljava/lang/String;

    invoke-virtual {v0, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_e

    :cond_18
    const/16 v0, 0x30

    goto :goto_d

    :cond_19
    const/16 v17, 0x0

    :goto_e
    move-object/from16 v0, v17

    check-cast v0, LX2/G;

    if-eqz v0, :cond_1a

    iget v0, v0, LX2/G;->d:F

    goto :goto_f

    :cond_1a
    const v0, 0x3fcccccd    # 1.6f

    :goto_f
    new-instance v14, LV2/B0;

    const/4 v3, 0x3

    invoke-direct {v14, v15, v9, v3}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-direct {v13, v2, v0, v14}, LX2/Y;-><init>(Ljava/lang/Float;FLK4/c;)V

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object v0, v13

    check-cast v0, LX2/Y;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v11, :cond_1c

    new-instance v3, LX2/c;

    new-instance v13, LX2/i;

    const/16 v21, 0x0

    move-object/from16 v16, v13

    move-object/from16 v17, v7

    move-object/from16 v18, v0

    move-object/from16 v19, v15

    move-object/from16 v20, v10

    invoke-direct/range {v16 .. v21}, LX2/i;-><init>([ILX2/Y;Lv0/Y;Lv0/Y;I)V

    new-instance v14, LX2/i;

    const/16 v21, 0x1

    move-object/from16 v16, v14

    invoke-direct/range {v16 .. v21}, LX2/i;-><init>([ILX2/Y;Lv0/Y;Lv0/Y;I)V

    const/16 v22, 0x4

    const/16 v19, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v5

    move-object/from16 v20, v13

    move-object/from16 v21, v14

    invoke-direct/range {v16 .. v22}, LX2/c;-><init>(Landroid/content/Context;LX2/Y;LX2/f;LK4/c;LK4/c;I)V

    invoke-virtual {v1, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    check-cast v3, LX2/c;

    sget-object v5, Lx4/n;->a:Lx4/n;

    invoke-virtual {v1, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v13, v14

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_1d

    if-ne v14, v11, :cond_1e

    :cond_1d
    new-instance v14, LX2/d;

    const/4 v13, 0x0

    invoke-direct {v14, v8, v3, v13}, LX2/d;-><init>(Landroid/view/View;LX2/c;I)V

    invoke-virtual {v1, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v14, LK4/c;

    invoke-static {v5, v14, v1}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v8, v13

    invoke-virtual {v1, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    or-int/2addr v8, v13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v8, :cond_1f

    if-ne v13, v11, :cond_20

    :cond_1f
    new-instance v13, LX2/j;

    const/16 v21, 0x0

    move-object/from16 v16, v13

    move-object/from16 v17, v7

    move-object/from16 v18, v3

    move-object/from16 v19, v12

    move-object/from16 v20, v10

    invoke-direct/range {v16 .. v21}, LX2/j;-><init>([ILX2/c;LL2/j;Lv0/Y;LB4/d;)V

    invoke-virtual {v1, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v13, LK4/e;

    invoke-static {v13, v5, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15}, LX2/q;->d(Lv0/Y;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v1, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v7, v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_21

    if-ne v8, v11, :cond_22

    :cond_21
    new-instance v8, LX2/k;

    const/16 v21, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v12

    move-object/from16 v18, v0

    move-object/from16 v19, v15

    move-object/from16 v20, v32

    invoke-direct/range {v16 .. v21}, LX2/k;-><init>(LL2/j;LX2/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v1, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    check-cast v8, LK4/e;

    invoke-static {v8, v5, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v1, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v1, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v5, v7

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-nez v5, :cond_23

    if-ne v7, v11, :cond_24

    :cond_23
    new-instance v7, LX2/l;

    const/16 v22, 0x0

    move-object/from16 v16, v7

    move-object/from16 v17, v12

    move-object/from16 v18, v3

    move-object/from16 v19, v10

    move-object/from16 v20, v31

    move-object/from16 v21, v9

    invoke-direct/range {v16 .. v22}, LX2/l;-><init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v1, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v7, LK4/e;

    invoke-static {v7, v0, v1}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, LH0/n;->a:LH0/n;

    sget-object v7, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v13, LO0/u;->b:J

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v7, v13, v14, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v11, :cond_25

    new-instance v9, LU2/b;

    move-object/from16 v33, v3

    const/16 v3, 0x11

    invoke-direct {v9, v3}, LU2/b;-><init>(I)V

    invoke-virtual {v1, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_10

    :cond_25
    move-object/from16 v33, v3

    :goto_10
    check-cast v9, LK4/a;

    move/from16 v34, v4

    move-object/from16 p3, v15

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v15, 0x3

    invoke-static {v5, v3, v4, v9, v15}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->I:LH0/h;

    invoke-static {v5, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    move-object v9, v4

    iget-wide v3, v1, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v9, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v9

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v15, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v6, v1, Lv0/r;->S:Z

    if-eqz v6, :cond_26

    invoke-virtual {v1, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_26
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_11
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v5, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v4, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Lg1/j;->g:Lg1/h;

    move-object/from16 v17, v8

    iget-boolean v8, v1, Lv0/r;->S:Z

    if-nez v8, :cond_27

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v18, v10

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_28

    goto :goto_12

    :cond_27
    move-object/from16 v18, v10

    :goto_12
    invoke-static {v3, v1, v3, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_28
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v9, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v8

    invoke-static {v8}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v8

    const/16 v9, 0x18

    int-to-float v9, v9

    invoke-static {v8, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v8

    sget-object v10, LH0/c;->V:LH0/f;

    sget-object v9, LY/i;->c:LY/d;

    move-object/from16 v35, v7

    const/16 v7, 0x30

    invoke-static {v9, v10, v1, v7}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v7

    move-object/from16 v19, v10

    iget-wide v9, v1, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v8, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    move-object/from16 v20, v11

    iget-boolean v11, v1, Lv0/r;->S:Z

    if-eqz v11, :cond_29

    invoke-virtual {v1, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_13

    :cond_29
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_13
    invoke-static {v6, v7, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v10, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-nez v7, :cond_2a

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v7, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2b

    :cond_2a
    invoke-static {v9, v1, v9, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2b
    invoke-static {v3, v8, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v7, 0x8

    int-to-float v7, v7

    invoke-static {v7}, LY/i;->g(F)LY/g;

    move-result-object v8

    sget-object v9, LH0/c;->S:LH0/g;

    const/16 v11, 0x36

    invoke-static {v8, v9, v1, v11}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v8

    iget-wide v9, v1, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v0, v1}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v11

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    move/from16 v36, v7

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-eqz v7, :cond_2c

    invoke-virtual {v1, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_14

    :cond_2c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_14
    invoke-static {v6, v8, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v10, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v1, Lv0/r;->S:Z

    if-nez v7, :cond_2d

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2e

    :cond_2d
    invoke-static {v9, v1, v9, v4}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2e
    invoke-static {v3, v11, v1}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-eqz v2, :cond_2f

    const-string v2, "auto count \u00b7 your movement"

    goto :goto_15

    :cond_2f
    const-string v2, "auto count"

    :goto_15
    sget-object v37, LO2/b;->f:Lr1/N;

    sget-wide v38, LO2/a;->j:J

    const/16 v23, 0x0

    const/16 v26, 0x180

    const/4 v7, 0x0

    move-object v11, v5

    move-object v5, v7

    const-wide/16 v8, 0x0

    move-object/from16 v7, v17

    const/4 v10, 0x0

    move-object/from16 v40, v18

    move-object/from16 v41, v19

    const/16 v17, 0x0

    move-object/from16 v43, v11

    move-object/from16 v42, v20

    move-object/from16 v11, v17

    move-object/from16 v44, v12

    move-object/from16 v12, v17

    const-wide/16 v17, 0x0

    move-wide/from16 v45, v13

    const/16 v25, 0x2

    move-wide/from16 v13, v17

    const/16 v17, 0x0

    move-object/from16 v47, v15

    const/16 v24, 0x3

    move-object/from16 v15, v17

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/high16 v27, 0x180000

    const v28, 0xfffa

    move-object/from16 v48, v4

    move-object v4, v2

    move-object/from16 v50, v6

    move-object v2, v7

    move-object/from16 v49, v35

    move/from16 v51, v36

    move-wide/from16 v6, v38

    move-object/from16 v24, v37

    move-object/from16 v25, p4

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v4, 0xb

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v8

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v4

    invoke-static {v0, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-wide v6, LO2/a;->g:J

    invoke-static {v4, v6, v7, v2}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/4 v15, 0x2

    int-to-float v4, v15

    move/from16 v5, v51

    invoke-static {v2, v5, v4}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v5

    const/16 v24, 0x0

    const/16 v26, 0xd86

    const-string v4, "beta"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v2, 0x0

    move/from16 v35, v15

    move-object v15, v2

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v27, 0x0

    const v28, 0x1fff0

    move-wide/from16 v36, v6

    move-wide/from16 v6, v45

    move-object/from16 v25, p4

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lv0/r;->p(Z)V

    sget-object v20, LO2/b;->g:Lr1/N;

    sget-wide v25, LO2/a;->i:J

    and-int/lit8 v4, v34, 0xe

    or-int/lit16 v4, v4, 0x180

    move/from16 v22, v4

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v4, 0x0

    move-object v15, v1

    move-object v1, v4

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x1

    const v23, 0x180c00

    const v24, 0xdffa

    move-object/from16 v52, v0

    move-object/from16 v0, p0

    move-object/from16 v54, v3

    move-object/from16 v53, v33

    move-wide/from16 v2, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {}, LY/v;->a()LH0/q;

    move-result-object v0

    move-object/from16 v1, v49

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    const/4 v4, 0x0

    invoke-static {v1, v4}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    move-object/from16 v5, p4

    iget-wide v2, v5, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v6, v5, Lv0/r;->S:Z

    if-eqz v6, :cond_30

    move-object/from16 v15, v47

    invoke-virtual {v5, v15}, Lv0/r;->k(LK4/a;)V

    :goto_16
    move-object/from16 v13, v50

    goto :goto_17

    :cond_30
    move-object/from16 v15, v47

    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    goto :goto_16

    :goto_17
    invoke-static {v13, v1, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v14, v43

    invoke-static {v14, v3, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v5, Lv0/r;->S:Z

    if-nez v1, :cond_31

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    :cond_31
    move-object/from16 v3, v48

    goto :goto_19

    :cond_32
    move-object/from16 v3, v48

    :goto_18
    move-object/from16 v2, v54

    goto :goto_1a

    :goto_19
    invoke-static {v2, v5, v2, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_18

    :goto_1a
    invoke-static {v2, v0, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v0, 0xc

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v1

    move-object/from16 v6, v41

    const/16 v7, 0x36

    invoke-static {v1, v6, v5, v7}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v1

    iget-wide v6, v5, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    move-object/from16 v12, v52

    invoke-static {v12, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v8

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v9, v5, Lv0/r;->S:Z

    if-eqz v9, :cond_33

    invoke-virtual {v5, v15}, Lv0/r;->k(LK4/a;)V

    goto :goto_1b

    :cond_33
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_1b
    invoke-static {v13, v1, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v5, Lv0/r;->S:Z

    if-nez v1, :cond_34

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v1, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_35

    :cond_34
    invoke-static {v6, v5, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_35
    invoke-static {v2, v8, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-eqz v1, :cond_3b

    const/4 v11, 0x1

    if-eq v1, v11, :cond_3a

    const v1, 0x44c9d1b6

    invoke-virtual {v5, v1}, Lv0/r;->Z(I)V

    invoke-interface/range {p3 .. p3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v21

    const/16 v1, 0x8c

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v25

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/4 v9, 0x3

    if-ne v1, v9, :cond_36

    move-wide/from16 v27, v36

    goto :goto_1c

    :cond_36
    sget-wide v6, LO0/u;->c:J

    move-wide/from16 v27, v6

    :goto_1c
    const/16 v20, 0x0

    const/16 v22, 0xc00

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v16, 0x0

    move/from16 v33, v9

    move-wide/from16 v9, v16

    const/16 v16, 0x0

    move-object/from16 v11, v16

    move-object/from16 v55, v12

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-object/from16 v56, v13

    move-object/from16 v57, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v58, v15

    move/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move/from16 v35, v0

    move-object/from16 v0, v21

    move-object/from16 v60, v2

    move-object/from16 v59, v3

    move-wide/from16 v2, v27

    move-wide/from16 v4, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_39

    const v0, 0x44cc4cba

    move-object/from16 v5, p4

    invoke-virtual {v5, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v32 .. v32}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_37

    const-string v0, "slowing down: 1\u20132 more"

    goto :goto_1d

    :cond_37
    const-string v0, "knock twice on the pocket to finish"

    :goto_1d
    const/16 v1, 0xf

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v25

    invoke-interface/range {v32 .. v32}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_38

    move-wide/from16 v2, v36

    goto :goto_1e

    :cond_38
    move-wide/from16 v2, v38

    :goto_1e
    const/16 v20, 0x0

    const/16 v22, 0xc00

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

    move-wide/from16 v4, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v4, p4

    const/4 v5, 0x0

    :goto_1f
    invoke-virtual {v4, v5}, Lv0/r;->p(Z)V

    goto :goto_20

    :cond_39
    move-object/from16 v4, p4

    const/4 v5, 0x0

    const v0, 0x437c7bcb

    invoke-virtual {v4, v0}, Lv0/r;->Z(I)V

    goto :goto_1f

    :goto_20
    invoke-virtual {v4, v5}, Lv0/r;->p(Z)V

    move-object v6, v4

    move v7, v5

    :goto_21
    move-object/from16 v61, v53

    :goto_22
    const/4 v8, 0x1

    goto/16 :goto_24

    :cond_3a
    move/from16 v35, v0

    move-object/from16 v60, v2

    move-object/from16 v59, v3

    move-object/from16 v55, v12

    move-object/from16 v56, v13

    move-object/from16 v57, v14

    move-object/from16 v58, v15

    const/16 v33, 0x3

    move-object/from16 v62, v5

    move v5, v4

    move-object/from16 v4, v62

    const v0, 0x44c82149

    invoke-virtual {v4, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v31 .. v31}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v25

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

    move-wide/from16 v2, v36

    move-wide/from16 v4, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v13, p4

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Lv0/r;->p(Z)V

    move-object v6, v13

    move v7, v14

    goto :goto_21

    :cond_3b
    move/from16 v35, v0

    move-object/from16 v60, v2

    move-object/from16 v59, v3

    move-object/from16 v55, v12

    move-object/from16 v56, v13

    move-object/from16 v57, v14

    move-object/from16 v58, v15

    const/16 v33, 0x3

    move v14, v4

    move-object v13, v5

    const v0, 0x44c2e106

    invoke-virtual {v13, v0}, Lv0/r;->Z(I)V

    move-object/from16 v4, v53

    iget-object v0, v4, LX2/c;->f:Landroid/hardware/Sensor;

    if-eqz v0, :cond_3c

    const-string v0, "press start, put the phone in your pocket or hold it, and do your set"

    goto :goto_23

    :cond_3c
    const-string v0, "no motion sensor on this phone"

    :goto_23
    invoke-static/range {v29 .. v29}, LO3/D;->b(I)J

    move-result-wide v25

    const/16 v1, 0x17

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v27

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v12

    const/16 v20, 0x0

    const/16 v22, 0xd80

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v23, 0x6

    const v24, 0x1f9f2

    move-wide/from16 v2, v38

    move-object/from16 v61, v4

    move-wide/from16 v4, v25

    move-wide/from16 v13, v27

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v6, p4

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    goto/16 :goto_22

    :goto_24
    invoke-virtual {v6, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v8}, Lv0/r;->p(Z)V

    invoke-static/range {v35 .. v35}, LY/i;->g(F)LY/g;

    move-result-object v0

    sget-object v1, LH0/c;->R:LH0/g;

    const/4 v2, 0x6

    invoke-static {v0, v1, v6, v2}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v0

    iget-wide v3, v6, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    move-object/from16 v4, v55

    invoke-static {v4, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v5, v6, Lv0/r;->S:Z

    if-eqz v5, :cond_3d

    move-object/from16 v5, v58

    invoke-virtual {v6, v5}, Lv0/r;->k(LK4/a;)V

    :goto_25
    move-object/from16 v5, v56

    goto :goto_26

    :cond_3d
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    goto :goto_25

    :goto_26
    invoke-static {v5, v0, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v0, v57

    invoke-static {v0, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v6, Lv0/r;->S:Z

    if-nez v0, :cond_3e

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    :cond_3e
    move-object/from16 v0, v59

    goto :goto_28

    :cond_3f
    :goto_27
    move-object/from16 v0, v60

    goto :goto_29

    :goto_28
    invoke-static {v1, v6, v1, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_27

    :goto_29
    invoke-static {v0, v4, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-eqz v0, :cond_49

    if-eq v0, v8, :cond_47

    const/4 v1, 0x2

    if-eq v0, v1, :cond_44

    const v0, -0x17944c56

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {p3 .. p3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const-string v1, "use "

    invoke-static {v0, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface/range {p3 .. p3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-lez v1, :cond_40

    move v2, v8

    goto :goto_2a

    :cond_40
    move v2, v7

    :goto_2a
    and-int/lit8 v1, v34, 0x70

    const/16 v3, 0x20

    if-ne v1, v3, :cond_41

    move v13, v8

    goto :goto_2b

    :cond_41
    move v13, v7

    :goto_2b
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v13, :cond_43

    move-object/from16 v3, v42

    if-ne v1, v3, :cond_42

    goto :goto_2c

    :cond_42
    move-object/from16 v9, p1

    goto :goto_2d

    :cond_43
    :goto_2c
    new-instance v1, LG0/c;

    const/16 v3, 0xd

    move-object/from16 v9, p1

    move-object/from16 v15, p3

    invoke-direct {v1, v9, v3, v15}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v6, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_2d
    move-object v3, v1

    check-cast v3, LK4/a;

    const/16 v5, 0x30

    const/4 v1, 0x1

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    shl-int/lit8 v0, v34, 0x3

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v5, v0, 0x1b6

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "close"

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    goto/16 :goto_2f

    :cond_44
    move-object/from16 v9, p1

    move-object/from16 v3, v42

    const v0, -0x904d5bf

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    move-object/from16 v0, v61

    invoke-virtual {v6, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    move-object/from16 v4, v44

    invoke-virtual {v6, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v1, v5

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v1, :cond_45

    if-ne v5, v3, :cond_46

    :cond_45
    new-instance v5, LL2/o;

    move-object/from16 v10, v40

    invoke-direct {v5, v0, v4, v10}, LL2/o;-><init>(LX2/c;LL2/j;Lv0/Y;)V

    invoke-virtual {v6, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_46
    check-cast v5, LK4/a;

    const-string v0, "hold to stop"

    invoke-static {v0, v5, v6, v2}, LX2/q;->j(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    goto/16 :goto_2f

    :cond_47
    move-object/from16 v9, p1

    move-object/from16 v10, v40

    move-object/from16 v3, v42

    const v0, -0x904de3f

    invoke-virtual {v6, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_48

    new-instance v0, LU2/c;

    const/16 v1, 0x11

    invoke-direct {v0, v10, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v6, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_48
    move-object v3, v0

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "cancel"

    const/16 v5, 0xdb6

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    goto :goto_2f

    :cond_49
    move-object/from16 v9, p1

    move-object/from16 v15, p3

    move-object/from16 v10, v40

    move-object/from16 v3, v42

    move-object/from16 v0, v61

    const v1, -0x1799d541

    invoke-virtual {v6, v1}, Lv0/r;->Z(I)V

    iget-object v0, v0, LX2/c;->f:Landroid/hardware/Sensor;

    if-eqz v0, :cond_4a

    move v2, v8

    goto :goto_2e

    :cond_4a
    move v2, v7

    :goto_2e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_4b

    new-instance v0, LI2/e;

    const/16 v1, 0x8

    invoke-direct {v0, v15, v10, v1}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v6, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4b
    move-object v3, v0

    check-cast v3, LK4/a;

    const-string v0, "start"

    const/4 v1, 0x1

    const/16 v5, 0xc36

    move-object/from16 v4, p4

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    shl-int/lit8 v0, v34, 0x3

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v5, v0, 0x1b6

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "close"

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v6, v7}, Lv0/r;->p(Z)V

    :goto_2f
    invoke-virtual {v6, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v8}, Lv0/r;->p(Z)V

    move-object/from16 v4, v30

    goto :goto_30

    :cond_4c
    move-object v6, v1

    move-object v9, v3

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    move-object v4, v8

    :goto_30
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v7

    if-eqz v7, :cond_4d

    new-instance v8, LP2/L;

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, LP2/L;-><init>(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;II)V

    iput-object v8, v7, Lv0/p0;->d:LK4/e;

    :cond_4d
    return-void
.end method

.method public static final b(Lv0/Y;)I
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final c(Lv0/Y;I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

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

.method public static final e(ZLv0/r;I)V
    .locals 7

    const v0, 0x6236d19d

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p2, 0x6

    const/4 v1, 0x2

    const/4 v2, 0x4

    if-nez v0, :cond_1

    invoke-virtual {p1, p0}, Lv0/r;->g(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, p2

    goto :goto_1

    :cond_1
    move v0, p2

    :goto_1
    and-int/lit8 v3, v0, 0x3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v3, v1, :cond_2

    move v1, v4

    goto :goto_2

    :cond_2
    move v1, v5

    :goto_2
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {p1, v3, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p1, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Landroid/app/Activity;

    if-eqz v3, :cond_3

    check-cast v1, Landroid/app/Activity;

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {p1, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    and-int/lit8 v0, v0, 0xe

    if-ne v0, v2, :cond_4

    goto :goto_4

    :cond_4
    move v4, v5

    :goto_4
    or-int v0, v6, v4

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_5

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v2, v0, :cond_6

    :cond_5
    new-instance v2, LX2/g;

    invoke-direct {v2, v1, p0}, LX2/g;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {p1, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v2, LK4/c;

    invoke-static {v1, v3, v2, p1}, Lv0/b;->d(Ljava/lang/Object;Ljava/lang/Object;LK4/c;Lv0/r;)V

    goto :goto_5

    :cond_7
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_8

    new-instance v0, LV2/a1;

    const/4 v1, 0x1

    invoke-direct {v0, p2, v1, p0}, LV2/a1;-><init>(IIZ)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final f(LX2/G;LK4/a;Lv0/r;I)V
    .locals 72

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v7, p2

    move/from16 v6, p3

    const v0, 0x20b686d3

    invoke-virtual {v7, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v6, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v6

    goto :goto_1

    :cond_1
    move v0, v6

    :goto_1
    and-int/lit8 v2, v6, 0x30

    if-nez v2, :cond_3

    invoke-virtual {v7, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    move/from16 v35, v0

    and-int/lit8 v0, v35, 0x13

    const/4 v4, 0x0

    const/16 v2, 0x12

    if-eq v0, v2, :cond_4

    const/4 v0, 0x1

    goto :goto_3

    :cond_4
    move v0, v4

    :goto_3
    and-int/lit8 v10, v35, 0x1

    invoke-virtual {v7, v10, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_58

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v7, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    sget-object v10, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->f:Lv0/U0;

    invoke-virtual {v7, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    move-object v15, v10

    check-cast v15, Landroid/view/View;

    invoke-static/range {p2 .. p2}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v14

    invoke-static {v4, v7}, LX2/q;->k(ILv0/r;)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-ne v10, v13, :cond_5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v12, v10

    check-cast v12, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    const/4 v11, 0x3

    if-ne v10, v13, :cond_6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object/from16 v36, v10

    check-cast v36, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    const/16 v2, 0x8

    if-ne v10, v13, :cond_7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    move-object/from16 v37, v10

    check-cast v37, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v13, :cond_8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v10

    invoke-virtual {v7, v10}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_8
    check-cast v10, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    const/4 v1, 0x0

    if-ne v11, v13, :cond_9

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_9
    move-object/from16 v38, v11

    check-cast v38, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v13, :cond_a

    sget-object v11, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v11}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v11

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v11, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_b

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v2, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v13, :cond_c

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v5}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v5

    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v5, Lv0/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v13, :cond_d

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v3, Ljava/util/ArrayList;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v13, :cond_e

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v7, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_e
    check-cast v4, Ljava/util/ArrayList;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v13, :cond_f

    new-instance v1, LX2/Y;

    move-object/from16 v40, v2

    new-instance v2, LV2/n;

    move-object/from16 v41, v5

    const/16 v5, 0xe

    invoke-direct {v2, v5}, LV2/n;-><init>(I)V

    const v5, 0x3fcccccd    # 1.6f

    const/4 v6, 0x0

    invoke-direct {v1, v6, v5, v2}, LX2/Y;-><init>(Ljava/lang/Float;FLK4/c;)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_4

    :cond_f
    move-object/from16 v40, v2

    move-object/from16 v41, v5

    :goto_4
    check-cast v1, LX2/Y;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v13, :cond_10

    new-instance v2, LX2/c;

    new-instance v5, LX2/f;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v6, v4}, LX2/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const/4 v6, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x18

    move-object/from16 v42, v10

    move-object v10, v2

    move-object/from16 v43, v11

    move-object v11, v0

    move-object/from16 v44, v12

    move-object v12, v1

    move-object v1, v13

    move-object v13, v5

    move-object v5, v14

    move-object v14, v6

    move-object v6, v15

    move-object/from16 v15, v17

    move/from16 v16, v18

    invoke-direct/range {v10 .. v16}, LX2/c;-><init>(Landroid/content/Context;LX2/Y;LX2/f;LK4/c;LK4/c;I)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_5

    :cond_10
    move-object/from16 v42, v10

    move-object/from16 v43, v11

    move-object/from16 v44, v12

    move-object v1, v13

    move-object v5, v14

    move-object v6, v15

    :goto_5
    check-cast v2, LX2/c;

    invoke-static/range {v42 .. v42}, LX2/q;->g(Lv0/Y;)I

    move-result v10

    invoke-virtual {v7, v10}, Lv0/r;->d(I)Z

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    iget-object v12, v8, LX2/G;->a:Ljava/lang/String;

    if-nez v10, :cond_11

    if-ne v11, v1, :cond_12

    :cond_11
    invoke-static {v0, v12}, LX2/r;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object/from16 v45, v11

    check-cast v45, Ljava/util/List;

    invoke-interface/range {v42 .. v42}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v7, v10}, Lv0/r;->d(I)Z

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_13

    if-ne v11, v1, :cond_14

    :cond_13
    invoke-static {v0, v12}, LX2/r;->o(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    move-object/from16 v46, v11

    check-cast v46, Ljava/util/List;

    invoke-interface/range {v42 .. v42}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v7, v10}, Lv0/r;->d(I)Z

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_15

    if-ne v11, v1, :cond_16

    :cond_15
    invoke-static {v0, v12}, LX2/r;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object v13, v11

    check-cast v13, Ljava/lang/Integer;

    sget-object v10, Lx4/n;->a:Lx4/n;

    invoke-virtual {v7, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v7, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v14

    or-int/2addr v11, v14

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v11, :cond_17

    if-ne v14, v1, :cond_18

    :cond_17
    new-instance v14, LX2/d;

    const/4 v11, 0x1

    invoke-direct {v14, v6, v2, v11}, LX2/d;-><init>(Landroid/view/View;LX2/c;I)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_18
    check-cast v14, LK4/c;

    invoke-static {v10, v14, v7}, Lv0/b;->c(Ljava/lang/Object;LK4/c;Lv0/r;)V

    invoke-interface/range {v44 .. v44}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v7, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    invoke-virtual {v7, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v7, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual {v7, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v10, :cond_19

    if-ne v11, v1, :cond_1a

    :cond_19
    new-instance v11, LX2/n;

    const/16 v25, 0x0

    move-object/from16 v16, v11

    move-object/from16 v17, v5

    move-object/from16 v18, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v2

    move-object/from16 v21, v44

    move-object/from16 v22, v36

    move-object/from16 v23, v37

    move-object/from16 v24, v38

    invoke-direct/range {v16 .. v25}, LX2/n;-><init>(LL2/j;Ljava/util/ArrayList;Ljava/util/ArrayList;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    invoke-virtual {v7, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v11, LK4/e;

    invoke-static {v11, v6, v7}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, LH0/n;->a:LH0/n;

    sget-object v5, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v3, LO0/u;->b:J

    sget-object v10, LO0/q;->a:LO0/L;

    invoke-static {v5, v3, v4, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-ne v14, v1, :cond_1b

    new-instance v14, LU2/b;

    const/16 v15, 0x11

    invoke-direct {v14, v15}, LU2/b;-><init>(I)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v14, LK4/a;

    move-wide/from16 v47, v3

    const/4 v3, 0x0

    const/4 v9, 0x3

    const/4 v15, 0x0

    invoke-static {v11, v15, v3, v14, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v4

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v11

    iget-wide v14, v7, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v14

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v15

    invoke-static {v4, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v3, v7, Lv0/r;->S:Z

    if-eqz v3, :cond_1c

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_1c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_6
    sget-object v3, Lg1/j;->f:Lg1/h;

    invoke-static {v3, v11, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->e:Lg1/h;

    invoke-static {v11, v15, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v15, Lg1/j;->g:Lg1/h;

    move-object/from16 v30, v10

    iget-boolean v10, v7, Lv0/r;->S:Z

    if-nez v10, :cond_1d

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    move-object/from16 v31, v12

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v10, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1e

    goto :goto_7

    :cond_1d
    move-object/from16 v31, v12

    :goto_7
    invoke-static {v14, v7, v14, v15}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1e
    sget-object v12, Lg1/j;->d:Lg1/h;

    invoke-static {v12, v4, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v4

    invoke-static {v4}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v4

    const/16 v10, 0x18

    int-to-float v10, v10

    invoke-static {v4, v10}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v4

    sget-object v14, LH0/c;->V:LH0/f;

    move/from16 v49, v10

    move-object/from16 v50, v13

    const/16 v10, 0x10

    int-to-float v13, v10

    invoke-static {v13}, LY/i;->g(F)LY/g;

    move-result-object v10

    const/16 v13, 0x36

    invoke-static {v10, v14, v7, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v10

    move-object/from16 v16, v14

    iget-wide v13, v7, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v4, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    move-object/from16 v52, v2

    iget-boolean v2, v7, Lv0/r;->S:Z

    if-eqz v2, :cond_1f

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_1f
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_8
    invoke-static {v3, v10, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v14, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v7, Lv0/r;->S:Z

    if-nez v2, :cond_20

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v2, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_21

    :cond_20
    invoke-static {v13, v7, v13, v15}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_21
    invoke-static {v12, v4, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v4, v8, LX2/G;->b:Ljava/lang/String;

    sget-object v2, LO2/b;->g:Lr1/N;

    sget-wide v53, LO2/a;->i:J

    const/16 v29, 0x0

    const/16 v32, 0x180

    const/4 v10, 0x0

    move-object v13, v11

    move-object v11, v10

    const-wide/16 v17, 0x0

    move-object v10, v15

    move-object/from16 v55, v16

    move-wide/from16 v14, v17

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/high16 v33, 0x180000

    const v34, 0xfffa

    move-object/from16 v57, v10

    move-object/from16 v56, v30

    move/from16 v58, v49

    move-object v10, v4

    move-object/from16 v61, v12

    move-object/from16 v60, v13

    move-object/from16 v49, v31

    move-object/from16 v59, v50

    move-wide/from16 v12, v53

    move-object/from16 v30, v2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {}, LY/v;->a()LH0/q;

    move-result-object v2

    invoke-interface {v2, v5}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    sget-object v14, LH0/c;->M:LH0/h;

    const/4 v10, 0x0

    invoke-static {v14, v10}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v11

    iget-wide v12, v7, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v10

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v2, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v13, v7, Lv0/r;->S:Z

    if-eqz v13, :cond_22

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_22
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_9
    invoke-static {v3, v11, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v15, v60

    invoke-static {v15, v12, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v11, v7, Lv0/r;->S:Z

    if-nez v11, :cond_23

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_24

    :cond_23
    move-object/from16 v12, v57

    goto :goto_b

    :cond_24
    move-object/from16 v12, v57

    :goto_a
    move-object/from16 v13, v61

    goto :goto_c

    :goto_b
    invoke-static {v10, v7, v10, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_a

    :goto_c
    invoke-static {v13, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v2, 0xe

    int-to-float v10, v2

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v10

    move-object/from16 v11, v55

    const/16 v2, 0x36

    invoke-static {v10, v11, v7, v2}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v10

    move-object/from16 v51, v3

    iget-wide v2, v7, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    move-object/from16 v55, v4

    invoke-static {v6, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    move-object/from16 v57, v5

    iget-boolean v5, v7, Lv0/r;->S:Z

    if-eqz v5, :cond_25

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    :goto_d
    move-object/from16 v5, v51

    goto :goto_e

    :cond_25
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_d

    :goto_e
    invoke-static {v5, v10, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15, v3, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v7, Lv0/r;->S:Z

    if-nez v3, :cond_26

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v3, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    :cond_26
    invoke-static {v2, v7, v2, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_27
    invoke-static {v13, v4, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v44 .. v44}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v4, 0x30

    const/16 v51, 0xf

    if-eqz v2, :cond_2b

    const/4 v10, 0x1

    if-eq v2, v10, :cond_2a

    const/4 v10, 0x2

    if-eq v2, v10, :cond_29

    const v2, -0x5bc91c1d

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-interface/range {v38 .. v38}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/H;

    if-nez v2, :cond_28

    const v2, -0x5bc77f6d    # -4.0007547E-17f

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    const/16 v2, 0x10

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v2

    const/16 v4, 0x17

    invoke-static {v4}, LO3/D;->b(I)J

    move-result-wide v23

    sget-wide v53, LO2/a;->j:J

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v22

    const/16 v30, 0x0

    const/16 v32, 0xd86

    const-string v10, "no clear movement found. try again with a bigger rep"

    const/16 v4, 0x64

    const/16 v16, 0x0

    move-object/from16 v62, v11

    move-object/from16 v11, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x6

    const v34, 0x1f9f2

    move-object/from16 v63, v12

    move-object/from16 v64, v13

    move-wide/from16 v12, v53

    move-object/from16 v66, v14

    move-object/from16 v65, v15

    move-wide v14, v2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    move/from16 v61, v4

    const/4 v2, 0x0

    goto/16 :goto_f

    :cond_28
    move-object/from16 v62, v11

    move-object/from16 v63, v12

    move-object/from16 v64, v13

    move-object/from16 v66, v14

    move-object/from16 v65, v15

    const/16 v14, 0x64

    const v10, -0x5bc46a42

    invoke-virtual {v7, v10}, Lv0/r;->Z(I)V

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v11, v2, LX2/H;->a:F

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    const/4 v12, 0x1

    invoke-static {v11, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    const-string v12, "%.1f"

    invoke-static {v10, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "this is how your rep looks \u00b7 power "

    invoke-virtual {v11, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0xe

    invoke-static {v11}, LO3/D;->b(I)J

    move-result-wide v59

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-wide/from16 v12, v53

    move/from16 v61, v14

    move-wide/from16 v14, v59

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v6, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v10, 0xb4

    int-to-float v10, v10

    invoke-static {v3, v10}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v2, v3, v7, v4}, LX2/q;->l(LX2/H;LH0/q;Lv0/r;I)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    :goto_f
    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    :goto_10
    const/4 v2, 0x1

    const/4 v4, 0x0

    goto/16 :goto_13

    :cond_29
    move-object/from16 v62, v11

    move-object/from16 v63, v12

    move-object/from16 v64, v13

    move-object/from16 v66, v14

    move-object/from16 v65, v15

    const/16 v61, 0x64

    const v2, -0x5bcd4b30

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-interface/range {v37 .. v37}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-static/range {v61 .. v61}, LO3/D;->b(I)J

    move-result-wide v14

    sget-wide v12, LO0/u;->c:J

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x10

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v14

    sget-wide v12, LO2/a;->j:J

    const/16 v30, 0x0

    const/16 v32, 0xd86

    const-string v10, "do one rep now, then stay still"

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    goto/16 :goto_10

    :cond_2a
    move-object/from16 v62, v11

    move-object/from16 v63, v12

    move-object/from16 v64, v13

    move-object/from16 v66, v14

    move-object/from16 v65, v15

    const/16 v61, 0x64

    const v2, -0x5bced32b

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-interface/range {v36 .. v36}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const/16 v2, 0x78

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v14

    sget-wide v12, LO2/a;->g:J

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    goto/16 :goto_10

    :cond_2b
    move-object/from16 v62, v11

    move-object/from16 v63, v12

    move-object/from16 v64, v13

    move-object/from16 v66, v14

    move-object/from16 v65, v15

    const/16 v61, 0x64

    const v2, -0x5bdafb85

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-interface/range {v45 .. v45}, Ljava/util/List;->size()I

    move-result v2

    move-object/from16 v11, v59

    if-eqz v11, :cond_2c

    invoke-interface/range {v46 .. v46}, Ljava/util/List;->size()I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, " \u00b7 accuracy "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, "% over "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " sets"

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_11

    :cond_2c
    const-string v10, ""

    :goto_11
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "samples: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " of 8"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static/range {v51 .. v51}, LO3/D;->b(I)J

    move-result-wide v14

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v22

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fdf2

    move-wide/from16 v12, v53

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0xe

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v14

    const/16 v2, 0x15

    invoke-static {v2}, LO3/D;->b(I)J

    move-result-wide v23

    sget-wide v12, LO2/a;->j:J

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v22

    const/16 v30, 0x0

    const/16 v32, 0xd86

    const-string v10, "to add a sample: phone in your pocket, press record, stand still, do ONE rep, stay still until the buzz"

    const/4 v11, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x6

    const v34, 0x1f9f2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v45 .. v45}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/H;

    if-nez v2, :cond_2d

    const v2, -0x5bd0a0a9

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    const/4 v4, 0x0

    goto :goto_12

    :cond_2d
    const v10, -0x5bd0a0a8

    invoke-virtual {v7, v10}, Lv0/r;->Z(I)V

    invoke-static {v6, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v3

    const/16 v10, 0x8c

    int-to-float v10, v10

    invoke-static {v3, v10}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v2, v3, v7, v4}, LX2/q;->l(LX2/H;LH0/q;Lv0/r;I)V

    const/4 v4, 0x0

    invoke-virtual {v7, v4}, Lv0/r;->p(Z)V

    :goto_12
    invoke-virtual {v7, v4}, Lv0/r;->p(Z)V

    const/4 v2, 0x1

    :goto_13
    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    invoke-virtual {v7, v2}, Lv0/r;->p(Z)V

    const/16 v2, 0xa

    int-to-float v10, v2

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v11, LH0/c;->R:LH0/g;

    const/4 v12, 0x6

    invoke-static {v2, v11, v7, v12}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v13, v7, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v6, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v14

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v15, v7, Lv0/r;->S:Z

    if-eqz v15, :cond_2e

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_14

    :cond_2e
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_14
    invoke-static {v5, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v15, v65

    invoke-static {v15, v13, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v7, Lv0/r;->S:Z

    if-nez v2, :cond_2f

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v2, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_30

    :cond_2f
    move-object/from16 v13, v63

    goto :goto_16

    :cond_30
    move-object/from16 v13, v63

    :goto_15
    move-object/from16 v3, v64

    goto :goto_17

    :goto_16
    invoke-static {v3, v7, v3, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_15

    :goto_17
    invoke-static {v3, v14, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v44 .. v44}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eqz v2, :cond_38

    const/4 v14, 0x1

    if-eq v2, v14, :cond_35

    const/4 v4, 0x2

    if-eq v2, v4, :cond_35

    const v2, 0x7f9fc7ea

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-interface/range {v38 .. v38}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX2/H;

    if-eqz v2, :cond_33

    const v2, -0x252c5fcc

    invoke-virtual {v7, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v7, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v2, :cond_32

    if-ne v4, v1, :cond_31

    goto :goto_18

    :cond_31
    move-object/from16 v17, v0

    move-object v12, v1

    move-object/from16 v64, v3

    move-object/from16 v71, v5

    move v8, v14

    move-object/from16 v69, v41

    move-wide/from16 v67, v47

    move-object/from16 v18, v55

    move-object/from16 v70, v57

    goto :goto_19

    :cond_32
    :goto_18
    new-instance v4, LP2/T;

    move-object v2, v0

    move-object v0, v4

    move-object v12, v1

    const/4 v14, 0x0

    move-object v1, v2

    move-object v14, v2

    move-object/from16 v2, p0

    move-object v8, v3

    move-wide/from16 v67, v47

    move-object/from16 v3, v38

    move-object/from16 v17, v14

    move-object/from16 v18, v55

    move-object v14, v4

    move-object/from16 v4, v42

    move-object/from16 v71, v5

    move-object/from16 v64, v8

    move-object/from16 v69, v41

    move-object/from16 v70, v57

    const/4 v8, 0x1

    move-object/from16 v5, v44

    invoke-direct/range {v0 .. v5}, LP2/T;-><init>(Landroid/content/Context;LX2/G;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v7, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v4, v14

    :goto_19
    move-object v3, v4

    check-cast v3, LK4/a;

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-string v0, "save"

    const/16 v5, 0x1b6

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    const/4 v0, 0x0

    :goto_1a
    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    goto :goto_1b

    :cond_33
    move-object/from16 v17, v0

    move-object v12, v1

    move-object/from16 v64, v3

    move-object/from16 v71, v5

    move v8, v14

    move-object/from16 v69, v41

    move-wide/from16 v67, v47

    move-object/from16 v18, v55

    move-object/from16 v70, v57

    const/4 v0, 0x0

    const v1, 0x7da7bdaf

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    goto :goto_1a

    :goto_1b
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_34

    new-instance v0, LU2/c;

    const/16 v1, 0x17

    move-object/from16 v14, v44

    invoke-direct {v0, v14, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1c

    :cond_34
    move-object/from16 v14, v44

    :goto_1c
    move-object v3, v0

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "retry"

    const/16 v5, 0xdb6

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    goto/16 :goto_1f

    :cond_35
    move-object/from16 v17, v0

    move-object v12, v1

    move-object/from16 v64, v3

    move-object/from16 v71, v5

    move v8, v14

    move-object/from16 v69, v41

    move-object/from16 v14, v44

    move-wide/from16 v67, v47

    move-object/from16 v18, v55

    move-object/from16 v70, v57

    const v0, -0x252c7054

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    move-object/from16 v2, v52

    invoke-virtual {v7, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_36

    if-ne v1, v12, :cond_37

    :cond_36
    new-instance v1, LG0/c;

    const/16 v0, 0xf

    invoke-direct {v1, v2, v0, v14}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_37
    move-object v3, v1

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "cancel"

    const/16 v5, 0x1b6

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    goto/16 :goto_1f

    :cond_38
    move-object/from16 v17, v0

    move-object v12, v1

    move-object/from16 v64, v3

    move-object/from16 v71, v5

    move-object/from16 v69, v41

    move-object/from16 v14, v44

    move-wide/from16 v67, v47

    move-object/from16 v18, v55

    move-object/from16 v70, v57

    const/4 v8, 0x1

    const v0, 0x7f9b3816

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v45 .. v45}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x8

    if-ge v0, v1, :cond_39

    move v2, v8

    goto :goto_1d

    :cond_39
    const/4 v2, 0x0

    :goto_1d
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_3a

    new-instance v0, LU2/c;

    const/16 v1, 0x15

    invoke-direct {v0, v14, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3a
    move-object v3, v0

    check-cast v3, LK4/a;

    const-string v0, "record"

    const/4 v1, 0x1

    const/16 v5, 0xc36

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-interface/range {v45 .. v45}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v2, v0, 0x1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_3b

    new-instance v0, LU2/c;

    const/16 v1, 0x16

    move-object/from16 v5, v43

    invoke-direct {v0, v5, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_1e

    :cond_3b
    move-object/from16 v5, v43

    :goto_1e
    move-object v3, v0

    check-cast v3, LK4/a;

    const-string v0, "test"

    const/4 v1, 0x0

    const/16 v19, 0xc36

    move-object/from16 v4, p2

    move-object/from16 v43, v5

    move/from16 v5, v19

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    :goto_1f
    invoke-virtual {v7, v8}, Lv0/r;->p(Z)V

    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_42

    const v0, 0x505a31f2

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-static {v10}, LY/i;->g(F)LY/g;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {v0, v11, v7, v1}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v0

    iget-wide v1, v7, Lv0/r;->T:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    invoke-static {v6, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v4, v7, Lv0/r;->S:Z

    if-eqz v4, :cond_3c

    invoke-virtual {v7, v9}, Lv0/r;->k(LK4/a;)V

    :goto_20
    move-object/from16 v4, v71

    goto :goto_21

    :cond_3c
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    goto :goto_20

    :goto_21
    invoke-static {v4, v0, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v15, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v7, Lv0/r;->S:Z

    if-nez v0, :cond_3e

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_23

    :cond_3d
    :goto_22
    move-object/from16 v0, v64

    goto :goto_24

    :cond_3e
    :goto_23
    invoke-static {v1, v7, v1, v13}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_22

    :goto_24
    invoke-static {v0, v3, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface/range {v45 .. v45}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    const v0, 0x1b8cd39e

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    move-object/from16 v9, v17

    invoke-virtual {v7, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v11, p0

    invoke-virtual {v7, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_40

    if-ne v1, v12, :cond_3f

    goto :goto_25

    :cond_3f
    move-object/from16 v13, v42

    goto :goto_26

    :cond_40
    :goto_25
    new-instance v1, LL2/o;

    const/4 v0, 0x5

    move-object/from16 v13, v42

    invoke-direct {v1, v9, v11, v13, v0}, LL2/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_26
    move-object v3, v1

    check-cast v3, LK4/a;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "delete all"

    const/16 v5, 0x1b6

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    const/4 v0, 0x0

    :goto_27
    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    goto :goto_28

    :cond_41
    move-object/from16 v11, p0

    move-object/from16 v9, v17

    move-object/from16 v13, v42

    const/4 v0, 0x0

    const v1, 0x540f6794

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    goto :goto_27

    :goto_28
    const/4 v0, 0x6

    shl-int/lit8 v0, v35, 0x6

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v5, v0, 0x1b6

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "back"

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v7, v8}, Lv0/r;->p(Z)V

    const/4 v0, 0x0

    :goto_29
    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    goto :goto_2a

    :cond_42
    move-object/from16 v11, p0

    move-object/from16 v9, v17

    move-object/from16 v13, v42

    const/4 v0, 0x0

    const v1, 0x4e5dbcb3    # 9.3003283E8f

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    goto :goto_29

    :goto_2a
    invoke-virtual {v7, v8}, Lv0/r;->p(Z)V

    invoke-interface/range {v43 .. v43}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_57

    const v0, -0x3e5319b0

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-interface/range {v40 .. v40}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_45

    const v0, -0x3e5294d9

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_43

    new-instance v0, LV2/B0;

    const/4 v1, 0x2

    move-object/from16 v4, v40

    move-object/from16 v3, v69

    invoke-direct {v0, v4, v3, v1}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_43
    move-object v1, v0

    check-cast v1, LK4/c;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v12, :cond_44

    new-instance v0, LU2/c;

    const/16 v2, 0x12

    move-object/from16 v14, v43

    invoke-direct {v0, v14, v2}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_44
    move-object v2, v0

    check-cast v2, LK4/a;

    const/16 v5, 0x1b0

    const/4 v6, 0x0

    move-object/from16 v0, v18

    move-object/from16 v3, v49

    move-object/from16 v4, p2

    move/from16 v15, p3

    invoke-static/range {v0 .. v6}, LX2/q;->a(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;Lv0/r;II)V

    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    move-object v10, v7

    move-object v13, v11

    move v8, v15

    goto/16 :goto_34

    :cond_45
    move/from16 v15, p3

    move-object/from16 v4, v40

    move-object/from16 v14, v43

    move-object/from16 v3, v69

    const v0, -0x3e4e65e5

    invoke-virtual {v7, v0}, Lv0/r;->Z(I)V

    move-object/from16 v10, v56

    move-wide/from16 v1, v67

    move-object/from16 v0, v70

    invoke-static {v0, v1, v2, v10}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v12, :cond_46

    new-instance v1, LU2/b;

    const/16 v2, 0x11

    invoke-direct {v1, v2}, LU2/b;-><init>(I)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_46
    check-cast v1, LK4/a;

    const/4 v2, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x3

    invoke-static {v0, v2, v8, v1, v10}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v0

    move-object/from16 v1, v66

    invoke-static {v1, v2}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    move-object/from16 v69, v3

    iget-wide v2, v7, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v10

    if-eqz v10, :cond_47

    invoke-virtual {v7, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_2b

    :cond_47
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_2b
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v8

    invoke-static {v8, v1, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v3, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v3

    if-nez v3, :cond_48

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_49

    :cond_48
    invoke-static {v2, v7, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_49
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v0, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v0, 0x12

    int-to-float v0, v0

    invoke-static {v0}, LY/i;->g(F)LY/g;

    move-result-object v0

    move/from16 v1, v58

    invoke-static {v6, v1}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v2

    move-object/from16 v3, v62

    const/16 v8, 0x36

    invoke-static {v0, v3, v7, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    invoke-static/range {p2 .. p2}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v16

    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Lv0/r;->y()Lv0/l0;

    move-result-object v10

    invoke-static {v2, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v16

    if-eqz v16, :cond_4a

    invoke-virtual {v7, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_2c

    :cond_4a
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_2c
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v8

    invoke-static {v8, v0, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v0

    invoke-static {v0, v10, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v0

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v8

    if-nez v8, :cond_4b

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4c

    :cond_4b
    invoke-static {v3, v7, v3, v0}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_4c
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v0

    invoke-static {v0, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "counted "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/16 v0, 0x16

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v2

    move-object v0, v9

    move-object/from16 v35, v14

    move v8, v15

    const/4 v9, 0x0

    move-wide v14, v2

    invoke-static {}, LO2/a;->b()J

    move-result-wide v2

    move-object v9, v12

    move-object/from16 v36, v13

    move-wide v12, v2

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v2, 0x0

    move-object v3, v11

    move-object v11, v2

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static/range {v51 .. v51}, LO3/D;->b(I)J

    move-result-wide v14

    invoke-static {}, LO2/a;->c()J

    move-result-wide v12

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v22

    const/16 v32, 0xd86

    const-string v10, "how many reps did you really do?"

    const/4 v11, 0x0

    const v34, 0x1fdf2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v1}, LY/i;->g(F)LY/g;

    move-result-object v1

    sget-object v2, LH0/c;->S:LH0/g;

    const/16 v10, 0x36

    invoke-static {v1, v2, v7, v10}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    invoke-static/range {p2 .. p2}, Lv0/b;->o(Lv0/r;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->y()Lv0/l0;

    move-result-object v10

    invoke-static {v6, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-static {}, Lg1/j;->a()Lg1/i;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v12

    if-eqz v12, :cond_4d

    invoke-virtual {v7, v11}, Lv0/r;->k(LK4/a;)V

    goto :goto_2d

    :cond_4d
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_2d
    invoke-static {}, Lg1/j;->c()Lg1/h;

    move-result-object v11

    invoke-static {v11, v1, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->e()Lg1/h;

    move-result-object v1

    invoke-static {v1, v10, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {}, Lg1/j;->b()Lg1/h;

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->C()Z

    move-result v10

    if-nez v10, :cond_4e

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4f

    :cond_4e
    invoke-static {v2, v7, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_4f
    invoke-static {}, Lg1/j;->d()Lg1/h;

    move-result-object v1

    invoke-static {v1, v6, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static/range {v69 .. v69}, LX2/q;->i(Lv0/Y;)I

    move-result v1

    if-lez v1, :cond_50

    const/4 v2, 0x1

    goto :goto_2e

    :cond_50
    const/4 v2, 0x0

    :goto_2e
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_51

    new-instance v1, LU2/c;

    const/16 v6, 0x13

    move-object/from16 v10, v69

    invoke-direct {v1, v10, v6}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_2f

    :cond_51
    move-object/from16 v10, v69

    :goto_2f
    move-object v6, v1

    check-cast v6, LK4/a;

    const-string v1, "\u2212"

    const/4 v11, 0x0

    const/16 v12, 0xc36

    move-object v13, v0

    move-object v0, v1

    move v1, v11

    move-object v11, v3

    move-object v14, v10

    move-object v3, v6

    move-object v6, v4

    move-object/from16 v4, p2

    move-object v15, v5

    move v5, v12

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-static {v14}, LX2/q;->i(Lv0/Y;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const/16 v0, 0x40

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v0

    move-object v5, v14

    move-object v4, v15

    move-wide v14, v0

    invoke-static {}, LO0/q;->x()J

    move-result-wide v0

    move-object v3, v13

    move-wide v12, v0

    const/16 v30, 0x0

    const/16 v32, 0xd80

    const/4 v0, 0x0

    move-object v2, v11

    move-object v11, v0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-wide/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v33, 0x0

    const v34, 0x1fff2

    move-object/from16 v31, p2

    invoke-static/range {v10 .. v34}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {v5}, LX2/q;->i(Lv0/Y;)I

    move-result v0

    move/from16 v1, v61

    if-ge v0, v1, :cond_52

    const/4 v10, 0x1

    goto :goto_30

    :cond_52
    const/4 v10, 0x0

    :goto_30
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_53

    new-instance v0, LU2/c;

    const/16 v1, 0x14

    invoke-direct {v0, v5, v1}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_53
    move-object v11, v0

    check-cast v11, LK4/a;

    const-string v0, "+"

    const/4 v1, 0x0

    const/16 v12, 0xc36

    move-object v13, v2

    move v2, v10

    move-object v10, v3

    move-object v3, v11

    move-object v11, v4

    move-object/from16 v4, p2

    move-object v14, v5

    move v5, v12

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->r()V

    invoke-static {v14}, LX2/q;->i(Lv0/Y;)I

    move-result v0

    if-lez v0, :cond_54

    const/16 v39, 0x1

    goto :goto_31

    :cond_54
    const/16 v39, 0x0

    :goto_31
    invoke-virtual {v7, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v7, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {v7, v11}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_56

    if-ne v1, v9, :cond_55

    goto :goto_32

    :cond_55
    move-object v10, v7

    goto :goto_33

    :cond_56
    :goto_32
    new-instance v9, LX2/e;

    move-object v0, v9

    move-object v1, v10

    move-object/from16 v2, p0

    move-object v3, v11

    move-object v4, v14

    move-object v5, v6

    move-object/from16 v6, v35

    move-object v10, v7

    move-object/from16 v7, v36

    invoke-direct/range {v0 .. v7}, LX2/e;-><init>(Landroid/content/Context;LX2/G;Ljava/lang/Integer;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;)V

    invoke-virtual {v10, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v9

    :goto_33
    move-object v3, v1

    check-cast v3, LK4/a;

    const-string v0, "save"

    const/4 v1, 0x1

    const/16 v5, 0x36

    move/from16 v2, v39

    move-object/from16 v4, p2

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->r()V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->r()V

    invoke-virtual/range {p2 .. p2}, Lv0/r;->s()V

    :goto_34
    invoke-virtual/range {p2 .. p2}, Lv0/r;->s()V

    goto :goto_35

    :cond_57
    move/from16 v8, p3

    move-object v10, v7

    move-object v13, v11

    const v0, -0x405504d7

    invoke-virtual {v10, v0}, Lv0/r;->Z(I)V

    goto :goto_34

    :goto_35
    invoke-virtual/range {p2 .. p2}, Lv0/r;->r()V

    goto :goto_36

    :cond_58
    move-object v10, v7

    move-object v13, v8

    move v8, v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_36
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_59

    new-instance v1, LD0/e;

    const/16 v2, 0x9

    move-object/from16 v3, p1

    invoke-direct {v1, v13, v3, v8, v2}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    invoke-virtual {v0, v1}, Lv0/p0;->f(LK4/e;)V

    :cond_59
    return-void
.end method

.method public static final g(Lv0/Y;)I
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final h(Lv0/Y;I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static final i(Lv0/Y;)I
    .locals 0

    invoke-interface {p0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0
.end method

.method public static final j(Ljava/lang/String;LK4/a;Lv0/r;I)V
    .locals 27

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v0, p2

    move/from16 v15, p3

    const-string v1, "onHold"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x50a6555b

    invoke-virtual {v0, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v15, 0x6

    if-nez v1, :cond_1

    invoke-virtual {v0, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v15

    goto :goto_1

    :cond_1
    move v1, v15

    :goto_1
    and-int/lit8 v4, v15, 0x30

    const/16 v5, 0x20

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v1, v4

    :cond_3
    and-int/lit8 v4, v1, 0x13

    const/4 v13, 0x1

    const/16 v6, 0x12

    const/4 v7, 0x0

    if-eq v4, v6, :cond_4

    move v4, v13

    goto :goto_3

    :cond_4
    move v4, v7

    :goto_3
    and-int/lit8 v6, v1, 0x1

    invoke-virtual {v0, v6, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_b

    sget-object v4, LH0/n;->a:LH0/n;

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v6

    invoke-static {v4, v6}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-wide v8, LO2/a;->g:J

    sget-object v6, LO0/q;->a:LO0/L;

    invoke-static {v4, v8, v9, v6}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    sget-object v6, Lx4/n;->a:Lx4/n;

    and-int/lit8 v8, v1, 0x70

    if-ne v8, v5, :cond_5

    move v5, v13

    goto :goto_4

    :cond_5
    move v5, v7

    :goto_4
    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v5, :cond_6

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v8, v5, :cond_7

    :cond_6
    new-instance v8, LT2/m;

    const/4 v5, 0x2

    invoke-direct {v8, v3, v5}, LT2/m;-><init>(LK4/a;I)V

    invoke-virtual {v0, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_7
    check-cast v8, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v4, v6, v8}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v4

    const/16 v5, 0x1a

    int-to-float v5, v5

    const/16 v6, 0xf

    int-to-float v6, v6

    invoke-static {v4, v5, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->I:LH0/h;

    invoke-static {v5, v7}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v0, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-eqz v9, :cond_8

    invoke-virtual {v0, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_8
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_5
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v0, Lv0/r;->S:Z

    if-nez v7, :cond_9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a

    :cond_9
    invoke-static {v6, v0, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v20, LO2/b;->f:Lr1/N;

    sget-wide v25, LO0/u;->b:J

    and-int/lit8 v1, v1, 0xe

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

    move/from16 v15, v16

    const/16 v17, 0x0

    const/high16 v23, 0x180000

    const v24, 0xfffa

    move-object/from16 v0, p0

    move-wide/from16 v2, v25

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_b
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_c

    new-instance v1, LI2/g;

    const/4 v2, 0x3

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LI2/g;-><init>(Ljava/lang/String;LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final k(ILv0/r;)V
    .locals 3

    const v0, 0x7ed4a99a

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

    const/4 v1, 0x0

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

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_5
    return-void
.end method

.method public static final l(LX2/H;LH0/q;Lv0/r;I)V
    .locals 3

    const v0, 0x5b3a9eab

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

    invoke-virtual {p2, p1}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    if-eq v1, v2, :cond_4

    const/4 v1, 0x1

    goto :goto_3

    :cond_4
    const/4 v1, 0x0

    :goto_3
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {p2, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p2, p0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_5

    sget-object v1, Lv0/n;->a:Lv0/U;

    if-ne v2, v1, :cond_6

    :cond_5
    new-instance v2, LE0/e;

    const/16 v1, 0x12

    invoke-direct {v2, v1, p0}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v2, LK4/c;

    shr-int/lit8 v0, v0, 0x3

    and-int/lit8 v0, v0, 0xe

    invoke-static {v0, p1, v2, p2}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_4

    :cond_7
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_8

    new-instance v0, LD0/e;

    const/16 v1, 0xa

    invoke-direct {v0, p0, p1, p3, v1}, LD0/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final m(LQ0/d;FF)F
    .locals 4

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    sub-float/2addr v0, v1

    div-float/2addr p2, p1

    invoke-interface {p0}, LQ0/d;->a()J

    move-result-wide p0

    and-long/2addr p0, v2

    long-to-int p0, p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    const/high16 p1, 0x41400000    # 12.0f

    sub-float/2addr p0, p1

    mul-float/2addr p0, p2

    sub-float/2addr v0, p0

    return v0
.end method

.method public static final n(LK4/a;Lv0/r;I)V
    .locals 47

    move-object/from16 v6, p0

    move-object/from16 v5, p1

    move/from16 v4, p2

    const-string v0, "onClose"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x467c925d

    invoke-virtual {v5, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v4, 0x6

    const/4 v1, 0x2

    if-nez v0, :cond_1

    invoke-virtual {v5, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    or-int/2addr v0, v4

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_1
    and-int/lit8 v2, v0, 0x3

    const/4 v9, 0x0

    if-eq v2, v1, :cond_2

    const/4 v1, 0x1

    goto :goto_2

    :cond_2
    move v1, v9

    :goto_2
    and-int/lit8 v2, v0, 0x1

    invoke-virtual {v5, v2, v1}, Lv0/r;->R(IZ)Z

    move-result v1

    if-eqz v1, :cond_22

    sget-object v1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {v5, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Context;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v10, Lv0/n;->a:Lv0/U;

    const/4 v15, 0x0

    if-ne v2, v10, :cond_3

    invoke-static {v15}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v5, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v2, Lv0/Y;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v10, :cond_4

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v7}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v7

    invoke-virtual {v5, v7}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object v14, v7

    check-cast v14, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LX2/G;

    if-nez v7, :cond_20

    const v7, -0x656eb92c

    invoke-virtual {v5, v7}, Lv0/r;->Z(I)V

    sget-object v7, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    sget-wide v11, LO0/u;->b:J

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v7, v11, v12, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v11

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v10, :cond_5

    new-instance v12, LU2/b;

    const/16 v13, 0x11

    invoke-direct {v12, v13}, LU2/b;-><init>(I)V

    invoke-virtual {v5, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v12, LK4/a;

    const/4 v13, 0x3

    invoke-static {v11, v9, v15, v12, v13}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v11

    sget-object v12, LH0/c;->I:LH0/h;

    invoke-static {v12, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v12

    move-object/from16 v28, v10

    iget-wide v9, v5, Lv0/r;->T:J

    invoke-static {v9, v10}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v10

    invoke-static {v11, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v11

    sget-object v17, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v13, v5, Lv0/r;->S:Z

    if-eqz v13, :cond_6

    invoke-virtual {v5, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_3

    :cond_6
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_3
    sget-object v13, Lg1/j;->f:Lg1/h;

    invoke-static {v13, v12, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->e:Lg1/h;

    invoke-static {v12, v10, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    iget-boolean v15, v5, Lv0/r;->S:Z

    if-nez v15, :cond_7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v15, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    :cond_7
    invoke-static {v9, v5, v9, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v4, Lg1/j;->d:Lg1/h;

    invoke-static {v4, v11, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v7}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v7

    invoke-static {v7}, LY/c;->l(LH0/q;)LH0/q;

    move-result-object v7

    const/16 v9, 0x18

    int-to-float v9, v9

    invoke-static {v7, v9}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v9, 0xc

    int-to-float v9, v9

    invoke-static {v9}, LY/i;->g(F)LY/g;

    move-result-object v9

    sget-object v15, LH0/c;->U:LH0/f;

    const/4 v11, 0x6

    invoke-static {v9, v15, v5, v11}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v9

    move-object/from16 v19, v12

    iget-wide v11, v5, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v7, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    move-object/from16 v21, v8

    iget-boolean v8, v5, Lv0/r;->S:Z

    if-eqz v8, :cond_9

    invoke-virtual {v5, v3}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_9
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_4
    invoke-static {v13, v9, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v9, v19

    invoke-static {v9, v12, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v8, v5, Lv0/r;->S:Z

    if-nez v8, :cond_a

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v8, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_b

    :cond_a
    invoke-static {v11, v5, v11, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_b
    invoke-static {v4, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v32, LO2/b;->g:Lr1/N;

    sget-wide v33, LO2/a;->i:J

    const/16 v26, 0x0

    const/16 v29, 0x186

    const-string v7, "rep movements"

    const/4 v8, 0x0

    move-object/from16 v11, v21

    const-wide/16 v21, 0x0

    move-object/from16 v35, v9

    move-object v9, v11

    move-wide/from16 v11, v21

    const/16 v19, 0x0

    move-object/from16 v38, v13

    move-object/from16 v13, v19

    const/16 v16, 0x0

    move-object/from16 v39, v14

    move-object/from16 v14, v16

    move-object/from16 v40, v15

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/high16 v30, 0x180000

    const v31, 0xfffa

    move-object/from16 v42, v9

    move-object/from16 v43, v10

    move-object/from16 v41, v28

    move-wide/from16 v9, v33

    move-object/from16 v27, v32

    move-object/from16 v28, p1

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v7, 0xe

    invoke-static {v7}, LO3/D;->b(I)J

    move-result-wide v11

    const/16 v9, 0x14

    invoke-static {v9}, LO3/D;->b(I)J

    move-result-wide v20

    sget-wide v32, LO2/a;->j:J

    const/16 v27, 0x0

    const/16 v29, 0xd86

    const-string v7, "pick an exercise, record a few single reps with the phone in your pocket, then check the accuracy."

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v30, 0x6

    const v31, 0x1fbf2

    move-wide/from16 v9, v32

    move-object/from16 v28, p1

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-static {}, LY/v;->a()LH0/q;

    move-result-object v7

    invoke-static/range {p1 .. p1}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v8

    invoke-static {v7, v8}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v7

    const/16 v8, 0xa

    int-to-float v8, v8

    invoke-static {v8}, LY/i;->g(F)LY/g;

    move-result-object v8

    move-object/from16 v9, v40

    const/4 v10, 0x6

    invoke-static {v8, v9, v5, v10}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v8

    iget-wide v11, v5, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v7, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v12, v5, Lv0/r;->S:Z

    if-eqz v12, :cond_c

    invoke-virtual {v5, v3}, Lv0/r;->k(LK4/a;)V

    :goto_5
    move-object/from16 v3, v38

    goto :goto_6

    :cond_c
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    goto :goto_5

    :goto_6
    invoke-static {v3, v8, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v3, v35

    invoke-static {v3, v11, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v5, Lv0/r;->S:Z

    if-nez v3, :cond_d

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    :cond_d
    move-object/from16 v3, v43

    invoke-static {v9, v5, v9, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_e
    invoke-static {v4, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v3, 0x299bdbc9

    invoke-virtual {v5, v3}, Lv0/r;->Z(I)V

    sget-object v3, LX2/q;->a:Ljava/util/List;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    sget-object v7, LH0/n;->a:LH0/n;

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v4, :cond_1c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LX2/G;

    invoke-interface/range {v39 .. v39}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    invoke-virtual {v5, v9}, Lv0/r;->d(I)Z

    move-result v9

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_f

    move-object/from16 v9, v41

    if-ne v11, v9, :cond_10

    goto :goto_8

    :cond_f
    move-object/from16 v9, v41

    :goto_8
    iget-object v11, v4, LX2/G;->a:Ljava/lang/String;

    invoke-static {v1, v11}, LX2/r;->n(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v5, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v15

    invoke-interface/range {v39 .. v39}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-virtual {v5, v11}, Lv0/r;->d(I)Z

    move-result v11

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    if-nez v11, :cond_11

    if-ne v12, v9, :cond_12

    :cond_11
    iget-object v11, v4, LX2/G;->a:Ljava/lang/String;

    invoke-static {v1, v11}, LX2/r;->i(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v5, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v14, v12

    check-cast v14, Ljava/lang/Integer;

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v13, 0x14

    int-to-float v11, v13

    invoke-static {v11}, Le0/g;->b(F)Le0/f;

    move-result-object v12

    invoke-static {v7, v12}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v7

    move-object/from16 v16, v14

    sget-wide v13, LO2/a;->c:J

    move-object/from16 v12, v42

    invoke-static {v7, v13, v14, v12}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v7

    invoke-virtual {v5, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v13

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v14

    if-nez v13, :cond_13

    if-ne v14, v9, :cond_14

    :cond_13
    new-instance v14, LG0/c;

    const/16 v13, 0xe

    invoke-direct {v14, v4, v13, v2}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v5, v14}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v14, LK4/a;

    move-object/from16 v21, v12

    move/from16 v17, v15

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v15, 0x0

    invoke-static {v7, v13, v15, v14, v12}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v7

    const/16 v14, 0x10

    int-to-float v14, v14

    invoke-static {v7, v11, v14}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v7

    sget-object v11, LH0/c;->S:LH0/g;

    sget-object v14, LY/i;->a:LY/b;

    const/16 v15, 0x30

    invoke-static {v14, v11, v5, v15}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v11

    iget-wide v12, v5, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v12

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v7, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v14, Lg1/k;->f:Lg1/j;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v14, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v10, v5, Lv0/r;->S:Z

    if-eqz v10, :cond_15

    invoke-virtual {v5, v14}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_15
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_9
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v11, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->e:Lg1/h;

    invoke-static {v10, v13, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v5, Lv0/r;->S:Z

    if-nez v11, :cond_16

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v11, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_17

    :cond_16
    invoke-static {v12, v5, v12, v10}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_17
    sget-object v10, Lg1/j;->d:Lg1/h;

    invoke-static {v10, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-object v7, v4, LX2/G;->b:Ljava/lang/String;

    sget-object v27, LO2/b;->f:Lr1/N;

    sget-wide v32, LO2/a;->i:J

    float-to-double v10, v8

    const-wide/16 v12, 0x0

    cmpl-double v4, v10, v12

    if-lez v4, :cond_18

    goto :goto_a

    :cond_18
    const-string v4, "invalid weight; must be greater than zero"

    invoke-static {v4}, LZ/a;->a(Ljava/lang/String;)V

    :goto_a
    new-instance v4, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v10, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v8, v10}, LO3/y3;->b(FF)F

    move-result v8

    const/4 v10, 0x1

    invoke-direct {v4, v8, v10}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    const/16 v26, 0x0

    const/16 v29, 0x180

    const-wide/16 v11, 0x0

    move-object/from16 v34, v21

    const/16 v35, 0x3

    const/4 v13, 0x0

    const/4 v10, 0x0

    const/16 v36, 0x14

    const/4 v14, 0x0

    move-object/from16 v8, v16

    const/16 v16, 0x0

    move/from16 v44, v17

    const/16 v37, 0x0

    move-object/from16 v15, v16

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/high16 v30, 0x180000

    const v31, 0xfff8

    move-object/from16 v45, v8

    move-object v8, v4

    move-object/from16 v46, v9

    move v4, v10

    move-wide/from16 v9, v32

    move-object/from16 v28, p1

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move/from16 v7, v44

    if-nez v7, :cond_19

    const-string v8, "not recorded"

    :goto_b
    move-object v9, v8

    goto :goto_c

    :cond_19
    move-object/from16 v12, v45

    if-eqz v12, :cond_1a

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " samples \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "%"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_b

    :cond_1a
    const-string v8, " samples"

    invoke-static {v7, v8}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_b

    :goto_c
    const/16 v8, 0xd

    invoke-static {v8}, LO3/D;->b(I)J

    move-result-wide v11

    if-nez v7, :cond_1b

    sget-wide v7, LO2/a;->j:J

    :goto_d
    move-wide/from16 v32, v7

    goto :goto_e

    :cond_1b
    sget-wide v7, LO2/a;->g:J

    goto :goto_d

    :goto_e
    const/16 v27, 0x0

    const/16 v29, 0xc00

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v30, 0x0

    const v31, 0x1fff2

    move-object v7, v9

    move-wide/from16 v9, v32

    move-object/from16 v28, p1

    invoke-static/range {v7 .. v31}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v9, 0x1

    invoke-virtual {v5, v9}, Lv0/r;->p(Z)V

    move-object/from16 v42, v34

    move-object/from16 v41, v46

    const/4 v10, 0x6

    goto/16 :goto_7

    :cond_1c
    const/4 v4, 0x0

    const/4 v9, 0x1

    invoke-virtual {v5, v4}, Lv0/r;->p(Z)V

    invoke-virtual {v5, v9}, Lv0/r;->p(Z)V

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    sget-object v2, LY/i;->d:LY/e;

    sget-object v3, LH0/c;->R:LH0/g;

    const/4 v7, 0x6

    invoke-static {v2, v3, v5, v7}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v7, v5, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v5}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p1 .. p1}, Lv0/r;->d0()V

    iget-boolean v10, v5, Lv0/r;->S:Z

    if-eqz v10, :cond_1d

    invoke-virtual {v5, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lv0/r;->n0()V

    :goto_f
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v2, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->e:Lg1/h;

    invoke-static {v2, v7, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v2, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v5, Lv0/r;->S:Z

    if-nez v7, :cond_1e

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f

    :cond_1e
    invoke-static {v3, v5, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1f
    sget-object v2, Lg1/j;->d:Lg1/h;

    invoke-static {v2, v1, v5}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    shl-int/lit8 v0, v0, 0x9

    and-int/lit16 v0, v0, 0x1c00

    or-int/lit16 v7, v0, 0x1b6

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v0, "close"

    move v8, v9

    move-object/from16 v3, p0

    move/from16 v9, p2

    move v10, v4

    move-object/from16 v4, p1

    move-object v11, v5

    move v5, v7

    invoke-static/range {v0 .. v5}, LX2/q;->o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V

    invoke-virtual {v11, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v11, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v11, v8}, Lv0/r;->p(Z)V

    invoke-virtual {v11, v10}, Lv0/r;->p(Z)V

    goto :goto_10

    :cond_20
    move-object v11, v5

    move-object/from16 v46, v10

    move-object/from16 v39, v14

    move v10, v9

    move v9, v4

    const v0, -0x6550c8c9

    invoke-virtual {v11, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {p1 .. p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v46

    if-ne v0, v1, :cond_21

    new-instance v0, LI2/e;

    const/16 v1, 0x9

    move-object/from16 v3, v39

    invoke-direct {v0, v2, v3, v1}, LI2/e;-><init>(Lv0/Y;Lv0/Y;I)V

    invoke-virtual {v11, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_21
    check-cast v0, LK4/a;

    const/16 v1, 0x30

    invoke-static {v7, v0, v11, v1}, LX2/q;->f(LX2/G;LK4/a;Lv0/r;I)V

    invoke-virtual {v11, v10}, Lv0/r;->p(Z)V

    goto :goto_10

    :cond_22
    move v9, v4

    move-object v11, v5

    invoke-virtual/range {p1 .. p1}, Lv0/r;->U()V

    :goto_10
    invoke-virtual/range {p1 .. p1}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_23

    new-instance v1, LR2/u;

    const/4 v2, 0x6

    invoke-direct {v1, v6, v9, v2}, LR2/u;-><init>(LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_23
    return-void
.end method

.method public static final o(Ljava/lang/String;ZZLK4/a;Lv0/r;I)V
    .locals 27

    move-object/from16 v2, p0

    move/from16 v3, p1

    move/from16 v0, p2

    move-object/from16 v15, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    const-string v1, "text"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onClick"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0xb45b724

    invoke-virtual {v13, v1}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v1, v14, 0x6

    if-nez v1, :cond_1

    invoke-virtual {v13, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x4

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    :goto_0
    or-int/2addr v1, v14

    goto :goto_1

    :cond_1
    move v1, v14

    :goto_1
    and-int/lit8 v4, v14, 0x30

    if-nez v4, :cond_3

    invoke-virtual {v13, v3}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_2

    const/16 v4, 0x20

    goto :goto_2

    :cond_2
    const/16 v4, 0x10

    :goto_2
    or-int/2addr v1, v4

    :cond_3
    and-int/lit16 v4, v14, 0x180

    const/16 v5, 0x100

    if-nez v4, :cond_5

    invoke-virtual {v13, v0}, Lv0/r;->g(Z)Z

    move-result v4

    if-eqz v4, :cond_4

    move v4, v5

    goto :goto_3

    :cond_4
    const/16 v4, 0x80

    :goto_3
    or-int/2addr v1, v4

    :cond_5
    and-int/lit16 v4, v14, 0xc00

    const/16 v6, 0x800

    if-nez v4, :cond_7

    invoke-virtual {v13, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    move v4, v6

    goto :goto_4

    :cond_6
    const/16 v4, 0x400

    :goto_4
    or-int/2addr v1, v4

    :cond_7
    and-int/lit16 v4, v1, 0x493

    const/16 v7, 0x492

    const/4 v12, 0x1

    const/4 v8, 0x0

    if-eq v4, v7, :cond_8

    move v4, v12

    goto :goto_5

    :cond_8
    move v4, v8

    :goto_5
    and-int/lit8 v7, v1, 0x1

    invoke-virtual {v13, v7, v4}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_12

    sget-object v4, LH0/n;->a:LH0/n;

    invoke-static {}, Le0/g;->a()Le0/f;

    move-result-object v7

    invoke-static {v4, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    if-eqz v3, :cond_9

    if-eqz v0, :cond_9

    sget-wide v9, LO2/a;->g:J

    goto :goto_6

    :cond_9
    const-wide v9, 0xff2a2a2eL

    invoke-static {v9, v10}, LO0/q;->d(J)J

    move-result-wide v9

    :goto_6
    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v4, v9, v10, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    and-int/lit16 v7, v1, 0x380

    if-ne v7, v5, :cond_a

    move v5, v12

    goto :goto_7

    :cond_a
    move v5, v8

    :goto_7
    and-int/lit16 v7, v1, 0x1c00

    if-ne v7, v6, :cond_b

    move v6, v12

    goto :goto_8

    :cond_b
    move v6, v8

    :goto_8
    or-int/2addr v5, v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-nez v5, :cond_c

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v6, v5, :cond_d

    :cond_c
    new-instance v6, LU/h;

    const/4 v5, 0x2

    invoke-direct {v6, v0, v15, v5}, LU/h;-><init>(ZLK4/a;I)V

    invoke-virtual {v13, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v6, LK4/a;

    const/4 v5, 0x3

    const/4 v7, 0x0

    invoke-static {v4, v8, v7, v6, v5}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v4

    const/16 v5, 0x1a

    int-to-float v5, v5

    const/16 v6, 0xf

    int-to-float v6, v6

    invoke-static {v4, v5, v6}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v4

    sget-object v5, LH0/c;->I:LH0/h;

    invoke-static {v5, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v5

    iget-wide v6, v13, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p4 .. p4}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v4, v13}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p4 .. p4}, Lv0/r;->d0()V

    iget-boolean v9, v13, Lv0/r;->S:Z

    if-eqz v9, :cond_e

    invoke-virtual {v13, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_9

    :cond_e
    invoke-virtual/range {p4 .. p4}, Lv0/r;->n0()V

    :goto_9
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v5, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v7, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v13, Lv0/r;->S:Z

    if-nez v7, :cond_f

    invoke-virtual/range {p4 .. p4}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    :cond_f
    invoke-static {v6, v13, v6, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v4, v13}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v20, LO2/b;->f:Lr1/N;

    if-eqz v3, :cond_11

    if-eqz v0, :cond_11

    sget-wide v4, LO0/u;->b:J

    :goto_a
    move-wide/from16 v25, v4

    goto :goto_b

    :cond_11
    sget-wide v4, LO2/a;->i:J

    goto :goto_a

    :goto_b
    and-int/lit8 v22, v1, 0xe

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v16, 0x0

    move-object/from16 v12, v16

    const-wide/16 v16, 0x0

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move/from16 v15, v16

    const/16 v17, 0x0

    const/high16 v23, 0x180000

    const v24, 0xfffa

    move-object/from16 v0, p0

    move-wide/from16 v2, v25

    move-object/from16 v21, p4

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p4

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_c

    :cond_12
    move-object v0, v13

    invoke-virtual/range {p4 .. p4}, Lv0/r;->U()V

    :goto_c
    invoke-virtual/range {p4 .. p4}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_13

    new-instance v7, LV2/c1;

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, LV2/c1;-><init>(Ljava/lang/String;ZZLK4/a;I)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_13
    return-void
.end method
