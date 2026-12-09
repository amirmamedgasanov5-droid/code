.class public final LX2/M;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LL2/j;

.field public final synthetic O:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/M;->N:LL2/j;

    iput-object p2, p0, LX2/M;->O:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LX2/M;

    iget-object v0, p0, LX2/M;->O:Lv0/Y;

    iget-object v1, p0, LX2/M;->N:LL2/j;

    invoke-direct {p2, v1, v0, p1}, LX2/M;-><init>(LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/M;->M:I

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

    iput v3, p0, LX2/M;->M:I

    const-wide/16 v3, 0x17c

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p1, p0, LX2/M;->N:LL2/j;

    invoke-virtual {p1}, LL2/j;->d()V

    sget-object p1, LX2/P;->a:Lv0/B;

    iget-object p1, p0, LX2/M;->O:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    iput v2, p0, LX2/M;->M:I

    const-wide/16 v3, 0x41

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/M;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/M;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/M;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
