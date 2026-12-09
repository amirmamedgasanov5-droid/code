.class public abstract LO3/v;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(LB4/d;LB4/d;LK4/e;)LB4/d;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p2, LD4/a;

    if-eqz v0, :cond_0

    check-cast p2, LD4/a;

    invoke-virtual {p2, p1, p0}, LD4/a;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v0

    sget-object v1, LB4/j;->I:LB4/j;

    if-ne v0, v1, :cond_1

    new-instance v0, LC4/b;

    invoke-direct {v0, p1, p0, p2}, LC4/b;-><init>(LB4/d;LB4/d;LK4/e;)V

    move-object p0, v0

    goto :goto_0

    :cond_1
    new-instance v1, LC4/c;

    invoke-direct {v1, p1, v0, p2, p0}, LC4/c;-><init>(LB4/d;LB4/i;LK4/e;LB4/d;)V

    move-object p0, v1

    :goto_0
    return-object p0
.end method

.method public static b(LB4/d;)LB4/d;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p0, LD4/c;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, LD4/c;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object p0, v0, LD4/c;->K:LB4/d;

    if-nez p0, :cond_2

    invoke-virtual {v0}, LD4/c;->q()LB4/i;

    move-result-object p0

    sget-object v1, LB4/e;->I:LB4/e;

    invoke-interface {p0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, LB4/f;

    if-eqz p0, :cond_1

    check-cast p0, LU4/s;

    new-instance v1, LZ4/g;

    invoke-direct {v1, p0, v0}, LZ4/g;-><init>(LU4/s;LD4/c;)V

    goto :goto_1

    :cond_1
    move-object v1, v0

    :goto_1
    iput-object v1, v0, LD4/c;->K:LB4/d;

    move-object p0, v1

    :cond_2
    return-object p0
.end method

.method public static c(LK4/e;Ljava/lang/Object;LB4/d;)Ljava/lang/Object;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v0

    sget-object v1, LB4/j;->I:LB4/j;

    if-ne v0, v1, :cond_0

    new-instance v0, LC4/d;

    invoke-direct {v0, p2}, LD4/h;-><init>(LB4/d;)V

    goto :goto_0

    :cond_0
    new-instance v1, LC4/e;

    invoke-direct {v1, p2, v0}, LD4/c;-><init>(LB4/d;LB4/i;)V

    move-object v0, v1

    :goto_0
    const/4 p2, 0x2

    invoke-static {p2, p0}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    check-cast p0, LK4/e;

    invoke-interface {p0, p1, v0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
