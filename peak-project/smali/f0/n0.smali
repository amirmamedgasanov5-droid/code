.class public final Lf0/n0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lv0/Y;

.field public N:I

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Z

.field public final synthetic Q:LW/i;


# direct methods
.method public constructor <init>(Lv0/Y;ZLW/i;LB4/d;)V
    .locals 0

    iput-object p1, p0, Lf0/n0;->O:Lv0/Y;

    iput-boolean p2, p0, Lf0/n0;->P:Z

    iput-object p3, p0, Lf0/n0;->Q:LW/i;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, Lf0/n0;

    iget-boolean v0, p0, Lf0/n0;->P:Z

    iget-object v1, p0, Lf0/n0;->Q:LW/i;

    iget-object v2, p0, Lf0/n0;->O:Lv0/Y;

    invoke-direct {p2, v2, v0, v1, p1}, Lf0/n0;-><init>(Lv0/Y;ZLW/i;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, Lf0/n0;->N:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lf0/n0;->M:Lv0/Y;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, Lf0/n0;->O:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LW/k;

    if-eqz v1, :cond_5

    iget-boolean v3, p0, Lf0/n0;->P:Z

    if-eqz v3, :cond_2

    new-instance v3, LW/l;

    invoke-direct {v3, v1}, LW/l;-><init>(LW/k;)V

    goto :goto_0

    :cond_2
    new-instance v3, LW/j;

    invoke-direct {v3, v1}, LW/j;-><init>(LW/k;)V

    :goto_0
    iget-object v1, p0, Lf0/n0;->Q:LW/i;

    if-eqz v1, :cond_4

    iput-object p1, p0, Lf0/n0;->M:Lv0/Y;

    iput v2, p0, Lf0/n0;->N:I

    invoke-virtual {v1, v3, p0}, LW/i;->a(LW/h;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    return-object v0

    :cond_3
    move-object v0, p1

    :goto_1
    move-object p1, v0

    :cond_4
    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Lf0/n0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Lf0/n0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Lf0/n0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
