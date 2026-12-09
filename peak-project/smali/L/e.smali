.class public final LL/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lu3/b;


# instance fields
.field public a:Z

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lq/j;Lr/p;)V
    .locals 5

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 16
    iput-boolean v0, p0, LL/e;->a:Z

    .line 17
    new-instance v0, Lq/v0;

    invoke-direct {v0, p0}, Lq/v0;-><init>(LL/e;)V

    iput-object v0, p0, LL/e;->f:Ljava/lang/Object;

    .line 18
    iput-object p1, p0, LL/e;->b:Ljava/lang/Object;

    .line 19
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 20
    :try_start_0
    invoke-static {}, Lq/a;->a()Landroid/hardware/camera2/CameraCharacteristics$Key;

    move-result-object v0

    invoke-virtual {p2, v0}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Range;
    :try_end_0
    .catch Ljava/lang/AssertionError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 21
    const-string v1, "ZoomControl"

    const-string v2, "AssertionError, fail to get camera characteristic."

    invoke-static {v1, v2, v0}, LP3/c5;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_0

    .line 22
    new-instance v0, Lk/t;

    invoke-direct {v0, p2}, Lk/t;-><init>(Lr/p;)V

    goto :goto_1

    .line 23
    :cond_0
    new-instance v0, Lq/p;

    invoke-direct {v0, p2}, Lq/p;-><init>(Ljava/lang/Object;)V

    .line 24
    :goto_1
    iput-object v0, p0, LL/e;->e:Ljava/lang/Object;

    .line 25
    new-instance p2, LN0/a;

    invoke-interface {v0}, Lq/w0;->w()F

    move-result v1

    invoke-interface {v0}, Lq/w0;->r()F

    move-result v0

    invoke-direct {p2, v1, v0}, LN0/a;-><init>(FF)V

    iput-object p2, p0, LL/e;->d:Ljava/lang/Object;

    .line 26
    invoke-virtual {p2}, LN0/a;->g()V

    .line 27
    new-instance v0, Landroidx/lifecycle/E;

    .line 28
    new-instance v1, LD/a;

    invoke-virtual {p2}, LN0/a;->d()F

    move-result v2

    .line 29
    invoke-virtual {p2}, LN0/a;->b()F

    move-result v3

    .line 30
    invoke-virtual {p2}, LN0/a;->c()F

    move-result v4

    invoke-virtual {p2}, LN0/a;->a()F

    move-result p2

    invoke-direct {v1, v2, v3, v4, p2}, LD/a;-><init>(FFFF)V

    .line 31
    invoke-direct {v0, v1}, Landroidx/lifecycle/C;-><init>(Ljava/lang/Object;)V

    .line 32
    iput-object v0, p0, LL/e;->c:Ljava/lang/Object;

    .line 33
    iget-object p2, p0, LL/e;->f:Ljava/lang/Object;

    check-cast p2, Lq/v0;

    invoke-virtual {p1, p2}, Lq/j;->a(Lq/i;)V

    return-void
.end method

.method public constructor <init>(Lq/j;Lr/p;LB/k;)V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, LL/e;->a:Z

    .line 12
    iput-object p1, p0, LL/e;->b:Ljava/lang/Object;

    .line 13
    new-instance p1, LF0/A;

    invoke-direct {p1, p2}, LF0/A;-><init>(Lr/p;)V

    iput-object p1, p0, LL/e;->c:Ljava/lang/Object;

    .line 14
    iput-object p3, p0, LL/e;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lt3/d;Ls3/c;Lt3/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LL/e;->f:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-object p1, p0, LL/e;->d:Ljava/lang/Object;

    iput-object p1, p0, LL/e;->e:Ljava/lang/Object;

    const/4 p1, 0x0

    iput-boolean p1, p0, LL/e;->a:Z

    iput-object p2, p0, LL/e;->b:Ljava/lang/Object;

    iput-object p3, p0, LL/e;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz/q;Landroidx/lifecycle/E;LL/n;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 3
    iput-boolean v0, p0, LL/e;->a:Z

    .line 4
    iput-object p1, p0, LL/e;->b:Ljava/lang/Object;

    .line 5
    iput-object p2, p0, LL/e;->c:Ljava/lang/Object;

    .line 6
    iput-object p3, p0, LL/e;->e:Ljava/lang/Object;

    .line 7
    monitor-enter p0

    .line 8
    :try_start_0
    invoke-virtual {p2}, Landroidx/lifecycle/C;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LL/l;

    iput-object p1, p0, LL/e;->d:Ljava/lang/Object;

    .line 9
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method


# virtual methods
.method public a(Lr3/a;)V
    .locals 4

    iget-object v0, p0, LL/e;->f:Ljava/lang/Object;

    check-cast v0, Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    new-instance v1, LC/g;

    const/16 v2, 0x12

    const/4 v3, 0x0

    invoke-direct {v1, v2, p0, p1, v3}, LC/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public b()V
    .locals 4

    iget-object v0, p0, LL/e;->e:Ljava/lang/Object;

    check-cast v0, LI1/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v2, LF0/i;

    const-string v3, "Cancelled by another setExposureCompensationIndex()"

    invoke-direct {v2, v3}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, LI1/i;->b(Ljava/lang/Throwable;)Z

    iput-object v1, p0, LL/e;->e:Ljava/lang/Object;

    :cond_0
    iget-object v0, p0, LL/e;->f:Ljava/lang/Object;

    check-cast v0, Lq/a0;

    if-eqz v0, :cond_1

    iget-object v2, p0, LL/e;->b:Ljava/lang/Object;

    check-cast v2, Lq/j;

    iget-object v2, v2, Lq/j;->I:Lq/h;

    iget-object v2, v2, Lq/h;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iput-object v1, p0, LL/e;->f:Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method public c(LL/l;)V
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, LL/e;->d:Ljava/lang/Object;

    check-cast v0, LL/l;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    iput-object p1, p0, LL/e;->d:Ljava/lang/Object;

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "StreamStateObserver"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Update Preview stream state to "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LP3/c5;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, LL/e;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/lifecycle/E;

    invoke-virtual {v0, p1}, Landroidx/lifecycle/E;->k(Ljava/lang/Object;)V

    return-void

    :goto_0
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public d(Lr3/a;)V
    .locals 2

    iget-object v0, p0, LL/e;->f:Ljava/lang/Object;

    check-cast v0, Lt3/d;

    iget-object v0, v0, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v1, p0, LL/e;->c:Ljava/lang/Object;

    check-cast v1, Lt3/a;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/p;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lt3/p;->p(Lr3/a;)V

    :cond_0
    return-void
.end method
