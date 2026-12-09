.class public abstract LO3/D3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(LQ0/d;LR0/c;)V
    .locals 17

    move-object/from16 v0, p1

    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v1

    invoke-interface/range {p0 .. p0}, LQ0/d;->B0()LB/d;

    move-result-object v2

    iget-object v2, v2, LB/d;->K:Ljava/lang/Object;

    check-cast v2, LR0/c;

    iget-boolean v3, v0, LR0/c;->s:Z

    if-eqz v3, :cond_0

    goto/16 :goto_9

    :cond_0
    invoke-virtual/range {p1 .. p1}, LR0/c;->a()V

    iget-object v3, v0, LR0/c;->a:LR0/e;

    invoke-interface {v3}, LR0/e;->F()Z

    move-result v4

    if-nez v4, :cond_1

    :try_start_0
    iget-object v4, v0, LR0/c;->b:LD1/c;

    iget-object v5, v0, LR0/c;->c:LD1/m;

    iget-object v6, v0, LR0/c;->e:LG1/e;

    invoke-interface {v3, v4, v5, v0, v6}, LR0/e;->C(LD1/c;LD1/m;LR0/c;LG1/e;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    invoke-interface {v3}, LR0/e;->E()F

    move-result v4

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    if-eqz v4, :cond_3

    invoke-interface {v1}, LO0/s;->n()V

    :cond_3
    invoke-static {v1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v13

    invoke-virtual {v13}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v14

    if-nez v14, :cond_7

    iget-wide v7, v0, LR0/c;->t:J

    const/16 v9, 0x20

    shr-long v10, v7, v9

    long-to-int v10, v10

    int-to-float v15, v10

    const-wide v10, 0xffffffffL

    and-long/2addr v7, v10

    long-to-int v7, v7

    int-to-float v12, v7

    iget-wide v7, v0, LR0/c;->u:J

    shr-long v5, v7, v9

    long-to-int v5, v5

    int-to-float v5, v5

    add-float/2addr v5, v15

    and-long v6, v7, v10

    long-to-int v6, v6

    int-to-float v6, v6

    add-float v11, v12, v6

    invoke-interface {v3}, LR0/e;->c()F

    move-result v6

    invoke-interface {v3}, LR0/e;->m()LO0/n;

    move-result-object v7

    invoke-interface {v3}, LR0/e;->j()I

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    cmpg-float v9, v6, v9

    if-ltz v9, :cond_5

    const/4 v9, 0x3

    invoke-static {v8, v9}, LO0/q;->p(II)Z

    move-result v9

    if-eqz v9, :cond_5

    if-nez v7, :cond_5

    invoke-interface {v3}, LR0/e;->O()I

    move-result v9

    const/4 v10, 0x1

    invoke-static {v9, v10}, LO3/C3;->a(II)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v13}, Landroid/graphics/Canvas;->save()I

    move v5, v12

    goto :goto_2

    :cond_5
    :goto_1
    iget-object v9, v0, LR0/c;->p:LO0/h;

    if-nez v9, :cond_6

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v9

    iput-object v9, v0, LR0/c;->p:LO0/h;

    :cond_6
    invoke-virtual {v9, v6}, LO0/h;->c(F)V

    invoke-virtual {v9, v8}, LO0/h;->d(I)V

    invoke-virtual {v9, v7}, LO0/h;->f(LO0/n;)V

    iget-object v6, v9, LO0/h;->a:Landroid/graphics/Paint;

    move-object v7, v13

    move v8, v15

    move v9, v12

    move v10, v5

    move v5, v12

    move-object v12, v6

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;)I

    :goto_2
    invoke-virtual {v13, v15, v5}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-interface {v3}, LR0/e;->x()Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v13, v5}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_7
    if-nez v14, :cond_8

    iget-boolean v5, v0, LR0/c;->w:Z

    if-eqz v5, :cond_8

    const/4 v10, 0x1

    goto :goto_3

    :cond_8
    const/4 v10, 0x0

    :goto_3
    if-eqz v10, :cond_d

    invoke-interface {v1}, LO0/s;->g()V

    invoke-virtual/range {p1 .. p1}, LR0/c;->d()LO0/q;

    move-result-object v5

    instance-of v6, v5, LO0/I;

    if-eqz v6, :cond_9

    check-cast v5, LO0/I;

    iget-object v5, v5, LO0/I;->e:LN0/c;

    invoke-static {v1, v5}, LO0/s;->s(LO0/s;LN0/c;)V

    goto :goto_5

    :cond_9
    instance-of v6, v5, LO0/J;

    if-eqz v6, :cond_b

    iget-object v6, v0, LR0/c;->m:LO0/j;

    if-eqz v6, :cond_a

    iget-object v7, v6, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->rewind()V

    goto :goto_4

    :cond_a
    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v6

    iput-object v6, v0, LR0/c;->m:LO0/j;

    :goto_4
    check-cast v5, LO0/J;

    iget-object v5, v5, LO0/J;->e:LN0/d;

    invoke-static {v6, v5}, LO0/j;->b(LO0/j;LN0/d;)V

    const/4 v7, 0x1

    invoke-interface {v1, v6, v7}, LO0/s;->l(LO0/j;I)V

    goto :goto_5

    :cond_b
    const/4 v7, 0x1

    instance-of v6, v5, LO0/H;

    if-eqz v6, :cond_c

    check-cast v5, LO0/H;

    iget-object v5, v5, LO0/H;->e:LO0/j;

    invoke-interface {v1, v5, v7}, LO0/s;->l(LO0/j;I)V

    goto :goto_5

    :cond_c
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_d
    :goto_5
    if-eqz v2, :cond_13

    iget-object v2, v2, LR0/c;->r:LR0/a;

    iget-boolean v5, v2, LR0/a;->a:Z

    if-nez v5, :cond_e

    const-string v5, "Only add dependencies during a tracking"

    invoke-static {v5}, LO0/E;->a(Ljava/lang/String;)V

    :cond_e
    iget-object v5, v2, LR0/a;->d:Ljava/lang/Object;

    check-cast v5, LO/M;

    const/4 v6, 0x0

    if-eqz v5, :cond_f

    invoke-virtual {v5, v0}, LO/M;->a(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_f
    iget-object v5, v2, LR0/a;->b:Ljava/lang/Object;

    check-cast v5, LR0/c;

    if-eqz v5, :cond_10

    sget-object v5, LO/U;->a:LO/M;

    new-instance v5, LO/M;

    invoke-direct {v5}, LO/M;-><init>()V

    iget-object v7, v2, LR0/a;->b:Ljava/lang/Object;

    check-cast v7, LR0/c;

    invoke-static {v7}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5, v7}, LO/M;->a(Ljava/lang/Object;)Z

    invoke-virtual {v5, v0}, LO/M;->a(Ljava/lang/Object;)Z

    iput-object v5, v2, LR0/a;->d:Ljava/lang/Object;

    iput-object v6, v2, LR0/a;->b:Ljava/lang/Object;

    goto :goto_6

    :cond_10
    iput-object v0, v2, LR0/a;->b:Ljava/lang/Object;

    :goto_6
    iget-object v5, v2, LR0/a;->e:Ljava/lang/Object;

    check-cast v5, LO/M;

    if-eqz v5, :cond_11

    invoke-virtual {v5, v0}, LO/M;->l(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x1

    xor-int/lit8 v6, v2, 0x1

    goto :goto_7

    :cond_11
    const/4 v5, 0x1

    iget-object v7, v2, LR0/a;->c:Ljava/lang/Object;

    check-cast v7, LR0/c;

    if-eq v7, v0, :cond_12

    move v6, v5

    goto :goto_7

    :cond_12
    iput-object v6, v2, LR0/a;->c:Ljava/lang/Object;

    const/4 v6, 0x0

    :goto_7
    if-eqz v6, :cond_13

    iget v2, v0, LR0/c;->q:I

    add-int/2addr v2, v5

    iput v2, v0, LR0/c;->q:I

    :cond_13
    invoke-static {v1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v2

    if-nez v2, :cond_15

    iget-object v2, v0, LR0/c;->o:LQ0/b;

    if-nez v2, :cond_14

    new-instance v2, LQ0/b;

    invoke-direct {v2}, LQ0/b;-><init>()V

    iput-object v2, v0, LR0/c;->o:LQ0/b;

    :cond_14
    iget-object v3, v0, LR0/c;->b:LD1/c;

    iget-object v5, v0, LR0/c;->c:LD1/m;

    iget-wide v6, v0, LR0/c;->u:J

    invoke-static {v6, v7}, LO3/C;->a(J)J

    move-result-wide v6

    iget-object v8, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v8}, LB/d;->m()LD1/c;

    move-result-object v9

    invoke-virtual {v8}, LB/d;->r()LD1/m;

    move-result-object v11

    invoke-virtual {v8}, LB/d;->j()LO0/s;

    move-result-object v12

    move-object/from16 p0, v13

    move v15, v14

    invoke-virtual {v8}, LB/d;->s()J

    move-result-wide v13

    move/from16 v16, v15

    iget-object v15, v8, LB/d;->K:Ljava/lang/Object;

    check-cast v15, LR0/c;

    invoke-virtual {v8, v3}, LB/d;->D(LD1/c;)V

    invoke-virtual {v8, v5}, LB/d;->F(LD1/m;)V

    invoke-virtual {v8, v1}, LB/d;->C(LO0/s;)V

    invoke-virtual {v8, v6, v7}, LB/d;->G(J)V

    iput-object v0, v8, LB/d;->K:Ljava/lang/Object;

    invoke-interface {v1}, LO0/s;->g()V

    :try_start_1
    invoke-virtual {v0, v2}, LR0/c;->c(LQ0/d;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-interface {v1}, LO0/s;->b()V

    invoke-virtual {v8, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v8, v11}, LB/d;->F(LD1/m;)V

    invoke-virtual {v8, v12}, LB/d;->C(LO0/s;)V

    invoke-virtual {v8, v13, v14}, LB/d;->G(J)V

    iput-object v15, v8, LB/d;->K:Ljava/lang/Object;

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object v2, v0

    invoke-interface {v1}, LO0/s;->b()V

    invoke-virtual {v8, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v8, v11}, LB/d;->F(LD1/m;)V

    invoke-virtual {v8, v12}, LB/d;->C(LO0/s;)V

    invoke-virtual {v8, v13, v14}, LB/d;->G(J)V

    iput-object v15, v8, LB/d;->K:Ljava/lang/Object;

    throw v2

    :cond_15
    move-object/from16 p0, v13

    move/from16 v16, v14

    invoke-interface {v3, v1}, LR0/e;->L(LO0/s;)V

    :goto_8
    if-eqz v10, :cond_16

    invoke-interface {v1}, LO0/s;->b()V

    :cond_16
    if-eqz v4, :cond_17

    invoke-interface {v1}, LO0/s;->i()V

    :cond_17
    if-nez v16, :cond_18

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->restore()V

    :cond_18
    :goto_9
    return-void
.end method
