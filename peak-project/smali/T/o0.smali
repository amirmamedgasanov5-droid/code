.class public final LT/o0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lc5/a;

.field public N:Ljava/lang/Object;

.field public O:LT/q0;

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LT/l0;

.field public final synthetic S:LT/q0;

.field public final synthetic T:LD4/j;


# direct methods
.method public constructor <init>(LT/l0;LT/q0;LK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/o0;->R:LT/l0;

    iput-object p2, p0, LT/o0;->S:LT/q0;

    check-cast p3, LD4/j;

    iput-object p3, p0, LT/o0;->T:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LT/o0;

    iget-object v1, p0, LT/o0;->T:LD4/j;

    iget-object v2, p0, LT/o0;->R:LT/l0;

    iget-object v3, p0, LT/o0;->S:LT/q0;

    invoke-direct {v0, v2, v3, v1, p1}, LT/o0;-><init>(LT/l0;LT/q0;LK4/c;LB4/d;)V

    iput-object p2, v0, LT/o0;->Q:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LT/o0;->P:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LT/o0;->N:Ljava/lang/Object;

    check-cast v0, LT/q0;

    iget-object v1, p0, LT/o0;->M:Lc5/a;

    iget-object v2, p0, LT/o0;->Q:Ljava/lang/Object;

    check-cast v2, LT/n0;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_2

    :catchall_0
    move-exception p1

    goto/16 :goto_4

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LT/o0;->O:LT/q0;

    iget-object v3, p0, LT/o0;->N:Ljava/lang/Object;

    check-cast v3, LK4/c;

    iget-object v5, p0, LT/o0;->M:Lc5/a;

    iget-object v6, p0, LT/o0;->Q:Ljava/lang/Object;

    check-cast v6, LT/n0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v1

    :goto_0
    move-object v1, v5

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LT/o0;->Q:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v1, LT/n0;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object p1

    sget-object v5, LU4/t;->J:LU4/t;

    invoke-interface {p1, v5}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast p1, LU4/Y;

    iget-object v5, p0, LT/o0;->R:LT/l0;

    invoke-direct {v1, v5, p1}, LT/n0;-><init>(LT/l0;LU4/Y;)V

    iget-object p1, p0, LT/o0;->S:LT/q0;

    invoke-static {p1, v1}, LT/q0;->a(LT/q0;LT/n0;)V

    iput-object v1, p0, LT/o0;->Q:Ljava/lang/Object;

    iget-object v5, p1, LT/q0;->b:Lc5/d;

    iput-object v5, p0, LT/o0;->M:Lc5/a;

    iget-object v6, p0, LT/o0;->T:LD4/j;

    iput-object v6, p0, LT/o0;->N:Ljava/lang/Object;

    iput-object p1, p0, LT/o0;->O:LT/q0;

    iput v3, p0, LT/o0;->P:I

    invoke-virtual {v5, v4, p0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_3

    return-object v0

    :cond_3
    move-object v3, v6

    move-object v6, v1

    goto :goto_0

    :goto_1
    :try_start_1
    iput-object v6, p0, LT/o0;->Q:Ljava/lang/Object;

    iput-object v1, p0, LT/o0;->M:Lc5/a;

    iput-object p1, p0, LT/o0;->N:Ljava/lang/Object;

    iput-object v4, p0, LT/o0;->O:LT/q0;

    iput v2, p0, LT/o0;->P:I

    invoke-interface {v3, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v2, v0, :cond_4

    return-object v0

    :cond_4
    move-object v0, p1

    move-object p1, v2

    move-object v2, v6

    :goto_2
    :try_start_2
    iget-object v0, v0, LT/q0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_5
    invoke-virtual {v0, v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eq v3, v2, :cond_5

    :goto_3
    check-cast v1, Lc5/d;

    invoke-virtual {v1, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    return-object p1

    :catchall_1
    move-exception v0

    move-object v2, v6

    move-object v7, v0

    move-object v0, p1

    move-object p1, v7

    :goto_4
    :try_start_3
    iget-object v0, v0, LT/q0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :goto_5
    invoke-virtual {v0, v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_7

    goto :goto_5

    :cond_7
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    check-cast v1, Lc5/d;

    invoke-virtual {v1, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/o0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/o0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/o0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
