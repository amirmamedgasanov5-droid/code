.class public final LH/q;
.super Lz/D;
.source "SourceFile"


# instance fields
.field public final o:LI1/l;

.field public p:LI1/i;

.field public q:Lz/D;


# direct methods
.method public constructor <init>(Landroid/util/Size;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lz/D;-><init>(Landroid/util/Size;I)V

    new-instance p1, LC/e;

    const/4 p2, 0x2

    invoke-direct {p1, p2, p0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object p1

    iput-object p1, p0, LH/q;->o:LI1/l;

    return-void
.end method


# virtual methods
.method public final f()LW3/a;
    .locals 1

    iget-object v0, p0, LH/q;->o:LI1/l;

    return-object v0
.end method

.method public final g(Lz/D;Ljava/lang/Runnable;)Z
    .locals 4

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, LH/q;->q:Lz/D;

    const/4 v1, 0x0

    if-ne v0, p1, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    if-nez v0, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    const-string v3, "A different provider has been set. To change the provider, call SurfaceEdge#invalidate before calling SurfaceEdge#setProvider"

    invoke-static {v3, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v0, p0, Lz/D;->h:Landroid/util/Size;

    iget-object v3, p1, Lz/D;->h:Landroid/util/Size;

    invoke-virtual {v0, v3}, Landroid/util/Size;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v3, "The provider\'s size must match the parent"

    invoke-static {v3, v0}, LO3/S3;->a(Ljava/lang/String;Z)V

    iget v0, p0, Lz/D;->i:I

    iget v3, p1, Lz/D;->i:I

    if-ne v0, v3, :cond_2

    move v1, v2

    :cond_2
    const-string v0, "The provider\'s format must match the parent"

    invoke-static {v0, v1}, LO3/S3;->a(Ljava/lang/String;Z)V

    iget-object v0, p0, Lz/D;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-boolean v1, p0, Lz/D;->c:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v0, v1, 0x1

    const-string v1, "The parent is closed. Call SurfaceEdge#invalidate() before setting a new provider."

    invoke-static {v1, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    iput-object p1, p0, LH/q;->q:Lz/D;

    invoke-virtual {p1}, Lz/D;->c()LW3/a;

    move-result-object v0

    iget-object v1, p0, LH/q;->p:LI1/i;

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v3

    invoke-static {v2, v0, v1, v3}, LC/h;->e(ZLW3/a;LI1/i;LB/a;)V

    invoke-virtual {p1}, Lz/D;->d()V

    iget-object v0, p0, Lz/D;->e:LI1/l;

    invoke-static {v0}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object v0

    new-instance v1, LG1/a;

    const/4 v3, 0x7

    invoke-direct {v1, v3, p1}, LG1/a;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v3

    invoke-interface {v0, v1, v3}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object p1, p1, Lz/D;->g:LI1/l;

    invoke-static {p1}, LC/h;->d(LW3/a;)LW3/a;

    move-result-object p1

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    invoke-interface {p1, p2, v0}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return v2

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
