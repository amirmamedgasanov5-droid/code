.class public final Lo0/k;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Lo0/l;


# direct methods
.method public constructor <init>(Lo0/l;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lo0/k;->N:Lo0/l;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Lo0/k;

    iget-object v1, p0, Lo0/k;->N:Lo0/l;

    invoke-direct {v0, v1, p1}, Lo0/k;-><init>(Lo0/l;LB4/d;)V

    iput-object p2, v0, Lo0/k;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lo0/k;->M:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v0, p0, Lo0/k;->N:Lo0/l;

    iget-object v1, v0, Lo0/l;->b:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LU4/Y;

    iget-object v3, v0, Lo0/l;->b:Ljava/util/concurrent/atomic/AtomicReference;

    new-instance v4, Lo0/j;

    invoke-direct {v4, v1, v0, v2}, Lo0/j;-><init>(LU4/Y;Lo0/l;LB4/d;)V

    const/4 v0, 0x3

    invoke-static {p1, v2, v2, v4, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    :cond_0
    invoke-virtual {v3, v2, p1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lo0/k;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lo0/k;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lo0/k;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
