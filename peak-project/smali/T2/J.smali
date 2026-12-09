.class public abstract LT2/J;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    const-string v9, "db"

    const-string v10, "lever"

    const-string v0, "barbell"

    const-string v1, "dumbbell"

    const-string v2, "machine"

    const-string v3, "cable"

    const-string v4, "smith"

    const-string v5, "ez-bar"

    const-string v6, "ez"

    const-string v7, "bar"

    const-string v8, "bb"

    const-string v11, "weighted"

    const-string v12, "seated"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ly4/z;->c([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, LT2/J;->a:Ljava/util/Set;

    sget-object v0, Le0/g;->a:Le0/f;

    return-void
.end method

.method public static final a(LT2/u;LK4/a;LH0/q;Lv0/r;I)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v12, p4

    const-string v4, "b"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "onOpenLast"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, -0x501a57c0

    invoke-virtual {v0, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v12, 0x6

    if-nez v4, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v12

    goto :goto_1

    :cond_1
    move v4, v12

    :goto_1
    and-int/lit8 v5, v12, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v12, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x100

    goto :goto_3

    :cond_4
    const/16 v5, 0x80

    :goto_3
    or-int/2addr v4, v5

    :cond_5
    and-int/lit16 v5, v4, 0x93

    const/16 v6, 0x92

    const/4 v13, 0x1

    if-eq v5, v6, :cond_6

    move v5, v13

    goto :goto_4

    :cond_6
    const/4 v5, 0x0

    :goto_4
    and-int/2addr v4, v13

    invoke-virtual {v0, v4, v5}, Lv0/r;->R(IZ)Z

    move-result v4

    if-eqz v4, :cond_b

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v3, v14}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    int-to-float v5, v13

    invoke-static {v5}, LY/i;->g(F)LY/g;

    move-result-object v5

    sget-object v7, LH0/c;->R:LH0/g;

    const/4 v8, 0x6

    invoke-static {v5, v7, v0, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v5

    iget-wide v7, v0, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v10, v0, Lv0/r;->S:Z

    if-eqz v10, :cond_7

    invoke-virtual {v0, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_5

    :cond_7
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_5
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v8, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v0, Lv0/r;->S:Z

    if-nez v8, :cond_8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    :cond_8
    invoke-static {v7, v0, v7, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_9
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14}, LY/j0;->a(F)LH0/q;

    move-result-object v4

    int-to-float v15, v6

    invoke-static {v4, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    iget-object v5, v1, LT2/u;->h:LP2/j0;

    if-eqz v5, :cond_a

    move-object v5, v2

    goto :goto_6

    :cond_a
    const/4 v5, 0x0

    :goto_6
    new-instance v6, LT2/z;

    const/4 v7, 0x0

    invoke-direct {v6, v1, v7}, LT2/z;-><init>(LT2/u;I)V

    const v7, 0x3a788ac6

    invoke-static {v7, v6, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v10, 0x6000

    const/16 v11, 0xc

    move-object/from16 v9, p3

    invoke-static/range {v4 .. v11}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    invoke-static {v14}, LY/j0;->a(F)LH0/q;

    move-result-object v4

    invoke-static {v4, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    new-instance v5, LT2/z;

    const/4 v6, 0x1

    invoke-direct {v5, v1, v6}, LT2/z;-><init>(LT2/u;I)V

    const v6, -0x1d726d11

    invoke-static {v6, v5, v0}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/16 v10, 0x6180

    const/16 v11, 0xa

    move-object/from16 v9, p3

    invoke-static/range {v4 .. v11}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    invoke-virtual {v0, v13}, Lv0/r;->p(Z)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_7
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_c

    new-instance v7, LD0/d;

    const/4 v5, 0x2

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LD0/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_c
    return-void
.end method

.method public static final b(LT2/u;LH0/q;Lv0/r;I)V
    .locals 12

    const-string v0, "b"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x613e2060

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

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_4

    move v1, v4

    goto :goto_3

    :cond_4
    move v1, v3

    :goto_3
    and-int/2addr v0, v4

    invoke-virtual {p2, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->b:Lv0/U0;

    invoke-virtual {p2, v0}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_5

    const-string v1, "ui_hints"

    invoke-virtual {v0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-virtual {p2, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, Landroid/content/SharedPreferences;

    invoke-virtual {p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_6

    const-string v0, "hold_chart"

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {p2, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v0, Lv0/Y;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p1, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x92

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v4

    new-instance v2, LP2/j;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v1, v0, v3}, LP2/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v0, -0x4ac7ba4a

    invoke-static {v0, v2, p2}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/16 v10, 0x6180

    const/16 v11, 0xa

    move-object v9, p2

    invoke-static/range {v4 .. v11}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    goto :goto_4

    :cond_7
    invoke-virtual {p2}, Lv0/r;->U()V

    :goto_4
    invoke-virtual {p2}, Lv0/r;->t()Lv0/p0;

    move-result-object p2

    if-eqz p2, :cond_8

    new-instance v0, LT2/A;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p3, v1}, LT2/A;-><init>(LT2/u;LH0/q;II)V

    iput-object v0, p2, Lv0/p0;->d:LK4/e;

    :cond_8
    return-void
.end method

.method public static final c(LT2/u;LH0/q;Lv0/r;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    move/from16 v11, p3

    const-string v2, "b"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, -0x725a739c

    invoke-virtual {v10, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v11, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v10, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v11

    goto :goto_1

    :cond_1
    move v2, v11

    :goto_1
    and-int/lit8 v3, v11, 0x30

    if-nez v3, :cond_3

    invoke-virtual {v10, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v12, 0x1

    if-eq v3, v4, :cond_4

    move v3, v12

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/2addr v2, v12

    invoke-virtual {v10, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, Lv0/n;->a:Lv0/U;

    if-ne v2, v3, :cond_5

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v2}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v10, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v13, v2

    check-cast v13, Lv0/Y;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v1, v14}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    int-to-float v3, v12

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    sget-object v4, LH0/c;->R:LH0/g;

    const/4 v5, 0x6

    invoke-static {v3, v4, v10, v5}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    iget-wide v4, v10, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v7, v10, Lv0/r;->S:Z

    if-eqz v7, :cond_6

    invoke-virtual {v10, v6}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_6
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_4
    sget-object v6, Lg1/j;->f:Lg1/h;

    invoke-static {v6, v3, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v5, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v5, v10, Lv0/r;->S:Z

    if-nez v5, :cond_7

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    :cond_7
    invoke-static {v4, v10, v4, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v2, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14}, LY/j0;->a(F)LH0/q;

    move-result-object v2

    const/16 v3, 0x7b

    int-to-float v15, v3

    invoke-static {v2, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    new-instance v3, LT2/z;

    const/4 v4, 0x2

    invoke-direct {v3, v0, v4}, LT2/z;-><init>(LT2/u;I)V

    const v4, -0x6e48f7e2

    invoke-static {v4, v3, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/16 v8, 0x6000

    const/16 v9, 0xe

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v9}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    invoke-static {v14}, LY/j0;->a(F)LH0/q;

    move-result-object v2

    invoke-static {v2, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    new-instance v3, LA1/a;

    const/4 v4, 0x4

    invoke-direct {v3, v0, v4, v13}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v4, -0x30550eab

    invoke-static {v4, v3, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/16 v8, 0x6000

    const/16 v9, 0xe

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v9}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    invoke-static {v14}, LY/j0;->a(F)LH0/q;

    move-result-object v2

    invoke-static {v2, v15}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    new-instance v3, LT2/z;

    const/4 v4, 0x3

    invoke-direct {v3, v0, v4}, LT2/z;-><init>(LT2/u;I)V

    const v4, -0x659d6bea

    invoke-static {v4, v3, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/16 v8, 0x6000

    const/16 v9, 0xe

    move-object/from16 v7, p2

    invoke-static/range {v2 .. v9}, LT2/J;->j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V

    invoke-virtual {v10, v12}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_9
    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_5
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v2

    if-eqz v2, :cond_a

    new-instance v3, LT2/A;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v1, v11, v4}, LT2/A;-><init>(LT2/u;LH0/q;II)V

    iput-object v3, v2, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final d(LH0/q;Lv0/r;I)V
    .locals 4

    const v0, -0x3296dd8

    invoke-virtual {p1, v0}, Lv0/r;->b0(I)Lv0/r;

    or-int/lit8 v0, p2, 0x6

    and-int/lit8 v1, v0, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object p0, LH0/n;->a:LH0/n;

    const/4 v0, 0x7

    int-to-float v0, v0

    const/16 v1, 0xb

    int-to-float v1, v1

    invoke-static {p0, v0, v1}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_1

    new-instance v1, LR/F0;

    const/16 v2, 0x16

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, LK4/c;

    const/16 v2, 0x30

    invoke-static {v2, v0, v1, p1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, LT2/C;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, v1}, LT2/C;-><init>(LH0/q;II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_3
    return-void
.end method

.method public static final e(ILv0/r;)V
    .locals 3

    const v0, -0x59031477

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

    if-eqz v0, :cond_2

    sget-object v0, LH0/n;->a:LH0/n;

    const/16 v1, 0xf

    int-to-float v1, v1

    invoke-static {v0, v1}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-virtual {p1}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lv0/n;->a:Lv0/U;

    if-ne v1, v2, :cond_1

    new-instance v1, LR/F0;

    const/16 v2, 0x14

    invoke-direct {v1, v2}, LR/F0;-><init>(I)V

    invoke-virtual {p1, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1
    check-cast v1, LK4/c;

    const/16 v2, 0x36

    invoke-static {v2, v0, v1, p1}, LO3/I3;->a(ILH0/q;LK4/c;Lv0/r;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Lv0/r;->U()V

    :goto_1
    invoke-virtual {p1}, Lv0/r;->t()Lv0/p0;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v0, LI2/d;

    const/4 v1, 0x6

    invoke-direct {v0, p0, v1}, LI2/d;-><init>(II)V

    iput-object v0, p1, Lv0/p0;->d:LK4/e;

    :cond_3
    return-void
.end method

.method public static final f(ILH0/q;LK4/c;Lv0/r;)V
    .locals 9

    const v0, 0x37be6b84

    invoke-virtual {p3, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, p0, 0x6

    const/4 v1, 0x4

    const/4 v2, 0x2

    if-nez v0, :cond_1

    invoke-virtual {p3, p2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    or-int/2addr v0, p0

    goto :goto_1

    :cond_1
    move v0, p0

    :goto_1
    or-int/lit8 v0, v0, 0x30

    and-int/lit8 v3, v0, 0x13

    const/4 v4, 0x1

    const/16 v5, 0x12

    const/4 v6, 0x0

    if-eq v3, v5, :cond_2

    move v3, v4

    goto :goto_2

    :cond_2
    move v3, v6

    :goto_2
    and-int/lit8 v5, v0, 0x1

    invoke-virtual {p3, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_9

    sget-object p1, LH0/n;->a:LH0/n;

    const-wide/high16 v7, 0x401a000000000000L    # 6.5

    double-to-float v3, v7

    const/4 v5, 0x0

    invoke-static {v3, v5, v2, p1}, Landroidx/compose/foundation/layout/b;->f(FFILH0/q;)LH0/q;

    move-result-object v2

    const/16 v3, 0x1c

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->h(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v3, Lx4/n;->a:Lx4/n;

    and-int/lit8 v0, v0, 0xe

    if-ne v0, v1, :cond_3

    move v0, v4

    goto :goto_3

    :cond_3
    move v0, v6

    :goto_3
    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_4

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-ne v1, v0, :cond_5

    :cond_4
    new-instance v1, LT2/F;

    const/4 v0, 0x0

    invoke-direct {v1, v0, p2}, LT2/F;-><init>(ILK4/c;)V

    invoke-virtual {p3, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v1, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v3, v1}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v0

    sget-object v1, LH0/c;->M:LH0/h;

    invoke-static {v1, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v1

    iget-wide v2, p3, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual {p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, p3}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v5, Lg1/k;->f:Lg1/j;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lg1/j;->b:Lg1/i;

    invoke-virtual {p3}, Lv0/r;->d0()V

    iget-boolean v7, p3, Lv0/r;->S:Z

    if-eqz v7, :cond_6

    invoke-virtual {p3, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_6
    invoke-virtual {p3}, Lv0/r;->n0()V

    :goto_4
    sget-object v5, Lg1/j;->f:Lg1/h;

    invoke-static {v5, v1, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, p3, Lv0/r;->S:Z

    if-nez v3, :cond_7

    invoke-virtual {p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    :cond_7
    invoke-static {v2, p3, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_8
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, p3}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6, p3}, LT2/J;->e(ILv0/r;)V

    invoke-virtual {p3, v4}, Lv0/r;->p(Z)V

    goto :goto_5

    :cond_9
    invoke-virtual {p3}, Lv0/r;->U()V

    :goto_5
    invoke-virtual {p3}, Lv0/r;->t()Lv0/p0;

    move-result-object p3

    if-eqz p3, :cond_a

    new-instance v0, LT/A;

    invoke-direct {v0, p2, p1, p0}, LT/A;-><init>(LK4/c;LH0/q;I)V

    iput-object v0, p3, Lv0/p0;->d:LK4/e;

    :cond_a
    return-void
.end method

.method public static final g(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;Lv0/r;II)V
    .locals 22

    move-object/from16 v13, p0

    move-object/from16 v14, p6

    move/from16 v15, p7

    const v0, -0x32c51afd

    invoke-virtual {v14, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v15, 0x6

    if-nez v0, :cond_1

    invoke-virtual {v14, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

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
    and-int/lit8 v1, v15, 0x30

    move-wide/from16 v10, p1

    if-nez v1, :cond_3

    invoke-virtual {v14, v10, v11}, Lv0/r;->e(J)Z

    move-result v1

    if-eqz v1, :cond_2

    const/16 v1, 0x20

    goto :goto_2

    :cond_2
    const/16 v1, 0x10

    :goto_2
    or-int/2addr v0, v1

    :cond_3
    and-int/lit16 v1, v15, 0x180

    move-object/from16 v12, p3

    if-nez v1, :cond_5

    invoke-virtual {v14, v12}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/16 v1, 0x100

    goto :goto_3

    :cond_4
    const/16 v1, 0x80

    :goto_3
    or-int/2addr v0, v1

    :cond_5
    and-int/lit16 v1, v15, 0xc00

    move-object/from16 v9, p4

    if-nez v1, :cond_7

    invoke-virtual {v14, v9}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/16 v1, 0x800

    goto :goto_4

    :cond_6
    const/16 v1, 0x400

    :goto_4
    or-int/2addr v0, v1

    :cond_7
    and-int/lit8 v1, p8, 0x10

    if-eqz v1, :cond_9

    or-int/lit16 v0, v0, 0x6000

    :cond_8
    move-object/from16 v2, p5

    :goto_5
    move v8, v0

    goto :goto_7

    :cond_9
    and-int/lit16 v2, v15, 0x6000

    if-nez v2, :cond_8

    move-object/from16 v2, p5

    invoke-virtual {v14, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/16 v3, 0x4000

    goto :goto_6

    :cond_a
    const/16 v3, 0x2000

    :goto_6
    or-int/2addr v0, v3

    goto :goto_5

    :goto_7
    and-int/lit16 v0, v8, 0x2493

    const/4 v3, 0x1

    const/16 v4, 0x2492

    const/4 v5, 0x0

    if-eq v0, v4, :cond_b

    move v0, v3

    goto :goto_8

    :cond_b
    move v0, v5

    :goto_8
    and-int/lit8 v4, v8, 0x1

    invoke-virtual {v14, v4, v0}, Lv0/r;->R(IZ)Z

    move-result v0

    if-eqz v0, :cond_1e

    sget-object v0, Lv0/n;->a:Lv0/U;

    if-eqz v1, :cond_d

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_c

    new-instance v1, LB2/a;

    const/16 v2, 0x19

    invoke-direct {v1, v2}, LB2/a;-><init>(I)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v1, LK4/a;

    move-object/from16 v16, v1

    goto :goto_9

    :cond_d
    move-object/from16 v16, v2

    :goto_9
    invoke-static/range {p6 .. p6}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v7

    sget-object v1, Lh1/n0;->h:Lv0/U0;

    invoke-virtual {v14, v1}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LD1/c;

    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v4, v3, :cond_e

    goto :goto_a

    :cond_e
    move v3, v5

    :goto_a
    invoke-virtual {v14, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_10

    if-ne v5, v0, :cond_f

    goto :goto_b

    :cond_f
    move/from16 v17, v8

    goto/16 :goto_14

    :cond_10
    :goto_b
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_11

    const/4 v2, 0x0

    goto :goto_d

    :cond_11
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LT2/O;

    iget v5, v5, LT2/O;->b:F

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v6, v17

    check-cast v6, LT2/O;

    iget v6, v6, LT2/O;->b:F

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    goto :goto_c

    :cond_12
    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    :goto_d
    if-eqz v2, :cond_13

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    goto :goto_e

    :cond_13
    const/4 v2, 0x0

    :goto_e
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_14

    const/4 v5, 0x0

    goto :goto_10

    :cond_14
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LT2/O;

    iget v6, v6, LT2/O;->b:F

    :goto_f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_15

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v19, v5

    move-object/from16 v5, v17

    check-cast v5, LT2/O;

    iget v5, v5, LT2/O;->b:F

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move-object/from16 v5, v19

    goto :goto_f

    :cond_15
    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    :goto_10
    if-eqz v5, :cond_16

    invoke-virtual {v5}, Ljava/lang/Float;->floatValue()F

    move-result v5

    goto :goto_11

    :cond_16
    const/4 v5, 0x0

    :goto_11
    new-instance v6, Ljava/util/ArrayList;

    move/from16 v17, v8

    const/16 v8, 0xa

    invoke-static {v13, v8}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_12
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_18

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v8

    move-object/from16 v8, v19

    check-cast v8, LT2/O;

    sub-float v19, v5, v2

    const v21, 0x38d1b717    # 1.0E-4f

    cmpg-float v21, v19, v21

    if-gez v21, :cond_17

    const/high16 v8, 0x3f000000    # 0.5f

    goto :goto_13

    :cond_17
    iget v8, v8, LT2/O;->b:F

    sub-float/2addr v8, v2

    div-float v8, v8, v19

    :goto_13
    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v8, v20

    goto :goto_12

    :cond_18
    invoke-virtual {v14, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v5, v6

    :goto_14
    move-object v8, v5

    check-cast v8, Ljava/util/List;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_19

    const/4 v5, 0x0

    invoke-static {v5}, LR/d;->a(F)LR/c;

    move-result-object v2

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object v6, v2

    check-cast v6, LR/c;

    invoke-virtual {v14, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_1a

    if-ne v5, v0, :cond_1b

    :cond_1a
    new-instance v5, LT2/G;

    const/4 v2, 0x0

    invoke-direct {v5, v6, v2}, LT2/G;-><init>(LR/c;LB4/d;)V

    invoke-virtual {v14, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    check-cast v5, LK4/e;

    invoke-static {v5, v13, v14}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v14, v13}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_1c

    if-ne v5, v0, :cond_1d

    :cond_1c
    new-instance v5, Lv0/d0;

    const/4 v0, -0x1

    invoke-direct {v5, v0}, Lv0/d0;-><init>(I)V

    invoke-virtual {v14, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    check-cast v5, Lv0/d0;

    new-instance v2, LT2/v;

    move-object v0, v2

    move-object v13, v2

    move-object/from16 v2, p0

    move-object/from16 v18, v6

    move-object/from16 v6, v16

    move-object/from16 v9, v18

    move-wide/from16 v10, p1

    move-object/from16 v12, p3

    invoke-direct/range {v0 .. v12}, LT2/v;-><init>(LD1/c;Ljava/util/ArrayList;ZILv0/d0;LK4/a;LL2/j;Ljava/util/List;LR/c;JLK4/c;)V

    const v0, -0x73159393

    invoke-static {v0, v13, v14}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v3

    shr-int/lit8 v0, v17, 0x9

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v5, v0, 0xc00

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x6

    move-object/from16 v0, p4

    move-object/from16 v4, p6

    invoke-static/range {v0 .. v6}, LY/c;->a(LH0/q;LH0/d;ZLD0/g;Lv0/r;II)V

    move-object/from16 v6, v16

    goto :goto_15

    :cond_1e
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    move-object v6, v2

    :goto_15
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_1f

    new-instance v10, LT2/w;

    move-object v0, v10

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LT2/w;-><init>(Ljava/util/ArrayList;JLK4/c;LH0/q;LK4/a;II)V

    iput-object v10, v9, Lv0/p0;->d:LK4/e;

    :cond_1f
    return-void
.end method

.method public static final h(FII)F
    .locals 1

    const/4 v0, 0x1

    if-le p1, v0, :cond_0

    int-to-float p2, p2

    mul-float/2addr p0, p2

    sub-int/2addr p1, v0

    int-to-float p1, p1

    div-float/2addr p0, p1

    :cond_0
    return p0
.end method

.method public static final i(FLjava/util/List;I)F
    .locals 1

    if-ltz p2, :cond_0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/high16 p1, 0x3f000000    # 0.5f

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    :goto_0
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const p2, 0x3f4ccccd    # 0.8f

    mul-float/2addr p1, p2

    const p2, 0x3f666666    # 0.9f

    sub-float/2addr p2, p1

    mul-float/2addr p2, p0

    return p2
.end method

.method public static final j(LH0/q;LK4/a;IILD0/g;Lv0/r;II)V
    .locals 15

    move-object v1, p0

    move-object/from16 v5, p4

    move-object/from16 v0, p5

    move/from16 v6, p6

    const v2, -0x20eff1b4

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v6, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, p0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int/2addr v2, v6

    goto :goto_1

    :cond_1
    move v2, v6

    :goto_1
    and-int/lit8 v3, p7, 0x2

    const/16 v4, 0x10

    const/16 v7, 0x20

    if-eqz v3, :cond_3

    or-int/lit8 v2, v2, 0x30

    :cond_2
    move-object/from16 v8, p1

    goto :goto_3

    :cond_3
    and-int/lit8 v8, v6, 0x30

    if-nez v8, :cond_2

    move-object/from16 v8, p1

    invoke-virtual {v0, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    move v9, v7

    goto :goto_2

    :cond_4
    move v9, v4

    :goto_2
    or-int/2addr v2, v9

    :goto_3
    and-int/lit8 v9, p7, 0x4

    if-eqz v9, :cond_6

    or-int/lit16 v2, v2, 0x180

    :cond_5
    move/from16 v10, p2

    goto :goto_5

    :cond_6
    and-int/lit16 v10, v6, 0x180

    if-nez v10, :cond_5

    move/from16 v10, p2

    invoke-virtual {v0, v10}, Lv0/r;->d(I)Z

    move-result v11

    if-eqz v11, :cond_7

    const/16 v11, 0x100

    goto :goto_4

    :cond_7
    const/16 v11, 0x80

    :goto_4
    or-int/2addr v2, v11

    :goto_5
    or-int/lit16 v2, v2, 0xc00

    and-int/lit16 v11, v6, 0x6000

    if-nez v11, :cond_9

    invoke-virtual {v0, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8

    const/16 v11, 0x4000

    goto :goto_6

    :cond_8
    const/16 v11, 0x2000

    :goto_6
    or-int/2addr v2, v11

    :cond_9
    and-int/lit16 v11, v2, 0x2493

    const/16 v12, 0x2492

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eq v11, v12, :cond_a

    move v11, v14

    goto :goto_7

    :cond_a
    move v11, v13

    :goto_7
    and-int/lit8 v12, v2, 0x1

    invoke-virtual {v0, v12, v11}, Lv0/r;->R(IZ)Z

    move-result v11

    if-eqz v11, :cond_14

    if-eqz v3, :cond_b

    const/4 v3, 0x0

    move-object v8, v3

    :cond_b
    if-eqz v9, :cond_c

    move v10, v4

    :cond_c
    const/16 v3, 0x18

    int-to-float v4, v3

    invoke-static {v4}, Le0/g;->b(F)Le0/f;

    move-result-object v4

    invoke-static {p0, v4}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v4

    sget-wide v11, LO2/a;->c:J

    sget-object v9, LO0/q;->a:LO0/L;

    invoke-static {v4, v11, v12, v9}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v4

    if-eqz v8, :cond_10

    const v9, 0x5b45cb45

    invoke-virtual {v0, v9}, Lv0/r;->Z(I)V

    sget-object v9, LL2/g;->J:LL2/g;

    and-int/lit8 v11, v2, 0x70

    if-ne v11, v7, :cond_d

    move v7, v14

    goto :goto_8

    :cond_d
    move v7, v13

    :goto_8
    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v7, :cond_e

    sget-object v7, Lv0/n;->a:Lv0/U;

    if-ne v11, v7, :cond_f

    :cond_e
    new-instance v11, LM2/f;

    const/4 v7, 0x7

    invoke-direct {v11, v8, v7}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v0, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v11, LK4/a;

    invoke-static {v4, v13, v9, v11, v14}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v4

    :goto_9
    invoke-virtual {v0, v13}, Lv0/r;->p(Z)V

    goto :goto_a

    :cond_10
    const v7, 0xce9cc56

    invoke-virtual {v0, v7}, Lv0/r;->Z(I)V

    goto :goto_9

    :goto_a
    int-to-float v7, v10

    invoke-static {v4, v7}, Landroidx/compose/foundation/layout/b;->h(LH0/q;F)LH0/q;

    move-result-object v4

    shr-int/lit8 v2, v2, 0x3

    and-int/lit16 v2, v2, 0x1c00

    sget-object v7, LH0/c;->I:LH0/h;

    invoke-static {v7, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v11, v0, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p5 .. p5}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v4, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v4

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p5 .. p5}, Lv0/r;->d0()V

    iget-boolean v13, v0, Lv0/r;->S:Z

    if-eqz v13, :cond_11

    invoke-virtual {v0, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_b

    :cond_11
    invoke-virtual/range {p5 .. p5}, Lv0/r;->n0()V

    :goto_b
    sget-object v12, Lg1/j;->f:Lg1/h;

    invoke-static {v12, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v11, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-nez v11, :cond_12

    invoke-virtual/range {p5 .. p5}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_13

    :cond_12
    invoke-static {v9, v0, v9, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_13
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v4, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v4, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    shr-int/lit8 v2, v2, 0x6

    and-int/lit8 v2, v2, 0x70

    or-int/lit8 v2, v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v5, v4, v0, v2}, LD0/g;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0, v14}, Lv0/r;->p(Z)V

    move v4, v3

    :goto_c
    move-object v2, v8

    move v3, v10

    goto :goto_d

    :cond_14
    invoke-virtual/range {p5 .. p5}, Lv0/r;->U()V

    move/from16 v4, p3

    goto :goto_c

    :goto_d
    invoke-virtual/range {p5 .. p5}, Lv0/r;->t()Lv0/p0;

    move-result-object v8

    if-eqz v8, :cond_15

    new-instance v9, LT2/D;

    move-object v0, v9

    move-object v1, p0

    move-object/from16 v5, p4

    move/from16 v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LT2/D;-><init>(LH0/q;LK4/a;IILD0/g;II)V

    iput-object v9, v8, Lv0/p0;->d:LK4/e;

    :cond_15
    return-void
.end method

.method public static final k(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 30

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    const v2, -0x25f73c58

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int v2, p4, v2

    goto :goto_1

    :cond_1
    move/from16 v2, p4

    :goto_1
    and-int/lit8 v3, p4, 0x30

    move-object/from16 v4, p1

    if-nez v3, :cond_3

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    or-int/lit16 v2, v2, 0x180

    and-int/lit16 v3, v2, 0x93

    const/16 v5, 0x92

    if-eq v3, v5, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/lit8 v5, v2, 0x1

    invoke-virtual {v0, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v5, LH0/n;->a:LH0/n;

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v27, LO2/a;->j:J

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-interface {v1, v5, v3}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    shr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0x180

    move/from16 v24, v2

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1

    const v25, 0x180d80

    const v26, 0xcff8

    move-object/from16 v2, p1

    move-object/from16 v29, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, p3

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, v29

    goto :goto_4

    :cond_5
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    move-object/from16 v3, p2

    :goto_4
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_6

    new-instance v7, LT2/B;

    const/4 v5, 0x0

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LT2/B;-><init>(LY/o;Ljava/lang/String;LH0/q;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final l(LY/o;Ljava/lang/String;LH0/q;Lv0/r;I)V
    .locals 30

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    const v2, -0x6209e0b5

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, p4, 0x6

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x4

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    :goto_0
    or-int v2, p4, v2

    goto :goto_1

    :cond_1
    move/from16 v2, p4

    :goto_1
    and-int/lit8 v3, p4, 0x30

    move-object/from16 v4, p1

    if-nez v3, :cond_3

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0x20

    goto :goto_2

    :cond_2
    const/16 v3, 0x10

    :goto_2
    or-int/2addr v2, v3

    :cond_3
    or-int/lit16 v2, v2, 0x180

    and-int/lit16 v3, v2, 0x93

    const/16 v5, 0x92

    if-eq v3, v5, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    and-int/lit8 v5, v2, 0x1

    invoke-virtual {v0, v5, v3}, Lv0/r;->R(IZ)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v5, LH0/n;->a:LH0/n;

    sget-object v22, LO2/b;->f:Lr1/N;

    sget-wide v27, LO2/a;->i:J

    sget-object v3, LH0/c;->O:LH0/h;

    invoke-interface {v1, v5, v3}, LY/o;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    shr-int/lit8 v2, v2, 0x3

    and-int/lit8 v2, v2, 0xe

    or-int/lit16 v2, v2, 0x180

    move/from16 v24, v2

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x2

    const v25, 0x180c00

    const v26, 0xdff8

    move-object/from16 v2, p1

    move-object/from16 v29, v5

    move-wide/from16 v4, v27

    move-object/from16 v23, p3

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v3, v29

    goto :goto_4

    :cond_5
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    move-object/from16 v3, p2

    :goto_4
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_6

    new-instance v7, LT2/B;

    const/4 v5, 0x1

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LT2/B;-><init>(LY/o;Ljava/lang/String;LH0/q;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_6
    return-void
.end method

.method public static final m(Landroid/content/Context;Ljava/util/List;LP2/b;LJ2/g;)LT2/u;
    .locals 32

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v10, p3

    const/4 v12, 0x0

    const/4 v13, 0x1

    const-string v2, "analytics"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "user"

    invoke-static {v10, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v2

    invoke-virtual {v2, v14, v15}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v3, v14

    const-wide/32 v5, 0x5265c00

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->floorDiv(JJ)J

    move-result-wide v3

    const/4 v5, 0x3

    int-to-long v5, v5

    add-long/2addr v3, v5

    const/4 v5, 0x7

    int-to-long v5, v5

    div-long/2addr v3, v5

    iget-object v9, v10, LJ2/g;->b:Landroid/content/SharedPreferences;

    const-string v8, "workoutsPerWeek"

    invoke-interface {v9, v8, v12}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-lez v5, :cond_0

    move v6, v5

    goto :goto_0

    :cond_0
    move v6, v13

    :goto_0
    new-instance v7, Lo0/p;

    const/16 v12, 0xc

    invoke-direct {v7, v0, v12, v2}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v7}, LP3/w5;->a(Ly4/v;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    if-lez v5, :cond_2

    if-lt v7, v5, :cond_2

    rem-int v5, v7, v5

    move/from16 v17, v5

    goto :goto_2

    :cond_2
    move/from16 v17, v7

    :goto_2
    if-lt v7, v6, :cond_3

    goto :goto_3

    :cond_3
    const-wide/16 v18, 0x1

    sub-long v3, v3, v18

    :goto_3
    const/16 v29, 0x0

    :goto_4
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-eqz v5, :cond_4

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_5

    :cond_4
    const/4 v5, 0x0

    :goto_5
    if-lt v5, v6, :cond_5

    add-int/lit8 v29, v29, 0x1

    const-wide/16 v18, -0x1

    add-long v3, v3, v18

    goto :goto_4

    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, LY2/f;

    iget-wide v5, v5, LY2/f;->b:J

    const-wide/32 v18, 0x240c8400

    sub-long v18, v14, v18

    cmp-long v5, v5, v18

    if-ltz v5, :cond_6

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/16 v19, 0x0

    :goto_7
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v16, 0x0

    if-eqz v2, :cond_10

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, LY2/f;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, LY2/f;

    iget-wide v4, v4, LY2/f;->b:J

    move-object/from16 v20, v12

    iget-wide v11, v7, LY2/f;->b:J

    cmp-long v4, v4, v11

    if-gez v4, :cond_8

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    move-object/from16 v12, v20

    goto :goto_8

    :cond_9
    move-object/from16 v20, v12

    iget-wide v2, v7, LY2/f;->b:J

    invoke-virtual {v10, v2, v3}, LJ2/g;->a(J)F

    move-result v11

    new-instance v12, LT/d;

    const-class v5, LJ2/g;

    const-string v21, "bodyKgAt"

    const/4 v3, 0x1

    const-string v22, "bodyKgAt(J)F"

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object v2, v12

    move-object/from16 v4, p3

    move-object v13, v6

    move-object/from16 v6, v21

    move-object/from16 v30, v7

    move-object/from16 v7, v22

    move-object/from16 v31, v8

    move/from16 v8, v23

    move-object v10, v9

    move/from16 v9, v24

    invoke-direct/range {v2 .. v9}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    new-instance v2, LX2/U;

    invoke-direct {v2, v13, v11, v12}, LX2/U;-><init>(Ljava/util/List;FLK4/c;)V

    move-object/from16 v3, v30

    iget-object v3, v3, LY2/f;->c:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_a

    const/4 v4, 0x0

    goto :goto_a

    :cond_a
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_b
    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/g;

    iget-object v6, v5, LY2/g;->b:Ljava/lang/String;

    iget-object v5, v5, LY2/g;->c:Ljava/util/List;

    invoke-virtual {v2, v6, v5}, LX2/U;->a(Ljava/lang/String;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_c

    goto :goto_9

    :cond_c
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LX2/T;

    if-eqz v6, :cond_d

    const/4 v6, 0x1

    add-int/2addr v4, v6

    if-ltz v4, :cond_e

    goto :goto_9

    :cond_e
    invoke-static {}, LP3/v5;->i()V

    throw v16

    :cond_f
    :goto_a
    add-int v19, v19, v4

    move-object v9, v10

    move-object/from16 v12, v20

    move-object/from16 v8, v31

    const/4 v13, 0x1

    move-object/from16 v10, p3

    goto/16 :goto_7

    :cond_10
    move-object/from16 v31, v8

    move-object v10, v9

    const-string v2, "rivalEnabled"

    const/4 v3, 0x1

    invoke-interface {v10, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v22

    const-string v2, "toLowerCase(...)"

    if-eqz v22, :cond_20

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11

    goto/16 :goto_13

    :cond_11
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_12
    :goto_b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LY2/f;

    iget-wide v6, v6, LY2/f;->b:J

    const-wide/32 v8, 0x48190800

    sub-long v8, v14, v8

    cmp-long v6, v6, v8

    if-ltz v6, :cond_12

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_13
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_14

    const/4 v4, 0x1

    invoke-static {v4, v0}, Ly4/l;->K(ILjava/util/List;)Ljava/util/List;

    move-result-object v3

    :cond_14
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LY2/f;

    iget-object v5, v5, LY2/f;->c:Ljava/util/List;

    invoke-static {v4, v5}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_c

    :cond_15
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_16
    :goto_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_17

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LY2/g;

    iget-object v6, v6, LY2/g;->b:Ljava/lang/String;

    invoke-static {v6}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_16

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_17
    new-instance v4, Lh4/c;

    const/16 v5, 0xa

    invoke-direct {v4, v5, v3}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v4}, LP3/w5;->a(Ly4/v;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_18

    move-object/from16 v5, v16

    goto :goto_f

    :cond_18
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-nez v6, :cond_19

    goto :goto_f

    :cond_19
    move-object v6, v5

    check-cast v6, Ljava/util/Map$Entry;

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    if-ge v6, v8, :cond_1a

    move-object v5, v7

    move v6, v8

    :cond_1a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_1f

    :goto_f
    check-cast v5, Ljava/util/Map$Entry;

    if-eqz v5, :cond_1b

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_10

    :cond_1b
    move-object/from16 v4, v16

    :goto_10
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v3

    :cond_1c
    invoke-interface {v3}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v5

    if-eqz v5, :cond_1d

    invoke-interface {v3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, LY2/g;

    iget-object v6, v6, LY2/g;->b:Ljava/lang/String;

    invoke-static {v6}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c

    goto :goto_11

    :cond_1d
    move-object/from16 v5, v16

    :goto_11
    check-cast v5, LY2/g;

    if-eqz v5, :cond_1e

    iget-object v3, v5, LY2/g;->b:Ljava/lang/String;

    if-eqz v3, :cond_1e

    invoke-static {v3}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_12

    :cond_1e
    move-object/from16 v3, v16

    :goto_12
    new-instance v4, LW2/d;

    move-object/from16 v7, p0

    invoke-direct {v4, v7, v0}, LW2/d;-><init>(Landroid/content/Context;Ljava/util/List;)V

    if-eqz v3, :cond_20

    invoke-virtual {v4, v3}, LW2/d;->a(Ljava/lang/String;)LW2/c;

    move-result-object v0

    goto :goto_14

    :cond_1f
    move-object/from16 v7, p0

    goto :goto_e

    :cond_20
    :goto_13
    move-object/from16 v0, v16

    :goto_14
    if-eqz v0, :cond_21

    sget-object v3, LJ2/e;->a:LJ2/e;

    iget v3, v0, LW2/c;->c:F

    invoke-static {v3}, LJ2/e;->b(F)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00d7 "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v0, LW2/c;->d:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v3

    goto :goto_15

    :cond_21
    move-object/from16 v20, v16

    :goto_15
    if-eqz v0, :cond_2c

    iget-object v0, v0, LW2/c;->a:Ljava/lang/String;

    if-eqz v0, :cond_2c

    invoke-static {v0}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    new-array v3, v2, [C

    const/16 v2, 0x20

    const/4 v4, 0x0

    aput-char v2, v3, v4

    invoke-static {v0, v3}, LS4/j;->v(Ljava/lang/CharSequence;[C)Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_22
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_22

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16

    :cond_23
    const-string v0, "bench"

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    goto/16 :goto_19

    :cond_24
    const-string v0, "deadlift"

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_25

    goto/16 :goto_19

    :cond_25
    const-string v0, "squat"

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    const-string v3, "front"

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_26

    goto :goto_19

    :cond_26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :cond_27
    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_29

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    if-eqz v4, :cond_28

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_28
    move-object v6, v5

    check-cast v6, Ljava/lang/String;

    sget-object v7, LT2/J;->a:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_27

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    goto :goto_17

    :cond_29
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2a

    goto :goto_18

    :cond_2a
    move-object v2, v0

    :goto_18
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x1

    if-le v0, v3, :cond_2b

    const/4 v6, 0x0

    const/16 v8, 0x3e

    const-string v4, " "

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Ly4/l;->w(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0xd

    if-le v0, v3, :cond_2b

    const/4 v0, 0x1

    invoke-static {v0, v2}, Ly4/l;->p(ILjava/util/List;)Ljava/util/List;

    move-result-object v2

    goto :goto_18

    :cond_2b
    const/4 v6, 0x0

    const/16 v8, 0x3e

    const-string v4, " "

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Ly4/l;->w(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LK4/c;I)Ljava/lang/String;

    move-result-object v0

    :goto_19
    move-object/from16 v21, v0

    goto :goto_1a

    :cond_2c
    move-object/from16 v21, v16

    :goto_1a
    iget-object v0, v1, LP2/b;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LP2/j0;

    if-eqz v0, :cond_2d

    iget-wide v2, v0, LP2/j0;->a:J

    invoke-static {v2, v3}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, LP2/j0;->e:LY2/f;

    invoke-static {v3, v2}, LP2/i0;->i(LY2/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v23, v2

    goto :goto_1b

    :cond_2d
    move-object/from16 v23, v16

    :goto_1b
    invoke-virtual/range {p3 .. p3}, LJ2/g;->b()Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2e
    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lx4/f;

    iget-object v5, v5, Lx4/f;->I:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_2e

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_2f
    const/16 v2, 0x28

    invoke-static {v2, v3}, Ly4/l;->K(ILjava/util/List;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v2, v4}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lx4/f;

    new-instance v5, LT2/O;

    iget-object v6, v4, Lx4/f;->I:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    iget-object v4, v4, Lx4/f;->J:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-direct {v5, v6, v7, v4}, LT2/O;-><init>(JF)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_30
    iget-object v1, v1, LP2/b;->b:Ljava/util/ArrayList;

    const-wide v4, 0x120642000L

    sub-long/2addr v14, v4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_32

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, LP2/F;

    iget-object v5, v5, LP2/F;->c:Ljava/util/List;

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v5, v7}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_31

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LP2/I;

    iget-wide v7, v7, LP2/I;->a:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_31
    invoke-static {v2, v6}, Ly4/q;->m(Ljava/util/ArrayList;Ljava/util/List;)V

    goto :goto_1e

    :cond_32
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_33
    :goto_20
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_34

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v6

    cmp-long v6, v6, v14

    if-ltz v6, :cond_33

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_34
    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2, v4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v2}, Ly4/l;->M(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Ly4/l;->H(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Ly4/m;->k(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    if-eqz v5, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_22
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_38

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LP2/F;

    iget-object v9, v9, LP2/F;->c:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v13

    invoke-interface {v9, v13}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v9

    :cond_35
    invoke-interface {v9}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v13

    if-eqz v13, :cond_36

    invoke-interface {v9}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, LP2/I;

    iget-wide v14, v14, LP2/I;->a:J

    cmp-long v14, v14, v11

    if-gtz v14, :cond_35

    goto :goto_23

    :cond_36
    move-object/from16 v13, v16

    :goto_23
    check-cast v13, LP2/I;

    if-eqz v13, :cond_37

    iget v9, v13, LP2/I;->c:F

    goto :goto_24

    :cond_37
    move v9, v6

    :goto_24
    float-to-double v13, v9

    add-double/2addr v7, v13

    goto :goto_22

    :cond_38
    double-to-float v5, v7

    new-instance v6, LT2/O;

    invoke-direct {v6, v11, v12, v5}, LT2/O;-><init>(JF)V

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_39
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3a

    move-object/from16 v27, v16

    goto :goto_27

    :cond_3a
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LP2/F;

    iget-object v2, v2, LP2/F;->c:Ljava/util/List;

    invoke-static {v2}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LP2/I;

    if-eqz v2, :cond_3b

    iget v2, v2, LP2/I;->c:F

    goto :goto_26

    :cond_3b
    move v2, v6

    :goto_26
    float-to-double v11, v2

    add-double/2addr v7, v11

    goto :goto_25

    :cond_3c
    double-to-float v1, v7

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    move-object/from16 v27, v1

    :goto_27
    new-instance v1, LT2/u;

    move-object/from16 v2, v31

    const/4 v5, 0x0

    invoke-interface {v10, v2, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v18

    invoke-virtual/range {p3 .. p3}, LJ2/g;->e()F

    move-result v25

    move-object/from16 v16, v1

    move-object/from16 v24, v0

    move-object/from16 v26, v3

    move-object/from16 v28, v4

    invoke-direct/range {v16 .. v29}, LT2/u;-><init>(IIILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;LP2/j0;FLjava/util/ArrayList;Ljava/lang/Float;Ljava/util/ArrayList;I)V

    return-object v1
.end method
