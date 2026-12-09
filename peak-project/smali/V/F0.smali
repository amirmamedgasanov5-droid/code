.class public final LV/F0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LV/X0;

.field public final synthetic P:J

.field public final synthetic Q:Lkotlin/jvm/internal/r;


# direct methods
.method public constructor <init>(LV/X0;JLkotlin/jvm/internal/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/F0;->O:LV/X0;

    iput-wide p2, p0, LV/F0;->P:J

    iput-object p4, p0, LV/F0;->Q:Lkotlin/jvm/internal/r;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LV/F0;

    iget-wide v2, p0, LV/F0;->P:J

    iget-object v4, p0, LV/F0;->Q:Lkotlin/jvm/internal/r;

    iget-object v1, p0, LV/F0;->O:LV/X0;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LV/F0;-><init>(LV/X0;JLkotlin/jvm/internal/r;LB4/d;)V

    iput-object p2, v6, LV/F0;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/F0;->M:I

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

    iget-object p1, p0, LV/F0;->N:Ljava/lang/Object;

    check-cast p1, LV/U0;

    iget-object v1, p0, LV/F0;->O:LV/X0;

    iget-wide v3, p0, LV/F0;->P:J

    invoke-virtual {v1, v3, v4}, LV/X0;->g(J)F

    move-result v6

    new-instance v8, LP2/v;

    iget-object v3, p0, LV/F0;->Q:Lkotlin/jvm/internal/r;

    const/4 v4, 0x3

    invoke-direct {v8, v3, v1, p1, v4}, LP2/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v2, p0, LV/F0;->M:I

    const/4 v7, 0x0

    const/16 v10, 0xc

    const/4 v5, 0x0

    move-object v9, p0

    invoke-static/range {v5 .. v10}, LR/d;->d(FFLR/D0;LK4/e;LD4/j;I)Ljava/lang/Object;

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

    check-cast p1, LV/U0;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/F0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/F0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/F0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
