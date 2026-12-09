.class public final Lt3/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LT3/b;


# instance fields
.field public final I:Lt3/d;

.field public final J:I

.field public final K:Lt3/a;

.field public final L:J

.field public final M:J


# direct methods
.method public constructor <init>(Lt3/d;ILt3/a;JJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/u;->I:Lt3/d;

    iput p2, p0, Lt3/u;->J:I

    iput-object p3, p0, Lt3/u;->K:Lt3/a;

    iput-wide p4, p0, Lt3/u;->L:J

    iput-wide p6, p0, Lt3/u;->M:J

    return-void
.end method

.method public static a(Lt3/p;Lcom/google/android/gms/common/internal/a;I)Lu3/c;
    .locals 4

    iget-object p1, p1, Lcom/google/android/gms/common/internal/a;->u:Lu3/y;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lu3/y;->L:Lu3/c;

    :goto_0
    if-eqz p1, :cond_7

    iget-boolean v1, p1, Lu3/c;->J:Z

    if-eqz v1, :cond_7

    iget-object v1, p1, Lu3/c;->L:[I

    const/4 v2, 0x0

    if-nez v1, :cond_3

    iget-object v1, p1, Lu3/c;->N:[I

    if-nez v1, :cond_1

    goto :goto_3

    :cond_1
    :goto_1
    array-length v3, v1

    if-ge v2, v3, :cond_4

    aget v3, v1, v2

    if-ne v3, p2, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    array-length v3, v1

    if-ge v2, v3, :cond_7

    aget v3, v1, v2

    if-ne v3, p2, :cond_6

    :cond_4
    :goto_3
    iget p0, p0, Lt3/p;->l:I

    iget p2, p1, Lu3/c;->M:I

    if-ge p0, p2, :cond_5

    return-object p1

    :cond_5
    return-object v0

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    :goto_4
    return-object v0
.end method


# virtual methods
.method public final f(LT3/j;)V
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lt3/u;->I:Lt3/d;

    invoke-virtual {v2}, Lt3/d;->c()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-static {}, Lu3/h;->b()Lu3/h;

    move-result-object v2

    iget-object v2, v2, Lu3/h;->a:Ljava/lang/Object;

    check-cast v2, Lu3/i;

    if-eqz v2, :cond_1

    iget-boolean v3, v2, Lu3/i;->J:Z

    if-eqz v3, :cond_b

    :cond_1
    iget-object v3, v1, Lt3/u;->I:Lt3/d;

    iget-object v4, v1, Lt3/u;->K:Lt3/a;

    iget-object v3, v3, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lt3/p;

    if-eqz v3, :cond_b

    iget-object v4, v3, Lt3/p;->b:Ls3/c;

    instance-of v5, v4, Lcom/google/android/gms/common/internal/a;

    if-eqz v5, :cond_b

    check-cast v4, Lcom/google/android/gms/common/internal/a;

    iget-wide v5, v1, Lt3/u;->L:J

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    const/4 v6, 0x1

    const/4 v9, 0x0

    if-lez v5, :cond_2

    move v5, v6

    goto :goto_0

    :cond_2
    move v5, v9

    :goto_0
    iget v14, v4, Lcom/google/android/gms/common/internal/a;->p:I

    const/16 v10, 0x64

    if-eqz v2, :cond_5

    iget-boolean v11, v2, Lu3/i;->K:Z

    and-int/2addr v5, v11

    iget v11, v2, Lu3/i;->L:I

    iget v12, v2, Lu3/i;->M:I

    iget v2, v2, Lu3/i;->I:I

    iget-object v13, v4, Lcom/google/android/gms/common/internal/a;->u:Lu3/y;

    if-eqz v13, :cond_4

    invoke-virtual {v4}, Lcom/google/android/gms/common/internal/a;->a()Z

    move-result v13

    if-nez v13, :cond_4

    iget v5, v1, Lt3/u;->J:I

    invoke-static {v3, v4, v5}, Lt3/u;->a(Lt3/p;Lcom/google/android/gms/common/internal/a;I)Lu3/c;

    move-result-object v3

    if-eqz v3, :cond_b

    iget-boolean v4, v3, Lu3/c;->K:Z

    if-eqz v4, :cond_3

    iget-wide v4, v1, Lt3/u;->L:J

    cmp-long v4, v4, v7

    if-lez v4, :cond_3

    goto :goto_1

    :cond_3
    move v6, v9

    :goto_1
    iget v12, v3, Lu3/c;->M:I

    move v5, v6

    :cond_4
    move v3, v11

    move v4, v12

    goto :goto_2

    :cond_5
    const/16 v11, 0x1388

    move v2, v9

    move v4, v10

    move v3, v11

    :goto_2
    iget-object v6, v1, Lt3/u;->I:Lt3/d;

    invoke-virtual/range {p1 .. p1}, LT3/j;->e()Z

    move-result v11

    const/4 v12, -0x1

    if-eqz v11, :cond_6

    move v13, v9

    goto :goto_4

    :cond_6
    iget-boolean v9, v0, LT3/j;->d:Z

    if-eqz v9, :cond_7

    move v9, v10

    :goto_3
    move v13, v12

    goto :goto_4

    :cond_7
    iget-object v9, v0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v9

    :try_start_0
    iget-object v0, v0, LT3/j;->f:Ljava/lang/Exception;

    monitor-exit v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    instance-of v9, v0, Ls3/d;

    if-eqz v9, :cond_9

    check-cast v0, Ls3/d;

    iget-object v0, v0, Ls3/d;->I:Lcom/google/android/gms/common/api/Status;

    iget v9, v0, Lcom/google/android/gms/common/api/Status;->I:I

    iget-object v0, v0, Lcom/google/android/gms/common/api/Status;->L:Lr3/a;

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    iget v0, v0, Lr3/a;->J:I

    move v13, v0

    goto :goto_4

    :cond_9
    const/16 v9, 0x65

    goto :goto_3

    :goto_4
    if-eqz v5, :cond_a

    iget-wide v7, v1, Lt3/u;->L:J

    iget-wide v10, v1, Lt3/u;->M:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v17

    sub-long v10, v17, v10

    long-to-int v0, v10

    move/from16 v21, v0

    move-wide/from16 v16, v15

    goto :goto_5

    :cond_a
    move-wide/from16 v16, v7

    move/from16 v21, v12

    :goto_5
    iget v11, v1, Lt3/u;->J:I

    new-instance v0, Lu3/g;

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v10, v0

    move v12, v9

    move v5, v14

    move-wide v14, v7

    move/from16 v20, v5

    invoke-direct/range {v10 .. v21}, Lu3/g;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    int-to-long v7, v3

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lt3/v;

    move-object v15, v3

    move-object/from16 v16, v0

    move/from16 v17, v2

    move-wide/from16 v18, v7

    move/from16 v20, v4

    invoke-direct/range {v15 .. v20}, Lt3/v;-><init>(Lu3/g;IJI)V

    iget-object v0, v6, Lt3/d;->n:LK3/d;

    const/16 v2, 0x12

    invoke-virtual {v0, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_b
    :goto_6
    return-void
.end method
