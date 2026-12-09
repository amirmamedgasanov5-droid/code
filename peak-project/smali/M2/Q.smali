.class public final LM2/Q;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:F

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FLv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/Q;->N:LR/c;

    iput p2, p0, LM2/Q;->O:F

    iput-object p3, p0, LM2/Q;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LM2/Q;

    iget v0, p0, LM2/Q;->O:F

    iget-object v1, p0, LM2/Q;->P:Lv0/Y;

    iget-object v2, p0, LM2/Q;->N:LR/c;

    invoke-direct {p2, v2, v0, v1, p1}, LM2/Q;-><init>(LR/c;FLv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const/4 v0, 0x1

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LM2/Q;->M:I

    if-eqz v2, :cond_1

    if-ne v2, v0, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    new-instance p1, LM2/z;

    iget-object v2, p0, LM2/Q;->N:LR/c;

    iget v3, p0, LM2/Q;->O:F

    invoke-direct {p1, v2, v3, v0}, LM2/z;-><init>(LR/c;FI)V

    invoke-static {p1}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object p1

    new-instance v2, LM2/P;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, LD4/j;-><init>(ILB4/d;)V

    iput v0, p0, LM2/Q;->M:I

    invoke-static {p1, v2, p0}, LX4/F;->g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    sget-object p1, LM2/a0;->b:LR/i0;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v0, p0, LM2/Q;->P:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/Q;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/Q;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/Q;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
