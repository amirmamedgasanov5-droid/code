.class public final LX2/k0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:F

.field public final synthetic P:F

.field public final synthetic Q:Ljava/lang/Float;

.field public final synthetic R:LL2/j;

.field public final synthetic S:LK4/c;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/k0;->N:LR/c;

    iput p2, p0, LX2/k0;->O:F

    iput p3, p0, LX2/k0;->P:F

    iput-object p4, p0, LX2/k0;->Q:Ljava/lang/Float;

    iput-object p5, p0, LX2/k0;->R:LL2/j;

    iput-object p6, p0, LX2/k0;->S:LK4/c;

    iput-object p7, p0, LX2/k0;->T:Lv0/Y;

    iput-object p8, p0, LX2/k0;->U:Lv0/Y;

    iput-object p9, p0, LX2/k0;->V:Lv0/Y;

    iput-object p10, p0, LX2/k0;->W:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 12

    new-instance p2, LX2/k0;

    iget-object v10, p0, LX2/k0;->W:Lv0/Y;

    iget-object v7, p0, LX2/k0;->T:Lv0/Y;

    iget-object v8, p0, LX2/k0;->U:Lv0/Y;

    iget-object v1, p0, LX2/k0;->N:LR/c;

    iget v2, p0, LX2/k0;->O:F

    iget v3, p0, LX2/k0;->P:F

    iget-object v4, p0, LX2/k0;->Q:Ljava/lang/Float;

    iget-object v5, p0, LX2/k0;->R:LL2/j;

    iget-object v6, p0, LX2/k0;->S:LK4/c;

    iget-object v9, p0, LX2/k0;->V:Lv0/Y;

    move-object v0, p2

    move-object v11, p1

    invoke-direct/range {v0 .. v11}, LX2/k0;-><init>(LR/c;FFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LX2/k0;->M:I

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

    iput v2, p0, LX2/k0;->M:I

    iget-object v11, p0, LX2/k0;->W:Lv0/Y;

    iget-object v1, p0, LX2/k0;->N:LR/c;

    iget v2, p0, LX2/k0;->O:F

    iget v3, p0, LX2/k0;->P:F

    const/high16 v4, 0x3f800000    # 1.0f

    iget-object v5, p0, LX2/k0;->Q:Ljava/lang/Float;

    iget-object v6, p0, LX2/k0;->R:LL2/j;

    iget-object v7, p0, LX2/k0;->S:LK4/c;

    iget-object v8, p0, LX2/k0;->T:Lv0/Y;

    iget-object v9, p0, LX2/k0;->U:Lv0/Y;

    iget-object v10, p0, LX2/k0;->V:Lv0/Y;

    move-object v12, p0

    invoke-static/range {v1 .. v12}, LX2/s0;->d(LR/c;FFFLjava/lang/Float;LL2/j;LK4/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LD4/c;)Ljava/lang/Object;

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

    invoke-virtual {p0, p2, p1}, LX2/k0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/k0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/k0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
