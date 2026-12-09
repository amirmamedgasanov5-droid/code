.class public final Ly2/u;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:F

.field public final synthetic O:LR/f0;

.field public final synthetic P:Lx2/k;


# direct methods
.method public constructor <init>(FLR/f0;Lx2/k;LB4/d;)V
    .locals 0

    iput p1, p0, Ly2/u;->N:F

    iput-object p2, p0, Ly2/u;->O:LR/f0;

    iput-object p3, p0, Ly2/u;->P:Lx2/k;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Ly2/u;

    iget-object v0, p0, Ly2/u;->O:LR/f0;

    iget-object v1, p0, Ly2/u;->P:Lx2/k;

    iget v2, p0, Ly2/u;->N:F

    invoke-direct {p2, v2, v0, v1, p1}, Ly2/u;-><init>(FLR/f0;Lx2/k;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ly2/u;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    iget-object v3, p0, Ly2/u;->O:LR/f0;

    const/4 v4, 0x0

    iget v5, p0, Ly2/u;->N:F

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v7, :cond_1

    if-ne v1, v6, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    cmpl-float p1, v5, v4

    if-lez p1, :cond_3

    iput v7, p0, Ly2/u;->M:I

    iget-object p1, v3, LR/f0;->J:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v3, v5, p1, p0}, LR/f0;->A(FLjava/lang/Object;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    cmpg-float p1, v5, v4

    if-nez p1, :cond_7

    iput v6, p0, Ly2/u;->M:I

    iget-object p1, v3, LR/f0;->M:LR/x0;

    if-nez p1, :cond_5

    :cond_4
    :goto_1
    move-object p1, v2

    goto :goto_2

    :cond_5
    iget-object v1, v3, LR/f0;->K:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget-object v4, p0, Ly2/u;->P:Lx2/k;

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v3, LR/f0;->J:Lv0/g0;

    invoke-virtual {v1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, v4}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_1

    :cond_6
    new-instance v1, LR/c0;

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, p1, v5}, LR/c0;-><init>(LR/f0;Ljava/lang/Object;LR/x0;LB4/d;)V

    iget-object p1, v3, LR/f0;->S:LR/Q;

    invoke-static {p1, v1, p0}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    :goto_2
    if-ne p1, v0, :cond_7

    return-object v0

    :cond_7
    :goto_3
    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/u;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/u;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/u;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
