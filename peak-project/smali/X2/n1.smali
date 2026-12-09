.class public final LX2/n1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:Ljava/lang/Long;

.field public final synthetic O:LY2/i;


# direct methods
.method public constructor <init>(Ljava/lang/Long;LY2/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/n1;->N:Ljava/lang/Long;

    iput-object p2, p0, LX2/n1;->O:LY2/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance p2, LX2/n1;

    iget-object v0, p0, LX2/n1;->N:Ljava/lang/Long;

    iget-object v1, p0, LX2/n1;->O:LY2/i;

    invoke-direct {p2, v0, v1, p1}, LX2/n1;-><init>(Ljava/lang/Long;LY2/i;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/n1;->M:I

    iget-object v2, p0, LX2/n1;->N:Ljava/lang/Long;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    if-eqz v2, :cond_3

    iput v3, p0, LX2/n1;->M:I

    const-wide/16 v3, 0xfa0

    invoke-static {v3, v4, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object p1, p0, LX2/n1;->O:LY2/i;

    iget-object p1, p1, LY2/i;->f:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LY2/a;

    if-eqz v2, :cond_3

    iget-wide v2, v2, LY2/a;->d:J

    cmp-long v0, v2, v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/n1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/n1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/n1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
