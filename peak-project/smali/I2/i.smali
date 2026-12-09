.class public final synthetic LI2/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:F

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Lv0/T0;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(FLr1/L;Lv0/Y;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, LI2/i;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, LI2/i;->J:F

    iput-object p2, p0, LI2/i;->K:Ljava/lang/Object;

    iput-object p3, p0, LI2/i;->L:Ljava/lang/Object;

    iput-object p4, p0, LI2/i;->M:Lv0/T0;

    iput-object p5, p0, LI2/i;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/u;FLR/h;LR/m;LK4/c;)V
    .locals 1

    .line 2
    const/4 v0, 0x1

    iput v0, p0, LI2/i;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI2/i;->K:Ljava/lang/Object;

    iput p2, p0, LI2/i;->J:F

    iput-object p3, p0, LI2/i;->L:Ljava/lang/Object;

    iput-object p4, p0, LI2/i;->M:Lv0/T0;

    iput-object p5, p0, LI2/i;->N:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    iget v1, v0, LI2/i;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    iget-object v1, v0, LI2/i;->K:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/u;

    iget-object v1, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    move-object v2, v1

    check-cast v2, LR/k;

    iget v5, v0, LI2/i;->J:F

    iget-object v1, v0, LI2/i;->L:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, LR/h;

    iget-object v1, v0, LI2/i;->M:Lv0/T0;

    move-object v7, v1

    check-cast v7, LR/m;

    iget-object v1, v0, LI2/i;->N:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, LK4/c;

    invoke-static/range {v2 .. v8}, LR/d;->i(LR/k;JFLR/h;LR/m;LK4/c;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, LI2/i;->L:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LI2/b;

    iget-object v3, v0, LI2/i;->M:Lv0/T0;

    check-cast v3, Lv0/Y;

    const/4 v4, 0x0

    const-wide v5, -0x7fffffff80000000L    # -1.0609978955E-314

    if-eqz v2, :cond_0

    iget-object v7, v2, LI2/b;->a:Ljava/lang/Object;

    iget v2, v2, LI2/b;->b:I

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LI2/c;

    if-eqz v2, :cond_0

    iget-object v2, v2, LI2/c;->a:LN0/c;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LN0/b;

    iget-wide v7, v7, LN0/b;->a:J

    xor-long/2addr v7, v5

    invoke-virtual {v2, v7, v8}, LN0/c;->i(J)LN0/c;

    move-result-object v2

    move-object v10, v2

    goto :goto_0

    :cond_0
    move-object v10, v4

    :goto_0
    iget-object v2, v0, LI2/i;->N:Ljava/lang/Object;

    check-cast v2, Lv0/Y;

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LI2/b;

    if-eqz v2, :cond_1

    iget-object v7, v2, LI2/b;->a:Ljava/lang/Object;

    iget v2, v2, LI2/b;->b:I

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LI2/c;

    if-eqz v2, :cond_1

    iget-object v2, v2, LI2/c;->a:LN0/c;

    invoke-interface {v3}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LN0/b;

    iget-wide v3, v3, LN0/b;->a:J

    xor-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, LN0/c;->i(J)LN0/c;

    move-result-object v2

    move-object v11, v2

    goto :goto_1

    :cond_1
    move-object v11, v4

    :goto_1
    if-eqz v10, :cond_2

    sget-wide v2, LI2/n;->a:J

    invoke-static {v1, v10, v2, v3}, LI2/n;->e(LQ0/d;LN0/c;J)V

    :cond_2
    if-eqz v11, :cond_3

    sget-wide v2, LI2/n;->b:J

    invoke-static {v1, v11, v2, v3}, LI2/n;->e(LQ0/d;LN0/c;J)V

    :cond_3
    iget v12, v0, LI2/i;->J:F

    iget-object v2, v0, LI2/i;->K:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, Lr1/L;

    if-eqz v10, :cond_f

    if-eqz v11, :cond_f

    invoke-static {v10, v11}, LI2/n;->f(LN0/c;LN0/c;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v11, v10}, LI2/n;->f(LN0/c;LN0/c;)Z

    move-result v2

    if-eqz v2, :cond_5

    :cond_4
    move-object/from16 v23, v1

    move-object/from16 v22, v13

    goto/16 :goto_9

    :cond_5
    iget v9, v10, LN0/c;->c:F

    iget v8, v11, LN0/c;->a:F

    cmpg-float v2, v9, v8

    const/high16 v17, 0x40000000    # 2.0f

    iget v6, v10, LN0/c;->d:F

    iget v7, v10, LN0/c;->b:F

    iget v4, v10, LN0/c;->a:F

    iget v5, v11, LN0/c;->d:F

    iget v3, v11, LN0/c;->b:F

    iget v14, v11, LN0/c;->c:F

    if-lez v2, :cond_7

    cmpg-float v18, v14, v4

    if-gtz v18, :cond_6

    goto :goto_2

    :cond_6
    move-object/from16 v23, v1

    move v0, v3

    move v15, v4

    move/from16 v16, v5

    move/from16 v20, v6

    move/from16 v21, v7

    move v1, v8

    move-object/from16 v22, v13

    move v13, v9

    goto/16 :goto_5

    :cond_7
    :goto_2
    if-gtz v2, :cond_8

    new-instance v2, Lx4/f;

    invoke-direct {v2, v10, v11}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_3

    :cond_8
    new-instance v2, Lx4/f;

    invoke-direct {v2, v11, v10}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_3
    iget-object v15, v2, Lx4/f;->I:Ljava/lang/Object;

    check-cast v15, LN0/c;

    iget-object v2, v2, Lx4/f;->J:Ljava/lang/Object;

    check-cast v2, LN0/c;

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v16

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v20

    cmpg-float v21, v16, v20

    if-gez v21, :cond_9

    add-float v16, v16, v20

    div-float v16, v16, v17

    move/from16 v22, v3

    move/from16 v23, v5

    move/from16 v3, v16

    move/from16 v16, v4

    goto :goto_4

    :cond_9
    invoke-virtual {v15}, LN0/c;->b()J

    move-result-wide v20

    move/from16 v22, v3

    move/from16 v16, v4

    const-wide v18, 0xffffffffL

    and-long v3, v20, v18

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v2}, LN0/c;->b()J

    move-result-wide v20

    move/from16 v23, v5

    and-long v4, v20, v18

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    add-float/2addr v4, v3

    div-float v3, v4, v17

    :goto_4
    iget v4, v15, LN0/c;->c:F

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    move/from16 v20, v6

    move/from16 v21, v7

    int-to-long v6, v0

    const/16 v0, 0x20

    shl-long/2addr v4, v0

    const-wide v18, 0xffffffffL

    and-long v6, v6, v18

    or-long/2addr v4, v6

    iget v6, v2, LN0/c;->a:F

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    move/from16 v25, v8

    move/from16 v24, v9

    int-to-long v8, v3

    shl-long/2addr v6, v0

    and-long v8, v8, v18

    or-long/2addr v6, v8

    iget v0, v2, LN0/c;->a:F

    iget v2, v15, LN0/c;->c:F

    sub-float v8, v0, v2

    move-object v2, v1

    move/from16 v0, v22

    move-object v3, v13

    move/from16 v15, v16

    move/from16 v16, v23

    move/from16 v9, v25

    move-object/from16 v23, v1

    move v1, v9

    move-object/from16 v22, v13

    move/from16 v13, v24

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    :goto_5
    cmpg-float v0, v20, v0

    if-lez v0, :cond_a

    cmpg-float v2, v16, v21

    if-gtz v2, :cond_d

    :cond_a
    if-gtz v0, :cond_b

    new-instance v0, Lx4/f;

    invoke-direct {v0, v10, v11}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_6

    :cond_b
    new-instance v0, Lx4/f;

    invoke-direct {v0, v11, v10}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_6
    iget-object v2, v0, Lx4/f;->I:Ljava/lang/Object;

    check-cast v2, LN0/c;

    iget-object v0, v0, Lx4/f;->J:Ljava/lang/Object;

    check-cast v0, LN0/c;

    invoke-static {v15, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v13, v14}, Ljava/lang/Math;->min(FF)F

    move-result v3

    cmpg-float v4, v1, v3

    if-gez v4, :cond_c

    :goto_7
    add-float/2addr v1, v3

    div-float v1, v1, v17

    goto :goto_8

    :cond_c
    invoke-virtual {v2}, LN0/c;->b()J

    move-result-wide v3

    const/16 v1, 0x20

    shr-long/2addr v3, v1

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v4

    shr-long/2addr v4, v1

    long-to-int v1, v4

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    goto :goto_7

    :goto_8
    iget v3, v2, LN0/c;->d:F

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v6, v3

    const/16 v3, 0x20

    shl-long/2addr v4, v3

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v4, v6

    iget v6, v0, LN0/c;->b:F

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v13, v1

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    shl-long/2addr v13, v3

    and-long/2addr v6, v8

    or-long/2addr v6, v13

    iget v0, v0, LN0/c;->b:F

    iget v1, v2, LN0/c;->d:F

    sub-float v8, v0, v1

    move-object/from16 v2, v23

    move-object/from16 v3, v22

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    :cond_d
    move-object v15, v10

    goto/16 :goto_b

    :goto_9
    invoke-static {v10, v11}, LI2/n;->f(LN0/c;LN0/c;)Z

    move-result v0

    if-eqz v0, :cond_e

    new-instance v0, Lx4/f;

    invoke-direct {v0, v10, v11}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_a

    :cond_e
    new-instance v0, Lx4/f;

    invoke-direct {v0, v11, v10}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_a
    iget-object v1, v0, Lx4/f;->I:Ljava/lang/Object;

    check-cast v1, LN0/c;

    iget-object v0, v0, Lx4/f;->J:Ljava/lang/Object;

    check-cast v0, LN0/c;

    iget v2, v1, LN0/c;->a:F

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v3

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    const/16 v4, 0x20

    shl-long/2addr v7, v4

    and-long/2addr v2, v5

    or-long/2addr v7, v2

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    and-long/2addr v2, v5

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v3, v0, LN0/c;->a:F

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v13, v4

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move-object v15, v10

    int-to-long v9, v2

    const/16 v2, 0x20

    shl-long/2addr v13, v2

    and-long/2addr v9, v5

    or-long/2addr v9, v13

    iget v2, v1, LN0/c;->a:F

    sub-float v13, v3, v2

    move-object/from16 v2, v23

    move-object/from16 v3, v22

    move-wide v4, v7

    move-wide v6, v9

    move v8, v13

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v3, v0, LN0/c;->c:F

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v8, v2

    const/16 v2, 0x20

    shl-long/2addr v6, v2

    and-long/2addr v8, v4

    or-long/2addr v6, v8

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v8

    and-long/2addr v8, v4

    long-to-int v2, v8

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget v8, v1, LN0/c;->c:F

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v13, v2

    const/16 v2, 0x20

    shl-long/2addr v9, v2

    and-long/2addr v13, v4

    or-long/2addr v9, v13

    sub-float/2addr v8, v3

    move-object/from16 v2, v23

    move-object/from16 v3, v22

    move-wide v4, v6

    move-wide v6, v9

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    iget v5, v1, LN0/c;->b:F

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    shl-long/2addr v2, v4

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v6, v2

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    iget v8, v0, LN0/c;->b:F

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    shl-long/2addr v2, v4

    const-wide v13, 0xffffffffL

    and-long/2addr v9, v13

    or-long/2addr v9, v2

    sub-float/2addr v8, v5

    move-object/from16 v2, v23

    move-object/from16 v3, v22

    move-wide v4, v6

    move-wide v6, v9

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    const/16 v4, 0x20

    shr-long/2addr v2, v4

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    iget v5, v0, LN0/c;->d:F

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    shl-long/2addr v2, v4

    const-wide v8, 0xffffffffL

    and-long/2addr v6, v8

    or-long/2addr v6, v2

    invoke-virtual {v0}, LN0/c;->b()J

    move-result-wide v2

    shr-long/2addr v2, v4

    long-to-int v0, v2

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v2, v0

    iget v0, v1, LN0/c;->d:F

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v8, v1

    shl-long v1, v2, v4

    const-wide v3, 0xffffffffL

    and-long/2addr v3, v8

    or-long v8, v1, v3

    sub-float/2addr v0, v5

    move-object/from16 v2, v23

    move-object/from16 v3, v22

    move-wide v4, v6

    move-wide v6, v8

    move v8, v0

    move v9, v12

    invoke-static/range {v2 .. v9}, LI2/n;->i(LQ0/d;Lr1/L;JJFF)V

    goto :goto_b

    :cond_f
    move-object/from16 v23, v1

    move-object v15, v10

    move-object/from16 v22, v13

    :goto_b
    if-eqz v15, :cond_10

    sget-wide v6, LI2/n;->a:J

    move-object/from16 v2, v23

    move-object v3, v15

    move v4, v12

    move-object/from16 v5, v22

    invoke-static/range {v2 .. v7}, LI2/n;->g(LQ0/d;LN0/c;FLr1/L;J)V

    :cond_10
    if-eqz v11, :cond_11

    sget-wide v6, LI2/n;->b:J

    move-object/from16 v2, v23

    move-object v3, v11

    move v4, v12

    move-object/from16 v5, v22

    invoke-static/range {v2 .. v7}, LI2/n;->g(LQ0/d;LN0/c;FLr1/L;J)V

    :cond_11
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
