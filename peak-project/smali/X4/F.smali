.class public abstract LX4/F;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LZ4/u;

.field public static final b:LZ4/u;

.field public static final c:LZ4/u;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LZ4/u;

    const-string v1, "NO_VALUE"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LX4/F;->a:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "NONE"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LX4/F;->b:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "PENDING"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LX4/F;->c:LZ4/u;

    return-void
.end method

.method public static a(IILW4/a;I)LX4/E;
    .locals 2

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p0, v1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move p1, v1

    :cond_1
    if-ltz p0, :cond_6

    if-ltz p1, :cond_5

    if-gtz p0, :cond_3

    if-gtz p1, :cond_3

    sget-object p3, LW4/a;->I:LW4/a;

    if-ne p2, p3, :cond_2

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "replay or extraBufferCapacity must be positive with non-default onBufferOverflow strategy "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    :goto_0
    add-int/2addr p1, p0

    if-gez p1, :cond_4

    const p1, 0x7fffffff

    :cond_4
    new-instance p3, LX4/E;

    invoke-direct {p3, p0, p1, p2}, LX4/E;-><init>(IILW4/a;)V

    return-object p3

    :cond_5
    const-string p0, "extraBufferCapacity cannot be negative, but was "

    invoke-static {p1, p0}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    const-string p1, "replay cannot be negative, but was "

    invoke-static {p0, p1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final b(Ljava/lang/Object;)LX4/P;
    .locals 1

    new-instance v0, LX4/P;

    if-nez p0, :cond_0

    sget-object p0, LY4/b;->b:LZ4/u;

    :cond_0
    invoke-direct {v0, p0}, LX4/P;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static final c(LX4/S;Lc/j;Ljava/lang/Throwable;LD4/c;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p3, LX4/i;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LX4/i;

    iget v1, v0, LX4/i;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/i;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/i;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LX4/i;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/i;->N:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p2, v0, LX4/i;->L:Ljava/lang/Throwable;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    :try_start_1
    iput-object p2, v0, LX4/i;->L:Ljava/lang/Throwable;

    iput v4, v0, LX4/i;->N:I

    invoke-virtual {p1, p0, p2, v0}, Lc/j;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, v1, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    move-object v1, v3

    :goto_2
    return-object v1

    :goto_3
    if-eqz p2, :cond_4

    if-eq p2, p0, :cond_4

    invoke-static {p0, p2}, LP3/e5;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_4
    throw p0
.end method

.method public static final d([Ljava/lang/Object;JLjava/lang/Object;)V
    .locals 0

    long-to-int p1, p1

    array-length p2, p0

    add-int/lit8 p2, p2, -0x1

    and-int/2addr p1, p2

    aput-object p3, p0, p1

    return-void
.end method

.method public static final e(LX4/e;)LX4/e;
    .locals 1

    instance-of v0, p0, LX4/N;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    instance-of v0, p0, LX4/d;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, LX4/d;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_0

    :cond_1
    new-instance v0, LX4/d;

    invoke-direct {v0, p0}, LX4/d;-><init>(LX4/e;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method public static final f(LX4/f;LW4/p;ZLB4/d;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, LX4/g;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LX4/g;

    iget v1, v0, LX4/g;->Q:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/g;->Q:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/g;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LX4/g;->P:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/g;->Q:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_4

    if-eq v2, v5, :cond_3

    if-ne v2, v4, :cond_2

    iget-boolean p2, v0, LX4/g;->O:Z

    iget-object p0, v0, LX4/g;->N:LW4/b;

    iget-object p1, v0, LX4/g;->M:LW4/p;

    iget-object v2, v0, LX4/g;->L:LX4/f;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    move-object p3, p0

    move-object p0, v2

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3
    iget-boolean p2, v0, LX4/g;->O:Z

    iget-object p0, v0, LX4/g;->N:LW4/b;

    iget-object p1, v0, LX4/g;->M:LW4/p;

    iget-object v2, v0, LX4/g;->L:LX4/f;

    :try_start_1
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_4
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    instance-of p3, p0, LX4/S;

    if-nez p3, :cond_b

    :try_start_2
    invoke-interface {p1}, LW4/p;->iterator()LW4/b;

    move-result-object p3

    :goto_1
    iput-object p0, v0, LX4/g;->L:LX4/f;

    iput-object p1, v0, LX4/g;->M:LW4/p;

    iput-object p3, v0, LX4/g;->N:LW4/b;

    iput-boolean p2, v0, LX4/g;->O:Z

    iput v5, v0, LX4/g;->Q:I

    invoke-virtual {p3, v0}, LW4/b;->a(LD4/c;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v6, v2

    move-object v2, p0

    move-object p0, p3

    move-object p3, v6

    :goto_2
    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-eqz p3, :cond_6

    invoke-virtual {p0}, LW4/b;->c()Ljava/lang/Object;

    move-result-object p3

    iput-object v2, v0, LX4/g;->L:LX4/f;

    iput-object p1, v0, LX4/g;->M:LW4/p;

    iput-object p0, v0, LX4/g;->N:LW4/b;

    iput-boolean p2, v0, LX4/g;->O:Z

    iput v4, v0, LX4/g;->Q:I

    invoke-interface {v2, p3, v0}, LX4/f;->b(Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ne p3, v1, :cond_1

    return-object v1

    :cond_6
    if-eqz p2, :cond_7

    invoke-interface {p1, v3}, LW4/p;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_7
    sget-object p0, Lx4/n;->a:Lx4/n;

    return-object p0

    :goto_3
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception p3

    if-eqz p2, :cond_a

    instance-of p2, p0, Ljava/util/concurrent/CancellationException;

    if-eqz p2, :cond_8

    move-object v3, p0

    check-cast v3, Ljava/util/concurrent/CancellationException;

    :cond_8
    if-nez v3, :cond_9

    new-instance v3, Ljava/util/concurrent/CancellationException;

    const-string p2, "Channel was consumed, consumer had failed"

    invoke-direct {v3, p2}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_9
    invoke-interface {p1, v3}, LW4/p;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_a
    throw p3

    :cond_b
    check-cast p0, LX4/S;

    iget-object p0, p0, LX4/S;->I:Ljava/lang/Throwable;

    throw p0
.end method

.method public static final g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p2, LX4/u;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LX4/u;

    iget v1, v0, LX4/u;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/u;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/u;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, LX4/u;->O:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/u;->P:I

    sget-object v3, LY4/b;->b:LZ4/u;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, LX4/u;->N:LW/n;

    iget-object p1, v0, LX4/u;->M:Lkotlin/jvm/internal/u;

    iget-object v0, v0, LX4/u;->L:LK4/e;

    check-cast v0, LK4/e;

    :try_start_0
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch LY4/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p2

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p2, Lkotlin/jvm/internal/u;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    iput-object v3, p2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance v2, LW/n;

    invoke-direct {v2, p1, p2}, LW/n;-><init>(LK4/e;Lkotlin/jvm/internal/u;)V

    :try_start_1
    iput-object p1, v0, LX4/u;->L:LK4/e;

    iput-object p2, v0, LX4/u;->M:Lkotlin/jvm/internal/u;

    iput-object v2, v0, LX4/u;->N:LW/n;

    iput v4, v0, LX4/u;->P:I

    invoke-interface {p0, v2, v0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch LY4/a; {:try_start_1 .. :try_end_1} :catch_1

    if-ne p0, v1, :cond_3

    goto :goto_3

    :cond_3
    move-object v0, p1

    move-object p1, p2

    goto :goto_2

    :catch_1
    move-exception p0

    move-object v0, p1

    move-object p1, p2

    move-object p2, p0

    move-object p0, v2

    :goto_1
    iget-object v1, p2, LY4/a;->I:LX4/f;

    if-ne v1, p0, :cond_5

    :goto_2
    iget-object v1, p1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-eq v1, v3, :cond_4

    :goto_3
    return-object v1

    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Expected at least one element matching the predicate "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    throw p2
.end method

.method public static final h(LX4/l;LD4/c;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p1, LX4/t;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, LX4/t;

    iget v1, v0, LX4/t;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LX4/t;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LX4/t;

    invoke-direct {v0, p1}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p1, v0, LX4/t;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX4/t;->O:I

    sget-object v3, LY4/b;->b:LZ4/u;

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, LX4/t;->M:LX4/r;

    iget-object v0, v0, LX4/t;->L:Lkotlin/jvm/internal/u;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch LY4/a; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, Lkotlin/jvm/internal/u;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object v3, p1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    new-instance v2, LX4/r;

    const/4 v5, 0x0

    invoke-direct {v2, v5, p1}, LX4/r;-><init>(ILjava/lang/Object;)V

    :try_start_1
    iput-object p1, v0, LX4/t;->L:Lkotlin/jvm/internal/u;

    iput-object v2, v0, LX4/t;->M:LX4/r;

    iput v4, v0, LX4/t;->O:I

    invoke-virtual {p0, v2, v0}, LX4/l;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch LY4/a; {:try_start_1 .. :try_end_1} :catch_1

    if-ne p0, v1, :cond_3

    goto :goto_3

    :cond_3
    move-object v0, p1

    goto :goto_2

    :catch_1
    move-exception p0

    move-object v0, p1

    move-object p1, p0

    move-object p0, v2

    :goto_1
    iget-object v1, p1, LY4/a;->I:LX4/f;

    if-ne v1, p0, :cond_5

    :goto_2
    iget-object v1, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-eq v1, v3, :cond_4

    :goto_3
    return-object v1

    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "Expected at least one element"

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    throw p1
.end method

.method public static final i(LX4/B;LB4/i;ILW4/a;)LX4/e;
    .locals 1

    if-eqz p2, :cond_0

    const/4 v0, -0x3

    if-ne p2, v0, :cond_1

    :cond_0
    sget-object v0, LW4/a;->I:LW4/a;

    if-ne p3, v0, :cond_1

    return-object p0

    :cond_1
    new-instance v0, LY4/i;

    invoke-direct {v0, p0, p1, p2, p3}, LY4/h;-><init>(LX4/e;LB4/i;ILW4/a;)V

    return-object v0
.end method

.method public static final j(LX4/l;LZ4/d;LX4/M;Ljava/lang/Float;)LX4/A;
    .locals 9

    const/16 v0, 0xf

    sget-object v1, LW4/g;->e:LW4/f;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, LW4/f;->a:LW4/f;

    new-instance v1, Lo0/p;

    sget-object v2, LB4/j;->I:LB4/j;

    invoke-direct {v1, p0, v0, v2}, Lo0/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p3}, LX4/F;->b(Ljava/lang/Object;)LX4/P;

    move-result-object p0

    sget-object v0, LX4/I;->a:LX4/J;

    invoke-virtual {p2, v0}, LX4/M;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, LU4/x;->I:LU4/x;

    goto :goto_0

    :cond_0
    sget-object v0, LU4/x;->L:LU4/x;

    :goto_0
    new-instance v2, LX4/x;

    iget-object v3, v1, Lo0/p;->J:Ljava/lang/Object;

    move-object v5, v3

    check-cast v5, LX4/e;

    const/4 v8, 0x0

    move-object v3, v2

    move-object v4, p2

    move-object v6, p0

    move-object v7, p3

    invoke-direct/range {v3 .. v8}, LX4/x;-><init>(LX4/M;LX4/e;LX4/P;Ljava/lang/Float;LB4/d;)V

    invoke-virtual {p1}, LZ4/d;->f()LB4/i;

    move-result-object p1

    iget-object p2, v1, Lo0/p;->K:Ljava/lang/Object;

    check-cast p2, LB4/i;

    const/4 p3, 0x1

    invoke-static {p1, p2, p3}, LU4/y;->h(LB4/i;LB4/i;Z)LB4/i;

    move-result-object p1

    sget-object p2, LU4/F;->a:Lb5/e;

    if-eq p1, p2, :cond_1

    sget-object v1, LB4/e;->I:LB4/e;

    invoke-interface {p1, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    :cond_1
    sget-object p2, LU4/x;->J:LU4/x;

    if-ne v0, p2, :cond_2

    new-instance p2, LU4/i0;

    invoke-direct {p2, p1, v2}, LU4/i0;-><init>(LB4/i;LK4/e;)V

    goto :goto_1

    :cond_2
    new-instance p2, LU4/o0;

    invoke-direct {p2, p1, p3}, LU4/a;-><init>(LB4/i;Z)V

    :goto_1
    invoke-virtual {p2, v0, p2, v2}, LU4/a;->i0(LU4/x;LU4/a;LK4/e;)V

    new-instance p1, LX4/A;

    invoke-direct {p1, p0}, LX4/A;-><init>(LX4/z;)V

    return-object p1
.end method
