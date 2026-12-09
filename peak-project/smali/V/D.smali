.class public final LV/D;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;

.field public M:Ljava/lang/Object;

.field public N:Lkotlin/jvm/internal/t;

.field public O:LP3/W7;

.field public P:La1/r;

.field public Q:Z

.field public R:F

.field public S:I

.field public synthetic T:Ljava/lang/Object;

.field public final synthetic U:LK4/a;

.field public final synthetic V:Lkotlin/jvm/internal/t;

.field public final synthetic W:LV/v0;

.field public final synthetic X:LK4/f;

.field public final synthetic Y:LK4/e;

.field public final synthetic Z:LK4/a;

.field public final synthetic a0:LK4/c;


# direct methods
.method public constructor <init>(LK4/a;Lkotlin/jvm/internal/t;LV/v0;LK4/f;LK4/e;LK4/a;LK4/c;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/D;->U:LK4/a;

    iput-object p2, p0, LV/D;->V:Lkotlin/jvm/internal/t;

    iput-object p3, p0, LV/D;->W:LV/v0;

    iput-object p4, p0, LV/D;->X:LK4/f;

    iput-object p5, p0, LV/D;->Y:LK4/e;

    iput-object p6, p0, LV/D;->Z:LK4/a;

    iput-object p7, p0, LV/D;->a0:LK4/c;

    invoke-direct {p0, p8}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 10

    new-instance v9, LV/D;

    iget-object v6, p0, LV/D;->Z:LK4/a;

    iget-object v7, p0, LV/D;->a0:LK4/c;

    iget-object v1, p0, LV/D;->U:LK4/a;

    iget-object v2, p0, LV/D;->V:Lkotlin/jvm/internal/t;

    iget-object v3, p0, LV/D;->W:LV/v0;

    iget-object v4, p0, LV/D;->X:LK4/f;

    iget-object v5, p0, LV/D;->Y:LK4/e;

    move-object v0, v9

    move-object v8, p1

    invoke-direct/range {v0 .. v8}, LV/D;-><init>(LK4/a;Lkotlin/jvm/internal/t;LV/v0;LK4/f;LK4/e;LK4/a;LK4/c;LB4/d;)V

    iput-object p2, v9, LV/D;->T:Ljava/lang/Object;

    return-object v9
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 25

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/D;->S:I

    iget-object v3, v0, LV/D;->V:Lkotlin/jvm/internal/t;

    sget-object v4, La1/k;->K:La1/k;

    sget-object v5, La1/k;->J:La1/k;

    const/4 v6, 0x1

    iget-object v11, v0, LV/D;->W:LV/v0;

    const/4 v14, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v2, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iget-object v3, v0, LV/D;->M:Ljava/lang/Object;

    check-cast v3, La1/F;

    iget-object v4, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v4, LV/v0;

    iget-object v7, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v7, LK4/e;

    iget-object v8, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v6, p1

    const/4 v15, 0x0

    goto/16 :goto_25

    :pswitch_1
    iget v2, v0, LV/D;->R:F

    iget-object v7, v0, LV/D;->P:La1/r;

    iget-object v8, v0, LV/D;->O:LP3/W7;

    iget-object v9, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iget-object v10, v0, LV/D;->M:Ljava/lang/Object;

    check-cast v10, Lkotlin/jvm/internal/t;

    iget-object v15, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v15, La1/F;

    iget-object v12, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v12, La1/r;

    iget-object v13, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v13, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v22, v5

    move-object v6, v9

    move-object v3, v10

    move-object/from16 v21, v11

    move-object v9, v15

    const-wide v14, 0x7fffffff7fffffffL

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    move v5, v2

    move-object v10, v8

    move-object v8, v12

    move-object v2, v13

    const-wide/16 v12, 0x0

    goto/16 :goto_21

    :pswitch_2
    iget v2, v0, LV/D;->R:F

    iget-object v7, v0, LV/D;->O:LP3/W7;

    iget-object v8, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iget-object v9, v0, LV/D;->M:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/t;

    iget-object v10, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v10, La1/F;

    iget-object v12, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v12, La1/r;

    iget-object v13, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v13, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object v6, v8

    move-object v3, v9

    move-object v8, v10

    move-object/from16 v10, p1

    move-object v9, v7

    move-object v7, v12

    move-object v12, v5

    move v5, v2

    move-object v2, v13

    goto/16 :goto_1a

    :pswitch_3
    iget-object v2, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v2, La1/r;

    iget-object v7, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v7, La1/r;

    iget-object v8, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v20, v5

    move-object/from16 v21, v11

    move-object/from16 v3, p1

    goto/16 :goto_13

    :pswitch_4
    iget v2, v0, LV/D;->R:F

    iget-object v7, v0, LV/D;->P:La1/r;

    iget-object v8, v0, LV/D;->O:LP3/W7;

    iget-object v9, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iget-object v10, v0, LV/D;->M:Ljava/lang/Object;

    check-cast v10, Lkotlin/jvm/internal/t;

    iget-object v12, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v12, La1/F;

    iget-object v13, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v13, La1/r;

    iget-object v15, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v15, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v3

    move-object/from16 v20, v5

    move-object/from16 v21, v11

    move-object/from16 v23, v12

    move-object v12, v8

    move-object/from16 v8, v23

    move-object/from16 v24, v13

    move-object v13, v10

    move-object/from16 v10, v24

    goto/16 :goto_d

    :pswitch_5
    iget v2, v0, LV/D;->R:F

    iget-object v7, v0, LV/D;->O:LP3/W7;

    iget-object v8, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iget-object v9, v0, LV/D;->M:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/t;

    iget-object v10, v0, LV/D;->L:Ljava/lang/Object;

    check-cast v10, La1/F;

    iget-object v12, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v12, La1/r;

    iget-object v13, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v13, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v15, p1

    move-object/from16 v23, v12

    move-object v12, v7

    move-object v7, v8

    move-object v8, v10

    move-object/from16 v10, v23

    move-object/from16 v24, v13

    move-object v13, v9

    move-object/from16 v9, v24

    goto/16 :goto_5

    :pswitch_6
    iget-boolean v2, v0, LV/D;->Q:Z

    iget-object v7, v0, LV/D;->K:Ljava/lang/Object;

    check-cast v7, La1/r;

    iget-object v8, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    goto :goto_1

    :pswitch_7
    iget-object v2, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v7, p1

    :cond_0
    move-object v8, v2

    goto :goto_0

    :pswitch_8
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LV/D;->T:Ljava/lang/Object;

    check-cast v2, La1/F;

    sget-object v7, La1/k;->I:La1/k;

    iput-object v2, v0, LV/D;->T:Ljava/lang/Object;

    iput v6, v0, LV/D;->S:I

    invoke-static {v2, v14, v7, v0}, LV/x1;->b(La1/F;ZLa1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_0

    return-object v1

    :goto_0
    check-cast v7, La1/r;

    iget-object v2, v0, LV/D;->U:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v7}, La1/r;->a()V

    :cond_1
    iput-object v8, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->K:Ljava/lang/Object;

    iput-boolean v2, v0, LV/D;->Q:Z

    const/4 v9, 0x2

    iput v9, v0, LV/D;->S:I

    invoke-static {v8, v0, v9}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_2

    return-object v1

    :cond_2
    :goto_1
    check-cast v9, La1/r;

    const-wide/16 v12, 0x0

    iput-wide v12, v3, Lkotlin/jvm/internal/t;->I:J

    if-eqz v2, :cond_13

    :goto_2
    iget-wide v12, v9, La1/r;->a:J

    iget-object v2, v8, La1/F;->N:La1/H;

    iget-object v2, v2, La1/H;->b0:La1/j;

    invoke-static {v2, v12, v13}, LV/K;->i(La1/j;J)Z

    move-result v2

    if-eqz v2, :cond_3

    move-object/from16 v18, v3

    move-object/from16 v20, v5

    move-object/from16 v21, v11

    :goto_3
    const/4 v3, 0x0

    goto/16 :goto_e

    :cond_3
    invoke-virtual {v8}, La1/F;->M()Lh1/O0;

    move-result-object v2

    iget v7, v9, La1/r;->i:I

    invoke-static {v2, v7}, LV/K;->j(Lh1/O0;I)F

    move-result v2

    new-instance v7, Lkotlin/jvm/internal/t;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    iput-wide v12, v7, Lkotlin/jvm/internal/t;->I:J

    new-instance v10, LP3/W7;

    const-wide/16 v12, 0x0

    invoke-direct {v10, v12, v13, v11}, LP3/W7;-><init>(JLjava/lang/Object;)V

    move-object v13, v3

    move-object v12, v10

    move-object v10, v9

    move-object v9, v8

    :goto_4
    iput-object v9, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v10, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v8, v0, LV/D;->L:Ljava/lang/Object;

    iput-object v13, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iput-object v12, v0, LV/D;->O:LP3/W7;

    const/4 v15, 0x0

    iput-object v15, v0, LV/D;->P:La1/r;

    iput v2, v0, LV/D;->R:F

    const/4 v15, 0x3

    iput v15, v0, LV/D;->S:I

    invoke-virtual {v8, v5, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v1, :cond_4

    return-object v1

    :cond_4
    :goto_5
    check-cast v15, La1/j;

    iget-object v6, v15, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v14

    move-object/from16 v18, v3

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v14, :cond_6

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 p1, v6

    move-object/from16 v6, v19

    check-cast v6, La1/r;

    move-object/from16 v20, v5

    iget-wide v5, v6, La1/r;->a:J

    move-object/from16 v22, v10

    move-object/from16 v21, v11

    iget-wide v10, v7, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v5, v6, v10, v11}, La1/q;->e(JJ)Z

    move-result v5

    if-eqz v5, :cond_5

    goto :goto_7

    :cond_5
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v6, p1

    move-object/from16 v5, v20

    move-object/from16 v11, v21

    move-object/from16 v10, v22

    goto :goto_6

    :cond_6
    move-object/from16 v20, v5

    move-object/from16 v22, v10

    move-object/from16 v21, v11

    const/16 v19, 0x0

    :goto_7
    move-object/from16 v3, v19

    check-cast v3, La1/r;

    if-nez v3, :cond_7

    :goto_8
    move-object v8, v9

    move-object/from16 v9, v22

    goto :goto_3

    :cond_7
    invoke-virtual {v3}, La1/r;->b()Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_8

    :cond_8
    invoke-static {v3}, La1/q;->c(La1/r;)Z

    move-result v5

    if-eqz v5, :cond_c

    iget-object v3, v15, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_9
    if-ge v6, v5, :cond_a

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, La1/r;

    iget-boolean v11, v11, La1/r;->d:Z

    if-eqz v11, :cond_9

    goto :goto_a

    :cond_9
    add-int/lit8 v6, v6, 0x1

    goto :goto_9

    :cond_a
    const/4 v10, 0x0

    :goto_a
    check-cast v10, La1/r;

    if-nez v10, :cond_b

    goto :goto_8

    :cond_b
    iget-wide v5, v10, La1/r;->a:J

    iput-wide v5, v7, Lkotlin/jvm/internal/t;->I:J

    goto :goto_b

    :cond_c
    invoke-virtual {v12, v3, v2}, LP3/W7;->b(La1/r;F)J

    move-result-wide v5

    const-wide v10, 0x7fffffff7fffffffL

    and-long v14, v5, v10

    const-wide v10, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v14, v14, v10

    if-eqz v14, :cond_e

    invoke-virtual {v3}, La1/r;->a()V

    iput-wide v5, v13, Lkotlin/jvm/internal/t;->I:J

    invoke-virtual {v3}, La1/r;->b()Z

    move-result v5

    if-eqz v5, :cond_d

    move-object v8, v9

    move-object/from16 v9, v22

    goto :goto_e

    :cond_d
    const-wide/16 v5, 0x0

    iput-wide v5, v12, LP3/W7;->I:J

    :goto_b
    move-object/from16 v3, v18

    move-object/from16 v5, v20

    move-object/from16 v11, v21

    move-object/from16 v10, v22

    :goto_c
    const/4 v6, 0x1

    const/4 v14, 0x0

    goto/16 :goto_4

    :cond_e
    iput-object v9, v0, LV/D;->T:Ljava/lang/Object;

    move-object/from16 v10, v22

    iput-object v10, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v8, v0, LV/D;->L:Ljava/lang/Object;

    iput-object v13, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iput-object v12, v0, LV/D;->O:LP3/W7;

    iput-object v3, v0, LV/D;->P:La1/r;

    iput v2, v0, LV/D;->R:F

    const/4 v5, 0x4

    iput v5, v0, LV/D;->S:I

    invoke-virtual {v8, v4, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_f

    return-object v1

    :cond_f
    move-object v15, v9

    move-object v9, v7

    move-object v7, v3

    :goto_d
    invoke-virtual {v7}, La1/r;->b()Z

    move-result v3

    if-eqz v3, :cond_12

    move-object v9, v10

    move-object v8, v15

    goto/16 :goto_3

    :goto_e
    if-eqz v3, :cond_11

    invoke-virtual {v3}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_f

    :cond_10
    move-object/from16 v3, v18

    move-object/from16 v5, v20

    move-object/from16 v11, v21

    const/4 v6, 0x1

    const/4 v14, 0x0

    goto/16 :goto_2

    :cond_11
    :goto_f
    move-object v7, v3

    goto :goto_10

    :cond_12
    move-object v7, v9

    move-object v9, v15

    move-object/from16 v3, v18

    move-object/from16 v5, v20

    move-object/from16 v11, v21

    goto :goto_c

    :cond_13
    move-object/from16 v18, v3

    move-object/from16 v20, v5

    move-object/from16 v21, v11

    :goto_10
    if-nez v7, :cond_2a

    iget-object v2, v8, La1/F;->N:La1/H;

    iget-object v2, v2, La1/H;->b0:La1/j;

    iget-object v2, v2, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_11
    if-ge v5, v3, :cond_2a

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_29

    move-object v2, v7

    move-object v7, v9

    :goto_12
    iput-object v8, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v2, v0, LV/D;->L:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v3, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iput-object v3, v0, LV/D;->O:LP3/W7;

    iput-object v3, v0, LV/D;->P:La1/r;

    const/4 v3, 0x5

    iput v3, v0, LV/D;->S:I

    invoke-virtual {v8, v4, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_14

    return-object v1

    :cond_14
    :goto_13
    check-cast v3, La1/j;

    iget-object v5, v3, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v5}, Ljava/util/Collection;->size()I

    move-result v6

    const/4 v9, 0x0

    :goto_14
    iget-object v10, v3, La1/j;->a:Ljava/lang/Object;

    if-ge v9, v6, :cond_17

    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, La1/r;

    invoke-virtual {v11}, La1/r;->b()Z

    move-result v11

    if-eqz v11, :cond_16

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v3, :cond_17

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_15

    goto :goto_12

    :cond_15
    add-int/lit8 v5, v5, 0x1

    goto :goto_15

    :cond_16
    add-int/lit8 v9, v9, 0x1

    goto :goto_14

    :cond_17
    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_16
    if-ge v5, v3, :cond_28

    invoke-interface {v10, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, La1/r;

    iget-boolean v6, v6, La1/r;->d:Z

    if-eqz v6, :cond_27

    invoke-static {v10}, Ly4/l;->r(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, La1/r;

    if-eqz v2, :cond_18

    iget-wide v12, v2, La1/r;->c:J

    goto :goto_17

    :cond_18
    const-wide/16 v12, 0x0

    :goto_17
    iget-wide v2, v7, La1/r;->c:J

    invoke-static {v12, v13, v2, v3}, LN0/b;->g(JJ)J

    move-result-wide v2

    iget-object v5, v8, La1/F;->N:La1/H;

    iget-object v5, v5, La1/H;->b0:La1/j;

    iget-wide v9, v7, La1/r;->a:J

    invoke-static {v5, v9, v10}, LV/K;->i(La1/j;J)Z

    move-result v5

    if-eqz v5, :cond_19

    move-object v9, v7

    move-object/from16 v22, v20

    :goto_18
    const/4 v7, 0x0

    const-wide/16 v12, 0x0

    const-wide v14, 0x7fffffff7fffffffL

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    goto/16 :goto_22

    :cond_19
    invoke-virtual {v8}, La1/F;->M()Lh1/O0;

    move-result-object v5

    iget v6, v7, La1/r;->i:I

    invoke-static {v5, v6}, LV/K;->j(Lh1/O0;I)F

    move-result v5

    new-instance v6, Lkotlin/jvm/internal/t;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-wide v9, v6, Lkotlin/jvm/internal/t;->I:J

    new-instance v9, LP3/W7;

    move-object/from16 v11, v21

    invoke-direct {v9, v2, v3, v11}, LP3/W7;-><init>(JLjava/lang/Object;)V

    move-object v2, v8

    move-object/from16 v3, v18

    :goto_19
    iput-object v2, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v8, v0, LV/D;->L:Ljava/lang/Object;

    iput-object v3, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v6, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iput-object v9, v0, LV/D;->O:LP3/W7;

    const/4 v10, 0x0

    iput-object v10, v0, LV/D;->P:La1/r;

    iput v5, v0, LV/D;->R:F

    const/4 v10, 0x6

    iput v10, v0, LV/D;->S:I

    move-object/from16 v12, v20

    invoke-virtual {v8, v12, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_1a

    return-object v1

    :cond_1a
    :goto_1a
    check-cast v10, La1/j;

    iget-object v13, v10, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v13}, Ljava/util/Collection;->size()I

    move-result v14

    const/4 v15, 0x0

    :goto_1b
    if-ge v15, v14, :cond_1c

    invoke-interface {v13, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v21, v11

    move-object/from16 v11, v19

    check-cast v11, La1/r;

    move-object/from16 v20, v13

    move/from16 p1, v14

    iget-wide v13, v11, La1/r;->a:J

    move-object/from16 v22, v12

    iget-wide v11, v6, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v13, v14, v11, v12}, La1/q;->e(JJ)Z

    move-result v11

    if-eqz v11, :cond_1b

    move-object/from16 v15, v19

    goto :goto_1c

    :cond_1b
    add-int/lit8 v15, v15, 0x1

    move/from16 v14, p1

    move-object/from16 v13, v20

    move-object/from16 v11, v21

    move-object/from16 v12, v22

    goto :goto_1b

    :cond_1c
    move-object/from16 v21, v11

    move-object/from16 v22, v12

    const/4 v15, 0x0

    :goto_1c
    move-object v11, v15

    check-cast v11, La1/r;

    if-nez v11, :cond_1d

    :goto_1d
    move-object v8, v2

    move-object v9, v7

    goto/16 :goto_18

    :cond_1d
    invoke-virtual {v11}, La1/r;->b()Z

    move-result v12

    if-eqz v12, :cond_1e

    goto :goto_1d

    :cond_1e
    invoke-static {v11}, La1/q;->c(La1/r;)Z

    move-result v12

    if-eqz v12, :cond_22

    iget-object v10, v10, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v10}, Ljava/util/Collection;->size()I

    move-result v11

    const/4 v12, 0x0

    :goto_1e
    if-ge v12, v11, :cond_20

    invoke-interface {v10, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    move-object v13, v15

    check-cast v13, La1/r;

    iget-boolean v13, v13, La1/r;->d:Z

    if-eqz v13, :cond_1f

    goto :goto_1f

    :cond_1f
    add-int/lit8 v12, v12, 0x1

    goto :goto_1e

    :cond_20
    const/4 v15, 0x0

    :goto_1f
    check-cast v15, La1/r;

    if-nez v15, :cond_21

    goto :goto_1d

    :cond_21
    iget-wide v10, v15, La1/r;->a:J

    iput-wide v10, v6, Lkotlin/jvm/internal/t;->I:J

    const-wide/16 v12, 0x0

    const-wide v14, 0x7fffffff7fffffffL

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    goto :goto_20

    :cond_22
    invoke-virtual {v9, v11, v5}, LP3/W7;->b(La1/r;F)J

    move-result-wide v12

    const-wide v14, 0x7fffffff7fffffffL

    and-long/2addr v12, v14

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v10, v12, v16

    if-eqz v10, :cond_24

    invoke-virtual {v11}, La1/r;->a()V

    const/4 v10, 0x0

    invoke-static {v11, v10}, La1/q;->h(La1/r;Z)J

    move-result-wide v12

    iput-wide v12, v3, Lkotlin/jvm/internal/t;->I:J

    invoke-virtual {v11}, La1/r;->b()Z

    move-result v10

    if-eqz v10, :cond_23

    move-object v8, v2

    move-object v9, v7

    move-object v7, v11

    const-wide/16 v12, 0x0

    goto :goto_22

    :cond_23
    const-wide/16 v12, 0x0

    iput-wide v12, v9, LP3/W7;->I:J

    :goto_20
    move-object/from16 v11, v21

    move-object/from16 v20, v22

    goto/16 :goto_19

    :cond_24
    const-wide/16 v12, 0x0

    iput-object v2, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v8, v0, LV/D;->L:Ljava/lang/Object;

    iput-object v3, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v6, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    iput-object v9, v0, LV/D;->O:LP3/W7;

    iput-object v11, v0, LV/D;->P:La1/r;

    iput v5, v0, LV/D;->R:F

    const/4 v10, 0x7

    iput v10, v0, LV/D;->S:I

    invoke-virtual {v8, v4, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v10

    if-ne v10, v1, :cond_25

    return-object v1

    :cond_25
    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object v7, v11

    :goto_21
    invoke-virtual {v7}, La1/r;->b()Z

    move-result v7

    if-eqz v7, :cond_26

    move-object v9, v8

    const/4 v7, 0x0

    move-object v8, v2

    :goto_22
    move-object/from16 v20, v22

    goto/16 :goto_10

    :cond_26
    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    goto :goto_20

    :cond_27
    move-object/from16 v22, v20

    const-wide/16 v12, 0x0

    const-wide v14, 0x7fffffff7fffffffL

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_16

    :cond_28
    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    move-object v9, v7

    move-object v7, v2

    goto/16 :goto_10

    :cond_29
    move-object/from16 v22, v20

    const-wide/16 v12, 0x0

    const-wide v14, 0x7fffffff7fffffffL

    const-wide v16, 0x7fc000007fc00000L    # 2.247117487993712E307

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_11

    :cond_2a
    move-object/from16 v22, v20

    if-eqz v7, :cond_3b

    move-object/from16 v2, v18

    iget-wide v3, v2, Lkotlin/jvm/internal/t;->I:J

    new-instance v5, LN0/b;

    invoke-direct {v5, v3, v4}, LN0/b;-><init>(J)V

    iget-object v3, v0, LV/D;->X:LK4/f;

    invoke-interface {v3, v9, v7, v5}, LK4/f;->d(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v2, v2, Lkotlin/jvm/internal/t;->I:J

    new-instance v4, LN0/b;

    invoke-direct {v4, v2, v3}, LN0/b;-><init>(J)V

    iget-object v2, v0, LV/D;->Y:LK4/e;

    invoke-interface {v2, v7, v4}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v8, La1/F;->N:La1/H;

    iget-object v3, v3, La1/H;->b0:La1/j;

    iget-wide v4, v7, La1/r;->a:J

    invoke-static {v3, v4, v5}, LV/K;->i(La1/j;J)Z

    move-result v3

    if-eqz v3, :cond_2b

    const/4 v15, 0x0

    goto/16 :goto_2f

    :cond_2b
    const/4 v15, 0x0

    :goto_23
    new-instance v3, Lkotlin/jvm/internal/t;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-wide v4, v3, Lkotlin/jvm/internal/t;->I:J

    move-object v7, v2

    move-object v2, v3

    move-object v3, v8

    move-object v4, v15

    :goto_24
    iput-object v8, v0, LV/D;->T:Ljava/lang/Object;

    iput-object v7, v0, LV/D;->K:Ljava/lang/Object;

    iput-object v4, v0, LV/D;->L:Ljava/lang/Object;

    iput-object v3, v0, LV/D;->M:Ljava/lang/Object;

    iput-object v2, v0, LV/D;->N:Lkotlin/jvm/internal/t;

    const/4 v15, 0x0

    iput-object v15, v0, LV/D;->O:LP3/W7;

    iput-object v15, v0, LV/D;->P:La1/r;

    const/16 v5, 0x8

    iput v5, v0, LV/D;->S:I

    move-object/from16 v5, v22

    invoke-virtual {v3, v5, v0}, La1/F;->c(La1/k;LB4/d;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_2c

    return-object v1

    :cond_2c
    :goto_25
    check-cast v6, La1/j;

    iget-object v9, v6, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v9}, Ljava/util/Collection;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_26
    if-ge v11, v10, :cond_2e

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, La1/r;

    iget-wide v13, v13, La1/r;->a:J

    move-object/from16 p1, v8

    move-object/from16 v16, v9

    iget-wide v8, v2, Lkotlin/jvm/internal/t;->I:J

    invoke-static {v13, v14, v8, v9}, La1/q;->e(JJ)Z

    move-result v8

    if-eqz v8, :cond_2d

    goto :goto_27

    :cond_2d
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v8, p1

    move-object/from16 v9, v16

    goto :goto_26

    :cond_2e
    move-object/from16 p1, v8

    move-object v12, v15

    :goto_27
    move-object v8, v12

    check-cast v8, La1/r;

    if-nez v8, :cond_2f

    move-object v8, v15

    :goto_28
    const/4 v6, 0x1

    goto :goto_2e

    :cond_2f
    invoke-static {v8}, La1/q;->c(La1/r;)Z

    move-result v9

    if-eqz v9, :cond_33

    iget-object v6, v6, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v6}, Ljava/util/Collection;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_29
    if-ge v10, v9, :cond_31

    invoke-interface {v6, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    move-object v12, v11

    check-cast v12, La1/r;

    iget-boolean v12, v12, La1/r;->d:Z

    if-eqz v12, :cond_30

    goto :goto_2a

    :cond_30
    add-int/lit8 v10, v10, 0x1

    goto :goto_29

    :cond_31
    move-object v11, v15

    :goto_2a
    check-cast v11, La1/r;

    if-nez v11, :cond_32

    goto :goto_28

    :cond_32
    iget-wide v8, v11, La1/r;->a:J

    iput-wide v8, v2, Lkotlin/jvm/internal/t;->I:J

    const/4 v6, 0x1

    goto :goto_2d

    :cond_33
    const/4 v6, 0x1

    invoke-static {v8, v6}, La1/q;->h(La1/r;Z)J

    move-result-wide v9

    if-nez v4, :cond_34

    invoke-static {v9, v10}, LN0/b;->d(J)F

    move-result v9

    goto :goto_2c

    :cond_34
    sget-object v11, LV/v0;->I:LV/v0;

    if-ne v4, v11, :cond_35

    const-wide v11, 0xffffffffL

    and-long/2addr v9, v11

    :goto_2b
    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    goto :goto_2c

    :cond_35
    const/16 v11, 0x20

    shr-long/2addr v9, v11

    goto :goto_2b

    :goto_2c
    const/4 v10, 0x0

    cmpg-float v9, v9, v10

    if-nez v9, :cond_36

    :goto_2d
    move-object/from16 v8, p1

    move-object/from16 v22, v5

    goto/16 :goto_24

    :cond_36
    :goto_2e
    if-nez v8, :cond_37

    goto :goto_2f

    :cond_37
    invoke-virtual {v8}, La1/r;->b()Z

    move-result v2

    if-eqz v2, :cond_38

    goto :goto_2f

    :cond_38
    invoke-static {v8}, La1/q;->c(La1/r;)Z

    move-result v2

    if-eqz v2, :cond_3a

    move-object v15, v8

    :goto_2f
    if-nez v15, :cond_39

    iget-object v1, v0, LV/D;->Z:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_30

    :cond_39
    iget-object v1, v0, LV/D;->a0:LK4/c;

    invoke-interface {v1, v15}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_30

    :cond_3a
    const/4 v2, 0x0

    invoke-static {v8, v2}, La1/q;->h(La1/r;Z)J

    move-result-wide v9

    new-instance v3, LN0/b;

    invoke-direct {v3, v9, v10}, LN0/b;-><init>(J)V

    invoke-interface {v7, v8, v3}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v8}, La1/r;->a()V

    iget-wide v8, v8, La1/r;->a:J

    move-object v15, v4

    move-object/from16 v22, v5

    move-object v2, v7

    move-wide v4, v8

    move-object/from16 v8, p1

    goto/16 :goto_23

    :cond_3b
    :goto_30
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, La1/F;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LV/D;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/D;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/D;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
