.class public final Ly2/s;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ly2/i;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/c0;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(Ly2/i;Lv0/Y;Lv0/c0;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ly2/s;->O:Ly2/i;

    iput-object p2, p0, Ly2/s;->P:Lv0/Y;

    iput-object p3, p0, Ly2/s;->Q:Lv0/c0;

    iput-object p4, p0, Ly2/s;->R:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, Ly2/s;

    iget-object v1, p0, Ly2/s;->O:Ly2/i;

    iget-object v2, p0, Ly2/s;->P:Lv0/Y;

    iget-object v3, p0, Ly2/s;->Q:Lv0/c0;

    iget-object v4, p0, Ly2/s;->R:Lv0/Y;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Ly2/s;-><init>(Ly2/i;Lv0/Y;Lv0/c0;Lv0/Y;LB4/d;)V

    iput-object p2, v6, Ly2/s;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Ly2/s;->M:I

    iget-object v2, p0, Ly2/s;->O:Ly2/i;

    iget-object v3, p0, Ly2/s;->P:Lv0/Y;

    iget-object v4, p0, Ly2/s;->R:Lv0/Y;

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v5, :cond_0

    iget-object v0, p0, Ly2/s;->N:Ljava/lang/Object;

    check-cast v0, Lx2/k;

    :try_start_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Ly2/s;->N:Ljava/lang/Object;

    check-cast p1, LX4/e;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v6, p0, Ly2/s;->Q:Lv0/c0;

    if-le v1, v5, :cond_2

    const/4 v1, 0x0

    invoke-virtual {v6, v1}, Lv0/c0;->i(F)V

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-static {v1}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/k;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2, v1}, Ly2/i;->g(Lx2/k;)V

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/List;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    add-int/lit8 v8, v8, -0x2

    invoke-interface {v7, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lx2/k;

    invoke-virtual {v2, v7}, Ly2/i;->g(Lx2/k;)V

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    :try_start_1
    new-instance v7, LM2/f0;

    invoke-direct {v7, v3, v4, v6}, LM2/f0;-><init>(Lv0/Y;Lv0/Y;Lv0/c0;)V

    iput-object v1, p0, Ly2/s;->N:Ljava/lang/Object;

    iput v5, p0, Ly2/s;->M:I

    invoke-interface {p1, v7, p0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v0, v1

    :goto_1
    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v5, :cond_4

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    const/4 p1, 0x0

    invoke-virtual {v2, v0, p1}, Ly2/i;->e(Lx2/k;Z)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v5, :cond_4

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_4
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LX4/e;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/s;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/s;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/s;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
