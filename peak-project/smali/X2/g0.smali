.class public final LX2/g0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:F

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FLv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/g0;->N:LR/c;

    iput p2, p0, LX2/g0;->O:F

    iput-object p3, p0, LX2/g0;->P:Lv0/Y;

    iput-object p4, p0, LX2/g0;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LX2/g0;

    iget-object v1, p0, LX2/g0;->N:LR/c;

    iget v2, p0, LX2/g0;->O:F

    iget-object v3, p0, LX2/g0;->P:Lv0/Y;

    iget-object v4, p0, LX2/g0;->Q:Lv0/Y;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX2/g0;-><init>(LR/c;FLv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/g0;->M:I

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, p0, LX2/g0;->O:F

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

    sget p1, LX2/s0;->a:F

    iget-object p1, p0, LX2/g0;->P:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, LX2/g0;->N:LR/c;

    invoke-virtual {p1}, LR/c;->f()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    div-float v5, v4, v3

    sub-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v6, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v6

    if-lez v1, :cond_3

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v5}, Ljava/lang/Float;-><init>(F)V

    iput v2, p0, LX2/g0;->M:I

    invoke-virtual {p1, p0, v1}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    div-float/2addr v4, v3

    invoke-static {v4}, LM4/a;->f(F)I

    move-result p1

    sget v0, LX2/s0;->a:F

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, LX2/g0;->Q:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/g0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/g0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/g0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
