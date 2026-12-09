.class public final LV/Z0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:J

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:La1/r;


# direct methods
.method public constructor <init>(La1/r;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/Z0;->N:La1/r;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, LV/Z0;

    iget-object v1, p0, LV/Z0;->N:La1/r;

    invoke-direct {v0, v1, p1}, LV/Z0;-><init>(La1/r;LB4/d;)V

    iput-object p2, v0, LV/Z0;->M:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    sget-object v0, LC4/a;->I:LC4/a;

    iget v1, p0, LV/Z0;->L:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-wide v3, p0, LV/Z0;->K:J

    iget-object v1, p0, LV/Z0;->M:Ljava/lang/Object;

    check-cast v1, La1/F;

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p1, p0, LV/Z0;->M:Ljava/lang/Object;

    check-cast p1, La1/F;

    iget-object v1, p0, LV/Z0;->N:La1/r;

    invoke-virtual {p1}, La1/F;->M()Lh1/O0;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/16 v3, 0x28

    iget-wide v5, v1, La1/r;->b:J

    add-long/2addr v3, v5

    move-object v1, p1

    :cond_2
    iput-object v1, p0, LV/Z0;->M:Ljava/lang/Object;

    iput-wide v3, p0, LV/Z0;->K:J

    iput v2, p0, LV/Z0;->L:I

    const/4 p1, 0x3

    invoke-static {v1, p0, p1}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    iget-wide v5, p1, La1/r;->b:J

    cmp-long v5, v5, v3

    if-ltz v5, :cond_2

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/Z0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/Z0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/Z0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
