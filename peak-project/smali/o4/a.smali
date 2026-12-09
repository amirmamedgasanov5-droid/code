.class public final Lo4/a;
.super Li4/e;
.source "SourceFile"


# static fields
.field public static final h:LD/j;

.field public static i:Z = true


# instance fields
.field public final d:Lo4/d;

.field public final e:LP3/V7;

.field public final f:Lo0/p;

.field public final g:Lp4/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, LD/j;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, LD/j;-><init>(I)V

    sput-object v0, Lo4/a;->h:LD/j;

    return-void
.end method

.method public constructor <init>(LP3/V7;Lo4/d;Lp4/a;)V
    .locals 1

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lo4/a;->h:LD/j;

    invoke-direct {p0, v0}, Li4/e;-><init>(LD/j;)V

    iput-object p1, p0, Lo4/a;->e:LP3/V7;

    iput-object p2, p0, Lo4/a;->d:Lo4/d;

    invoke-static {}, Li4/g;->c()Li4/g;

    move-result-object p1

    invoke-virtual {p1}, Li4/g;->b()Landroid/content/Context;

    move-result-object p1

    new-instance p2, Lo0/p;

    invoke-direct {p2, p1}, Lo0/p;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lo4/a;->f:Lo0/p;

    iput-object p3, p0, Lo4/a;->g:Lp4/a;

    return-void
.end method


# virtual methods
.method public final b(Lk4/a;)Lm4/d;
    .locals 5

    monitor-enter p0

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v2, p0, Lo4/a;->d:Lo4/d;

    invoke-interface {v2, p1}, Lo4/d;->b(Lk4/a;)Lm4/d;

    move-result-object v2

    sget-object v3, LP3/C5;->J:LP3/C5;

    invoke-virtual {p0, v3, v0, v1, p1}, Lo4/a;->c(LP3/C5;JLk4/a;)V

    const/4 v3, 0x0

    sput-boolean v3, Lo4/a;->i:Z
    :try_end_1
    .catch Le4/a; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception v2

    :try_start_2
    iget v3, v2, Le4/a;->I:I

    const/16 v4, 0xe

    if-ne v3, v4, :cond_0

    sget-object v3, LP3/C5;->K:LP3/C5;

    goto :goto_0

    :cond_0
    sget-object v3, LP3/C5;->N:LP3/C5;

    :goto_0
    invoke-virtual {p0, v3, v0, v1, p1}, Lo4/a;->c(LP3/C5;JLk4/a;)V

    throw v2

    :goto_1
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public final c(LP3/C5;JLk4/a;)V
    .locals 28

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    sub-long v14, v1, p2

    new-instance v8, Lo4/h;

    move-object v1, v8

    move-object/from16 v2, p0

    move-wide v3, v14

    move-object/from16 v5, p1

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lo4/h;-><init>(Lo4/a;JLP3/C5;Lk4/a;)V

    iget-object v1, v7, Lo4/a;->e:LP3/V7;

    sget-object v2, LP3/D5;->O:LP3/D5;

    invoke-virtual {v1, v8, v2}, LP3/V7;->b(LP3/U7;LP3/D5;)V

    new-instance v1, LP3/A0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, LP3/A0;->a:Ljava/lang/Object;

    sget-boolean v2, Lo4/a;->i:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v1, LP3/A0;->b:Ljava/lang/Object;

    new-instance v2, Lh4/c;

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Lh4/c;-><init>(IZ)V

    iget-object v3, v7, Lo4/a;->g:Lp4/a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, LP3/e7;->J:LP3/e7;

    iput-object v3, v2, Lh4/c;->J:Ljava/lang/Object;

    new-instance v3, LP3/f7;

    invoke-direct {v3, v2}, LP3/f7;-><init>(Lh4/c;)V

    iput-object v3, v1, LP3/A0;->c:Ljava/lang/Object;

    new-instance v10, LP3/B0;

    invoke-direct {v10, v1}, LP3/B0;-><init>(LP3/A0;)V

    new-instance v13, LC/f;

    const/16 v1, 0x1d

    invoke-direct {v13, v1, v7}, LC/f;-><init>(ILjava/lang/Object;)V

    sget-object v1, Li4/l;->I:Li4/l;

    new-instance v2, LP3/T7;

    iget-object v9, v7, Lo4/a;->e:LP3/V7;

    move-object v8, v2

    move-wide v11, v14

    invoke-direct/range {v8 .. v13}, LP3/T7;-><init>(LP3/V7;LP3/B0;JLC/f;)V

    invoke-virtual {v1, v2}, Li4/l;->execute(Ljava/lang/Runnable;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v22

    sub-long v20, v22, v14

    iget-object v1, v7, Lo4/a;->f:Lo0/p;

    iget-object v2, v7, Lo4/a;->g:Lp4/a;

    invoke-virtual {v2}, Lp4/a;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    const/16 v2, 0x5efd

    :goto_0
    move/from16 v17, v2

    goto :goto_1

    :cond_0
    const/16 v2, 0x5ef2

    goto :goto_0

    :goto_1
    iget v0, v0, LP3/C5;->I:I

    monitor-enter v1

    :try_start_0
    iget-object v2, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    const-wide/16 v8, -0x1

    cmp-long v2, v5, v8

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    iget-object v2, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    sub-long v5, v3, v5

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v8, 0x1e

    invoke-virtual {v2, v8, v9}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v2, v5, v8

    if-gtz v2, :cond_2

    monitor-exit v1

    goto :goto_3

    :cond_2
    :goto_2
    :try_start_1
    iget-object v2, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v2, Lw3/b;

    new-instance v5, Lu3/j;

    new-instance v6, Lu3/g;

    const/16 v27, -0x1

    const/16 v19, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v16, v6

    move/from16 v18, v0

    invoke-direct/range {v16 .. v27}, Lu3/g;-><init>(IIIJJLjava/lang/String;Ljava/lang/String;II)V

    filled-new-array {v6}, [Lu3/g;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0}, Lu3/j;-><init>(ILjava/util/List;)V

    invoke-virtual {v2, v5}, Lw3/b;->c(Lu3/j;)LT3/j;

    move-result-object v0

    new-instance v2, LP3/W7;

    invoke-direct {v2, v3, v4, v1}, LP3/W7;-><init>(JLjava/lang/Object;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, LT3/f;->a:LT3/i;

    invoke-virtual {v0, v3, v2}, LT3/j;->a(Ljava/util/concurrent/Executor;LT3/c;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    :goto_3
    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
