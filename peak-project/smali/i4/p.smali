.class public final synthetic Li4/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:Li4/e;

.field public final synthetic J:Lh4/c;

.field public final synthetic K:Lq3/i;

.field public final synthetic L:Ljava/util/concurrent/Callable;

.field public final synthetic M:LT3/e;


# direct methods
.method public synthetic constructor <init>(Li4/e;Lh4/c;Lq3/i;Ljava/util/concurrent/Callable;LT3/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li4/p;->I:Li4/e;

    iput-object p2, p0, Li4/p;->J:Lh4/c;

    iput-object p3, p0, Li4/p;->K:Lq3/i;

    iput-object p4, p0, Li4/p;->L:Ljava/util/concurrent/Callable;

    iput-object p5, p0, Li4/p;->M:LT3/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    iget-object v0, p0, Li4/p;->I:Li4/e;

    iget-object v1, p0, Li4/p;->J:Lh4/c;

    iget-object v2, p0, Li4/p;->K:Lq3/i;

    iget-object v3, p0, Li4/p;->L:Ljava/util/concurrent/Callable;

    iget-object v4, p0, Li4/p;->M:LT3/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v5, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v5, LT3/j;

    invoke-virtual {v5}, LT3/j;->d()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v2}, Lq3/i;->v()V

    goto :goto_3

    :cond_0
    :try_start_0
    iget-object v5, v0, Li4/e;->c:Ljava/io/Serializable;

    check-cast v5, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_1

    move-object v5, v0

    check-cast v5, Lo4/a;

    monitor-enter v5
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v6, v5, Lo4/a;->d:Lo4/d;

    invoke-interface {v6}, Lo4/d;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    monitor-exit v5

    iget-object v0, v0, Li4/e;->c:Ljava/io/Serializable;

    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    :cond_1
    :goto_0
    iget-object v0, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v0, LT3/j;

    invoke-virtual {v0}, LT3/j;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v2}, Lq3/i;->v()V

    goto :goto_3

    :cond_2
    invoke-interface {v3}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    iget-object v3, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v3, LT3/j;

    invoke-virtual {v3}, LT3/j;->d()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Lq3/i;->v()V

    goto :goto_3

    :cond_3
    invoke-virtual {v4, v0}, LT3/e;->b(Ljava/lang/Object;)V

    goto :goto_3

    :goto_1
    new-instance v3, Le4/a;

    const-string v5, "Internal error has occurred when executing ML Kit tasks"

    invoke-direct {v3, v5, v0}, Le4/a;-><init>(Ljava/lang/String;Ljava/lang/Exception;)V

    throw v3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :goto_2
    iget-object v1, v1, Lh4/c;->J:Ljava/lang/Object;

    check-cast v1, LT3/j;

    invoke-virtual {v1}, LT3/j;->d()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {v2}, Lq3/i;->v()V

    goto :goto_3

    :cond_4
    invoke-virtual {v4, v0}, LT3/e;->a(Ljava/lang/Exception;)V

    :goto_3
    return-void
.end method
