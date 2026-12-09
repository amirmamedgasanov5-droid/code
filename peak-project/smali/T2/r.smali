.class public final LT2/r;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:LU4/o0;

.field public N:I

.field public synthetic O:LV/y0;

.field public final synthetic P:LU4/w;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LU4/w;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT2/r;->P:LU4/w;

    iput-object p2, p0, LT2/r;->Q:Lv0/Y;

    iput-object p3, p0, LT2/r;->R:Lv0/Y;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, LV/y0;

    check-cast p2, LN0/b;

    iget-wide v0, p2, LN0/b;->a:J

    check-cast p3, LB4/d;

    new-instance p2, LT2/r;

    iget-object v0, p0, LT2/r;->R:Lv0/Y;

    iget-object v1, p0, LT2/r;->Q:Lv0/Y;

    iget-object v2, p0, LT2/r;->P:LU4/w;

    invoke-direct {p2, v2, v1, v0, p3}, LT2/r;-><init>(LU4/w;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p1, p2, LT2/r;->O:LV/y0;

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LT2/r;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LT2/r;->O:LV/y0;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LT2/r;->N:I

    iget-object v3, p0, LT2/r;->Q:Lv0/Y;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    iget-object v0, p0, LT2/r;->M:LU4/o0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    sget p1, LT2/s;->c:I

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LT2/r;->R:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    new-instance v2, LT2/q;

    invoke-direct {v2, p1, v4}, LT2/q;-><init>(Lv0/Y;LB4/d;)V

    const/4 p1, 0x3

    iget-object v6, p0, LT2/r;->P:LU4/w;

    invoke-static {v6, v4, v4, v2, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    iput-object v4, p0, LT2/r;->O:LV/y0;

    iput-object p1, p0, LT2/r;->M:LU4/o0;

    iput v5, p0, LT2/r;->N:I

    invoke-virtual {v0, p0}, LV/y0;->y(LD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_2

    return-object v1

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-interface {v0, v4}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    sget p1, LT2/s;->c:I

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
