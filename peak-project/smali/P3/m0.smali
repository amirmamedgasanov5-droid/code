.class public abstract LP3/m0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(La1/F;LD4/a;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p1, Lq0/z;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lq0/z;

    iget v1, v0, Lq0/z;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lq0/z;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, Lq0/z;

    invoke-direct {v0, p1}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p1, v0, Lq0/z;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lq0/z;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lq0/z;->L:La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :goto_1
    sget-object p1, La1/k;->J:La1/k;

    iput-object p0, v0, Lq0/z;->L:La1/F;

    iput v3, v0, Lq0/z;->N:I

    invoke-virtual {p0, p1, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    goto :goto_4

    :cond_3
    :goto_2
    check-cast p1, La1/j;

    iget-object v2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v4, :cond_5

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    invoke-static {v6}, La1/q;->a(La1/r;)Z

    move-result v6

    if-nez v6, :cond_4

    goto :goto_1

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    move-object v1, p1

    :goto_4
    return-object v1
.end method

.method public static final b(La1/F;LT3/h;LF0/A;La1/j;LD4/a;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    instance-of v4, v3, Lq0/A;

    if-eqz v4, :cond_0

    move-object v4, v3

    check-cast v4, Lq0/A;

    iget v5, v4, Lq0/A;->P:I

    const/high16 v6, -0x80000000

    and-int v8, v5, v6

    if-eqz v8, :cond_0

    sub-int/2addr v5, v6

    iput v5, v4, Lq0/A;->P:I

    :goto_0
    move-object v8, v4

    goto :goto_1

    :cond_0
    new-instance v4, Lq0/A;

    invoke-direct {v4, v3}, LD4/c;-><init>(LB4/d;)V

    goto :goto_0

    :goto_1
    iget-object v3, v8, Lq0/A;->O:Ljava/lang/Object;

    sget-object v9, LC4/a;->I:LC4/a;

    iget v4, v8, Lq0/A;->P:I

    const/4 v10, 0x1

    const/4 v11, 0x2

    const/4 v12, 0x0

    if-eqz v4, :cond_5

    if-eq v4, v10, :cond_2

    if-ne v4, v11, :cond_1

    iget-object v0, v8, Lq0/A;->N:Lkotlin/jvm/internal/q;

    iget-object v1, v8, Lq0/A;->M:LT3/h;

    iget-object v2, v8, Lq0/A;->L:La1/F;

    invoke-static {v3}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v16, v2

    move-object v2, v0

    move-object/from16 v0, v16

    goto/16 :goto_7

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v8, Lq0/A;->M:LT3/h;

    iget-object v1, v8, Lq0/A;->L:La1/F;

    invoke-static {v3}, LP3/g5;->b(Ljava/lang/Object;)V

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v1, v1, La1/F;->N:La1/H;

    iget-object v1, v1, La1/H;->b0:La1/j;

    iget-object v1, v1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    :goto_2
    if-ge v12, v2, :cond_4

    invoke-interface {v1, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    invoke-static {v3}, La1/q;->b(La1/r;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, La1/r;->a()V

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_4
    invoke-virtual {v0}, LT3/h;->p()V

    goto/16 :goto_9

    :cond_5
    invoke-static {v3}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v3, v1, LF0/A;->K:Ljava/lang/Object;

    check-cast v3, La1/r;

    iget-object v4, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, La1/r;

    if-eqz v3, :cond_6

    iget-wide v5, v4, La1/r;->b:J

    iget-wide v13, v3, La1/r;->b:J

    sub-long/2addr v5, v13

    iget-object v13, v1, LF0/A;->J:Ljava/lang/Object;

    check-cast v13, Lh1/O0;

    invoke-interface {v13}, Lh1/O0;->e()J

    move-result-wide v14

    cmp-long v5, v5, v14

    if-gez v5, :cond_6

    iget v5, v3, La1/r;->i:I

    invoke-static {v13, v5}, LV/K;->j(Lh1/O0;I)F

    move-result v5

    iget-wide v13, v3, La1/r;->c:J

    iget-wide v11, v4, La1/r;->c:J

    invoke-static {v13, v14, v11, v12}, LN0/b;->g(JJ)J

    move-result-wide v11

    invoke-static {v11, v12}, LN0/b;->d(J)F

    move-result v3

    cmpg-float v3, v3, v5

    if-gez v3, :cond_6

    iget v3, v1, LF0/A;->I:I

    add-int/2addr v3, v10

    iput v3, v1, LF0/A;->I:I

    goto :goto_3

    :cond_6
    iput v10, v1, LF0/A;->I:I

    :goto_3
    iput-object v4, v1, LF0/A;->K:Ljava/lang/Object;

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    const/4 v11, 0x0

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, La1/r;

    iget v13, v1, LF0/A;->I:I

    sget-object v14, Lq0/x;->d:LD/c;

    if-eq v13, v10, :cond_8

    const/4 v1, 0x2

    if-eq v13, v1, :cond_7

    sget-object v1, Lq0/x;->f:LD/c;

    :goto_4
    move-object v15, v1

    goto :goto_5

    :cond_7
    sget-object v1, Lq0/x;->e:LD/c;

    goto :goto_4

    :cond_8
    move-object v15, v14

    :goto_5
    iget-wide v1, v12, La1/r;->c:J

    iget-object v3, v7, LT3/h;->L:Ljava/lang/Object;

    check-cast v3, Lq0/Z;

    invoke-virtual {v3}, Lq0/Z;->j()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_d

    invoke-virtual {v3}, Lq0/Z;->n()Lw1/u;

    move-result-object v4

    iget-object v4, v4, Lw1/u;->a:Lr1/g;

    iget-object v4, v4, Lr1/g;->J:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-nez v4, :cond_9

    goto :goto_6

    :cond_9
    iget-object v4, v3, Lq0/Z;->d:Lf0/T;

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Lf0/T;->d()Lf0/v0;

    move-result-object v4

    if-nez v4, :cond_a

    goto :goto_6

    :cond_a
    iget-object v4, v3, Lq0/Z;->k:LM0/r;

    if-eqz v4, :cond_b

    invoke-static {v4}, LM0/r;->b(LM0/r;)V

    :cond_b
    iput-wide v1, v3, Lq0/Z;->n:J

    const/4 v1, -0x1

    iput v1, v3, Lq0/Z;->s:I

    const/4 v6, 0x1

    invoke-virtual {v3, v6}, Lq0/Z;->h(Z)V

    invoke-virtual {v3}, Lq0/Z;->n()Lw1/u;

    move-result-object v2

    iget-wide v3, v3, Lq0/Z;->n:J

    const/4 v5, 0x1

    move-object/from16 v1, p1

    move v11, v6

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, LT3/h;->r(Lw1/u;JZLD/c;)J

    move-result-wide v1

    const/4 v3, 0x2

    if-lt v13, v3, :cond_c

    iput-boolean v11, v7, LT3/h;->J:Z

    new-instance v3, Lr1/M;

    invoke-direct {v3, v1, v2}, Lr1/M;-><init>(J)V

    iput-object v3, v7, LT3/h;->K:Ljava/lang/Object;

    :cond_c
    move v5, v11

    :cond_d
    :goto_6
    if-eqz v5, :cond_11

    new-instance v1, Lkotlin/jvm/internal/q;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v10

    iput-boolean v2, v1, Lkotlin/jvm/internal/q;->I:Z

    new-instance v2, LE0/f;

    const/16 v3, 0xf

    invoke-direct {v2, v7, v15, v1, v3}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v0, v8, Lq0/A;->L:La1/F;

    iput-object v7, v8, Lq0/A;->M:LT3/h;

    iput-object v1, v8, Lq0/A;->N:Lkotlin/jvm/internal/q;

    const/4 v3, 0x2

    iput v3, v8, Lq0/A;->P:I

    iget-wide v3, v12, La1/r;->a:J

    invoke-static {v0, v3, v4, v2, v8}, LV/K;->g(La1/F;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v9, :cond_e

    goto :goto_a

    :cond_e
    move-object v2, v1

    move-object v1, v7

    :goto_7
    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_10

    iget-boolean v2, v2, Lkotlin/jvm/internal/q;->I:Z

    if-eqz v2, :cond_10

    iget-object v0, v0, La1/F;->N:La1/H;

    iget-object v0, v0, La1/H;->b0:La1/j;

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v12, 0x0

    :goto_8
    if-ge v12, v2, :cond_10

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    invoke-static {v3}, La1/q;->b(La1/r;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {v3}, La1/r;->a()V

    :cond_f
    add-int/lit8 v12, v12, 0x1

    goto :goto_8

    :cond_10
    invoke-virtual {v1}, LT3/h;->p()V

    :cond_11
    :goto_9
    sget-object v9, Lx4/n;->a:Lx4/n;

    :goto_a
    return-object v9
.end method

.method public static final c(La1/F;Lf0/d0;La1/j;LD4/a;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p3, Lq0/C;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lq0/C;

    iget v1, v0, Lq0/C;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lq0/C;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, Lq0/C;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, Lq0/C;->O:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lq0/C;->P:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v5, :cond_1

    iget-object p1, v0, Lq0/C;->M:Lf0/d0;

    iget-object p0, v0, Lq0/C;->L:La1/F;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_3

    :catch_0
    move-exception p0

    goto/16 :goto_7

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lq0/C;->N:La1/r;

    iget-object p1, v0, Lq0/C;->M:Lf0/d0;

    iget-object p2, v0, Lq0/C;->L:La1/F;

    :try_start_1
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    move-object v10, p2

    move-object p2, p0

    move-object p0, v10

    goto :goto_1

    :cond_3
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_2
    iget-object p2, p2, La1/j;->a:Ljava/lang/Object;

    invoke-static {p2}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, La1/r;

    iget-wide v6, p2, La1/r;->a:J

    iput-object p0, v0, Lq0/C;->L:La1/F;

    iput-object p1, v0, Lq0/C;->M:Lf0/d0;

    iput-object p2, v0, Lq0/C;->N:La1/r;

    iput v4, v0, Lq0/C;->P:I

    invoke-static {p0, v6, v7, v0}, LV/K;->c(La1/F;JLD4/c;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    goto/16 :goto_6

    :cond_4
    :goto_1
    check-cast p3, La1/r;

    if-eqz p3, :cond_a

    iget-wide v6, p3, La1/r;->c:J

    invoke-virtual {p0}, La1/F;->M()Lh1/O0;

    move-result-object v2

    iget v8, p2, La1/r;->i:I

    invoke-static {v2, v8}, LV/K;->j(Lh1/O0;I)F

    move-result v2

    iget-wide v8, p2, La1/r;->c:J

    invoke-static {v8, v9, v6, v7}, LN0/b;->g(JJ)J

    move-result-wide v8

    invoke-static {v8, v9}, LN0/b;->d(J)F

    move-result p2

    cmpg-float p2, p2, v2

    if-gez p2, :cond_5

    goto :goto_2

    :cond_5
    move v4, v3

    :goto_2
    if-eqz v4, :cond_a

    invoke-interface {p1, v6, v7}, Lf0/d0;->c(J)V

    iget-wide p2, p3, La1/r;->a:J

    new-instance v2, Lf0/U;

    const/4 v4, 0x1

    invoke-direct {v2, p1, v4}, Lf0/U;-><init>(Lf0/d0;I)V

    iput-object p0, v0, Lq0/C;->L:La1/F;

    iput-object p1, v0, Lq0/C;->M:Lf0/d0;

    const/4 v4, 0x0

    iput-object v4, v0, Lq0/C;->N:La1/r;

    iput v5, v0, Lq0/C;->P:I

    invoke-static {p0, p2, p3, v2, v0}, LV/K;->g(La1/F;JLK4/c;LD4/c;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_6

    goto :goto_6

    :cond_6
    :goto_3
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_9

    iget-object p0, p0, La1/F;->N:La1/H;

    iget-object p0, p0, La1/H;->b0:La1/j;

    iget-object p0, p0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result p2

    :goto_4
    if-ge v3, p2, :cond_8

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, La1/r;

    invoke-static {p3}, La1/q;->b(La1/r;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p3}, La1/r;->a()V

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    invoke-interface {p1}, Lf0/d0;->a()V

    goto :goto_5

    :cond_9
    invoke-interface {p1}, Lf0/d0;->onCancel()V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_a
    :goto_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    :goto_6
    return-object v1

    :goto_7
    invoke-interface {p1}, Lf0/d0;->onCancel()V

    throw p0
.end method

.method public static final d(La1/j;)Z
    .locals 5

    iget-object p0, p0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, La1/r;

    iget v3, v3, La1/r;->i:I

    const/4 v4, 0x2

    invoke-static {v3, v4}, La1/q;->f(II)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :goto_1
    return v1
.end method
