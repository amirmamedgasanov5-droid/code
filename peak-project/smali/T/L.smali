.class public final synthetic LT/L;
.super Lkotlin/jvm/internal/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    check-cast p1, LM0/u;

    check-cast p2, LM0/u;

    iget-object v0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast v0, LT/N;

    iget-boolean v1, v0, LH0/p;->V:Z

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p2}, LM0/u;->a()Z

    move-result p2

    invoke-virtual {p1}, LM0/u;->a()Z

    move-result p1

    if-ne p2, p1, :cond_1

    goto/16 :goto_2

    :cond_1
    iget-object p1, v0, LT/N;->Z:LK4/c;

    if-eqz p1, :cond_2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    const/4 p1, 0x0

    if-eqz p2, :cond_4

    invoke-virtual {v0}, LH0/p;->Y0()LU4/w;

    move-result-object v1

    new-instance v2, LT/M;

    invoke-direct {v2, v0, p1}, LT/M;-><init>(LT/N;LB4/d;)V

    const/4 v3, 0x3

    invoke-static {v1, p1, p1, v2, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, LG0/c;

    const/4 v3, 0x7

    invoke-direct {v2, v1, v3, v0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v0, v2}, Lg1/f;->t(LH0/p;LK4/a;)V

    iget-object v1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v1, Lb0/J;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lb0/J;->a()Lb0/J;

    goto :goto_0

    :cond_3
    move-object v1, p1

    :goto_0
    iput-object v1, v0, LT/N;->b0:Lb0/J;

    iget-object v1, v0, LT/N;->c0:Lg1/j0;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-boolean v1, v1, LH0/p;->V:Z

    if-eqz v1, :cond_6

    invoke-virtual {v0}, LT/N;->o1()LT/O;

    move-result-object v1

    if-eqz v1, :cond_6

    iget-object v2, v0, LT/N;->c0:Lg1/j0;

    invoke-virtual {v1, v2}, LT/O;->k1(Le1/v;)V

    goto :goto_1

    :cond_4
    iget-object v1, v0, LT/N;->b0:Lb0/J;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lb0/J;->b()V

    :cond_5
    iput-object p1, v0, LT/N;->b0:Lb0/J;

    invoke-virtual {v0}, LT/N;->o1()LT/O;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1, p1}, LT/O;->k1(Le1/v;)V

    :cond_6
    :goto_1
    invoke-static {v0}, Lg1/f;->o(Lg1/B0;)V

    iget-object v1, v0, LT/N;->Y:LW/i;

    if-eqz v1, :cond_9

    if-eqz p2, :cond_8

    iget-object p2, v0, LT/N;->a0:LW/d;

    if-eqz p2, :cond_7

    new-instance v2, LW/e;

    invoke-direct {v2, p2}, LW/e;-><init>(LW/d;)V

    invoke-virtual {v0, v1, v2}, LT/N;->n1(LW/i;LW/h;)V

    iput-object p1, v0, LT/N;->a0:LW/d;

    :cond_7
    new-instance p1, LW/d;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v1, p1}, LT/N;->n1(LW/i;LW/h;)V

    iput-object p1, v0, LT/N;->a0:LW/d;

    goto :goto_2

    :cond_8
    iget-object p2, v0, LT/N;->a0:LW/d;

    if-eqz p2, :cond_9

    new-instance v2, LW/e;

    invoke-direct {v2, p2}, LW/e;-><init>(LW/d;)V

    invoke-virtual {v0, v1, v2}, LT/N;->n1(LW/i;LW/h;)V

    iput-object p1, v0, LT/N;->a0:LW/d;

    :cond_9
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
