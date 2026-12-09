.class public abstract LO3/W3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(La1/F;La1/k;LD4/a;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, LV/b0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, LV/b0;

    iget v1, v0, LV/b0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/b0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/b0;

    invoke-direct {v0, p2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p2, v0, LV/b0;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/b0;->O:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/b0;->M:La1/k;

    iget-object p1, v0, LV/b0;->L:La1/F;

    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v7, p1

    move-object p1, p0

    move-object p0, v7

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p2, p0, La1/F;->N:La1/H;

    iget-object p2, p2, La1/H;->b0:La1/j;

    iget-object p2, p2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    move v5, v4

    :goto_1
    if-ge v5, v2, :cond_6

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_5

    :goto_2
    iput-object p0, v0, LV/b0;->L:La1/F;

    iput-object p1, v0, LV/b0;->M:La1/k;

    iput v3, v0, LV/b0;->O:I

    invoke-virtual {p0, p1, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_3
    check-cast p2, La1/j;

    iget-object p2, p2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    move v5, v4

    :goto_4
    if-ge v5, v2, :cond_6

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_6
    sget-object p0, Lx4/n;->a:Lx4/n;

    return-object p0
.end method

.method public static final b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 3

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v0

    new-instance v1, LV/c0;

    const/4 v2, 0x0

    invoke-direct {v1, v0, p1, v2}, LV/c0;-><init>(LB4/i;LK4/e;LB4/d;)V

    check-cast p0, La1/H;

    invoke-virtual {p0, v1, p2}, La1/H;->k1(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lx4/n;->a:Lx4/n;

    return-object p0
.end method
