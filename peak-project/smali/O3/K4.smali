.class public abstract LO3/K4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(La1/F;LD4/a;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p1, Lj0/a;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lj0/a;

    iget v1, v0, Lj0/a;->N:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lj0/a;->N:I

    goto :goto_0

    :cond_0
    new-instance v0, Lj0/a;

    invoke-direct {v0, p1}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p1, v0, Lj0/a;->M:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Lj0/a;->N:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lj0/a;->L:La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_3
    iput-object p0, v0, Lj0/a;->L:La1/F;

    iput v3, v0, Lj0/a;->N:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-virtual {p0, p1, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    check-cast p1, La1/j;

    iget v2, p1, La1/j;->d:I

    and-int/lit8 v2, v2, 0x42

    if-eqz v2, :cond_3

    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v4, 0x0

    move v5, v4

    :goto_2
    if-ge v5, v2, :cond_5

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    invoke-virtual {v6}, La1/r;->b()Z

    move-result v7

    if-nez v7, :cond_3

    iget-boolean v7, v6, La1/r;->h:Z

    if-nez v7, :cond_3

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_3

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_5
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    :goto_3
    return-object v1
.end method
