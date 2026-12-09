.class public final LM2/c0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LR/c;

.field public final b:LL2/j;

.field public final c:LP4/e;

.field public final d:F

.field public final e:F


# direct methods
.method public constructor <init>(LR/c;LP4/e;LL2/j;)V
    .locals 1

    const-string v0, "anim"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "range"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "haptics"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/c0;->a:LR/c;

    iput-object p3, p0, LM2/c0;->b:LL2/j;

    iput-object p2, p0, LM2/c0;->c:LP4/e;

    iget p1, p2, LP4/c;->I:I

    int-to-float p1, p1

    iput p1, p0, LM2/c0;->d:F

    iget p1, p2, LP4/c;->J:I

    int-to-float p1, p1

    iput p1, p0, LM2/c0;->e:F

    return-void
.end method


# virtual methods
.method public final a(FLD4/c;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    instance-of v3, v2, LM2/b0;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, LM2/b0;

    iget v4, v3, LM2/b0;->R:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, LM2/b0;->R:I

    :goto_0
    move-object v9, v3

    goto :goto_1

    :cond_0
    new-instance v3, LM2/b0;

    invoke-direct {v3, v1, v2}, LM2/b0;-><init>(LM2/c0;LD4/c;)V

    goto :goto_0

    :goto_1
    iget-object v2, v9, LM2/b0;->P:Ljava/lang/Object;

    sget-object v3, LC4/a;->I:LC4/a;

    iget v4, v9, LM2/b0;->R:I

    sget-object v11, Lx4/n;->a:Lx4/n;

    iget-object v5, v1, LM2/c0;->a:LR/c;

    iget v6, v1, LM2/c0;->d:F

    iget v7, v1, LM2/c0;->e:F

    packed-switch v4, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_1
    iget v0, v9, LM2/b0;->O:F

    iget v4, v9, LM2/b0;->N:F

    iget v6, v9, LM2/b0;->M:F

    iget v7, v9, LM2/b0;->L:F

    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    move v2, v6

    move v6, v0

    move v0, v7

    goto/16 :goto_2

    :pswitch_2
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_3
    iget v0, v9, LM2/b0;->N:F

    iget v4, v9, LM2/b0;->M:F

    iget v10, v9, LM2/b0;->L:F

    :try_start_0
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move/from16 v20, v10

    move v10, v0

    move/from16 v0, v20

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    const/4 v2, 0x0

    goto/16 :goto_7

    :pswitch_4
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_9

    :pswitch_5
    invoke-static {v2}, LP3/g5;->b(Ljava/lang/Object;)V

    invoke-virtual {v5}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    cmpg-float v4, v2, v6

    if-ltz v4, :cond_9

    cmpl-float v4, v2, v7

    if-lez v4, :cond_1

    goto/16 :goto_8

    :cond_1
    const v4, 0x3f0ccccd    # 0.55f

    mul-float v10, v0, v4

    add-float/2addr v10, v2

    cmpg-float v12, v10, v6

    if-ltz v12, :cond_4

    cmpl-float v12, v10, v7

    if-lez v12, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-static {v10}, LM4/a;->f(F)I

    move-result v6

    iget-object v7, v1, LM2/c0;->c:LP4/e;

    invoke-static {v6, v7}, LO3/y3;->f(ILP4/b;)I

    move-result v6

    int-to-float v6, v6

    sub-float v7, v6, v2

    div-float/2addr v7, v4

    new-instance v14, Ljava/lang/Float;

    invoke-direct {v14, v7}, Ljava/lang/Float;-><init>(F)V

    sget-object v4, LM2/o0;->e:LR/w;

    iput v0, v9, LM2/b0;->L:F

    iput v2, v9, LM2/b0;->M:F

    iput v10, v9, LM2/b0;->N:F

    iput v6, v9, LM2/b0;->O:F

    const/4 v7, 0x5

    iput v7, v9, LM2/b0;->R:I

    invoke-virtual {v5}, LR/c;->d()Ljava/lang/Object;

    move-result-object v7

    iget-object v8, v5, LR/c;->a:LR/E0;

    iget-object v12, v8, LR/E0;->a:LK4/c;

    invoke-interface {v12, v14}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, LR/r;

    new-instance v15, LR/v;

    invoke-direct {v15, v4, v8, v7, v12}, LR/v;-><init>(LR/w;LR/E0;Ljava/lang/Object;LR/r;)V

    iget-object v4, v5, LR/c;->c:LR/m;

    iget-wide v7, v4, LR/m;->L:J

    new-instance v4, LR/a;

    const/16 v19, 0x0

    const/16 v18, 0x0

    move-object v12, v4

    move-object v13, v5

    move-wide/from16 v16, v7

    invoke-direct/range {v12 .. v19}, LR/a;-><init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V

    iget-object v7, v5, LR/c;->f:LR/Q;

    invoke-static {v7, v4, v9}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_3

    return-object v3

    :cond_3
    move v4, v10

    :goto_2
    new-instance v7, Ljava/lang/Float;

    invoke-direct {v7, v6}, Ljava/lang/Float;-><init>(F)V

    sget-object v8, LM2/o0;->f:LR/i0;

    invoke-virtual {v5}, LR/c;->e()Ljava/lang/Object;

    move-result-object v10

    iput v0, v9, LM2/b0;->L:F

    iput v2, v9, LM2/b0;->M:F

    iput v4, v9, LM2/b0;->N:F

    iput v6, v9, LM2/b0;->O:F

    const/4 v0, 0x6

    iput v0, v9, LM2/b0;->R:I

    const/4 v0, 0x0

    const/16 v2, 0x8

    iget-object v4, v1, LM2/c0;->a:LR/c;

    move-object v5, v7

    move-object v6, v8

    move-object v7, v10

    move-object v8, v0

    move v10, v2

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_6

    return-object v3

    :cond_4
    :goto_3
    new-instance v4, Ljava/lang/Float;

    invoke-direct {v4, v6}, Ljava/lang/Float;-><init>(F)V

    new-instance v12, Ljava/lang/Float;

    invoke-direct {v12, v7}, Ljava/lang/Float;-><init>(F)V

    invoke-virtual {v5, v4, v12}, LR/c;->i(Ljava/lang/Float;Ljava/lang/Float;)V

    :try_start_1
    new-instance v14, Ljava/lang/Float;

    invoke-direct {v14, v0}, Ljava/lang/Float;-><init>(F)V

    sget-object v4, LM2/o0;->e:LR/w;

    iput v0, v9, LM2/b0;->L:F

    iput v2, v9, LM2/b0;->M:F

    iput v10, v9, LM2/b0;->N:F

    const/4 v12, 0x2

    iput v12, v9, LM2/b0;->R:I

    invoke-virtual {v5}, LR/c;->d()Ljava/lang/Object;

    move-result-object v12

    iget-object v13, v5, LR/c;->a:LR/E0;

    iget-object v15, v13, LR/E0;->a:LK4/c;

    invoke-interface {v15, v14}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, LR/r;

    new-instance v8, LR/v;

    invoke-direct {v8, v4, v13, v12, v15}, LR/v;-><init>(LR/w;LR/E0;Ljava/lang/Object;LR/r;)V

    iget-object v4, v5, LR/c;->c:LR/m;

    iget-wide v12, v4, LR/m;->L:J

    new-instance v4, LR/a;

    const/16 v19, 0x0

    const/16 v18, 0x0

    move-wide/from16 v16, v12

    move-object v12, v4

    move-object v13, v5

    move-object v15, v8

    invoke-direct/range {v12 .. v19}, LR/a;-><init>(LR/c;Ljava/lang/Object;LR/h;JLK4/c;LB4/d;)V

    iget-object v8, v5, LR/c;->f:LR/Q;

    invoke-static {v8, v4, v9}, LR/Q;->a(LR/Q;LK4/c;LB4/d;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v3, :cond_5

    return-object v3

    :cond_5
    move-object/from16 v20, v4

    move v4, v2

    move-object/from16 v2, v20

    :goto_4
    check-cast v2, LR/j;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v8, 0x0

    invoke-virtual {v5, v8, v8}, LR/c;->i(Ljava/lang/Float;Ljava/lang/Float;)V

    iget-object v8, v2, LR/j;->b:LR/i;

    sget-object v12, LR/i;->I:LR/i;

    if-ne v8, v12, :cond_7

    const/16 v17, 0x8c

    const/high16 v18, 0x3f000000    # 0.5f

    iget-object v13, v1, LM2/c0;->b:LL2/j;

    const/4 v14, 0x0

    const-wide/16 v15, 0xf

    invoke-virtual/range {v13 .. v18}, LL2/j;->c(IJIF)V

    invoke-virtual {v5}, LR/c;->d()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    invoke-static {v5, v6, v7}, LO3/y3;->d(FFF)F

    move-result v5

    new-instance v6, Ljava/lang/Float;

    invoke-direct {v6, v5}, Ljava/lang/Float;-><init>(F)V

    sget-object v7, LM2/o0;->g:LR/i0;

    iget-object v2, v2, LR/j;->a:LR/m;

    iget-object v8, v2, LR/m;->I:LR/E0;

    iget-object v8, v8, LR/E0;->b:LK4/c;

    iget-object v2, v2, LR/m;->K:LR/r;

    invoke-interface {v8, v2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v8, -0x3ea00000    # -14.0f

    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v2, v8, v12}, LO3/y3;->d(FFF)F

    move-result v2

    new-instance v8, Ljava/lang/Float;

    invoke-direct {v8, v2}, Ljava/lang/Float;-><init>(F)V

    iput v0, v9, LM2/b0;->L:F

    iput v4, v9, LM2/b0;->M:F

    iput v10, v9, LM2/b0;->N:F

    iput v5, v9, LM2/b0;->O:F

    const/4 v0, 0x3

    iput v0, v9, LM2/b0;->R:I

    const/4 v0, 0x0

    const/16 v10, 0x8

    iget-object v4, v1, LM2/c0;->a:LR/c;

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_6

    return-object v3

    :cond_6
    :goto_5
    return-object v11

    :cond_7
    iput v0, v9, LM2/b0;->L:F

    iput v4, v9, LM2/b0;->M:F

    iput v10, v9, LM2/b0;->N:F

    const/4 v0, 0x4

    iput v0, v9, LM2/b0;->R:I

    invoke-virtual {v1, v9}, LM2/c0;->b(LD4/c;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_8

    return-object v3

    :cond_8
    :goto_6
    return-object v11

    :goto_7
    invoke-virtual {v5, v2, v2}, LR/c;->i(Ljava/lang/Float;Ljava/lang/Float;)V

    throw v0

    :cond_9
    :goto_8
    invoke-static {v2, v6, v7}, LO3/y3;->d(FFF)F

    move-result v4

    new-instance v5, Ljava/lang/Float;

    invoke-direct {v5, v4}, Ljava/lang/Float;-><init>(F)V

    sget-object v6, LM2/o0;->g:LR/i0;

    iput v0, v9, LM2/b0;->L:F

    iput v2, v9, LM2/b0;->M:F

    const/4 v0, 0x1

    iput v0, v9, LM2/b0;->R:I

    const/4 v8, 0x0

    const/16 v10, 0xc

    iget-object v4, v1, LM2/c0;->a:LR/c;

    const/4 v7, 0x0

    invoke-static/range {v4 .. v10}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_a

    return-object v3

    :cond_a
    :goto_9
    return-object v11

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(LD4/c;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, LM2/c0;->a:LR/c;

    invoke-virtual {v0}, LR/c;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-static {v0}, LM4/a;->f(F)I

    move-result v0

    iget-object v1, p0, LM2/c0;->c:LP4/e;

    invoke-static {v0, v1}, LO3/y3;->f(ILP4/b;)I

    move-result v0

    int-to-float v0, v0

    new-instance v2, Ljava/lang/Float;

    invoke-direct {v2, v0}, Ljava/lang/Float;-><init>(F)V

    sget-object v3, LM2/o0;->f:LR/i0;

    const/4 v4, 0x0

    const/4 v5, 0x0

    iget-object v1, p0, LM2/c0;->a:LR/c;

    const/16 v7, 0xc

    move-object v6, p1

    invoke-static/range {v1 .. v7}, LR/c;->b(LR/c;Ljava/lang/Object;LR/l;Ljava/lang/Object;LK4/c;LB4/d;I)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, LC4/a;->I:LC4/a;

    if-ne p1, v0, :cond_0

    return-object p1

    :cond_0
    sget-object p1, Lx4/n;->a:Lx4/n;

    return-object p1
.end method
