.class public final LX2/b1;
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

.field public final synthetic R:LK4/a;

.field public final synthetic S:F

.field public final synthetic T:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FLL2/j;LK4/a;FLv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/b1;->O:LR/c;

    iput p2, p0, LX2/b1;->P:F

    iput-object p3, p0, LX2/b1;->Q:LL2/j;

    iput-object p4, p0, LX2/b1;->R:LK4/a;

    iput p5, p0, LX2/b1;->S:F

    iput-object p6, p0, LX2/b1;->T:Lv0/Y;

    const/4 p1, 0x3

    invoke-direct {p0, p1, p7}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    check-cast p1, LU4/w;

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    move-result p1

    move-object v7, p3

    check-cast v7, LB4/d;

    new-instance p2, LX2/b1;

    iget v5, p0, LX2/b1;->S:F

    iget-object v6, p0, LX2/b1;->T:Lv0/Y;

    iget-object v1, p0, LX2/b1;->O:LR/c;

    iget v2, p0, LX2/b1;->P:F

    iget-object v3, p0, LX2/b1;->Q:LL2/j;

    iget-object v4, p0, LX2/b1;->R:LK4/a;

    move-object v0, p2

    invoke-direct/range {v0 .. v7}, LX2/b1;-><init>(LR/c;FLL2/j;LK4/a;FLv0/Y;LB4/d;)V

    iput p1, p2, LX2/b1;->N:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LX2/b1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    iget v0, p0, LX2/b1;->N:F

    sget-object v7, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/b1;->M:I

    sget-object v8, Lx4/n;->a:Lx4/n;

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v1, p0, LX2/b1;->O:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    iget v5, p0, LX2/b1;->P:F

    cmpl-float v4, v4, v5

    const/4 v5, 0x4

    const/4 v6, 0x0

    iget-object v9, p0, LX2/b1;->Q:LL2/j;

    iget-object v10, p0, LX2/b1;->T:Lv0/Y;

    const/4 v11, 0x0

    if-gtz v4, :cond_9

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    const/high16 v12, 0x41400000    # 12.0f

    cmpl-float v4, v4, v12

    if-lez v4, :cond_3

    const/high16 v4, 0x44af0000    # 1400.0f

    cmpl-float v4, v0, v4

    if-lez v4, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget v4, p0, LX2/b1;->S:F

    neg-float v4, v4

    const/high16 v12, 0x40000000    # 2.0f

    div-float v12, v4, v12

    cmpg-float v1, v1, v12

    if-ltz v1, :cond_5

    const/high16 v1, -0x3b9f0000    # -900.0f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x0

    :cond_5
    :goto_0
    sget v1, LX2/r1;->b:I

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v3, v1, :cond_6

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v10, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v9}, LL2/j;->d()V

    :cond_6
    if-eqz v3, :cond_7

    move v6, v4

    :cond_7
    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v6}, Ljava/lang/Float;-><init>(F)V

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x43d20000    # 420.0f

    invoke-static {v3, v4, v11, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v3

    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, v0}, Ljava/lang/Float;-><init>(F)V

    iput v0, p0, LX2/b1;->N:F

    iput v2, p0, LX2/b1;->M:I

    const/4 v5, 0x0

    const/16 v6, 0x8

    iget-object v0, p0, LX2/b1;->O:LR/c;

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_8

    return-object v7

    :cond_8
    :goto_1
    return-object v8

    :cond_9
    :goto_2
    invoke-virtual {v9}, LL2/j;->f()V

    iget-object v1, p0, LX2/b1;->R:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    sget v1, LX2/r1;->b:I

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v10, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v6}, Ljava/lang/Float;-><init>(F)V

    const v2, 0x3f333333    # 0.7f

    const/high16 v4, 0x43be0000    # 380.0f

    invoke-static {v2, v4, v11, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, v0}, Ljava/lang/Float;-><init>(F)V

    iput v0, p0, LX2/b1;->N:F

    iput v3, p0, LX2/b1;->M:I

    const/4 v5, 0x0

    const/16 v6, 0x8

    iget-object v0, p0, LX2/b1;->O:LR/c;

    move-object v3, v4

    move-object v4, v5

    move-object v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_a

    return-object v7

    :cond_a
    :goto_3
    return-object v8
.end method
