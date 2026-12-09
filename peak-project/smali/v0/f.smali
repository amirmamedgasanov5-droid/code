.class public final Lv0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/V;


# instance fields
.field public final I:Lr4/d;

.field public final J:Ljava/lang/Object;

.field public K:Ljava/lang/Throwable;

.field public final L:LD0/a;

.field public M:LO/H;

.field public N:LO/H;


# direct methods
.method public constructor <init>(Lr4/d;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/f;->I:Lr4/d;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/f;->J:Ljava/lang/Object;

    new-instance p1, LD0/a;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lv0/f;->L:LD0/a;

    new-instance p1, LO/H;

    invoke-direct {p1}, LO/H;-><init>()V

    iput-object p1, p0, Lv0/f;->M:LO/H;

    new-instance p1, LO/H;

    invoke-direct {p1}, LO/H;-><init>()V

    iput-object p1, p0, Lv0/f;->N:LO/H;

    return-void
.end method


# virtual methods
.method public final a(J)V
    .locals 7

    iget-object v0, p0, Lv0/f;->J:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lv0/f;->M:LO/H;

    iget-object v2, p0, Lv0/f;->N:LO/H;

    iput-object v2, p0, Lv0/f;->M:LO/H;

    iput-object v1, p0, Lv0/f;->N:LO/H;

    iget-object v2, p0, Lv0/f;->L:LD0/a;

    :cond_0
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    ushr-int/lit8 v4, v3, 0x1b

    and-int/lit8 v4, v4, 0xf

    add-int/lit8 v4, v4, 0x1

    and-int/lit8 v4, v4, 0xf

    shl-int/lit8 v4, v4, 0x1b

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v2, v1, LO/H;->b:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    invoke-virtual {v1, v3}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lv0/d;

    iget-object v5, v4, Lv0/d;->a:LK4/c;

    if-nez v5, :cond_1

    goto :goto_2

    :cond_1
    iget-object v4, v4, Lv0/d;->b:LU4/g;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v4, :cond_2

    :try_start_1
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v5, v6}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v5

    :try_start_2
    invoke-static {v5}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v5

    :goto_1
    invoke-virtual {v4, v5}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_3

    :cond_3
    invoke-virtual {v1}, LO/H;->c()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    return-void

    :goto_3
    monitor-exit v0

    throw p1
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final x(LK4/c;LB4/d;)Ljava/lang/Object;
    .locals 7

    new-instance v0, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v0}, LU4/g;->p()V

    new-instance p2, Lv0/d;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object p1, p2, Lv0/d;->a:LK4/c;

    iput-object v0, p2, Lv0/d;->b:LU4/g;

    new-instance p1, Lkotlin/jvm/internal/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v2, -0x1

    iput v2, p1, Lkotlin/jvm/internal/s;->I:I

    iget-object v2, p0, Lv0/f;->J:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    iget-object v3, p0, Lv0/f;->K:Ljava/lang/Throwable;

    if-eqz v3, :cond_0

    invoke-static {v3}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    goto/16 :goto_3

    :catchall_0
    move-exception p1

    goto/16 :goto_4

    :cond_0
    :try_start_1
    iget-object v3, p0, Lv0/f;->L:LD0/a;

    :cond_1
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v4

    if-eqz v4, :cond_1

    const v3, 0x7ffffff

    and-int/2addr v3, v5

    const/4 v4, 0x0

    if-ne v3, v1, :cond_2

    move v3, v1

    goto :goto_0

    :cond_2
    move v3, v4

    :goto_0
    ushr-int/lit8 v5, v5, 0x1b

    and-int/lit8 v5, v5, 0xf

    iput v5, p1, Lkotlin/jvm/internal/s;->I:I

    iget-object v5, p0, Lv0/f;->M:LO/H;

    invoke-virtual {v5, p2}, LO/H;->a(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    new-instance v2, Lv0/e;

    invoke-direct {v2, p2, p0, p1}, Lv0/e;-><init>(Lv0/d;Lv0/f;Lkotlin/jvm/internal/s;)V

    invoke-virtual {v0, v2}, LU4/g;->s(LK4/c;)V

    if-eqz v3, :cond_7

    iget-object p1, p0, Lv0/f;->I:Lr4/d;

    :try_start_2
    invoke-virtual {p1}, Lr4/d;->invoke()Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    iget-object p2, p0, Lv0/f;->J:Ljava/lang/Object;

    monitor-enter p2

    :try_start_3
    iget-object v2, p0, Lv0/f;->K:Ljava/lang/Throwable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_3

    monitor-exit p2

    goto :goto_3

    :cond_3
    :try_start_4
    iput-object p1, p0, Lv0/f;->K:Ljava/lang/Throwable;

    iget-object v2, p0, Lv0/f;->M:LO/H;

    iget-object v3, v2, LO/H;->a:[Ljava/lang/Object;

    iget v2, v2, LO/H;->b:I

    :goto_1
    if-ge v4, v2, :cond_5

    aget-object v5, v3, v4

    check-cast v5, Lv0/d;

    iget-object v5, v5, Lv0/d;->b:LU4/g;

    if-eqz v5, :cond_4

    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v6

    invoke-virtual {v5, v6}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :catchall_2
    move-exception p1

    goto :goto_2

    :cond_5
    iget-object p1, p0, Lv0/f;->M:LO/H;

    invoke-virtual {p1}, LO/H;->c()V

    iget-object p1, p0, Lv0/f;->L:LD0/a;

    :cond_6
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    ushr-int/lit8 v3, v2, 0x1b

    and-int/lit8 v3, v3, 0xf

    add-int/2addr v3, v1

    and-int/lit8 v3, v3, 0xf

    shl-int/lit8 v3, v3, 0x1b

    invoke-virtual {p1, v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v2, :cond_6

    monitor-exit p2

    goto :goto_3

    :goto_2
    monitor-exit p2

    throw p1

    :cond_7
    :goto_3
    invoke-virtual {v0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :goto_4
    monitor-exit v2

    throw p1
.end method
