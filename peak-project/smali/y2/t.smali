.class public final Ly2/t;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/f0;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/c0;


# direct methods
.method public constructor <init>(LR/f0;Lv0/Y;Lv0/c0;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ly2/t;->N:LR/f0;

    iput-object p2, p0, Ly2/t;->O:Lv0/Y;

    iput-object p3, p0, Ly2/t;->P:Lv0/c0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Ly2/t;

    iget-object v0, p0, Ly2/t;->O:Lv0/Y;

    iget-object v1, p0, Ly2/t;->P:Lv0/c0;

    iget-object v2, p0, Ly2/t;->N:LR/f0;

    invoke-direct {p2, v2, v0, v1, p1}, Ly2/t;-><init>(LR/f0;Lv0/Y;Lv0/c0;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ly2/t;->M:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ly2/t;->O:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x2

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx2/k;

    iget-object v1, p0, Ly2/t;->P:Lv0/c0;

    invoke-virtual {v1}, Lv0/c0;->h()F

    move-result v1

    iput v2, p0, Ly2/t;->M:I

    iget-object v2, p0, Ly2/t;->N:LR/f0;

    invoke-virtual {v2, v1, p1, p0}, LR/f0;->A(FLjava/lang/Object;LD4/j;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/t;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/t;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/t;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
