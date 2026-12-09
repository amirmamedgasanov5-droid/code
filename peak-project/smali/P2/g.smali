.class public final synthetic LP2/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/g;


# instance fields
.field public final synthetic I:LP2/b;

.field public final synthetic J:LK4/c;

.field public final synthetic K:LK4/c;


# direct methods
.method public synthetic constructor <init>(LP2/b;LK4/c;LK4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP2/g;->I:LP2/b;

    iput-object p2, p0, LP2/g;->J:LK4/c;

    iput-object p3, p0, LP2/g;->K:LK4/c;

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 32

    move-object/from16 v0, p0

    const/4 v2, 0x1

    move-object/from16 v3, p1

    check-cast v3, LQ/l;

    move-object/from16 v4, p2

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v15, p3

    check-cast v15, Lv0/r;

    move-object/from16 v5, p4

    check-cast v5, Ljava/lang/Integer;

    const-string v5, "$this$AnimatedContent"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, LH0/n;->a:LH0/n;

    const/16 v5, 0x10

    int-to-float v5, v5

    const/4 v14, 0x0

    const/4 v13, 0x2

    invoke-static {v5, v14, v13, v3}, Landroidx/compose/foundation/layout/b;->j(FFILH0/q;)LH0/q;

    move-result-object v6

    const/16 v7, 0x8c

    int-to-float v10, v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v11, 0x7

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v6

    invoke-static {v5}, LY/i;->g(F)LY/g;

    move-result-object v5

    sget-object v7, LH0/c;->U:LH0/f;

    const/4 v8, 0x6

    invoke-static {v5, v7, v15, v8}, LY/s;->a(LY/h;LH0/f;Lv0/r;I)LY/u;

    move-result-object v5

    iget-wide v7, v15, Lv0/r;->T:J

    invoke-static {v7, v8}, Ljava/lang/Long;->hashCode(J)I

    move-result v7

    invoke-virtual {v15}, Lv0/r;->l()Lv0/l0;

    move-result-object v8

    invoke-static {v6, v15}, LH0/a;->d(LH0/q;Lv0/r;)LH0/q;

    move-result-object v6

    sget-object v9, Lg1/k;->f:Lg1/j;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v9, Lg1/j;->b:Lg1/i;

    invoke-virtual {v15}, Lv0/r;->d0()V

    iget-boolean v10, v15, Lv0/r;->S:Z

    if-eqz v10, :cond_0

    invoke-virtual {v15, v9}, Lv0/r;->k(LK4/a;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v15}, Lv0/r;->n0()V

    :goto_0
    sget-object v9, Lg1/j;->f:Lg1/h;

    invoke-static {v9, v5, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->e:Lg1/h;

    invoke-static {v5, v8, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v5, Lg1/j;->g:Lg1/h;

    iget-boolean v8, v15, Lv0/r;->S:Z

    if-nez v8, :cond_1

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_2

    :cond_1
    invoke-static {v7, v15, v7, v5}, LA/f;->t(ILv0/r;ILg1/h;)V

    :cond_2
    sget-object v5, Lg1/j;->d:Lg1/h;

    invoke-static {v5, v6, v15}, Lv0/b;->y(LK4/e;Ljava/lang/Object;Lv0/r;)V

    sget-object v12, Lv0/n;->a:Lv0/U;

    const/16 v16, 0x0

    iget-object v11, v0, LP2/g;->I:LP2/b;

    const/16 v10, 0xe

    const/16 v9, 0x9

    if-eqz v4, :cond_d

    const-string v14, " sets \u00b7 "

    if-eq v4, v2, :cond_7

    const v5, -0x2cbf2a98

    invoke-virtual {v15, v5}, Lv0/r;->Z(I)V

    iget-object v5, v11, LP2/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    const/4 v5, 0x0

    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v18, v5, 0x1

    if-ltz v5, :cond_5

    check-cast v6, LP2/j0;

    iget-wide v7, v6, LP2/j0;->a:J

    invoke-static {v7, v8}, LP2/c;->c(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v13, v6, LP2/j0;->b:I

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " exercises \u00b7 "

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v6, LP2/j0;->c:I

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v6, LP2/j0;->d:I

    const-string v1, " min"

    invoke-static {v8, v13, v1}, Lq/q;->c(Ljava/lang/StringBuilder;ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-wide v20, LO2/a;->j:J

    invoke-static {v5, v9}, Ljava/lang/Math;->min(II)I

    move-result v5

    mul-int/lit8 v5, v5, 0x23

    int-to-float v8, v10

    invoke-static {v3, v5, v8}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object v13

    iget-object v5, v0, LP2/g;->K:LK4/c;

    invoke-virtual {v15, v5}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v15, v6}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v22

    or-int v8, v8, v22

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v9

    if-nez v8, :cond_3

    if-ne v9, v12, :cond_4

    :cond_3
    new-instance v9, LG0/c;

    const/4 v8, 0x4

    invoke-direct {v9, v5, v8, v6}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v9}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_4
    move-object/from16 v22, v9

    check-cast v22, LK4/a;

    const/16 v23, 0xd80

    const/16 v24, 0x0

    const/4 v9, 0x1

    move-object v5, v7

    move-object v6, v1

    const/4 v1, 0x0

    move-wide/from16 v7, v20

    move-object v10, v13

    move-object v13, v11

    move-object/from16 v11, v22

    move-object/from16 v30, v12

    move-object v12, v15

    move-object v2, v13

    move/from16 v13, v23

    move-object/from16 v31, v14

    move/from16 v14, v24

    invoke-static/range {v5 .. v14}, LP2/i;->c(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;Lv0/r;II)V

    move-object v11, v2

    move/from16 v5, v18

    move-object/from16 v12, v30

    move-object/from16 v14, v31

    const/4 v2, 0x1

    const/16 v9, 0x9

    const/16 v10, 0xe

    const/4 v13, 0x2

    goto/16 :goto_1

    :cond_5
    invoke-static {}, LP3/v5;->j()V

    throw v16

    :cond_6
    move-object v2, v11

    const/4 v1, 0x0

    invoke-virtual {v15, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_8

    :cond_7
    move-object v2, v11

    move-object/from16 v31, v14

    const/4 v1, 0x0

    const v5, -0x2cc6d985

    invoke-virtual {v15, v5}, Lv0/r;->Z(I)V

    iget-object v5, v2, LP2/b;->c:Ljava/util/List;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move v7, v1

    :goto_2
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    add-int/lit8 v18, v7, 0x1

    if-ltz v7, :cond_b

    check-cast v5, LP2/H;

    iget-object v6, v5, LP2/H;->a:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "toLowerCase(...)"

    invoke-static {v6, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, LJ2/e;->a:LJ2/e;

    invoke-static {}, LJ2/e;->d()Z

    move-result v8

    iget v9, v5, LP2/H;->c:F

    const/high16 v10, 0x447a0000    # 1000.0f

    if-eqz v8, :cond_9

    invoke-static {v9}, LJ2/e;->a(F)F

    move-result v8

    cmpl-float v9, v8, v10

    if-ltz v9, :cond_8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-float/2addr v8, v10

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const/4 v10, 0x1

    invoke-static {v8, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    const-string v10, "%.1fk lb"

    invoke-static {v9, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_8
    float-to-int v8, v8

    const-string v9, " lb"

    :goto_3
    invoke-static {v8, v9}, LA/f;->j(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_9
    cmpl-float v8, v9, v10

    if-ltz v8, :cond_a

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    const/4 v10, 0x1

    invoke-static {v9, v10}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    const-string v10, "%.1f t"

    invoke-static {v8, v10, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_a
    float-to-int v8, v9

    const-string v9, " kg"

    goto :goto_3

    :goto_4
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, v5, LP2/H;->b:I

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v14, v31

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-wide v9, LO2/a;->j:J

    const/16 v13, 0x9

    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v5

    mul-int/lit8 v5, v5, 0x23

    const/16 v12, 0xe

    int-to-float v7, v12

    invoke-static {v3, v5, v7}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object v11

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0xd80

    const/16 v23, 0x20

    move-object v5, v6

    move-object v6, v8

    move-wide v7, v9

    move/from16 v9, v20

    move-object v10, v11

    move-object/from16 v11, v21

    move-object v12, v15

    move/from16 v13, v22

    move-object/from16 v20, v14

    move/from16 v14, v23

    invoke-static/range {v5 .. v14}, LP2/i;->c(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;Lv0/r;II)V

    move/from16 v7, v18

    move-object/from16 v31, v20

    goto/16 :goto_2

    :cond_b
    invoke-static {}, LP3/v5;->j()V

    throw v16

    :cond_c
    invoke-virtual {v15, v1}, Lv0/r;->p(Z)V

    goto/16 :goto_8

    :cond_d
    move-object v2, v11

    move-object/from16 v30, v12

    const/4 v1, 0x0

    const v5, -0x2ccee344

    invoke-virtual {v15, v5}, Lv0/r;->Z(I)V

    iget-object v5, v2, LP2/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v17

    move v7, v1

    :goto_5
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v6, 0x1

    add-int/lit8 v18, v7, 0x1

    if-ltz v7, :cond_11

    check-cast v5, LP2/F;

    iget-object v8, v5, LP2/F;->a:Ljava/lang/String;

    invoke-virtual {v5}, LP2/F;->a()F

    move-result v9

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v9

    const-string v6, "%+.3f"

    invoke-static {v10, v6, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x2212

    const/16 v10, 0x2d

    invoke-static {v6, v10, v9}, LS4/q;->g(Ljava/lang/String;CC)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, LP2/F;->a()F

    move-result v9

    cmpl-float v9, v9, v14

    if-ltz v9, :cond_e

    sget-wide v9, LP2/i;->a:J

    :goto_6
    const/16 v13, 0x9

    goto :goto_7

    :cond_e
    sget-wide v9, LP2/i;->b:J

    goto :goto_6

    :goto_7
    invoke-static {v7, v13}, Ljava/lang/Math;->min(II)I

    move-result v7

    mul-int/lit8 v7, v7, 0x23

    const/16 v12, 0xe

    int-to-float v11, v12

    invoke-static {v3, v7, v11}, LO3/R2;->a(LH0/q;IF)LH0/q;

    move-result-object v11

    iget-object v7, v0, LP2/g;->J:LK4/c;

    invoke-virtual {v15, v7}, Lv0/r;->f(Ljava/lang/Object;)Z

    move-result v20

    invoke-virtual {v15, v5}, Lv0/r;->h(Ljava/lang/Object;)Z

    move-result v21

    or-int v20, v20, v21

    invoke-virtual {v15}, Lv0/r;->O()Ljava/lang/Object;

    move-result-object v12

    move-object/from16 v1, v30

    if-nez v20, :cond_f

    if-ne v12, v1, :cond_10

    :cond_f
    new-instance v12, LG0/c;

    const/4 v13, 0x3

    invoke-direct {v12, v7, v13, v5}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v15, v12}, Lv0/r;->k0(Ljava/lang/Object;)V

    :cond_10
    check-cast v12, LK4/a;

    const/16 v13, 0xc00

    const/16 v20, 0x0

    const/16 v21, 0x1

    move-object v5, v8

    move-wide v7, v9

    move/from16 v9, v21

    move-object v10, v11

    move-object v11, v12

    const/16 v21, 0xe

    move-object v12, v15

    const/16 v22, 0x9

    move/from16 v23, v14

    move/from16 v14, v20

    invoke-static/range {v5 .. v14}, LP2/i;->c(Ljava/lang/String;Ljava/lang/String;JZLH0/q;LK4/a;Lv0/r;II)V

    move-object/from16 v30, v1

    move/from16 v7, v18

    move/from16 v14, v23

    const/4 v1, 0x0

    goto/16 :goto_5

    :cond_11
    invoke-static {}, LP3/v5;->j()V

    throw v16

    :cond_12
    invoke-virtual {v15, v1}, Lv0/r;->p(Z)V

    :goto_8
    if-nez v4, :cond_13

    iget-object v1, v2, LP2/b;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    :cond_13
    const/4 v1, 0x1

    if-ne v4, v1, :cond_14

    iget-object v1, v2, LP2/b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    :cond_14
    const/4 v1, 0x2

    if-ne v4, v1, :cond_16

    iget-object v1, v2, LP2/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_15
    const v1, -0x2cb3b041

    invoke-virtual {v15, v1}, Lv0/r;->Z(I)V

    sget-object v25, LO2/b;->g:Lr1/N;

    sget-wide v1, LO2/a;->j:J

    const/16 v4, 0x20

    int-to-float v8, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/16 v11, 0xd

    move-object v6, v3

    invoke-static/range {v6 .. v11}, Landroidx/compose/foundation/layout/b;->l(LH0/q;FFFFI)LH0/q;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/c;->d(LH0/q;F)LH0/q;

    move-result-object v6

    new-instance v3, LC1/k;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, LC1/k;-><init>(I)V

    const/16 v24, 0x0

    const/16 v27, 0x1b6

    const-string v5, "finish a workout to see this"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v7, 0x0

    move-object v4, v15

    move-wide v14, v7

    const/16 v16, 0x0

    const-wide/16 v18, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/high16 v28, 0x180000

    const v29, 0xfdf8

    move-wide v7, v1

    move-object/from16 v17, v3

    move-object/from16 v26, v4

    invoke-static/range {v5 .. v29}, LO3/U2;->a(Ljava/lang/String;LH0/q;JJLv1/u;Lv1/y;Lv1/n;JLC1/l;LC1/k;JIZIILK4/c;Lr1/N;Lv0/r;III)V

    const/4 v1, 0x0

    :goto_9
    invoke-virtual {v4, v1}, Lv0/r;->p(Z)V

    const/4 v1, 0x1

    goto :goto_a

    :cond_16
    move-object v4, v15

    const/4 v1, 0x0

    const v2, -0x2cfeb5f7

    invoke-virtual {v4, v2}, Lv0/r;->Z(I)V

    goto :goto_9

    :goto_a
    invoke-virtual {v4, v1}, Lv0/r;->p(Z)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1
.end method
