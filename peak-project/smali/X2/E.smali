.class public final LX2/E;
.super LD4/j;
.source "SourceFile"

# interfaces
.implements LK4/e;


# instance fields
.field public M:I

.field public N:I

.field public O:I

.field public P:LL2/j;

.field public Q:I

.field public final synthetic R:LF0/v;

.field public final synthetic S:LX2/c;

.field public final synthetic T:Lv0/Y;

.field public final synthetic U:Lv0/Y;

.field public final synthetic V:Lv0/Y;

.field public final synthetic W:Lv0/Y;

.field public final synthetic X:Lv0/Y;

.field public final synthetic Y:Lv0/Y;

.field public final synthetic Z:Lv0/Y;

.field public final synthetic a0:LL2/j;

.field public final synthetic b0:Lv0/Y;

.field public final synthetic c0:LK4/e;

.field public final synthetic d0:Ljava/lang/Float;

.field public final synthetic e0:F


# direct methods
.method public constructor <init>(LF0/v;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LL2/j;Lv0/Y;LK4/e;Ljava/lang/Float;FLB4/d;)V
    .locals 0

    iput-object p1, p0, LX2/E;->R:LF0/v;

    iput-object p2, p0, LX2/E;->S:LX2/c;

    iput-object p3, p0, LX2/E;->T:Lv0/Y;

    iput-object p4, p0, LX2/E;->U:Lv0/Y;

    iput-object p5, p0, LX2/E;->V:Lv0/Y;

    iput-object p6, p0, LX2/E;->W:Lv0/Y;

    iput-object p7, p0, LX2/E;->X:Lv0/Y;

    iput-object p8, p0, LX2/E;->Y:Lv0/Y;

    iput-object p9, p0, LX2/E;->Z:Lv0/Y;

    iput-object p10, p0, LX2/E;->a0:LL2/j;

    iput-object p11, p0, LX2/E;->b0:Lv0/Y;

    iput-object p12, p0, LX2/E;->c0:LK4/e;

    iput-object p13, p0, LX2/E;->d0:Ljava/lang/Float;

    iput p14, p0, LX2/E;->e0:F

    const/4 p1, 0x2

    invoke-direct {p0, p1, p15}, LD4/j;-><init>(ILB4/d;)V

    return-void
.end method


# virtual methods
.method public final f(LB4/d;Ljava/lang/Object;)LB4/d;
    .locals 18

    move-object/from16 v0, p0

    new-instance v17, LX2/E;

    iget-object v14, v0, LX2/E;->d0:Ljava/lang/Float;

    iget v15, v0, LX2/E;->e0:F

    iget-object v2, v0, LX2/E;->R:LF0/v;

    iget-object v3, v0, LX2/E;->S:LX2/c;

    iget-object v4, v0, LX2/E;->T:Lv0/Y;

    iget-object v5, v0, LX2/E;->U:Lv0/Y;

    iget-object v6, v0, LX2/E;->V:Lv0/Y;

    iget-object v7, v0, LX2/E;->W:Lv0/Y;

    iget-object v8, v0, LX2/E;->X:Lv0/Y;

    iget-object v9, v0, LX2/E;->Y:Lv0/Y;

    iget-object v10, v0, LX2/E;->Z:Lv0/Y;

    iget-object v11, v0, LX2/E;->a0:LL2/j;

    iget-object v12, v0, LX2/E;->b0:Lv0/Y;

    iget-object v13, v0, LX2/E;->c0:LK4/e;

    move-object/from16 v1, v17

    move-object/from16 v16, p1

    invoke-direct/range {v1 .. v16}, LX2/E;-><init>(LF0/v;LX2/c;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;LL2/j;Lv0/Y;LK4/e;Ljava/lang/Float;FLB4/d;)V

    return-object v17
.end method

