.class public abstract LT2/s;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final b:J

.field public static final synthetic c:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide v0, 0xff0e0e0fL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LT2/s;->a:J

    const-wide v0, 0xff1c1c1eL

    invoke-static {v0, v1}, LO0/q;->d(J)J

    move-result-wide v0

    sput-wide v0, LT2/s;->b:J

    return-void
.end method

.method public static final a(ZLT2/b;LT2/L;LK4/f;LK4/a;LK4/a;LK4/a;Lv0/r;I)V
    .locals 68

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move-object/from16 v14, p7

    move/from16 v15, p8

    const/16 v37, 0xe

    const/16 v12, 0x30

    const/4 v5, 0x1

    const-string v1, "data"

    invoke-static {v7, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onSave"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onDelete"

    invoke-static {v9, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onRequestClose"

    invoke-static {v10, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "onClosed"

    invoke-static {v11, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v1, -0x214dfa0b

    invoke-virtual {v14, v1}, Lv0/r;->b0(I)Lv0/r;

    const/4 v3, 0x6

    and-int/lit8 v1, v15, 0x6

    if-nez v1, :cond_1

    move/from16 v1, p0

    invoke-virtual {v14, v1}, Lv0/r;->g(Z)Z

    move-result v16

    if-eqz v16, :cond_0

    const/16 v16, 0x4

    goto :goto_0

    :cond_0
    const/16 v16, 0x2

    :goto_0
    or-int v16, v15, v16

    goto :goto_1

    :cond_1
    move/from16 v1, p0

    move/from16 v16, v15

    :goto_1
    and-int/lit8 v17, v15, 0x30

    if-nez v17, :cond_3

    invoke-virtual {v14, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_2

    const/16 v17, 0x20

    goto :goto_2

    :cond_2
    const/16 v17, 0x10

    :goto_2
    or-int v16, v16, v17

    :cond_3
    and-int/lit16 v3, v15, 0x180

    if-nez v3, :cond_5

    invoke-virtual {v14, v7}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/16 v3, 0x100

    goto :goto_3

    :cond_4
    const/16 v3, 0x80

    :goto_3
    or-int v16, v16, v3

    :cond_5
    and-int/lit16 v3, v15, 0xc00

    if-nez v3, :cond_7

    invoke-virtual {v14, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/16 v3, 0x800

    goto :goto_4

    :cond_6
    const/16 v3, 0x400

    :goto_4
    or-int v16, v16, v3

    :cond_7
    and-int/lit16 v3, v15, 0x6000

    if-nez v3, :cond_9

    invoke-virtual {v14, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    const/16 v3, 0x4000

    goto :goto_5

    :cond_8
    const/16 v3, 0x2000

    :goto_5
    or-int v16, v16, v3

    :cond_9
    const/high16 v3, 0x30000

    and-int/2addr v3, v15

    if-nez v3, :cond_b

    invoke-virtual {v14, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/high16 v3, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v3, 0x10000

    :goto_6
    or-int v16, v16, v3

    :cond_b
    const/high16 v3, 0x180000

    and-int/2addr v3, v15

    if-nez v3, :cond_d

    invoke-virtual {v14, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    const/high16 v3, 0x100000

    goto :goto_7

    :cond_c
    const/high16 v3, 0x80000

    :goto_7
    or-int v16, v16, v3

    :cond_d
    move/from16 v3, v16

    const v16, 0x92493

    and-int v2, v3, v16

    const v12, 0x92492

    if-eq v2, v12, :cond_e

    move v2, v5

    goto :goto_8

    :cond_e
    const/4 v2, 0x0

    :goto_8
    and-int/lit8 v12, v3, 0x1

    invoke-virtual {v14, v12, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_4f

    invoke-static/range {p7 .. p7}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    sget-object v5, Lv0/n;->a:Lv0/U;

    if-ne v2, v5, :cond_f

    invoke-static/range {p7 .. p7}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v2

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v2, LU4/w;

    sget-object v16, LY/q0;->u:Ljava/util/WeakHashMap;

    invoke-static/range {p7 .. p7}, LY/b;->e(Lv0/r;)LY/q0;

    move-result-object v13

    iget-object v13, v13, LY/q0;->e:LY/a;

    invoke-static {v13, v14}, LY/c;->e(LY/a;Lv0/r;)LY/S;

    move-result-object v13

    invoke-virtual {v13}, LY/S;->c()F

    move-result v13

    invoke-virtual {v14, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v16

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-nez v16, :cond_10

    if-ne v0, v5, :cond_13

    :cond_10
    const-string v0, "Deadlift"

    const-string v4, "Squat"

    const-string v1, "Bench press"

    filled-new-array {v4, v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, LP3/v5;->e([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iget-object v1, v7, LT2/L;->b:Ljava/util/List;

    invoke-static {v0, v1}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v16, v8

    check-cast v16, Ljava/lang/String;

    invoke-static/range {v16 .. v16}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v16

    move-object/from16 v18, v0

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v11, "toLowerCase(...)"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_11
    move-object/from16 v8, p3

    move-object/from16 v11, p6

    move-object/from16 v0, v18

    goto :goto_9

    :cond_12
    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, v4

    :cond_13
    move-object v8, v0

    check-cast v8, Ljava/util/List;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_16

    if-eqz v6, :cond_14

    iget-object v0, v6, LT2/b;->b:Ljava/lang/String;

    if-nez v0, :cond_15

    :cond_14
    invoke-static {v8}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_15
    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_16
    move-object v11, v0

    check-cast v11, Lv0/Y;

    invoke-interface {v11}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v7, v0}, LT2/L;->a(Ljava/lang/String;)F

    move-result v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v5, :cond_18

    if-eqz v6, :cond_17

    iget v0, v6, LT2/b;->d:F

    goto :goto_a

    :cond_17
    const/high16 v0, 0x40a00000    # 5.0f

    add-float/2addr v0, v4

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v0, v1}, LO3/y3;->a(FF)F

    move-result v0

    :goto_a
    new-instance v1, Lv0/c0;

    invoke-direct {v1, v0}, Lv0/c0;-><init>(F)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v0, v1

    :cond_18
    move-object v1, v0

    check-cast v1, Lv0/c0;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v29, v1

    const/4 v1, 0x0

    if-ne v0, v5, :cond_19

    invoke-static {v1}, LR/d;->a(F)LR/c;

    move-result-object v0

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    check-cast v0, LR/c;

    move/from16 v30, v4

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v5, :cond_1a

    invoke-static {v1}, LR/d;->a(F)LR/c;

    move-result-object v4

    invoke-virtual {v14, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v4, LR/c;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_1b

    new-instance v1, Lv0/d0;

    const/4 v7, 0x0

    invoke-direct {v1, v7}, Lv0/d0;-><init>(I)V

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object v7, v1

    check-cast v7, Lv0/d0;

    invoke-static/range {p6 .. p7}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v1

    invoke-static/range {p0 .. p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    and-int/lit8 v9, v3, 0xe

    move-object/from16 v39, v11

    const/4 v11, 0x4

    if-ne v9, v11, :cond_1c

    const/4 v9, 0x1

    goto :goto_b

    :cond_1c
    const/4 v9, 0x0

    :goto_b
    invoke-virtual {v14, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v9, v11

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v9, v11

    invoke-virtual {v14, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v9, v11

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v9, :cond_1d

    if-ne v11, v5, :cond_1e

    :cond_1d
    new-instance v11, LT2/l;

    const/16 v21, 0x0

    move-object/from16 v16, v11

    move/from16 v17, p0

    move-object/from16 v18, v0

    move-object/from16 v19, v4

    move-object/from16 v20, v1

    invoke-direct/range {v16 .. v21}, LT2/l;-><init>(ZLR/c;LR/c;Lv0/Y;LB4/d;)V

    invoke-virtual {v14, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1e
    check-cast v11, LK4/e;

    invoke-static {v11, v15, v14}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v14, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    or-int/2addr v1, v9

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v1, :cond_1f

    if-ne v9, v5, :cond_20

    :cond_1f
    new-instance v9, LL2/n;

    const/16 v1, 0xd

    invoke-direct {v9, v2, v1, v4}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v14, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v9, LK4/c;

    invoke-static {v9, v14}, LV/V;->b(LK4/c;Lv0/r;)LV/a0;

    move-result-object v41

    sget-object v9, LH0/n;->a:LH0/n;

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v14, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v2, v11

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v2, :cond_21

    if-ne v11, v5, :cond_22

    :cond_21
    new-instance v11, LT2/h;

    const/4 v2, 0x0

    invoke-direct {v11, v4, v0, v7, v2}, LT2/h;-><init>(LR/c;LR/c;Lv0/d0;I)V

    invoke-virtual {v14, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    check-cast v11, LK4/c;

    invoke-static {v1, v11}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v2

    move-object v15, v12

    sget-wide v11, LO0/u;->b:J

    move-object/from16 v16, v15

    const v15, 0x3f0ccccd    # 0.55f

    move-object/from16 v17, v7

    invoke-static {v11, v12, v15}, LO0/u;->b(JF)J

    move-result-wide v6

    sget-object v15, LO0/q;->a:LO0/L;

    invoke-static {v2, v6, v7, v15}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v6, Lx4/n;->a:Lx4/n;

    const/high16 v7, 0x70000

    and-int/2addr v7, v3

    move/from16 v18, v3

    const/high16 v3, 0x20000

    move-wide/from16 v50, v11

    if-ne v7, v3, :cond_23

    const/4 v3, 0x1

    goto :goto_c

    :cond_23
    const/4 v3, 0x0

    :goto_c
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v11

    if-nez v3, :cond_25

    if-ne v11, v5, :cond_24

    goto :goto_d

    :cond_24
    const/4 v3, 0x0

    goto :goto_e

    :cond_25
    :goto_d
    new-instance v11, LT2/m;

    const/4 v3, 0x0

    invoke-direct {v11, v10, v3}, LT2/m;-><init>(LK4/a;I)V

    invoke-virtual {v14, v11}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_e
    check-cast v11, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v2, v6, v11}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v2

    sget-object v11, LH0/c;->I:LH0/h;

    invoke-static {v11, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v11

    move/from16 v19, v13

    iget-wide v12, v14, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v2, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v10, v14, Lv0/r;->S:Z

    if-eqz v10, :cond_26

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_f

    :cond_26
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_f
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v11, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v11, Lg1/j;->e:Lg1/h;

    invoke-static {v11, v12, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    move-object/from16 v52, v8

    iget-boolean v8, v14, Lv0/r;->S:Z

    if-nez v8, :cond_27

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    move/from16 v20, v7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v8, v7}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_28

    goto :goto_10

    :cond_27
    move/from16 v20, v7

    :goto_10
    invoke-static {v3, v14, v3, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_28
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v2, 0x1

    invoke-virtual {v14, v2}, Lv0/r;->p(Z)V

    sget-object v2, LH0/c;->P:LH0/h;

    const/4 v8, 0x0

    invoke-static {v2, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    move-object/from16 v53, v9

    iget-wide v8, v14, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v1, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v9, v14, Lv0/r;->S:Z

    if-eqz v9, :cond_29

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_11

    :cond_29
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_11
    invoke-static {v10, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v8, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_2a

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v2, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2b

    :cond_2a
    invoke-static {v3, v14, v3, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2b
    invoke-static {v7, v1, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v8, 0x3f800000    # 1.0f

    move-object/from16 v9, v53

    invoke-static {v9, v8}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v5, :cond_2c

    new-instance v2, LP2/l;

    move-object/from16 v3, v17

    const/4 v8, 0x2

    invoke-direct {v2, v3, v8}, LP2/l;-><init>(Lv0/d0;I)V

    invoke-virtual {v14, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_12

    :cond_2c
    move-object/from16 v3, v17

    :goto_12
    check-cast v2, LK4/c;

    invoke-static {v1, v2}, Landroidx/compose/ui/layout/a;->d(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    invoke-virtual {v14, v0}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v2, v8

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v2, :cond_2e

    if-ne v8, v5, :cond_2d

    goto :goto_13

    :cond_2d
    const/4 v2, 0x1

    goto :goto_14

    :cond_2e
    :goto_13
    new-instance v8, LT2/h;

    const/4 v2, 0x1

    invoke-direct {v8, v0, v4, v3, v2}, LT2/h;-><init>(LR/c;LR/c;Lv0/d0;I)V

    invoke-virtual {v14, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_14
    check-cast v8, LK4/c;

    invoke-static {v1, v8}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v0

    const/16 v1, 0x28

    int-to-float v8, v1

    const/16 v1, 0xc

    const/4 v2, 0x0

    invoke-static {v8, v8, v2, v2, v1}, Le0/g;->c(FFFFI)Le0/f;

    move-result-object v2

    invoke-static {v0, v2}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v1, LT2/s;->a:J

    invoke-static {v0, v1, v2, v15}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v5, :cond_2f

    sget-object v1, LT2/n;->a:LT2/n;

    invoke-virtual {v14, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2f
    check-cast v1, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v0, v6, v1}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v40

    sget-object v42, LV/v0;->I:LV/v0;

    invoke-virtual {v14, v4}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v0

    move-object/from16 v6, v16

    invoke-virtual {v14, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    move/from16 v2, v20

    const/high16 v1, 0x20000

    if-ne v2, v1, :cond_30

    const/4 v1, 0x1

    goto :goto_15

    :cond_30
    const/4 v1, 0x0

    :goto_15
    or-int/2addr v0, v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_32

    if-ne v1, v5, :cond_31

    goto :goto_16

    :cond_31
    move-object/from16 v59, v5

    move-object/from16 v57, v6

    move/from16 v56, v18

    move-object/from16 v54, v29

    move/from16 v58, v30

    const/4 v6, 0x0

    goto :goto_17

    :cond_32
    :goto_16
    new-instance v2, LT2/o;

    const/16 v16, 0x0

    const/16 v1, 0x800

    move-object v0, v2

    move-object/from16 v54, v29

    move-object v1, v4

    move-object/from16 v55, v2

    const/16 v4, 0x4000

    const/16 v17, 0x1

    move-object v2, v6

    move/from16 v56, v18

    move-object/from16 v18, v3

    move-object/from16 v3, p5

    move-object/from16 v57, v6

    move/from16 v58, v30

    const/4 v6, 0x0

    move-object/from16 v4, v18

    move-object/from16 v59, v5

    move-object/from16 v5, v16

    invoke-direct/range {v0 .. v5}, LT2/o;-><init>(LR/c;LL2/j;LK4/a;Lv0/d0;LB4/d;)V

    move-object/from16 v0, v55

    invoke-virtual {v14, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v0

    :goto_17
    move-object/from16 v47, v1

    check-cast v47, LK4/f;

    const/16 v46, 0x0

    const/16 v48, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v49, 0xbc

    invoke-static/range {v40 .. v49}, LV/V;->a(LH0/q;LV/a0;LV/v0;ZLW/i;ZLK4/f;LK4/f;ZI)LH0/q;

    move-result-object v0

    const/16 v1, 0x14

    int-to-float v1, v1

    const/16 v2, 0xc

    int-to-float v5, v2

    const/16 v2, 0x18

    int-to-float v4, v2

    new-instance v2, LD1/f;

    invoke-direct {v2, v4}, LD1/f;-><init>(F)V

    const/16 v3, 0x8

    int-to-float v3, v3

    add-float v6, v19, v3

    move/from16 v41, v4

    new-instance v4, LD1/f;

    invoke-direct {v4, v6}, LD1/f;-><init>(F)V

    invoke-static {v2, v4}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, LD1/f;

    iget v2, v2, LD1/f;->I:F

    invoke-static {v0, v1, v5, v1, v2}, Landroidx/compose/foundation/layout/b;->k(LH0/q;FFFF)LH0/q;

    move-result-object v0

    sget-object v6, LH0/c;->V:LH0/f;

    sget-object v4, LY/i;->c:LY/d;

    const/16 v1, 0x30

    invoke-static {v4, v6, v14, v1}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v2

    move-object/from16 v16, v2

    iget-wide v1, v14, Lv0/r;->T:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v2

    invoke-static {v0, v14}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    move-object/from16 v42, v4

    iget-boolean v4, v14, Lv0/r;->S:Z

    if-eqz v4, :cond_33

    invoke-virtual {v14, v13}, Lv0/r;->k(LK4/a;)V

    :goto_18
    move-object/from16 v4, v16

    goto :goto_19

    :cond_33
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    goto :goto_18

    :goto_19
    invoke-static {v10, v4, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v2, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v14, Lv0/r;->S:Z

    if-nez v2, :cond_34

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_35

    :cond_34
    invoke-static {v1, v14, v1, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_35
    invoke-static {v7, v0, v14}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v0, 0x5

    int-to-float v0, v0

    invoke-static {v9, v8, v0}, Landroidx/compose/foundation/layout/c;->m(LH0/q;FF)LH0/q;

    move-result-object v0

    sget-object v1, Le0/g;->a:Le0/f;

    invoke-static {v0, v1}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v1, LO0/u;->c:J

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-static {v1, v2, v4}, LO0/u;->b(JF)J

    move-result-wide v1

    invoke-static {v0, v1, v2, v15}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v14, v1}, LY/l;->a(LH0/q;Lv0/r;I)V

    const/16 v0, 0x16

    int-to-float v0, v0

    invoke-static {v9, v0}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v0

    invoke-static {v0, v14}, LY/c;->d(LH0/q;Lv0/r;)V

    if-nez p1, :cond_36

    const-string v0, "new goal"

    goto :goto_1a

    :cond_36
    const-string v0, "edit goal"

    :goto_1a
    sget-object v1, LO2/b;->b:Lr1/N;

    sget-wide v43, LO2/a;->i:J

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v9, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v4

    const/16 v31, 0x0

    const/16 v34, 0x1b0

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/high16 v35, 0x180000

    const v36, 0xfff8

    move-object v8, v12

    move-wide/from16 v45, v50

    move-object/from16 v2, v57

    move-object v12, v0

    move/from16 v38, v5

    move-object v0, v13

    const/16 v5, 0x12

    move-object v13, v4

    move-object v4, v14

    move-object/from16 v60, v15

    move-wide/from16 v14, v43

    move-object/from16 v32, v1

    move-object/from16 v33, p7

    invoke-static/range {v12 .. v36}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    int-to-float v1, v5

    invoke-static {v9, v1}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v4}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v9, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v12

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v13

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v14

    new-instance v15, LR2/z;

    const/16 v16, 0x1

    move-object v1, v0

    move-object v0, v15

    move-object/from16 v61, v1

    move-object/from16 v1, v52

    move-object/from16 v62, v2

    move-object/from16 v2, p2

    move/from16 v43, v3

    move-object/from16 v3, v39

    move-object/from16 v21, v6

    move/from16 v63, v41

    move-object/from16 v64, v42

    move-object v6, v4

    move-object/from16 v4, v54

    move/from16 v65, v38

    move/from16 v5, v16

    invoke-direct/range {v0 .. v5}, LR2/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lv0/Y;Lv0/Y;I)V

    const v0, -0x7ceaba23

    invoke-static {v0, v15, v6}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v18

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v15, 0x0

    const v20, 0x1801b6

    move-object/from16 v19, p7

    invoke-static/range {v12 .. v20}, LY/c;->b(LH0/q;LY/f;LY/h;LH0/g;IILD0/g;Lv0/r;I)V

    const/16 v0, 0x1c

    int-to-float v0, v0

    invoke-static {v9, v0}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v6}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v9, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    sget-object v1, LH0/c;->S:LH0/g;

    sget-object v3, LY/i;->e:LY/e;

    const/16 v4, 0x36

    invoke-static {v3, v1, v6, v4}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v3, v6, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v2, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v5, v6, Lv0/r;->S:Z

    if-eqz v5, :cond_37

    move-object/from16 v5, v61

    invoke-virtual {v6, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1b

    :cond_37
    move-object/from16 v5, v61

    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_1b
    invoke-static {v10, v1, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v4, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v6, Lv0/r;->S:Z

    if-nez v1, :cond_38

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    :cond_38
    invoke-static {v3, v6, v3, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_39
    invoke-static {v7, v2, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v1, v62

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v4, v59

    if-nez v2, :cond_3b

    if-ne v3, v4, :cond_3a

    goto :goto_1c

    :cond_3a
    move-object/from16 v2, v54

    const/4 v15, 0x1

    goto :goto_1d

    :cond_3b
    :goto_1c
    new-instance v3, LT2/c;

    move-object/from16 v2, v54

    const/4 v15, 0x1

    invoke-direct {v3, v1, v2, v15}, LT2/c;-><init>(LL2/j;Lv0/c0;I)V

    invoke-virtual {v6, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1d
    check-cast v3, LK4/a;

    const-string v12, "\u2212"

    const/4 v14, 0x6

    invoke-static {v12, v3, v6, v14}, LT2/s;->c(Ljava/lang/String;LK4/a;Lv0/r;I)V

    move-object/from16 v3, v21

    move-object/from16 v12, v64

    const/16 v13, 0x30

    invoke-static {v12, v3, v6, v13}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v3

    iget-wide v12, v6, Lv0/r;->T:J

    invoke-static {v12, v13}, Ljava/lang/Long;->hashCode(J)I

    move-result v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v13

    invoke-static {v9, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v14

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v15, v6, Lv0/r;->S:Z

    if-eqz v15, :cond_3c

    invoke-virtual {v6, v5}, Lv0/r;->k(LK4/a;)V

    goto :goto_1e

    :cond_3c
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_1e
    invoke-static {v10, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v13, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v3, v6, Lv0/r;->S:Z

    if-nez v3, :cond_3d

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v3, v13}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3e

    :cond_3d
    invoke-static {v12, v6, v12, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_3e
    invoke-static {v7, v14, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v4, :cond_3f

    new-instance v3, LR/F0;

    const/16 v13, 0x11

    invoke-direct {v3, v13}, LR/F0;-><init>(I)V

    invoke-virtual {v6, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3f
    move-object v14, v3

    check-cast v14, LK4/c;

    sget-object v18, LT2/a;->a:LD0/g;

    const-string v16, "goalTarget"

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const v20, 0x186180

    const/16 v21, 0x2a

    const/4 v3, 0x6

    const/4 v3, 0x1

    move-object/from16 v19, p7

    invoke-static/range {v12 .. v21}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-static/range {v58 .. v58}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v4, :cond_40

    new-instance v13, LR/F0;

    const/16 v14, 0x12

    invoke-direct {v13, v14}, LR/F0;-><init>(I)V

    invoke-virtual {v6, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_40
    move-object v14, v13

    check-cast v14, LK4/c;

    sget-object v18, LT2/a;->b:LD0/g;

    const-string v16, "goalBest"

    const/16 v17, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const v20, 0x186180

    const/16 v21, 0x2a

    move-object/from16 v19, p7

    invoke-static/range {v12 .. v21}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    invoke-virtual {v6, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v13

    if-nez v12, :cond_41

    if-ne v13, v4, :cond_42

    :cond_41
    new-instance v13, LT2/c;

    const/4 v12, 0x0

    invoke-direct {v13, v1, v2, v12}, LT2/c;-><init>(LL2/j;Lv0/c0;I)V

    invoke-virtual {v6, v13}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_42
    check-cast v13, LK4/a;

    const-string v1, "+"

    const/4 v12, 0x6

    invoke-static {v1, v13, v6, v12}, LT2/s;->c(Ljava/lang/String;LK4/a;Lv0/r;I)V

    invoke-virtual {v6, v3}, Lv0/r;->p(Z)V

    invoke-static {v9, v0}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v6}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v9, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v1

    const/16 v13, 0x37

    int-to-float v13, v13

    invoke-static {v1, v13}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v0}, Le0/g;->b(F)Le0/f;

    move-result-object v0

    invoke-static {v1, v0}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v0

    sget-wide v13, LO2/a;->g:J

    move-object/from16 v1, v60

    invoke-static {v0, v13, v14, v1}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v13

    sget-object v14, LL2/g;->J:LL2/g;

    move/from16 v15, v56

    and-int/lit16 v0, v15, 0x1c00

    const/16 v1, 0x800

    if-ne v0, v1, :cond_43

    move v0, v3

    goto :goto_1f

    :cond_43
    const/4 v0, 0x0

    :goto_1f
    and-int/lit8 v1, v15, 0x70

    const/16 v3, 0x20

    if-ne v1, v3, :cond_44

    const/4 v1, 0x1

    goto :goto_20

    :cond_44
    const/4 v1, 0x0

    :goto_20
    or-int/2addr v0, v1

    move/from16 v3, v58

    invoke-virtual {v6, v3}, Lv0/r;->c(F)Z

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_46

    if-ne v1, v4, :cond_45

    goto :goto_21

    :cond_45
    move-object/from16 v66, v4

    move-object/from16 v67, v5

    move-object/from16 v53, v9

    const/4 v9, 0x1

    goto :goto_22

    :cond_46
    :goto_21
    new-instance v1, LT2/d;

    move-object v0, v1

    move-object v12, v1

    move-object/from16 v1, p3

    move-object/from16 v16, v2

    move-object/from16 v2, p1

    move-object/from16 v53, v9

    const/4 v9, 0x1

    move-object/from16 v66, v4

    move-object/from16 v4, v39

    move-object/from16 v67, v5

    move-object/from16 v5, v16

    invoke-direct/range {v0 .. v5}, LT2/d;-><init>(LK4/f;LT2/b;FLv0/Y;Lv0/c0;)V

    invoke-virtual {v6, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v12

    :goto_22
    check-cast v1, LK4/a;

    const/4 v0, 0x0

    invoke-static {v13, v0, v14, v1, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    sget-object v2, LH0/c;->M:LH0/h;

    invoke-static {v2, v0}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v2

    iget-wide v3, v6, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    invoke-virtual/range {p7 .. p7}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v1, v6}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual/range {p7 .. p7}, Lv0/r;->d0()V

    iget-boolean v4, v6, Lv0/r;->S:Z

    if-eqz v4, :cond_47

    move-object/from16 v4, v67

    invoke-virtual {v6, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_23

    :cond_47
    invoke-virtual/range {p7 .. p7}, Lv0/r;->n0()V

    :goto_23
    invoke-static {v10, v2, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v11, v3, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v6, Lv0/r;->S:Z

    if-nez v2, :cond_48

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_49

    :cond_48
    invoke-static {v0, v6, v0, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_49
    invoke-static {v7, v1, v6}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    if-nez p1, :cond_4a

    const-string v0, "add goal"

    :goto_24
    move-object v12, v0

    goto :goto_25

    :cond_4a
    const-string v0, "save"

    goto :goto_24

    :goto_25
    const/16 v0, 0xf

    invoke-static {v0}, LO3/D;->b(I)J

    move-result-wide v16

    const/16 v32, 0x0

    const/16 v34, 0xd80

    const/4 v13, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v35, 0x0

    const v36, 0x1fff2

    move-object v1, v14

    move v0, v15

    move-wide/from16 v14, v45

    move-object/from16 v33, p7

    invoke-static/range {v12 .. v36}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    invoke-virtual {v6, v9}, Lv0/r;->p(Z)V

    if-eqz p1, :cond_4e

    const v2, 0x3bb0db94

    invoke-virtual {v6, v2}, Lv0/r;->Z(I)V

    invoke-static/range {v37 .. v37}, LO3/D;->b(I)J

    move-result-wide v2

    const-wide v4, 0xffff453aL

    invoke-static {v4, v5}, LO0/q;->d(J)J

    move-result-wide v4

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/4 v15, 0x0

    const/16 v19, 0xd

    move-object/from16 v14, v53

    move/from16 v16, v43

    invoke-static/range {v14 .. v19}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v7

    const v8, 0xe000

    and-int/2addr v0, v8

    const/16 v8, 0x4000

    if-ne v0, v8, :cond_4b

    move v0, v9

    goto :goto_26

    :cond_4b
    const/4 v0, 0x0

    :goto_26
    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v0, :cond_4d

    move-object/from16 v0, v66

    if-ne v8, v0, :cond_4c

    goto :goto_27

    :cond_4c
    move-object/from16 v10, p4

    goto :goto_28

    :cond_4d
    :goto_27
    new-instance v8, LM2/f;

    move-object/from16 v10, p4

    const/4 v0, 0x6

    invoke-direct {v8, v10, v0}, LM2/f;-><init>(LK4/a;I)V

    invoke-virtual {v6, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_28
    check-cast v8, LK4/a;

    const/4 v0, 0x0

    invoke-static {v7, v0, v1, v8, v9}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v1

    move/from16 v7, v63

    move/from16 v0, v65

    invoke-static {v1, v7, v0}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v13

    invoke-static {}, LC1/k;->a()LC1/k;

    move-result-object v24

    const/16 v32, 0x0

    const/16 v34, 0xd86

    const-string v12, "delete goal"

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x0

    const/16 v23, 0x0

    const-wide/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v35, 0x0

    const v36, 0x1fdf0

    move-wide v14, v4

    move-wide/from16 v16, v2

    move-object/from16 v33, p7

    invoke-static/range {v12 .. v36}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v0, 0x0

    :goto_29
    invoke-virtual {v6, v0}, Lv0/r;->p(Z)V

    goto :goto_2a

    :cond_4e
    move-object/from16 v10, p4

    const/4 v0, 0x0

    const v1, 0x3af765a0

    invoke-virtual {v6, v1}, Lv0/r;->Z(I)V

    goto :goto_29

    :goto_2a
    invoke-virtual {v6, v9}, Lv0/r;->p(Z)V

    invoke-virtual {v6, v9}, Lv0/r;->p(Z)V

    goto :goto_2b

    :cond_4f
    move-object v10, v9

    move-object v6, v14

    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    :goto_2b
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v9

    if-eqz v9, :cond_50

    new-instance v11, LT2/g;

    move-object v0, v11

    move/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, LT2/g;-><init>(ZLT2/b;LT2/L;LK4/f;LK4/a;LK4/a;LK4/a;I)V

    iput-object v11, v9, Lv0/p0;->d:LK4/e;

    :cond_50
    return-void
.end method

.method public static final b(LL2/j;Lv0/c0;F)V
    .locals 3

    sget-object v0, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v0

    const/high16 v1, 0x40200000    # 2.5f

    if-eqz v0, :cond_0

    const/high16 v0, 0x40a00000    # 5.0f

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p1}, Lv0/c0;->h()F

    move-result v2

    invoke-static {v2}, LJ2/e;->a(F)F

    move-result v2

    mul-float/2addr p2, v0

    add-float/2addr p2, v2

    invoke-static {p2}, LJ2/e;->g(F)F

    move-result p2

    const/high16 v0, 0x43fa0000    # 500.0f

    invoke-static {p2, v1, v0}, LO3/y3;->d(FFF)F

    move-result p2

    invoke-virtual {p1, p2}, Lv0/c0;->i(F)V

    invoke-virtual {p0}, LL2/j;->d()V

    return-void
.end method

.method public static final c(Ljava/lang/String;LK4/a;Lv0/r;I)V
    .locals 29

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    const-string v0, "onStep"

    invoke-static {v5, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, -0x6d91363d

    invoke-virtual {v2, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v3, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v2, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    or-int/2addr v0, v3

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    and-int/lit8 v6, v3, 0x30

    if-nez v6, :cond_3

    invoke-virtual {v2, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    const/16 v6, 0x20

    goto :goto_2

    :cond_2
    const/16 v6, 0x10

    :goto_2
    or-int/2addr v0, v6

    :cond_3
    and-int/lit8 v6, v0, 0x13

    const/16 v7, 0x12

    const/4 v12, 0x0

    if-eq v6, v7, :cond_4

    const/4 v6, 0x1

    goto :goto_3

    :cond_4
    move v6, v12

    :goto_3
    and-int/lit8 v7, v0, 0x1

    invoke-virtual {v2, v7, v6}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    sget-object v13, Lv0/n;->a:Lv0/U;

    if-ne v6, v13, :cond_5

    invoke-static/range {p2 .. p2}, Lv0/b;->k(Lv0/r;)LU4/w;

    move-result-object v6

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    move-object v14, v6

    check-cast v14, LU4/w;

    invoke-static/range {p1 .. p2}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v13, :cond_6

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v6}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v6

    invoke-virtual {v2, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v10, v6

    check-cast v10, Lv0/Y;

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_7

    const v6, 0x3f6147ae    # 0.88f

    goto :goto_4

    :cond_7
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_4
    const v7, 0x3f0ccccd    # 0.55f

    const/high16 v8, 0x44160000    # 600.0f

    const/4 v9, 0x0

    invoke-static {v7, v8, v9, v1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v1

    const/16 v7, 0xc30

    const-string v8, "stepScale"

    invoke-static {v6, v1, v8, v2, v7}, LR/g;->b(FLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v1

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Boolean;

    invoke-virtual {v6}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v6

    if-eqz v6, :cond_8

    const-wide v6, 0xff2c2c2eL

    invoke-static {v6, v7}, LO0/q;->d(J)J

    move-result-wide v6

    goto :goto_5

    :cond_8
    sget-wide v6, LT2/s;->b:J

    :goto_5
    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_9

    const/16 v8, 0x28

    goto :goto_6

    :cond_9
    const/16 v8, 0xdc

    :goto_6
    const/4 v15, 0x6

    invoke-static {v8, v12, v9, v15}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v8

    const/16 v15, 0x180

    const-string v9, "stepBg"

    move-object v12, v10

    move-object/from16 v10, p2

    move-object v3, v11

    move v11, v15

    invoke-static/range {v6 .. v11}, LQ/Y;->a(JLR/z;Ljava/lang/String;Lv0/r;I)Lv0/T0;

    move-result-object v6

    sget-object v7, LH0/n;->a:LH0/n;

    const/16 v8, 0x40

    int-to-float v8, v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->l(LH0/q;F)LH0/q;

    move-result-object v7

    invoke-virtual {v2, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_a

    if-ne v9, v13, :cond_b

    :cond_a
    new-instance v9, LM2/M;

    const/4 v8, 0x2

    invoke-direct {v9, v1, v8}, LM2/M;-><init>(Lv0/T0;I)V

    invoke-virtual {v2, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v9, LK4/c;

    invoke-static {v7, v9}, Landroidx/compose/ui/graphics/a;->a(LH0/q;LK4/c;)LH0/q;

    move-result-object v1

    sget-object v7, Le0/g;->a:Le0/f;

    invoke-static {v1, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v1

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LO0/u;

    iget-wide v6, v6, LO0/u;->a:J

    sget-object v8, LO0/q;->a:LO0/L;

    invoke-static {v1, v6, v7, v8}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v1

    sget-object v6, Lx4/n;->a:Lx4/n;

    invoke-virtual {v2, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    invoke-virtual {v2, v14}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v8

    or-int/2addr v7, v8

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v7, :cond_c

    if-ne v8, v13, :cond_d

    :cond_c
    new-instance v8, LM2/Z;

    const/4 v7, 0x2

    invoke-direct {v8, v14, v12, v3, v7}, LM2/Z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v2, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_d
    check-cast v8, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v6, v8}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    sget-object v3, LH0/c;->M:LH0/h;

    const/4 v6, 0x0

    invoke-static {v3, v6}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v6, v2, Lv0/r;->T:J

    invoke-static {v6, v7}, Ljava/lang/Long;->hashCode(J)I

    move-result v6

    invoke-virtual/range {p2 .. p2}, Lv0/r;->l()Lv0/l0;

    move-result-object v7

    invoke-static {v1, v2}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    sget-object v8, Lg1/k;->f:Lg1/j;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p2 .. p2}, Lv0/r;->d0()V

    iget-boolean v9, v2, Lv0/r;->S:Z

    if-eqz v9, :cond_e

    invoke-virtual {v2, v8}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_e
    invoke-virtual/range {p2 .. p2}, Lv0/r;->n0()V

    :goto_7
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v3, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->e:Lg1/h;

    invoke-static {v3, v7, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Lg1/j;->g:Lg1/h;

    iget-boolean v7, v2, Lv0/r;->S:Z

    if-nez v7, :cond_f

    invoke-virtual/range {p2 .. p2}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    :cond_f
    invoke-static {v6, v2, v6, v3}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_10
    sget-object v3, Lg1/j;->d:Lg1/h;

    invoke-static {v3, v1, v2}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v1, 0x1e

    invoke-static {v1}, LO3/D;->b(I)J

    move-result-wide v25

    sget-wide v27, LO0/u;->c:J

    and-int/lit8 v0, v0, 0xe

    or-int/lit16 v0, v0, 0xd80

    move/from16 v22, v0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/4 v3, 0x1

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v23, 0x0

    const v24, 0x1fff2

    move-object/from16 v0, p0

    move-wide/from16 v2, v27

    move-wide/from16 v4, v25

    move-object/from16 v21, p2

    invoke-static/range {v0 .. v24}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    move-object/from16 v0, p2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lv0/r;->p(Z)V

    goto :goto_8

    :cond_11
    move-object v0, v2

    invoke-virtual/range {p2 .. p2}, Lv0/r;->U()V

    :goto_8
    invoke-virtual/range {p2 .. p2}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_12

    new-instance v1, LI2/g;

    const/4 v2, 0x2

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    move/from16 v5, p3

    invoke-direct {v1, v3, v4, v5, v2}, LI2/g;-><init>(Ljava/lang/String;LK4/a;II)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_12
    return-void
.end method
