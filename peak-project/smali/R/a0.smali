.class public final LR/a0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:Ljava/lang/Object;

.field public final synthetic Q:LR/f0;

.field public final synthetic R:LR/x0;

.field public final synthetic S:F


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V
    .locals 0

    iput-object p1, p0, LR/a0;->O:Ljava/lang/Object;

    iput-object p2, p0, LR/a0;->P:Ljava/lang/Object;

    iput-object p3, p0, LR/a0;->Q:LR/f0;

    iput-object p4, p0, LR/a0;->R:LR/x0;

    iput p5, p0, LR/a0;->S:F

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, LR/a0;

    iget-object v4, p0, LR/a0;->R:LR/x0;

    iget v5, p0, LR/a0;->S:F

    iget-object v1, p0, LR/a0;->O:Ljava/lang/Object;

    iget-object v2, p0, LR/a0;->P:Ljava/lang/Object;

    iget-object v3, p0, LR/a0;->Q:LR/f0;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LR/a0;-><init>(Ljava/lang/Object;Ljava/lang/Object;LR/f0;LR/x0;FLB4/d;)V

    iput-object p2, v7, LR/a0;->N:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LR/a0;->M:I

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    iget-object v4, p0, LR/a0;->Q:LR/f0;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LR/a0;->N:Ljava/lang/Object;

    check-cast p1, LU4/w;

    iget-object v1, p0, LR/a0;->O:Ljava/lang/Object;

    iget-object v5, p0, LR/a0;->P:Ljava/lang/Object;

    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_2

    invoke-static {v4}, LR/f0;->t(LR/f0;)V

    goto :goto_0

    :cond_2
    iput-object v7, v4, LR/f0;->V:LR/V;

    iget-object v6, v4, LR/f0;->K:Lv0/g0;

    invoke-virtual {v6}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    return-object v2

    :cond_3
    :goto_0
    invoke-static {v1, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    iget v6, p0, LR/a0;->S:F

    if-nez v5, :cond_4

    iget-object v5, p0, LR/a0;->R:LR/x0;

    invoke-virtual {v5, v1}, LR/x0;->p(Ljava/lang/Object;)V

    const-wide/16 v8, 0x0

    invoke-virtual {v5, v8, v9}, LR/x0;->n(J)V

    iget-object v8, v4, LR/f0;->J:Lv0/g0;

    invoke-virtual {v8, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, LR/x0;->j(F)V

    :cond_4
    invoke-virtual {v4, v6}, LR/f0;->C(F)V

    iget-object v1, v4, LR/f0;->U:LO/H;

    invoke-virtual {v1}, LO/H;->h()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, LR/Z;

    invoke-direct {v1, v4, v7}, LR/Z;-><init>(LR/f0;LB4/d;)V

    const/4 v5, 0x3

    invoke-static {p1, v7, v7, v1, v5}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_1

    :cond_5
    const-wide/high16 v5, -0x8000000000000000L

    iput-wide v5, v4, LR/f0;->T:J

    :goto_1
    iput v3, p0, LR/a0;->M:I

    invoke-static {v4, p0}, LR/f0;->w(LR/f0;LD4/c;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    invoke-virtual {v4}, LR/f0;->B()V

    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR/a0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR/a0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR/a0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
