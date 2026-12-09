.class public final LT3/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LT3/j;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LT3/j;

    invoke-direct {v0}, LT3/j;-><init>()V

    iput-object v0, p0, LT3/e;->a:LT3/j;

    return-void
.end method

.method public constructor <init>(Lh4/c;)V
    .locals 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, LT3/j;

    invoke-direct {v0}, LT3/j;-><init>()V

    iput-object v0, p0, LT3/e;->a:LT3/j;

    new-instance v0, Lq3/i;

    const/16 v1, 0xb

    invoke-direct {v0, v1, p0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    new-instance v1, LC/f;

    const/16 v2, 0xb

    invoke-direct {v1, v2, v0}, LC/f;-><init>(ILjava/lang/Object;)V

    sget-object v0, LT3/f;->a:LT3/i;

    iget-object p1, p1, Lh4/c;->J:Ljava/lang/Object;

    check-cast p1, LT3/j;

    invoke-virtual {p1, v0, v1}, LT3/j;->b(Ljava/util/concurrent/Executor;LT3/d;)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Exception;)V
    .locals 1

    iget-object v0, p0, LT3/e;->a:LT3/j;

    invoke-virtual {v0, p1}, LT3/j;->f(Ljava/lang/Exception;)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LT3/e;->a:LT3/j;

    invoke-virtual {v0, p1}, LT3/j;->g(Ljava/lang/Object;)V

    return-void
.end method

.method public final c(Ljava/lang/Exception;)Z
    .locals 3

    iget-object v0, p0, LT3/e;->a:LT3/j;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Exception must not be null"

    invoke-static {p1, v1}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LT3/j;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v2, v0, LT3/j;->c:Z

    if-eqz v2, :cond_0

    monitor-exit v1

    const/4 p1, 0x0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    const/4 v2, 0x1

    iput-boolean v2, v0, LT3/j;->c:Z

    iput-object p1, v0, LT3/j;->f:Ljava/lang/Exception;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p1, v0, LT3/j;->b:LT3/h;

    invoke-virtual {p1, v0}, LT3/h;->t(LT3/j;)V

    move p1, v2

    :goto_0
    return p1

    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
