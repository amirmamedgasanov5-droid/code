.class public abstract LH0/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg1/m;


# instance fields
.field public I:LH0/p;

.field public J:LZ4/d;

.field public K:I

.field public L:I

.field public M:LH0/p;

.field public N:LH0/p;

.field public O:Lg1/o0;

.field public P:Lg1/j0;

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:Z

.field public U:LL0/c;

.field public V:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p0, p0, LH0/p;->I:LH0/p;

    const/4 v0, -0x1

    iput v0, p0, LH0/p;->L:I

    return-void
.end method


# virtual methods
.method public final Y0()LU4/w;
    .locals 3

    iget-object v0, p0, LH0/p;->J:LZ4/d;

    if-nez v0, :cond_0

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getCoroutineContext()LB4/i;

    move-result-object v0

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v1

    check-cast v1, Lh1/v;

    invoke-virtual {v1}, Lh1/v;->getCoroutineContext()LB4/i;

    move-result-object v1

    sget-object v2, LU4/t;->J:LU4/t;

    invoke-interface {v1, v2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    check-cast v1, LU4/Y;

    new-instance v2, LU4/b0;

    invoke-direct {v2, v1}, LU4/b0;-><init>(LU4/Y;)V

    invoke-interface {v0, v2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v0

    invoke-static {v0}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object v0

    iput-object v0, p0, LH0/p;->J:LZ4/d;

    :cond_0
    return-object v0
.end method

.method public Z0()Z
    .locals 1

    instance-of v0, p0, LT/u;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public a1()V
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_0

    const-string v0, "node attached multiple times"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->P:Lg1/j0;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "attach invoked on a node without a coordinator"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x1

    iput-boolean v0, p0, LH0/p;->V:Z

    iput-boolean v0, p0, LH0/p;->S:Z

    return-void
.end method

.method public b1()V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "Cannot detach a node that is not attached"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, LH0/p;->S:Z

    if-eqz v0, :cond_1

    const-string v0, "Must run runAttachLifecycle() before markAsDetached()"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-boolean v0, p0, LH0/p;->T:Z

    if-eqz v0, :cond_2

    const-string v0, "Must run runDetachLifecycle() before markAsDetached()"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, LH0/p;->V:Z

    iget-object v0, p0, LH0/p;->J:LZ4/d;

    if-eqz v0, :cond_3

    new-instance v1, LH0/r;

    const-string v2, "The Modifier.Node was detached"

    const/4 v3, 0x2

    invoke-direct {v1, v3, v2}, LD0/l;-><init>(ILjava/lang/String;)V

    invoke-static {v0, v1}, LU4/y;->c(LU4/w;Ljava/util/concurrent/CancellationException;)V

    const/4 v0, 0x0

    iput-object v0, p0, LH0/p;->J:LZ4/d;

    :cond_3
    return-void
.end method

.method public c1()V
    .locals 0

    return-void
.end method

.method public d1()V
    .locals 0

    return-void
.end method

.method public e1()V
    .locals 0

    return-void
.end method

.method public f1()V
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "reset() called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, LH0/p;->e1()V

    return-void
.end method

.method public g1()V
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "Must run markAsAttached() prior to runAttachLifecycle"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, LH0/p;->S:Z

    if-nez v0, :cond_1

    const-string v0, "Must run runAttachLifecycle() only once after markAsAttached()"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, LH0/p;->S:Z

    invoke-virtual {p0}, LH0/p;->c1()V

    const/4 v0, 0x1

    iput-boolean v0, p0, LH0/p;->T:Z

    return-void
.end method

.method public h1()V
    .locals 1

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "node detached multiple times"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, LH0/p;->P:Lg1/j0;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "detach invoked on a node without a coordinator"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-boolean v0, p0, LH0/p;->T:Z

    if-nez v0, :cond_2

    const-string v0, "Must run runDetachLifecycle() once after runAttachLifecycle() and before markAsDetached()"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, LH0/p;->T:Z

    iget-object v0, p0, LH0/p;->U:LL0/c;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, LL0/c;->invoke()Ljava/lang/Object;

    :cond_3
    invoke-virtual {p0}, LH0/p;->d1()V

    return-void
.end method

.method public i1(LH0/p;)V
    .locals 0

    iput-object p1, p0, LH0/p;->I:LH0/p;

    return-void
.end method

.method public j1(Lg1/j0;)V
    .locals 0

    iput-object p1, p0, LH0/p;->P:Lg1/j0;

    return-void
.end method
