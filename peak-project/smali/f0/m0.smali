.class public final Lf0/m0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Ljava/lang/Object;

.field public N:I

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:J

.field public final synthetic Q:LW/i;


# direct methods
.method public constructor <init>(Lv0/Y;JLW/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/m0;->O:Lv0/Y;

    iput-wide p2, p0, Lf0/m0;->P:J

    iput-object p4, p0, Lf0/m0;->Q:LW/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, Lf0/m0;

    iget-wide v2, p0, Lf0/m0;->P:J

    iget-object v4, p0, Lf0/m0;->Q:LW/i;

    iget-object v1, p0, Lf0/m0;->O:Lv0/Y;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lf0/m0;-><init>(Lv0/Y;JLW/i;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/m0;->N:I

    iget-object v2, p0, Lf0/m0;->Q:LW/i;

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lf0/m0;->O:Lv0/Y;

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v0, p0, Lf0/m0;->M:Ljava/lang/Object;

    check-cast v0, LW/k;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, Lf0/m0;->M:Ljava/lang/Object;

    check-cast v1, Lv0/Y;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LW/k;

    if-eqz p1, :cond_4

    new-instance v1, LW/j;

    invoke-direct {v1, p1}, LW/j;-><init>(LW/k;)V

    if-eqz v2, :cond_3

    iput-object v5, p0, Lf0/m0;->M:Ljava/lang/Object;

    iput v4, p0, Lf0/m0;->N:I

    invoke-virtual {v2, v1, p0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v1, v5

    :goto_0
    const/4 p1, 0x0

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_4
    new-instance p1, LW/k;

    iget-wide v6, p0, Lf0/m0;->P:J

    invoke-direct {p1, v6, v7}, LW/k;-><init>(J)V

    if-eqz v2, :cond_6

    iput-object p1, p0, Lf0/m0;->M:Ljava/lang/Object;

    iput v3, p0, Lf0/m0;->N:I

    invoke-virtual {v2, p1, p0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, p1

    :goto_1
    move-object p1, v0

    :cond_6
    invoke-interface {v5, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/m0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/m0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/m0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
