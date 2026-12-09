.class public final Lb0/Y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lb0/M;


# instance fields
.field public final a:I

.field public final b:LB/d;

.field public final c:LZ2/d;

.field public d:LD1/a;

.field public e:Le1/f0;

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Ljava/lang/Object;

.field public j:Z

.field public k:Lb0/X;

.field public l:Z

.field public m:J

.field public n:J

.field public o:J

.field public final synthetic p:LD/j;


# direct methods
.method public constructor <init>(LD/j;ILB/d;LZ2/d;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb0/Y;->p:LD/j;

    iput p2, p0, Lb0/Y;->a:I

    iput-object p3, p0, Lb0/Y;->b:LB/d;

    iput-object p4, p0, Lb0/Y;->c:LZ2/d;

    sget p1, LT4/d;->b:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    sget-wide p3, LT4/d;->a:J

    sub-long/2addr p1, p3

    iput-wide p1, p0, Lb0/Y;->o:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/Y;->l:Z

    return-void
.end method

.method public final b()V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lb0/Y;->e:Le1/f0;

    if-eqz v1, :cond_0

    invoke-interface {v1}, Le1/f0;->a()V

    :cond_0
    iput-object v0, p0, Lb0/Y;->e:Le1/f0;

    iput-object v0, p0, Lb0/Y;->k:Lb0/X;

    return-void
.end method

.method public final c(Lb0/a;)Z
    .locals 3

    iget-object v0, p0, Lb0/Y;->p:LD/j;

    iget-boolean v0, v0, LD/j;->b:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-boolean v0, p0, Lb0/Y;->l:Z

    if-eqz v0, :cond_1

    const-string v0, "compose:lazy:prefetch:execute:urgent"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0, p1}, Lb0/Y;->d(Lb0/a;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1

    :cond_1
    invoke-virtual {p0, p1}, Lb0/Y;->d(Lb0/a;)Z

    move-result p1

    :goto_0
    const-string v0, "compose:lazy:prefetch:execute:item"

    const-wide/16 v1, -0x1

    invoke-static {v0, v1, v2}, LO3/G;->a(Ljava/lang/String;J)V

    return p1
.end method

.method public final cancel()V
    .locals 1

    iget-boolean v0, p0, Lb0/Y;->g:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/Y;->g:Z

    invoke-virtual {p0}, Lb0/Y;->b()V

    :cond_0
    return-void
.end method

.method public final d(Lb0/a;)Z
    .locals 20

    move-object/from16 v1, p0

    const/4 v0, 0x1

    iget v2, v1, Lb0/Y;->a:I

    int-to-long v3, v2

    const-string v5, "compose:lazy:prefetch:execute:item"

    invoke-static {v5, v3, v4}, LO3/G;->a(Ljava/lang/String;J)V

    iget-object v6, v1, Lb0/Y;->p:LD/j;

    iget-object v7, v6, LD/j;->c:Ljava/lang/Object;

    check-cast v7, Lb0/F;

    iget-object v7, v7, Lb0/F;->b:LX2/M0;

    invoke-virtual {v7}, LX2/M0;->invoke()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La0/i;

    iget-boolean v8, v1, Lb0/Y;->g:Z

    const/4 v9, 0x0

    if-nez v8, :cond_22

    invoke-virtual {v7}, La0/i;->c()I

    move-result v8

    if-ltz v2, :cond_22

    if-ge v2, v8, :cond_22

    invoke-virtual {v7, v2}, La0/i;->d(I)Ljava/lang/Object;

    move-result-object v8

    iget-object v10, v1, Lb0/Y;->i:Ljava/lang/Object;

    if-eqz v10, :cond_0

    invoke-virtual {v8, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->b()V

    return v9

    :cond_0
    invoke-virtual {v7, v2}, La0/i;->b(I)Ljava/lang/Object;

    move-result-object v7

    iget-object v10, v1, Lb0/Y;->b:LB/d;

    iget-object v11, v10, LB/d;->L:Ljava/lang/Object;

    check-cast v11, Lb0/c;

    iget-object v12, v10, LB/d;->K:Ljava/lang/Object;

    const/4 v13, -0x1

    if-ne v12, v7, :cond_1

    if-eqz v11, :cond_1

    goto :goto_0

    :cond_1
    iget-object v11, v10, LB/d;->J:Ljava/lang/Object;

    check-cast v11, LO/L;

    invoke-virtual {v11, v7}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    if-nez v12, :cond_2

    new-instance v12, Lb0/c;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput v13, v12, Lb0/c;->d:I

    invoke-virtual {v11, v7, v12}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2
    move-object v11, v12

    check-cast v11, Lb0/c;

    iput-object v7, v10, LB/d;->K:Ljava/lang/Object;

    iput-object v11, v10, LB/d;->L:Ljava/lang/Object;

    :goto_0
    invoke-virtual/range {p0 .. p0}, Lb0/Y;->e()Z

    invoke-virtual/range {p1 .. p1}, Lb0/a;->a()J

    move-result-wide v14

    iput-wide v14, v1, Lb0/Y;->m:J

    sget v10, LT4/d;->b:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    sget-wide v18, LT4/d;->a:J

    sub-long v9, v16, v18

    iput-wide v9, v1, Lb0/Y;->o:J

    const-wide/16 v9, 0x0

    iput-wide v9, v1, Lb0/Y;->n:J

    const-string v12, "compose:lazy:prefetch:available_time_nanos"

    invoke-static {v12, v14, v15}, LO3/G;->a(Ljava/lang/String;J)V

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->e()Z

    move-result v12

    if-nez v12, :cond_a

    iget-wide v14, v1, Lb0/Y;->m:J

    iget-wide v9, v11, Lb0/c;->a:J

    invoke-virtual {v1, v14, v15, v9, v10}, Lb0/Y;->h(JJ)Z

    move-result v9

    if-eqz v9, :cond_9

    const-string v9, "compose:lazy:prefetch:compose"

    invoke-static {v9}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    iget-object v9, v1, Lb0/Y;->e:Le1/f0;

    if-nez v9, :cond_3

    goto :goto_1

    :cond_3
    const-string v9, "Request was already composed!"

    invoke-static {v9}, LX/a;->a(Ljava/lang/String;)V

    :goto_1
    iget-object v9, v6, LD/j;->c:Ljava/lang/Object;

    check-cast v9, Lb0/F;

    invoke-virtual {v9, v8, v2, v7}, Lb0/F;->a(Ljava/lang/Object;ILjava/lang/Object;)LK4/e;

    move-result-object v2

    iput-object v8, v1, Lb0/Y;->i:Ljava/lang/Object;

    iget-object v6, v6, LD/j;->d:Ljava/lang/Object;

    check-cast v6, Le1/h0;

    invoke-virtual {v6}, Le1/h0;->a()Le1/H;

    move-result-object v6

    iget-object v7, v6, Le1/H;->I:Lg1/I;

    invoke-virtual {v7}, Lg1/I;->H()Z

    move-result v9

    if-nez v9, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v6}, Le1/H;->d()V

    iget-object v9, v6, Le1/H;->O:LO/L;

    invoke-virtual {v9, v8}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    iget-object v9, v6, Le1/H;->T:LO/L;

    invoke-virtual {v9, v8}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v9, v6, Le1/H;->R:LO/L;

    invoke-virtual {v9, v8}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_6

    invoke-virtual {v6, v8}, Le1/H;->i(Ljava/lang/Object;)Lg1/I;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v7}, Lg1/I;->o()Ljava/util/List;

    move-result-object v12

    check-cast v12, LO/F;

    iget-object v12, v12, LO/F;->J:Ljava/lang/Object;

    check-cast v12, Lx0/b;

    invoke-virtual {v12, v10}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v12

    invoke-virtual {v7}, Lg1/I;->o()Ljava/util/List;

    move-result-object v14

    check-cast v14, LO/F;

    iget-object v14, v14, LO/F;->J:Ljava/lang/Object;

    check-cast v14, Lx0/b;

    iget v14, v14, Lx0/b;->K:I

    iput-boolean v0, v7, Lg1/I;->X:Z

    invoke-virtual {v7, v12, v14, v0}, Lg1/I;->L(III)V

    const/4 v12, 0x0

    iput-boolean v12, v7, Lg1/I;->X:Z

    iget v14, v6, Le1/H;->W:I

    add-int/2addr v14, v0

    iput v14, v6, Le1/H;->W:I

    goto :goto_2

    :cond_5
    invoke-virtual {v7}, Lg1/I;->o()Ljava/util/List;

    move-result-object v10

    check-cast v10, LO/F;

    iget-object v10, v10, LO/F;->J:Ljava/lang/Object;

    check-cast v10, Lx0/b;

    iget v10, v10, Lx0/b;->K:I

    new-instance v14, Lg1/I;

    const/4 v15, 0x2

    const/4 v12, 0x0

    invoke-direct {v14, v15, v12, v0}, Lg1/I;-><init>(IIZ)V

    iput-boolean v0, v7, Lg1/I;->X:Z

    invoke-virtual {v7, v10, v14}, Lg1/I;->A(ILg1/I;)V

    iput-boolean v12, v7, Lg1/I;->X:Z

    iget v10, v6, Le1/H;->W:I

    add-int/2addr v10, v0

    iput v10, v6, Le1/H;->W:I

    move-object v10, v14

    :goto_2
    invoke-virtual {v9, v8, v10}, LO/L;->m(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_6
    check-cast v10, Lg1/I;

    const/4 v9, 0x0

    invoke-virtual {v6, v10, v8, v9, v2}, Le1/H;->g(Lg1/I;Ljava/lang/Object;ZLK4/e;)V

    :cond_7
    :goto_3
    invoke-virtual {v7}, Lg1/I;->H()Z

    move-result v2

    if-nez v2, :cond_8

    new-instance v2, Le1/F;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    goto :goto_4

    :cond_8
    new-instance v2, Le1/G;

    invoke-direct {v2, v6, v8}, Le1/G;-><init>(Le1/H;Ljava/lang/Object;)V

    :goto_4
    iput-object v2, v1, Lb0/Y;->e:Le1/f0;

    iput-boolean v0, v1, Lb0/Y;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->i()V

    iget-wide v6, v1, Lb0/Y;->n:J

    iget-wide v8, v11, Lb0/c;->a:J

    invoke-static {v6, v7, v8, v9}, Lb0/c;->a(JJ)J

    move-result-wide v6

    iput-wide v6, v11, Lb0/c;->a:J

    goto :goto_5

    :catchall_0
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_9
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lb0/Y;->e()Z

    move-result v2

    if-nez v2, :cond_a

    return v0

    :cond_a
    iget-boolean v6, v1, Lb0/Y;->j:Z

    if-nez v6, :cond_c

    iget-wide v6, v1, Lb0/Y;->m:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_b

    const-string v6, "compose:lazy:prefetch:resolve-nested"

    invoke-static {v6}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_1
    invoke-virtual/range {p0 .. p0}, Lb0/Y;->g()Lb0/X;

    move-result-object v6

    iput-object v6, v1, Lb0/Y;->k:Lb0/X;

    iput-boolean v0, v1, Lb0/Y;->j:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_6

    :catchall_1
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_b
    return v0

    :cond_c
    :goto_6
    iget-object v6, v1, Lb0/Y;->k:Lb0/X;

    if-eqz v6, :cond_18

    iget v7, v11, Lb0/c;->d:I

    iget-boolean v8, v1, Lb0/Y;->l:Z

    iget-object v9, v6, Lb0/X;->b:[Ljava/util/List;

    iget v10, v6, Lb0/X;->c:I

    iget-object v14, v6, Lb0/X;->a:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    if-lt v10, v15, :cond_d

    goto/16 :goto_11

    :cond_d
    iget-object v10, v6, Lb0/X;->f:Lb0/Y;

    iget-boolean v10, v10, Lb0/Y;->g:Z

    if-eqz v10, :cond_e

    const-string v10, "Should not execute nested prefetch on canceled request"

    invoke-static {v10}, LX/a;->c(Ljava/lang/String;)V

    :cond_e
    const-string v10, "compose:lazy:prefetch:update_nested_prefetch_count"

    invoke-static {v10}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_2
    invoke-interface {v14}, Ljava/util/Collection;->size()I

    move-result v10

    const/4 v15, 0x0

    :goto_7
    if-ge v15, v10, :cond_f

    invoke-interface {v14, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v2, v16

    check-cast v2, Lb0/N;

    iput v7, v2, Lb0/N;->d:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    add-int/2addr v15, v0

    goto :goto_7

    :catchall_2
    move-exception v0

    goto/16 :goto_10

    :cond_f
    invoke-static {}, Landroid/os/Trace;->endSection()V

    const-string v2, "compose:lazy:prefetch:nested"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :goto_8
    :try_start_3
    iget v2, v6, Lb0/X;->c:I

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_17

    iget v2, v6, Lb0/X;->c:I

    aget-object v2, v9, v2

    if-nez v2, :cond_12

    invoke-virtual/range {p1 .. p1}, Lb0/a;->a()J

    move-result-wide v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const-wide/16 v17, 0x0

    cmp-long v2, v15, v17

    if-gtz v2, :cond_10

    :goto_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_e

    :cond_10
    :try_start_4
    iget v2, v6, Lb0/X;->c:I

    invoke-interface {v14, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lb0/N;

    iget-object v10, v7, Lb0/N;->a:LF0/t;

    if-nez v10, :cond_11

    sget-object v7, Ly4/s;->I:Ly4/s;

    goto :goto_a

    :cond_11
    new-instance v15, Lb0/L;

    iget v12, v7, Lb0/N;->d:I

    invoke-direct {v15, v7, v12}, Lb0/L;-><init>(Lb0/N;I)V

    invoke-virtual {v10, v15}, LF0/t;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v10, v15, Lb0/L;->b:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v12

    iput v12, v7, Lb0/N;->f:I

    move-object v7, v10

    :goto_a
    aput-object v7, v9, v2

    goto :goto_b

    :catchall_3
    move-exception v0

    goto :goto_f

    :cond_12
    :goto_b
    iget v2, v6, Lb0/X;->c:I

    aget-object v2, v9, v2

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_c
    iget v7, v6, Lb0/X;->d:I

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    if-ge v7, v10, :cond_16

    iget v7, v6, Lb0/X;->d:I

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lb0/Y;

    if-eqz v8, :cond_14

    if-eqz v7, :cond_13

    move-object v10, v7

    goto :goto_d

    :cond_13
    const/4 v10, 0x0

    :goto_d
    if-eqz v10, :cond_14

    iput-boolean v0, v10, Lb0/Y;->l:Z

    :cond_14
    iput-boolean v0, v6, Lb0/X;->e:Z

    move-object/from16 v10, p1

    invoke-virtual {v7, v10}, Lb0/Y;->c(Lb0/a;)Z

    move-result v7

    if-eqz v7, :cond_15

    goto :goto_9

    :goto_e
    return v0

    :cond_15
    iget v7, v6, Lb0/X;->d:I

    add-int/2addr v7, v0

    iput v7, v6, Lb0/X;->d:I

    goto :goto_c

    :cond_16
    move-object/from16 v10, p1

    const/4 v2, 0x0

    iput v2, v6, Lb0/X;->d:I

    iget v2, v6, Lb0/X;->c:I

    add-int/2addr v2, v0

    iput v2, v6, Lb0/X;->c:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto/16 :goto_8

    :cond_17
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_11

    :goto_f
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :goto_10
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_18
    :goto_11
    iget-object v2, v1, Lb0/Y;->k:Lb0/X;

    if-eqz v2, :cond_19

    iget-boolean v2, v2, Lb0/X;->e:Z

    if-ne v2, v0, :cond_19

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->i()V

    invoke-static {v5, v3, v4}, LO3/G;->a(Ljava/lang/String;J)V

    iget-object v2, v1, Lb0/Y;->k:Lb0/X;

    if-eqz v2, :cond_19

    const/4 v3, 0x0

    iput-boolean v3, v2, Lb0/X;->e:Z

    :cond_19
    iget-boolean v2, v1, Lb0/Y;->f:Z

    if-nez v2, :cond_1b

    iget-object v2, v1, Lb0/Y;->d:LD1/a;

    if-eqz v2, :cond_1b

    iget-wide v3, v1, Lb0/Y;->m:J

    iget-wide v5, v11, Lb0/c;->c:J

    invoke-virtual {v1, v3, v4, v5, v6}, Lb0/Y;->h(JJ)Z

    move-result v3

    if-eqz v3, :cond_1a

    const-string v3, "compose:lazy:prefetch:measure"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_5
    iget-wide v2, v2, LD1/a;->a:J

    invoke-virtual {v1, v2, v3}, Lb0/Y;->f(J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->i()V

    iget-wide v2, v1, Lb0/Y;->n:J

    iget-wide v4, v11, Lb0/c;->c:J

    invoke-static {v2, v3, v4, v5}, Lb0/c;->a(JJ)J

    move-result-wide v2

    iput-wide v2, v11, Lb0/c;->c:J

    iget-object v2, v1, Lb0/Y;->c:LZ2/d;

    if-eqz v2, :cond_1b

    invoke-virtual {v2, v1}, LZ2/d;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12

    :catchall_4
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_1a
    return v0

    :cond_1b
    :goto_12
    iget-object v2, v1, Lb0/Y;->k:Lb0/X;

    iget-boolean v3, v1, Lb0/Y;->f:Z

    if-eqz v3, :cond_21

    iget-boolean v3, v1, Lb0/Y;->j:Z

    if-eqz v3, :cond_21

    if-eqz v2, :cond_21

    iget-object v2, v2, Lb0/X;->a:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const v4, 0x7fffffff

    move v6, v4

    const/4 v5, 0x0

    :goto_13
    if-ge v5, v3, :cond_1c

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lb0/N;

    iget v7, v7, Lb0/N;->e:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    add-int/2addr v5, v0

    goto :goto_13

    :cond_1c
    if-ne v6, v4, :cond_1d

    const/4 v6, 0x0

    :cond_1d
    iget v3, v11, Lb0/c;->d:I

    if-ne v3, v13, :cond_1e

    move v3, v6

    goto :goto_14

    :cond_1e
    mul-int/lit8 v3, v3, 0x3

    add-int/2addr v3, v6

    div-int/lit8 v3, v3, 0x4

    :goto_14
    iput v3, v11, Lb0/c;->d:I

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    move v7, v4

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v3, :cond_1f

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lb0/N;

    iget v8, v8, Lb0/N;->f:I

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/2addr v5, v0

    goto :goto_15

    :cond_1f
    if-ne v7, v4, :cond_20

    const/4 v7, 0x0

    :cond_20
    if-ge v7, v6, :cond_21

    const-wide/16 v2, 0x0

    iput-wide v2, v11, Lb0/c;->c:J

    :cond_21
    const/4 v0, 0x0

    return v0

    :cond_22
    move v0, v9

    invoke-virtual/range {p0 .. p0}, Lb0/Y;->b()V

    return v0
.end method

.method public final e()Z
    .locals 1

    iget-boolean v0, p0, Lb0/Y;->h:Z

    return v0
.end method

.method public final f(J)V
    .locals 3

    iget-boolean v0, p0, Lb0/Y;->g:Z

    if-eqz v0, :cond_0

    const-string v0, "Callers should check whether the request is still valid before calling performMeasure()"

    invoke-static {v0}, LX/a;->a(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, Lb0/Y;->f:Z

    if-eqz v0, :cond_1

    const-string v0, "Request was already measured!"

    invoke-static {v0}, LX/a;->a(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/Y;->f:Z

    iget-object v0, p0, Lb0/Y;->e:Le1/f0;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Le1/f0;->e()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    invoke-interface {v0, v2, p1, p2}, Le1/f0;->d(IJ)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    const-string p1, "performComposition() must be called before performMeasure()"

    invoke-static {p1}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
.end method

.method public final g()Lb0/X;
    .locals 4

    iget-object v0, p0, Lb0/Y;->e:Le1/f0;

    if-eqz v0, :cond_1

    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, LE0/e;

    const/16 v3, 0x1d

    invoke-direct {v2, v3, v1}, LE0/e;-><init>(ILjava/lang/Object;)V

    invoke-interface {v0, v2}, Le1/f0;->b(LE0/e;)V

    iget-object v0, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    new-instance v1, Lb0/X;

    invoke-direct {v1, p0, v0}, Lb0/X;-><init>(Lb0/Y;Ljava/util/List;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1

    :cond_1
    const-string v0, "Should precompose before resolving nested prefetch states"

    invoke-static {v0}, LX/a;->b(Ljava/lang/String;)Ljava/lang/Void;

    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0
.end method

.method public final h(JJ)Z
    .locals 1

    iget-boolean v0, p0, Lb0/Y;->l:Z

    if-eqz v0, :cond_0

    const-wide/16 p3, 0x0

    :cond_0
    cmp-long p1, p1, p3

    if-lez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final i()V
    .locals 19

    move-object/from16 v0, p0

    sget v1, LT4/d;->b:I

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sget-wide v3, LT4/d;->a:J

    sub-long/2addr v1, v3

    iget-wide v3, v0, Lb0/Y;->o:J

    sget-object v5, LT4/c;->J:LT4/c;

    const-string v6, "unit"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v6, 0x1

    sub-long v8, v3, v6

    or-long/2addr v8, v6

    const-wide v10, 0x7fffffffffffffffL

    cmp-long v8, v8, v10

    const/4 v9, 0x1

    const v12, 0xf4240

    const-wide/16 v13, 0x0

    if-nez v8, :cond_1

    cmp-long v5, v1, v3

    if-nez v5, :cond_0

    sget v3, LT4/a;->K:I

    goto/16 :goto_2

    :cond_0
    invoke-static {v3, v4}, LO3/P3;->a(J)J

    move-result-wide v3

    sget v5, LT4/a;->K:I

    shr-long v5, v3, v9

    neg-long v5, v5

    long-to-int v3, v3

    and-int/2addr v3, v9

    shl-long v4, v5, v9

    int-to-long v6, v3

    add-long v13, v4, v6

    sget v3, LT4/b;->a:I

    goto/16 :goto_2

    :cond_1
    sub-long v15, v1, v6

    or-long/2addr v15, v6

    cmp-long v8, v15, v10

    if-nez v8, :cond_2

    invoke-static {v1, v2}, LO3/P3;->a(J)J

    move-result-wide v13

    goto/16 :goto_2

    :cond_2
    sub-long v10, v1, v3

    xor-long v17, v10, v1

    xor-long v6, v10, v3

    not-long v6, v6

    and-long v6, v17, v6

    cmp-long v6, v6, v13

    if-gez v6, :cond_d

    sget-object v6, LT4/c;->K:LT4/c;

    invoke-virtual {v5, v6}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v7

    if-gez v7, :cond_c

    const-wide/16 v7, 0x1

    invoke-static {v7, v8, v6, v5}, LO3/O3;->a(JLT4/c;LT4/c;)J

    move-result-wide v7

    div-long v10, v1, v7

    div-long v17, v3, v7

    sub-long v10, v10, v17

    rem-long v17, v1, v7

    rem-long/2addr v3, v7

    sub-long v3, v17, v3

    sget v7, LT4/a;->K:I

    invoke-static {v10, v11, v6}, LO3/N3;->b(JLT4/c;)J

    move-result-wide v6

    invoke-static {v3, v4, v5}, LO3/N3;->b(JLT4/c;)J

    move-result-wide v3

    invoke-static {v6, v7}, LT4/a;->b(J)Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-static {v3, v4}, LT4/a;->b(J)Z

    move-result v5

    if-eqz v5, :cond_b

    xor-long/2addr v3, v6

    cmp-long v3, v3, v13

    if-ltz v3, :cond_3

    goto/16 :goto_1

    :cond_3
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Summing infinite durations of different signs yields an undefined result."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v3, v4}, LT4/a;->b(J)Z

    move-result v5

    if-eqz v5, :cond_5

    :goto_0
    move-wide v6, v3

    goto :goto_1

    :cond_5
    long-to-int v5, v6

    and-int/2addr v5, v9

    long-to-int v8, v3

    and-int/2addr v8, v9

    if-ne v5, v8, :cond_9

    shr-long/2addr v6, v9

    shr-long/2addr v3, v9

    add-long/2addr v6, v3

    if-nez v5, :cond_7

    const-wide v3, -0x3ffffffffffa14bfL    # -2.0000000001722644

    cmp-long v3, v3, v6

    if-gtz v3, :cond_6

    const-wide v3, 0x3ffffffffffa14c0L    # 1.999999999913868

    cmp-long v3, v6, v3

    if-gez v3, :cond_6

    shl-long v3, v6, v9

    sget v5, LT4/b;->a:I

    goto :goto_0

    :cond_6
    int-to-long v3, v12

    div-long/2addr v6, v3

    invoke-static {v6, v7}, LO3/N3;->a(J)J

    move-result-wide v3

    goto :goto_0

    :cond_7
    const-wide v3, -0x431bde82d7aL

    cmp-long v3, v3, v6

    if-gtz v3, :cond_8

    const-wide v3, 0x431bde82d7bL

    cmp-long v3, v6, v3

    if-gez v3, :cond_8

    int-to-long v3, v12

    mul-long/2addr v6, v3

    shl-long v3, v6, v9

    sget v5, LT4/b;->a:I

    goto :goto_0

    :cond_8
    invoke-static {v6, v7}, LO3/y3;->g(J)J

    move-result-wide v3

    invoke-static {v3, v4}, LO3/N3;->a(J)J

    move-result-wide v3

    goto :goto_0

    :cond_9
    if-ne v5, v9, :cond_a

    shr-long v5, v6, v9

    shr-long/2addr v3, v9

    invoke-static {v5, v6, v3, v4}, LT4/a;->a(JJ)J

    move-result-wide v3

    goto :goto_0

    :cond_a
    shr-long/2addr v3, v9

    shr-long v5, v6, v9

    invoke-static {v3, v4, v5, v6}, LT4/a;->a(JJ)J

    move-result-wide v3

    goto :goto_0

    :cond_b
    :goto_1
    move-wide v13, v6

    goto :goto_2

    :cond_c
    invoke-static {v10, v11}, LO3/P3;->a(J)J

    move-result-wide v3

    sget v5, LT4/a;->K:I

    shr-long v5, v3, v9

    neg-long v5, v5

    long-to-int v3, v3

    and-int/2addr v3, v9

    shl-long v4, v5, v9

    int-to-long v6, v3

    add-long/2addr v4, v6

    sget v3, LT4/b;->a:I

    move-wide v13, v4

    goto :goto_2

    :cond_d
    invoke-static {v10, v11, v5}, LO3/N3;->b(JLT4/c;)J

    move-result-wide v3

    move-wide v13, v3

    :goto_2
    shr-long v3, v13, v9

    sget v5, LT4/a;->K:I

    long-to-int v5, v13

    and-int/2addr v5, v9

    if-nez v5, :cond_e

    move-wide v10, v3

    goto :goto_3

    :cond_e
    const-wide v5, 0x8637bd05af6L

    cmp-long v5, v3, v5

    if-lez v5, :cond_f

    const-wide v10, 0x7fffffffffffffffL

    goto :goto_3

    :cond_f
    const-wide v5, -0x8637bd05af6L

    cmp-long v5, v3, v5

    if-gez v5, :cond_10

    const-wide/high16 v10, -0x8000000000000000L

    goto :goto_3

    :cond_10
    int-to-long v5, v12

    mul-long v10, v3, v5

    :goto_3
    iput-wide v10, v0, Lb0/Y;->n:J

    iget-wide v3, v0, Lb0/Y;->m:J

    sub-long/2addr v3, v10

    iput-wide v3, v0, Lb0/Y;->m:J

    iput-wide v1, v0, Lb0/Y;->o:J

    const-string v1, "compose:lazy:prefetch:available_time_nanos"

    invoke-static {v1, v3, v4}, LO3/G;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HandleAndRequestImpl { index = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lb0/Y;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", constraints = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lb0/Y;->d:LD1/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isComposed = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lb0/Y;->e()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isMeasured = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lb0/Y;->f:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isCanceled = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lb0/Y;->g:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
