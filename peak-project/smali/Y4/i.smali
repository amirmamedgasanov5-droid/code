.class public final LY4/i;
.super LY4/h;
.source "SourceFile"


# virtual methods
.method public final e(LB4/i;ILW4/a;)LY4/f;
    .locals 2

    new-instance v0, LY4/i;

    iget-object v1, p0, LY4/h;->L:LX4/e;

    invoke-direct {v0, v1, p1, p2, p3}, LY4/h;-><init>(LX4/e;LB4/i;ILW4/a;)V

    return-object v0
.end method

.method public final f()LX4/e;
    .locals 1

    iget-object v0, p0, LY4/h;->L:LX4/e;

    return-object v0
.end method

.method public final h(LX4/f;LB4/d;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LY4/h;->L:LX4/e;

    invoke-interface {v0, p1, p2}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object p2, LC4/a;->I:LC4/a;

    if-ne p1, p2, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
