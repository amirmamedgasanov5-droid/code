.class public final LT3/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:LT3/h;

.field public c:Z

.field public volatile d:Z

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Exception;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    new-instance v0, LT3/h;

    invoke-direct {v0}, LT3/h;-><init>()V

    iput-object v0, p0, LT3/j;->b:LT3/h;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/concurrent/Executor;LT3/c;)V
    .locals 1

    new-instance v0, LT3/g;

    invoke-direct {v0, p1, p2}, LT3/g;-><init>(Ljava/util/concurrent/Executor;LT3/c;)V

    iget-object p1, p0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, v0}, LT3/h;->s(LT3/g;)V

    invoke-virtual {p0}, LT3/j;->k()V

    return-void
.end method

.method public final b(Ljava/util/concurrent/Executor;LT3/d;)V
    .locals 1

    new-instance v0, LT3/g;

    invoke-direct {v0, p1, p2}, LT3/g;-><init>(Ljava/util/concurrent/Executor;LT3/d;)V

    iget-object p1, p0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, v0}, LT3/h;->s(LT3/g;)V

    invoke-virtual {p0}, LT3/j;->k()V

    return-void
.end method

.method public final c()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    const-string v2, "Task is not yet complete"

    invoke-static {v2, v1}, Lu3/s;->h(Ljava/lang/String;Z)V

    iget-boolean v1, p0, LT3/j;->d:Z

    if-nez v1, :cond_1

    iget-object v1, p0, LT3/j;->f:Ljava/lang/Exception;

    if-nez v1, :cond_0

    iget-object v1, p0, LT3/j;->e:Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    new-instance v2, LD2/c;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_1
    new-instance v1, Ljava/util/concurrent/CancellationException;

    const-string v2, "Task is already canceled."

    invoke-direct {v1, v2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final d()Z
    .locals 2

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final e()Z
    .locals 3

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v1, p0, LT3/j;->d:Z

    if-nez v1, :cond_0

    iget-object v1, p0, LT3/j;->f:Ljava/lang/Exception;

    if-nez v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit v0

    return v2

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final f(Ljava/lang/Exception;)V
    .locals 2

    const-string v0, "Exception must not be null"

    invoke-static {p1, v0}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, LT3/j;->j()V

    const/4 v1, 0x1

    iput-boolean v1, p0, LT3/j;->c:Z

    iput-object p1, p0, LT3/j;->f:Ljava/lang/Exception;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, p0}, LT3/h;->t(LT3/j;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final g(Ljava/lang/Object;)V
    .locals 2

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, LT3/j;->j()V

    const/4 v1, 0x1

    iput-boolean v1, p0, LT3/j;->c:Z

    iput-object p1, p0, LT3/j;->e:Ljava/lang/Object;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, p0}, LT3/h;->t(LT3/j;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, LT3/j;->c:Z

    iput-boolean v1, p0, LT3/j;->d:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, LT3/j;->b:LT3/h;

    invoke-virtual {v0, p0}, LT3/h;->t(LT3/j;)V

    return-void

    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public final i(Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, LT3/j;->c:Z

    iput-object p1, p0, LT3/j;->e:Ljava/lang/Object;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, p0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, p0}, LT3/h;->t(LT3/j;)V

    return v1

    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final j()V
    .locals 4

    iget-boolean v0, p0, LT3/j;->c:Z

    if-eqz v0, :cond_4

    sget v0, LT3/a;->I:I

    invoke-virtual {p0}, LT3/j;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LT3/j;->f:Ljava/lang/Exception;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    invoke-virtual {p0}, LT3/j;->e()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, LT3/j;->d:Z

    if-eqz v0, :cond_0

    const-string v0, "cancellation"

    goto :goto_0

    :cond_0
    const-string v0, "unknown issue"

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, LT3/j;->c()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "result "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, "failure"

    :goto_0
    new-instance v2, LT3/a;

    const-string v3, "Complete with: "

    invoke-virtual {v3, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_3
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v0, "DuplicateTaskCompletionException can only be created from completed Task."

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    :goto_1
    throw v2

    :cond_4
    return-void
.end method

.method public final k()V
    .locals 2

    iget-object v0, p0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LT3/j;->c:Z

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, LT3/j;->b:LT3/h;

    invoke-virtual {v0, p0}, LT3/h;->t(LT3/j;)V

    return-void

    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
