.class public abstract LX2/u1;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:J

.field public static final synthetic b:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LO2/a;->m:I

    sget-wide v0, LO2/a;->j:J

    sput-wide v0, LX2/u1;->a:J

    return-void
.end method

.method public static final a(ILK4/a;LK4/c;Lv0/r;)V
    .locals 54

    move/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v8, p2

    move-object/from16 v7, p3

    const/16 v2, 0x12

    const/4 v3, 0x0

    const/4 v6, 0x1

    const-string v4, "onPick"

    invoke-static {v8, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "onClose"

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, 0x7387aa6

    invoke-virtual {v7, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v0, 0x6

    const/4 v15, 0x2

    if-nez v4, :cond_1

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    move v4, v15

    :goto_0
    or-int/2addr v4, v0

    goto :goto_1

    :cond_1
    move v4, v0

    :goto_1
    and-int/lit8 v9, v0, 0x30

    const/16 v11, 0x20

    if-nez v9, :cond_3

    invoke-virtual {v7, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    move v9, v11

    goto :goto_2

    :cond_2
    const/16 v9, 0x10

    :goto_2
    or-int/2addr v4, v9

    :cond_3
    and-int/lit8 v9, v4, 0x13

    if-eq v9, v2, :cond_4

    move v9, v6

    goto :goto_3

    :cond_4
    move v9, v3

    :goto_3
    and-int/lit8 v12, v4, 0x1

    invoke-virtual {v7, v12, v9}, Lv0/r;->R(IZ)Z

    move-result v9

    if-eqz v9, :cond_21

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-ne v9, v14, :cond_5

    const-string v9, ""

    invoke-static {v9}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v9

    invoke-virtual {v7, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_5
    check-cast v9, Lv0/Y;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    const/4 v13, 0x0

    if-ne v12, v14, :cond_6

    invoke-static {v13}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v12

    invoke-virtual {v7, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    check-cast v12, Lv0/Y;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v5, v16

    check-cast v5, Ljava/lang/String;

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v7, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v5

    invoke-virtual {v7, v2}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v2, v5

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_7

    if-ne v5, v14, :cond_a

    :cond_7
    sget-object v2, LY2/e;->a:Ljava/util/List;

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v12}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const-string v10, "query"

    invoke-static {v2, v10}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v10, "toLowerCase(...)"

    invoke-static {v2, v10}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-array v10, v6, [C

    aput-char v11, v10, v3

    invoke-static {v2, v10}, LS4/j;->v(Ljava/lang/CharSequence;[C)Ljava/util/List;

    move-result-object v2

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v17, v11

    check-cast v17, Ljava/lang/String;

    invoke-static/range {v17 .. v17}, LS4/j;->r(Ljava/lang/CharSequence;)Z

    move-result v17

    if-nez v17, :cond_8

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    sget-object v2, LY2/e;->c:Lx4/k;

    invoke-virtual {v2}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    const-string v11, "<this>"

    invoke-static {v2, v11}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, LR4/k;

    invoke-direct {v11, v15, v2}, LR4/k;-><init>(ILjava/lang/Object;)V

    new-instance v2, LT/Y;

    invoke-direct {v2, v6, v5}, LT/Y;-><init>(ILjava/lang/String;)V

    new-instance v5, LR4/e;

    invoke-direct {v5, v11, v6, v2}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance v2, LY2/c;

    invoke-direct {v2, v3, v10}, LY2/c;-><init>(ILjava/util/ArrayList;)V

    new-instance v11, LR4/e;

    invoke-direct {v11, v5, v6, v2}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance v2, LY2/c;

    invoke-direct {v2, v6, v10}, LY2/c;-><init>(ILjava/util/ArrayList;)V

    new-instance v5, LY2/d;

    invoke-direct {v5, v3}, LY2/d;-><init>(I)V

    new-array v10, v15, [LK4/c;

    aput-object v2, v10, v3

    aput-object v5, v10, v6

    invoke-static {v10}, LO3/l;->a([LK4/c;)LA4/a;

    move-result-object v2

    new-instance v5, LR4/f;

    invoke-direct {v5, v11, v6, v2}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v5}, LR4/i;->d(LR4/g;)Ljava/util/List;

    move-result-object v5

    invoke-virtual {v7, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_a
    check-cast v5, Ljava/util/List;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v14, :cond_b

    new-instance v2, LM0/r;

    invoke-direct {v2}, LM0/r;-><init>()V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_b
    check-cast v2, LM0/r;

    sget-object v10, Lh1/n0;->i:Lv0/U0;

    invoke-virtual {v7, v10}, Lv0/r;->j(Lv0/o0;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LM0/j;

    invoke-static/range {p3 .. p3}, LO3/P2;->a(Lv0/r;)LL2/j;

    move-result-object v11

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    invoke-static/range {v17 .. v17}, LS4/j;->y(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v17

    move-object/from16 v18, v12

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v12

    if-eqz v5, :cond_d

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_d

    :cond_c
    move v15, v3

    goto :goto_6

    :cond_d
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_c

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v15, v19

    check-cast v15, LY2/b;

    iget-object v15, v15, LY2/b;->a:Ljava/lang/String;

    invoke-static {v15, v12, v6}, LS4/q;->e(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v15

    if-eqz v15, :cond_e

    move v15, v6

    goto :goto_6

    :cond_e
    const/4 v15, 0x2

    goto :goto_5

    :goto_6
    sget-object v6, Lx4/n;->a:Lx4/n;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_f

    new-instance v3, LX2/t1;

    invoke-direct {v3, v2, v13}, LX2/t1;-><init>(LM0/r;LB4/d;)V

    invoke-virtual {v7, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v3, LK4/e;

    invoke-static {v3, v6, v7}, Lv0/b;->e(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, LH0/n;->a:LH0/n;

    sget-object v6, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    move-object/from16 v30, v11

    move-object v13, v12

    sget-wide v11, LO0/u;->b:J

    move-object/from16 v17, v13

    sget-object v13, LO0/q;->a:LO0/L;

    invoke-static {v6, v11, v12, v13}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v11

    invoke-static {v11}, LY/c;->m(LH0/q;)LH0/q;

    move-result-object v11

    new-instance v12, LY/r0;

    move/from16 v31, v15

    const/4 v15, 0x0

    invoke-direct {v12, v15}, LY/r0;-><init>(I)V

    invoke-static {v11, v12}, LH0/a;->b(LH0/q;LK4/f;)LH0/q;

    move-result-object v11

    sget-object v12, LY/i;->c:LY/d;

    sget-object v0, LH0/c;->U:LH0/f;

    invoke-static {v12, v0, v7, v15}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v0

    move/from16 v35, v4

    move-object/from16 v36, v5

    iget-wide v4, v7, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v11, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v11

    sget-object v12, Lg1/k;->f:Lg1/j;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v12, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v15, v7, Lv0/r;->S:Z

    if-eqz v15, :cond_10

    invoke-virtual {v7, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_7

    :cond_10
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_7
    sget-object v15, Lg1/j;->f:Lg1/h;

    invoke-static {v15, v0, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v0, Lg1/j;->e:Lg1/h;

    invoke-static {v0, v5, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v7, Lv0/r;->S:Z

    if-nez v8, :cond_11

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v8, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    :cond_11
    invoke-static {v4, v7, v4, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_12
    sget-object v1, Lg1/j;->d:Lg1/h;

    invoke-static {v1, v11, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/16 v4, 0x14

    int-to-float v4, v4

    const/16 v8, 0xc

    int-to-float v8, v8

    const/16 v29, 0x8

    const/16 v28, 0x0

    move-object/from16 v24, v3

    move/from16 v25, v4

    move/from16 v26, v8

    move/from16 v27, v4

    invoke-static/range {v24 .. v29}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v11

    move/from16 v37, v4

    sget-object v4, LH0/c;->S:LH0/g;

    move/from16 v29, v8

    const/16 v8, 0xe

    move-object/from16 v38, v3

    int-to-float v3, v8

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v3

    const/16 v8, 0x36

    invoke-static {v3, v4, v7, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v3

    move-object v4, v9

    iget-wide v8, v7, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v11, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v11

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    move-object/from16 v19, v2

    iget-boolean v2, v7, Lv0/r;->S:Z

    if-eqz v2, :cond_13

    invoke-virtual {v7, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_8

    :cond_13
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_8
    invoke-static {v15, v3, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0, v9, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v7, Lv0/r;->S:Z

    if-nez v2, :cond_14

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    :cond_14
    invoke-static {v8, v7, v8, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_15
    invoke-static {v1, v11, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/high16 v2, 0x3f800000    # 1.0f

    float-to-double v8, v2

    const-wide/16 v20, 0x0

    cmpl-double v3, v8, v20

    if-lez v3, :cond_16

    goto :goto_9

    :cond_16
    const-string v3, "invalid weight; must be greater than zero"

    invoke-static {v3}, LZ/a;->a(Ljava/lang/String;)V

    :goto_9
    new-instance v3, Landroidx/compose/foundation/layout/LayoutWeightElement;

    const v8, 0x7f7fffff    # Float.MAX_VALUE

    invoke-static {v2, v8}, LO3/y3;->b(FF)F

    move-result v2

    const/4 v8, 0x1

    invoke-direct {v3, v2, v8}, Landroidx/compose/foundation/layout/LayoutWeightElement;-><init>(FZ)V

    const/16 v2, 0x32

    int-to-float v2, v2

    invoke-static {v3, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    const/16 v3, 0x10

    int-to-float v3, v3

    invoke-static {v3}, Le0/g;->b(F)Le0/f;

    move-result-object v8

    invoke-static {v2, v8}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v2

    sget-wide v8, LO2/a;->c:J

    invoke-static {v2, v8, v9, v13}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    sget-object v8, LH0/c;->I:LH0/h;

    const/4 v9, 0x0

    invoke-static {v8, v9}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v8

    move-object/from16 v16, v14

    iget-wide v13, v7, Lv0/r;->T:J

    invoke-static {v13, v14}, Ljava/lang/Long;->hashCode(J)I

    move-result v9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v11

    invoke-static {v2, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v13, v7, Lv0/r;->S:Z

    if-eqz v13, :cond_17

    invoke-virtual {v7, v12}, Lv0/r;->k(LK4/a;)V

    goto :goto_a

    :cond_17
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_a
    invoke-static {v15, v8, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v0, v11, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v0, v7, Lv0/r;->S:Z

    if-nez v0, :cond_18

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v0, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    :cond_18
    invoke-static {v9, v7, v9, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_19
    invoke-static {v1, v2, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/String;

    sget-object v39, LO2/b;->p:Lr1/N;

    sget-wide v40, LO0/u;->c:J

    const/16 v51, 0x0

    const/16 v52, 0x0

    const-wide/16 v42, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const-wide/16 v46, 0x0

    const/16 v48, 0x0

    const-wide/16 v49, 0x0

    const v53, 0xfffffe

    invoke-static/range {v39 .. v53}, Lr1/N;->a(Lr1/N;JJLv1/y;Lv1/n;JLQ0/g;JLr1/w;LC1/i;I)Lr1/N;

    move-result-object v14

    new-instance v0, LO0/S;

    sget-wide v1, LO2/a;->g:J

    invoke-direct {v0, v1, v2}, LO0/S;-><init>(J)V

    new-instance v15, Lf0/S;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/16 v2, 0x74

    const/4 v5, 0x3

    const/4 v8, 0x0

    invoke-direct {v15, v8, v1, v5, v2}, Lf0/S;-><init>(ILjava/lang/Boolean;II)V

    invoke-virtual {v7, v10}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_1a

    move-object/from16 v1, v16

    if-ne v2, v1, :cond_1b

    goto :goto_b

    :cond_1a
    move-object/from16 v1, v16

    :goto_b
    new-instance v2, LE0/e;

    const/16 v5, 0x15

    invoke-direct {v2, v5, v10}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1b
    move-object/from16 v45, v2

    check-cast v45, LK4/c;

    new-instance v16, Lf0/Q;

    move-object/from16 v39, v16

    move-object/from16 v40, v45

    move-object/from16 v41, v45

    move-object/from16 v42, v45

    move-object/from16 v43, v45

    move-object/from16 v44, v45

    invoke-direct/range {v39 .. v45}, Lf0/Q;-><init>(LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;LK4/c;)V

    move-object/from16 v2, v19

    invoke-static {v6, v2}, Landroidx/compose/ui/focus/a;->a(LH0/q;LM0/r;)LH0/q;

    move-result-object v11

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_1c

    new-instance v2, LI2/h;

    const/16 v5, 0x11

    invoke-direct {v2, v4, v5}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1c
    move-object v10, v2

    check-cast v10, LK4/c;

    new-instance v2, LW2/m;

    const/4 v5, 0x2

    invoke-direct {v2, v4, v5}, LW2/m;-><init>(Lv0/Y;I)V

    const v4, -0x2a4b1797

    invoke-static {v4, v2, v7}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v24

    const/16 v22, 0x0

    const v26, 0x6180030

    const/4 v12, 0x0

    move-object/from16 v4, v17

    move-object/from16 v2, v18

    const/4 v13, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/high16 v27, 0x30000

    const/16 v28, 0x3e18

    move-object/from16 v8, v30

    move/from16 v6, v31

    move-object/from16 v23, v0

    move-object/from16 v25, p3

    invoke-static/range {v9 .. v28}, Lf0/i;->a(Ljava/lang/String;LK4/c;LH0/q;ZZLr1/N;Lf0/S;Lf0/Q;ZIILD/c;LK4/c;LW/i;LO0/q;LK4/f;Lv0/r;III)V

    const/4 v0, 0x1

    invoke-virtual {v7, v0}, Lv0/r;->p(Z)V

    sget-object v30, LO2/b;->f:Lr1/N;

    sget-object v9, LL2/g;->J:LL2/g;

    move-object/from16 v15, p1

    move-object/from16 v13, v38

    const/4 v14, 0x0

    invoke-static {v13, v14, v9, v15, v0}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v9

    const/4 v10, 0x0

    move/from16 v11, v29

    invoke-static {v10, v11, v0, v9}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v10

    const/16 v28, 0x0

    const/16 v31, 0x186

    const-string v9, "close"

    sget-wide v11, LX2/u1;->a:J

    const-wide/16 v16, 0x0

    move-object v0, v13

    move/from16 v34, v14

    move-wide/from16 v13, v16

    const/16 v16, 0x0

    move-object/from16 v15, v16

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const-wide/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v32, 0x0

    const v33, 0xfff8

    move-object/from16 v29, v30

    move-object/from16 v30, p3

    invoke-static/range {v9 .. v33}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v15, 0x1

    invoke-virtual {v7, v15}, Lv0/r;->p(Z)V

    move/from16 v9, v37

    invoke-static {v5, v9}, Landroidx/compose/foundation/layout/b;->a(IF)LY/c0;

    move-result-object v11

    const/16 v5, 0x8

    int-to-float v5, v5

    invoke-static {v5}, LY/i;->g(F)LY/g;

    move-result-object v13

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x5

    move-object/from16 v24, v0

    move/from16 v26, v3

    move/from16 v28, v5

    invoke-static/range {v24 .. v29}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_1d

    new-instance v0, LI2/h;

    const/16 v3, 0x12

    invoke-direct {v0, v2, v3}, LI2/h;-><init>(Lv0/Y;I)V

    invoke-virtual {v7, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1d
    move-object/from16 v18, v0

    check-cast v18, LK4/c;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    const v20, 0x30006186

    move/from16 v21, v15

    move-object v15, v0

    move-object/from16 v19, p3

    invoke-static/range {v9 .. v20}, LO3/n4;->b(LH0/q;La0/s;LY/b0;ZLY/f;LH0/g;LV/n;ZLT/r;LK4/c;Lv0/r;I)V

    invoke-static {}, LY/v;->a()LH0/q;

    move-result-object v9

    const/4 v0, 0x4

    int-to-float v2, v0

    const/16 v3, 0x28

    int-to-float v3, v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/b;->c(FF)LY/c0;

    move-result-object v11

    move-object/from16 v5, v36

    invoke-virtual {v7, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0xe

    and-int/lit8 v3, v35, 0xe

    if-ne v3, v0, :cond_1e

    move/from16 v3, v21

    goto :goto_c

    :cond_1e
    move/from16 v3, v34

    :goto_c
    or-int v0, v2, v3

    invoke-virtual {v7, v4}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {v7, v6}, Lv0/r;->g(Z)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual {v7, v8}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v0, :cond_20

    if-ne v2, v1, :cond_1f

    goto :goto_d

    :cond_1f
    move-object v15, v7

    move/from16 v1, v21

    goto :goto_e

    :cond_20
    :goto_d
    new-instance v0, LX2/s1;

    move-object v2, v0

    move-object v3, v5

    move v5, v6

    move/from16 v1, v21

    move-object/from16 v6, p2

    move-object v15, v7

    move-object v7, v8

    invoke-direct/range {v2 .. v7}, LX2/s1;-><init>(Ljava/util/List;Ljava/lang/String;ZLK4/c;LL2/j;)V

    invoke-virtual {v15, v0}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_e
    move-object/from16 v18, v2

    check-cast v18, LK4/c;

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    const/16 v20, 0x180

    const/16 v21, 0x1fa

    move-object v2, v15

    move-object v15, v0

    move-object/from16 v19, p3

    invoke-static/range {v9 .. v21}, LO3/n4;->a(LH0/q;La0/s;LY/b0;ZLY/h;LH0/f;LV/n;ZLT/r;LK4/c;Lv0/r;II)V

    invoke-virtual {v2, v1}, Lv0/r;->p(Z)V

    goto :goto_f

    :cond_21
    move-object v2, v7

    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_f
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v0

    if-eqz v0, :cond_22

    new-instance v1, LX2/I0;

    move/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    invoke-direct {v1, v4, v3, v2}, LX2/I0;-><init>(LK4/c;LK4/a;I)V

    iput-object v1, v0, Lv0/p0;->d:LK4/e;

    :cond_22
    return-void
.end method

.method public static final b(Ljava/lang/String;ZLK4/a;Lv0/r;I)V
    .locals 31

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v0, p3

    move/from16 v1, p4

    const v4, 0x32b5aeeb

    invoke-virtual {v0, v4}, Lv0/r;->b0(I)Lv0/r;

    and-int/lit8 v4, v1, 0x6

    move-object/from16 v6, p0

    if-nez v4, :cond_1

    invoke-virtual {v0, v6}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    :goto_0
    or-int/2addr v4, v1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    and-int/lit8 v5, v1, 0x30

    if-nez v5, :cond_3

    invoke-virtual {v0, v2}, Lv0/r;->g(Z)Z

    move-result v5

    if-eqz v5, :cond_2

    const/16 v5, 0x20

    goto :goto_2

    :cond_2
    const/16 v5, 0x10

    :goto_2
    or-int/2addr v4, v5

    :cond_3
    and-int/lit16 v5, v1, 0x180

    if-nez v5, :cond_5

    invoke-virtual {v0, v3}, Lv0/r;->h(Ljava/lang/Object;)Z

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

    const/16 v7, 0x92

    const/4 v8, 0x0

    const/4 v15, 0x1

    if-eq v5, v7, :cond_6

    move v5, v15

    goto :goto_4

    :cond_6
    move v5, v8

    :goto_4
    and-int/lit8 v7, v4, 0x1

    invoke-virtual {v0, v7, v5}, Lv0/r;->R(IZ)Z

    move-result v5

    if-eqz v5, :cond_c

    sget-object v5, LH0/n;->a:LH0/n;

    sget-object v7, LL2/g;->J:LL2/g;

    invoke-static {v5, v8, v7, v3, v15}, LO3/R2;->c(LH0/q;ZLL2/g;LK4/a;I)LH0/q;

    move-result-object v5

    const/16 v7, 0x58

    int-to-float v7, v7

    invoke-static {v7}, Le0/g;->b(F)Le0/f;

    move-result-object v7

    invoke-static {v5, v7}, LO3/N2;->a(LH0/q;LO0/P;)LH0/q;

    move-result-object v5

    if-eqz v2, :cond_7

    sget-wide v9, LO2/a;->g:J

    goto :goto_5

    :cond_7
    sget-wide v9, LO2/a;->e:J

    :goto_5
    sget-object v7, LO0/q;->a:LO0/L;

    invoke-static {v5, v9, v10, v7}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v5

    const/16 v7, 0xc

    int-to-float v7, v7

    const/16 v9, 0x8

    int-to-float v9, v9

    invoke-static {v5, v7, v9}, Landroidx/compose/foundation/layout/b;->i(LH0/q;FF)LH0/q;

    move-result-object v5

    sget-object v7, LH0/c;->M:LH0/h;

    invoke-static {v7, v8}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v7

    iget-wide v8, v0, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual/range {p3 .. p3}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v5, v0}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v5

    sget-object v10, Lg1/k;->f:Lg1/j;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v10, Lg1/j;->b:Lg1/i;

    invoke-virtual/range {p3 .. p3}, Lv0/r;->d0()V

    iget-boolean v11, v0, Lv0/r;->S:Z

    if-eqz v11, :cond_8

    invoke-virtual {v0, v10}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_8
    invoke-virtual/range {p3 .. p3}, Lv0/r;->n0()V

    :goto_6
    sget-object v10, Lg1/j;->f:Lg1/h;

    invoke-static {v10, v7, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v9, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->g:Lg1/h;

    iget-boolean v9, v0, Lv0/r;->S:Z

    if-nez v9, :cond_9

    invoke-virtual/range {p3 .. p3}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    :cond_9
    invoke-static {v8, v0, v8, v7}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v5, v0}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v24, LO2/b;->a:Lr1/N;

    if-eqz v2, :cond_b

    sget-wide v7, LO0/u;->b:J

    :goto_7
    move-wide/from16 v29, v7

    goto :goto_8

    :cond_b
    sget-wide v7, LO0/u;->c:J

    goto :goto_7

    :goto_8
    and-int/lit8 v26, v4, 0xe

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/4 v5, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v4, 0x0

    move v7, v15

    move-object v15, v4

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1

    const/16 v27, 0xc00

    const v28, 0xdffa

    move-object/from16 v4, p0

    move-wide/from16 v6, v29

    move-object/from16 v25, p3

    invoke-static/range {v4 .. v28}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lv0/r;->p(Z)V

    goto :goto_9

    :cond_c
    invoke-virtual/range {p3 .. p3}, Lv0/r;->U()V

    :goto_9
    invoke-virtual/range {p3 .. p3}, Lv0/r;->t()Lv0/p0;

    move-result-object v6

    if-eqz v6, :cond_d

    new-instance v7, LN2/s;

    const/4 v5, 0x1

    move-object v0, v7

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, LN2/s;-><init>(Ljava/lang/String;ZLx4/c;II)V

    iput-object v7, v6, Lv0/p0;->d:LK4/e;

    :cond_d
    return-void
.end method
