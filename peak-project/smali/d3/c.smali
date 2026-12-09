.class public final Ld3/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Li2/h;


# instance fields
.field public a:Landroid/content/Context;


# virtual methods
.method public a(LO3/H4;)V
    .locals 9

    new-instance v7, Li2/a;

    const-string v0, "EmojiCompatInitializer"

    invoke-direct {v7, v0}, Li2/a;-><init>(Ljava/lang/String;)V

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    const-wide/16 v3, 0xf

    const/4 v1, 0x0

    const/4 v2, 0x1

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v0, 0x1

    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    new-instance v0, LH/i;

    const/4 v1, 0x4

    invoke-direct {v0, p0, p1, v8, v1}, LH/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Ld3/d;
    .locals 19

    move-object/from16 v0, p0

    iget-object v1, v0, Ld3/c;->a:Landroid/content/Context;

    if-eqz v1, :cond_0

    new-instance v2, Ld3/d;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    sget-object v3, Ld3/f;->a:Li4/b;

    invoke-static {v3}, Lf3/a;->a(Lf3/b;)Lw4/a;

    move-result-object v3

    iput-object v3, v2, Ld3/d;->I:Lw4/a;

    new-instance v3, LX3/a;

    invoke-direct {v3, v1}, LX3/a;-><init>(Ljava/lang/Object;)V

    iput-object v3, v2, Ld3/d;->J:LX3/a;

    new-instance v1, Le3/e;

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Le3/e;-><init>(LX3/a;I)V

    new-instance v4, Lo0/p;

    const/16 v5, 0x15

    invoke-direct {v4, v3, v5, v1}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v4}, Lf3/a;->a(Lf3/b;)Lw4/a;

    move-result-object v1

    iput-object v1, v2, Ld3/d;->K:Lw4/a;

    iget-object v1, v2, Ld3/d;->J:LX3/a;

    new-instance v3, Le3/e;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Le3/e;-><init>(LX3/a;I)V

    new-instance v1, Lh4/c;

    const/16 v4, 0x15

    invoke-direct {v1, v4, v3}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v1}, Lf3/a;->a(Lf3/b;)Lw4/a;

    move-result-object v1

    iput-object v1, v2, Ld3/d;->L:Lw4/a;

    new-instance v8, Lj4/a;

    const/16 v3, 0xb

    invoke-direct {v8, v3}, Lj4/a;-><init>(I)V

    iget-object v3, v2, Ld3/d;->J:LX3/a;

    new-instance v4, LB/d;

    const/16 v9, 0x12

    const/4 v10, 0x0

    move-object v5, v4

    move-object v6, v3

    move-object v7, v1

    invoke-direct/range {v5 .. v10}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    iget-object v12, v2, Ld3/d;->I:Lw4/a;

    iget-object v7, v2, Ld3/d;->K:Lw4/a;

    new-instance v14, LK/d;

    invoke-direct {v14}, Ljava/lang/Object;-><init>()V

    iput-object v12, v14, LK/d;->I:Ljava/lang/Object;

    iput-object v7, v14, LK/d;->J:Ljava/lang/Object;

    iput-object v4, v14, LK/d;->K:Ljava/lang/Object;

    iput-object v1, v14, LK/d;->L:Ljava/lang/Object;

    iput-object v1, v14, LK/d;->M:Ljava/lang/Object;

    new-instance v15, LP3/j5;

    move-object v5, v15

    move-object v6, v3

    move-object v8, v1

    move-object v9, v4

    move-object v10, v12

    move-object v11, v1

    invoke-direct/range {v5 .. v11}, LP3/j5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, LI0/a;

    invoke-direct {v3, v12, v1, v4, v1}, LI0/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v1, LB/d;

    const/16 v17, 0xf

    const/16 v18, 0x0

    move-object v13, v1

    move-object/from16 v16, v3

    invoke-direct/range {v13 .. v18}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    invoke-static {v1}, Lf3/a;->a(Lf3/b;)Lw4/a;

    move-result-object v1

    iput-object v1, v2, Ld3/d;->M:Lw4/a;

    return-object v2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-class v3, Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " must be set"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
