.class public final LT/Q;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/p;


# instance fields
.field public final synthetic Y:I

.field public final Z:LT/r;

.field public final a0:LT/J;

.field public b0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(La1/H;LT/r;LT/J;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LT/Q;->Y:I

    .line 1
    invoke-direct {p0}, Lg1/n;-><init>()V

    .line 2
    iput-object p2, p0, LT/Q;->Z:LT/r;

    .line 3
    iput-object p3, p0, LT/Q;->a0:LT/J;

    .line 4
    invoke-virtual {p0, p1}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    return-void
.end method

.method public constructor <init>(La1/H;LT/r;LT/J;LY/b0;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LT/Q;->Y:I

    .line 5
    invoke-direct {p0}, Lg1/n;-><init>()V

    .line 6
    iput-object p2, p0, LT/Q;->Z:LT/r;

    .line 7
    iput-object p3, p0, LT/Q;->a0:LT/J;

    .line 8
    iput-object p4, p0, LT/Q;->b0:Ljava/lang/Object;

    .line 9
    invoke-virtual {p0, p1}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    return-void
.end method

.method public static n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z
    .locals 1

    const/4 v0, 0x0

    cmpg-float v0, p0, v0

    if-nez v0, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result p0

    return p0

    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {p2, p0}, Landroid/graphics/Canvas;->rotate(F)V

    invoke-virtual {p1, p2}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result p0

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return p0
.end method

.method public static o1(FJLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z
    .locals 3

    invoke-virtual {p4}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {p4, p0}, Landroid/graphics/Canvas;->rotate(F)V

    const/16 p0, 0x20

    shr-long v1, p1, p0

    long-to-int p0, v1

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    const-wide v1, 0xffffffffL

    and-long/2addr p1, v1

    long-to-int p1, p1

    invoke-static {p1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p1

    invoke-virtual {p4, p0, p1}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p3, p4}, Landroid/widget/EdgeEffect;->draw(Landroid/graphics/Canvas;)Z

    move-result p0

    invoke-virtual {p4, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return p0
.end method


# virtual methods
.method public final m0(Lg1/K;)V
    .locals 26

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget v2, v1, LT/Q;->Y:I

    packed-switch v2, :pswitch_data_0

    iget-object v2, v0, Lg1/K;->I:LQ0/b;

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v3

    iget-object v5, v1, LT/Q;->Z:LT/r;

    invoke-virtual {v5, v3, v4}, LT/r;->i(J)V

    iget-object v3, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v3}, LB/d;->j()LO0/s;

    move-result-object v3

    invoke-static {v3}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v3

    iget-object v4, v5, LT/r;->d:Lv0/g0;

    invoke-virtual {v4}, Lv0/g0;->getValue()Ljava/lang/Object;

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v6

    invoke-static {v6, v7}, LN0/e;->e(J)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    goto/16 :goto_19

    :cond_0
    invoke-virtual {v3}, Landroid/graphics/Canvas;->isHardwareAccelerated()Z

    move-result v4

    iget-object v6, v1, LT/Q;->a0:LT/J;

    if-nez v4, :cond_9

    iget-object v2, v6, LT/J;->d:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_1
    iget-object v2, v6, LT/J;->e:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_2
    iget-object v2, v6, LT/J;->f:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_3
    iget-object v2, v6, LT/J;->g:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_4
    iget-object v2, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_5
    iget-object v2, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_6
    iget-object v2, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_7
    iget-object v2, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->finish()V

    :cond_8
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    goto/16 :goto_19

    :cond_9
    sget v4, LT/D;->a:F

    invoke-virtual {v0, v4}, Lg1/K;->o0(F)F

    move-result v4

    iget-object v7, v6, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v7}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v7

    if-nez v7, :cond_b

    iget-object v7, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    invoke-static {v7}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v7

    if-nez v7, :cond_b

    iget-object v7, v6, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v7}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v7

    if-nez v7, :cond_b

    iget-object v7, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    invoke-static {v7}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v7

    if-eqz v7, :cond_a

    goto :goto_0

    :cond_a
    const/4 v7, 0x0

    goto :goto_1

    :cond_b
    :goto_0
    const/4 v7, 0x1

    :goto_1
    iget-object v10, v6, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-nez v10, :cond_d

    iget-object v10, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-nez v10, :cond_d

    iget-object v10, v6, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-nez v10, :cond_d

    iget-object v10, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-eqz v10, :cond_c

    goto :goto_2

    :cond_c
    const/4 v10, 0x0

    goto :goto_3

    :cond_d
    :goto_2
    const/4 v10, 0x1

    :goto_3
    if-eqz v7, :cond_e

    if-eqz v10, :cond_e

    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v11

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getWidth()I

    move-result v12

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getHeight()I

    move-result v13

    invoke-static {v11, v12, v13}, LR0/g;->m(Landroid/graphics/RenderNode;II)V

    goto :goto_4

    :cond_e
    if-eqz v7, :cond_f

    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v11

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getWidth()I

    move-result v12

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v13

    mul-int/lit8 v13, v13, 0x2

    add-int/2addr v13, v12

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getHeight()I

    move-result v12

    invoke-static {v11, v13, v12}, LR0/g;->m(Landroid/graphics/RenderNode;II)V

    goto :goto_4

    :cond_f
    if-eqz v10, :cond_35

    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v11

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getWidth()I

    move-result v12

    invoke-virtual {v3}, Landroid/graphics/Canvas;->getHeight()I

    move-result v13

    invoke-static {v4}, LM4/a;->f(F)I

    move-result v14

    mul-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v13

    invoke-static {v11, v12, v14}, LR0/g;->m(Landroid/graphics/RenderNode;II)V

    :goto_4
    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v11

    invoke-static {v11}, LR0/g;->b(Landroid/graphics/RenderNode;)Landroid/graphics/RecordingCanvas;

    move-result-object v11

    iget-object v12, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    invoke-static {v12}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v12

    const/high16 v13, 0x42b40000    # 90.0f

    sget-object v14, LV/v0;->J:LV/v0;

    if-eqz v12, :cond_11

    iget-object v12, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    if-nez v12, :cond_10

    invoke-virtual {v6, v14}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v12

    iput-object v12, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    :cond_10
    invoke-static {v13, v12, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    invoke-virtual {v12}, Landroid/widget/EdgeEffect;->finish()V

    :cond_11
    iget-object v12, v6, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v12}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v12

    const/high16 v15, 0x43870000    # 270.0f

    const-wide v17, 0xffffffffL

    const/16 v13, 0x1f

    if-eqz v12, :cond_16

    invoke-virtual {v6}, LT/J;->c()Landroid/widget/EdgeEffect;

    move-result-object v12

    invoke-static {v15, v12, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v19

    iget-object v15, v6, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v15}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v15

    if-eqz v15, :cond_15

    invoke-virtual {v5}, LT/r;->c()J

    move-result-wide v20

    move v15, v10

    and-long v9, v20, v17

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    iget-object v10, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    if-nez v10, :cond_12

    invoke-virtual {v6, v14}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v10

    iput-object v10, v6, LT/J;->j:Landroid/widget/EdgeEffect;

    :cond_12
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v8, v13, :cond_13

    invoke-static {v12}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v12

    move/from16 v22, v4

    :goto_5
    const/4 v13, 0x1

    goto :goto_6

    :cond_13
    move/from16 v22, v4

    const/4 v12, 0x0

    goto :goto_5

    :goto_6
    int-to-float v4, v13

    sub-float/2addr v4, v9

    const/16 v9, 0x1f

    if-lt v8, v9, :cond_14

    invoke-static {v10, v12, v4}, LK1/g;->c(Landroid/widget/EdgeEffect;FF)F

    goto :goto_7

    :cond_14
    invoke-virtual {v10, v12, v4}, Landroid/widget/EdgeEffect;->onPull(FF)V

    goto :goto_7

    :cond_15
    move/from16 v22, v4

    move v15, v10

    goto :goto_7

    :cond_16
    move/from16 v22, v4

    move v15, v10

    const/16 v19, 0x0

    :goto_7
    iget-object v4, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v4

    const/high16 v8, 0x43340000    # 180.0f

    sget-object v9, LV/v0;->I:LV/v0;

    if-eqz v4, :cond_18

    iget-object v4, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    if-nez v4, :cond_17

    invoke-virtual {v6, v9}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v4

    iput-object v4, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    :cond_17
    invoke-static {v8, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    invoke-virtual {v4}, Landroid/widget/EdgeEffect;->finish()V

    :cond_18
    iget-object v4, v6, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v4

    const/16 v10, 0x20

    if-eqz v4, :cond_1f

    invoke-virtual {v6}, LT/J;->e()Landroid/widget/EdgeEffect;

    move-result-object v4

    const/4 v12, 0x0

    invoke-static {v12, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v13

    if-nez v13, :cond_1a

    if-eqz v19, :cond_19

    goto :goto_8

    :cond_19
    const/4 v13, 0x0

    goto :goto_9

    :cond_1a
    :goto_8
    const/4 v13, 0x1

    :goto_9
    iget-object v12, v6, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v12}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v12

    if-eqz v12, :cond_1e

    invoke-virtual {v5}, LT/r;->c()J

    move-result-wide v23

    move-object/from16 v25, v9

    shr-long v8, v23, v10

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iget-object v9, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    move-object/from16 v12, v25

    if-nez v9, :cond_1b

    invoke-virtual {v6, v12}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v9

    iput-object v9, v6, LT/J;->h:Landroid/widget/EdgeEffect;

    :cond_1b
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    move/from16 v19, v13

    const/16 v13, 0x1f

    if-lt v10, v13, :cond_1c

    invoke-static {v4}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v4

    goto :goto_a

    :cond_1c
    const/4 v4, 0x0

    :goto_a
    if-lt v10, v13, :cond_1d

    invoke-static {v9, v4, v8}, LK1/g;->c(Landroid/widget/EdgeEffect;FF)F

    goto :goto_b

    :cond_1d
    invoke-virtual {v9, v4, v8}, Landroid/widget/EdgeEffect;->onPull(FF)V

    goto :goto_b

    :cond_1e
    move-object v12, v9

    move/from16 v19, v13

    goto :goto_b

    :cond_1f
    move-object v12, v9

    :goto_b
    iget-object v4, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_21

    iget-object v4, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    if-nez v4, :cond_20

    invoke-virtual {v6, v14}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v4

    iput-object v4, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    :cond_20
    const/high16 v8, 0x43870000    # 270.0f

    invoke-static {v8, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    invoke-virtual {v4}, Landroid/widget/EdgeEffect;->finish()V

    :cond_21
    iget-object v4, v6, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_28

    invoke-virtual {v6}, LT/J;->d()Landroid/widget/EdgeEffect;

    move-result-object v4

    const/high16 v8, 0x42b40000    # 90.0f

    invoke-static {v8, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v8

    if-nez v8, :cond_23

    if-eqz v19, :cond_22

    goto :goto_c

    :cond_22
    const/4 v13, 0x0

    goto :goto_d

    :cond_23
    :goto_c
    const/4 v13, 0x1

    :goto_d
    iget-object v8, v6, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v8}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v8

    if-eqz v8, :cond_27

    invoke-virtual {v5}, LT/r;->c()J

    move-result-wide v8

    and-long v8, v8, v17

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iget-object v9, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    if-nez v9, :cond_24

    invoke-virtual {v6, v14}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v9

    iput-object v9, v6, LT/J;->k:Landroid/widget/EdgeEffect;

    :cond_24
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v14, 0x1f

    if-lt v10, v14, :cond_25

    invoke-static {v4}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v4

    goto :goto_e

    :cond_25
    const/4 v4, 0x0

    :goto_e
    if-lt v10, v14, :cond_26

    invoke-static {v9, v4, v8}, LK1/g;->c(Landroid/widget/EdgeEffect;FF)F

    goto :goto_f

    :cond_26
    invoke-virtual {v9, v4, v8}, Landroid/widget/EdgeEffect;->onPull(FF)V

    :cond_27
    :goto_f
    move/from16 v19, v13

    :cond_28
    iget-object v4, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_2a

    iget-object v4, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    if-nez v4, :cond_29

    invoke-virtual {v6, v12}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v4

    iput-object v4, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    :cond_29
    const/4 v8, 0x0

    invoke-static {v8, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    invoke-virtual {v4}, Landroid/widget/EdgeEffect;->finish()V

    goto :goto_10

    :cond_2a
    const/4 v8, 0x0

    :goto_10
    iget-object v4, v6, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-virtual {v6}, LT/J;->b()Landroid/widget/EdgeEffect;

    move-result-object v4

    const/high16 v9, 0x43340000    # 180.0f

    invoke-static {v9, v4, v11}, LT/Q;->n1(FLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v9

    if-nez v9, :cond_2c

    if-eqz v19, :cond_2b

    goto :goto_11

    :cond_2b
    const/4 v9, 0x0

    goto :goto_12

    :cond_2c
    :goto_11
    const/4 v9, 0x1

    :goto_12
    iget-object v10, v6, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-eqz v10, :cond_30

    invoke-virtual {v5}, LT/r;->c()J

    move-result-wide v13

    const/16 v10, 0x20

    shr-long/2addr v13, v10

    long-to-int v10, v13

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    iget-object v13, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    if-nez v13, :cond_2d

    invoke-virtual {v6, v12}, LT/J;->a(LV/v0;)Landroid/widget/EdgeEffect;

    move-result-object v13

    iput-object v13, v6, LT/J;->i:Landroid/widget/EdgeEffect;

    :cond_2d
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1f

    if-lt v6, v12, :cond_2e

    invoke-static {v4}, LK1/g;->b(Landroid/widget/EdgeEffect;)F

    move-result v4

    :goto_13
    const/4 v14, 0x1

    goto :goto_14

    :cond_2e
    move v4, v8

    goto :goto_13

    :goto_14
    int-to-float v14, v14

    sub-float/2addr v14, v10

    if-lt v6, v12, :cond_2f

    invoke-static {v13, v4, v14}, LK1/g;->c(Landroid/widget/EdgeEffect;FF)F

    goto :goto_15

    :cond_2f
    invoke-virtual {v13, v4, v14}, Landroid/widget/EdgeEffect;->onPull(FF)V

    :cond_30
    :goto_15
    move/from16 v19, v9

    :cond_31
    if-eqz v19, :cond_32

    invoke-virtual {v5}, LT/r;->d()V

    :cond_32
    if-eqz v15, :cond_33

    move v12, v8

    goto :goto_16

    :cond_33
    move/from16 v12, v22

    :goto_16
    if-eqz v7, :cond_34

    move v4, v8

    goto :goto_17

    :cond_34
    move/from16 v4, v22

    :goto_17
    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v5

    new-instance v6, LO0/b;

    invoke-direct {v6}, LO0/b;-><init>()V

    iput-object v11, v6, LO0/b;->a:Landroid/graphics/Canvas;

    invoke-interface {v2}, LQ0/d;->a()J

    move-result-wide v7

    iget-object v9, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v9}, LB/d;->m()LD1/c;

    move-result-object v9

    iget-object v10, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v10}, LB/d;->r()LD1/m;

    move-result-object v10

    iget-object v11, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v11}, LB/d;->j()LO0/s;

    move-result-object v11

    iget-object v13, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v13}, LB/d;->s()J

    move-result-wide v13

    iget-object v15, v2, LQ0/b;->J:LB/d;

    iget-object v1, v15, LB/d;->K:Ljava/lang/Object;

    check-cast v1, LR0/c;

    invoke-virtual {v15, v0}, LB/d;->D(LD1/c;)V

    invoke-virtual {v15, v5}, LB/d;->F(LD1/m;)V

    invoke-virtual {v15, v6}, LB/d;->C(LO0/s;)V

    invoke-virtual {v15, v7, v8}, LB/d;->G(J)V

    const/4 v5, 0x0

    iput-object v5, v15, LB/d;->K:Ljava/lang/Object;

    invoke-virtual {v6}, LO0/b;->g()V

    :try_start_0
    iget-object v5, v2, LQ0/b;->J:LB/d;

    iget-object v5, v5, LB/d;->J:Ljava/lang/Object;

    check-cast v5, LC/f;

    invoke-virtual {v5, v12, v4}, LC/f;->x(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, v2, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    neg-float v5, v12

    neg-float v4, v4

    invoke-virtual {v0, v5, v4}, LC/f;->x(FF)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    invoke-virtual {v6}, LO0/b;->b()V

    iget-object v0, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v0, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v0, v10}, LB/d;->F(LD1/m;)V

    invoke-virtual {v0, v11}, LB/d;->C(LO0/s;)V

    invoke-virtual {v0, v13, v14}, LB/d;->G(J)V

    iput-object v1, v0, LB/d;->K:Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v0

    invoke-static {v0}, LR0/g;->t(Landroid/graphics/RenderNode;)V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    move-result v0

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual/range {p0 .. p0}, LT/Q;->p1()Landroid/graphics/RenderNode;

    move-result-object v1

    invoke-static {v3, v1}, LR0/g;->i(Landroid/graphics/Canvas;Landroid/graphics/RenderNode;)V

    invoke-virtual {v3, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_19

    :catchall_0
    move-exception v0

    goto :goto_18

    :catchall_1
    move-exception v0

    move-object v3, v0

    :try_start_3
    iget-object v0, v2, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    neg-float v5, v12

    neg-float v4, v4

    invoke-virtual {v0, v5, v4}, LC/f;->x(FF)V

    throw v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_18
    invoke-virtual {v6}, LO0/b;->b()V

    iget-object v2, v2, LQ0/b;->J:LB/d;

    invoke-virtual {v2, v9}, LB/d;->D(LD1/c;)V

    invoke-virtual {v2, v10}, LB/d;->F(LD1/m;)V

    invoke-virtual {v2, v11}, LB/d;->C(LO0/s;)V

    invoke-virtual {v2, v13, v14}, LB/d;->G(J)V

    iput-object v1, v2, LB/d;->K:Ljava/lang/Object;

    throw v0

    :cond_35
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    :goto_19
    return-void

    :pswitch_0
    iget-object v1, v0, Lg1/K;->I:LQ0/b;

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    move-object/from16 v4, p0

    iget-object v5, v4, LT/Q;->Z:LT/r;

    invoke-virtual {v5, v2, v3}, LT/r;->i(J)V

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v2

    invoke-static {v2, v3}, LN0/e;->e(J)Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    goto/16 :goto_21

    :cond_36
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    iget-object v2, v5, LT/r;->d:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    iget-object v2, v1, LQ0/b;->J:LB/d;

    invoke-virtual {v2}, LB/d;->j()LO0/s;

    move-result-object v2

    invoke-static {v2}, LO0/c;->a(LO0/s;)Landroid/graphics/Canvas;

    move-result-object v2

    iget-object v3, v4, LT/Q;->a0:LT/J;

    iget-object v6, v3, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v6}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v6

    const/16 v7, 0x20

    iget-object v8, v4, LT/Q;->b0:Ljava/lang/Object;

    check-cast v8, LY/b0;

    const-wide v9, 0xffffffffL

    if-eqz v6, :cond_37

    invoke-virtual {v3}, LT/J;->c()Landroid/widget/EdgeEffect;

    move-result-object v6

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v12

    and-long/2addr v12, v9

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    neg-float v12, v12

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v13

    invoke-interface {v8, v13}, LY/b0;->b(LD1/m;)F

    move-result v13

    invoke-virtual {v0, v13}, Lg1/K;->o0(F)F

    move-result v13

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v14, v12

    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    shl-long/2addr v14, v7

    and-long/2addr v12, v9

    or-long/2addr v12, v14

    const/high16 v14, 0x43870000    # 270.0f

    invoke-static {v14, v12, v13, v6, v2}, LT/Q;->o1(FJLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v6

    goto :goto_1a

    :cond_37
    const/4 v6, 0x0

    :goto_1a
    iget-object v12, v3, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v12}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v12

    const/4 v13, 0x0

    if-eqz v12, :cond_3a

    invoke-virtual {v3}, LT/J;->e()Landroid/widget/EdgeEffect;

    move-result-object v12

    invoke-interface {v8}, LY/b0;->d()F

    move-result v15

    invoke-virtual {v0, v15}, Lg1/K;->o0(F)F

    move-result v15

    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v13, v11

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    move-object v15, v5

    int-to-long v4, v11

    shl-long/2addr v13, v7

    and-long/2addr v4, v9

    or-long/2addr v4, v13

    const/4 v11, 0x0

    invoke-static {v11, v4, v5, v12, v2}, LT/Q;->o1(FJLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v4

    if-nez v4, :cond_39

    if-eqz v6, :cond_38

    goto :goto_1b

    :cond_38
    const/4 v6, 0x0

    goto :goto_1c

    :cond_39
    :goto_1b
    const/4 v6, 0x1

    goto :goto_1c

    :cond_3a
    move-object v15, v5

    :goto_1c
    iget-object v4, v3, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-virtual {v3}, LT/J;->d()Landroid/widget/EdgeEffect;

    move-result-object v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v11

    shr-long/2addr v11, v7

    long-to-int v5, v11

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v5}, LM4/a;->f(F)I

    move-result v5

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v11

    invoke-interface {v8, v11}, LY/b0;->a(LD1/m;)F

    move-result v11

    int-to-float v5, v5

    neg-float v5, v5

    invoke-virtual {v0, v11}, Lg1/K;->o0(F)F

    move-result v11

    add-float/2addr v11, v5

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v12, v5

    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    move-object v11, v15

    int-to-long v14, v5

    shl-long/2addr v12, v7

    and-long/2addr v14, v9

    or-long/2addr v12, v14

    const/high16 v5, 0x42b40000    # 90.0f

    invoke-static {v5, v12, v13, v4, v2}, LT/Q;->o1(FJLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v4

    if-nez v4, :cond_3c

    if-eqz v6, :cond_3b

    goto :goto_1d

    :cond_3b
    const/4 v6, 0x0

    goto :goto_1e

    :cond_3c
    :goto_1d
    const/4 v6, 0x1

    goto :goto_1e

    :cond_3d
    move-object v11, v15

    :goto_1e
    iget-object v4, v3, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v4}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-virtual {v3}, LT/J;->b()Landroid/widget/EdgeEffect;

    move-result-object v3

    invoke-interface {v8}, LY/b0;->c()F

    move-result v4

    invoke-virtual {v0, v4}, Lg1/K;->o0(F)F

    move-result v0

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    shr-long/2addr v4, v7

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    neg-float v4, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v12

    and-long/2addr v12, v9

    long-to-int v1, v12

    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    neg-float v1, v1

    add-float/2addr v1, v0

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v4, v0

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v0, v0

    shl-long/2addr v4, v7

    and-long/2addr v0, v9

    or-long/2addr v0, v4

    const/high16 v4, 0x43340000    # 180.0f

    invoke-static {v4, v0, v1, v3, v2}, LT/Q;->o1(FJLandroid/widget/EdgeEffect;Landroid/graphics/Canvas;)Z

    move-result v0

    if-nez v0, :cond_3f

    if-eqz v6, :cond_3e

    goto :goto_1f

    :cond_3e
    const/16 v16, 0x0

    goto :goto_20

    :cond_3f
    :goto_1f
    const/16 v16, 0x1

    :goto_20
    move/from16 v6, v16

    :cond_40
    if-eqz v6, :cond_41

    invoke-virtual {v11}, LT/r;->d()V

    :cond_41
    :goto_21
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public p1()Landroid/graphics/RenderNode;
    .locals 1

    iget-object v0, p0, LT/Q;->b0:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/RenderNode;

    if-nez v0, :cond_0

    invoke-static {}, LR0/g;->r()Landroid/graphics/RenderNode;

    move-result-object v0

    iput-object v0, p0, LT/Q;->b0:Ljava/lang/Object;

    :cond_0
    return-object v0
.end method
