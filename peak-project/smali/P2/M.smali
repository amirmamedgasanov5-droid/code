.class public final synthetic LP2/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public final synthetic I:LY2/f;

.field public final synthetic J:LP2/j0;

.field public final synthetic K:LK4/a;

.field public final synthetic L:I

.field public final synthetic M:LK4/c;


# direct methods
.method public synthetic constructor <init>(LY2/f;LP2/j0;LK4/a;ILK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/M;->I:LY2/f;

    iput-object p2, p0, LP2/M;->J:LP2/j0;

    iput-object p3, p0, LP2/M;->K:LK4/a;

    iput p4, p0, LP2/M;->L:I

    iput-object p5, p0, LP2/M;->M:LK4/c;

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 47

    move-object/from16 v0, p0

    const/4 v2, 0x1

    const/4 v4, 0x6

    move-object/from16 v5, p1

    check-cast v5, LL2/f;

    move-object/from16 v8, p2

    check-cast v8, Lv0/r;

    move-object/from16 v6, p3

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const-string v7, "$this$FigmaFrame"

    invoke-static {v5, v7}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v7, v6, 0x6

    if-nez v7, :cond_1

    invoke-virtual {v8, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x4

    goto :goto_0

    :cond_0
    const/4 v7, 0x2

    :goto_0
    or-int/2addr v6, v7

    :cond_1
    and-int/lit8 v7, v6, 0x13

    const/16 v9, 0x12

    const/4 v15, 0x0

    if-eq v7, v9, :cond_2

    move v7, v2

    goto :goto_1

    :cond_2
    move v7, v15

    :goto_1
    and-int/2addr v6, v2

    invoke-virtual {v8, v6, v7}, Lv0/r;->R(IZ)Z

    move-result v6

    if-eqz v6, :cond_1f

    iget-object v6, v0, LP2/M;->I:LY2/f;

    iget-object v7, v6, LY2/f;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-wide/16 v11, 0x0

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, LY2/g;

    iget-object v13, v13, LY2/g;->c:Ljava/util/List;

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_3
    :goto_3
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, LY2/h;

    iget-boolean v10, v10, LY2/h;->d:Z

    if-nez v10, :cond_3

    invoke-virtual {v14, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_4
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const-wide/16 v13, 0x0

    :goto_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_5

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LY2/h;

    iget v1, v10, LY2/h;->b:F

    iget v10, v10, LY2/h;->c:I

    int-to-float v10, v10

    mul-float/2addr v1, v10

    float-to-double v2, v1

    add-double/2addr v13, v2

    const/4 v2, 0x1

    goto :goto_4

    :cond_5
    add-double/2addr v11, v13

    const/4 v2, 0x1

    goto :goto_2

    :cond_6
    double-to-float v1, v11

    iget-object v2, v6, LY2/f;->c:Ljava/util/List;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v9, v15

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LY2/g;

    iget-object v7, v7, LY2/g;->c:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    add-int/2addr v9, v7

    goto :goto_5

    :cond_7
    const/16 v3, 0x35

    int-to-float v3, v3

    iget v5, v5, LL2/f;->b:F

    add-float/2addr v3, v5

    sget-object v5, LH0/n;->a:LH0/n;

    sget-object v7, Landroidx/compose/foundation/layout/c;->c:Landroidx/compose/foundation/layout/FillElement;

    invoke-static {v8}, LO3/M3;->a(Lv0/r;)LT/H0;

    move-result-object v10

    invoke-static {v7, v10}, LO3/M3;->b(LH0/q;LT/H0;)LH0/q;

    move-result-object v7

    const/16 v10, 0x14

    int-to-float v10, v10

    const/4 v11, 0x0

    const/4 v12, 0x2

    invoke-static {v10, v11, v12, v7}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v7

    sget-object v10, LY/i;->c:LY/d;

    sget-object v14, LH0/c;->U:LH0/f;

    invoke-static {v10, v14, v8, v15}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v10

    iget-wide v11, v8, Lv0/r;->T:J

    invoke-static {v11, v12}, Ljava/lang/Long;->hashCode(J)I

    move-result v11

    invoke-virtual {v8}, Lv0/r;->l()Lv0/l0;

    move-result-object v12

    invoke-static {v7, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    sget-object v13, Lg1/k;->f:Lg1/j;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v13, Lg1/j;->b:Lg1/i;

    invoke-virtual {v8}, Lv0/r;->d0()V

    iget-boolean v4, v8, Lv0/r;->S:Z

    if-eqz v4, :cond_8

    invoke-virtual {v8, v13}, Lv0/r;->k(LK4/a;)V

    goto :goto_6

    :cond_8
    invoke-virtual {v8}, Lv0/r;->n0()V

    :goto_6
    sget-object v4, Lg1/j;->f:Lg1/h;

    invoke-static {v4, v10, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v10, Lg1/j;->e:Lg1/h;

    invoke-static {v10, v12, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lg1/j;->g:Lg1/h;

    iget-boolean v15, v8, Lv0/r;->S:Z

    if-nez v15, :cond_9

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v15

    move/from16 p2, v9

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v15, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    goto :goto_7

    :cond_9
    move/from16 p2, v9

    :goto_7
    invoke-static {v11, v8, v11, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_a
    sget-object v9, Lg1/j;->d:Lg1/h;

    invoke-static {v9, v7, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v8}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v11, 0x1f

    int-to-float v11, v11

    invoke-static {v7, v11}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v7

    sget-object v11, LH0/c;->I:LH0/h;

    const/4 v15, 0x0

    invoke-static {v11, v15}, LY/l;->d(LH0/d;Z)Le1/L;

    move-result-object v11

    move-object/from16 p1, v4

    iget-wide v3, v8, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v8}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v7, v8}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v7

    invoke-virtual {v8}, Lv0/r;->d0()V

    iget-boolean v15, v8, Lv0/r;->S:Z

    if-eqz v15, :cond_b

    invoke-virtual {v8, v13}, Lv0/r;->k(LK4/a;)V

    :goto_8
    move-object/from16 v15, p1

    goto :goto_9

    :cond_b
    invoke-virtual {v8}, Lv0/r;->n0()V

    goto :goto_8

    :goto_9
    invoke-static {v15, v11, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v10, v4, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v8, Lv0/r;->S:Z

    if-nez v4, :cond_c

    invoke-virtual {v8}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v4, v11}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    :cond_c
    invoke-static {v3, v8, v3, v12}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_d
    invoke-static {v9, v7, v8}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v3, Landroidx/compose/foundation/layout/a;->a:Landroidx/compose/foundation/layout/a;

    iget-object v4, v0, LP2/M;->J:LP2/j0;

    move-object/from16 p1, v8

    iget-wide v7, v4, LP2/j0;->a:J

    invoke-static {v7, v8}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, LP2/i0;->i(LY2/f;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v26, LO2/b;->b:Lr1/N;

    sget-wide v31, LO0/u;->c:J

    const/4 v7, 0x7

    int-to-float v7, v7

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v17, 0x0

    const/16 v21, 0xd

    move-object/from16 v16, v5

    move/from16 v18, v7

    invoke-static/range {v16 .. v21}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v7

    const/16 v8, 0xca

    int-to-float v8, v8

    invoke-static {v7, v8}, Landroidx/compose/foundation/layout/c;->o(LH0/q;F)LH0/q;

    move-result-object v7

    const/16 v25, 0x0

    const/16 v28, 0x1b0

    const-wide/16 v16, 0x0

    move-object v8, v10

    move-wide/from16 v10, v16

    const/16 v16, 0x0

    move-object/from16 v33, v12

    move-object/from16 v12, v16

    move-object/from16 v34, v13

    move-object/from16 v13, v16

    move-object/from16 v35, v14

    move-object/from16 v14, v16

    const-wide/16 v16, 0x0

    move-object/from16 v36, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x2

    const/16 v22, 0x0

    const/16 v23, 0x1

    const/16 v24, 0x0

    const v29, 0x180c30

    const v30, 0xd7f8

    move-object/from16 v37, p1

    move/from16 v38, p2

    move-object/from16 v39, v8

    move-object/from16 v40, v9

    move-wide/from16 v8, v31

    move-object/from16 v27, v37

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    sget-object v6, LH0/c;->K:LH0/h;

    invoke-virtual {v3, v5, v6}, Landroidx/compose/foundation/layout/a;->c(LH0/q;LH0/h;)LH0/q;

    move-result-object v3

    iget-object v6, v0, LP2/M;->K:LK4/a;

    move-object/from16 v15, v37

    const/4 v14, 0x0

    invoke-static {v6, v3, v15, v14}, LP2/i0;->c(LK4/a;LH0/q;Lv0/r;I)V

    const/4 v3, 0x1

    invoke-virtual {v15, v3}, Lv0/r;->p(Z)V

    const/16 v3, 0x15

    int-to-float v3, v3

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v3

    invoke-static {v3, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v6

    const/16 v3, 0xc

    int-to-float v3, v3

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v7

    sget-object v13, LH0/c;->R:LH0/g;

    const/4 v8, 0x6

    invoke-static {v7, v13, v15, v8}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v7

    iget-wide v8, v15, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v6, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v10, v15, Lv0/r;->S:Z

    if-eqz v10, :cond_e

    move-object/from16 v12, v34

    invoke-virtual {v15, v12}, Lv0/r;->k(LK4/a;)V

    :goto_a
    move-object/from16 v11, v36

    goto :goto_b

    :cond_e
    move-object/from16 v12, v34

    invoke-virtual {v15}, Lv0/r;->n0()V

    goto :goto_a

    :goto_b
    invoke-static {v11, v7, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v10, v39

    invoke-static {v10, v9, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-nez v7, :cond_f

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    :cond_f
    move-object/from16 v9, v33

    goto :goto_d

    :cond_10
    move-object/from16 v9, v33

    :goto_c
    move-object/from16 v8, v40

    goto :goto_e

    :goto_d
    invoke-static {v8, v15, v8, v9}, LA/f;->t(ILv0/r;ILg1/h;)V

    goto :goto_c

    :goto_e
    invoke-static {v8, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget v4, v4, LP2/j0;->d:I

    const-string v6, " m"

    const/16 v7, 0x3c

    if-lt v4, v7, :cond_11

    div-int/lit8 v14, v4, 0x3c

    rem-int/2addr v4, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "h "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_f
    move-object v7, v4

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_10

    :cond_11
    invoke-static {v4, v6}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :goto_10
    invoke-static {v4}, LY/j0;->a(F)LH0/q;

    move-result-object v14

    const-string v6, "Duration"

    const-wide/16 v16, 0x0

    const/4 v4, 0x6

    const/16 v18, 0x8

    move-object/from16 v41, v8

    move-object v8, v14

    move-object/from16 v42, v9

    move-object v14, v10

    move-wide/from16 v9, v16

    move-object/from16 v43, v11

    move-object v11, v15

    move-object/from16 v44, v12

    move v12, v4

    move-object v4, v13

    move/from16 v13, v18

    invoke-static/range {v6 .. v13}, LP2/i0;->e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V

    sget-object v6, LJ2/e;->a:LJ2/e;

    invoke-static {v1}, LJ2/e;->f(F)Ljava/lang/String;

    move-result-object v7

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, LY/j0;->a(F)LH0/q;

    move-result-object v8

    const-string v6, "Volume"

    const-wide/16 v9, 0x0

    const/4 v12, 0x6

    const/16 v13, 0x8

    invoke-static/range {v6 .. v13}, LP2/i0;->e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v1, 0x1

    invoke-virtual {v15, v1}, Lv0/r;->p(Z)V

    invoke-static {v5, v3}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v1

    invoke-static {v1, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v5, v1}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v6

    invoke-static {v3}, LY/i;->g(F)LY/g;

    move-result-object v1

    const/4 v3, 0x6

    invoke-static {v1, v4, v15, v3}, LY/g0;->a(LY/f;LH0/g;Lv0/r;I)LY/i0;

    move-result-object v1

    iget-wide v3, v15, Lv0/r;->T:J

    invoke-static {v3, v4}, Ljava/lang/Long;->hashCode(J)I

    move-result v3

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v4

    invoke-static {v6, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v7, v15, Lv0/r;->S:Z

    if-eqz v7, :cond_12

    move-object/from16 v13, v44

    invoke-virtual {v15, v13}, Lv0/r;->k(LK4/a;)V

    :goto_11
    move-object/from16 v12, v43

    goto :goto_12

    :cond_12
    move-object/from16 v13, v44

    invoke-virtual {v15}, Lv0/r;->n0()V

    goto :goto_11

    :goto_12
    invoke-static {v12, v1, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    invoke-static {v14, v4, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v1, v15, Lv0/r;->S:Z

    if-nez v1, :cond_13

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    :cond_13
    move-object/from16 v1, v42

    goto :goto_13

    :cond_14
    move-object/from16 v3, v41

    move-object/from16 v1, v42

    goto :goto_14

    :goto_13
    invoke-static {v3, v15, v3, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    move-object/from16 v3, v41

    :goto_14
    invoke-static {v3, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move/from16 v9, v38

    const/4 v4, 0x1

    if-ne v9, v4, :cond_15

    const-string v4, "1 set"

    :goto_15
    move-object v7, v4

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_16

    :cond_15
    const-string v4, " sets"

    invoke-static {v9, v4}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_15

    :goto_16
    invoke-static {v4}, LY/j0;->a(F)LH0/q;

    move-result-object v8

    const-string v6, "Sets"

    const-wide/16 v9, 0x0

    const/4 v4, 0x6

    const/16 v16, 0x8

    move-object v11, v15

    move-object/from16 v45, v12

    move v12, v4

    move-object v4, v13

    move/from16 v13, v16

    invoke-static/range {v6 .. v13}, LP2/i0;->e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V

    iget v6, v0, LP2/M;->L:I

    if-lez v6, :cond_16

    const-string v7, " new PRs"

    invoke-static {v6, v7}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_17
    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_18

    :cond_16
    const-string v7, "no new PRs"

    goto :goto_17

    :goto_18
    invoke-static {v8}, LY/j0;->a(F)LH0/q;

    move-result-object v8

    if-lez v6, :cond_17

    sget-wide v9, LP2/i0;->c:J

    goto :goto_19

    :cond_17
    move-wide/from16 v9, v31

    :goto_19
    const/4 v12, 0x6

    const/4 v13, 0x0

    const-string v6, "PRs"

    move-object v11, v15

    invoke-static/range {v6 .. v13}, LP2/i0;->e(Ljava/lang/String;Ljava/lang/String;LH0/q;JLv0/r;II)V

    const/4 v6, 0x1

    invoke-virtual {v15, v6}, Lv0/r;->p(Z)V

    const/16 v6, 0x28

    int-to-float v6, v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v6

    invoke-static {v6, v15}, LY/c;->d(LH0/q;Lv0/r;)V

    sget-object v26, LO2/b;->c:Lr1/N;

    const/16 v25, 0x0

    const/16 v28, 0x186

    const-string v6, "Exercise list"

    const/4 v7, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v8, 0x0

    move-object/from16 v46, v14

    const/4 v9, 0x0

    move-object v14, v8

    const-wide/16 v16, 0x0

    move-object v8, v15

    move-wide/from16 v15, v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/high16 v29, 0x180000

    const v30, 0xfffa

    move-object/from16 v37, v8

    move-wide/from16 v8, v31

    move-object/from16 v27, v37

    invoke-static/range {v6 .. v30}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/16 v6, 0x1b

    int-to-float v6, v6

    invoke-static {v5, v6}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v6

    move-object/from16 v7, v37

    invoke-static {v6, v7}, LY/c;->d(LH0/q;Lv0/r;)V

    const/16 v6, 0x8

    int-to-float v6, v6

    invoke-static {v6}, LY/i;->g(F)LY/g;

    move-result-object v6

    move-object/from16 v8, v35

    const/4 v9, 0x6

    invoke-static {v6, v8, v7, v9}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v6

    iget-wide v8, v7, Lv0/r;->T:J

    invoke-static {v8, v9}, Ljava/lang/Long;->hashCode(J)I

    move-result v8

    invoke-virtual {v7}, Lv0/r;->l()Lv0/l0;

    move-result-object v9

    invoke-static {v5, v7}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v10

    invoke-virtual {v7}, Lv0/r;->d0()V

    iget-boolean v11, v7, Lv0/r;->S:Z

    if-eqz v11, :cond_18

    invoke-virtual {v7, v4}, Lv0/r;->k(LK4/a;)V

    :goto_1a
    move-object/from16 v4, v45

    goto :goto_1b

    :cond_18
    invoke-virtual {v7}, Lv0/r;->n0()V

    goto :goto_1a

    :goto_1b
    invoke-static {v4, v6, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    move-object/from16 v4, v46

    invoke-static {v4, v9, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    iget-boolean v4, v7, Lv0/r;->S:Z

    if-nez v4, :cond_19

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1a

    :cond_19
    invoke-static {v8, v7, v8, v1}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_1a
    invoke-static {v3, v10, v7}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    const v1, 0x266e022d

    invoke-virtual {v7, v1}, Lv0/r;->Z(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v15, 0x0

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x1

    add-int/lit8 v4, v15, 0x1

    if-ltz v15, :cond_1d

    check-cast v2, LY2/g;

    iget-object v3, v0, LP2/M;->M:LK4/c;

    invoke-virtual {v7, v3}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v7, v15}, Lv0/r;->d(I)Z

    move-result v8

    or-int/2addr v6, v8

    invoke-virtual {v7}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    if-nez v6, :cond_1c

    sget-object v6, Lv0/n;->a:Lv0/U;

    if-ne v8, v6, :cond_1b

    goto :goto_1d

    :cond_1b
    const/4 v6, 0x2

    goto :goto_1e

    :cond_1c
    :goto_1d
    new-instance v8, LM2/w;

    const/4 v6, 0x2

    invoke-direct {v8, v15, v6, v3}, LM2/w;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v7, v8}, Lv0/r;->k0(Ljava/lang/Object;)V

    :goto_1e
    check-cast v8, LK4/a;

    const/4 v3, 0x0

    invoke-static {v2, v8, v7, v3}, LP2/i0;->a(LY2/g;LK4/a;Lv0/r;I)V

    move v15, v4

    goto :goto_1c

    :cond_1d
    invoke-static {}, LP3/v5;->j()V

    const/4 v1, 0x0

    throw v1

    :cond_1e
    const/4 v3, 0x0

    invoke-virtual {v7, v3}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Lv0/r;->p(Z)V

    const/16 v2, 0x8c

    int-to-float v2, v2

    invoke-static {v5, v2}, Landroidx/compose/foundation/layout/c;->e(LH0/q;F)LH0/q;

    move-result-object v2

    invoke-static {v2, v7}, LY/c;->d(LH0/q;Lv0/r;)V

    invoke-virtual {v7, v1}, Lv0/r;->p(Z)V

    goto :goto_1f

    :cond_1f
    move-object v7, v8

    invoke-virtual {v7}, Lv0/r;->U()V

    :goto_1f
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
