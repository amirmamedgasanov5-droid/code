.class public final Ly2/v;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LR/f0;

.field public final synthetic P:Lx2/k;

.field public final synthetic Q:LR/x0;


# direct methods
.method public constructor <init>(LR/f0;Lx2/k;LR/x0;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ly2/v;->O:LR/f0;

    iput-object p2, p0, Ly2/v;->P:Lx2/k;

    iput-object p3, p0, Ly2/v;->Q:LR/x0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 4

    new-instance v0, Ly2/v;

    iget-object v1, p0, Ly2/v;->P:Lx2/k;

    iget-object v2, p0, Ly2/v;->Q:LR/x0;

    iget-object v3, p0, Ly2/v;->O:LR/f0;

    invoke-direct {v0, v3, v1, v2, p1}, Ly2/v;-><init>(LR/f0;Lx2/k;LR/x0;LB4/d;)V

    iput-object p2, v0, Ly2/v;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 15

    move-object v6, p0

    sget-object v7, LC4/a;->I:LC4/a;

    iget v0, v6, Ly2/v;->M:I

    sget-object v8, Lx4/n;->a:Lx4/n;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v0, v6, Ly2/v;->N:Ljava/lang/Object;

    check-cast v0, LU4/w;

    iget-object v3, v6, Ly2/v;->O:LR/f0;

    iget-object v4, v3, LR/f0;->K:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v4

    iget-object v14, v6, Ly2/v;->P:Lx2/k;

    invoke-static {v4, v14}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iput v2, v6, Ly2/v;->M:I

    iget-object v13, v3, LR/f0;->M:LR/x0;

    if-nez v13, :cond_4

    :cond_3
    move-object v0, v8

    goto :goto_1

    :cond_4
    new-instance v0, LR/X;

    const/4 v11, 0x0

    const/4 v10, 0x0

    move-object v9, v0

    move-object v12, v3

    invoke-direct/range {v9 .. v14}, LR/X;-><init>(LB4/d;LR/z;LR/f0;LR/x0;Ljava/lang/Object;)V

    iget-object v1, v3, LR/f0;->S:LR/Q;

    invoke-static {v1, v0, p0}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_3

    :goto_1
    if-ne v0, v7, :cond_6

    return-object v7

    :cond_5
    iget-object v2, v6, Ly2/v;->Q:LR/x0;

    iget-object v2, v2, LR/x0;->l:Lv0/E;

    invoke-virtual {v2}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    const v2, 0xf4240

    int-to-long v9, v2

    div-long/2addr v4, v9

    iget-object v2, v3, LR/f0;->P:Lv0/c0;

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v9

    invoke-virtual {v2}, Lv0/c0;->h()F

    move-result v2

    long-to-float v4, v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v10, 0x0

    invoke-static {v2, v10, v5, v4}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    new-instance v4, Lh1/L;

    const/4 v5, 0x1

    invoke-direct {v4, v0, v3, v14, v5}, Lh1/L;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v1, v6, Ly2/v;->M:I

    const/4 v1, 0x0

    const/4 v5, 0x4

    move v0, v9

    move-object v3, v4

    move-object v4, p0

    invoke-static/range {v0 .. v5}, LR/d;->d(FFLR/D0;LK4/e;LD4/j;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v7, :cond_6

    return-object v7

    :cond_6
    :goto_2
    return-object v8
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ly2/v;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ly2/v;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ly2/v;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
