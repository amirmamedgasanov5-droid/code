.class public final LP2/y;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:F

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public synthetic P:Ljava/lang/Object;

.field public final synthetic Q:Z

.field public final synthetic R:F

.field public final synthetic S:LL2/j;

.field public final synthetic T:I

.field public final synthetic U:Lv0/d0;


# direct methods
.method public constructor <init>(ZFLL2/j;ILv0/d0;LB4/d;)V
    .locals 0

    iput-boolean p1, p0, LP2/y;->Q:Z

    iput p2, p0, LP2/y;->R:F

    iput-object p3, p0, LP2/y;->S:LL2/j;

    iput p4, p0, LP2/y;->T:I

    iput-object p5, p0, LP2/y;->U:Lv0/d0;

    invoke-direct {p0, p6}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 8

    new-instance v7, LP2/y;

    iget v4, p0, LP2/y;->T:I

    iget-object v5, p0, LP2/y;->U:Lv0/d0;

    iget-boolean v1, p0, LP2/y;->Q:Z

    iget v2, p0, LP2/y;->R:F

    iget-object v3, p0, LP2/y;->S:LL2/j;

    move-object v0, v7

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, LP2/y;-><init>(ZFLL2/j;ILv0/d0;LB4/d;)V

    iput-object p2, v7, LP2/y;->P:Ljava/lang/Object;

    return-object v7
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    const/4 v1, 0x1

    iget-object v2, v0, LP2/y;->P:Ljava/lang/Object;

    check-cast v2, La1/F;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v0, LP2/y;->O:I

    sget-object v5, Lx4/n;->a:Lx4/n;

    const/4 v6, 0x0

    const/4 v7, 0x2

    iget-object v8, v0, LP2/y;->S:LL2/j;

    const/16 v9, 0x20

    iget v10, v0, LP2/y;->T:I

    iget-object v11, v0, LP2/y;->U:Lv0/d0;

    if-eqz v4, :cond_2

    if-eq v4, v1, :cond_1

    if-ne v4, v7, :cond_0

    iget v4, v0, LP2/y;->N:I

    iget v12, v0, LP2/y;->M:I

    iget v13, v0, LP2/y;->L:I

    iget v14, v0, LP2/y;->K:F

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v15, p1

    goto/16 :goto_4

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

    iput-object v2, v0, LP2/y;->P:Ljava/lang/Object;

    iput v1, v0, LP2/y;->O:I

    invoke-static {v2, v0, v7}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_3

    return-object v3

    :cond_3
    :goto_0
    check-cast v4, La1/r;

    iget-boolean v12, v0, LP2/y;->Q:Z

    if-eqz v12, :cond_4

    return-object v5

    :cond_4
    iget v12, v0, LP2/y;->R:F

    invoke-virtual {v2, v12}, La1/F;->o0(F)F

    move-result v12

    iget-wide v13, v4, La1/r;->c:J

    shr-long/2addr v13, v9

    long-to-int v4, v13

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    if-ge v10, v7, :cond_5

    move v4, v6

    goto :goto_1

    :cond_5
    div-float/2addr v4, v12

    add-int/lit8 v13, v10, -0x1

    int-to-float v14, v13

    mul-float/2addr v4, v14

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v4

    invoke-static {v4, v6, v13}, LO3/y3;->e(III)I

    move-result v4

    :goto_1
    sget v13, LP2/E;->c:I

    invoke-virtual {v11}, Lv0/d0;->h()I

    move-result v13

    if-ne v13, v4, :cond_6

    move v13, v1

    goto :goto_2

    :cond_6
    move v13, v6

    :goto_2
    if-nez v13, :cond_7

    invoke-virtual {v11, v4}, Lv0/d0;->i(I)V

    invoke-virtual {v8}, LL2/j;->d()V

    :cond_7
    move v14, v12

    move v12, v13

    move v13, v4

    move v4, v6

    :goto_3
    iput-object v2, v0, LP2/y;->P:Ljava/lang/Object;

    iput v14, v0, LP2/y;->K:F

    iput v13, v0, LP2/y;->L:I

    iput v12, v0, LP2/y;->M:I

    iput v4, v0, LP2/y;->N:I

    iput v7, v0, LP2/y;->O:I

    sget-object v15, La1/k;->J:La1/k;

    invoke-virtual {v2, v15, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v3, :cond_8

    return-object v3

    :cond_8
    :goto_4
    check-cast v15, La1/j;

    iget-object v15, v15, La1/j;->a:Ljava/lang/Object;

    invoke-static {v15}, Ly4/l;->q(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, La1/r;

    move-object/from16 p1, v2

    invoke-static {v15, v6}, La1/q;->h(La1/r;Z)J

    move-result-wide v1

    const-wide/16 v6, 0x0

    invoke-static {v1, v2, v6, v7}, LN0/b;->c(JJ)Z

    move-result v1

    if-nez v1, :cond_b

    iget-wide v1, v15, La1/r;->c:J

    shr-long/2addr v1, v9

    long-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const/4 v2, 0x2

    if-ge v10, v2, :cond_9

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    goto :goto_5

    :cond_9
    div-float/2addr v1, v14

    const/4 v6, 0x1

    add-int/lit8 v7, v10, -0x1

    int-to-float v2, v7

    mul-float/2addr v1, v2

    invoke-static {v1}, LM4/a;->f(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1, v2, v7}, LO3/y3;->e(III)I

    move-result v1

    :goto_5
    sget v7, LP2/E;->c:I

    invoke-virtual {v11}, Lv0/d0;->h()I

    move-result v7

    if-eq v1, v7, :cond_a

    invoke-virtual {v11, v1}, Lv0/d0;->i(I)V

    invoke-virtual {v8}, LL2/j;->d()V

    move v4, v6

    :cond_a
    invoke-virtual {v15}, La1/r;->a()V

    goto :goto_6

    :cond_b
    const/4 v2, 0x0

    const/4 v6, 0x1

    :goto_6
    iget-boolean v1, v15, La1/r;->d:Z

    if-nez v1, :cond_d

    if-eqz v12, :cond_c

    if-nez v4, :cond_c

    sget v1, LP2/E;->c:I

    const/4 v1, -0x1

    invoke-virtual {v11, v1}, Lv0/d0;->i(I)V

    :cond_c
    return-object v5

    :cond_d
    move v1, v6

    const/4 v7, 0x2

    move v6, v2

    move-object/from16 v2, p1

    goto :goto_3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LP2/y;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LP2/y;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LP2/y;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
