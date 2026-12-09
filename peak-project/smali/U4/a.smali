.class public abstract LU4/a;
.super LU4/h0;
.source "SourceFile"

# interfaces
.implements LB4/d;
.implements LU4/w;


# instance fields
.field public final K:LB4/i;


# direct methods
.method public constructor <init>(LB4/i;Z)V
    .locals 0

    invoke-direct {p0, p2}, LU4/h0;-><init>(Z)V

    sget-object p2, LU4/t;->J:LU4/t;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    check-cast p2, LU4/Y;

    invoke-virtual {p0, p2}, LU4/h0;->T(LU4/Y;)V

    invoke-interface {p1, p0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    iput-object p1, p0, LU4/a;->K:LB4/i;

    return-void
.end method


# virtual methods
.method public final F()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, " was cancelled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final S(LD2/c;)V
    .locals 1

    iget-object v0, p0, LU4/a;->K:LB4/i;

    invoke-static {v0, p1}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a0(Ljava/lang/Object;)V
    .locals 2

    instance-of v0, p1, LU4/n;

    if-eqz v0, :cond_1

    check-cast p1, LU4/n;

    iget-object v0, p1, LU4/n;->a:Ljava/lang/Throwable;

    sget-object v1, LU4/n;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {p0, v0, p1}, LU4/a;->g0(Ljava/lang/Throwable;Z)V

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, LU4/a;->h0(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method

.method public final f()LB4/i;
    .locals 1

    iget-object v0, p0, LU4/a;->K:LB4/i;

    return-object v0
.end method

.method public g0(Ljava/lang/Throwable;Z)V
    .locals 0

    return-void
.end method

.method public h0(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method

.method public final i0(LU4/x;LU4/a;LK4/e;)V
    .locals 3

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v1, 0x3

    if-ne p1, v1, :cond_1

    :try_start_0
    iget-object p1, p0, LU4/a;->K:LB4/i;

    const/4 v1, 0x0

    invoke-static {p1, v1}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    instance-of v2, p3, LD4/a;

    if-nez v2, :cond_0

    invoke-static {p3, p2, p0}, LO3/v;->c(LK4/e;Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_0

    :catchall_0
    move-exception p2

    goto :goto_1

    :cond_0
    invoke-static {v0, p3}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p3, LK4/e;

    invoke-interface {p3, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    :try_start_2
    invoke-static {p1, v1}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    sget-object p1, LC4/a;->I:LC4/a;

    if-eq p2, p1, :cond_4

    invoke-virtual {p0, p2}, LU4/a;->y(Ljava/lang/Object;)V

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_2

    :goto_1
    :try_start_3
    invoke-static {p1, v1}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_2
    invoke-static {p1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p1

    invoke-virtual {p0, p1}, LU4/a;->y(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_2
    const-string p1, "<this>"

    invoke-static {p3, p1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p0, p3}, LO3/v;->a(LB4/d;LB4/d;LK4/e;)LB4/d;

    move-result-object p1

    invoke-static {p1}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p1

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-interface {p1, p2}, LB4/d;->y(Ljava/lang/Object;)V

    goto :goto_3

    :cond_3
    invoke-static {p3, p2, p0}, LO3/p4;->a(LK4/e;LU4/a;LU4/a;)V

    :cond_4
    :goto_3
    return-void
.end method

.method public final q()LB4/i;
    .locals 1

    iget-object v0, p0, LU4/a;->K:LB4/i;

    return-object v0
.end method

.method public final y(Ljava/lang/Object;)V
    .locals 2

    invoke-static {p1}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, LU4/n;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, LU4/n;-><init>(Ljava/lang/Throwable;Z)V

    :goto_0
    invoke-virtual {p0, p1}, LU4/h0;->W(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, LU4/y;->e:LZ4/u;

    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, LU4/a;->z(Ljava/lang/Object;)V

    return-void
.end method
