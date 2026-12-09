.class public final LI1/f;
.super LO3/C2;
.source "SourceFile"


# virtual methods
.method public final a(LI1/h;LI1/d;LI1/d;)Z
    .locals 1

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, LI1/h;->J:LI1/d;

    if-ne v0, p2, :cond_0

    iput-object p3, p1, LI1/h;->J:LI1/d;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final b(LI1/h;Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 1

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, LI1/h;->I:Ljava/lang/Object;

    if-ne v0, p2, :cond_0

    iput-object p3, p1, LI1/h;->I:Ljava/lang/Object;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final c(LI1/h;LI1/g;LI1/g;)Z
    .locals 1

    monitor-enter p1

    :try_start_0
    iget-object v0, p1, LI1/h;->K:LI1/g;

    if-ne v0, p2, :cond_0

    iput-object p3, p1, LI1/h;->K:LI1/g;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p2

    goto :goto_0

    :cond_0
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p2
.end method

.method public final d(LI1/g;LI1/g;)V
    .locals 0

    iput-object p2, p1, LI1/g;->b:LI1/g;

    return-void
.end method

.method public final e(LI1/g;Ljava/lang/Thread;)V
    .locals 0

    iput-object p2, p1, LI1/g;->a:Ljava/lang/Thread;

    return-void
.end method
