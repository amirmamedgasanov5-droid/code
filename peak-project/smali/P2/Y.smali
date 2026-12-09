.class public final LP2/Y;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:LU4/o0;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LL2/j;

.field public final synthetic O:LU4/w;

.field public final synthetic P:LR/c;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LP2/Y;->N:LL2/j;

    iput-object p2, p0, LP2/Y;->O:LU4/w;

    iput-object p3, p0, LP2/Y;->P:LR/c;

    iput-object p4, p0, LP2/Y;->Q:Lv0/Y;

    iput-object p5, p0, LP2/Y;->R:Lv0/Y;

    invoke-direct {p0, p6}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, LP2/Y;

    iget-object v5, p0, LP2/Y;->R:Lv0/Y;

    iget-object v2, p0, LP2/Y;->O:LU4/w;

    iget-object v3, p0, LP2/Y;->P:LR/c;

    iget-object v1, p0, LP2/Y;->N:LL2/j;

    iget-object v4, p0, LP2/Y;->Q:Lv0/Y;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LP2/Y;-><init>(LL2/j;LU4/w;LR/c;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v7, LP2/Y;->M:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    iget-object v0, p0, LP2/Y;->M:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LP2/Y;->L:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, p0, LP2/Y;->O:LU4/w;

    const/4 v5, 0x2

    const/4 v6, 0x3

    const/4 v7, 0x0

    iget-object v8, p0, LP2/Y;->Q:Lv0/Y;

    iget-object v9, p0, LP2/Y;->P:LR/c;

    const/4 v10, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v10, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v6, :cond_0

    iget-object v0, p0, LP2/Y;->K:LU4/o0;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v0, p0, LP2/Y;->M:Ljava/lang/Object;

    iput v10, p0, LP2/Y;->L:I

    invoke-static {v0, p0, v5}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    new-instance p1, LP2/W;

    invoke-direct {p1, v7}, LD4/i;-><init>(LB4/d;)V

    iput-object v0, p0, LP2/Y;->M:Ljava/lang/Object;

    iput v5, p0, LP2/Y;->L:I

    const-wide/16 v10, 0x96

    invoke-virtual {v0, v10, v11, p1, p0}, La1/F;->O(JLK4/e;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_1
    check-cast p1, La1/r;

    if-eqz p1, :cond_6

    return-object v3

    :cond_6
    sget p1, LP2/i0;->d:I

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v8, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LP2/Y;->N:LL2/j;

    invoke-virtual {p1}, LL2/j;->b()V

    new-instance v2, LP2/X;

    iget-object v5, p0, LP2/Y;->R:Lv0/Y;

    invoke-direct {v2, v9, p1, v5, v7}, LP2/X;-><init>(LR/c;LL2/j;Lv0/Y;LB4/d;)V

    invoke-static {v4, v7, v7, v2, v6}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p1

    iput-object v7, p0, LP2/Y;->M:Ljava/lang/Object;

    iput-object p1, p0, LP2/Y;->K:LU4/o0;

    iput v6, p0, LP2/Y;->L:I

    sget-object v2, La1/k;->J:La1/k;

    invoke-static {v0, v2, p0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_7

    return-object v1

    :cond_7
    move-object v0, p1

    :goto_2
    invoke-virtual {v9}, LR/c;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_8

    invoke-interface {v0, v7}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    new-instance p1, LP2/V;

    invoke-direct {p1, v9, v7}, LP2/V;-><init>(LR/c;LB4/d;)V

    invoke-static {v4, v7, v7, p1, v6}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    :cond_8
    sget p1, LP2/i0;->d:I

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v8, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LP2/Y;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LP2/Y;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LP2/Y;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
