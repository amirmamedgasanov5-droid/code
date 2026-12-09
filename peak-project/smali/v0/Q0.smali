.class public final Lv0/Q0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LB4/i;

.field public final synthetic P:LX4/N;


# direct methods
.method public constructor <init>(LB4/i;LX4/N;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lv0/Q0;->O:LB4/i;

    iput-object p2, p0, Lv0/Q0;->P:LX4/N;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, Lv0/Q0;

    iget-object v1, p0, Lv0/Q0;->O:LB4/i;

    iget-object v2, p0, Lv0/Q0;->P:LX4/N;

    invoke-direct {v0, v1, v2, p1}, Lv0/Q0;-><init>(LB4/i;LX4/N;LB4/d;)V

    iput-object p2, v0, Lv0/Q0;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lv0/Q0;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lv0/Q0;->N:Ljava/lang/Object;

    check-cast p1, Lv0/n0;

    sget-object v1, LB4/j;->I:LB4/j;

    iget-object v4, p0, Lv0/Q0;->O:LB4/i;

    invoke-static {v4, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v5, p0, Lv0/Q0;->P:LX4/N;

    if-eqz v1, :cond_3

    new-instance v1, Lv0/O0;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lv0/O0;-><init>(Lv0/n0;I)V

    iput v3, p0, Lv0/Q0;->M:I

    invoke-interface {v5, v1, p0}, LX4/e;->c(LX4/f;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_3
    new-instance v1, Lv0/P0;

    const/4 v3, 0x0

    invoke-direct {v1, v5, p1, v3}, Lv0/P0;-><init>(LX4/N;Lv0/n0;LB4/d;)V

    iput v2, p0, Lv0/Q0;->M:I

    invoke-static {v4, v1, p0}, LU4/y;->y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lv0/n0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lv0/Q0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lv0/Q0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lv0/Q0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
