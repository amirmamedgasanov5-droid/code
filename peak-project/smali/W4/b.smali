.class public final LW4/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/z0;


# instance fields
.field public I:Ljava/lang/Object;

.field public J:LU4/g;

.field public final synthetic K:LW4/c;


# direct methods
.method public constructor <init>(LW4/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LW4/b;->K:LW4/c;

    sget-object p1, LW4/e;->p:LZ4/u;

    iput-object p1, p0, LW4/b;->I:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(LD4/c;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v7, p0

    const/4 v0, 0x7

    sget-object v1, LW4/c;->P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v14, v7, LW4/b;->K:LW4/c;

    invoke-virtual {v1, v14}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW4/k;

    :goto_0
    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, LW4/c;->K:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v14}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    const/4 v15, 0x1

    invoke-virtual {v14, v2, v3, v15}, LW4/c;->u(JZ)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v0, LW4/e;->l:LZ4/u;

    iput-object v0, v7, LW4/b;->I:Ljava/lang/Object;

    invoke-virtual {v14}, LW4/c;->p()Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto/16 :goto_8

    :cond_0
    sget v1, LZ4/t;->a:I

    throw v0

    :cond_1
    sget-object v2, LW4/c;->L:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v14}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v16

    sget v2, LW4/e;->b:I

    int-to-long v2, v2

    div-long v4, v16, v2

    rem-long v2, v16, v2

    long-to-int v6, v2

    iget-wide v2, v1, LZ4/s;->c:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_3

    invoke-virtual {v14, v4, v5, v1}, LW4/c;->n(JLW4/k;)LW4/k;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    move-object v4, v2

    goto :goto_1

    :cond_3
    move-object v4, v1

    :goto_1
    const/4 v13, 0x0

    move-object v8, v14

    move-object v9, v4

    move v10, v6

    move-wide/from16 v11, v16

    invoke-virtual/range {v8 .. v13}, LW4/c;->C(LW4/k;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v8, LW4/e;->m:LZ4/u;

    if-eq v1, v8, :cond_13

    sget-object v9, LW4/e;->o:LZ4/u;

    if-ne v1, v9, :cond_5

    invoke-virtual {v14}, LW4/c;->s()J

    move-result-wide v1

    cmp-long v1, v16, v1

    if-gez v1, :cond_4

    invoke-virtual {v4}, LZ4/c;->a()V

    :cond_4
    move-object v1, v4

    goto :goto_0

    :cond_5
    sget-object v2, LW4/e;->n:LZ4/u;

    if-ne v1, v2, :cond_12

    iget-object v10, v7, LW4/b;->K:LW4/c;

    invoke-static/range {p1 .. p1}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v1

    invoke-static {v1}, LU4/y;->l(LB4/d;)LU4/g;

    move-result-object v11

    :try_start_0
    iput-object v11, v7, LW4/b;->J:LU4/g;

    move-object v1, v10

    move-object v2, v4

    move v3, v6

    move-object v12, v4

    move-wide/from16 v4, v16

    move v13, v6

    move-object/from16 v6, p0

    invoke-virtual/range {v1 .. v6}, LW4/c;->C(LW4/k;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_6

    invoke-virtual {v7, v12, v13}, LW4/b;->b(LZ4/s;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_6

    :cond_6
    const/4 v8, 0x0

    iget-object v13, v11, LU4/g;->M:LB4/i;

    iget-object v6, v10, LW4/c;->J:LK4/c;

    if-ne v1, v9, :cond_11

    :try_start_1
    invoke-virtual {v10}, LW4/c;->s()J

    move-result-wide v1

    cmp-long v1, v16, v1

    if-gez v1, :cond_7

    invoke-virtual {v12}, LZ4/c;->a()V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_7

    :cond_7
    :goto_2
    sget-object v1, LW4/c;->P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v10}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW4/k;

    :goto_3
    sget-object v2, LW4/c;->K:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v10}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->get(Ljava/lang/Object;)J

    move-result-wide v2

    invoke-virtual {v10, v2, v3, v15}, LW4/c;->u(JZ)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v0, v7, LW4/b;->J:LU4/g;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iput-object v8, v7, LW4/b;->J:LU4/g;

    sget-object v1, LW4/e;->l:LZ4/u;

    iput-object v1, v7, LW4/b;->I:Ljava/lang/Object;

    invoke-virtual {v14}, LW4/c;->p()Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_8

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, LU4/g;->y(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_8
    invoke-static {v1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v1

    invoke-virtual {v0, v1}, LU4/g;->y(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_9
    sget-object v2, LW4/c;->L:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    invoke-virtual {v2, v10}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    move-result-wide v16

    sget v2, LW4/e;->b:I

    int-to-long v2, v2

    div-long v4, v16, v2

    rem-long v2, v16, v2

    long-to-int v9, v2

    iget-wide v2, v1, LZ4/s;->c:J

    cmp-long v2, v2, v4

    if-eqz v2, :cond_b

    invoke-virtual {v10, v4, v5, v1}, LW4/c;->n(JLW4/k;)LW4/k;

    move-result-object v2

    if-nez v2, :cond_a

    goto :goto_3

    :cond_a
    move-object v12, v2

    goto :goto_4

    :cond_b
    move-object v12, v1

    :goto_4
    move-object v1, v10

    move-object v2, v12

    move v3, v9

    move-wide/from16 v4, v16

    move-object v15, v6

    move-object/from16 v6, p0

    invoke-virtual/range {v1 .. v6}, LW4/c;->C(LW4/k;IJLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LW4/e;->m:LZ4/u;

    if-ne v1, v2, :cond_c

    invoke-virtual {v7, v12, v9}, LW4/b;->b(LZ4/s;I)V

    goto :goto_6

    :cond_c
    sget-object v2, LW4/e;->o:LZ4/u;

    if-ne v1, v2, :cond_e

    invoke-virtual {v10}, LW4/c;->s()J

    move-result-wide v1

    cmp-long v1, v16, v1

    if-gez v1, :cond_d

    invoke-virtual {v12}, LZ4/c;->a()V

    :cond_d
    move-object v1, v12

    move-object v6, v15

    const/4 v15, 0x1

    goto :goto_3

    :cond_e
    sget-object v2, LW4/e;->n:LZ4/u;

    if-eq v1, v2, :cond_10

    invoke-virtual {v12}, LZ4/c;->a()V

    iput-object v1, v7, LW4/b;->I:Ljava/lang/Object;

    iput-object v8, v7, LW4/b;->J:LU4/g;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    if-eqz v15, :cond_f

    new-instance v8, LG1/i;

    invoke-direct {v8, v15, v1, v13, v0}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    :cond_f
    :goto_5
    invoke-virtual {v11, v8, v2}, LU4/g;->C(LK4/c;Ljava/lang/Object;)V

    goto :goto_6

    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unexpected"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    move-object v15, v6

    invoke-virtual {v12}, LZ4/c;->a()V

    iput-object v1, v7, LW4/b;->I:Ljava/lang/Object;

    iput-object v8, v7, LW4/b;->J:LU4/g;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    if-eqz v15, :cond_f

    new-instance v8, LG1/i;

    invoke-direct {v8, v15, v1, v13, v0}, LG1/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :goto_6
    invoke-virtual {v11}, LU4/g;->o()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :goto_7
    invoke-virtual {v11}, LU4/g;->z()V

    throw v0

    :cond_12
    move-object v12, v4

    invoke-virtual {v12}, LZ4/c;->a()V

    iput-object v1, v7, LW4/b;->I:Ljava/lang/Object;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    :goto_8
    return-object v0

    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "unreachable"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(LZ4/s;I)V
    .locals 1

    iget-object v0, p0, LW4/b;->J:LU4/g;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1, p2}, LU4/g;->b(LZ4/s;I)V

    :cond_0
    return-void
.end method

.method public final c()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LW4/b;->I:Ljava/lang/Object;

    sget-object v1, LW4/e;->p:LZ4/u;

    if-eq v0, v1, :cond_1

    iput-object v1, p0, LW4/b;->I:Ljava/lang/Object;

    sget-object v1, LW4/e;->l:LZ4/u;

    if-eq v0, v1, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, LW4/b;->K:LW4/c;

    invoke-virtual {v0}, LW4/c;->q()Ljava/lang/Throwable;

    move-result-object v0

    sget v1, LZ4/t;->a:I

    throw v0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "`hasNext()` has not been invoked"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
