.class public final LX2/g1;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance v0, LX2/g1;

    invoke-direct {v0, p1}, LD4/i;-><init>(LB4/d;)V

    iput-object p2, v0, LX2/g1;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LX2/g1;->L:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/g1;->K:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const/4 p1, 0x0

    iput-object p1, p0, LX2/g1;->L:Ljava/lang/Object;

    iput v3, p0, LX2/g1;->K:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-static {v0, p1, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/g1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/g1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/g1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
