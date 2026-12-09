.class public final LX2/y0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:LL2/j;

.field public final synthetic P:Lv0/Y;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/y0;->O:LL2/j;

    iput-object p2, p0, LX2/y0;->P:Lv0/Y;

    iput-object p3, p0, LX2/y0;->Q:Lv0/Y;

    iput-object p4, p0, LX2/y0;->R:Lv0/Y;

    invoke-direct {p0, p5}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LX2/y0;

    iget-object v3, p0, LX2/y0;->Q:Lv0/Y;

    iget-object v4, p0, LX2/y0;->R:Lv0/Y;

    iget-object v2, p0, LX2/y0;->P:Lv0/Y;

    iget-object v1, p0, LX2/y0;->O:LL2/j;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX2/y0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v6, LX2/y0;->N:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    iget-object v0, p0, LX2/y0;->N:Ljava/lang/Object;

    check-cast v0, La1/F;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, p0, LX2/y0;->M:I

    iget-object v3, p0, LX2/y0;->P:Lv0/Y;

    sget-object v4, La1/k;->I:La1/k;

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v5, :cond_0

    iget v2, p0, LX2/y0;->L:I

    iget-object v7, p0, LX2/y0;->K:La1/r;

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

    iput-object v0, p0, LX2/y0;->N:Ljava/lang/Object;

    iput v7, p0, LX2/y0;->M:I

    invoke-static {v0, v6, v4, p0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_3

    return-object v1

    :cond_3
    :goto_0
    check-cast p1, La1/r;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v2, p0, LX2/y0;->O:LL2/j;

    invoke-virtual {v2}, LL2/j;->b()V

    move v13, v7

    move-object v7, p1

    move p1, v13

    :cond_4
    iput-object v0, p0, LX2/y0;->N:Ljava/lang/Object;

    iput-object v7, p0, LX2/y0;->K:La1/r;

    iput p1, p0, LX2/y0;->L:I

    iput v5, p0, LX2/y0;->M:I

    invoke-virtual {v0, v4, p0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_5

    return-object v1

    :cond_5
    move-object v13, v2

    move v2, p1

    move-object p1, v13

    :goto_1
    check-cast p1, La1/j;

    iget-object p1, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, La1/r;

    iget-wide v9, v9, La1/r;->a:J

    iget-wide v11, v7, La1/r;->a:J

    invoke-static {v9, v10, v11, v12}, La1/q;->e(JJ)Z

    move-result v9

    if-eqz v9, :cond_6

    goto :goto_2

    :cond_7
    const/4 v8, 0x0

    :goto_2
    check-cast v8, La1/r;

    if-nez v8, :cond_8

    goto :goto_4

    :cond_8
    iget-wide v9, v7, La1/r;->c:J

    iget-wide v11, v8, La1/r;->c:J

    invoke-static {v11, v12, v9, v10}, LN0/b;->g(JJ)J

    move-result-wide v9

    invoke-static {v9, v10}, LN0/b;->d(J)F

    move-result p1

    invoke-virtual {v0}, La1/F;->M()Lh1/O0;

    move-result-object v9

    invoke-interface {v9}, Lh1/O0;->a()F

    move-result v9

    cmpl-float p1, p1, v9

    if-lez p1, :cond_9

    move p1, v6

    goto :goto_3

    :cond_9
    move p1, v2

    :goto_3
    iget-boolean v2, v8, La1/r;->d:Z

    if-nez v2, :cond_4

    move v2, p1

    :goto_4
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    if-eqz v2, :cond_a

    iget-object v0, p0, LX2/y0;->Q:Lv0/Y;

    invoke-interface {v0, p1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object p1, p0, LX2/y0;->R:Lv0/Y;

    invoke-interface {p1}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LK4/a;

    invoke-interface {p1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_a
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/y0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/y0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/y0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
