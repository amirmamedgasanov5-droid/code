.class public final LM2/m0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public synthetic N:F

.field public final synthetic O:[Z

.field public final synthetic P:LM2/c0;

.field public final synthetic Q:F

.field public final synthetic R:LR/c;

.field public final synthetic S:LP4/e;

.field public final synthetic T:[F

.field public final synthetic U:Lv0/Y;


# direct methods
.method public constructor <init>([ZLM2/c0;FLR/c;LP4/e;[FLv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LM2/m0;->O:[Z

    iput-object p2, p0, LM2/m0;->P:LM2/c0;

    iput p3, p0, LM2/m0;->Q:F

    iput-object p4, p0, LM2/m0;->R:LR/c;

    iput-object p5, p0, LM2/m0;->S:LP4/e;

    iput-object p6, p0, LM2/m0;->T:[F

    iput-object p7, p0, LM2/m0;->U:Lv0/Y;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p8}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    check-cast p1, LU4/w;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p1

    move-object v8, p3

    check-cast v8, LB4/d;

    new-instance p2, LM2/m0;

    iget-object v7, p0, LM2/m0;->U:Lv0/Y;

    iget-object v1, p0, LM2/m0;->O:[Z

    iget-object v2, p0, LM2/m0;->P:LM2/c0;

    iget v3, p0, LM2/m0;->Q:F

    iget-object v4, p0, LM2/m0;->R:LR/c;

    iget-object v5, p0, LM2/m0;->S:LP4/e;

    iget-object v6, p0, LM2/m0;->T:[F

    move-object v0, p2

    invoke-direct/range {v0 .. v8}, LM2/m0;-><init>([ZLM2/c0;FLR/c;LP4/e;[FLv0/Y;LB4/d;)V

    iput p1, p2, LM2/m0;->N:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LM2/m0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    iget v0, p0, LM2/m0;->N:F

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LM2/m0;->M:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LM2/m0;->O:[Z

    aput-boolean v4, p1, v4

    neg-float p1, v0

    iget v2, p0, LM2/m0;->Q:F

    div-float/2addr p1, v2

    iput v0, p0, LM2/m0;->N:F

    iput v3, p0, LM2/m0;->M:I

    iget-object v0, p0, LM2/m0;->P:LM2/c0;

    invoke-virtual {v0, p1, p0}, LM2/c0;->a(FLD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    sget p1, LM2/o0;->a:F

    iget-object p1, p0, LM2/m0;->U:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/c;

    iget-object v0, p0, LM2/m0;->R:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    iget-object v2, p0, LM2/m0;->S:LP4/e;

    invoke-static {v1, v2}, LO3/y3;->f(ILP4/b;)I

    move-result v1

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {p1, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget-object v0, p0, LM2/m0;->T:[F

    aput p1, v0, v4

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
