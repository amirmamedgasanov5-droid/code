.class public final LT2/H;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:I

.field public synthetic M:Ljava/lang/Object;

.field public final synthetic N:Z

.field public final synthetic O:LK4/a;

.field public final synthetic P:LL2/j;

.field public final synthetic Q:I

.field public final synthetic R:Lv0/d0;


# direct methods
.method public constructor <init>(ZLK4/a;LL2/j;ILv0/d0;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LT2/H;->N:Z

    iput-object p2, p0, LT2/H;->O:LK4/a;

    iput-object p3, p0, LT2/H;->P:LL2/j;

    iput p4, p0, LT2/H;->Q:I

    iput-object p5, p0, LT2/H;->R:Lv0/d0;

    invoke-direct {p0, p6}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, LT2/H;

    iget v4, p0, LT2/H;->Q:I

    iget-object v5, p0, LT2/H;->R:Lv0/d0;

    iget-boolean v1, p0, LT2/H;->N:Z

    iget-object v2, p0, LT2/H;->O:LK4/a;

    iget-object v3, p0, LT2/H;->P:LL2/j;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LT2/H;-><init>(ZLK4/a;LL2/j;ILv0/d0;LB4/d;)V

    iput-object p2, v7, LT2/H;->M:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iget-object v2, v0, LT2/H;->M:Ljava/lang/Object;

    check-cast v2, La1/F;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v0, LT2/H;->L:I

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/16 v8, 0x20

    iget-object v9, v0, LT2/H;->P:LL2/j;

    iget v10, v0, LT2/H;->Q:I

    iget-object v11, v0, LT2/H;->R:Lv0/d0;

    if-eqz v4, :cond_2

    if-eq v4, v1, :cond_1

    if-ne v4, v6, :cond_0

    iget-object v4, v0, LT2/H;->K:La1/r;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v12, p1

    goto :goto_2

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iput-object v2, v0, LT2/H;->M:Ljava/lang/Object;

    iput v1, v0, LT2/H;->L:I

    invoke-static {v2, v0, v6}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_3

    return-object v3

    :cond_3
    :goto_0
    check-cast v4, La1/r;

    iget-boolean v12, v0, LT2/H;->N:Z

    if-eqz v12, :cond_4

    return-object v5

    :cond_4
    iget-wide v12, v4, La1/r;->c:J

    shr-long/2addr v12, v8

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    iget-object v13, v2, La1/F;->N:La1/H;

    iget-wide v13, v13, La1/H;->g0:J

    shr-long/2addr v13, v8

    long-to-int v13, v13

    int-to-float v13, v13

    div-float/2addr v12, v13

    add-int/lit8 v13, v10, -0x1

    int-to-float v14, v13

    mul-float/2addr v12, v14

    invoke-static {v12}, LM4/a;->f(F)I

    move-result v12

    invoke-static {v12, v7, v13}, LO3/y3;->e(III)I

    move-result v12

    sget-object v13, LT2/J;->a:Ljava/util/Set;

    invoke-virtual {v11, v12}, Lv0/d0;->i(I)V

    iget-object v12, v0, LT2/H;->O:LK4/a;

    invoke-interface {v12}, LK4/a;->invoke()Ljava/lang/Object;

    invoke-virtual {v9}, LL2/j;->d()V

    :goto_1
    iput-object v2, v0, LT2/H;->M:Ljava/lang/Object;

    iput-object v4, v0, LT2/H;->K:La1/r;

    iput v6, v0, LT2/H;->L:I

    sget-object v12, La1/k;->J:La1/k;

    invoke-virtual {v2, v12, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_5

    return-object v3

    :cond_5
    :goto_2
    check-cast v12, La1/j;

    iget-object v12, v12, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, La1/r;

    iget-wide v14, v14, La1/r;->a:J

    move-object/from16 p1, v2

    iget-wide v1, v4, La1/r;->a:J

    invoke-static {v14, v15, v1, v2}, La1/q;->e(JJ)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_4

    :cond_6
    move-object/from16 v2, p1

    const/4 v1, 0x1

    goto :goto_3

    :cond_7
    move-object/from16 p1, v2

    const/4 v13, 0x0

    :goto_4
    check-cast v13, La1/r;

    if-nez v13, :cond_8

    goto/16 :goto_6

    :cond_8
    invoke-virtual {v13}, La1/r;->b()Z

    move-result v1

    if-nez v1, :cond_d

    iget-boolean v1, v13, La1/r;->d:Z

    if-nez v1, :cond_9

    goto :goto_6

    :cond_9
    invoke-static {v13, v7}, La1/q;->h(La1/r;Z)J

    move-result-wide v1

    const-wide/16 v14, 0x0

    invoke-static {v1, v2, v14, v15}, LN0/b;->c(JJ)Z

    move-result v1

    if-nez v1, :cond_b

    iget-wide v1, v13, La1/r;->c:J

    shr-long v14, v1, v8

    long-to-int v12, v14

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    move-object/from16 v14, p1

    iget-object v15, v14, La1/F;->N:La1/H;

    iget-wide v6, v15, La1/H;->g0:J

    shr-long/2addr v6, v8

    long-to-int v6, v6

    int-to-float v6, v6

    div-float/2addr v12, v6

    const/4 v6, 0x1

    add-int/lit8 v7, v10, -0x1

    int-to-float v15, v7

    mul-float/2addr v12, v15

    invoke-static {v12}, LM4/a;->f(F)I

    move-result v12

    const/4 v15, 0x0

    invoke-static {v12, v15, v7}, LO3/y3;->e(III)I

    move-result v7

    sget-object v12, LT2/J;->a:Ljava/util/Set;

    invoke-virtual {v11}, Lv0/d0;->h()I

    move-result v12

    if-eq v7, v12, :cond_a

    invoke-virtual {v11, v7}, Lv0/d0;->i(I)V

    invoke-virtual {v9}, LL2/j;->d()V

    :cond_a
    iget-wide v6, v13, La1/r;->g:J

    invoke-static {v1, v2, v6, v7}, LN0/b;->g(JJ)J

    move-result-wide v1

    shr-long v6, v1, v8

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    const-wide v16, 0xffffffffL

    and-long v1, v1, v16

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v1, v6, v1

    if-ltz v1, :cond_c

    invoke-virtual {v13}, La1/r;->a()V

    goto :goto_5

    :cond_b
    move-object/from16 v14, p1

    move v15, v7

    :cond_c
    :goto_5
    move-object v2, v14

    move v7, v15

    const/4 v1, 0x1

    const/4 v6, 0x2

    goto/16 :goto_1

    :cond_d
    :goto_6
    sget-object v1, LT2/J;->a:Ljava/util/Set;

    const/4 v1, -0x1

    invoke-virtual {v11, v1}, Lv0/d0;->i(I)V

    return-object v5
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LT2/H;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LT2/H;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LT2/H;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
