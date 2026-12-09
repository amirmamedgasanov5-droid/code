.class public interface abstract Lf1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lf1/e;
.implements Lg1/m;


# virtual methods
.method public C()LO3/B4;
    .locals 1

    sget-object v0, Lf1/b;->a:Lf1/b;

    return-object v0
.end method

.method public q(Lf1/f;)Ljava/lang/Object;
    .locals 9

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "ModifierLocal accessed from an unattached node"

    invoke-static {v1}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_0
    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_1

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_c

    iget-object v2, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v2, v2, Lg1/f0;->f:LH0/p;

    iget v2, v2, LH0/p;->L:I

    and-int/lit8 v2, v2, 0x20

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    :goto_1
    if-eqz v0, :cond_a

    iget v2, v0, LH0/p;->K:I

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_9

    move-object v2, v0

    move-object v4, v3

    :goto_2
    if-eqz v2, :cond_9

    instance-of v5, v2, Lf1/d;

    if-eqz v5, :cond_2

    check-cast v2, Lf1/d;

    invoke-interface {v2}, Lf1/d;->C()LO3/B4;

    move-result-object v5

    invoke-virtual {v5, p1}, LO3/B4;->a(Lf1/f;)Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v2}, Lf1/d;->C()LO3/B4;

    move-result-object v0

    invoke-virtual {v0, p1}, LO3/B4;->b(Lf1/f;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_2
    iget v5, v2, LH0/p;->K:I

    and-int/lit8 v5, v5, 0x20

    if-eqz v5, :cond_8

    instance-of v5, v2, Lg1/n;

    if-eqz v5, :cond_8

    move-object v5, v2

    check-cast v5, Lg1/n;

    iget-object v5, v5, Lg1/n;->X:LH0/p;

    const/4 v6, 0x0

    :goto_3
    const/4 v7, 0x1

    if-eqz v5, :cond_7

    iget v8, v5, LH0/p;->K:I

    and-int/lit8 v8, v8, 0x20

    if-eqz v8, :cond_6

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v7, :cond_3

    move-object v2, v5

    goto :goto_4

    :cond_3
    if-nez v4, :cond_4

    new-instance v4, Lx0/b;

    const/16 v7, 0x10

    new-array v7, v7, [LH0/p;

    invoke-direct {v4, v7}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_4
    if-eqz v2, :cond_5

    invoke-virtual {v4, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v3

    :cond_5
    invoke-virtual {v4, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_6
    :goto_4
    iget-object v5, v5, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_7
    if-ne v6, v7, :cond_8

    goto :goto_2

    :cond_8
    invoke-static {v4}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_2

    :cond_9
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_a
    invoke-virtual {v1}, Lg1/I;->u()Lg1/I;

    move-result-object v1

    if-eqz v1, :cond_b

    iget-object v0, v1, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_b
    move-object v0, v3

    goto/16 :goto_0

    :cond_c
    iget-object p1, p1, Lf1/f;->a:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
