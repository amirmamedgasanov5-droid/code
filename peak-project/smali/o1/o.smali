.class public final Lo1/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LH0/p;

.field public final b:Z

.field public final c:Lg1/I;

.field public final d:Lo1/j;

.field public e:Z

.field public f:Lo1/o;

.field public final g:I


# direct methods
.method public constructor <init>(LH0/p;ZLg1/I;Lo1/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo1/o;->a:LH0/p;

    iput-boolean p2, p0, Lo1/o;->b:Z

    iput-object p3, p0, Lo1/o;->c:Lg1/I;

    iput-object p4, p0, Lo1/o;->d:Lo1/j;

    iget p1, p3, Lg1/I;->J:I

    iput p1, p0, Lo1/o;->g:I

    return-void
.end method

.method public static synthetic j(Lo1/o;ZI)Ljava/util/List;
    .locals 2

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lo1/o;->b:Z

    xor-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_1

    move p1, v1

    :cond_1
    invoke-virtual {p0, v0, p1, v1}, Lo1/o;->i(ZZZ)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Lg1/j0;)LN0/c;
    .locals 10

    invoke-virtual {p0}, Lo1/o;->l()Lo1/o;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object p1, LN0/c;->e:LN0/c;

    return-object p1

    :cond_0
    iget-object v1, v0, Lo1/o;->c:Lg1/I;

    iget-object v1, v1, Lg1/I;->m0:Lg1/f0;

    iget-object v1, v1, Lg1/f0;->f:LH0/p;

    iget v2, v1, LH0/p;->L:I

    const/16 v3, 0x8

    and-int/2addr v2, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_9

    :goto_0
    if-eqz v1, :cond_9

    iget v2, v1, LH0/p;->K:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_8

    move-object v2, v1

    move-object v6, v5

    :goto_1
    if-eqz v2, :cond_8

    instance-of v7, v2, Lg1/B0;

    if-eqz v7, :cond_1

    move-object v7, v2

    check-cast v7, Lg1/B0;

    invoke-interface {v7}, Lg1/B0;->B()Z

    move-result v7

    if-eqz v7, :cond_7

    goto :goto_4

    :cond_1
    iget v7, v2, LH0/p;->K:I

    and-int/2addr v7, v3

    if-eqz v7, :cond_7

    instance-of v7, v2, Lg1/n;

    if-eqz v7, :cond_7

    move-object v7, v2

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_2
    if-eqz v7, :cond_6

    iget v9, v7, LH0/p;->K:I

    and-int/2addr v9, v3

    if-eqz v9, :cond_5

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v4, :cond_2

    move-object v2, v7

    goto :goto_3

    :cond_2
    if-nez v6, :cond_3

    new-instance v6, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v2, :cond_4

    invoke-virtual {v6, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v2, v5

    :cond_4
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_3
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_6
    if-ne v8, v4, :cond_7

    goto :goto_1

    :cond_7
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_1

    :cond_8
    iget v2, v1, LH0/p;->L:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_9

    iget-object v1, v1, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_9
    move-object v2, v5

    :goto_4
    check-cast v2, Lg1/B0;

    if-eqz v2, :cond_a

    invoke-static {v2, v3}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v5

    :cond_a
    if-nez v5, :cond_b

    invoke-virtual {v0, p1}, Lo1/o;->a(Lg1/j0;)LN0/c;

    move-result-object p1

    return-object p1

    :cond_b
    invoke-virtual {v5, p1, v4}, Lg1/j0;->g0(Le1/v;Z)LN0/c;

    move-result-object p1

    return-object p1
.end method

.method public final b(Lo1/g;LK4/c;)Lo1/o;
    .locals 5

    new-instance v0, Lo1/j;

    invoke-direct {v0}, Lo1/j;-><init>()V

    const/4 v1, 0x0

    iput-boolean v1, v0, Lo1/j;->L:Z

    iput-boolean v1, v0, Lo1/j;->M:Z

    invoke-interface {p2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lo1/o;

    new-instance v3, Lo1/n;

    invoke-direct {v3, p2}, Lo1/n;-><init>(LK4/c;)V

    new-instance p2, Lg1/I;

    iget v4, p0, Lo1/o;->g:I

    if-eqz p1, :cond_0

    const p1, 0x3b9aca00

    :goto_0
    add-int/2addr v4, p1

    goto :goto_1

    :cond_0
    const p1, 0x77359400

    goto :goto_0

    :goto_1
    const/4 p1, 0x1

    invoke-direct {p2, v4, p1}, Lg1/I;-><init>(IZ)V

    invoke-direct {v2, v3, v1, p2, v0}, Lo1/o;-><init>(LH0/p;ZLg1/I;Lo1/j;)V

    iput-boolean p1, v2, Lo1/o;->e:Z

    iput-object p0, v2, Lo1/o;->f:Lo1/o;

    return-object v2
.end method

.method public final c(Lg1/I;Ljava/util/List;Z)V
    .locals 5

    invoke-virtual {p1}, Lg1/I;->x()Lx0/b;

    move-result-object p1

    iget-object v0, p1, Lx0/b;->I:[Ljava/lang/Object;

    iget p1, p1, Lx0/b;->K:I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    aget-object v2, v0, v1

    check-cast v2, Lg1/I;

    invoke-virtual {v2}, Lg1/I;->H()Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez p3, :cond_0

    iget-boolean v3, v2, Lg1/I;->x0:Z

    if-nez v3, :cond_2

    :cond_0
    iget-object v3, v2, Lg1/I;->m0:Lg1/f0;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-boolean v3, p0, Lo1/o;->b:Z

    invoke-static {v2, v3}, Lo1/r;->a(Lg1/I;Z)Lo1/o;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2, p2, p3}, Lo1/o;->c(Lg1/I;Ljava/util/List;Z)V

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final d()Lg1/j0;
    .locals 2

    iget-boolean v0, p0, Lo1/o;->e:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lo1/o;->l()Lo1/o;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lo1/o;->d()Lg1/j0;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_1
    invoke-virtual {p0}, Lo1/o;->f()Lg1/B0;

    move-result-object v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    invoke-static {v0, v1}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lo1/o;->c:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->c:Lg1/u;

    :goto_1
    return-object v0
.end method

.method public final e(Ljava/util/ArrayList;Ljava/util/List;)V
    .locals 4

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v1}, Lo1/o;->q(Ljava/util/List;ZZ)Ljava/util/List;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/o;

    invoke-virtual {v2}, Lo1/o;->n()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    iget-object v3, v2, Lo1/o;->d:Lo1/j;

    iget-boolean v3, v3, Lo1/j;->M:Z

    if-nez v3, :cond_1

    invoke-virtual {v2, p1, p2}, Lo1/o;->e(Ljava/util/ArrayList;Ljava/util/List;)V

    :cond_1
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final f()Lg1/B0;
    .locals 11

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    iget-boolean v0, v0, Lo1/j;->L:Z

    const/4 v1, 0x1

    const/16 v2, 0x10

    iget-object v3, p0, Lo1/o;->c:Lg1/I;

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v0, :cond_a

    iget-object v0, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->f:LH0/p;

    iget v3, v0, LH0/p;->L:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_13

    move-object v3, v5

    :goto_0
    if-eqz v0, :cond_9

    iget v6, v0, LH0/p;->K:I

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_8

    move-object v6, v0

    move-object v7, v5

    :goto_1
    if-eqz v6, :cond_8

    instance-of v8, v6, Lg1/B0;

    if-eqz v8, :cond_1

    check-cast v6, Lg1/B0;

    invoke-interface {v6}, Lg1/B0;->B()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v6}, Lg1/B0;->A0()Z

    move-result v8

    if-eqz v8, :cond_0

    return-object v6

    :cond_0
    if-nez v3, :cond_7

    move-object v3, v6

    goto :goto_4

    :cond_1
    iget v8, v6, LH0/p;->K:I

    and-int/lit8 v8, v8, 0x8

    if-eqz v8, :cond_7

    instance-of v8, v6, Lg1/n;

    if-eqz v8, :cond_7

    move-object v8, v6

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    move v9, v4

    :goto_2
    if-eqz v8, :cond_6

    iget v10, v8, LH0/p;->K:I

    and-int/lit8 v10, v10, 0x8

    if-eqz v10, :cond_5

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v1, :cond_2

    move-object v6, v8

    goto :goto_3

    :cond_2
    if-nez v7, :cond_3

    new-instance v7, Lx0/b;

    new-array v10, v2, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v6, :cond_4

    invoke-virtual {v7, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v5

    :cond_4
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_3
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_2

    :cond_6
    if-ne v9, v1, :cond_7

    goto :goto_1

    :cond_7
    :goto_4
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_1

    :cond_8
    iget v6, v0, LH0/p;->L:I

    and-int/lit8 v6, v6, 0x8

    if-eqz v6, :cond_9

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_9
    :goto_5
    move-object v5, v3

    goto/16 :goto_a

    :cond_a
    iget-object v0, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->f:LH0/p;

    iget v3, v0, LH0/p;->L:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_13

    :goto_6
    if-eqz v0, :cond_13

    iget v3, v0, LH0/p;->K:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_12

    move-object v3, v0

    move-object v6, v5

    :goto_7
    if-eqz v3, :cond_12

    instance-of v7, v3, Lg1/B0;

    if-eqz v7, :cond_b

    move-object v7, v3

    check-cast v7, Lg1/B0;

    invoke-interface {v7}, Lg1/B0;->B()Z

    move-result v7

    if-eqz v7, :cond_11

    goto :goto_5

    :cond_b
    iget v7, v3, LH0/p;->K:I

    and-int/lit8 v7, v7, 0x8

    if-eqz v7, :cond_11

    instance-of v7, v3, Lg1/n;

    if-eqz v7, :cond_11

    move-object v7, v3

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    move v8, v4

    :goto_8
    if-eqz v7, :cond_10

    iget v9, v7, LH0/p;->K:I

    and-int/lit8 v9, v9, 0x8

    if-eqz v9, :cond_f

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v1, :cond_c

    move-object v3, v7

    goto :goto_9

    :cond_c
    if-nez v6, :cond_d

    new-instance v6, Lx0/b;

    new-array v9, v2, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_d
    if-eqz v3, :cond_e

    invoke-virtual {v6, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v3, v5

    :cond_e
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_f
    :goto_9
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_8

    :cond_10
    if-ne v8, v1, :cond_11

    goto :goto_7

    :cond_11
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v3

    goto :goto_7

    :cond_12
    iget v3, v0, LH0/p;->L:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_13

    iget-object v0, v0, LH0/p;->N:LH0/p;

    goto :goto_6

    :cond_13
    :goto_a
    check-cast v5, Lg1/B0;

    return-object v5
.end method

.method public final g()LN0/c;
    .locals 3

    invoke-virtual {p0}, Lo1/o;->d()Lg1/j0;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-boolean v1, v1, LH0/p;->V:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Le1/d0;->i(Le1/v;)Le1/v;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Le1/v;->g0(Le1/v;Z)LN0/c;

    move-result-object v0

    goto :goto_1

    :cond_1
    sget-object v0, LN0/c;->e:LN0/c;

    :goto_1
    return-object v0
.end method

.method public final h()LN0/c;
    .locals 2

    invoke-virtual {p0}, Lo1/o;->d()Lg1/j0;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-boolean v1, v1, LH0/p;->V:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Le1/d0;->f(Le1/v;)LN0/c;

    move-result-object v0

    goto :goto_1

    :cond_1
    sget-object v0, LN0/c;->e:LN0/c;

    :goto_1
    return-object v0
.end method

.method public final i(ZZZ)Ljava/util/List;
    .locals 1

    if-nez p1, :cond_0

    iget-object p1, p0, Lo1/o;->d:Lo1/j;

    iget-boolean p1, p1, Lo1/j;->M:Z

    if-eqz p1, :cond_0

    sget-object p1, Ly4/s;->I:Ly4/s;

    return-object p1

    :cond_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lo1/o;->n()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1, p2}, Lo1/o;->e(Ljava/util/ArrayList;Ljava/util/List;)V

    return-object p2

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lo1/o;->q(Ljava/util/List;ZZ)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final k()Lo1/j;
    .locals 2

    invoke-virtual {p0}, Lo1/o;->n()Z

    move-result v0

    iget-object v1, p0, Lo1/o;->d:Lo1/j;

    if-eqz v0, :cond_0

    invoke-virtual {v1}, Lo1/j;->b()Lo1/j;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v1, v0}, Lo1/o;->p(Ljava/util/ArrayList;Lo1/j;)V

    return-object v0

    :cond_0
    return-object v1
