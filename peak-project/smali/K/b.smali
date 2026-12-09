.class public final LK/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/t;
.implements Lx/j;


# instance fields
.field public final I:Ljava/lang/Object;

.field public final J:Landroidx/lifecycle/u;

.field public final K:LD/h;

.field public L:Z


# direct methods
.method public constructor <init>(Landroidx/lifecycle/u;LD/h;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, LK/b;->I:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, LK/b;->L:Z

    iput-object p1, p0, LK/b;->J:Landroidx/lifecycle/u;

    iput-object p2, p0, LK/b;->K:LD/h;

    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v1, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    invoke-virtual {p2}, LD/h;->i()V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, LD/h;->s()V

    :goto_0
    invoke-interface {p1}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    return-void
.end method


# virtual methods
.method public final a()Lz/p;
    .locals 1

    iget-object v0, p0, LK/b;->K:LD/h;

    iget-object v0, v0, LD/h;->W:LJ/h;

    return-object v0
.end method

.method public final b()Lz/q;
    .locals 1

    iget-object v0, p0, LK/b;->K:LD/h;

    iget-object v0, v0, LD/h;->X:Lz/U;

    return-object v0
.end method

.method public final h(Lz/n;)V
    .locals 4

    iget-object p1, p0, LK/b;->K:LD/h;

    iget-object v0, p1, LD/h;->R:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lz/o;->a:Lx/w;

    iget-object v2, p1, LD/h;->M:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, p1, LD/h;->Q:Lz/n;

    check-cast v2, Lx/w;

    iget-object v2, v2, Lx/w;->I:Ljava/lang/Object;

    check-cast v2, Lz/d;

    iget-object v3, v1, Lx/w;->I:Ljava/lang/Object;

    check-cast v3, Lz/d;

    invoke-virtual {v2, v3}, Lz/d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "Need to unbind all use cases before binding with extension enabled"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_1
    :goto_0
    iput-object v1, p1, LD/h;->Q:Lz/n;

    sget-object v2, Lz/n;->k:Lz/c;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_2

    iget-object v1, p1, LD/h;->W:LJ/h;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, p1, LD/h;->I:Lz/s;

    iget-object p1, p1, LD/h;->Q:Lz/n;

    invoke-interface {v1, p1}, Lz/s;->h(Lz/n;)V

    monitor-exit v0

    return-void

    :cond_2
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public onDestroy(Landroidx/lifecycle/u;)V
    .locals 2
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;
    .end annotation

    iget-object p1, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, LK/b;->K:LD/h;

    invoke-virtual {v0}, LD/h;->v()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, LD/h;->x(Ljava/util/ArrayList;)V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onPause(Landroidx/lifecycle/u;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_PAUSE:Landroidx/lifecycle/o;
    .end annotation

    iget-object p1, p0, LK/b;->K:LD/h;

    iget-object p1, p1, LD/h;->I:Lz/s;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lz/s;->d(Z)V

    return-void
.end method

.method public onResume(Landroidx/lifecycle/u;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_RESUME:Landroidx/lifecycle/o;
    .end annotation

    iget-object p1, p0, LK/b;->K:LD/h;

    iget-object p1, p1, LD/h;->I:Lz/s;

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lz/s;->d(Z)V

    return-void
.end method

.method public onStart(Landroidx/lifecycle/u;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_START:Landroidx/lifecycle/o;
    .end annotation

    iget-object p1, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-boolean v0, p0, LK/b;->L:Z

    if-nez v0, :cond_0

    iget-object v0, p0, LK/b;->K:LD/h;

    invoke-virtual {v0}, LD/h;->i()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    return-void

    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public onStop(Landroidx/lifecycle/u;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;
    .end annotation

    iget-object p1, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-boolean v0, p0, LK/b;->L:Z

    if-nez v0, :cond_0

    iget-object v0, p0, LK/b;->K:LD/h;

    invoke-virtual {v0}, LD/h;->s()V

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    :goto_0
    monitor-exit p1

    return-void

    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final p(Ljava/util/List;)V
    .locals 5

    iget-object v0, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LK/b;->K:LD/h;

    iget-object v2, v1, LD/h;->R:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    new-instance v3, Ljava/util/LinkedHashSet;

    iget-object v4, v1, LD/h;->M:Ljava/util/ArrayList;

    invoke-direct {v3, v4}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-interface {v3, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 p1, 0x0

    :try_start_2
    invoke-virtual {v1, v3, p1}, LD/h;->z(Ljava/util/LinkedHashSet;Z)V
    :try_end_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_5
    new-instance v1, LD/e;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :goto_0
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p1

    :goto_1
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p1
.end method

.method public final q()Ljava/util/List;
    .locals 2

    iget-object v0, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LK/b;->K:LD/h;

    invoke-virtual {v1}, LD/h;->v()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final r()V
    .locals 2

    iget-object v0, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LK/b;->L:Z

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    iget-object v1, p0, LK/b;->J:Landroidx/lifecycle/u;

    invoke-virtual {p0, v1}, LK/b;->onStop(Landroidx/lifecycle/u;)V

    const/4 v1, 0x1

    iput-boolean v1, p0, LK/b;->L:Z

    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final s()V
    .locals 4

    iget-object v0, p0, LK/b;->I:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, LK/b;->L:Z

    if-nez v1, :cond_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    iput-boolean v1, p0, LK/b;->L:Z

    iget-object v2, p0, LK/b;->J:Landroidx/lifecycle/u;

    invoke-interface {v2}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    iget-object v2, v2, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v3, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    if-eqz v1, :cond_2

    iget-object v1, p0, LK/b;->J:Landroidx/lifecycle/u;

    invoke-virtual {p0, v1}, LK/b;->onStart(Landroidx/lifecycle/u;)V

    :cond_2
    monitor-exit v0

    return-void

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
