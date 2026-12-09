.class public abstract LV/K;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:F


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-wide/high16 v0, 0x3fc0000000000000L    # 0.125

    double-to-float v0, v0

    const/16 v1, 0x12

    int-to-float v1, v1

    div-float/2addr v0, v1

    sput v0, LV/K;->a:F

    return-void
.end method

.method public static final a(La1/F;JLD4/c;)Ljava/lang/Object;
    .locals 17

    move-wide/from16 v0, p1

    move-object/from16 v2, p3

    instance-of v3, v2, LV/x;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, LV/x;

    iget v4, v3, LV/x;->O:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, LV/x;->O:I

    goto :goto_0

    :cond_0
    new-instance v3, LV/x;

    invoke-direct {v3, v2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v2, v3, LV/x;->N:Ljava/lang/Object;

    sget-object v4, LC4/a;->I:LC4/a;

    iget v5, v3, LV/x;->O:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, LV/x;->M:Lkotlin/jvm/internal/t;

    iget-object v1, v3, LV/x;->L:La1/F;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    iget-object v5, v2, La1/F;->N:La1/H;

    iget-object v5, v5, La1/H;->b0:La1/j;

    invoke-static {v5, v0, v1}, LV/K;->i(La1/j;J)Z

    move-result v5

    if-eqz v5, :cond_3

    return-object v7

    :cond_3
    new-instance v5, Lkotlin/jvm/internal/t;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-wide v0, v5, Lkotlin/jvm/internal/t;->I:J

    move-object v0, v5

    :goto_1
    iput-object v2, v3, LV/x;->L:La1/F;

    iput-object v0, v3, LV/x;->M:Lkotlin/jvm/internal/t;

    iput v6, v3, LV/x;->O:I

    sget-object v1, La1/k;->J:La1/k;

    invoke-virtual {v2, v1, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_4

    return-object v4

    :cond_4
    move-object/from16 v16, v2

    move-object v2, v1

    move-object/from16 v1, v16

    :goto_2
    check-cast v2, La1/j;

    iget-object v5, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v8

    const/4 v9, 0x0

    move v10, v9

    :goto_3
    if-ge v10, v8, :cond_6

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, La1/r;

    iget-wide v12, v12, La1/r;->a:J

    iget-wide v14, v0, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v12, v13, v14, v15}, La1/q;->e(JJ)Z

    move-result v12

    if-eqz v12, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    :cond_6
    move-object v11, v7

    :goto_4
    check-cast v11, La1/r;

    if-nez v11, :cond_7

    move-object v11, v7

    goto :goto_7

    :cond_7
    invoke-static {v11}, La1/q;->c(La1/r;)Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v5

    :goto_5
    if-ge v9, v5, :cond_9

    invoke-interface {v2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, La1/r;

    iget-boolean v10, v10, La1/r;->d:Z

    if-eqz v10, :cond_8

    goto :goto_6

    :cond_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_9
    move-object v8, v7

    :goto_6
    check-cast v8, La1/r;

    if-nez v8, :cond_a

    goto :goto_7

    :cond_a
    iget-wide v8, v8, La1/r;->a:J

    iput-wide v8, v0, Lkotlin/jvm/internal/t;->I:J

    goto :goto_8

    :cond_b
    invoke-static {v11, v6}, La1/q;->h(La1/r;Z)J

    move-result-wide v8

    const-wide/16 v12, 0x0

    invoke-static {v8, v9, v12, v13}, LN0/b;->c(JJ)Z

    move-result v2

    if-nez v2, :cond_d

    :goto_7
    if-eqz v11, :cond_c

    invoke-virtual {v11}, La1/r;->b()Z

    move-result v0

    if-nez v0, :cond_c

    move-object v7, v11

    :cond_c
    return-object v7

    :cond_d
    :goto_8
    move-object v2, v1

    goto :goto_1
.end method

.method public static final b(La1/F;JILV/E;LD4/a;)Ljava/lang/Object;
    .locals 18

    move-wide/from16 v0, p1

    move-object/from16 v2, p5

    instance-of v3, v2, LV/y;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, LV/y;

    iget v4, v3, LV/y;->S:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, LV/y;->S:I

    goto :goto_0

    :cond_0
    new-instance v3, LV/y;

    invoke-direct {v3, v2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v2, v3, LV/y;->R:Ljava/lang/Object;

    sget-object v4, LC4/a;->I:LC4/a;

    iget v5, v3, LV/y;->S:I

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v6, :cond_2

    if-ne v5, v9, :cond_1

    iget v0, v3, LV/y;->Q:F

    iget-object v1, v3, LV/y;->P:La1/r;

    iget-object v5, v3, LV/y;->O:LP3/W7;

    iget-object v11, v3, LV/y;->N:Lkotlin/jvm/internal/t;

    iget-object v12, v3, LV/y;->M:La1/F;

    iget-object v13, v3, LV/y;->L:LK4/e;

    check-cast v13, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v2, v11

    move v11, v0

    move-object v0, v13

    goto/16 :goto_9

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v3, LV/y;->Q:F

    iget-object v1, v3, LV/y;->O:LP3/W7;

    iget-object v5, v3, LV/y;->N:Lkotlin/jvm/internal/t;

    iget-object v11, v3, LV/y;->M:La1/F;

    iget-object v12, v3, LV/y;->L:LK4/e;

    check-cast v12, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v17, v11

    move v11, v0

    move-object v0, v12

    move-object v12, v5

    move-object/from16 v5, v17

    goto :goto_2

    :cond_3
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v2, LV/v0;->J:LV/v0;

    move-object/from16 v5, p0

    iget-object v11, v5, La1/F;->N:La1/H;

    iget-object v11, v11, La1/H;->b0:La1/j;

    invoke-static {v11, v0, v1}, LV/K;->i(La1/j;J)Z

    move-result v11

    if-eqz v11, :cond_4

    goto/16 :goto_a

    :cond_4
    invoke-virtual/range {p0 .. p0}, La1/F;->M()Lh1/O0;

    move-result-object v11

    move/from16 v12, p3

    invoke-static {v11, v12}, LV/K;->j(Lh1/O0;I)F

    move-result v11

    new-instance v12, Lkotlin/jvm/internal/t;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-wide v0, v12, Lkotlin/jvm/internal/t;->I:J

    new-instance v0, LP3/W7;

    invoke-direct {v0, v7, v8, v2}, LP3/W7;-><init>(JLjava/lang/Object;)V

    move-object v1, v0

    move-object/from16 v0, p4

    :goto_1
    move-object v2, v0

    check-cast v2, LK4/e;

    iput-object v2, v3, LV/y;->L:LK4/e;

    iput-object v5, v3, LV/y;->M:La1/F;

    iput-object v12, v3, LV/y;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/y;->O:LP3/W7;

    iput-object v10, v3, LV/y;->P:La1/r;

    iput v11, v3, LV/y;->Q:F

    iput v6, v3, LV/y;->S:I

    sget-object v2, La1/k;->J:La1/k;

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_5

    return-object v4

    :cond_5
    :goto_2
    check-cast v2, La1/j;

    iget-object v13, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v13}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    move v6, v15

    :goto_3
    if-ge v6, v14, :cond_7

    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, La1/r;

    iget-wide v9, v10, La1/r;->a:J

    iget-wide v7, v12, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v9, v10, v7, v8}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v6, v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    const/16 v16, 0x0

    :goto_4
    move-object/from16 v6, v16

    check-cast v6, La1/r;

    if-nez v6, :cond_8

    :goto_5
    const/4 v10, 0x0

    goto/16 :goto_a

    :cond_8
    invoke-virtual {v6}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_5

    :cond_9
    invoke-static {v6}, La1/q;->c(La1/r;)Z

    move-result v7

    if-eqz v7, :cond_d

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v6

    :goto_6
    if-ge v15, v6, :cond_b

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, La1/r;

    iget-boolean v8, v8, La1/r;->d:Z

    if-eqz v8, :cond_a

    goto :goto_7

    :cond_a
    add-int/lit8 v15, v15, 0x1

    goto :goto_6

    :cond_b
    const/4 v7, 0x0

    :goto_7
    check-cast v7, La1/r;

    if-nez v7, :cond_c

    goto :goto_5

    :cond_c
    iget-wide v6, v7, La1/r;->a:J

    iput-wide v6, v12, Lkotlin/jvm/internal/t;->I:J

    const-wide/16 v7, 0x0

    goto :goto_8

    :cond_d
    invoke-virtual {v1, v6, v11}, LP3/W7;->b(La1/r;F)J

    move-result-wide v7

    const-wide v9, 0x7fffffff7fffffffL

    and-long/2addr v9, v7

    const-wide v13, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v9, v13

    if-eqz v2, :cond_f

    const/16 v2, 0x20

    shr-long/2addr v7, v2

    long-to-int v2, v7

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v2}, Ljava/lang/Float;-><init>(F)V

    invoke-interface {v0, v6, v7}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_e

    move-object v10, v6

    goto :goto_a

    :cond_e
    const-wide/16 v7, 0x0

    iput-wide v7, v1, LP3/W7;->I:J

    :goto_8
    const/4 v6, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_f
    const-wide/16 v7, 0x0

    sget-object v2, La1/k;->K:La1/k;

    move-object v9, v0

    check-cast v9, LK4/e;

    iput-object v9, v3, LV/y;->L:LK4/e;

    iput-object v5, v3, LV/y;->M:La1/F;

    iput-object v12, v3, LV/y;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/y;->O:LP3/W7;

    iput-object v6, v3, LV/y;->P:La1/r;

    iput v11, v3, LV/y;->Q:F

    const/4 v9, 0x2

    iput v9, v3, LV/y;->S:I

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_10

    return-object v4

    :cond_10
    move-object v2, v12

    move-object v12, v5

    move-object v5, v1

    move-object v1, v6

    :goto_9
    invoke-virtual {v1}, La1/r;->b()Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_5

    :goto_a
    return-object v10

    :cond_11
    move-object v1, v5

    move-object v5, v12

    const/4 v6, 0x1

    const/4 v10, 0x0

    move-object v12, v2

    goto/16 :goto_1
