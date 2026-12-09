.class public final LT/i0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LT/j0;


# direct methods
.method public constructor <init>(LT/j0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT/i0;->N:LT/j0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 1

    new-instance p2, LT/i0;

    iget-object v0, p0, LT/i0;->N:LT/j0;

    invoke-direct {p2, v0, p1}, LT/i0;-><init>(LT/j0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LT/i0;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, LT/i0;->N:LT/j0;

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    :cond_3
    :goto_0
    iget-object p1, v4, LT/j0;->n0:LW4/c;

    if-eqz p1, :cond_4

    iput v3, p0, LT/i0;->M:I

    invoke-virtual {p1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    iget-object p1, v4, LT/j0;->i0:LT/v0;

    if-eqz p1, :cond_3

    new-instance p1, LR/F0;

    const/16 v1, 0xe

    invoke-direct {p1, v1}, LR/F0;-><init>(I)V

    iput v2, p0, LT/i0;->M:I

    iget-object v1, p0, LD4/c;->J:LB4/i;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v1}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v1

    new-instance v5, LF0/b;

    const/4 v6, 0x1

    invoke-direct {v5, v6, p1}, LF0/b;-><init>(ILK4/c;)V

    invoke-interface {v1, v5, p0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_2
    iget-object p1, v4, LT/j0;->i0:LT/v0;

    if-eqz p1, :cond_3

    check-cast p1, LT/x0;

    invoke-virtual {p1}, LT/x0;->d()V

    goto :goto_0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT/i0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT/i0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT/i0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
