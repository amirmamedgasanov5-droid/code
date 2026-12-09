.class public final LR/H;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:Lkotlin/jvm/internal/r;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:LR/I;


# direct methods
.method public constructor <init>(Lv0/Y;LR/I;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR/H;->P:Lv0/Y;

    iput-object p2, p0, LR/H;->Q:LR/I;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LR/H;

    iget-object v1, p0, LR/H;->P:Lv0/Y;

    iget-object v2, p0, LR/H;->Q:LR/I;

    invoke-direct {v0, v1, v2, p1}, LR/H;-><init>(Lv0/Y;LR/I;LB4/d;)V

    iput-object p2, v0, LR/H;->O:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/H;->N:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, LR/H;->M:Lkotlin/jvm/internal/r;

    iget-object v4, p0, LR/H;->O:Ljava/lang/Object;

    check-cast v4, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v4

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LR/H;->M:Lkotlin/jvm/internal/r;

    iget-object v4, p0, LR/H;->O:Ljava/lang/Object;

    check-cast v4, LU4/w;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p1, v4

    goto :goto_1

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/H;->O:Ljava/lang/Object;

    check-cast p1, LU4/w;

    new-instance v1, Lkotlin/jvm/internal/r;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v1, Lkotlin/jvm/internal/r;->I:F

    :cond_3
    :goto_0
    new-instance v4, LI2/k;

    iget-object v5, p0, LR/H;->P:Lv0/Y;

    iget-object v6, p0, LR/H;->Q:LR/I;

    invoke-direct {v4, v5, v6, v1, p1}, LI2/k;-><init>(Lv0/Y;LR/I;Lkotlin/jvm/internal/r;LU4/w;)V

    iput-object p1, p0, LR/H;->O:Ljava/lang/Object;

    iput-object v1, p0, LR/H;->M:Lkotlin/jvm/internal/r;

    iput v2, p0, LR/H;->N:I

    invoke-interface {p0}, LB4/d;->q()LB4/i;

    move-result-object v5

    sget-object v6, Lh1/w0;->I:Lh1/w0;

    invoke-interface {v5, v6}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v5

    if-nez v5, :cond_5

    invoke-interface {p0}, LB4/d;->q()LB4/i;

    move-result-object v5

    invoke-static {v5}, Lv0/b;->p(LB4/i;)Lv0/V;

    move-result-object v5

    invoke-interface {v5, v4, p0}, Lv0/V;->x(LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    iget v4, v1, Lkotlin/jvm/internal/r;->I:F

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-nez v4, :cond_3

    new-instance v4, LA2/e;

    const/4 v5, 0x6

    invoke-direct {v4, v5, p1}, LA2/e;-><init>(ILjava/lang/Object;)V

    invoke-static {v4}, Lv0/b;->z(LK4/a;)LX4/l;

    move-result-object v4

    new-instance v5, LR/G;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v6}, LD4/j;-><init>(ILB4/d;)V

    iput-object p1, p0, LR/H;->O:Ljava/lang/Object;

    iput-object v1, p0, LR/H;->M:Lkotlin/jvm/internal/r;

    iput v3, p0, LR/H;->N:I

    invoke-static {v4, v5, p0}, LX4/F;->g(LX4/e;LK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    return-object v0

    :cond_5
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/H;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/H;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/H;->h(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, LC4/a;->I:LC4/a;

    return-object p1
.end method
