.class public final LR/v0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:F

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LR/x0;


# direct methods
.method public constructor <init>(LR/x0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/v0;->P:LR/x0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LR/v0;

    iget-object v1, p0, LR/v0;->P:LR/x0;

    invoke-direct {v0, v1, p1}, LR/v0;-><init>(LR/x0;LB4/d;)V

    iput-object p2, v0, LR/v0;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/v0;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, LR/v0;->M:F

    iget-object v3, p0, LR/v0;->O:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/v0;->O:Ljava/lang/Object;

    check-cast p1, LU4/w;

    invoke-interface {p1}, LU4/w;->f()LB4/i;

    move-result-object v1

    invoke-static {v1}, LR/d;->j(LB4/i;)F

    move-result v1

    move-object v3, p1

    :cond_2
    :goto_0
    invoke-static {v3}, LU4/y;->p(LU4/w;)Z

    move-result p1

    if-eqz p1, :cond_3

    new-instance p1, LN2/d;

    iget-object v4, p0, LR/v0;->P:LR/x0;

    const/4 v5, 0x1

    invoke-direct {p1, v4, v1, v5}, LN2/d;-><init>(Ljava/lang/Object;FI)V

    iput-object v3, p0, LR/v0;->O:Ljava/lang/Object;

    iput v1, p0, LR/v0;->M:F

    iput v2, p0, LR/v0;->N:I

    iget-object v4, p0, LD4/c;->J:LB4/i;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v4}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v4

    invoke-interface {v4, p1, p0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/v0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/v0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/v0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
