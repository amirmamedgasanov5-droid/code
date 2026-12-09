.class public final LM2/h0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:I

.field public final synthetic O:LP4/e;

.field public final synthetic P:LR/c;

.field public final synthetic Q:[F


# direct methods
.method public constructor <init>(ILP4/e;LR/c;[FLB4/d;)V
    .locals 0

    iput p1, p0, LM2/h0;->N:I

    iput-object p2, p0, LM2/h0;->O:LP4/e;

    iput-object p3, p0, LM2/h0;->P:LR/c;

    iput-object p4, p0, LM2/h0;->Q:[F

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LM2/h0;

    iget-object v3, p0, LM2/h0;->P:LR/c;

    iget-object v4, p0, LM2/h0;->Q:[F

    iget v1, p0, LM2/h0;->N:I

    iget-object v2, p0, LM2/h0;->O:LP4/e;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LM2/h0;-><init>(ILP4/e;LR/c;[FLB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LM2/h0;->M:I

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

    iget p1, p0, LM2/h0;->N:I

    iget-object v1, p0, LM2/h0;->O:LP4/e;

    invoke-static {p1, v1}, LO3/y3;->f(ILP4/b;)I

    move-result p1

    iget-object v1, p0, LM2/h0;->P:LR/c;

    invoke-virtual {v1}, LR/c;->f()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, LM2/h0;->Q:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    cmpg-float v3, v3, v4

    if-nez v3, :cond_2

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    invoke-static {v3}, LM4/a;->f(F)I

    move-result v3

    if-eq v3, p1, :cond_2

    int-to-float p1, p1

    new-instance v3, Ljava/lang/Float;

    invoke-direct {v3, p1}, Ljava/lang/Float;-><init>(F)V

    iput v2, p0, LM2/h0;->M:I

    invoke-virtual {v1, p0, v3}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, LM2/h0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/h0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/h0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
