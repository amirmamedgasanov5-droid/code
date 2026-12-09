.class public final synthetic LM2/d0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:F

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;

.field public final synthetic O:Ljava/lang/Object;

.field public final synthetic P:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LR/c;Lr1/N;Ljava/lang/String;Lr1/L;LP4/e;FLjava/lang/String;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LM2/d0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/d0;->J:Ljava/lang/Object;

    iput-object p2, p0, LM2/d0;->M:Ljava/lang/Object;

    iput-object p3, p0, LM2/d0;->N:Ljava/lang/Object;

    iput-object p4, p0, LM2/d0;->O:Ljava/lang/Object;

    iput-object p5, p0, LM2/d0;->K:Ljava/lang/Object;

    iput p6, p0, LM2/d0;->L:F

    iput-object p7, p0, LM2/d0;->P:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/u;Ljava/lang/Object;LR/h;LR/r;LR/m;FLK4/c;)V
    .locals 1

    .line 2
    const/4 v0, 0x2

    iput v0, p0, LM2/d0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/d0;->M:Ljava/lang/Object;

    iput-object p2, p0, LM2/d0;->K:Ljava/lang/Object;

    iput-object p3, p0, LM2/d0;->N:Ljava/lang/Object;

    iput-object p4, p0, LM2/d0;->O:Ljava/lang/Object;

    iput-object p5, p0, LM2/d0;->P:Ljava/lang/Object;

    iput p6, p0, LM2/d0;->L:F

    iput-object p7, p0, LM2/d0;->J:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>([FFLP4/e;[ZLL2/j;LU4/w;LR/c;)V
    .locals 1

    .line 3
    const/4 v0, 0x0

    iput v0, p0, LM2/d0;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LM2/d0;->M:Ljava/lang/Object;

    iput p2, p0, LM2/d0;->L:F

    iput-object p3, p0, LM2/d0;->K:Ljava/lang/Object;

    iput-object p4, p0, LM2/d0;->N:Ljava/lang/Object;

    iput-object p5, p0, LM2/d0;->O:Ljava/lang/Object;

    iput-object p6, p0, LM2/d0;->P:Ljava/lang/Object;

    iput-object p7, p0, LM2/d0;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v0, p0

    iget v1, v0, LM2/d0;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v12

    new-instance v1, LR/k;

    iget-object v2, v0, LM2/d0;->N:Ljava/lang/Object;

    move-object v14, v2

    check-cast v14, LR/h;

    invoke-interface {v14}, LR/h;->e()LR/E0;

    move-result-object v4

    invoke-interface {v14}, LR/h;->f()Ljava/lang/Object;

    move-result-object v8

    new-instance v11, LR/m0;

    iget-object v2, v0, LM2/d0;->P:Ljava/lang/Object;

    move-object v15, v2

    check-cast v15, LR/m;

    const/4 v2, 0x1

    invoke-direct {v11, v15, v2}, LR/m0;-><init>(LR/m;I)V

    iget-object v3, v0, LM2/d0;->K:Ljava/lang/Object;

    iget-object v2, v0, LM2/d0;->O:Ljava/lang/Object;

    move-object v5, v2

    check-cast v5, LR/r;

    move-object v2, v1

    move-wide v6, v12

    move-wide v9, v12

    invoke-direct/range {v2 .. v11}, LR/k;-><init>(Ljava/lang/Object;LR/E0;LR/r;JLjava/lang/Object;JLK4/a;)V

    iget v5, v0, LM2/d0;->L:F

    iget-object v2, v0, LM2/d0;->J:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, LK4/c;

    move-object v2, v1

    move-wide v3, v12

    move-object v6, v14

    move-object v7, v15

    invoke-static/range {v2 .. v8}, LR/d;->i(LR/k;JFLR/h;LR/m;LK4/c;)V

    iget-object v2, v0, LM2/d0;->M:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/u;

    iput-object v1, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v12, 0x1

    int-to-float v2, v12

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v13

    iget-object v2, v0, LM2/d0;->J:Ljava/lang/Object;

    check-cast v2, LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v14

    sget v2, LM2/o0;->c:F

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v15

    sget v2, LM2/o0;->d:F

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v16

    iget-object v2, v0, LM2/d0;->M:Ljava/lang/Object;

    move-object v11, v2

    check-cast v11, Lr1/N;

    iget-object v2, v11, Lr1/N;->a:Lr1/E;

    iget-wide v2, v2, Lr1/E;->b:J

    invoke-static {v2, v3}, LD1/o;->c(J)F

    move-result v10

    sget-object v2, LO2/b;->t:Lr1/N;

    iget-object v2, v2, Lr1/N;->a:Lr1/E;

    iget-wide v2, v2, Lr1/E;->b:J

    invoke-static {v2, v3}, LD1/o;->c(J)F

    move-result v9

    iget-object v2, v0, LM2/d0;->N:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, v0, LM2/d0;->O:Ljava/lang/Object;

    move-object v6, v3

    check-cast v6, Lr1/L;

    const/16 v17, 0x20

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    move/from16 v18, v2

    goto :goto_1

    :cond_0
    invoke-static {v6, v8, v11}, Lr1/L;->a(Lr1/L;Ljava/lang/String;Lr1/N;)Lr1/J;

    move-result-object v2

    iget-wide v2, v2, Lr1/J;->c:J

    shr-long v2, v2, v17

    long-to-int v2, v2

    int-to-float v2, v2

    div-float/2addr v2, v13

    goto :goto_0

    :goto_1
    const/high16 v2, 0x40200000    # 2.5f

    sub-float v3, v14, v2

    const v4, 0x3dcccccd    # 0.1f

    sub-float/2addr v3, v4

    const/4 v5, 0x2

    int-to-float v7, v5

    mul-float/2addr v3, v7

    move/from16 v19, v13

    float-to-double v12, v3

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-float v3, v12

    float-to-int v3, v3

    iget-object v12, v0, LM2/d0;->K:Ljava/lang/Object;

    check-cast v12, LP4/e;

    iget v13, v12, LP4/c;->I:I

    mul-int/2addr v13, v5

    if-ge v3, v13, :cond_1

    move v3, v13

    :cond_1
    add-float/2addr v2, v14

    add-float/2addr v2, v4

    mul-float/2addr v2, v7

    move-object v13, v6

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-float v2, v5

    float-to-int v2, v2

    iget v5, v12, LP4/c;->J:I

    const/4 v4, 0x2

    mul-int/2addr v5, v4

    if-le v2, v5, :cond_2

    move v12, v5

    goto :goto_2

    :cond_2
    move v12, v2

    :goto_2
    const/high16 v6, 0x40000000    # 2.0f

    if-gt v3, v12, :cond_9

    move v5, v3

    :goto_3
    int-to-float v2, v5

    div-float/2addr v2, v6

    sub-float/2addr v2, v14

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x401e147b    # 2.47f

    cmpl-float v4, v3, v4

    if-gez v4, :cond_8

    mul-float v2, v2, v16

    add-float v20, v2, v15

    rem-int/lit8 v2, v5, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    const/high16 v6, 0x42a00000    # 80.0f

    if-eqz v2, :cond_3

    mul-float v3, v19, v6

    mul-float v4, v4, v19

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v21, v19, v6

    sget-wide v22, LO2/a;->l:J

    move-object v2, v1

    move-object/from16 v24, v13

    move v13, v5

    move/from16 v5, v21

    move/from16 v25, v7

    move-object/from16 v21, v24

    move/from16 v24, v14

    move v14, v6

    move-wide/from16 v6, v22

    move-object/from16 v22, v8

    move/from16 v8, v20

    invoke-static/range {v2 .. v8}, LM2/o0;->c(LQ0/d;FFFJF)V

    move/from16 v33, v9

    move/from16 v32, v10

    move-object/from16 v34, v11

    move v2, v12

    move/from16 v26, v15

    goto/16 :goto_8

    :cond_3
    move/from16 v25, v7

    move-object/from16 v22, v8

    move-object/from16 v21, v13

    move/from16 v24, v14

    const/high16 v14, 0x40000000    # 2.0f

    move v13, v5

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    cmpg-float v2, v3, v8

    if-gtz v2, :cond_4

    const/high16 v5, 0x425c0000    # 55.0f

    invoke-static {v5, v6, v3}, LO3/H;->b(FFF)F

    move-result v5

    goto :goto_4

    :cond_4
    sub-float v5, v3, v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/high16 v14, 0x428c0000    # 70.0f

    invoke-static {v6, v14, v5}, LO3/H;->b(FFF)F

    move-result v5

    :goto_4
    if-gtz v2, :cond_5

    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {v2, v4, v3}, LO3/H;->b(FFF)F

    move-result v2

    goto :goto_5

    :cond_5
    sub-float/2addr v3, v8

    invoke-static {v3, v8}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v4, v3, v2}, LO3/H;->b(FFF)F

    move-result v2

    :goto_5
    mul-float v3, v5, v19

    mul-float v4, v2, v19

    const/high16 v2, 0x40800000    # 4.0f

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v2, v5, v7}, LO3/H;->b(FFF)F

    move-result v2

    mul-float v5, v2, v19

    move/from16 v26, v15

    sget-wide v14, LO2/a;->g:J

    move/from16 v27, v9

    sget-wide v8, LO2/a;->l:J

    invoke-static {v14, v15, v8, v9, v7}, LO0/q;->z(JJF)J

    move-result-wide v8

    move-object v2, v1

    move/from16 v29, v12

    move v12, v7

    move-wide v6, v8

    const/high16 v28, 0x3f800000    # 1.0f

    move/from16 v8, v20

    invoke-static/range {v2 .. v8}, LM2/o0;->c(LQ0/d;FFFJF)V

    div-int/lit8 v5, v13, 0x2

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v30, v12, v2

    if-gez v30, :cond_6

    move-object v6, v11

    :goto_6
    move/from16 v9, v27

    goto :goto_7

    :cond_6
    sget-object v2, LO2/b;->t:Lr1/N;

    move-object v6, v2

    goto :goto_6

    :goto_7
    invoke-static {v10, v9, v12}, LO3/H;->b(FFF)F

    move-result v2

    iget-object v3, v6, Lr1/N;->a:Lr1/E;

    iget-wide v3, v3, Lr1/E;->b:J

    invoke-static {v3, v4}, LD1/o;->c(J)F

    move-result v3

    div-float v27, v2, v3

    iget v2, v0, LM2/d0;->L:F

    sub-float v2, v2, v18

    const/high16 v3, 0x42820000    # 65.0f

    invoke-static {v2, v3, v12}, LO3/H;->b(FFF)F

    move-result v2

    mul-float v31, v2, v19

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-wide v2, LO2/a;->k:J

    invoke-static {v14, v15, v2, v3, v12}, LO0/q;->z(JJF)J

    move-result-wide v7

    const/16 v32, 0x1

    move-object v2, v1

    move-object/from16 v3, v21

    move-object v5, v6

    move-wide v6, v7

    move/from16 v8, v31

    move/from16 v33, v9

    move/from16 v9, v32

    move/from16 v32, v10

    move/from16 v10, v20

    move-object/from16 v34, v11

    move/from16 v11, v27

    invoke-static/range {v2 .. v11}, LM2/o0;->b(LQ0/d;Lr1/L;Ljava/lang/String;Lr1/N;JFZFF)V

    invoke-virtual/range {v22 .. v22}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_7

    if-gez v30, :cond_7

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v7, v12, v2

    sub-float v11, v28, v7

    const/4 v9, 0x0

    move-object v2, v1

    move-object/from16 v3, v21

    move-object/from16 v4, v22

    move-object/from16 v5, v34

    move-wide v6, v14

    move/from16 v8, v31

    move/from16 v10, v20

    invoke-static/range {v2 .. v11}, LM2/o0;->b(LQ0/d;Lr1/L;Ljava/lang/String;Lr1/N;JFZFF)V

    :cond_7
    move/from16 v2, v29

    goto :goto_8

    :cond_8
    move/from16 v25, v7

    move-object/from16 v22, v8

    move/from16 v33, v9

    move/from16 v32, v10

    move-object/from16 v34, v11

    move-object/from16 v21, v13

    move/from16 v24, v14

    move/from16 v26, v15

    move v13, v5

    move v2, v12

    :goto_8
    if-eq v13, v2, :cond_a

    add-int/lit8 v5, v13, 0x1

    move v12, v2

    move-object/from16 v13, v21

    move-object/from16 v8, v22

    move/from16 v14, v24

    move/from16 v7, v25

    move/from16 v15, v26

    move/from16 v10, v32

    move/from16 v9, v33

    move-object/from16 v11, v34

    const/high16 v6, 0x40000000    # 2.0f

    goto/16 :goto_3

    :cond_9
    move/from16 v25, v7

    move-object/from16 v21, v13

    move/from16 v26, v15

    :cond_a
    sget-object v2, LO2/b;->u:Lr1/N;

    iget-object v3, v0, LM2/d0;->P:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    move-object/from16 v4, v21

    invoke-static {v4, v3, v2}, Lr1/L;->a(Lr1/L;Ljava/lang/String;Lr1/N;)Lr1/J;

    move-result-object v3

    sget-wide v9, LO2/a;->g:J

    const/high16 v2, 0x42e60000    # 115.0f

    mul-float v13, v19, v2

    iget-wide v4, v3, Lr1/J;->c:J

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    long-to-int v2, v4

    int-to-float v2, v2

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    sub-float v15, v26, v2

    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v4, v2

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v11, v2

    shl-long v4, v4, v17

    and-long/2addr v6, v11

    or-long/2addr v6, v4

    const/16 v8, 0xf8

    move-object v2, v1

    move-wide v4, v9

    invoke-static/range {v2 .. v8}, Lr1/D;->e(LQ0/d;Lr1/J;JJI)V

    const/high16 v2, 0x432f0000    # 175.0f

    mul-float v13, v19, v2

    const/16 v2, 0xf

    int-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v2

    const/16 v3, 0x10

    int-to-float v3, v3

    invoke-interface {v1, v3}, LD1/c;->o0(F)F

    move-result v3

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v4

    move/from16 v5, v26

    invoke-virtual {v4, v13, v5}, LO0/j;->e(FF)V

    add-float/2addr v13, v2

    div-float v3, v3, v25

    sub-float v15, v5, v3

    invoke-virtual {v4, v13, v15}, LO0/j;->d(FF)V

    add-float v15, v5, v3

    invoke-virtual {v4, v13, v15}, LO0/j;->d(FF)V

    iget-object v2, v4, LO0/j;->a:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-static {v9, v10}, LO0/q;->J(J)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v4, Landroid/graphics/CornerPathEffect;

    move/from16 v5, v25

    invoke-interface {v1, v5}, LD1/c;->o0(F)F

    move-result v5

    invoke-direct {v4, v5}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    invoke-interface {v1}, LQ0/d;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v1

    invoke-static {v1}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    iget-object v2, v0, LM2/d0;->M:Ljava/lang/Object;

    check-cast v2, [F

    const/4 v3, 0x0

    aget v4, v2, v3

    iget v5, v0, LM2/d0;->L:F

    div-float/2addr v1, v5

    sub-float/2addr v4, v1

    aput v4, v2, v3

    iget-object v1, v0, LM2/d0;->K:Ljava/lang/Object;

    check-cast v1, LP4/e;

    iget v2, v1, LP4/c;->I:I

    int-to-float v5, v2

    iget v1, v1, LP4/c;->J:I

    int-to-float v1, v1

    cmpg-float v6, v4, v5

    const/high16 v7, 0x3f800000    # 1.0f

    const v8, 0x3f99999a    # 1.2f

    const v9, 0x3f0ccccd    # 0.55f

    if-gez v6, :cond_b

    sub-float v4, v5, v4

    mul-float/2addr v4, v9

    div-float/2addr v4, v8

    add-float/2addr v4, v7

    div-float v4, v7, v4

    sub-float/2addr v7, v4

    mul-float/2addr v7, v8

    sub-float v4, v5, v7

    goto :goto_9

    :cond_b
    cmpl-float v5, v4, v1

    if-lez v5, :cond_c

    sub-float/2addr v4, v1

    mul-float/2addr v4, v9

    div-float/2addr v4, v8

    add-float/2addr v4, v7

    div-float v4, v7, v4

    sub-float/2addr v7, v4

    mul-float/2addr v7, v8

    add-float v4, v7, v1

    :cond_c
    :goto_9
    int-to-float v2, v2

    cmpg-float v2, v4, v2

    const/4 v5, 0x1

    if-ltz v2, :cond_e

    cmpl-float v1, v4, v1

    if-lez v1, :cond_d

    goto :goto_a

    :cond_d
    move v1, v3

    goto :goto_b

    :cond_e
    :goto_a
    move v1, v5

    :goto_b
    iget-object v2, v0, LM2/d0;->N:Ljava/lang/Object;

    check-cast v2, [Z

    if-eqz v1, :cond_f

    aget-boolean v6, v2, v3

    if-nez v6, :cond_f

    const/16 v11, 0x8c

    const/high16 v12, 0x3f000000    # 0.5f

    iget-object v6, v0, LM2/d0;->O:Ljava/lang/Object;

    move-object v7, v6

    check-cast v7, LL2/j;

    const/4 v8, 0x0

    const-wide/16 v9, 0xf

    invoke-virtual/range {v7 .. v12}, LL2/j;->c(IJIF)V

    :cond_f
    aput-boolean v1, v2, v3

    sget-object v1, LU4/x;->L:LU4/x;

    new-instance v2, LM2/n0;

    iget-object v3, v0, LM2/d0;->J:Ljava/lang/Object;

    check-cast v3, LR/c;

    const/4 v6, 0x0

    invoke-direct {v2, v3, v4, v6}, LM2/n0;-><init>(LR/c;FLB4/d;)V

    iget-object v3, v0, LM2/d0;->P:Ljava/lang/Object;

    check-cast v3, LU4/w;

    invoke-static {v3, v6, v1, v2, v5}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
