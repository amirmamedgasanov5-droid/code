.class public final LL2/t;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public final synthetic N:I

.field public final synthetic O:J

.field public final synthetic P:LR/c;


# direct methods
.method public constructor <init>(IJLR/c;LB4/d;)V
    .locals 0

    iput p1, p0, LL2/t;->N:I

    iput-wide p2, p0, LL2/t;->O:J

    iput-object p4, p0, LL2/t;->P:LR/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 6

    new-instance p2, LL2/t;

    iget-wide v2, p0, LL2/t;->O:J

    iget-object v4, p0, LL2/t;->P:LR/c;

    iget v1, p0, LL2/t;->N:I

    move-object v0, p2

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LL2/t;-><init>(IJLR/c;LB4/d;)V

    return-object p2
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LL2/t;->M:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget p1, p0, LL2/t;->N:I

    if-gez p1, :cond_3

    const/4 p1, 0x0

    :cond_3
    int-to-long v4, p1

    iget-wide v6, p0, LL2/t;->O:J

    mul-long/2addr v4, v6

    iput v3, p0, LL2/t;->M:I

    invoke-static {v4, v5, p0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_4

    return-object v0

    :cond_4
    :goto_0
    new-instance v4, Ljava/lang/Float;

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-direct {v4, p1}, Ljava/lang/Float;-><init>(F)V

    const p1, 0x3f59999a    # 0.85f

    const/4 v1, 0x0

    const/high16 v3, 0x43820000    # 260.0f

    const/4 v5, 0x4

    invoke-static {p1, v3, v1, v5}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v5

    iput v2, p0, LL2/t;->M:I

    const/4 v7, 0x0

    const/16 v9, 0xc

    iget-object v3, p0, LL2/t;->P:LR/c;

    const/4 v6, 0x0

    move-object v8, p0

    invoke-static/range {v3 .. v9}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_5

    return-object v0

    :cond_5
    :goto_1
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LL2/t;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LL2/t;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LL2/t;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