.method public final h(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LX2/E;->Q:I

    sget-object v3, Lx4/n;->a:Lx4/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v5, :cond_1

    if-ne v2, v4, :cond_0

    iget v2, v0, LX2/E;->O:I

    iget v6, v0, LX2/E;->N:I

    iget v7, v0, LX2/E;->M:I

    iget-object v8, v0, LX2/E;->P:LL2/j;

    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, LP3/g5;->b(Ljava/lang/Object;)V

    iget-object v2, v0, LX2/E;->T:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-eq v2, v4, :cond_3

    return-object v3

    :cond_3
    const/4 v2, 0x0

    iput-object v2, v0, LX2/E;->P:LL2/j;

    iput v5, v0, LX2/E;->Q:I

    const-wide/16 v6, 0x190

    invoke-static {v6, v7, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    iget-object v2, v0, LX2/E;->U:Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    iget-object v13, v0, LX2/E;->V:Lv0/Y;

    if-nez v6, :cond_8

    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    const/4 v7, 0x0

    const/16 v8, 0x3e8

    iget-object v9, v0, LX2/E;->W:Lv0/Y;

    iget-object v10, v0, LX2/E;->R:LF0/v;

    if-lez v6, :cond_6

    invoke-virtual {v10}, LF0/v;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    sub-long/2addr v6, v9

    int-to-long v8, v8

    div-long/2addr v6, v8

    long-to-int v7, v6

    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v4, v0, LX2/E;->X:Lv0/Y;

    invoke-interface {v4, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v3

    :cond_6
    sget-object v2, LX2/r;->b:[I

    iget-object v6, v0, LX2/E;->Y:Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    aget v2, v2, v6

    if-lez v2, :cond_3

    invoke-virtual {v10}, LF0/v;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v0, LX2/E;->Z:Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-interface {v9}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    sub-long/2addr v10, v12

    int-to-long v8, v8

    div-long/2addr v10, v8

    int-to-long v8, v2

    cmp-long v8, v10, v8

    if-ltz v8, :cond_3

    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v6, v8}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/4 v6, 0x3

    iget-object v8, v0, LX2/E;->a0:LL2/j;

    move/from16 v19, v7

    move v7, v2

    move/from16 v2, v19

    :goto_2
    if-ge v2, v6, :cond_3

    invoke-virtual {v8}, LL2/j;->b()V

    iput-object v8, v0, LX2/E;->P:LL2/j;

    iput v7, v0, LX2/E;->M:I

    iput v6, v0, LX2/E;->N:I

    iput v2, v0, LX2/E;->O:I

    iput v4, v0, LX2/E;->Q:I

    const-wide/16 v9, 0xb4

    invoke-static {v9, v10, v0}, LU4/y;->f(JLB4/d;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_7

    return-object v1

    :cond_7
    :goto_3
    add-int/2addr v2, v5

    goto :goto_2

    :cond_8
    invoke-interface {v13}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-ge v6, v4, :cond_9

    const-wide/16 v6, 0x1f40

    goto :goto_5

    :cond_9
    iget-object v6, v0, LX2/E;->S:LX2/c;

    iget-object v6, v6, LX2/c;->a:LX2/Y;

    iget-object v6, v6, LX2/Y;->t:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_a

    const/4 v6, 0x0

    goto :goto_4

    :cond_a
    invoke-static {v6}, Ly4/l;->n(Ljava/util/List;)D

    move-result-wide v6

    double-to-float v6, v6

    :goto_4
    const v7, 0x44d48000    # 1700.0f

    mul-float/2addr v6, v7

    float-to-long v6, v6

    const-wide/16 v8, 0x1b58

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    :goto_5
    iget-object v8, v0, LX2/E;->b0:Lv0/Y;

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    if-lez v9, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-interface {v8}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    sub-long/2addr v9, v11

    cmp-long v6, v9, v6

    if-lez v6, :cond_3

    const/16 v18, 0x1

    iget-object v6, v0, LX2/E;->S:LX2/c;

    iget-object v7, v0, LX2/E;->c0:LK4/e;

    iget-object v8, v0, LX2/E;->R:LF0/v;

    iget-object v9, v0, LX2/E;->a0:LL2/j;

    iget-object v10, v0, LX2/E;->X:Lv0/Y;

    iget-object v11, v0, LX2/E;->W:Lv0/Y;

    iget-object v12, v0, LX2/E;->Z:Lv0/Y;

    iget-object v14, v0, LX2/E;->b0:Lv0/Y;

    iget-object v15, v0, LX2/E;->d0:Ljava/lang/Float;

    iget v1, v0, LX2/E;->e0:F

    move/from16 v16, v1

    move-object/from16 v17, v2

    invoke-static/range {v6 .. v18}, LX2/r;->c(LX2/c;LK4/e;LF0/v;LL2/j;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Lv0/Y;Ljava/lang/Float;FLv0/Y;Z)V

    return-object v3
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, LU4/w;

    check-cast p2, LB4/d;

    invoke-virtual {p0, p2, p1}, LX2/E;->f(LB4/d;Ljava/lang/Object;)LB4/d;

    move-result-object p1

    check-cast p1, LX2/E;

    sget-object p2, Lx4/n;->a:Lx4/n;

    invoke-virtual {p1, p2}, LX2/E;->h(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
