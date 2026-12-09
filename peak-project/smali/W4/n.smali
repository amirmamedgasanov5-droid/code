.class public final LW4/n;
.super LU4/a;
.source "SourceFile"

# interfaces
.implements LW4/o;
.implements LW4/g;


# instance fields
.field public final L:LW4/c;


# direct methods
.method public constructor <init>(LB4/i;LW4/c;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, LU4/a;-><init>(LB4/i;Z)V

    iput-object p2, p0, LW4/n;->L:LW4/c;

    return-void
.end method


# virtual methods
.method public final D(Ljava/util/concurrent/CancellationException;)V
    .locals 2

    const/4 v0, 0x1

    iget-object v1, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v1, p1, v0}, LW4/c;->h(Ljava/lang/Throwable;Z)Z

    invoke-virtual {p0, p1}, LU4/h0;->A(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v0}, LW4/c;->b()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final c(Ljava/util/concurrent/CancellationException;)V
    .locals 2

    invoke-virtual {p0}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, LU4/n;

    if-nez v1, :cond_2

    instance-of v1, v0, LU4/f0;

    if-eqz v1, :cond_0

    check-cast v0, LU4/f0;

    invoke-virtual {v0}, LU4/f0;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, LU4/Z;

    invoke-virtual {p0}, LU4/a;->F()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, p0}, LU4/Z;-><init>(Ljava/lang/String;Ljava/lang/Throwable;LU4/h0;)V

    :cond_1
    invoke-virtual {p0, p1}, LW4/n;->D(Ljava/util/concurrent/CancellationException;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final e(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW4/n;->L:LW4/c;

    invoke-interface {v0, p1}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final g0(Ljava/lang/Throwable;Z)V
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v1, p1, v0}, LW4/c;->h(Ljava/lang/Throwable;Z)Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    iget-object p2, p0, LU4/a;->K:LB4/i;

    invoke-static {p2, p1}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public final h0(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lx4/n;

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v1, v0, p1}, LW4/c;->h(Ljava/lang/Throwable;Z)Z

    return-void
.end method

.method public final iterator()LW4/b;
    .locals 2

    iget-object v0, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, LW4/b;

    invoke-direct {v1, v0}, LW4/b;-><init>(LW4/c;)V

    return-object v1
.end method

.method public final j(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW4/n;->L:LW4/c;

    invoke-interface {v0, p1, p2}, LW4/q;->j(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final o(LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW4/n;->L:LW4/c;

    invoke-virtual {v0, p1}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
