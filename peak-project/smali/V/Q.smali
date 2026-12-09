.class public final LV/Q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/u;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:Lkotlin/jvm/internal/u;

.field public final synthetic Q:LV/T;


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/u;LV/T;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/Q;->P:Lkotlin/jvm/internal/u;

    iput-object p2, p0, LV/Q;->Q:LV/T;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LV/Q;

    iget-object v1, p0, LV/Q;->P:Lkotlin/jvm/internal/u;

    iget-object v2, p0, LV/Q;->Q:LV/T;

    invoke-direct {v0, v1, v2, p1}, LV/Q;-><init>(Lkotlin/jvm/internal/u;LV/T;LB4/d;)V

    iput-object p2, v0, LV/Q;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/Q;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, LV/Q;->M:Lkotlin/jvm/internal/u;

    iget-object v3, p0, LV/Q;->O:Ljava/lang/Object;

    check-cast v3, LK4/c;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/Q;->O:Ljava/lang/Object;

    check-cast p1, LK4/c;

    move-object v3, p1

    :goto_0
    iget-object v1, p0, LV/Q;->P:Lkotlin/jvm/internal/u;

    iget-object p1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    instance-of v4, p1, LV/v;

    if-nez v4, :cond_6

    instance-of v4, p1, LV/s;

    if-nez v4, :cond_6

    instance-of v4, p1, LV/t;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    check-cast p1, LV/t;

    goto :goto_1

    :cond_2
    move-object p1, v5

    :goto_1
    if-eqz p1, :cond_3

    invoke-interface {v3, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    iget-object p1, p0, LV/Q;->Q:LV/T;

    iget-object p1, p1, LV/T;->c0:LW4/c;

    if-eqz p1, :cond_5

    iput-object v3, p0, LV/Q;->O:Ljava/lang/Object;

    iput-object v1, p0, LV/Q;->M:Lkotlin/jvm/internal/u;

    iput v2, p0, LV/Q;->N:I

    invoke-virtual {p1, p0}, LW4/c;->o(LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_2
    move-object v5, p1

    check-cast v5, LV/w;

    :cond_5
    iput-object v5, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    goto :goto_0

    :cond_6
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LK4/c;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/Q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/Q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/Q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