.end method

.method public static final c(La1/F;JLD4/c;)Ljava/lang/Object;
    .locals 9

    instance-of v0, p3, LV/z;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LV/z;

    iget v1, v0, LV/z;->P:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/z;->P:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/z;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LV/z;->O:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/z;->P:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/z;->N:Lkotlin/jvm/internal/q;

    iget-object p1, v0, LV/z;->M:Lkotlin/jvm/internal/u;

    iget-object p2, v0, LV/z;->L:La1/r;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch La1/l; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object p3, p0, La1/F;->N:La1/H;

    iget-object p3, p3, La1/H;->b0:La1/j;

    invoke-static {p3, p1, p2}, LV/K;->i(La1/j;J)Z

    move-result p3

    if-eqz p3, :cond_3

    return-object v4

    :cond_3
    iget-object p3, p0, La1/F;->N:La1/H;

    iget-object p3, p3, La1/H;->b0:La1/j;

    iget-object p3, p3, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p3}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v2, :cond_5

    invoke-interface {p3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, La1/r;

    iget-wide v7, v7, La1/r;->a:J

    invoke-static {v7, v8, p1, p2}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    move-object v6, v4

    :goto_2
    move-object p2, v6

    check-cast p2, La1/r;

    if-nez p2, :cond_6

    return-object v4

    :cond_6
    new-instance p1, Lkotlin/jvm/internal/u;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance p3, Lkotlin/jvm/internal/u;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    iput-object p2, p3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-virtual {p0}, La1/F;->M()Lh1/O0;

    move-result-object v2

    invoke-interface {v2}, Lh1/O0;->f()J

    move-result-wide v5

    :try_start_1
    new-instance v2, Lkotlin/jvm/internal/q;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    new-instance v7, LV/A;

    invoke-direct {v7, v2, p3, p1, v4}, LV/A;-><init>(Lkotlin/jvm/internal/q;Lkotlin/jvm/internal/u;Lkotlin/jvm/internal/u;LB4/d;)V

    iput-object p2, v0, LV/z;->L:La1/r;

    iput-object p1, v0, LV/z;->M:Lkotlin/jvm/internal/u;

    iput-object v2, v0, LV/z;->N:Lkotlin/jvm/internal/q;

    iput v3, v0, LV/z;->P:I

    invoke-virtual {p0, v5, v6, v7, v0}, La1/F;->N(JLK4/e;LD4/c;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_7

    return-object v1

    :cond_7
    move-object p0, v2

    :goto_3
    iget-boolean p0, p0, Lkotlin/jvm/internal/q;->I:Z

    if-eqz p0, :cond_9

    iget-object p0, p1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    move-object v4, p0

    check-cast v4, La1/r;
    :try_end_1
    .catch La1/l; {:try_start_1 .. :try_end_1} :catch_0

    if-nez v4, :cond_9

    :goto_4
    move-object v4, p2

    goto :goto_5

    :catch_0
    iget-object p0, p1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast p0, La1/r;

    if-nez p0, :cond_8

    goto :goto_4

    :cond_8
    move-object v4, p0

    :cond_9
    :goto_5
    return-object v4
.end method

.method public static final d(La1/F;JILV/E;LD4/a;)Ljava/lang/Object;
    .locals 18

    move-wide/from16 v0, p1

    move-object/from16 v2, p5

    instance-of v3, v2, LV/B;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, LV/B;

    iget v4, v3, LV/B;->S:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, LV/B;->S:I

    goto :goto_0

    :cond_0
    new-instance v3, LV/B;

    invoke-direct {v3, v2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v2, v3, LV/B;->R:Ljava/lang/Object;

    sget-object v4, LC4/a;->I:LC4/a;

    iget v5, v3, LV/B;->S:I

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v6, :cond_2

    if-ne v5, v9, :cond_1

    iget v0, v3, LV/B;->Q:F

    iget-object v1, v3, LV/B;->P:La1/r;

    iget-object v5, v3, LV/B;->O:LP3/W7;

    iget-object v11, v3, LV/B;->N:Lkotlin/jvm/internal/t;

    iget-object v12, v3, LV/B;->M:La1/F;

    iget-object v13, v3, LV/B;->L:LK4/e;

    check-cast v13, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v2, v11

    move v11, v0

    move-object v0, v13

    goto/16 :goto_9

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v3, LV/B;->Q:F

    iget-object v1, v3, LV/B;->O:LP3/W7;

    iget-object v5, v3, LV/B;->N:Lkotlin/jvm/internal/t;

    iget-object v11, v3, LV/B;->M:La1/F;

    iget-object v12, v3, LV/B;->L:LK4/e;

    check-cast v12, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v17, v11

    move v11, v0

    move-object v0, v12

    move-object v12, v5

    move-object/from16 v5, v17

    goto :goto_2

    :cond_3
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v2, LV/v0;->I:LV/v0;

    move-object/from16 v5, p0

    iget-object v11, v5, La1/F;->N:La1/H;

    iget-object v11, v11, La1/H;->b0:La1/j;

    invoke-static {v11, v0, v1}, LV/K;->i(La1/j;J)Z

    move-result v11

    if-eqz v11, :cond_4

    goto/16 :goto_a

    :cond_4
    invoke-virtual/range {p0 .. p0}, La1/F;->M()Lh1/O0;

    move-result-object v11

    move/from16 v12, p3

    invoke-static {v11, v12}, LV/K;->j(Lh1/O0;I)F

    move-result v11

    new-instance v12, Lkotlin/jvm/internal/t;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-wide v0, v12, Lkotlin/jvm/internal/t;->I:J

    new-instance v0, LP3/W7;

    invoke-direct {v0, v7, v8, v2}, LP3/W7;-><init>(JLjava/lang/Object;)V

    move-object v1, v0

    move-object/from16 v0, p4

    :goto_1
    move-object v2, v0

    check-cast v2, LK4/e;

    iput-object v2, v3, LV/B;->L:LK4/e;

    iput-object v5, v3, LV/B;->M:La1/F;

    iput-object v12, v3, LV/B;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/B;->O:LP3/W7;

    iput-object v10, v3, LV/B;->P:La1/r;

    iput v11, v3, LV/B;->Q:F

    iput v6, v3, LV/B;->S:I

    sget-object v2, La1/k;->J:La1/k;

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_5

    return-object v4

    :cond_5
    :goto_2
    check-cast v2, La1/j;

    iget-object v13, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v13}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    move v6, v15

    :goto_3
    if-ge v6, v14, :cond_7

    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, La1/r;

    iget-wide v9, v10, La1/r;->a:J

    iget-wide v7, v12, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v9, v10, v7, v8}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v6, v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    const/16 v16, 0x0

    :goto_4
    move-object/from16 v6, v16

    check-cast v6, La1/r;

    if-nez v6, :cond_8

    :goto_5
    const/4 v10, 0x0

    goto/16 :goto_a

    :cond_8
    invoke-virtual {v6}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_5

    :cond_9
    invoke-static {v6}, La1/q;->c(La1/r;)Z

    move-result v7

    if-eqz v7, :cond_d

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v6

    :goto_6
    if-ge v15, v6, :cond_b

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, La1/r;

    iget-boolean v8, v8, La1/r;->d:Z

    if-eqz v8, :cond_a

    goto :goto_7

    :cond_a
    add-int/lit8 v15, v15, 0x1

    goto :goto_6

    :cond_b
    const/4 v7, 0x0

    :goto_7
    check-cast v7, La1/r;

    if-nez v7, :cond_c

    goto :goto_5

    :cond_c
    iget-wide v6, v7, La1/r;->a:J

    iput-wide v6, v12, Lkotlin/jvm/internal/t;->I:J

    const-wide/16 v7, 0x0

    goto :goto_8

    :cond_d
    invoke-virtual {v1, v6, v11}, LP3/W7;->b(La1/r;F)J

    move-result-wide v7

    const-wide v9, 0x7fffffff7fffffffL

    and-long/2addr v9, v7

    const-wide v13, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v9, v13

    if-eqz v2, :cond_f

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    long-to-int v2, v7

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v2}, Ljava/lang/Float;-><init>(F)V

    invoke-interface {v0, v6, v7}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_e

    move-object v10, v6

    goto :goto_a

    :cond_e
    const-wide/16 v7, 0x0

    iput-wide v7, v1, LP3/W7;->I:J

    :goto_8
    const/4 v6, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_f
    const-wide/16 v7, 0x0

    sget-object v2, La1/k;->K:La1/k;

    move-object v9, v0

    check-cast v9, LK4/e;

    iput-object v9, v3, LV/B;->L:LK4/e;

    iput-object v5, v3, LV/B;->M:La1/F;

    iput-object v12, v3, LV/B;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/B;->O:LP3/W7;

    iput-object v6, v3, LV/B;->P:La1/r;

    iput v11, v3, LV/B;->Q:F

    const/4 v9, 0x2

    iput v9, v3, LV/B;->S:I

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_10

    return-object v4

    :cond_10
    move-object v2, v12

    move-object v12, v5

    move-object v5, v1

    move-object v1, v6

    :goto_9
    invoke-virtual {v1}, La1/r;->b()Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_5

    :goto_a
    return-object v10

    :cond_11
    move-object v1, v5

    move-object v5, v12

    const/4 v6, 0x1

    const/4 v10, 0x0

    move-object v12, v2

    goto/16 :goto_1
