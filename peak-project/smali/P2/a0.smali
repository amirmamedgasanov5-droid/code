.class public final LP2/a0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public synthetic N:F

.field public final synthetic O:LR/c;

.field public final synthetic P:F

.field public final synthetic Q:LL2/j;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FLL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LP2/a0;->O:LR/c;

    iput p2, p0, LP2/a0;->P:F

    iput-object p3, p0, LP2/a0;->Q:LL2/j;

    iput-object p4, p0, LP2/a0;->R:Lv0/Y;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    check-cast p1, LU4/w;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p1

    move-object v5, p3

    check-cast v5, LB4/d;

    new-instance p2, LP2/a0;

    iget-object v3, p0, LP2/a0;->Q:LL2/j;

    iget-object v4, p0, LP2/a0;->R:Lv0/Y;

    iget-object v1, p0, LP2/a0;->O:LR/c;

    iget v2, p0, LP2/a0;->P:F

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, LP2/a0;-><init>(LR/c;FLL2/j;Lv0/Y;LB4/d;)V

    iput p1, p2, LP2/a0;->N:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LP2/a0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LP2/a0;->N:F

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LP2/a0;->M:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LP2/a0;->O:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    iget v2, p0, LP2/a0;->P:F

    neg-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float v4, v2, v4

    cmpg-float p1, p1, v4

    if-ltz p1, :cond_3

    const/high16 p1, -0x3b9f0000    # -900.0f

    cmpg-float p1, v0, p1

    if-gez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    move p1, v3

    :goto_1
    sget v4, LP2/i0;->d:I

    iget-object v4, p0, LP2/a0;->R:Lv0/Y;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eq p1, v5, :cond_4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v4, v5}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v4, p0, LP2/a0;->Q:LL2/j;

    invoke-virtual {v4}, LL2/j;->d()V

    :cond_4
    if-eqz p1, :cond_5

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    new-instance v5, Ljava/lang/Float;

    invoke-direct {v5, v2}, Ljava/lang/Float;-><init>(F)V

    const p1, 0x3f4ccccd    # 0.8f

    const/4 v2, 0x0

    const/high16 v4, 0x43d20000    # 420.0f

    const/4 v6, 0x4

    invoke-static {p1, v4, v2, v6}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v0}, Ljava/lang/Float;-><init>(F)V

    iput v0, p0, LP2/a0;->N:F

    iput v3, p0, LP2/a0;->M:I

    const/4 v8, 0x0

    const/16 v10, 0x8

    iget-object v4, p0, LP2/a0;->O:LR/c;

    move-object v9, p0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
