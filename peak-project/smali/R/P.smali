.class public final LR/P;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lc5/a;

.field public N:Ljava/lang/Object;

.field public O:LR/Q;

.field public P:I

.field public synthetic Q:Ljava/lang/Object;

.field public final synthetic R:LR/M;

.field public final synthetic S:LR/Q;

.field public final synthetic T:LD4/j;


# direct methods
.method public constructor <init>(LR/M;LR/Q;LK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/P;->R:LR/M;

    iput-object p2, p0, LR/P;->S:LR/Q;

    check-cast p3, LD4/j;

    iput-object p3, p0, LR/P;->T:LD4/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, LR/P;

    iget-object v1, p0, LR/P;->T:LD4/j;

    iget-object v2, p0, LR/P;->R:LR/M;

    iget-object v3, p0, LR/P;->S:LR/Q;

    invoke-direct {v0, v2, v3, v1, p1}, LR/P;-><init>(LR/M;LR/Q;LK4/c;LB4/d;)V

    iput-object p2, v0, LR/P;->Q:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/P;->P:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, LR/P;->N:Ljava/lang/Object;

    check-cast v0, LR/Q;

    iget-object v1, p0, LR/P;->M:Lc5/a;

    iget-object v2, p0, LR/P;->Q:Ljava/lang/Object;

    check-cast v2, LR/O;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_4

    :catchall_0
    move-exception p1

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LR/P;->O:LR/Q;

    iget-object v3, p0, LR/P;->N:Ljava/lang/Object;

    check-cast v3, LK4/c;

    iget-object v5, p0, LR/P;->M:Lc5/a;

    iget-object v6, p0, LR/P;->Q:Ljava/lang/Object;

    check-cast v6, LR/O;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v1

    :goto_0
    move-object v1, v5

    goto :goto_3

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/P;->Q:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v1, LR/O;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object p1

    sget-object v5, LU4/t;->J:LU4/t;

    invoke-interface {p1, v5}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p1

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast p1, LU4/Y;

    iget-object v5, p0, LR/P;->R:LR/M;

    invoke-direct {v1, v5, p1}, LR/O;-><init>(LR/M;LU4/Y;)V

    :goto_1
    iget-object p1, p0, LR/P;->S:LR/Q;

    iget-object v5, p1, LR/Q;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LR/O;

    if-eqz v6, :cond_4

    iget-object v7, v1, LR/O;->a:LR/M;

    iget-object v8, v6, LR/O;->a:LR/M;

    invoke-virtual {v7, v8}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v7

    if-ltz v7, :cond_3

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/util/concurrent/CancellationException;

    const-string v0, "Current mutation had a higher priority"

    invoke-direct {p1, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_2
    invoke-virtual {v5, v6, v1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    if-eqz v6, :cond_5

    new-instance v5, LR/N;

    const-string v7, "Mutation interrupted"

    const/4 v8, 0x0

    invoke-direct {v5, v8, v7}, LR/N;-><init>(ILjava/lang/String;)V

    iget-object v6, v6, LR/O;->b:LU4/Y;

    invoke-interface {v6, v5}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_5
    iput-object v1, p0, LR/P;->Q:Ljava/lang/Object;

    iget-object v5, p1, LR/Q;->b:Lc5/d;

    iput-object v5, p0, LR/P;->M:Lc5/a;

    iget-object v6, p0, LR/P;->T:LD4/j;

    iput-object v6, p0, LR/P;->N:Ljava/lang/Object;

    iput-object p1, p0, LR/P;->O:LR/Q;

    iput v3, p0, LR/P;->P:I

    invoke-virtual {v5, v4, p0}, Lc5/d;->d(Ljava/lang/Object;LD4/c;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_6

    return-object v0

    :cond_6
    move-object v3, v6

    move-object v6, v1

    goto :goto_0

    :goto_3
    :try_start_1
    iput-object v6, p0, LR/P;->Q:Ljava/lang/Object;

    iput-object v1, p0, LR/P;->M:Lc5/a;

    iput-object p1, p0, LR/P;->N:Ljava/lang/Object;

    iput-object v4, p0, LR/P;->O:LR/Q;

    iput v2, p0, LR/P;->P:I

    invoke-interface {v3, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v2, v0, :cond_7

    return-object v0

    :cond_7
    move-object v0, p1

    move-object p1, v2

    move-object v2, v6

    :goto_4
    :try_start_2
    iget-object v0, v0, LR/Q;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_8
    invoke-virtual {v0, v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto :goto_5

    :cond_9
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eq v3, v2, :cond_8

    :goto_5
    check-cast v1, Lc5/d;

    invoke-virtual {v1, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    return-object p1

    :catchall_1
    move-exception v0

    move-object v2, v6

    move-object v9, v0

    move-object v0, p1

    move-object p1, v9

    :goto_6
    :try_start_3
    iget-object v0, v0, LR/Q;->a:Ljava/util/concurrent/atomic/AtomicReference;

    :goto_7
    invoke-virtual {v0, v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_a

    goto :goto_7

    :cond_a
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    check-cast v1, Lc5/d;

    invoke-virtual {v1, v4}, Lc5/d;->f(Ljava/lang/Object;)V

    throw p1

    :cond_b
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v7

    if-eq v7, v6, :cond_4

    goto/16 :goto_1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/P;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/P;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/P;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
