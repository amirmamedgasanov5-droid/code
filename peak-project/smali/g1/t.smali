.class public final Lg1/t;
.super Lg1/S;
.source "SourceFile"


# virtual methods
.method public final Q0(Le1/l;)I
    .locals 6

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-boolean v1, v0, Lg1/W;->S:Z

    const/4 v2, 0x1

    iget-object v3, v0, Lg1/W;->a0:Lg1/J;

    if-nez v1, :cond_1

    iget-object v1, v0, Lg1/W;->N:Lg1/M;

    iget-object v4, v1, Lg1/M;->d:Lg1/E;

    sget-object v5, Lg1/E;->J:Lg1/E;

    if-ne v4, v5, :cond_0

    iput-boolean v2, v3, Lg1/J;->f:Z

    iget-boolean v4, v3, Lg1/J;->b:Z

    if-eqz v4, :cond_1

    iput-boolean v2, v1, Lg1/M;->f:Z

    iput-boolean v2, v1, Lg1/M;->g:Z

    goto :goto_0

    :cond_0
    iput-boolean v2, v3, Lg1/J;->g:Z

    :cond_1
    :goto_0
    invoke-virtual {v0}, Lg1/W;->p0()Lg1/u;

    move-result-object v1

    iget-object v1, v1, Lg1/u;->y0:Lg1/t;

    if-eqz v1, :cond_2

    iput-boolean v2, v1, Lg1/Q;->S:Z

    :cond_2
    invoke-virtual {v0}, Lg1/W;->H()V

    invoke-virtual {v0}, Lg1/W;->p0()Lg1/u;

    move-result-object v0

    iget-object v0, v0, Lg1/u;->y0:Lg1/t;

    if-eqz v0, :cond_3

    const/4 v1, 0x0

    iput-boolean v1, v0, Lg1/Q;->S:Z

    :cond_3
    iget-object v0, v3, Lg1/J;->i:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_4
    const/high16 v0, -0x80000000

    :goto_1
    iget-object v1, p0, Lg1/S;->b0:LO/D;

    invoke-virtual {v1, v0, p1}, LO/D;->h(ILjava/lang/Object;)V

    return v0
.end method

.method public final j1()V
    .locals 1

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lg1/W;->W0()V

    return-void
.end method

.method public final m0(I)I
    .locals 3

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->c(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final q(J)Le1/X;
    .locals 6

    invoke-virtual {p0, p1, p2}, Le1/X;->N0(J)V

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v1, v0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v1}, Lg1/I;->y()Lx0/b;

    move-result-object v1

    iget-object v2, v1, Lx0/b;->I:[Ljava/lang/Object;

    iget v1, v1, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-object v4, v2, v3

    check-cast v4, Lg1/I;

    iget-object v4, v4, Lg1/I;->n0:Lg1/M;

    iget-object v4, v4, Lg1/M;->q:Lg1/W;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget-object v5, Lg1/G;->K:Lg1/G;

    iput-object v5, v4, Lg1/W;->R:Lg1/G;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v1, v0, Lg1/I;->d0:Le1/L;

    invoke-virtual {v0}, Lg1/I;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, p0, v0, p1, p2}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-static {p0, p1}, Lg1/S;->i1(Lg1/S;Le1/M;)V

    return-object p0
.end method

.method public final x0(I)I
    .locals 3

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->a(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final y(I)I
    .locals 3

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->g(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method

.method public final z0(I)I
    .locals 3

    iget-object v0, p0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->t()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->p()Le1/L;

    move-result-object v1

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v2, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->d:Lg1/j0;

    invoke-virtual {v0}, Lg1/I;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v1, v2, v0, p1}, Le1/L;->e(Le1/q;Ljava/util/List;I)I

    move-result p1

    return p1
.end method