.end method

.method public final l()Lo1/o;
    .locals 6

    iget-object v0, p0, Lo1/o;->f:Lo1/o;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lo1/o;->c:Lg1/I;

    iget-boolean v1, p0, Lo1/o;->b:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Lg1/I;->w()Lo1/j;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-boolean v4, v4, Lo1/j;->L:Z

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v2

    :goto_1
    if-nez v3, :cond_5

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    :goto_2
    if-eqz v0, :cond_4

    iget-object v3, v0, Lg1/I;->m0:Lg1/f0;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Lg1/f0;->d(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object v3, v0

    goto :goto_3

    :cond_3
    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    goto :goto_2

    :cond_4
    move-object v3, v2

    :cond_5
    :goto_3
    if-nez v3, :cond_6

    return-object v2

    :cond_6
    invoke-static {v3, v1}, Lo1/r;->a(Lg1/I;Z)Lo1/o;

    move-result-object v0

    return-object v0
.end method

.method public final m()Lo1/j;
    .locals 1

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    return-object v0
.end method

.method public final n()Z
    .locals 1

    iget-boolean v0, p0, Lo1/o;->b:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    iget-boolean v0, v0, Lo1/j;->L:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final o()Z
    .locals 3

    iget-boolean v0, p0, Lo1/o;->e:Z

    if-nez v0, :cond_2

    const/4 v0, 0x4

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lo1/o;->j(Lo1/o;ZI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lo1/o;->c:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/I;->w()Lo1/j;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-boolean v2, v2, Lo1/j;->L:Z

    if-ne v2, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    return v1
.end method

.method public final p(Ljava/util/ArrayList;Lo1/j;)V
    .locals 4

    iget-object v0, p0, Lo1/o;->d:Lo1/j;

    iget-boolean v0, v0, Lo1/j;->M:Z

    if-nez v0, :cond_1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v1}, Lo1/o;->q(Ljava/util/List;ZZ)Ljava/util/List;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_0
    if-ge v0, v1, :cond_1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lo1/o;

    invoke-virtual {v2}, Lo1/o;->n()Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v3, v2, Lo1/o;->d:Lo1/j;

    invoke-virtual {p2, v3}, Lo1/j;->e(Lo1/j;)V

    invoke-virtual {v2, p1, p2}, Lo1/o;->p(Ljava/util/ArrayList;Lo1/j;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final q(Ljava/util/List;ZZ)Ljava/util/List;
    .locals 4

    iget-boolean v0, p0, Lo1/o;->e:Z

    if-eqz v0, :cond_0

    sget-object p1, Ly4/s;->I:Ly4/s;

    return-object p1

    :cond_0
    iget-object v0, p0, Lo1/o;->c:Lg1/I;

    invoke-virtual {p0, v0, p1, p3}, Lo1/o;->c(Lg1/I;Ljava/util/List;Z)V

    if-eqz p2, :cond_5

    sget-object p2, Lo1/t;->w:Lo1/w;

    iget-object p3, p0, Lo1/o;->d:Lo1/j;

    iget-object v0, p3, Lo1/j;->I:LO/L;

    invoke-virtual {v0, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const/4 v1, 0x0

    if-nez p2, :cond_1

    move-object p2, v1

    :cond_1
    check-cast p2, Lo1/g;

    if-eqz p2, :cond_2

    iget-boolean v2, p3, Lo1/j;->L:Z

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v2, LG1/e;

    const/16 v3, 0x19

    invoke-direct {v2, v3, p2}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, p2, v2}, Lo1/o;->b(Lo1/g;LK4/c;)Lo1/o;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    sget-object p2, Lo1/t;->a:Lo1/w;

    invoke-virtual {v0, p2}, LO/L;->c(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    iget-boolean p3, p3, Lo1/j;->L:Z

    if-eqz p3, :cond_5

    invoke-virtual {v0, p2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_3

    move-object p2, v1

    :cond_3
    check-cast p2, Ljava/util/List;

    if-eqz p2, :cond_4

    invoke-static {p2}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    goto :goto_0

    :cond_4
    move-object p2, v1

    :goto_0
    if-eqz p2, :cond_5

    new-instance p3, Lo1/m;

    const/4 v0, 0x0

    invoke-direct {p3, v0, p2}, Lo1/m;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v1, p3}, Lo1/o;->b(Lo1/g;LK4/c;)Lo1/o;

    move-result-object p2

    const/4 p3, 0x0

    invoke-interface {p1, p3, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_5
    return-object p1
.end method
