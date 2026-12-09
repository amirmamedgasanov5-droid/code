.class public final LV/r1;
.super LD4/i;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public K:Ljava/lang/Object;

.field public L:Ljava/lang/Object;

.field public M:La1/r;

.field public N:I

.field public synthetic O:Ljava/lang/Object;

.field public final synthetic P:LU4/w;

.field public final synthetic Q:LK4/f;

.field public final synthetic R:LK4/c;

.field public final synthetic S:LK4/c;

.field public final synthetic T:LK4/c;

.field public final synthetic U:LV/y0;


# direct methods
.method public constructor <init>(LU4/w;LK4/f;LK4/c;LK4/c;LK4/c;LV/y0;LB4/d;)V
    .locals 0

    iput-object p1, p0, LV/r1;->P:LU4/w;

    iput-object p2, p0, LV/r1;->Q:LK4/f;

    iput-object p3, p0, LV/r1;->R:LK4/c;

    iput-object p4, p0, LV/r1;->S:LK4/c;

    iput-object p5, p0, LV/r1;->T:LK4/c;

    iput-object p6, p0, LV/r1;->U:LV/y0;

    invoke-direct {p0, p7}, LD4/i;-><init>(LB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 9

    new-instance v8, LV/r1;

    iget-object v5, p0, LV/r1;->T:LK4/c;

    iget-object v6, p0, LV/r1;->U:LV/y0;

    iget-object v1, p0, LV/r1;->P:LU4/w;

    iget-object v2, p0, LV/r1;->Q:LK4/f;

    iget-object v3, p0, LV/r1;->R:LK4/c;

    iget-object v4, p0, LV/r1;->S:LK4/c;

    move-object v0, v8

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, LV/r1;-><init>(LU4/w;LK4/f;LK4/c;LK4/c;LK4/c;LV/y0;LB4/d;)V

    iput-object p2, v8, LV/r1;->O:Ljava/lang/Object;

    return-object v8
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LV/r1;->N:I

    sget-object v3, LV/f0;->a:LV/f0;

    sget-object v4, Lx4/n;->a:Lx4/n;

    iget-object v5, v0, LV/r1;->U:LV/y0;

    sget-object v6, LU4/x;->L:LU4/x;

    const/4 v7, 0x3

    const/4 v9, 0x1

    sget-object v10, La1/k;->J:La1/k;

    iget-object v11, v0, LV/r1;->P:LU4/w;

    iget-object v12, v0, LV/r1;->S:LK4/c;

    iget-object v13, v0, LV/r1;->Q:LK4/f;

    iget-object v14, v0, LV/r1;->T:LK4/c;

    iget-object v15, v0, LV/r1;->R:LK4/c;

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    iget-object v1, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v1, LU4/Y;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const/4 v2, 0x0

    goto/16 :goto_a

    :pswitch_1
    iget-object v2, v0, LV/r1;->M:La1/r;

    iget-object v6, v0, LV/r1;->L:Ljava/lang/Object;

    check-cast v6, La1/r;

    iget-object v7, v0, LV/r1;->K:Ljava/lang/Object;

    check-cast v7, LU4/Y;

    iget-object v9, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v9, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v16, v3

    move-object v3, v7

    move-object v8, v9

    move-object/from16 v18, v12

    move-object v9, v14

    move-object v7, v6

    move-object/from16 v6, p1

    goto/16 :goto_9

    :pswitch_2
    iget-object v1, v0, LV/r1;->K:Ljava/lang/Object;

    check-cast v1, La1/r;

    iget-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v2, LU4/Y;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v3, v2

    move-object/from16 v18, v12

    move-object v9, v14

    move-object/from16 v2, p1

    goto/16 :goto_8

    :pswitch_3
    iget-object v2, v0, LV/r1;->L:Ljava/lang/Object;

    check-cast v2, LU4/Y;

    iget-object v7, v0, LV/r1;->K:Ljava/lang/Object;

    check-cast v7, La1/r;

    iget-object v8, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v16, v3

    move-object/from16 v18, v12

    move-object v9, v14

    move-object v3, v2

    move-object/from16 v2, p1

    goto/16 :goto_7

    :pswitch_4
    iget-object v1, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v1, LU4/Y;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    const/4 v3, 0x0

    goto/16 :goto_3

    :pswitch_5
    iget-object v2, v0, LV/r1;->L:Ljava/lang/Object;

    check-cast v2, LU4/Y;

    iget-object v7, v0, LV/r1;->K:Ljava/lang/Object;

    check-cast v7, La1/r;

    iget-object v8, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v8, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v9, p1

    move-object/from16 v17, v14

    goto/16 :goto_2

    :pswitch_6
    iget-object v2, v0, LV/r1;->K:Ljava/lang/Object;

    check-cast v2, LU4/Y;

    iget-object v7, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v7, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    move-object/from16 v17, v14

    goto :goto_1

    :pswitch_7
    iget-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v2, La1/F;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object/from16 v8, p1

    goto :goto_0

    :pswitch_8
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    check-cast v2, La1/F;

    iput-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    iput v9, v0, LV/r1;->N:I

    invoke-static {v2, v0, v7}, LV/x1;->c(La1/F;LB4/d;I)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_0

    return-object v1

    :cond_0
    :goto_0
    check-cast v8, La1/r;

    invoke-virtual {v8}, La1/r;->a()V

    sget-object v16, LV/x1;->a:LV/U;

    new-instance v7, LV/p1;

    move-object/from16 v17, v14

    const/4 v14, 0x0

    invoke-direct {v7, v5, v14}, LV/p1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v14, v6, v7, v9}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v7

    sget-object v9, LV/x1;->a:LV/U;

    if-eq v13, v9, :cond_1

    new-instance v9, LV/h1;

    invoke-direct {v9, v13, v5, v8, v14}, LV/h1;-><init>(LK4/f;LV/y0;La1/r;LB4/d;)V

    invoke-static {v11, v7, v9}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    :cond_1
    if-nez v15, :cond_3

    iput-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    iput-object v7, v0, LV/r1;->K:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, v0, LV/r1;->N:I

    invoke-static {v2, v10, v0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_2

    return-object v1

    :cond_2
    move-object/from16 v19, v7

    move-object v7, v2

    move-object/from16 v2, v19

    :goto_1
    check-cast v8, La1/r;

    goto :goto_5

    :cond_3
    iput-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    iput-object v8, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v7, v0, LV/r1;->L:Ljava/lang/Object;

    const/4 v9, 0x3

    iput v9, v0, LV/r1;->N:I

    invoke-static {v2, v10, v0}, LV/x1;->g(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_4

    return-object v1

    :cond_4
    move-object/from16 v19, v8

    move-object v8, v2

    move-object v2, v7

    move-object/from16 v7, v19

    :goto_2
    check-cast v9, LV/g0;

    invoke-static {v9, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_6

    iget-wide v6, v7, La1/r;->c:J

    new-instance v3, LN0/b;

    invoke-direct {v3, v6, v7}, LN0/b;-><init>(J)V

    invoke-interface {v15, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v2, v0, LV/r1;->O:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v3, v0, LV/r1;->L:Ljava/lang/Object;

    const/4 v6, 0x4

    iput v6, v0, LV/r1;->N:I

    invoke-static {v8, v0}, LV/x1;->a(La1/F;LD4/a;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_5

    return-object v1

    :cond_5
    move-object v1, v2

    :goto_3
    new-instance v2, LV/i1;

    invoke-direct {v2, v5, v3}, LV/i1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v1, v2}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    return-object v4

    :cond_6
    instance-of v7, v9, LV/e0;

    if-eqz v7, :cond_7

    check-cast v9, LV/e0;

    iget-object v7, v9, LV/e0;->a:La1/r;

    goto :goto_4

    :cond_7
    instance-of v7, v9, LV/d0;

    if-eqz v7, :cond_16

    const/4 v7, 0x0

    :goto_4
    move-object/from16 v19, v8

    move-object v8, v7

    move-object/from16 v7, v19

    :goto_5
    if-nez v8, :cond_8

    new-instance v9, LV/j1;

    const/4 v14, 0x0

    invoke-direct {v9, v5, v14}, LV/j1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v2, v9}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    move-result-object v2

    goto :goto_6

    :cond_8
    const/4 v14, 0x0

    invoke-virtual {v8}, La1/r;->a()V

    new-instance v9, LV/k1;

    invoke-direct {v9, v5, v14}, LV/k1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v2, v9}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    move-result-object v2

    :goto_6
    if-eqz v8, :cond_15

    if-nez v12, :cond_9

    if-eqz v17, :cond_15

    new-instance v1, LN0/b;

    iget-wide v2, v8, La1/r;->c:J

    invoke-direct {v1, v2, v3}, LN0/b;-><init>(J)V

    move-object/from16 v9, v17

    invoke-interface {v9, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_c

    :cond_9
    move-object/from16 v9, v17

    iput-object v7, v0, LV/r1;->O:Ljava/lang/Object;

    iput-object v8, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v2, v0, LV/r1;->L:Ljava/lang/Object;

    const/4 v14, 0x5

    iput v14, v0, LV/r1;->N:I

    invoke-virtual {v7}, La1/F;->M()Lh1/O0;

    move-result-object v14

    move-object/from16 v17, v2

    move-object/from16 v16, v3

    invoke-interface {v14}, Lh1/O0;->e()J

    move-result-wide v2

    new-instance v14, LV/Z0;

    move-object/from16 v18, v12

    const/4 v12, 0x0

    invoke-direct {v14, v8, v12}, LV/Z0;-><init>(La1/r;LB4/d;)V

    invoke-virtual {v7, v2, v3, v14, v0}, La1/F;->O(JLK4/e;LD4/a;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_a

    return-object v1

    :cond_a
    move-object/from16 v3, v17

    move-object/from16 v19, v8

    move-object v8, v7

    move-object/from16 v7, v19

    :goto_7
    check-cast v2, La1/r;

    if-nez v2, :cond_b

    if-eqz v9, :cond_15

    iget-wide v1, v7, La1/r;->c:J

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    invoke-interface {v9, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_c

    :cond_b
    sget-object v12, LV/x1;->a:LV/U;

    new-instance v12, LV/l1;

    const/4 v14, 0x0

    invoke-direct {v12, v3, v5, v14}, LV/l1;-><init>(LU4/Y;LV/y0;LB4/d;)V

    const/4 v3, 0x1

    invoke-static {v11, v14, v6, v12, v3}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v3

    sget-object v6, LV/x1;->a:LV/U;

    if-eq v13, v6, :cond_c

    new-instance v6, LV/m1;

    invoke-direct {v6, v13, v5, v2, v14}, LV/m1;-><init>(LK4/f;LV/y0;La1/r;LB4/d;)V

    invoke-static {v11, v3, v6}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    :cond_c
    if-nez v15, :cond_e

    iput-object v3, v0, LV/r1;->O:Ljava/lang/Object;

    iput-object v7, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v14, v0, LV/r1;->L:Ljava/lang/Object;

    const/4 v2, 0x6

    iput v2, v0, LV/r1;->N:I

    invoke-static {v8, v10, v0}, LV/x1;->h(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_d

    return-object v1

    :cond_d
    move-object v1, v7

    :goto_8
    check-cast v2, La1/r;

    move-object v14, v2

    goto :goto_b

    :cond_e
    iput-object v8, v0, LV/r1;->O:Ljava/lang/Object;

    iput-object v3, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v7, v0, LV/r1;->L:Ljava/lang/Object;

    iput-object v2, v0, LV/r1;->M:La1/r;

    const/4 v6, 0x7

    iput v6, v0, LV/r1;->N:I

    invoke-static {v8, v10, v0}, LV/x1;->g(La1/F;La1/k;LD4/a;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_f

    return-object v1

    :cond_f
    :goto_9
    check-cast v6, LV/g0;

    move-object/from16 v10, v16

    invoke-static {v6, v10}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_11

    iget-wide v6, v2, La1/r;->c:J

    new-instance v2, LN0/b;

    invoke-direct {v2, v6, v7}, LN0/b;-><init>(J)V

    invoke-interface {v15, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object v3, v0, LV/r1;->O:Ljava/lang/Object;

    const/4 v2, 0x0

    iput-object v2, v0, LV/r1;->K:Ljava/lang/Object;

    iput-object v2, v0, LV/r1;->L:Ljava/lang/Object;

    iput-object v2, v0, LV/r1;->M:La1/r;

    const/16 v6, 0x8

    iput v6, v0, LV/r1;->N:I

    invoke-static {v8, v0}, LV/x1;->a(La1/F;LD4/a;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_10

    return-object v1

    :cond_10
    move-object v1, v3

    :goto_a
    new-instance v3, LV/q1;

    invoke-direct {v3, v5, v2}, LV/q1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v1, v3}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    return-object v4

    :cond_11
    instance-of v1, v6, LV/e0;

    if-eqz v1, :cond_12

    check-cast v6, LV/e0;

    iget-object v14, v6, LV/e0;->a:La1/r;

    move-object v1, v7

    goto :goto_b

    :cond_12
    instance-of v1, v6, LV/d0;

    if-eqz v1, :cond_14

    move-object v1, v7

    const/4 v14, 0x0

    :goto_b
    if-eqz v14, :cond_13

    invoke-virtual {v14}, La1/r;->a()V

    new-instance v1, LV/n1;

    const/4 v2, 0x0

    invoke-direct {v1, v5, v2}, LV/n1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v3, v1}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    new-instance v1, LN0/b;

    iget-wide v2, v14, La1/r;->c:J

    invoke-direct {v1, v2, v3}, LN0/b;-><init>(J)V

    move-object/from16 v2, v18

    invoke-interface {v2, v1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_13
    const/4 v2, 0x0

    new-instance v6, LV/o1;

    invoke-direct {v6, v5, v2}, LV/o1;-><init>(LV/y0;LB4/d;)V

    invoke-static {v11, v3, v6}, LV/x1;->f(LU4/w;LU4/Y;LK4/e;)LU4/o0;

    if-eqz v9, :cond_15

    iget-wide v1, v1, La1/r;->c:J

    new-instance v3, LN0/b;

    invoke-direct {v3, v1, v2}, LN0/b;-><init>(J)V

    invoke-interface {v9, v3}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_14
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_15
    :goto_c
    return-object v4

    :cond_16
    new-instance v1, LD2/c;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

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

    invoke-virtual {p0, p2, p1}, LV/r1;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LV/r1;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LV/r1;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
