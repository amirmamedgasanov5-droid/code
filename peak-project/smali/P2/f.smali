.class public final synthetic LP2/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LT/H0;

.field public final synthetic J:I

.field public final synthetic K:LP2/b;

.field public final synthetic L:LK4/c;

.field public final synthetic M:LK4/c;

.field public final synthetic N:LK4/c;


# direct methods
.method public synthetic constructor <init>(LT/H0;ILP2/b;LK4/c;LK4/c;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/f;->I:LT/H0;

    iput p2, p0, LP2/f;->J:I

    iput-object p3, p0, LP2/f;->K:LP2/b;

    iput-object p4, p0, LP2/f;->L:LK4/c;

    iput-object p5, p0, LP2/f;->M:LK4/c;

    iput-object p6, p0, LP2/f;->N:LK4/c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, LL2/f;

    move-object/from16 v15, p2

    check-cast v15, Lv0/r;

    move-object/from16 v2, p3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const-string v3, "$this$FigmaFrame"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x6

    if-nez v3, :cond_1

    invoke-virtual {v15, v1}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_0

    :cond_0
    const/4 v3, 0x2

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    and-int/lit8 v3, v2, 0x13

    const/16 v4, 0x12

    const/4 v13, 0x0

    const/4 v12, 0x1

    if-eq v3, v4, :cond_2

    move v3, v12

    goto :goto_1

    :cond_2
    move v3, v13

    :goto_1
    and-int/2addr v2, v12

    invoke-virtual {v15, v2, v3}, Lv0/r;->R(IZ)Z

    move-result v2

    if-eqz v2, :cond_13

    sget-object v11, LH0/n;->a:LH0/n;

    const/16 v2, 0xa2

    int-to-float v2, v2

    iget v1, v1, LL2/f;->b:F

    add-float v10, v2, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/16 v8, 0xd

    move-object v3, v11

    move v5, v10

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v2

    sget-object v3, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-interface {v2, v3}, LH0/q;->c(LH0/q;)LH0/q;

    move-result-object v2

    iget-object v3, v0, LP2/f;->I:LT/H0;

    invoke-static {v2, v3}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v2

    sget-object v3, LH0/c;->I:LH0/h;

    invoke-static {v3, v13}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v3

    iget-wide v4, v15, Lv0/r;->T:J

    invoke-static {v4, v5}, Ljava/lang/Long;->hashCode(J)I

    move-result v4

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v5

    invoke-static {v2, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v2

    sget-object v6, Lg1/k;->f:Lg1/j;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v6, v15, Lv0/r;->S:Z

    if-eqz v6, :cond_3

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_2

    :cond_3
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_2
    sget-object v8, Lg1/j;->f:Lg1/h;

    invoke-static {v8, v3, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v7, Lg1/j;->e:Lg1/h;

    invoke-static {v7, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v6, Lg1/j;->g:Lg1/h;

    iget-boolean v3, v15, Lv0/r;->S:Z

    if-nez v3, :cond_4

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    :cond_4
    invoke-static {v4, v15, v4, v6}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_5
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v2, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget v4, v0, LP2/f;->J:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v3

    sget-object v14, Lv0/n;->a:Lv0/U;

    if-ne v3, v14, :cond_6

    new-instance v3, LN2/p;

    const/16 v13, 0x9

    invoke-direct {v3, v13}, LN2/p;-><init>(I)V

    invoke-virtual {v15, v3}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_6
    move-object v13, v3

    check-cast v13, LK4/c;

    new-instance v3, LP2/g;

    iget-object v12, v0, LP2/f;->L:LK4/c;

    move/from16 v16, v4

    iget-object v4, v0, LP2/f;->M:LK4/c;

    move-object/from16 v17, v5

    iget-object v5, v0, LP2/f;->K:LP2/b;

    invoke-direct {v3, v5, v12, v4}, LP2/g;-><init>(LP2/b;LK4/c;LK4/c;)V

    const v4, -0x5c857f1

    invoke-static {v4, v3, v15}, LD0/m;->d(ILx4/c;Lv0/r;)LD0/g;

    move-result-object v12

    const-string v18, "analyticsTab"

    const/16 v19, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v20, 0x186180

    const/16 v21, 0x2a

    move/from16 v27, v16

    move-object v4, v13

    move-object/from16 v13, v17

    move-object/from16 v28, v6

    move-object/from16 v6, v18

    move-object/from16 v29, v7

    move-object/from16 v7, v19

    move-object/from16 v30, v8

    move-object v8, v12

    move-object v12, v9

    move-object v9, v15

    move/from16 v31, v10

    move/from16 v10, v20

    move-object/from16 v16, v14

    move-object v14, v11

    move/from16 v11, v21

    invoke-static/range {v2 .. v11}, Landroidx/compose/animation/a;->b(Ljava/lang/Object;LH0/q;LK4/c;LH0/d;Ljava/lang/String;LK4/c;LD0/g;Lv0/r;II)V

    const/4 v4, 0x1

    invoke-virtual {v15, v4}, Lv0/r;->p(Z)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v14, v2}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v2

    move/from16 v3, v31

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    sget-wide v5, LO2/a;->a:J

    sget-object v3, LO0/q;->a:LO0/L;

    invoke-static {v2, v5, v6, v3}, Landroidx/compose/foundation/a;->a(LH0/q;JLO0/P;)LH0/q;

    move-result-object v2

    const/4 v5, 0x0

    invoke-static {v2, v15, v5}, LY/l;->a(LH0/q;Lv0/r;I)V

    sget-object v22, LO2/b;->b:Lr1/N;

    sget-wide v31, LO2/a;->i:J

    const/16 v2, 0x10

    int-to-float v11, v2

    const/16 v2, 0x3c

    int-to-float v2, v2

    add-float/2addr v2, v1

    invoke-static {v14, v11, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v3

    const/16 v21, 0x0

    const/16 v24, 0x186

    const-string v2, "analytics"

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v17, 0x0

    move/from16 v34, v11

    move-object/from16 v33, v12

    move-wide/from16 v11, v17

    const/16 v17, 0x0

    move/from16 v35, v5

    move-object v5, v13

    move-object/from16 v13, v17

    move-object/from16 v36, v14

    move-object/from16 v37, v16

    move-object/from16 v14, v17

    const-wide/16 v16, 0x0

    move-object/from16 p1, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v25, 0x180000

    const v26, 0xfff8

    move-object/from16 v38, v5

    move-wide/from16 v4, v31

    move-object/from16 v23, p1

    invoke-static/range {v2 .. v26}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v2, 0x69

    int-to-float v2, v2

    add-float/2addr v2, v1

    move/from16 v3, v34

    move-object/from16 v1, v36

    invoke-static {v1, v3, v2}, Landroidx/compose/foundation/layout/b;->e(LH0/q;FF)LH0/q;

    move-result-object v1

    const/16 v2, 0x8

    int-to-float v2, v2

    invoke-static {v2}, LY/i;->g(F)LY/g;

    move-result-object v2

    sget-object v3, LH0/c;->R:LH0/g;

    const/4 v4, 0x6

    move-object/from16 v9, p1

    invoke-static {v2, v3, v9, v4}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v2

    iget-wide v3, v9, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v9}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v1, v9}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v1

    invoke-virtual {v9}, Lv0/r;->d0()V

    iget-boolean v5, v9, Lv0/r;->S:Z

    if-eqz v5, :cond_7

    move-object/from16 v5, v33

    invoke-virtual {v9, v5}, Lv0/r;->k(LK4/a;)V

    :goto_3
    move-object/from16 v5, v30

    goto :goto_4

    :cond_7
    invoke-virtual {v9}, Lv0/r;->n0()V

    goto :goto_3

    :goto_4
    invoke-static {v5, v2, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v2, v29

    invoke-static {v2, v4, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v2, v9, Lv0/r;->S:Z

    if-nez v2, :cond_8

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    :cond_8
    move-object/from16 v2, v28

    goto :goto_6

    :cond_9
    :goto_5
    move-object/from16 v2, v38

    goto :goto_7

    :goto_6
    invoke-static {v3, v9, v3, v2}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_5

    :goto_7
    invoke-static {v2, v1, v9}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move/from16 v1, v27

    if-nez v1, :cond_a

    const/4 v3, 0x1

    goto :goto_8

    :cond_a
    move/from16 v3, v35

    :goto_8
    const/16 v2, 0x64

    int-to-float v2, v2

    new-instance v4, LD1/f;

    invoke-direct {v4, v2}, LD1/f;-><init>(F)V

    iget-object v10, v0, LP2/f;->N:LK4/c;

    invoke-virtual {v9, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v11, v37

    if-nez v2, :cond_b

    if-ne v5, v11, :cond_c

    :cond_b
    new-instance v5, LP2/h;

    const/4 v2, 0x0

    invoke-direct {v5, v2, v10}, LP2/h;-><init>(ILK4/c;)V

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_c
    check-cast v5, LK4/a;

    const/16 v7, 0x186

    const/4 v8, 0x0

    const-string v2, "exercises"

    move-object v6, v9

    invoke-static/range {v2 .. v8}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    const/4 v12, 0x1

    if-ne v1, v12, :cond_d

    move v3, v12

    goto :goto_9

    :cond_d
    move/from16 v3, v35

    :goto_9
    const/16 v2, 0x5f

    int-to-float v2, v2

    new-instance v4, LD1/f;

    invoke-direct {v4, v2}, LD1/f;-><init>(F)V

    invoke-virtual {v9, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v5

    if-nez v2, :cond_e

    if-ne v5, v11, :cond_f

    :cond_e
    new-instance v5, LP2/h;

    const/4 v2, 0x1

    invoke-direct {v5, v2, v10}, LP2/h;-><init>(ILK4/c;)V

    invoke-virtual {v9, v5}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_f
    check-cast v5, LK4/a;

    const/16 v7, 0x186

    const/4 v8, 0x0

    const-string v2, "muscles"

    move-object v6, v9

    invoke-static/range {v2 .. v8}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    const/4 v2, 0x2

    if-ne v1, v2, :cond_10

    move v3, v12

    goto :goto_a

    :cond_10
    move/from16 v3, v35

    :goto_a
    const/16 v1, 0x66

    int-to-float v1, v1

    new-instance v4, LD1/f;

    invoke-direct {v4, v1}, LD1/f;-><init>(F)V

    invoke-virtual {v9, v10}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v9}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v2

    if-nez v1, :cond_11

    if-ne v2, v11, :cond_12

    :cond_11
    new-instance v2, LP2/h;

    const/4 v1, 0x2

    invoke-direct {v2, v1, v10}, LP2/h;-><init>(ILK4/c;)V

    invoke-virtual {v9, v2}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_12
    move-object v5, v2

    check-cast v5, LK4/a;

    const/16 v7, 0x186

    const/4 v8, 0x0

    const-string v2, "workouts"

    move-object v6, v9

    invoke-static/range {v2 .. v8}, LP2/i;->b(Ljava/lang/String;ZLD1/f;LK4/a;Lv0/r;II)V

    invoke-virtual {v9, v12}, Lv0/r;->p(Z)V

    goto :goto_b

    :cond_13
    move-object v9, v15

    invoke-virtual {v9}, Lv0/r;->U()V

    :goto_b
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
