.class public final LU4/x0;
.super LZ4/r;
.source "SourceFile"


# instance fields
.field public final M:Ljava/lang/ThreadLocal;

.field private volatile threadLocalIsSet:Z


# direct methods
.method public constructor <init>(LB4/d;LB4/i;)V
    .locals 2

    sget-object v0, LU4/y0;->I:LU4/y0;

    invoke-interface {p2, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-interface {p2, v0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    invoke-direct {p0, p1, v0}, LZ4/r;-><init>(LB4/d;LB4/i;)V

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object p1

    sget-object v0, LB4/e;->I:LB4/e;

    invoke-interface {p1, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p1

    instance-of p1, p1, LU4/s;

    if-nez p1, :cond_1

    const/4 p1, 0x0

    invoke-static {p2, p1}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p1}, LU4/x0;->k0(LB4/i;Ljava/lang/Object;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final j0()Z
    .locals 3

    iget-boolean v0, p0, LU4/x0;->threadLocalIsSet:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    xor-int/2addr v0, v1

    return v0
.end method

.method public final k0(LB4/i;Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, LU4/x0;->threadLocalIsSet:Z

    iget-object v0, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    new-instance v1, Lx4/f;

    invoke-direct {v1, p1, p2}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public final z(Ljava/lang/Object;)V
    .locals 5

    iget-boolean v0, p0, LU4/x0;->threadLocalIsSet:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx4/f;

    if-eqz v0, :cond_0

    iget-object v1, v0, Lx4/f;->I:Ljava/lang/Object;

    check-cast v1, LB4/i;

    iget-object v0, v0, Lx4/f;->J:Ljava/lang/Object;

    invoke-static {v1, v0}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    :cond_0
    iget-object v0, p0, LU4/x0;->M:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    :cond_1
    invoke-static {p1}, LU4/y;->s(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LZ4/r;->L:LB4/d;

    invoke-interface {v0}, LB4/d;->q()LB4/i;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, LZ4/a;->f:LZ4/u;

    if-eq v3, v4, :cond_2

    invoke-static {v0, v1, v3}, LU4/y;->x(LB4/d;LB4/i;Ljava/lang/Object;)LU4/x0;

    move-result-object v2

    :cond_2
    :try_start_0
    iget-object v0, p0, LZ4/r;->L:LB4/d;

    invoke-interface {v0, p1}, LB4/d;->y(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, LU4/x0;->j0()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_3
    invoke-static {v1, v3}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    if-eqz v2, :cond_5

    invoke-virtual {v2}, LU4/x0;->j0()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_5
    invoke-static {v1, v3}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    :cond_6
    throw p1
.end method
