.class public final LV/G;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:Lkotlin/jvm/internal/r;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:LK4/c;

.field public final synthetic O:LP2/v;

.field public final synthetic P:LK4/a;

.field public final synthetic Q:LK4/a;


# direct methods
.method public constructor <init>(LK4/c;LP2/v;LK4/a;LK4/a;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/G;->N:LK4/c;

    iput-object p2, p0, LV/G;->O:LP2/v;

    iput-object p3, p0, LV/G;->P:LK4/a;

    iput-object p4, p0, LV/G;->Q:LK4/a;

    invoke-direct {p0, p5}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LV/G;

    iget-object v2, p0, LV/G;->O:LP2/v;

    iget-object v1, p0, LV/G;->N:LK4/c;

    iget-object v3, p0, LV/G;->P:LK4/a;

    iget-object v4, p0, LV/G;->Q:LK4/a;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LV/G;-><init>(LK4/c;LP2/v;LK4/a;LK4/a;LB4/d;)V

    iput-object p2, v6, LV/G;->M:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/G;->L:I

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v2, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    iget-object v1, p0, LV/G;->K:Lkotlin/jvm/internal/r;

    iget-object v2, p0, LV/G;->M:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    iget-object v1, p0, LV/G;->M:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/G;->M:Ljava/lang/Object;

    check-cast p1, La1/F;

    iput-object p1, p0, LV/G;->M:Ljava/lang/Object;

    iput v4, p0, LV/G;->L:I

    invoke-static {p1, p0, v2}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    return-object v0

    :cond_4
    move-object v11, v1

    move-object v1, p1

    move-object p1, v11

    :goto_0
    check-cast p1, La1/r;

    new-instance v10, Lkotlin/jvm/internal/r;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iget-wide v5, p1, La1/r;->a:J

    new-instance v8, LV/E;

    const/4 v4, 0x1

    invoke-direct {v8, v10, v4}, LV/E;-><init>(Lkotlin/jvm/internal/r;I)V

    iput-object v1, p0, LV/G;->M:Ljava/lang/Object;

    iput-object v10, p0, LV/G;->K:Lkotlin/jvm/internal/r;

    iput v2, p0, LV/G;->L:I

    iget v7, p1, La1/r;->i:I

    move-object v4, v1

    move-object v9, p0

    invoke-static/range {v4 .. v9}, LV/K;->d(La1/F;JILV/E;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    move-object v2, v1

    move-object v1, v10

    :goto_1
    check-cast p1, La1/r;

    if-eqz p1, :cond_8

    new-instance v4, LN0/b;

    iget-wide v5, p1, La1/r;->c:J

    invoke-direct {v4, v5, v6}, LN0/b;-><init>(J)V

    iget-object v5, p0, LV/G;->N:LK4/c;

    invoke-interface {v5, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, v1, Lkotlin/jvm/internal/r;->I:F

    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, v1}, Ljava/lang/Float;-><init>(F)V

    iget-object v1, p0, LV/G;->O:LP2/v;

    invoke-virtual {v1, p1, v4}, LP2/v;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, LE0/e;

    const/16 v5, 0xa

    invoke-direct {v4, v5, v1}, LE0/e;-><init>(ILjava/lang/Object;)V

    const/4 v1, 0x0

    iput-object v1, p0, LV/G;->M:Ljava/lang/Object;

    iput-object v1, p0, LV/G;->K:Lkotlin/jvm/internal/r;

    iput v3, p0, LV/G;->L:I

    iget-wide v5, p1, La1/r;->a:J

    invoke-static {v2, v5, v6, v4, p0}, LV/K;->k(La1/F;JLK4/c;LD4/a;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_6

    return-object v0

    :cond_6
    :goto_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_7

    iget-object p1, p0, LV/G;->P:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_3

    :cond_7
    iget-object p1, p0, LV/G;->Q:LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_8
    :goto_3
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/G;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/G;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/G;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
