.class public final LF0/c;
.super LF0/d;
.source "SourceFile"


# virtual methods
.method public final C(LK4/c;LK4/c;)LF0/d;
    .locals 2

    new-instance v0, LF0/a;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1, p2}, LF0/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p1, LF0/p;

    const/4 p2, 0x0

    invoke-direct {p1, p2, v0}, LF0/p;-><init>(ILK4/c;)V

    invoke-static {p1}, LF0/q;->f(LK4/c;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LF0/h;

    check-cast p1, LF0/d;

    return-object p1
.end method

.method public final c()V
    .locals 2

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, LF0/h;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final k()V
    .locals 1

    invoke-static {}, LF0/w;->h()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final l()V
    .locals 1

    invoke-static {}, LF0/w;->h()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final m()V
    .locals 0

    invoke-static {}, LF0/q;->a()V

    return-void
.end method

.method public final u(LK4/c;)LF0/h;
    .locals 2

    new-instance v0, LF0/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p1}, LF0/b;-><init>(ILK4/c;)V

    new-instance p1, LF0/p;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, LF0/p;-><init>(ILK4/c;)V

    invoke-static {p1}, LF0/q;->f(LK4/c;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LF0/h;

    check-cast p1, LF0/g;

    return-object p1
.end method

.method public final w()LF0/w;
    .locals 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot apply the global snapshot directly. Call Snapshot.advanceGlobalSnapshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
