.class public abstract LO3/m;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a()LB/a;
    .locals 2

    sget-object v0, LB/a;->J:LB/a;

    if-eqz v0, :cond_0

    sget-object v0, LB/a;->J:LB/a;

    goto :goto_1

    :cond_0
    const-class v0, LB/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, LB/a;->J:LB/a;

    if-nez v1, :cond_1

    new-instance v1, LB/a;

    invoke-direct {v1}, LB/a;-><init>()V

    sput-object v1, LB/a;->J:LB/a;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, LB/a;->J:LB/a;

    :goto_1
    return-object v0

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static b()LB/h;
    .locals 2

    sget-object v0, LB/h;->K:LB/h;

    if-eqz v0, :cond_0

    sget-object v0, LB/h;->K:LB/h;

    goto :goto_1

    :cond_0
    const-class v0, LB/h;

    monitor-enter v0

    :try_start_0
    sget-object v1, LB/h;->K:LB/h;

    if-nez v1, :cond_1

    new-instance v1, LB/h;

    invoke-direct {v1}, LB/h;-><init>()V

    sput-object v1, LB/h;->K:LB/h;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, LB/h;->K:LB/h;

    :goto_1
    return-object v0

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static c()LB/f;
    .locals 4

    sget-object v0, LB/i;->a:LB/f;

    if-eqz v0, :cond_0

    sget-object v0, LB/i;->a:LB/f;

    goto :goto_1

    :cond_0
    const-class v0, LB/i;

    monitor-enter v0

    :try_start_0
    sget-object v1, LB/i;->a:LB/f;

    if-nez v1, :cond_1

    new-instance v1, LB/f;

    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v1, v2}, LB/f;-><init>(Landroid/os/Handler;)V

    sput-object v1, LB/i;->a:LB/f;

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_1
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget-object v0, LB/i;->a:LB/f;

    :goto_1
    return-object v0

    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