.end method

.method public static final e(La1/F;JLB4/b;LD4/a;)Ljava/lang/Object;
    .locals 18

    move-wide/from16 v0, p1

    move-object/from16 v2, p4

    instance-of v3, v2, LV/C;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, LV/C;

    iget v4, v3, LV/C;->S:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, LV/C;->S:I

    goto :goto_0

    :cond_0
    new-instance v3, LV/C;

    invoke-direct {v3, v2}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v2, v3, LV/C;->R:Ljava/lang/Object;

    sget-object v4, LC4/a;->I:LC4/a;

    iget v5, v3, LV/C;->S:I

    const/4 v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    if-eqz v5, :cond_3

    if-eq v5, v6, :cond_2

    if-ne v5, v9, :cond_1

    iget v0, v3, LV/C;->Q:F

    iget-object v1, v3, LV/C;->P:La1/r;

    iget-object v5, v3, LV/C;->O:LP3/W7;

    iget-object v11, v3, LV/C;->N:Lkotlin/jvm/internal/t;

    iget-object v12, v3, LV/C;->M:La1/F;

    iget-object v13, v3, LV/C;->L:LK4/e;

    check-cast v13, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v2, v11

    move v11, v0

    move-object v0, v13

    goto/16 :goto_9

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget v0, v3, LV/C;->Q:F

    iget-object v1, v3, LV/C;->O:LP3/W7;

    iget-object v5, v3, LV/C;->N:Lkotlin/jvm/internal/t;

    iget-object v11, v3, LV/C;->M:La1/F;

    iget-object v12, v3, LV/C;->L:LK4/e;

    check-cast v12, LK4/e;

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v17, v11

    move v11, v0

    move-object v0, v12

    move-object v12, v5

    move-object/from16 v5, v17

    goto :goto_2

    :cond_3
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v2, LV/v0;->I:LV/v0;

    move-object/from16 v5, p0

    iget-object v11, v5, La1/F;->N:La1/H;

    iget-object v11, v11, La1/H;->b0:La1/j;

    invoke-static {v11, v0, v1}, LV/K;->i(La1/j;J)Z

    move-result v11

    if-eqz v11, :cond_4

    goto/16 :goto_a

    :cond_4
    invoke-virtual/range {p0 .. p0}, La1/F;->M()Lh1/O0;

    move-result-object v11

    invoke-static {v11, v6}, LV/K;->j(Lh1/O0;I)F

    move-result v11

    new-instance v12, Lkotlin/jvm/internal/t;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    iput-wide v0, v12, Lkotlin/jvm/internal/t;->I:J

    new-instance v0, LP3/W7;

    invoke-direct {v0, v7, v8, v2}, LP3/W7;-><init>(JLjava/lang/Object;)V

    move-object v1, v0

    move-object/from16 v0, p3

    :goto_1
    move-object v2, v0

    check-cast v2, LK4/e;

    iput-object v2, v3, LV/C;->L:LK4/e;

    iput-object v5, v3, LV/C;->M:La1/F;

    iput-object v12, v3, LV/C;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/C;->O:LP3/W7;

    iput-object v10, v3, LV/C;->P:La1/r;

    iput v11, v3, LV/C;->Q:F

    iput v6, v3, LV/C;->S:I

    sget-object v2, La1/k;->J:La1/k;

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_5

    return-object v4

    :cond_5
    :goto_2
    check-cast v2, La1/j;

    iget-object v13, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v13}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    move v6, v15

    :goto_3
    if-ge v6, v14, :cond_7

    invoke-interface {v13, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v10, v16

    check-cast v10, La1/r;

    iget-wide v9, v10, La1/r;->a:J

    iget-wide v7, v12, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v9, v10, v7, v8}, La1/q;->e(JJ)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_4

    :cond_6
    add-int/lit8 v6, v6, 0x1

    const-wide/16 v7, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto :goto_3

    :cond_7
    const/16 v16, 0x0

    :goto_4
    move-object/from16 v6, v16

    check-cast v6, La1/r;

    if-nez v6, :cond_8

    :goto_5
    const/4 v10, 0x0

    goto/16 :goto_a

    :cond_8
    invoke-virtual {v6}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_9

    goto :goto_5

    :cond_9
    invoke-static {v6}, La1/q;->c(La1/r;)Z

    move-result v7

    if-eqz v7, :cond_d

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v6

    :goto_6
    if-ge v15, v6, :cond_b

    invoke-interface {v2, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, La1/r;

    iget-boolean v8, v8, La1/r;->d:Z

    if-eqz v8, :cond_a

    goto :goto_7

    :cond_a
    add-int/lit8 v15, v15, 0x1

    goto :goto_6

    :cond_b
    const/4 v7, 0x0

    :goto_7
    check-cast v7, La1/r;

    if-nez v7, :cond_c

    goto :goto_5

    :cond_c
    iget-wide v6, v7, La1/r;->a:J

    iput-wide v6, v12, Lkotlin/jvm/internal/t;->I:J

    const-wide/16 v7, 0x0

    goto :goto_8

    :cond_d
    invoke-virtual {v1, v6, v11}, LP3/W7;->b(La1/r;F)J

    move-result-wide v7

    const-wide v9, 0x7fffffff7fffffffL

    and-long/2addr v9, v7

    const-wide v13, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v9, v13

    if-eqz v2, :cond_f

    const-wide v9, 0xffffffffL

    and-long/2addr v7, v9

    long-to-int v2, v7

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v2}, Ljava/lang/Float;-><init>(F)V

    invoke-interface {v0, v6, v7}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_e

    move-object v10, v6

    goto :goto_a

    :cond_e
    const-wide/16 v7, 0x0

    iput-wide v7, v1, LP3/W7;->I:J

    :goto_8
    const/4 v6, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x0

    goto/16 :goto_1

    :cond_f
    const-wide/16 v7, 0x0

    sget-object v2, La1/k;->K:La1/k;

    move-object v9, v0

    check-cast v9, LK4/e;

    iput-object v9, v3, LV/C;->L:LK4/e;

    iput-object v5, v3, LV/C;->M:La1/F;

    iput-object v12, v3, LV/C;->N:Lkotlin/jvm/internal/t;

    iput-object v1, v3, LV/C;->O:LP3/W7;

    iput-object v6, v3, LV/C;->P:La1/r;

    iput v11, v3, LV/C;->Q:F

    const/4 v9, 0x2

    iput v9, v3, LV/C;->S:I

    invoke-virtual {v5, v2, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_10

    return-object v4

    :cond_10
    move-object v2, v12

    move-object v12, v5

    move-object v5, v1

    move-object v1, v6

    :goto_9
    invoke-virtual {v1}, La1/r;->b()Z

    move-result v1

    if-eqz v1, :cond_11

    goto/16 :goto_5

    :goto_a
    return-object v10

    :cond_11
    move-object v1, v5

    move-object v5, v12

    const/4 v6, 0x1

    const/4 v10, 0x0

    move-object v12, v2

    goto/16 :goto_1
.end method

.method public static f(La1/u;LK4/c;LK4/a;LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 7

    new-instance v4, LU2/b;

    const/16 v0, 0xf

    invoke-direct {v4, v0}, LU2/b;-><init>(I)V

    new-instance v6, LV/F;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p1

    move-object v2, p3

    move-object v3, p2

    invoke-direct/range {v0 .. v5}, LV/F;-><init>(LK4/c;LK4/e;LK4/a;LK4/a;LB4/d;)V

    invoke-static {p0, v6, p4}, LO3/W3;->b(La1/u;LK4/e;LB4/d;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p0
.end method

.method public static final g(La1/F;JLK4/c;LD4/c;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p4, LV/H;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, LV/H;

    iget v1, v0, LV/H;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LV/H;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LV/H;

    invoke-direct {v0, p4}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p4, v0, LV/H;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/H;->O:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, LV/H;->M:LK4/c;

    iget-object p1, v0, LV/H;->L:La1/F;

    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object p3, p0

    move-object p0, p1

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, LP3/g5;->b(Ljava/lang/Object;)V

    :goto_1
    iput-object p0, v0, LV/H;->L:La1/F;

    iput-object p3, v0, LV/H;->M:LK4/c;

    iput v3, v0, LV/H;->O:I

    invoke-static {p0, p1, p2, v0}, LV/K;->a(La1/F;JLD4/c;)Ljava/lang/Object;

    move-result-object p4

    if-ne p4, v1, :cond_3

    return-object v1

    :cond_3
    :goto_2
    check-cast p4, La1/r;

    if-nez p4, :cond_4

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0

    :cond_4
    invoke-static {p4}, La1/q;->c(La1/r;)Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_5
    invoke-interface {p3, p4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide p1, p4, La1/r;->a:J

    goto :goto_1
.end method

.method public static final h(La1/F;JLR/l0;LD4/a;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p4

    instance-of v1, v0, LV/I;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, LV/I;

    iget v2, v1, LV/I;->R:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, LV/I;->R:I

    goto :goto_0

    :cond_0
    new-instance v1, LV/I;

    invoke-direct {v1, v0}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v0, v1, LV/I;->Q:Ljava/lang/Object;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v1, LV/I;->R:I

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v4, :cond_1

    iget-object v3, v1, LV/I;->P:Lkotlin/jvm/internal/t;

    iget-object v7, v1, LV/I;->O:La1/F;

    iget-object v8, v1, LV/I;->N:LV/v0;

    iget-object v9, v1, LV/I;->M:La1/F;

    iget-object v10, v1, LV/I;->L:LK4/c;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v16, v9

    move-object v9, v3

    move-object/from16 v3, v16

    goto :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    sget-object v0, LV/v0;->J:LV/v0;

    move-object/from16 v3, p0

    iget-object v7, v3, La1/F;->N:La1/H;

    iget-object v7, v7, La1/H;->b0:La1/j;

    move-wide/from16 v8, p1

    invoke-static {v7, v8, v9}, LV/K;->i(La1/j;J)Z

    move-result v7

    if-eqz v7, :cond_3

    :goto_1
    const/4 v6, 0x0

    goto/16 :goto_d

    :cond_3
    move-object v7, v1

    move-object v1, v0

    move-object/from16 v0, p3

    :goto_2
    new-instance v10, Lkotlin/jvm/internal/t;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iput-wide v8, v10, Lkotlin/jvm/internal/t;->I:J

    move-object v8, v1

    move-object v1, v7

    move-object v7, v3

    :goto_3
    iput-object v0, v1, LV/I;->L:LK4/c;

    iput-object v3, v1, LV/I;->M:La1/F;

    iput-object v8, v1, LV/I;->N:LV/v0;

    iput-object v7, v1, LV/I;->O:La1/F;

    iput-object v10, v1, LV/I;->P:Lkotlin/jvm/internal/t;

    iput v4, v1, LV/I;->R:I

    sget-object v9, La1/k;->J:La1/k;

    invoke-virtual {v7, v9, v1}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v2, :cond_4

    return-object v2

    :cond_4
    move-object/from16 v16, v10

    move-object v10, v0

    move-object v0, v9

    move-object/from16 v9, v16

    :goto_4
    check-cast v0, La1/j;

    iget-object v11, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v11}, Ljava/util/Collection;->size()I

    move-result v12

    const/4 v13, 0x0

    :goto_5
    if-ge v13, v12, :cond_6

    invoke-interface {v11, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, La1/r;

    iget-wide v5, v15, La1/r;->a:J

    move-object/from16 p0, v1

    move-object v15, v2

    iget-wide v1, v9, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v5, v6, v1, v2}, La1/q;->e(JJ)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_6

    :cond_5
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v1, p0

    move-object v2, v15

    goto :goto_5

    :cond_6
    move-object/from16 p0, v1

    move-object v15, v2

    const/4 v14, 0x0

    :goto_6
    check-cast v14, La1/r;

    if-nez v14, :cond_7

    const/4 v14, 0x0

    goto :goto_c

    :cond_7
    invoke-static {v14}, La1/q;->c(La1/r;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_9

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_8

    goto :goto_8

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_9
    const/4 v5, 0x0

    :goto_8
    check-cast v5, La1/r;

    if-nez v5, :cond_a

    goto :goto_c

    :cond_a
    iget-wide v0, v5, La1/r;->a:J

    iput-wide v0, v9, Lkotlin/jvm/internal/t;->I:J

    goto :goto_b

    :cond_b
    invoke-static {v14, v4}, La1/q;->h(La1/r;Z)J

    move-result-wide v0

    if-nez v8, :cond_c

    invoke-static {v0, v1}, LN0/b;->d(J)F

    move-result v0

    goto :goto_a

    :cond_c
    sget-object v2, LV/v0;->I:LV/v0;

    if-ne v8, v2, :cond_d

    const-wide v5, 0xffffffffL

    and-long/2addr v0, v5

    :goto_9
    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    goto :goto_a

    :cond_d
    const/16 v2, 0x20

    shr-long/2addr v0, v2

    goto :goto_9

    :goto_a
    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-nez v0, :cond_e

    :goto_b
    move-object/from16 v1, p0

    move-object v0, v10

    move-object v2, v15

    move-object v10, v9

    goto/16 :goto_3

    :cond_e
    :goto_c
    if-nez v14, :cond_f

    goto/16 :goto_1

    :cond_f
    invoke-virtual {v14}, La1/r;->b()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_1

    :cond_10
    invoke-static {v14}, La1/q;->c(La1/r;)Z

    move-result v0

    if-eqz v0, :cond_12

    move-object v6, v14

    :goto_d
    if-eqz v6, :cond_11

    goto :goto_e

    :cond_11
    const/4 v4, 0x0

    :goto_e
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_12
    invoke-interface {v10, v14}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v0, v14, La1/r;->a:J

    move-object/from16 v7, p0

    move-object v2, v15

    move-wide/from16 v16, v0

    move-object v1, v8

    move-wide/from16 v8, v16

    move-object v0, v10

    goto/16 :goto_2
.end method

.method public static final i(La1/j;J)Z
    .locals 6

    iget-object p0, p0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, La1/r;

    iget-wide v4, v4, La1/r;->a:J

    invoke-static {v4, v5, p1, p2}, La1/q;->e(JJ)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_1
    check-cast v3, La1/r;

    const/4 p0, 0x1

    if-eqz v3, :cond_2

    iget-boolean p1, v3, La1/r;->d:Z

    if-ne p1, p0, :cond_2

    move v1, p0

    :cond_2
    xor-int/2addr p0, v1

    return p0
.end method

.method public static final j(Lh1/O0;I)F
    .locals 1

    const/4 v0, 0x2

    invoke-static {p1, v0}, La1/q;->f(II)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Lh1/O0;->a()F

    move-result p0

    sget p1, LV/K;->a:F

    mul-float/2addr p0, p1

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Lh1/O0;->a()F

    move-result p0

    :goto_0
    return p0
.end method

.method public static final k(La1/F;JLK4/c;LD4/a;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p4

    instance-of v1, v0, LV/J;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, LV/J;

    iget v2, v1, LV/J;->R:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, LV/J;->R:I

    goto :goto_0

    :cond_0
    new-instance v1, LV/J;

    invoke-direct {v1, v0}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object v0, v1, LV/J;->Q:Ljava/lang/Object;

    sget-object v2, LC4/a;->I:LC4/a;

    iget v3, v1, LV/J;->R:I

    sget-object v4, LV/v0;->I:LV/v0;

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    if-ne v3, v5, :cond_1

    iget-object v3, v1, LV/J;->P:Lkotlin/jvm/internal/t;

    iget-object v8, v1, LV/J;->O:La1/F;

    iget-object v9, v1, LV/J;->N:LV/v0;

    iget-object v10, v1, LV/J;->M:La1/F;

    iget-object v11, v1, LV/J;->L:LK4/c;

    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v16, v3

    move-object v3, v1

    move-object v1, v11

    move-object/from16 v11, v16

    goto :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v0, p0

    iget-object v3, v0, La1/F;->N:La1/H;

    iget-object v3, v3, La1/H;->b0:La1/j;

    move-wide/from16 v8, p1

    invoke-static {v3, v8, v9}, LV/K;->i(La1/j;J)Z

    move-result v3

    if-eqz v3, :cond_3

    move v0, v5

    :goto_1
    const/4 v7, 0x0

    goto/16 :goto_e

    :cond_3
    move-object v3, v1

    move-object v10, v4

    move-object/from16 v1, p3

    :goto_2
    new-instance v11, Lkotlin/jvm/internal/t;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    iput-wide v8, v11, Lkotlin/jvm/internal/t;->I:J

    move-object v8, v0

    move-object v9, v10

    :goto_3
    iput-object v1, v3, LV/J;->L:LK4/c;

    iput-object v0, v3, LV/J;->M:La1/F;

    iput-object v9, v3, LV/J;->N:LV/v0;

    iput-object v8, v3, LV/J;->O:La1/F;

    iput-object v11, v3, LV/J;->P:Lkotlin/jvm/internal/t;

    iput v5, v3, LV/J;->R:I

    sget-object v10, La1/k;->J:La1/k;

    invoke-virtual {v8, v10, v3}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v2, :cond_4

    return-object v2

    :cond_4
    move-object/from16 v16, v10

    move-object v10, v0

    move-object/from16 v0, v16

    :goto_4
    check-cast v0, La1/j;

    iget-object v12, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v13

    const/4 v14, 0x0

    :goto_5
    if-ge v14, v13, :cond_6

    invoke-interface {v12, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    move-object v6, v15

    check-cast v6, La1/r;

    move-object/from16 p0, v8

    iget-wide v7, v6, La1/r;->a:J

    iget-wide v5, v11, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v7, v8, v5, v6}, La1/q;->e(JJ)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v8, p0

    const/4 v5, 0x1

    goto :goto_5

    :cond_6
    move-object/from16 p0, v8

    const/4 v15, 0x0

    :goto_6
    check-cast v15, La1/r;

    if-nez v15, :cond_7

    const/4 v0, 0x1

    const/4 v15, 0x0

    goto :goto_c

    :cond_7
    invoke-static {v15}, La1/q;->c(La1/r;)Z

    move-result v5

    if-eqz v5, :cond_b

    iget-object v0, v0, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_7
    if-ge v6, v5, :cond_9

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, La1/r;

    iget-boolean v8, v8, La1/r;->d:Z

    if-eqz v8, :cond_8

    goto :goto_8

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    :cond_9
    const/4 v7, 0x0

    :goto_8
    check-cast v7, La1/r;

    if-nez v7, :cond_a

    const/4 v0, 0x1

    goto :goto_c

    :cond_a
    iget-wide v5, v7, La1/r;->a:J

    iput-wide v5, v11, Lkotlin/jvm/internal/t;->I:J

    const/4 v0, 0x1

    goto :goto_b

    :cond_b
    const/4 v0, 0x1

    invoke-static {v15, v0}, La1/q;->h(La1/r;Z)J

    move-result-wide v5

    if-nez v9, :cond_c

    invoke-static {v5, v6}, LN0/b;->d(J)F

    move-result v5

    goto :goto_a

    :cond_c
    if-ne v9, v4, :cond_d

    const-wide v7, 0xffffffffL

    and-long/2addr v5, v7

    :goto_9
    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    goto :goto_a

    :cond_d
    const/16 v7, 0x20

    shr-long/2addr v5, v7

    goto :goto_9

    :goto_a
    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-nez v5, :cond_e

    :goto_b
    move-object/from16 v8, p0

    move v5, v0

    move-object v0, v10

    goto/16 :goto_3

    :cond_e
    :goto_c
    if-nez v15, :cond_f

    :goto_d
    goto/16 :goto_1

    :cond_f
    invoke-virtual {v15}, La1/r;->b()Z

    move-result v5

    if-eqz v5, :cond_10

    goto :goto_d

    :cond_10
    invoke-static {v15}, La1/q;->c(La1/r;)Z

    move-result v5

    if-eqz v5, :cond_12

    move-object v7, v15

    :goto_e
    if-eqz v7, :cond_11

    move v5, v0

    goto :goto_f

    :cond_11
    const/4 v5, 0x0

    :goto_f
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :cond_12
    invoke-interface {v1, v15}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v5, v15, La1/r;->a:J

    move-wide/from16 v16, v5

    move v5, v0

    move-object v0, v10

    move-object v10, v9

    move-wide/from16 v8, v16

    goto/16 :goto_2
.end method
