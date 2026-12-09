.class public final LX2/D;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public N:I

.field public final synthetic O:LL2/j;

.field public final synthetic P:LX2/c;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Ljava/lang/Float;

.field public final synthetic T:F

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/D;->O:LL2/j;

    iput-object p2, p0, LX2/D;->P:LX2/c;

    iput-object p3, p0, LX2/D;->Q:Lv0/Y;

    iput-object p4, p0, LX2/D;->R:Lv0/Y;

    iput-object p5, p0, LX2/D;->S:Ljava/lang/Float;

    iput p6, p0, LX2/D;->T:F

    iput-object p7, p0, LX2/D;->U:Lv0/Y;

    iput-object p8, p0, LX2/D;->V:Lv0/Y;

    iput-object p9, p0, LX2/D;->W:Lv0/Y;

    iput-object p10, p0, LX2/D;->X:Lv0/Y;

    iput-object p11, p0, LX2/D;->Y:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p12}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 13

    new-instance p2, LX2/D;

    iget-object v10, p0, LX2/D;->X:Lv0/Y;

    iget-object v11, p0, LX2/D;->Y:Lv0/Y;

    iget-object v1, p0, LX2/D;->O:LL2/j;

    iget-object v2, p0, LX2/D;->P:LX2/c;

    iget-object v3, p0, LX2/D;->Q:Lv0/Y;

    iget-object v4, p0, LX2/D;->R:Lv0/Y;

    iget-object v5, p0, LX2/D;->S:Ljava/lang/Float;

    iget v6, p0, LX2/D;->T:F

    iget-object v7, p0, LX2/D;->U:Lv0/Y;

    iget-object v8, p0, LX2/D;->V:Lv0/Y;

    iget-object v9, p0, LX2/D;->W:Lv0/Y;

    move-object v0, p2

    move-object v12, p1

    invoke-direct/range {v0 .. v12}, LX2/D;-><init>(LL2/j;LX2/c;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/D;->N:I

    iget-object v2, p0, LX2/D;->Q:Lv0/Y;

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget v1, p0, LX2/D;->M:I

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v3, :cond_5

    const/4 p1, 0x5

    move v1, p1

    :goto_0
    iget-object p1, p0, LX2/D;->O:LL2/j;

    if-lez v1, :cond_4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget-object v6, p0, LX2/D;->R:Lv0/Y;

    invoke-interface {v6, v5}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {p1}, LL2/j;->d()V

    iput v1, p0, LX2/D;->M:I

    iput v3, p0, LX2/D;->N:I

    const-wide/16 v5, 0x3e8

    invoke-static {v5, v6, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, LL2/j;->f()V

    iget-object p1, p0, LX2/D;->U:Lv0/Y;

    new-instance v1, LX2/Y;

    new-instance v3, LV2/B0;

    iget-object v5, p0, LX2/D;->V:Lv0/Y;

    const/4 v6, 0x4

    invoke-direct {v3, p1, v5, v6}, LV2/B0;-><init>(Lv0/Y;Lv0/Y;I)V

    iget-object v6, p0, LX2/D;->S:Ljava/lang/Float;

    iget v7, p0, LX2/D;->T:F

    invoke-direct {v1, v6, v7, v3}, LX2/Y;-><init>(Ljava/lang/Float;FLK4/c;)V

    iget-object v3, p0, LX2/D;->P:LX2/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v3, LX2/c;->a:LX2/Y;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {p1, v6}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const-wide/16 v6, 0x0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v5, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, LX2/D;->W:Lv0/Y;

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v1, p0, LX2/D;->X:Lv0/Y;

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v3}, LX2/c;->a()V

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v2, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :cond_5
    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_7

    :goto_2
    iput v4, p0, LX2/D;->N:I

    const-wide/16 v1, 0x1f4

    invoke-static {v1, v2, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v1, p0, LX2/D;->Y:Lv0/Y;

    invoke-interface {v1, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_7
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/D;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/D;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/D;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
