.class public final synthetic LX2/H0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public final synthetic I:LW2/d;

.field public final synthetic J:LY2/i;

.field public final synthetic K:Z

.field public final synthetic L:Lv0/e0;

.field public final synthetic M:Z

.field public final synthetic N:LN2/a;

.field public final synthetic O:LX2/Q;

.field public final synthetic P:F

.field public final synthetic Q:LD0/g;

.field public final synthetic R:LK4/c;

.field public final synthetic S:Lv0/Y;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:LK4/a;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:LY2/l;


# direct methods
.method public synthetic constructor <init>(LW2/d;LY2/i;ZLv0/e0;ZLN2/a;LX2/Q;FLD0/g;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;LK4/a;Lv0/Y;Lv0/Y;Lv0/Y;LY2/l;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, LX2/H0;->I:LW2/d;

    move-object v1, p2

    iput-object v1, v0, LX2/H0;->J:LY2/i;

    move v1, p3

    iput-boolean v1, v0, LX2/H0;->K:Z

    move-object v1, p4

    iput-object v1, v0, LX2/H0;->L:Lv0/e0;

    move v1, p5

    iput-boolean v1, v0, LX2/H0;->M:Z

    move-object v1, p6

    iput-object v1, v0, LX2/H0;->N:LN2/a;

    move-object v1, p7

    iput-object v1, v0, LX2/H0;->O:LX2/Q;

    move v1, p8

    iput v1, v0, LX2/H0;->P:F

    move-object v1, p9

    iput-object v1, v0, LX2/H0;->Q:LD0/g;

    move-object v1, p10

    iput-object v1, v0, LX2/H0;->R:LK4/c;

    move-object v1, p11

    iput-object v1, v0, LX2/H0;->S:Lv0/Y;

    move-object v1, p12

    iput-object v1, v0, LX2/H0;->T:Lv0/Y;

    move-object v1, p13

    iput-object v1, v0, LX2/H0;->U:Lv0/Y;

    move-object/from16 v1, p14

    iput-object v1, v0, LX2/H0;->V:LK4/a;

    move-object/from16 v1, p15

    iput-object v1, v0, LX2/H0;->W:Lv0/Y;

    move-object/from16 v1, p16

    iput-object v1, v0, LX2/H0;->X:Lv0/Y;

    move-object/from16 v1, p17

    iput-object v1, v0, LX2/H0;->Y:Lv0/Y;

    move-object/from16 v1, p18

    iput-object v1, v0, LX2/H0;->Z:LY2/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v10, p1

    check-cast v10, Lv0/r;

    move-object/from16 v1, p2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    and-int/lit8 v2, v1, 0x3

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x2

    if-eq v2, v13, :cond_0

    move v2, v11

    goto :goto_0

    :cond_0
    move v2, v12

    :goto_0
    and-int/2addr v1, v11

    invoke-virtual {v10, v1, v2}, Lv0/r;->R(IZ)Z

    move-result v1

    sget-object v14, Lx4/n;->a:Lx4/n;

    if-eqz v1, :cond_24

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    iget-object v2, v0, LX2/H0;->I:LW2/d;

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    iget-object v15, v0, LX2/H0;->J:LY2/i;

    invoke-virtual {v10, v15}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    sget-object v9, Lv0/n;->a:Lv0/U;

    iget-boolean v5, v0, LX2/H0;->K:Z

    if-nez v3, :cond_1

    if-ne v4, v9, :cond_2

    :cond_1
    new-instance v4, LX2/p1;

    invoke-direct {v4, v5, v2, v15}, LX2/p1;-><init>(ZLW2/d;LY2/i;)V

    invoke-virtual {v10, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_2
    check-cast v4, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v1, v14, v4}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v3

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v9, :cond_3

    new-instance v4, LT/q;

    iget-object v6, v0, LX2/H0;->L:Lv0/e0;

    const/4 v7, 0x2

    invoke-direct {v4, v7, v6}, LT/q;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v10, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_3
    check-cast v4, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    invoke-static {v3, v14, v4}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v3

    sget-object v4, LH0/c;->I:LH0/h;

    invoke-static {v4, v12}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v6

    iget-wide v7, v10, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v10}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v3, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v3

    sget-object v16, Lg1/k;->f:Lg1/j;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v10}, Lv0/r;->d0()V

    iget-boolean v11, v10, Lv0/r;->S:Z

    if-eqz v11, :cond_4

    invoke-virtual {v10, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v10}, Lv0/r;->n0()V

    :goto_1
    sget-object v11, Lg1/j;->f:Lg1/h;

    invoke-static {v11, v6, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->e:Lg1/h;

    invoke-static {v6, v8, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v8, Lg1/j;->g:Lg1/h;

    iget-boolean v12, v10, Lv0/r;->S:Z

    if-nez v12, :cond_5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v17, v14

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_6

    goto :goto_2

    :cond_5
    move-object/from16 v17, v14

    :goto_2
    invoke-static {v7, v10, v7, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_6
    sget-object v7, Lg1/j;->d:Lg1/h;

    invoke-static {v7, v3, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    const v3, -0x5f5797ef

    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    iget-boolean v3, v0, LX2/H0;->M:Z

    if-eqz v3, :cond_7

    const v1, -0x5f59d478

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    iget-object v1, v15, LY2/i;->d:Lv0/e0;

    invoke-virtual {v1}, Lv0/e0;->h()J

    move-result-wide v1

    iget-object v3, v15, LY2/i;->e:Lv0/e0;

    invoke-virtual {v3}, Lv0/e0;->h()J

    move-result-wide v3

    const/4 v6, 0x0

    move-object v5, v10

    invoke-static/range {v1 .. v6}, LX2/r;->f(JJLv0/r;I)V

    const/4 v3, 0x0

    invoke-virtual {v10, v3}, Lv0/r;->p(Z)V

    invoke-virtual {v10, v3}, Lv0/r;->p(Z)V

    :goto_3
    const/4 v1, 0x1

    goto/16 :goto_15

    :cond_7
    const/4 v3, 0x0

    const v14, -0x60141639

    invoke-virtual {v10, v14}, Lv0/r;->Z(I)V

    invoke-virtual {v10, v3}, Lv0/r;->p(Z)V

    iget-object v14, v0, LX2/H0;->N:LN2/a;

    invoke-static {v1, v14}, LN2/c;->c(LH0/q;LN2/a;)LH0/q;

    move-result-object v1

    invoke-static {v4, v3}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v4

    move-object/from16 v19, v14

    move-object/from16 v18, v15

    iget-wide v14, v10, Lv0/r;->T:J

    invoke-static {v14, v15}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v10}, Lv0/r;->l()Lv0/l0;

    move-result-object v14

    invoke-static {v1, v10}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v10}, Lv0/r;->d0()V

    iget-boolean v15, v10, Lv0/r;->S:Z

    if-eqz v15, :cond_8

    invoke-virtual {v10, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_4

    :cond_8
    invoke-virtual {v10}, Lv0/r;->n0()V

    :goto_4
    invoke-static {v11, v4, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v6, v14, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v10, Lv0/r;->S:Z

    if-nez v4, :cond_9

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    :cond_9
    invoke-static {v3, v10, v3, v8}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    invoke-static {v7, v1, v10}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const/4 v11, 0x6

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v8, v0, LX2/H0;->Q:LD0/g;

    invoke-virtual {v8, v10, v1}, LD0/g;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    if-eqz v5, :cond_b

    const v1, 0x57c36fce

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    const/4 v1, 0x0

    invoke-static {v2, v10, v1}, LW2/s;->c(LW2/d;Lv0/r;I)V

    :goto_5
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_6

    :cond_b
    const/4 v1, 0x0

    const v3, -0x60141639

    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    goto :goto_5

    :goto_6
    iget-object v13, v0, LX2/H0;->U:Lv0/Y;

    sget-object v14, LH0/n;->a:LH0/n;

    iget-object v7, v0, LX2/H0;->O:LX2/Q;

    iget v6, v0, LX2/H0;->P:F

    iget-object v4, v0, LX2/H0;->S:Lv0/Y;

    iget-object v3, v0, LX2/H0;->T:Lv0/Y;

    const/16 v1, 0x18

    if-eqz v5, :cond_f

    const v5, 0x57c38511

    invoke-virtual {v10, v5}, Lv0/r;->Z(I)V

    invoke-virtual/range {v18 .. v18}, LY2/i;->b()LY2/g;

    move-result-object v5

    if-eqz v5, :cond_c

    iget-object v5, v5, LY2/g;->b:Ljava/lang/String;

    goto :goto_7

    :cond_c
    const/4 v5, 0x0

    :goto_7
    invoke-virtual/range {v18 .. v18}, LY2/i;->c()Ljava/util/List;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    const/16 v21, 0x0

    :goto_8
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_d

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    move-object/from16 v15, v22

    check-cast v15, LY2/g;

    iget-object v15, v15, LY2/g;->c:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    add-int v21, v15, v21

    goto :goto_8

    :cond_d
    invoke-virtual {v7}, LX2/Q;->d()Z

    move-result v15

    if-nez v15, :cond_e

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-nez v15, :cond_e

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-nez v15, :cond_e

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Boolean;

    invoke-virtual {v15}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v15

    if-nez v15, :cond_e

    const/4 v15, 0x1

    goto :goto_9

    :cond_e
    const/4 v15, 0x0

    :goto_9
    sget-object v11, LH0/c;->O:LH0/h;

    invoke-virtual {v12, v14, v11}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v23

    const/16 v11, 0x8

    int-to-float v11, v11

    move-object/from16 v22, v3

    int-to-float v3, v1

    new-instance v1, LD1/f;

    invoke-direct {v1, v3}, LD1/f;-><init>(F)V

    move-object/from16 v29, v4

    const/4 v3, 0x4

    int-to-float v4, v3

    add-float/2addr v4, v6

    new-instance v3, LD1/f;

    invoke-direct {v3, v4}, LD1/f;-><init>(F)V

    invoke-static {v1, v3}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, LD1/f;

    const/16 v26, 0x0

    iget v1, v1, LD1/f;->I:F

    const/16 v25, 0x0

    const/16 v28, 0x6

    move/from16 v24, v11

    move/from16 v27, v1

    invoke-static/range {v23 .. v28}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v11

    const/16 v23, 0x0

    const/16 v4, 0x18

    move-object v1, v2

    move-object v2, v5

    move-object/from16 v5, v22

    move/from16 v3, v21

    move-object/from16 v30, v29

    move v4, v15

    move-object v15, v5

    move-object v5, v11

    move v11, v6

    move-object v6, v10

    move-object/from16 v21, v7

    move/from16 v7, v23

    invoke-static/range {v1 .. v7}, LW2/s;->b(LW2/d;Ljava/lang/String;IZLH0/q;Lv0/r;I)V

    const/4 v1, 0x0

    :goto_a
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_f
    move-object v15, v3

    move-object/from16 v30, v4

    move v11, v6

    move-object/from16 v21, v7

    const/4 v1, 0x0

    const v2, -0x60141639

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    goto :goto_a

    :goto_b
    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v9, :cond_10

    new-instance v1, LU2/c;

    const/16 v2, 0x1b

    move-object/from16 v7, v30

    invoke-direct {v1, v7, v2}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v1}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_c

    :cond_10
    move-object/from16 v7, v30

    :goto_c
    move-object v3, v1

    check-cast v3, LK4/a;

    sget-object v6, LH0/c;->P:LH0/h;

    invoke-virtual {v12, v14, v6}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v23

    const/16 v1, 0x18

    int-to-float v1, v1

    new-instance v2, LD1/f;

    invoke-direct {v2, v1}, LD1/f;-><init>(F)V

    const/4 v1, 0x4

    int-to-float v4, v1

    add-float v1, v11, v4

    new-instance v4, LD1/f;

    invoke-direct {v4, v1}, LD1/f;-><init>(F)V

    invoke-static {v2, v4}, LO3/l;->c(LD1/f;LD1/f;)Ljava/lang/Comparable;

    move-result-object v1

    check-cast v1, LD1/f;

    const/16 v26, 0x0

    iget v1, v1, LD1/f;->I:F

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v28, 0x7

    move/from16 v27, v1

    invoke-static/range {v23 .. v28}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v5

    const/16 v22, 0x1b0

    iget-object v4, v0, LX2/H0;->R:LK4/c;

    move-object/from16 v1, v19

    move-object v2, v8

    move-object v8, v6

    move-object v6, v10

    move-object/from16 v30, v7

    move/from16 v7, v22

    invoke-static/range {v1 .. v7}, LX2/r;->h(LN2/a;LD0/g;LK4/a;LK4/c;LH0/q;Lv0/r;I)V

    invoke-virtual/range {v21 .. v21}, LX2/Q;->d()Z

    move-result v1

    if-eqz v1, :cond_12

    const v1, -0x5f44a929

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    sget-object v1, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v9, :cond_11

    new-instance v2, LT/q;

    const/4 v3, 0x3

    move-object/from16 v4, v21

    invoke-direct {v2, v3, v4}, LT/q;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v10, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    goto :goto_d

    :cond_11
    move-object/from16 v4, v21

    :goto_d
    check-cast v2, Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    move-object/from16 v7, v17

    invoke-static {v1, v7, v2}, La1/B;->a(LH0/q;Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)LH0/q;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v10, v2}, LY/l;->a(LH0/q;Lv0/r;I)V

    :goto_e
    invoke-virtual {v10, v2}, Lv0/r;->p(Z)V

    goto :goto_f

    :cond_12
    move-object/from16 v7, v17

    move-object/from16 v4, v21

    const v1, -0x60141639

    const/4 v2, 0x0

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    goto :goto_e

    :goto_f
    invoke-virtual {v4}, LX2/Q;->d()Z

    move-result v1

    invoke-virtual {v12, v14, v8}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v2

    const v12, 0x3f666666    # 0.9f

    const/high16 v3, 0x43d20000    # 420.0f

    const/4 v5, 0x0

    const/4 v6, 0x4

    invoke-static {v12, v3, v5, v6}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v9, :cond_13

    new-instance v5, LR/F0;

    const/4 v6, 0x6

    invoke-direct {v5, v6}, LR/F0;-><init>(I)V

    invoke-virtual {v10, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_13
    check-cast v5, LK4/c;

    invoke-static {v3, v5}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v3

    const/high16 v14, 0x3f800000    # 1.0f

    const/high16 v5, 0x44020000    # 520.0f

    const/4 v6, 0x0

    const/4 v8, 0x4

    invoke-static {v14, v5, v6, v8}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v9, :cond_14

    new-instance v6, LR/F0;

    const/4 v8, 0x6

    invoke-direct {v6, v8}, LR/F0;-><init>(I)V

    invoke-virtual {v10, v6}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_14
    check-cast v6, LK4/c;

    invoke-static {v6, v5}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v5

    new-instance v6, LX2/K0;

    invoke-direct {v6, v4, v11}, LX2/K0;-><init>(LX2/Q;F)V

    const v4, 0x27307953

    invoke-static {v4, v6, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const v8, 0x30d80

    const/16 v11, 0x10

    const/16 v17, 0x0

    move-object v4, v5

    move-object/from16 v5, v17

    move-object/from16 v17, v7

    move-object v7, v10

    move-object v14, v9

    move v9, v11

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v11, 0x78

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-static {v11, v2, v4, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    const/4 v6, 0x2

    invoke-static {v5, v6}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v5

    invoke-static {v11, v2, v4, v3}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v7

    invoke-static {v7, v6}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    new-instance v2, LR2/z;

    iget-object v9, v0, LX2/H0;->W:Lv0/Y;

    iget-object v3, v0, LX2/H0;->V:LK4/a;

    move-object/from16 v8, v18

    invoke-direct {v2, v8, v3, v15, v9}, LR2/z;-><init>(LY2/i;LK4/a;Lv0/Y;Lv0/Y;)V

    const v3, -0x71eeedf6

    invoke-static {v3, v2, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v7, 0x0

    const v15, 0x30d80

    const/16 v18, 0x12

    move-object v3, v5

    move-object v5, v7

    move-object v7, v10

    move-object/from16 v21, v8

    move v8, v15

    move-object v15, v9

    move/from16 v9, v18

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    iget-object v1, v0, LX2/H0;->X:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1b

    const v2, -0x5f2eabc1

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    invoke-virtual/range {v21 .. v21}, LY2/i;->b()LY2/g;

    move-result-object v2

    if-nez v2, :cond_15

    const v2, 0x57c4b510

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    const/4 v2, 0x0

    invoke-virtual {v10, v2}, Lv0/r;->p(Z)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    move-object/from16 v9, v21

    const/4 v1, 0x0

    goto :goto_10

    :cond_15
    const v3, 0x57c4bae0

    invoke-virtual {v10, v3}, Lv0/r;->Z(I)V

    move-object/from16 v9, v21

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-nez v3, :cond_16

    if-ne v4, v14, :cond_17

    :cond_16
    new-instance v4, LX2/L0;

    const/4 v3, 0x0

    invoke-direct {v4, v9, v2, v3}, LX2/L0;-><init>(LY2/i;LY2/g;I)V

    invoke-virtual {v10, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_17
    move-object v3, v4

    check-cast v3, LK4/e;

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v10, v2}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v4, :cond_18

    if-ne v5, v14, :cond_19

    :cond_18
    new-instance v5, LX2/L0;

    const/4 v4, 0x1

    invoke-direct {v5, v9, v2, v4}, LX2/L0;-><init>(LY2/i;LY2/g;I)V

    invoke-virtual {v10, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_19
    move-object v4, v5

    check-cast v4, LK4/e;

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v14, :cond_1a

    new-instance v5, LU2/c;

    const/16 v6, 0x1c

    invoke-direct {v5, v1, v6}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1a
    check-cast v5, LK4/a;

    const/16 v6, 0xc00

    iget-object v1, v2, LY2/g;->b:Ljava/lang/String;

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v10

    invoke-static/range {v1 .. v6}, LX2/r;->b(Ljava/lang/String;LK4/e;LK4/e;LK4/a;Lv0/r;I)V

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    :goto_10
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_11

    :cond_1b
    move-object/from16 v9, v21

    const/4 v1, 0x0

    const v2, -0x60141639

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    goto :goto_10

    :goto_11
    invoke-interface {v15}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_21

    const v1, -0x5f21d944

    invoke-virtual {v10, v1}, Lv0/r;->Z(I)V

    invoke-virtual {v9}, LY2/i;->b()LY2/g;

    move-result-object v1

    if-eqz v1, :cond_1c

    iget-object v2, v1, LY2/g;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1d

    :cond_1c
    const/4 v1, 0x0

    goto :goto_12

    :cond_1d
    const v2, 0x57c5272f

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v10, v1}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v10, v9}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-nez v2, :cond_1e

    if-ne v3, v14, :cond_1f

    :cond_1e
    new-instance v3, LE0/f;

    const/16 v2, 0x8

    invoke-direct {v3, v1, v9, v15, v2}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_1f
    move-object v2, v3

    check-cast v2, LK4/c;

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_20

    new-instance v3, LU2/c;

    const/16 v4, 0x1d

    invoke-direct {v3, v15, v4}, LU2/c;-><init>(Lv0/Y;I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_20
    check-cast v3, LK4/a;

    iget-object v1, v1, LY2/g;->b:Ljava/lang/String;

    const/4 v4, 0x0

    const/16 v6, 0x180

    const/16 v7, 0x8

    move-object v5, v10

    invoke-static/range {v1 .. v7}, LX2/q;->a(Ljava/lang/String;LK4/c;LK4/a;Ljava/lang/String;Lv0/r;II)V

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_13

    :goto_12
    const v2, 0x57c52290

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v15, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :goto_13
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_14

    :cond_21
    const/4 v1, 0x0

    const v2, -0x60141639

    invoke-virtual {v10, v2}, Lv0/r;->Z(I)V

    goto :goto_13

    :goto_14
    invoke-interface/range {v30 .. v30}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/high16 v2, 0x43a00000    # 320.0f

    const/4 v3, 0x0

    const/4 v4, 0x4

    invoke-static {v12, v2, v3, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v14, :cond_22

    new-instance v3, LR/F0;

    const/4 v4, 0x6

    invoke-direct {v3, v4}, LR/F0;-><init>(I)V

    invoke-virtual {v10, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_22
    check-cast v3, LK4/c;

    invoke-static {v2, v3}, LQ/K;->j(LR/i0;LK4/c;)LQ/P;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static {v11, v3, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v6

    const/4 v3, 0x2

    invoke-static {v6, v3}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v4

    invoke-virtual {v2, v4}, LQ/P;->a(LQ/P;)LQ/P;

    move-result-object v3

    const/high16 v2, 0x43be0000    # 380.0f

    const/4 v4, 0x4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v2, v5, v4}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    invoke-virtual {v10}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v14, :cond_23

    new-instance v4, LR/F0;

    const/4 v5, 0x6

    invoke-direct {v4, v5}, LR/F0;-><init>(I)V

    invoke-virtual {v10, v4}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_23
    check-cast v4, LK4/c;

    invoke-static {v4, v2}, LQ/K;->l(LK4/c;LR/z;)LQ/Q;

    move-result-object v2

    const/16 v4, 0xa0

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static {v4, v5, v7, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v4

    const/4 v5, 0x2

    invoke-static {v4, v5}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    invoke-virtual {v2, v4}, LQ/Q;->a(LQ/Q;)LQ/Q;

    move-result-object v4

    new-instance v2, LA1/a;

    const/4 v5, 0x7

    move-object/from16 v6, v30

    invoke-direct {v2, v9, v5, v6}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v5, -0x17edd335

    invoke-static {v5, v2, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v5, 0x0

    const v8, 0x30d80

    const/16 v11, 0x12

    move-object v7, v10

    move-object v12, v9

    move v9, v11

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    iget-object v1, v0, LX2/H0;->Y:Lv0/Y;

    invoke-interface {v1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v2, 0x12c

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/4 v6, 0x2

    invoke-static {v2, v6}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v7

    const/16 v2, 0xc8

    invoke-static {v2, v3, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v6}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    new-instance v2, LL2/r;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v12}, LL2/r;-><init>(ILjava/lang/Object;)V

    const v3, 0x4213478c    # 36.81987f

    invoke-static {v3, v2, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v5, 0x0

    const v8, 0x30d80

    const/16 v9, 0x12

    move-object v3, v7

    move-object v7, v10

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/16 v2, 0x104

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    const/4 v6, 0x2

    invoke-static {v2, v6}, LQ/K;->c(LR/D0;I)LQ/P;

    move-result-object v7

    const/16 v2, 0xdc

    invoke-static {v2, v3, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    invoke-static {v2, v6}, LQ/K;->d(LR/D0;I)LQ/Q;

    move-result-object v4

    new-instance v2, LA1/a;

    iget-object v3, v0, LX2/H0;->Z:LY2/l;

    const/16 v5, 0x8

    invoke-direct {v2, v3, v5, v13}, LA1/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const v3, -0x63eb9db3

    invoke-static {v3, v2, v10}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v6

    const/4 v2, 0x0

    const/4 v5, 0x0

    const v8, 0x30d80

    const/16 v9, 0x12

    move-object v3, v7

    move-object v7, v10

    invoke-static/range {v1 .. v9}, Landroidx/compose/animation/b;->c(ZLH0/q;LQ/P;LQ/Q;Ljava/lang/String;LD0/g;Lv0/r;II)V

    const/4 v1, 0x0

    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_3

    :goto_15
    invoke-virtual {v10, v1}, Lv0/r;->p(Z)V

    goto :goto_16

    :cond_24
    move-object/from16 v17, v14

    invoke-virtual {v10}, Lv0/r;->U()V

    :goto_16
    return-object v17
.end method
