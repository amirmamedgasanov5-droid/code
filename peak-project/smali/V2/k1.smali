.class public final LV2/k1;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:LR/c;

.field public final synthetic O:LL2/j;

.field public final synthetic P:Lv0/Y;


# direct methods
.method public constructor <init>(LR/c;LL2/j;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV2/k1;->N:LR/c;

    iput-object p2, p0, LV2/k1;->O:LL2/j;

    iput-object p3, p0, LV2/k1;->P:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance p2, LV2/k1;

    iget-object v0, p0, LV2/k1;->P:Lv0/Y;

    iget-object v1, p0, LV2/k1;->N:LR/c;

    iget-object v2, p0, LV2/k1;->O:LL2/j;

    invoke-direct {p2, v1, v2, v0, p1}, LV2/k1;-><init>(LR/c;LL2/j;Lv0/Y;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV2/k1;->M:I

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
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lk/A;->a(Ljava/lang/Object;F)Ljava/lang/Float;

    move-result-object v4

    sget-object p1, LR/y;->b:LD/c;

    const/16 v1, 0x384

    const/4 v3, 0x0

    const/4 v5, 0x2

    invoke-static {v1, v3, p1, v5}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v5

    iput v2, p0, LV2/k1;->M:I

    const/4 v7, 0x0

    const/16 v9, 0xc

    iget-object v3, p0, LV2/k1;->N:LR/c;

    const/4 v6, 0x0

    move-object v8, p0

    invoke-static/range {v3 .. v9}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, LV2/k1;->O:LL2/j;

    invoke-virtual {p1}, LL2/j;->f()V

    sget p1, LV2/s1;->d:I

    iget-object p1, p0, LV2/k1;->P:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV2/k1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV2/k1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV2/k1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
