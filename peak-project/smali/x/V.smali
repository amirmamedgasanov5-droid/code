.class public final Lx/V;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Landroid/util/Size;

.field public final c:Lz/s;

.field public final d:LI1/l;

.field public final e:LI1/i;

.field public final f:LI1/l;

.field public final g:LI1/i;

.field public final h:LI1/i;

.field public final i:Lx/S;

.field public j:Lx/i;

.field public k:Lx/U;

.field public l:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lz/f;->e:Landroid/util/Range;

    return-void
.end method

.method public constructor <init>(Landroid/util/Size;Lz/s;LH/n;)V
    .locals 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lx/V;->a:Ljava/lang/Object;

    iput-object p1, p0, Lx/V;->b:Landroid/util/Size;

    iput-object p2, p0, Lx/V;->c:Lz/s;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "SurfaceRequest[size: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", id: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lx/P;

    const/4 v2, 0x0

    invoke-direct {v1, p2, v4, v2}, Lx/P;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;I)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v1

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LI1/i;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p0, Lx/V;->h:LI1/i;

    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v2, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v3, Lx/P;

    const/4 v5, 0x1

    invoke-direct {v3, v2, v4, v5}, Lx/P;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;I)V

    invoke-static {v3}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v3

    iput-object v3, p0, Lx/V;->f:LI1/l;

    new-instance v5, Lk/t;

    const/16 v6, 0x1c

    invoke-direct {v5, p2, v6, v1}, Lk/t;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p2

    new-instance v1, LC/g;

    const/4 v6, 0x0

    invoke-direct {v1, v3, v6, v5}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v3, v1, p2}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    move-object v3, p2

    check-cast v3, LI1/i;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lx/P;

    const/4 v2, 0x2

    invoke-direct {v1, p2, v4, v2}, Lx/P;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/lang/String;I)V

    invoke-static {v1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v7

    iput-object v7, p0, Lx/V;->d:LI1/l;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LI1/i;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p2, p0, Lx/V;->e:LI1/i;

    new-instance p2, Lx/S;

    invoke-direct {p2, p0, p1}, Lx/S;-><init>(Lx/V;Landroid/util/Size;)V

    iput-object p2, p0, Lx/V;->i:Lx/S;

    iget-object p1, p2, Lz/D;->e:LI1/l;

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    new-instance p2, LB/d;

    const/16 v5, 0x1b

    const/4 v6, 0x0

    move-object v1, p2

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, LB/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    new-instance v2, LC/g;

    const/4 v3, 0x0

    invoke-direct {v2, v7, v3, p2}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v7, v2, v1}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    new-instance p2, LH/g;

    const/4 v1, 0x1

    invoke-direct {p2, p0, v1}, LH/g;-><init>(Lx/V;I)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v1

    invoke-interface {p1, p2, v1}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object p1

    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {p2, v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    new-instance v0, LH/h;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1, p2}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    new-instance v1, Lx/w;

    invoke-direct {v1, p3}, Lx/w;-><init>(Ljava/lang/Object;)V

    new-instance p3, LC/g;

    const/4 v2, 0x0

    invoke-direct {p3, v0, v2, v1}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v0, p3, p1}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LI1/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lx/V;->g:LI1/i;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/Surface;Ljava/util/concurrent/Executor;LU1/a;)V
    .locals 3

    iget-object v0, p0, Lx/V;->e:LI1/i;

    invoke-virtual {v0, p1}, LI1/i;->a(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lx/V;->d:LI1/l;

    invoke-virtual {v0}, LI1/l;->isCancelled()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, v0, LI1/l;->J:LI1/k;

    invoke-virtual {v1}, LI1/h;->isDone()Z

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    :try_start_0
    invoke-virtual {v0}, LI1/l;->get()Ljava/lang/Object;

    new-instance v0, Lx/Q;

    const/4 v1, 0x0

    invoke-direct {v0, p3, p1, v1}, Lx/Q;-><init>(LU1/a;Landroid/view/Surface;I)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    new-instance v0, Lx/Q;

    const/4 v1, 0x1

    invoke-direct {v0, p3, p1, v1}, Lx/Q;-><init>(LU1/a;Landroid/view/Surface;I)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_1
    :goto_0
    new-instance v0, Lk/t;

    const/16 v1, 0x1d

    invoke-direct {v0, p3, v1, p1}, Lk/t;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p1, LC/g;

    iget-object p3, p0, Lx/V;->f:LI1/l;

    const/4 v1, 0x0

    invoke-direct {p1, p3, v1, v0}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p3, p1, p2}, LI1/l;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :goto_1
    return-void
.end method

.method public final b(Ljava/util/concurrent/Executor;Lx/U;)V
    .locals 3

    iget-object v0, p0, Lx/V;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p2, p0, Lx/V;->k:Lx/U;

    iput-object p1, p0, Lx/V;->l:Ljava/util/concurrent/Executor;

    iget-object v1, p0, Lx/V;->j:Lx/i;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    new-instance v0, Lx/O;

    const/4 v2, 0x1

    invoke-direct {v0, p2, v1, v2}, Lx/O;-><init>(Lx/U;Lx/i;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final c()V
    .locals 2

    new-instance v0, LF0/i;

    const-string v1, "Surface request will not complete."

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lx/V;->e:LI1/i;

    invoke-virtual {v1, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    return-void
.end method
