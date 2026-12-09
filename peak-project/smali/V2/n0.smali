.class public final LV2/n0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:LU4/w;

.field public final synthetic P:LK4/a;


# direct methods
.method public constructor <init>(LR/c;LU4/w;LK4/a;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/n0;->N:LR/c;

    iput-object p2, p0, LV2/n0;->O:LU4/w;

    iput-object p3, p0, LV2/n0;->P:LK4/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV2/n0;

    iget-object v0, p0, LV2/n0;->O:LU4/w;

    iget-object v1, p0, LV2/n0;->P:LK4/a;

    iget-object v2, p0, LV2/n0;->N:LR/c;

    invoke-direct {p2, v2, v0, v1, p1}, LV2/n0;-><init>(LR/c;LU4/w;LK4/a;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/n0;->M:I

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

    iget-object p1, p0, LV2/n0;->N:LR/c;

    invoke-virtual {p1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/high16 v3, 0x3e800000    # 0.25f

    cmpl-float v1, v1, v3

    const/4 v3, 0x0

    if-lez v1, :cond_2

    sget v0, LV2/r0;->d:I

    new-instance v0, LV2/q0;

    iget-object v1, p0, LV2/n0;->P:LK4/a;

    invoke-direct {v0, p1, v1, v3}, LV2/q0;-><init>(LR/c;LK4/a;LB4/d;)V

    const/4 p1, 0x3

    iget-object v1, p0, LV2/n0;->O:LU4/w;

    invoke-static {v1, v3, v3, v0, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_0

    :cond_2
    new-instance v5, Ljava/lang/Float;

    const/4 p1, 0x0

    invoke-direct {v5, p1}, Ljava/lang/Float;-><init>(F)V

    const/4 p1, 0x4

    const v1, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-static {v1, v4, v3, p1}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v6

    iput v2, p0, LV2/n0;->M:I

    const/4 v8, 0x0

    const/16 v10, 0xc

    iget-object v4, p0, LV2/n0;->N:LR/c;

    const/4 v7, 0x0

    move-object v9, p0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/n0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/n0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/n0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
