.class public final LM2/D;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:I

.field public final synthetic O:LR/c;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;


# direct methods
.method public constructor <init>(ILR/c;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput p1, p0, LM2/D;->N:I

    iput-object p2, p0, LM2/D;->O:LR/c;

    iput-object p3, p0, LM2/D;->P:Lv0/Y;

    iput-object p4, p0, LM2/D;->Q:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LM2/D;

    iget-object v3, p0, LM2/D;->P:Lv0/Y;

    iget-object v4, p0, LM2/D;->Q:Lv0/Y;

    iget v1, p0, LM2/D;->N:I

    iget-object v2, p0, LM2/D;->O:LR/c;

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LM2/D;-><init>(ILR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LM2/D;->M:I

    const/4 v2, 0x1

    iget-object v3, p0, LM2/D;->Q:Lv0/Y;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LM2/D;->P:Lv0/Y;

    sget-object v1, LM2/I;->a:LR/i0;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_5

    iget p1, p0, LM2/D;->N:I

    int-to-float p1, p1

    const/high16 v1, 0x42c00000    # 96.0f

    mul-float/2addr p1, v1

    iget-object v1, p0, LM2/D;->O:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    sub-float/2addr v4, p1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-gtz v4, :cond_3

    invoke-virtual {v1}, LR/c;->e()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2

    goto :goto_0

    :cond_2
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    :goto_0
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v4}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v4, LM2/C;

    const/4 v5, 0x0

    invoke-direct {v4, v1, p1, v3, v5}, LM2/C;-><init>(LR/c;FLv0/Y;LB4/d;)V

    iput v2, p0, LM2/D;->M:I

    invoke-static {v4, p0}, LU4/y;->e(LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p1, LM2/I;->a:LR/i0;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    :goto_2
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LM2/D;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LM2/D;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LM2/D;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
