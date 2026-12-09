.class public final LS2/j;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:I

.field public synthetic L:Ljava/lang/Object;

.field public final synthetic M:Lv0/Y;

.field public final synthetic N:Lv0/Y;


# direct methods
.method public constructor <init>(Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LS2/j;->M:Lv0/Y;

    iput-object p2, p0, LS2/j;->N:Lv0/Y;

    invoke-direct {p0, p3}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 3

    new-instance v0, LS2/j;

    iget-object v1, p0, LS2/j;->M:Lv0/Y;

    iget-object v2, p0, LS2/j;->N:Lv0/Y;

    invoke-direct {v0, v1, v2, p1}, LS2/j;-><init>(Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v0, LS2/j;->L:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    iget-object v0, p0, LS2/j;->L:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LS2/j;->K:I

    iget-object v3, p0, LS2/j;->N:Lv0/Y;

    iget-object v4, p0, LS2/j;->M:Lv0/Y;

    const/16 v5, 0x20

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v6, :cond_0

    invoke-static {p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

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

    iput-object v0, p0, LS2/j;->L:Ljava/lang/Object;

    iput v7, p0, LS2/j;->K:I

    const/4 p1, 0x3

    invoke-static {v0, p0, p1}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LS2/b;

    if-eqz v2, :cond_4

    iget-wide v7, p1, La1/r;->c:J

    shr-long/2addr v7, v5

    long-to-int p1, v7

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    div-float/2addr p1, v7

    iput p1, v2, LS2/b;->c:F

    :cond_4
    :goto_1
    iput-object v0, p0, LS2/j;->L:Ljava/lang/Object;

    iput v6, p0, LS2/j;->K:I

    sget-object p1, La1/k;->J:La1/k;

    invoke-virtual {v0, p1, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_5

    return-object v1

    :cond_5
    :goto_2
    check-cast p1, La1/j;

    iget-object v2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, La1/r;

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, LS2/b;

    if-eqz v8, :cond_6

    iget-wide v9, v7, La1/r;->c:J

    shr-long/2addr v9, v5

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->floatValue()F

    move-result v10

    div-float/2addr v9, v10

    iput v9, v8, LS2/b;->c:F

    :cond_6
    invoke-virtual {v7}, La1/r;->a()V

    goto :goto_3

    :cond_7
    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    if-eqz p1, :cond_8

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_4

    :cond_8
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    iget-boolean v2, v2, La1/r;->d:Z

    if-eqz v2, :cond_9

    goto :goto_1

    :cond_a
    :goto_4
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LS2/j;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LS2/j;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LS2/j;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
