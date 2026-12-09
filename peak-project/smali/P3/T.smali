.class public abstract LP3/T;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(Lg1/m;LK4/a;LD4/c;)Ljava/lang/Object;
    .locals 11

    move-object v0, p0

    check-cast v0, LH0/p;

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    sget-object v2, Lx4/n;->a:Lx4/n;

    if-nez v1, :cond_0

    return-object v2

    :cond_0
    if-nez v1, :cond_1

    const-string v1, "visitAncestors called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v1

    :goto_0
    const/4 v3, 0x0

    if-eqz v1, :cond_c

    iget-object v4, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v4, v4, Lg1/f0;->f:LH0/p;

    iget v4, v4, LH0/p;->L:I

    const/high16 v5, 0x80000

    and-int/2addr v4, v5

    if-eqz v4, :cond_a

    :goto_1
    if-eqz v0, :cond_a

    iget v4, v0, LH0/p;->K:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_9

    move-object v4, v0

    move-object v6, v3

    :goto_2
    if-eqz v4, :cond_9

    instance-of v7, v4, Ll1/a;

    if-eqz v7, :cond_2

    move-object v3, v4

    goto :goto_5

    :cond_2
    iget v7, v4, LH0/p;->K:I

    and-int/2addr v7, v5

    if-eqz v7, :cond_8

    instance-of v7, v4, Lg1/n;

    if-eqz v7, :cond_8

    move-object v7, v4

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_3
    const/4 v9, 0x1

    if-eqz v7, :cond_7

    iget v10, v7, LH0/p;->K:I

    and-int/2addr v10, v5

    if-eqz v10, :cond_6

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v9, :cond_3

    move-object v4, v7

    goto :goto_4

    :cond_3
    if-nez v6, :cond_4

    new-instance v6, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_4
    if-eqz v4, :cond_5

    invoke-virtual {v6, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v3

    :cond_5
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_6
    :goto_4
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_7
    if-ne v8, v9, :cond_8

    goto :goto_2

    :cond_8
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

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

    goto :goto_0

    :cond_c
    :goto_5
    check-cast v3, Ll1/a;

    if-nez v3, :cond_d

    return-object v2

    :cond_d
    invoke-static {p0}, Lg1/f;->x(Lg1/m;)Lg1/j0;

    move-result-object p0

    new-instance v0, LL0/c;

    const/16 v1, 0x8

    invoke-direct {v0, p1, v1, p0}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v3, p0, v0, p2}, Ll1/a;->e0(Lg1/j0;LL0/c;LD4/c;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_e

    return-object p0

    :cond_e
    return-object v2
.end method
