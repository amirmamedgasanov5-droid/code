.class public abstract Landroidx/compose/animation/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/high16 v0, -0x80000000

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long v2, v0, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    sput-wide v0, Landroidx/compose/animation/a;->a:J

    return-void
.end method

.method public static final a(LR/x0;LH0/q;LK4/c;LH0/d;LK4/c;LD0/g;Lv0/r;I)V
    .locals 21

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p6

    move/from16 v13, p7

    const/4 v14, 0x1

    const v0, 0x1e804e2f

    invoke-virtual {v12, v0}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v0, v13, 0x6

    const/4 v1, 0x4

    if-nez v0, :cond_1

    invoke-virtual {v12, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    if-nez v2, :cond_3

    invoke-virtual {v12, v8}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x20

    goto :goto_2

    :cond_2
    const/16 v2, 0x10

    :goto_2
    or-int/2addr v0, v2

    :cond_3
    and-int/lit16 v2, v13, 0x180

    if-nez v2, :cond_5

    invoke-virtual {v12, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    if-nez v2, :cond_7

    invoke-virtual {v12, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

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

    if-nez v2, :cond_9

    invoke-virtual {v12, v11}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    and-int/2addr v2, v13

    move-object/from16 v15, p5

    if-nez v2, :cond_b

    invoke-virtual {v12, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/high16 v2, 0x20000

    goto :goto_6

    :cond_a
    const/high16 v2, 0x10000

    :goto_6
    or-int/2addr v0, v2

    :cond_b
    const v2, 0x12493

    and-int/2addr v2, v0

    const v3, 0x12492

    if-eq v2, v3, :cond_c

    move v2, v14

    goto :goto_7

    :cond_c
    const/4 v2, 0x0

    :goto_7
    and-int/lit8 v3, v0, 0x1

    invoke-virtual {v12, v3, v2}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_33

    sget-object v5, Lv0/n;->a:Lv0/U;

    sget-object v2, Lh1/n0;->n:Lv0/U0;

    invoke-virtual {v12, v2}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LD1/m;

    and-int/lit8 v0, v0, 0xe

    if-ne v0, v1, :cond_d

    move v2, v14

    goto :goto_8

    :cond_d
    const/4 v2, 0x0

    :goto_8
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_e

    if-ne v3, v5, :cond_f

    :cond_e
    new-instance v3, LQ/q;

    invoke-direct {v3, v7, v10}, LQ/q;-><init>(LR/x0;LH0/d;)V

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    move-object v4, v3

    check-cast v4, LQ/q;

    if-ne v0, v1, :cond_10

    move v2, v14

    goto :goto_9

    :cond_10
    const/4 v2, 0x0

    :goto_9
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_11

    if-ne v3, v5, :cond_12

    :cond_11
    iget-object v2, v7, LR/x0;->a:LG0/a;

    invoke-virtual {v2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    new-instance v3, LF0/v;

    invoke-direct {v3}, LF0/v;-><init>()V

    invoke-static {v2}, Ly4/k;->s([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v3, v2}, LF0/v;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v12, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    check-cast v3, LF0/v;

    if-ne v0, v1, :cond_13

    move v0, v14

    goto :goto_a

    :cond_13
    const/4 v0, 0x0

    :goto_a
    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_14

    if-ne v1, v5, :cond_15

    :cond_14
    sget-object v0, LO/T;->a:[J

    new-instance v1, LO/L;

    invoke-direct {v1}, LO/L;-><init>()V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object v2, v1

    check-cast v2, LO/L;

    iget-object v0, v7, LR/x0;->a:LG0/a;

    invoke-virtual {v0}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, v7, LR/x0;->a:LG0/a;

    if-nez v0, :cond_16

    invoke-virtual {v3}, LF0/v;->clear()V

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, LF0/v;->add(Ljava/lang/Object;)Z

    :cond_16
    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    iget-object v6, v7, LR/x0;->d:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v0, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {v3}, LF0/v;->size()I

    move-result v0

    const/4 v14, 0x1

    if-ne v0, v14, :cond_17

    const/4 v0, 0x0

    invoke-virtual {v3, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v14

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v14, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    :cond_17
    invoke-virtual {v3}, LF0/v;->clear()V

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, LF0/v;->add(Ljava/lang/Object;)Z

    :cond_18
    iget v0, v2, LO/L;->e:I

    const/4 v14, 0x1

    if-ne v0, v14, :cond_19

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    :cond_19
    invoke-virtual {v2}, LO/L;->a()V

    :cond_1a
    iput-object v10, v4, LQ/q;->b:LH0/d;

    :cond_1b
    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v14

    invoke-static {v0, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, LF0/v;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-virtual {v3}, LF0/v;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    const/4 v14, 0x0

    :goto_b
    move-object/from16 v17, v0

    check-cast v17, LF0/B;

    invoke-virtual/range {v17 .. v17}, LF0/B;->hasNext()Z

    move-result v18

    move-object/from16 v19, v0

    if-eqz v18, :cond_1d

    invoke-virtual/range {v17 .. v17}, LF0/B;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v11, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v4

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v11, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v0, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, -0x1

    goto :goto_c

    :cond_1c
    const/4 v0, 0x1

    add-int/2addr v14, v0

    move-object/from16 v4, v17

    move-object/from16 v0, v19

    goto :goto_b

    :cond_1d
    move-object/from16 v17, v4

    const/4 v0, -0x1

    const/4 v14, -0x1

    :goto_c
    if-ne v14, v0, :cond_1e

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, LF0/v;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1e
    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v14, v0}, LF0/v;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_1f
    move-object/from16 v17, v4

    :goto_d
    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    :cond_20
    const/4 v6, 0x0

    goto :goto_e

    :cond_21
    const v0, 0x755d6173

    invoke-virtual {v12, v0}, Lv0/r;->Z(I)V

    const/4 v6, 0x0

    invoke-virtual {v12, v6}, Lv0/r;->p(Z)V

    move-object v7, v2

    move-object/from16 v19, v3

    move-object v10, v5

    move v13, v6

    move-object/from16 v20, v17

    goto/16 :goto_10

    :goto_e
    const v0, 0x7535ef71

    invoke-virtual {v12, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v2}, LO/L;->a()V

    invoke-virtual {v3}, LF0/v;->size()I

    move-result v14

    move v4, v6

    :goto_f
    if-ge v4, v14, :cond_22

    invoke-virtual {v3, v4}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v1

    new-instance v0, LQ/g;

    move-object/from16 v16, v0

    move-object/from16 v18, v1

    move-object/from16 v1, p0

    move-object v7, v2

    move-object/from16 v2, v18

    move-object/from16 v19, v3

    move-object/from16 v3, p2

    move-object/from16 v20, v17

    move/from16 v17, v4

    move-object/from16 v4, v20

    move-object v10, v5

    move-object/from16 v5, v19

    move v13, v6

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, LQ/g;-><init>(LR/x0;Ljava/lang/Object;LK4/c;LQ/q;LF0/v;LD0/g;)V

    const v0, -0x16ceaa7

    move-object/from16 v1, v16

    invoke-static {v0, v1, v12}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v7, v1, v0}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x1

    add-int/lit8 v4, v17, 0x1

    move-object v2, v7

    move-object v5, v10

    move v6, v13

    move-object/from16 v3, v19

    move-object/from16 v17, v20

    move-object/from16 v7, p0

    move-object/from16 v10, p3

    move/from16 v13, p7

    goto :goto_f

    :cond_22
    move-object v7, v2

    move-object/from16 v19, v3

    move-object v10, v5

    move v13, v6

    move-object/from16 v20, v17

    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    :goto_10
    invoke-virtual/range {p0 .. p0}, LR/x0;->f()LR/s0;

    move-result-object v0

    move-object/from16 v6, v20

    invoke-virtual {v12, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v12, v0}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v0, v1

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_23

    if-ne v1, v10, :cond_24

    :cond_23
    invoke-interface {v9, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, LQ/B;

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_24
    check-cast v1, LQ/B;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v12, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_25

    if-ne v2, v10, :cond_26

    :cond_25
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v2

    invoke-virtual {v12, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_26
    check-cast v2, Lv0/Y;

    iget-object v0, v1, LQ/B;->d:LQ/Z;

    invoke-static {v0, v12}, Lv0/b;->x(Ljava/lang/Object;Lv0/r;)Lv0/Y;

    move-result-object v14

    iget-object v0, v6, LQ/q;->a:LR/x0;

    iget-object v1, v0, LR/x0;->a:LG0/a;

    invoke-virtual {v1}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v1

    iget-object v0, v0, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_11

    :cond_27
    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_28

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v2, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_28
    :goto_11
    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v5, 0x0

    sget-object v16, LH0/n;->a:LH0/n;

    if-eqz v0, :cond_2c

    const v0, 0x50a7e5f9

    invoke-virtual {v12, v0}, Lv0/r;->Z(I)V

    sget-object v1, LR/d;->q:LR/E0;

    const/4 v4, 0x0

    const/16 v17, 0x2

    iget-object v0, v6, LQ/q;->a:LR/x0;

    const/4 v2, 0x0

    move-object/from16 v3, p6

    move/from16 v5, v17

    invoke-static/range {v0 .. v5}, LR/C0;->b(LR/x0;LR/E0;Ljava/lang/String;Lv0/r;II)LR/r0;

    move-result-object v5

    invoke-virtual {v12, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-nez v0, :cond_29

    if-ne v1, v10, :cond_2b

    :cond_29
    invoke-interface {v14}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LQ/Z;

    if-eqz v0, :cond_2a

    iget-boolean v0, v0, LQ/Z;->a:Z

    if-nez v0, :cond_2a

    :goto_12
    move-object/from16 v0, v16

    goto :goto_13

    :cond_2a
    invoke-static/range {v16 .. v16}, LO3/N2;->b(LH0/q;)LH0/q;

    move-result-object v16

    goto :goto_12

    :goto_13
    invoke-virtual {v12, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    move-object v1, v0

    :cond_2b
    move-object/from16 v16, v1

    check-cast v16, LH0/q;

    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    move-object/from16 v0, v16

    goto :goto_14

    :cond_2c
    const v0, 0x50abf533

    invoke-virtual {v12, v0}, Lv0/r;->Z(I)V

    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    move-object/from16 v0, v16

    const/4 v5, 0x0

    :goto_14
    new-instance v1, Landroidx/compose/animation/AnimatedContentTransitionScopeImpl$SizeModifierElement;

    invoke-direct {v1, v5, v14, v6}, Landroidx/compose/animation/AnimatedContentTransitionScopeImpl$SizeModifierElement;-><init>(LR/r0;Lv0/Y;LQ/q;)V

    invoke-interface {v0, v1}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    invoke-interface {v8, v0}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v0

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v10, :cond_2d

    new-instance v1, LQ/k;

    invoke-direct {v1, v6}, LQ/k;-><init>(LQ/q;)V

    invoke-virtual {v12, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2d
    check-cast v1, LQ/k;

    iget-wide v2, v12, Lv0/r;->T:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    invoke-virtual/range {p6 .. p6}, Lv0/r;->l()Lv0/l0;

    move-result-object v3

    invoke-static {v0, v12}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v0

    sget-object v4, Lg1/k;->f:Lg1/j;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p6 .. p6}, Lv0/r;->d0()V

    iget-boolean v5, v12, Lv0/r;->S:Z

    if-eqz v5, :cond_2e

    invoke-virtual {v12, v4}, Lv0/r;->k(LK4/a;)V

    goto :goto_15

    :cond_2e
    invoke-virtual/range {p6 .. p6}, Lv0/r;->n0()V

    :goto_15
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v1, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->e:Lg1/h;

    invoke-static {v1, v3, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v1, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v12, Lv0/r;->S:Z

    if-nez v3, :cond_2f

    invoke-virtual/range {p6 .. p6}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_30

    :cond_2f
    invoke-static {v2, v12, v2, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_30
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v0, v12}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v0, -0x334534ba    # -9.793387E7f

    invoke-virtual {v12, v0}, Lv0/r;->Z(I)V

    invoke-virtual/range {v19 .. v19}, LF0/v;->size()I

    move-result v0

    move v6, v13

    :goto_16
    if-ge v6, v0, :cond_32

    move-object/from16 v3, v19

    invoke-virtual {v3, v6}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v11, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const v4, -0x78c25a0a

    const/4 v5, 0x0

    invoke-virtual {v12, v2, v4, v5, v13}, Lv0/r;->V(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-virtual {v7, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LK4/e;

    if-nez v1, :cond_31

    const v1, 0x6077a733

    invoke-virtual {v12, v1}, Lv0/r;->Z(I)V

    :goto_17
    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    goto :goto_18

    :cond_31
    const v2, -0x78c25572

    invoke-virtual {v12, v2}, Lv0/r;->Z(I)V

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v12, v2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_17

    :goto_18
    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    add-int/2addr v6, v1

    move-object/from16 v19, v3

    goto :goto_16

    :cond_32
    const/4 v1, 0x1

    invoke-virtual {v12, v13}, Lv0/r;->p(Z)V

    invoke-virtual {v12, v1}, Lv0/r;->p(Z)V

    goto :goto_19

    :cond_33
    invoke-virtual/range {p6 .. p6}, Lv0/r;->U()V

    :goto_19
    invoke-virtual/range {p6 .. p6}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_34

    new-instance v12, LQ/h;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, LQ/h;-><init>(LR/x0;LH0/q;LK4/c;LH0/d;LK4/c;LD0/g;I)V

    iput-object v12, v10, Lv0/p0;->d:LK4/e;

    :cond_34
    return-void
.end method

.method public static final b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v5, p4

    move-object/from16 v0, p7

    move/from16 v14, p8

    const v2, 0x598416e0

    invoke-virtual {v0, v2}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v2, v14, 0x6

    if-nez v2, :cond_2

    and-int/lit8 v2, v14, 0x8

    if-nez v2, :cond_0

    invoke-virtual {v0, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    :goto_0
    if-eqz v2, :cond_1

    const/4 v2, 0x4

    goto :goto_1

    :cond_1
    const/4 v2, 0x2

    :goto_1
    or-int/2addr v2, v14

    goto :goto_2

    :cond_2
    move v2, v14

    :goto_2
    and-int/lit8 v3, p9, 0x2

    if-eqz v3, :cond_4

    or-int/lit8 v2, v2, 0x30

    :cond_3
    move-object/from16 v4, p1

    goto :goto_4

    :cond_4
    and-int/lit8 v4, v14, 0x30

    if-nez v4, :cond_3

    move-object/from16 v4, p1

    invoke-virtual {v0, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const/16 v6, 0x20

    goto :goto_3

    :cond_5
    const/16 v6, 0x10

    :goto_3
    or-int/2addr v2, v6

    :goto_4
    and-int/lit16 v6, v14, 0x180

    move-object/from16 v15, p2

    if-nez v6, :cond_7

    invoke-virtual {v0, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    const/16 v6, 0x100

    goto :goto_5

    :cond_6
    const/16 v6, 0x80

    :goto_5
    or-int/2addr v2, v6

    :cond_7
    and-int/lit8 v6, p9, 0x8

    if-eqz v6, :cond_9

    or-int/lit16 v2, v2, 0xc00

    :cond_8
    move-object/from16 v7, p3

    goto :goto_7

    :cond_9
    and-int/lit16 v7, v14, 0xc00

    if-nez v7, :cond_8

    move-object/from16 v7, p3

    invoke-virtual {v0, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const/16 v8, 0x800

    goto :goto_6

    :cond_a
    const/16 v8, 0x400

    :goto_6
    or-int/2addr v2, v8

    :goto_7
    and-int/lit16 v8, v14, 0x6000

    if-nez v8, :cond_c

    invoke-virtual {v0, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_b

    const/16 v8, 0x4000

    goto :goto_8

    :cond_b
    const/16 v8, 0x2000

    :goto_8
    or-int/2addr v2, v8

    :cond_c
    and-int/lit8 v8, p9, 0x20

    const/high16 v9, 0x30000

    if-eqz v8, :cond_e

    or-int/2addr v2, v9

    :cond_d
    move-object/from16 v9, p5

    goto :goto_a

    :cond_e
    and-int/2addr v9, v14

    if-nez v9, :cond_d

    move-object/from16 v9, p5

    invoke-virtual {v0, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    const/high16 v10, 0x20000

    goto :goto_9

    :cond_f
    const/high16 v10, 0x10000

    :goto_9
    or-int/2addr v2, v10

    :goto_a
    const/high16 v10, 0x180000

    and-int/2addr v10, v14

    move-object/from16 v13, p6

    if-nez v10, :cond_11

    invoke-virtual {v0, v13}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_10

    const/high16 v10, 0x100000

    goto :goto_b

    :cond_10
    const/high16 v10, 0x80000

    :goto_b
    or-int/2addr v2, v10

    :cond_11
    const v10, 0x92493

    and-int/2addr v10, v2

    const v11, 0x92492

    if-eq v10, v11, :cond_12

    const/4 v10, 0x1

    goto :goto_c

    :cond_12
    const/4 v10, 0x0

    :goto_c
    and-int/lit8 v11, v2, 0x1

    invoke-virtual {v0, v11, v10}, Lv0/r;->R(IZ)Z

    move-result v10

    if-eqz v10, :cond_17

    if-eqz v3, :cond_13

    sget-object v3, LH0/n;->a:LH0/n;

    goto :goto_d

    :cond_13
    move-object v3, v4

    :goto_d
    sget-object v4, Lv0/n;->a:Lv0/U;

    if-eqz v6, :cond_14

    sget-object v6, LH0/c;->I:LH0/h;

    move-object/from16 v16, v6

    goto :goto_e

    :cond_14
    move-object/from16 v16, v7

    :goto_e
    if-eqz v8, :cond_16

    invoke-virtual/range {p7 .. p7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v4, :cond_15

    sget-object v6, LQ/c;->J:LQ/c;

    invoke-virtual {v0, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_15
    move-object v4, v6

    check-cast v4, LK4/c;

    goto :goto_f

    :cond_16
    move-object v4, v9

    :goto_f
    and-int/lit8 v6, v2, 0xe

    shr-int/lit8 v7, v2, 0x9

    and-int/lit8 v7, v7, 0x70

    or-int/2addr v6, v7

    invoke-static {v1, v5, v0, v6}, LR/C0;->d(Ljava/lang/Object;Ljava/lang/String;Lv0/r;I)LR/x0;

    move-result-object v6

    and-int/lit16 v7, v2, 0x1ff0

    shr-int/lit8 v2, v2, 0x3

    const v8, 0xe000

    and-int/2addr v8, v2

    or-int/2addr v7, v8

    const/high16 v8, 0x70000

    and-int/2addr v2, v8

    or-int/2addr v2, v7

    move-object v7, v3

    move-object/from16 v8, p2

    move-object/from16 v9, v16

    move-object v10, v4

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    move v13, v2

    invoke-static/range {v6 .. v13}, Landroidx/compose/animation/a;->a(LR/x0;LH0/q;LK4/c;LH0/d;LK4/c;LD0/g;Lv0/r;I)V

    move-object v2, v3

    move-object v6, v4

    move-object/from16 v4, v16

    goto :goto_10

    :cond_17
    invoke-virtual/range {p7 .. p7}, Lv0/r;->U()V

    move-object v2, v4

    move-object v4, v7

    move-object v6, v9

    :goto_10
    invoke-virtual/range {p7 .. p7}, Lv0/r;->t()Lv0/p0;

    move-result-object v10

    if-eqz v10, :cond_18

    new-instance v11, LQ/d;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    move-object/from16 v5, p4

    move-object/from16 v7, p6

    move/from16 v8, p8

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, LQ/d;-><init>(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;II)V

    iput-object v11, v10, Lv0/p0;->d:LK4/e;

    :cond_18
    return-void
.end method

.method public static c(I)LQ/Z;
    .locals 2

    const/4 v0, 0x1

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object p0, LQ/i;->J:LQ/i;

    new-instance v1, LQ/Z;

    invoke-direct {v1, v0, p0}, LQ/Z;-><init>(ZLK4/e;)V

    return-object v1
.end method

.method public static final d(LQ/P;LQ/Q;)LQ/B;
    .locals 3

    new-instance v0, LQ/B;

    const/4 v1, 0x3

    invoke-static {v1}, Landroidx/compose/animation/a;->c(I)LQ/Z;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, p1, v2, v1}, LQ/B;-><init>(LQ/P;LQ/Q;FLQ/Z;)V

    return-object v0
.end method
