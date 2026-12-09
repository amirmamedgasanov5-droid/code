.class public abstract LC/h;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a(LW3/a;)Ljava/lang/Object;
    .locals 3

    invoke-interface {p0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Future was expected to be done, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-static {p0}, LC/h;->b(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    :goto_0
    :try_start_0
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    throw p0

    :catch_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static c(Ljava/lang/Object;)LC/j;
    .locals 2

    if-nez p0, :cond_0

    sget-object p0, LC/j;->K:LC/j;

    return-object p0

    :cond_0
    new-instance v0, LC/j;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LC/j;-><init>(ILjava/lang/Object;)V

    return-object v0
.end method

.method public static d(LW3/a;)LW3/a;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    :cond_0
    new-instance v0, LC/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p0

    return-object p0
.end method

.method public static e(ZLW3/a;LI1/i;LB/a;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, LC/f;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p2}, LC/f;-><init>(ILjava/lang/Object;)V

    new-instance v1, LC/g;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2, v0}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {p1, v1, p3}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    if-eqz p0, :cond_0

    new-instance p0, LB/c;

    const/4 p3, 0x2

    invoke-direct {p0, p3, p1}, LB/c;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    iget-object p2, p2, LI1/i;->c:LI1/m;

    if-eqz p2, :cond_0

    invoke-virtual {p2, p0, p1}, LI1/h;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_0
    return-void
.end method

.method public static f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;
    .locals 1

    new-instance v0, LC/b;

    invoke-direct {v0, p1, p0}, LC/b;-><init>(LC/a;LW3/a;)V

    invoke-interface {p0, v0, p2}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-object v0
.end method
