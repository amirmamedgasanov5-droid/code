.class public final LT2/o;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/f;


# instance fields
.field public M:I

.field public synthetic N:F

.field public final synthetic O:LR/c;

.field public final synthetic P:LL2/j;

.field public final synthetic Q:LK4/a;

.field public final synthetic R:Lv0/d0;


# direct methods
.method public constructor <init>(LR/c;LL2/j;LK4/a;Lv0/d0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LT2/o;->O:LR/c;

    iput-object p2, p0, LT2/o;->P:LL2/j;

    iput-object p3, p0, LT2/o;->Q:LK4/a;

    iput-object p4, p0, LT2/o;->R:Lv0/d0;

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

    new-instance p2, LT2/o;

    iget-object v3, p0, LT2/o;->Q:LK4/a;

    iget-object v4, p0, LT2/o;->R:Lv0/d0;

    iget-object v1, p0, LT2/o;->O:LR/c;

    iget-object v2, p0, LT2/o;->P:LL2/j;

    move-object v0, p2

    invoke-direct/range {v0 .. v5}, LT2/o;-><init>(LR/c;LL2/j;LK4/a;Lv0/d0;LB4/d;)V

    iput p1, p2, LT2/o;->N:F

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {p2, p1}, LT2/o;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget v0, p0, LT2/o;->N:F

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LT2/o;->M:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const/high16 p1, 0x44610000    # 900.0f

    cmpl-float p1, v0, p1

    if-gtz p1, :cond_3

    sget p1, LT2/s;->c:I

    iget-object p1, p0, LT2/o;->R:Lv0/d0;

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, LT2/o;->O:LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    invoke-virtual {p1}, Lv0/d0;->h()I

    move-result p1

    int-to-float p1, p1

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr p1, v4

    cmpl-float p1, v2, p1

    if-lez p1, :cond_2

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/lang/Float;

    const/4 p1, 0x0

    invoke-direct {v5, p1}, Ljava/lang/Float;-><init>(F)V

    const p1, 0x3f4ccccd    # 0.8f

    const/4 v2, 0x0

    const/high16 v4, 0x43d20000    # 420.0f

    const/4 v6, 0x4

    invoke-static {p1, v4, v2, v6}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    iput v0, p0, LT2/o;->N:F

    iput v3, p0, LT2/o;->M:I

    const/4 v8, 0x0

    const/16 v10, 0xc

    iget-object v4, p0, LT2/o;->O:LR/c;

    const/4 v7, 0x0

    move-object v9, p0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_3
    :goto_0
    iget-object p1, p0, LT2/o;->P:LL2/j;

    invoke-virtual {p1}, LL2/j;->b()V

    iget-object p1, p0, LT2/o;->Q:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_4
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
