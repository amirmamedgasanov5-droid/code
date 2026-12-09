.class public final LV/V0;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:J

.field public N:I

.field public synthetic O:J

.field public final synthetic P:LV/X0;


# direct methods
.method public constructor <init>(LV/X0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/V0;->P:LV/X0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/V0;

    iget-object v1, p0, LV/V0;->P:LV/X0;

    invoke-direct {v0, v1, p1}, LV/V0;-><init>(LV/X0;LB4/d;)V

    check-cast p2, LD1/q;

    iget-wide p1, p2, LD1/q;->a:J

    iput-wide p1, v0, LV/V0;->O:J

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v6, LC4/a;->I:LC4/a;

    iget v0, p0, LV/V0;->N:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    iget-object v4, p0, LV/V0;->P:LV/X0;

    if-eqz v0, :cond_3

    if-eq v0, v3, :cond_2

    if-eq v0, v2, :cond_1

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, LV/V0;->M:J

    iget-wide v2, p0, LV/V0;->O:J

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-wide v9, v0

    move-object v0, p1

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-wide v2, p0, LV/V0;->M:J

    iget-wide v7, p0, LV/V0;->O:J

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v0, p1

    goto :goto_1

    :cond_2
    iget-wide v7, p0, LV/V0;->O:J

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v0, p1

    goto :goto_0

    :cond_3
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-wide v7, p0, LV/V0;->O:J

    iget-object v0, v4, LV/X0;->f:LZ0/d;

    iput-wide v7, p0, LV/V0;->O:J

    iput v3, p0, LV/V0;->N:I

    invoke-virtual {v0, v7, v8, p0}, LZ0/d;->b(JLD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_4

    return-object v6

    :cond_4
    :goto_0
    check-cast v0, LD1/q;

    iget-wide v9, v0, LD1/q;->a:J

    invoke-static {v7, v8, v9, v10}, LD1/q;->d(JJ)J

    move-result-wide v9

    iput-wide v7, p0, LV/V0;->O:J

    iput-wide v9, p0, LV/V0;->M:J

    iput v2, p0, LV/V0;->N:I

    invoke-virtual {v4, v9, v10, p0}, LV/X0;->a(JLD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_5

    return-object v6

    :cond_5
    move-wide v2, v9

    :goto_1
    check-cast v0, LD1/q;

    iget-wide v9, v0, LD1/q;->a:J

    iget-object v0, v4, LV/X0;->f:LZ0/d;

    invoke-static {v2, v3, v9, v10}, LD1/q;->d(JJ)J

    move-result-wide v2

    iput-wide v7, p0, LV/V0;->O:J

    iput-wide v9, p0, LV/V0;->M:J

    iput v1, p0, LV/V0;->N:I

    move-wide v1, v2

    move-wide v3, v9

    move-object v5, p0

    invoke-virtual/range {v0 .. v5}, LZ0/d;->a(JJLD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v6, :cond_6

    return-object v6

    :cond_6
    move-wide v2, v7

    :goto_2
    check-cast v0, LD1/q;

    iget-wide v0, v0, LD1/q;->a:J

    invoke-static {v9, v10, v0, v1}, LD1/q;->d(JJ)J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, LD1/q;->d(JJ)J

    move-result-wide v0

    new-instance v2, LD1/q;

    invoke-direct {v2, v0, v1}, LD1/q;-><init>(J)V

    return-object v2
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    check-cast p1, LD1/q;

    iget-wide v0, p1, LD1/q;->a:J

    check-cast p2, LB4/d;

    new-instance p1, LV/V0;

    iget-object v2, p0, LV/V0;->P:LV/X0;

    invoke-direct {p1, v2, p2}, LV/V0;-><init>(LV/X0;LB4/d;)V

    iput-wide v0, p1, LV/V0;->O:J

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/V0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
