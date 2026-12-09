.class public final Ln0/a;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:La1/r;

.field public L:La1/k;

.field public M:I

.field public synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ln0/b;


# direct methods
.method public constructor <init>(Ln0/b;LB4/d;)V
    .locals 0

    iput-object p1, p0, Ln0/a;->O:Ln0/b;

    invoke-direct {p0, p2}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 2

    new-instance v0, Ln0/a;

    iget-object v1, p0, Ln0/a;->O:Ln0/b;

    invoke-direct {v0, v1, p1}, Ln0/a;-><init>(Ln0/b;LB4/d;)V

    iput-object p2, v0, Ln0/a;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, Ln0/a;->M:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    sget-object v4, La1/k;->I:La1/k;

    const/4 v5, 0x1

    iget-object v6, v0, Ln0/a;->O:Ln0/b;

    const/4 v7, 0x3

    const/4 v8, 0x2

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v8, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v2, v0, Ln0/a;->K:La1/r;

    iget-object v5, v0, Ln0/a;->N:Ljava/lang/Object;

    check-cast v5, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    move v8, v7

    const/4 v7, 0x0

    goto/16 :goto_16

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    iget-object v2, v0, Ln0/a;->L:La1/k;

    iget-object v11, v0, Ln0/a;->K:La1/r;

    iget-object v12, v0, Ln0/a;->N:Ljava/lang/Object;

    check-cast v12, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    goto/16 :goto_6

    :cond_2
    iget-object v2, v0, Ln0/a;->N:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v11, p1

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, Ln0/a;->N:Ljava/lang/Object;

    check-cast v2, La1/F;

    iput-object v2, v0, Ln0/a;->N:Ljava/lang/Object;

    iput v5, v0, Ln0/a;->M:I

    invoke-static {v2, v5, v4, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    check-cast v11, La1/r;

    iget v12, v11, La1/r;->i:I

    invoke-static {v12, v7}, La1/q;->f(II)Z

    move-result v12

    if-nez v12, :cond_6

    const/4 v12, 0x4

    iget v13, v11, La1/r;->i:I

    invoke-static {v13, v12}, La1/q;->f(II)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_1

    :cond_5
    return-object v3

    :cond_6
    :goto_1
    iget-wide v12, v11, La1/r;->c:J

    const/16 v14, 0x20

    shr-long v9, v12, v14

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    const/16 v16, 0x0

    cmpl-float v10, v10, v16

    if-ltz v10, :cond_7

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    iget-object v10, v2, La1/F;->N:La1/H;

    iget-wide v7, v10, La1/H;->g0:J

    shr-long/2addr v7, v14

    long-to-int v7, v7

    int-to-float v7, v7

    cmpg-float v7, v9, v7

    if-gez v7, :cond_7

    const-wide v7, 0xffffffffL

    and-long v9, v12, v7

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    cmpl-float v10, v10, v16

    if-ltz v10, :cond_7

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    iget-object v10, v2, La1/F;->N:La1/H;

    iget-wide v12, v10, La1/H;->g0:J

    and-long/2addr v7, v12

    long-to-int v7, v7

    int-to-float v7, v7

    cmpg-float v7, v9, v7

    if-gez v7, :cond_7

    move v7, v5

    goto :goto_2

    :cond_7
    const/4 v7, 0x0

    :goto_2
    iget-boolean v8, v6, Ln0/b;->Z:Z

    if-nez v8, :cond_9

    if-eqz v7, :cond_8

    goto :goto_3

    :cond_8
    sget-object v7, La1/k;->J:La1/k;

    goto :goto_4

    :cond_9
    :goto_3
    move-object v7, v4

    :goto_4
    move-object v12, v2

    move-object v2, v7

    :goto_5
    iput-object v12, v0, Ln0/a;->N:Ljava/lang/Object;

    iput-object v11, v0, Ln0/a;->K:La1/r;

    iput-object v2, v0, Ln0/a;->L:La1/k;

    const/4 v7, 0x2

    iput v7, v0, Ln0/a;->M:I

    invoke-virtual {v12, v2, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_a

    return-object v1

    :cond_a
    :goto_6
    check-cast v7, La1/j;

    iget-object v8, v7, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_7
    if-ge v10, v9, :cond_d

    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, La1/r;

    invoke-virtual {v14}, La1/r;->b()Z

    move-result v16

    move-object/from16 v17, v6

    if-nez v16, :cond_b

    iget-wide v5, v11, La1/r;->a:J

    move-object/from16 p1, v8

    move/from16 v18, v9

    iget-wide v8, v14, La1/r;->a:J

    invoke-static {v8, v9, v5, v6}, La1/q;->e(JJ)Z

    move-result v5

    if-eqz v5, :cond_c

    iget-boolean v5, v14, La1/r;->d:Z

    if-eqz v5, :cond_c

    goto :goto_8

    :cond_b
    move-object/from16 p1, v8

    move/from16 v18, v9

    :cond_c
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v8, p1

    move-object/from16 v6, v17

    move/from16 v9, v18

    const/4 v5, 0x1

    goto :goto_7

    :cond_d
    move-object/from16 v17, v6

    const/4 v13, 0x0

    :goto_8
    check-cast v13, La1/r;

    if-nez v13, :cond_e

    goto :goto_9

    :cond_e
    iget-wide v5, v11, La1/r;->b:J

    iget-wide v8, v13, La1/r;->b:J

    sub-long/2addr v8, v5

    invoke-virtual {v12}, La1/F;->M()Lh1/O0;

    move-result-object v5

    invoke-interface {v5}, Lh1/O0;->f()J

    move-result-wide v5

    cmp-long v5, v8, v5

    if-ltz v5, :cond_f

    goto :goto_9

    :cond_f
    iget v5, v7, La1/j;->c:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_10

    :goto_9
    const/4 v13, 0x0

    goto :goto_a

    :cond_10
    iget-wide v7, v13, La1/r;->c:J

    iget-wide v9, v11, La1/r;->c:J

    invoke-static {v7, v8, v9, v10}, LN0/b;->g(JJ)J

    move-result-wide v7

    invoke-static {v7, v8}, LN0/b;->d(J)F

    move-result v5

    invoke-virtual {v12}, La1/F;->M()Lh1/O0;

    move-result-object v7

    invoke-interface {v7}, Lh1/O0;->b()F

    move-result v7

    cmpl-float v5, v5, v7

    if-lez v5, :cond_2e

    :goto_a
    if-nez v13, :cond_11

    return-object v3

    :cond_11
    move-object/from16 v5, v17

    iget-boolean v2, v5, Ln0/b;->Z:Z

    if-nez v2, :cond_29

    iget-object v2, v5, LH0/p;->I:LH0/p;

    const/4 v6, 0x0

    :goto_b
    sget-object v7, LM0/o;->L:LM0/o;

    const/4 v8, 0x7

    const/16 v9, 0x10

    if-eqz v2, :cond_1a

    instance-of v10, v2, LM0/v;

    if-eqz v10, :cond_13

    check-cast v2, LM0/v;

    invoke-virtual {v2}, LM0/v;->l1()LM0/p;

    move-result-object v6

    iget-boolean v6, v6, LM0/p;->a:Z

    if-eqz v6, :cond_12

    invoke-static {v2}, LM0/v;->p1(LM0/v;)Z

    goto/16 :goto_14

    :cond_12
    invoke-static {v2, v8, v7}, LM0/f;->i(LM0/v;ILK4/c;)Z

    goto/16 :goto_14

    :cond_13
    iget v7, v2, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_19

    instance-of v7, v2, Lg1/n;

    if-eqz v7, :cond_19

    move-object v7, v2

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_c
    if-eqz v7, :cond_18

    iget v10, v7, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x400

    if-eqz v10, :cond_17

    add-int/lit8 v8, v8, 0x1

    const/4 v10, 0x1

    if-ne v8, v10, :cond_14

    move-object v2, v7

    goto :goto_d

    :cond_14
    if-nez v6, :cond_15

    new-instance v6, Lx0/b;

    new-array v10, v9, [LH0/p;

    invoke-direct {v6, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_15
    if-eqz v2, :cond_16

    invoke-virtual {v6, v2}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v2, 0x0

    :cond_16
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_17
    :goto_d
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_c

    :cond_18
    const/4 v7, 0x1

    if-ne v8, v7, :cond_19

    goto :goto_b

    :cond_19
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v2

    goto :goto_b

    :cond_1a
    iget-object v2, v5, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_1b

    const-string v2, "visitChildren called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1b
    new-instance v2, Lx0/b;

    new-array v6, v9, [LH0/p;

    invoke-direct {v2, v6}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v6, v5, LH0/p;->I:LH0/p;

    iget-object v10, v6, LH0/p;->N:LH0/p;

    if-nez v10, :cond_1c

    invoke-static {v2, v6}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_e

    :cond_1c
    invoke-virtual {v2, v10}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_1d
    :goto_e
    iget v6, v2, Lx0/b;->K:I

    if-eqz v6, :cond_29

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v2, v6}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LH0/p;

    iget v10, v6, LH0/p;->L:I

    and-int/lit16 v10, v10, 0x400

    if-nez v10, :cond_1e

    invoke-static {v2, v6}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_e

    :cond_1e
    :goto_f
    if-eqz v6, :cond_1d

    iget v10, v6, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x400

    if-eqz v10, :cond_28

    const/4 v10, 0x0

    :goto_10
    if-eqz v6, :cond_1d

    instance-of v14, v6, LM0/v;

    if-eqz v14, :cond_20

    check-cast v6, LM0/v;

    invoke-virtual {v6}, LM0/v;->l1()LM0/p;

    move-result-object v2

    iget-boolean v2, v2, LM0/p;->a:Z

    if-eqz v2, :cond_1f

    invoke-static {v6}, LM0/v;->p1(LM0/v;)Z

    goto :goto_14

    :cond_1f
    invoke-static {v6, v8, v7}, LM0/f;->i(LM0/v;ILK4/c;)Z

    goto :goto_14

    :cond_20
    iget v14, v6, LH0/p;->K:I

    and-int/lit16 v14, v14, 0x400

    if-eqz v14, :cond_26

    instance-of v14, v6, Lg1/n;

    if-eqz v14, :cond_26

    move-object v14, v6

    check-cast v14, Lg1/n;

    iget-object v14, v14, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_11
    if-eqz v14, :cond_25

    iget v15, v14, LH0/p;->K:I

    and-int/lit16 v15, v15, 0x400

    if-eqz v15, :cond_24

    add-int/lit8 v8, v8, 0x1

    const/4 v15, 0x1

    if-ne v8, v15, :cond_21

    move-object v6, v14

    goto :goto_12

    :cond_21
    if-nez v10, :cond_22

    new-instance v10, Lx0/b;

    new-array v15, v9, [LH0/p;

    invoke-direct {v10, v15}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_22
    if-eqz v6, :cond_23

    invoke-virtual {v10, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 v6, 0x0

    :cond_23
    invoke-virtual {v10, v14}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_24
    :goto_12
    iget-object v14, v14, LH0/p;->N:LH0/p;

    goto :goto_11

    :cond_25
    const/4 v14, 0x1

    if-ne v8, v14, :cond_27

    :goto_13
    const/4 v8, 0x7

    goto :goto_10

    :cond_26
    const/4 v14, 0x1

    :cond_27
    invoke-static {v10}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_13

    :cond_28
    const/4 v14, 0x1

    iget-object v6, v6, LH0/p;->N:LH0/p;

    const/4 v8, 0x7

    goto :goto_f

    :cond_29
    :goto_14
    iget-object v2, v5, Ln0/b;->Y:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    invoke-virtual {v13}, La1/r;->a()V

    move-object v2, v11

    move-object v5, v12

    :goto_15
    iput-object v5, v0, Ln0/a;->N:Ljava/lang/Object;

    iput-object v2, v0, Ln0/a;->K:La1/r;

    const/4 v7, 0x0

    iput-object v7, v0, Ln0/a;->L:La1/k;

    const/4 v8, 0x3

    iput v8, v0, Ln0/a;->M:I

    invoke-virtual {v5, v4, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_2a

    return-object v1

    :cond_2a
    :goto_16
    check-cast v6, La1/j;

    iget-object v6, v6, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_17
    if-ge v10, v9, :cond_2c

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, La1/r;

    invoke-virtual {v12}, La1/r;->b()Z

    move-result v13

    if-nez v13, :cond_2b

    iget-wide v13, v2, La1/r;->a:J

    iget-wide v7, v12, La1/r;->a:J

    invoke-static {v7, v8, v13, v14}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_2b

    iget-boolean v7, v12, La1/r;->d:Z

    if-eqz v7, :cond_2b

    goto :goto_18

    :cond_2b
    add-int/lit8 v10, v10, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x3

    goto :goto_17

    :cond_2c
    const/4 v11, 0x0

    :goto_18
    check-cast v11, La1/r;

    if-nez v11, :cond_2d

    return-object v3

    :cond_2d
    invoke-virtual {v11}, La1/r;->a()V

    goto :goto_15

    :cond_2e
    move-object/from16 v6, v17

    const/4 v5, 0x1

    goto/16 :goto_5
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, Ln0/a;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, Ln0/a;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, Ln0/a;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
