.class public final LX2/w0;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public M:J

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LL2/j;

.field public final synthetic Q:Lv0/Y;

.field public final synthetic R:Lv0/Y;

.field public final synthetic S:Lv0/Y;


# direct methods
.method public constructor <init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/w0;->P:LL2/j;

    iput-object p2, p0, LX2/w0;->Q:Lv0/Y;

    iput-object p3, p0, LX2/w0;->R:Lv0/Y;

    iput-object p4, p0, LX2/w0;->S:Lv0/Y;

    invoke-direct {p0, p5}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 7

    new-instance v6, LX2/w0;

    iget-object v3, p0, LX2/w0;->R:Lv0/Y;

    iget-object v4, p0, LX2/w0;->S:Lv0/Y;

    iget-object v2, p0, LX2/w0;->Q:Lv0/Y;

    iget-object v1, p0, LX2/w0;->P:LL2/j;

    move-object v0, v6

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, LX2/w0;-><init>(LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;LB4/d;)V

    iput-object p2, v6, LX2/w0;->O:Ljava/lang/Object;

    return-object v6
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, LX2/w0;->O:Ljava/lang/Object;

    check-cast v1, La1/F;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v0, LX2/w0;->N:I

    iget-object v4, v0, LX2/w0;->Q:Lv0/Y;

    sget-object v5, La1/k;->I:La1/k;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v3, :cond_2

    if-eq v3, v8, :cond_1

    if-ne v3, v6, :cond_0

    iget-wide v8, v0, LX2/w0;->M:J

    iget v3, v0, LX2/w0;->L:I

    iget-object v10, v0, LX2/w0;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v11, p1

    move-wide v15, v8

    move v8, v3

    move-object v3, v10

    move-wide v9, v15

    goto :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v3, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v1, v0, LX2/w0;->O:Ljava/lang/Object;

    iput v8, v0, LX2/w0;->N:I

    invoke-static {v1, v7, v5, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v2, :cond_3

    return-object v2

    :cond_3
    :goto_0
    check-cast v3, La1/r;

    sget-object v9, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v9}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v9, v0, LX2/w0;->P:LL2/j;

    invoke-virtual {v9}, LL2/j;->b()V

    iget-wide v9, v3, La1/r;->c:J

    :goto_1
    iput-object v1, v0, LX2/w0;->O:Ljava/lang/Object;

    iput-object v3, v0, LX2/w0;->K:La1/r;

    iput v8, v0, LX2/w0;->L:I

    iput-wide v9, v0, LX2/w0;->M:J

    iput v6, v0, LX2/w0;->N:I

    invoke-virtual {v1, v5, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v2, :cond_4

    return-object v2

    :cond_4
    :goto_2
    check-cast v11, La1/j;

    iget-object v11, v11, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, La1/r;

    iget-wide v13, v13, La1/r;->a:J

    iget-wide v6, v3, La1/r;->a:J

    invoke-static {v13, v14, v6, v7}, La1/q;->e(JJ)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_4

    :cond_5
    const/4 v6, 0x2

    const/4 v7, 0x0

    goto :goto_3

    :cond_6
    const/4 v12, 0x0

    :goto_4
    check-cast v12, La1/r;

    if-nez v12, :cond_7

    goto :goto_5

    :cond_7
    iget-wide v6, v3, La1/r;->c:J

    iget-wide v9, v12, La1/r;->c:J

    invoke-static {v9, v10, v6, v7}, LN0/b;->g(JJ)J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/b;->d(J)F

    move-result v6

    invoke-virtual {v1}, La1/F;->M()Lh1/O0;

    move-result-object v7

    invoke-interface {v7}, Lh1/O0;->a()F

    move-result v7

    cmpl-float v6, v6, v7

    if-lez v6, :cond_8

    const/4 v8, 0x0

    :cond_8
    iget-boolean v6, v12, La1/r;->d:Z

    if-nez v6, :cond_b

    :goto_5
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v4, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    if-eqz v8, :cond_a

    iget-object v3, v0, LX2/w0;->R:Lv0/Y;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-nez v4, :cond_9

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_6

    :cond_9
    const/16 v4, 0x20

    shr-long v5, v9, v4

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    iget-object v1, v1, La1/F;->N:La1/H;

    iget-wide v6, v1, La1/H;->g0:J

    shr-long/2addr v6, v4

    long-to-int v1, v6

    int-to-float v1, v1

    div-float/2addr v5, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v5, v1

    float-to-int v1, v5

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v1, v7, v6}, LO3/y3;->e(III)I

    move-result v1

    invoke-interface {v3, v2}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-object v2, v0, LX2/w0;->S:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LK4/c;

    new-instance v3, Ljava/lang/Integer;

    invoke-direct {v3, v1}, Ljava/lang/Integer;-><init>(I)V

    invoke-interface {v2, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    :goto_6
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :cond_b
    const/4 v6, 0x2

    const/4 v7, 0x0

    goto/16 :goto_1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/w0;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/w0;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/w0;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
