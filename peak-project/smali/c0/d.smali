.class public final Lc0/d;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Lc0/g;

.field public final synthetic O:Lg1/j0;

.field public final synthetic P:LL0/c;


# direct methods
.method public constructor <init>(Lc0/g;Lg1/j0;LL0/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lc0/d;->N:Lc0/g;

    iput-object p2, p0, Lc0/d;->O:Lg1/j0;

    iput-object p3, p0, Lc0/d;->P:LL0/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Lc0/d;

    iget-object v0, p0, Lc0/d;->O:Lg1/j0;

    iget-object v1, p0, Lc0/d;->P:LL0/c;

    iget-object v2, p0, Lc0/d;->N:Lc0/g;

    invoke-direct {p2, v2, v0, v1, p1}, Lc0/d;-><init>(Lc0/g;Lg1/j0;LL0/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lc0/d;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lc0/d;->N:Lc0/g;

    iget-object v1, p1, Lc0/g;->W:LV/i;

    new-instance v4, LX2/c1;

    iget-object v5, p0, Lc0/d;->O:Lg1/j0;

    iget-object v6, p0, Lc0/d;->P:LL0/c;

    invoke-direct {v4, p1, v5, v6}, LX2/c1;-><init>(Lc0/g;Lg1/j0;LL0/c;)V

    iput v3, p0, Lc0/d;->M:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, LX2/c1;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LN0/c;

    if-eqz p1, :cond_8

    iget-wide v5, v1, LV/i;->e0:J

    invoke-virtual {v1, p1, v5, v6}, LV/i;->m1(LN0/c;J)Z

    move-result p1

    if-nez p1, :cond_8

    new-instance p1, LU4/g;

    invoke-static {p0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v5

    invoke-direct {p1, v3, v5}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {p1}, LU4/g;->p()V

    new-instance v5, LV/f;

    invoke-direct {v5, v4, p1}, LV/f;-><init>(LX2/c1;LU4/g;)V

    iget-object v6, v1, LV/i;->a0:LC/f;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v4}, LX2/c1;->invoke()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LN0/c;

    if-nez v4, :cond_2

    invoke-virtual {p1, v2}, LU4/g;->y(Ljava/lang/Object;)V

    goto :goto_4

    :cond_2
    new-instance v7, LL2/n;

    const/16 v8, 0xf

    invoke-direct {v7, v6, v8, v5}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v7}, LU4/g;->s(LK4/c;)V

    iget-object v6, v6, LC/f;->J:Ljava/lang/Object;

    check-cast v6, Lx0/b;

    iget v7, v6, Lx0/b;->K:I

    const/4 v8, 0x0

    invoke-static {v8, v7}, LO3/y3;->j(II)LP4/e;

    move-result-object v7

    iget v9, v7, LP4/c;->I:I

    iget v7, v7, LP4/c;->J:I

    if-gt v9, v7, :cond_6

    :goto_0
    iget-object v10, v6, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v10, v10, v7

    check-cast v10, LV/f;

    iget-object v10, v10, LV/f;->a:LX2/c1;

    invoke-virtual {v10}, LX2/c1;->invoke()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, LN0/c;

    if-nez v10, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v4, v10}, LN0/c;->e(LN0/c;)LN0/c;

    move-result-object v11

    invoke-virtual {v11, v4}, LN0/c;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    add-int/2addr v7, v3

    invoke-virtual {v6, v7, v5}, Lx0/b;->a(ILjava/lang/Object;)V

    goto :goto_3

    :cond_4
    invoke-virtual {v11, v10}, LN0/c;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    new-instance v10, Ljava/util/concurrent/CancellationException;

    const-string v11, "bringIntoView call interrupted by a newer, non-overlapping call"

    invoke-direct {v10, v11}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    iget v11, v6, Lx0/b;->K:I

    sub-int/2addr v11, v3

    if-gt v11, v7, :cond_5

    :goto_1
    iget-object v12, v6, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v12, v12, v7

    check-cast v12, LV/f;

    iget-object v12, v12, LV/f;->b:LU4/g;

    invoke-virtual {v12, v10}, LU4/g;->H(Ljava/lang/Throwable;)Z

    if-eq v11, v7, :cond_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    if-eq v7, v9, :cond_6

    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    :cond_6
    invoke-virtual {v6, v8, v5}, Lx0/b;->a(ILjava/lang/Object;)V

    :goto_3
    iget-boolean v3, v1, LV/i;->f0:Z

    if-nez v3, :cond_7

    invoke-virtual {v1}, LV/i;->n1()V

    :cond_7
    :goto_4
    invoke-virtual {p1}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_8

    goto :goto_5

    :cond_8
    move-object p1, v2

    :goto_5
    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_6
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lc0/d;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lc0/d;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lc0/d;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
