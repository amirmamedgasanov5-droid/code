.class public final LH0/u;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Lkotlin/jvm/internal/l;

.field public final synthetic P:Ljava/util/concurrent/atomic/AtomicReference;

.field public final synthetic Q:LD4/j;


# direct methods
.method public constructor <init>(LK4/c;Ljava/util/concurrent/atomic/AtomicReference;LK4/e;LB4/d;)V
    .locals 0

    check-cast p1, Lkotlin/jvm/internal/l;

    iput-object p1, p0, LH0/u;->O:Lkotlin/jvm/internal/l;

    iput-object p2, p0, LH0/u;->P:Ljava/util/concurrent/atomic/AtomicReference;

    check-cast p3, LD4/j;

    iput-object p3, p0, LH0/u;->Q:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LH0/u;

    iget-object v1, p0, LH0/u;->P:Ljava/util/concurrent/atomic/AtomicReference;

    iget-object v2, p0, LH0/u;->Q:LD4/j;

    iget-object v3, p0, LH0/u;->O:Lkotlin/jvm/internal/l;

    invoke-direct {v0, v3, v1, v2, p1}, LH0/u;-><init>(LK4/c;Ljava/util/concurrent/atomic/AtomicReference;LK4/e;LB4/d;)V

    iput-object p2, v0, LH0/u;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LH0/u;->M:I

    iget-object v2, p0, LH0/u;->P:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v5, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, LH0/u;->N:Ljava/lang/Object;

    check-cast v0, LH0/t;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LH0/u;->N:Ljava/lang/Object;

    check-cast v1, LH0/t;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LH0/u;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v1, LH0/t;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object v6

    invoke-static {v6}, LU4/y;->k(LB4/i;)LU4/Y;

    move-result-object v6

    iget-object v7, p0, LH0/u;->O:Lkotlin/jvm/internal/l;

    invoke-interface {v7, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v1, v6, p1}, LH0/t;-><init>(LU4/Y;Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LH0/t;

    if-eqz p1, :cond_3

    iget-object p1, p1, LH0/t;->a:LU4/Y;

    iput-object v1, p0, LH0/u;->N:Ljava/lang/Object;

    iput v5, p0, LH0/u;->M:I

    invoke-static {p1, p0}, LU4/y;->d(LU4/Y;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    :try_start_1
    iget-object p1, p0, LH0/u;->Q:LD4/j;

    iget-object v5, v1, LH0/t;->b:Ljava/lang/Object;

    iput-object v1, p0, LH0/u;->N:Ljava/lang/Object;

    iput v4, p0, LH0/u;->M:I

    invoke-interface {p1, v5, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, v1

    :cond_5
    :goto_1
    invoke-virtual {v2, v0, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v0, :cond_5

    :goto_2
    return-object p1

    :catchall_1
    move-exception p1

    move-object v0, v1

    :goto_3
    invoke-virtual {v2, v0, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_7

    goto :goto_3

    :cond_7
    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LH0/u;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LH0/u;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LH0/u;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
