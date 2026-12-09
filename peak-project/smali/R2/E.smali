.class public final LR2/E;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:LR/c;

.field public N:I

.field public O:I

.field public P:I

.field public Q:I

.field public R:I

.field public synthetic S:Ljava/lang/Object;

.field public final synthetic T:LR2/b;

.field public final synthetic U:LR/c;

.field public final synthetic V:LR/c;

.field public final synthetic W:LR/c;

.field public final synthetic X:LR/c;

.field public final synthetic Y:LR/c;

.field public final synthetic Z:LL2/j;

.field public final synthetic a0:LR/c;

.field public final synthetic b0:LR/c;

.field public final synthetic c0:Lv0/Y;


# direct methods
.method public constructor <init>(LR2/b;LR/c;LR/c;LR/c;LR/c;LR/c;LL2/j;LR/c;LR/c;Lv0/Y;LB4/d;)V
    .locals 0

    iput-object p1, p0, LR2/E;->T:LR2/b;

    iput-object p2, p0, LR2/E;->U:LR/c;

    iput-object p3, p0, LR2/E;->V:LR/c;

    iput-object p4, p0, LR2/E;->W:LR/c;

    iput-object p5, p0, LR2/E;->X:LR/c;

    iput-object p6, p0, LR2/E;->Y:LR/c;

    iput-object p7, p0, LR2/E;->Z:LL2/j;

    iput-object p8, p0, LR2/E;->a0:LR/c;

    iput-object p9, p0, LR2/E;->b0:LR/c;

    iput-object p10, p0, LR2/E;->c0:Lv0/Y;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 13

    new-instance v12, LR2/E;

    iget-object v10, p0, LR2/E;->c0:Lv0/Y;

    iget-object v7, p0, LR2/E;->Z:LL2/j;

    iget-object v8, p0, LR2/E;->a0:LR/c;

    iget-object v1, p0, LR2/E;->T:LR2/b;

    iget-object v2, p0, LR2/E;->U:LR/c;

    iget-object v3, p0, LR2/E;->V:LR/c;

    iget-object v4, p0, LR2/E;->W:LR/c;

    iget-object v5, p0, LR2/E;->X:LR/c;

    iget-object v6, p0, LR2/E;->Y:LR/c;

    iget-object v9, p0, LR2/E;->b0:LR/c;

    move-object v0, v12

    move-object v11, p1

    invoke-direct/range {v0 .. v11}, LR2/E;-><init>(LR2/b;LR/c;LR/c;LR/c;LR/c;LR/c;LL2/j;LR/c;LR/c;Lv0/Y;LB4/d;)V

    iput-object p2, v12, LR2/E;->S:Ljava/lang/Object;

    return-object v12
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v7, p0

    iget-object v0, v7, LR2/E;->S:Ljava/lang/Object;

    check-cast v0, LU4/w;

    sget-object v8, LC4/a;->I:LC4/a;

    iget v1, v7, LR2/E;->R:I

    const/4 v2, 0x3

    const/4 v9, 0x0

    const/high16 v3, 0x43820000    # 260.0f

    iget-object v4, v7, LR2/E;->X:LR/c;

    iget-object v5, v7, LR2/E;->W:LR/c;

    const/16 v10, 0x3c

    const/4 v11, 0x1

    const/4 v12, 0x4

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v6, 0x2

    packed-switch v1, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_a

    :pswitch_1
    iget v0, v7, LR2/E;->O:I

    iget v1, v7, LR2/E;->N:I

    iget-object v2, v7, LR2/E;->M:LR/c;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v4, v1

    move-object/from16 v16, v2

    move v13, v6

    goto/16 :goto_2

    :pswitch_2
    iget v0, v7, LR2/E;->Q:I

    iget v1, v7, LR2/E;->P:I

    iget v2, v7, LR2/E;->O:I

    iget v3, v7, LR2/E;->N:I

    iget-object v4, v7, LR2/E;->M:LR/c;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move-object v5, v4

    move v13, v6

    move v6, v2

    move v4, v3

    goto/16 :goto_1

    :pswitch_3
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_4
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v13

    move v13, v6

    goto/16 :goto_4

    :pswitch_5
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v13

    move v13, v6

    goto/16 :goto_3

    :pswitch_6
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_7
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v13

    goto/16 :goto_8

    :pswitch_8
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v13

    goto/16 :goto_7

    :pswitch_9
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    move v10, v13

    move v13, v6

    goto/16 :goto_6

    :pswitch_a
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v1, v7, LR2/E;->T:LR2/b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-eqz v1, :cond_9

    if-eq v1, v11, :cond_8

    iget-object v3, v7, LR2/E;->Z:LL2/j;

    if-eq v1, v6, :cond_4

    if-ne v1, v2, :cond_3

    invoke-virtual {v3}, LL2/j;->a()V

    iget-object v0, v7, LR2/E;->b0:LR/c;

    move-object v13, v0

    move v4, v2

    move v5, v15

    :goto_0
    if-ge v5, v4, :cond_2

    new-instance v1, Ljava/lang/Float;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {v1, v0}, Ljava/lang/Float;-><init>(F)V

    sget-object v0, LR/y;->b:LD/c;

    invoke-static {v10, v15, v0, v6}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput-object v13, v7, LR2/E;->M:LR/c;

    iput v4, v7, LR2/E;->N:I

    iput v5, v7, LR2/E;->O:I

    iput v5, v7, LR2/E;->P:I

    iput v15, v7, LR2/E;->Q:I

    const/16 v0, 0xa

    iput v0, v7, LR2/E;->R:I

    const/16 v16, 0x0

    const/16 v17, 0xc

    const/4 v3, 0x0

    move-object v0, v13

    move/from16 v18, v4

    move-object/from16 v4, v16

    move/from16 v16, v5

    move-object/from16 v5, p0

    move-object/from16 p1, v13

    move v13, v6

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_0

    return-object v8

    :cond_0
    move-object/from16 v5, p1

    move v0, v15

    move/from16 v1, v16

    move v6, v1

    move/from16 v4, v18

    :goto_1
    new-instance v2, Ljava/lang/Float;

    const/high16 v3, -0x3ec00000    # -12.0f

    invoke-direct {v2, v3}, Ljava/lang/Float;-><init>(F)V

    sget-object v3, LR/y;->b:LD/c;

    invoke-static {v10, v15, v3, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v3

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput-object v5, v7, LR2/E;->M:LR/c;

    iput v4, v7, LR2/E;->N:I

    iput v6, v7, LR2/E;->O:I

    iput v1, v7, LR2/E;->P:I

    iput v0, v7, LR2/E;->Q:I

    const/16 v0, 0xb

    iput v0, v7, LR2/E;->R:I

    const/16 v16, 0x0

    const/16 v17, 0xc

    const/16 v18, 0x0

    move-object v0, v5

    move-object v1, v2

    move-object v2, v3

    move-object/from16 v3, v18

    move/from16 v18, v4

    move-object/from16 v4, v16

    move-object/from16 v16, v5

    move-object/from16 v5, p0

    move/from16 v19, v6

    move/from16 v6, v17

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_1

    return-object v8

    :cond_1
    move/from16 v4, v18

    move/from16 v0, v19

    :goto_2
    add-int/lit8 v5, v0, 0x1

    move v6, v13

    move-object/from16 v13, v16

    goto/16 :goto_0

    :cond_2
    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v14}, Ljava/lang/Float;-><init>(F)V

    const v0, 0x3f19999a    # 0.6f

    const/high16 v2, 0x43fa0000    # 500.0f

    invoke-static {v0, v2, v9, v12}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput-object v9, v7, LR2/E;->M:LR/c;

    const/16 v0, 0xc

    iput v0, v7, LR2/E;->R:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, v7, LR2/E;->b0:LR/c;

    const/4 v3, 0x0

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_e

    return-object v8

    :cond_3
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_4
    move v10, v13

    move v13, v6

    new-instance v1, LR2/C;

    invoke-direct {v1, v5, v9}, LR2/C;-><init>(LR/c;LB4/d;)V

    invoke-static {v0, v9, v9, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    new-instance v1, LR2/D;

    invoke-direct {v1, v4, v9}, LR2/D;-><init>(LR/c;LB4/d;)V

    invoke-static {v0, v9, v9, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    invoke-virtual {v3}, LL2/j;->f()V

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v10}, Ljava/lang/Float;-><init>(F)V

    sget-object v0, LR/y;->a:LR/u;

    const/16 v2, 0x154

    invoke-static {v2, v15, v0, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    const/4 v0, 0x7

    iput v0, v7, LR2/E;->R:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, v7, LR2/E;->V:LR/c;

    const/4 v3, 0x0

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_5

    return-object v8

    :cond_5
    :goto_3
    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    const/16 v0, 0x8

    iput v0, v7, LR2/E;->R:I

    const-wide/16 v0, 0x168

    invoke-static {v0, v1, v7}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_6

    return-object v8

    :cond_6
    :goto_4
    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v10}, Ljava/lang/Float;-><init>(F)V

    new-instance v0, LR/u;

    const v2, 0x3ee66666    # 0.45f

    const v3, 0x3e19999a    # 0.15f

    invoke-direct {v0, v2, v3}, LR/u;-><init>(FF)V

    const/16 v2, 0x26c

    invoke-static {v2, v15, v0, v13}, LR/d;->n(IILR/x;I)LR/D0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    const/16 v0, 0x9

    iput v0, v7, LR2/E;->R:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, v7, LR2/E;->a0:LR/c;

    const/4 v3, 0x0

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_7

    return-object v8

    :cond_7
    :goto_5
    iget-object v0, v7, LR2/E;->c0:Lv0/Y;

    invoke-interface {v0}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/a;

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    goto/16 :goto_a

    :cond_8
    move v10, v13

    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v10}, Ljava/lang/Float;-><init>(F)V

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-static {v0, v3, v9, v12}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    const/4 v0, 0x6

    iput v0, v7, LR2/E;->R:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, v7, LR2/E;->Y:LR/c;

    const/4 v3, 0x0

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_e

    return-object v8

    :cond_9
    move v10, v13

    move v13, v6

    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, v14}, Ljava/lang/Float;-><init>(F)V

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput v11, v7, LR2/E;->R:I

    iget-object v1, v7, LR2/E;->U:LR/c;

    invoke-virtual {v1, v7, v0}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_a

    return-object v8

    :cond_a
    :goto_6
    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, v14}, Ljava/lang/Float;-><init>(F)V

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput v13, v7, LR2/E;->R:I

    iget-object v1, v7, LR2/E;->V:LR/c;

    invoke-virtual {v1, v7, v0}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_b

    return-object v8

    :cond_b
    :goto_7
    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, v14}, Ljava/lang/Float;-><init>(F)V

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput v2, v7, LR2/E;->R:I

    invoke-virtual {v5, v7, v0}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_c

    return-object v8

    :cond_c
    :goto_8
    new-instance v0, Ljava/lang/Float;

    invoke-direct {v0, v10}, Ljava/lang/Float;-><init>(F)V

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    iput v12, v7, LR2/E;->R:I

    invoke-virtual {v4, v7, v0}, LR/c;->g(LB4/d;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_d

    return-object v8

    :cond_d
    :goto_9
    new-instance v1, Ljava/lang/Float;

    invoke-direct {v1, v14}, Ljava/lang/Float;-><init>(F)V

    const v0, 0x3f0ccccd    # 0.55f

    invoke-static {v0, v3, v9, v12}, LR/d;->m(FFLjava/lang/Object;I)LR/i0;

    move-result-object v2

    iput-object v9, v7, LR2/E;->S:Ljava/lang/Object;

    const/4 v0, 0x5

    iput v0, v7, LR2/E;->R:I

    const/4 v4, 0x0

    const/16 v6, 0xc

    iget-object v0, v7, LR2/E;->Y:LR/c;

    const/4 v3, 0x0

    move-object/from16 v5, p0

    invoke-static/range {v0 .. v6}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_e

    return-object v8

    :cond_e
    :goto_a
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_0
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

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LR2/E;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LR2/E;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LR2/E;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
