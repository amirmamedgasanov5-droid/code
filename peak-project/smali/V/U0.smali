.class public final LV/U0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final synthetic a:LV/X0;


# direct methods
.method public constructor <init>(LV/X0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV/U0;->a:LV/X0;

    return-void
.end method


# virtual methods
.method public final a(IJ)J
    .locals 23

    move/from16 v0, p1

    move-wide/from16 v1, p2

    move-object/from16 v3, p0

    iget-object v4, v3, LV/U0;->a:LV/X0;

    iput v0, v4, LV/X0;->j:I

    iget-object v5, v4, LV/X0;->b:LT/r;

    if-eqz v5, :cond_39

    iget-object v6, v4, LV/X0;->a:LV/Q0;

    invoke-interface {v6}, LV/Q0;->a()Z

    move-result v6

    if-nez v6, :cond_0

    iget-object v6, v4, LV/X0;->a:LV/Q0;

    invoke-interface {v6}, LV/Q0;->c()Z

    move-result v6

    if-eqz v6, :cond_39

    :cond_0
    iget v0, v4, LV/X0;->j:I

    iget-wide v6, v5, LT/r;->g:J

    invoke-static {v6, v7}, LN0/e;->e(J)Z

    move-result v6

    iget-object v4, v4, LV/X0;->m:LE0/e;

    if-eqz v6, :cond_1

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v4, LE0/e;->J:Ljava/lang/Object;

    check-cast v0, LV/X0;

    iget-object v4, v0, LV/X0;->k:LV/z0;

    iget v5, v0, LV/X0;->j:I

    invoke-virtual {v0, v4, v1, v2, v5}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v0

    new-instance v2, LN0/b;

    invoke-direct {v2, v0, v1}, LN0/b;-><init>(J)V

    iget-wide v0, v2, LN0/b;->a:J

    goto/16 :goto_1b

    :cond_1
    iget-boolean v6, v5, LT/r;->f:Z

    const/4 v7, 0x1

    const-wide/16 v8, 0x0

    iget-object v10, v5, LT/r;->c:LT/J;

    if-nez v6, :cond_6

    iget-object v6, v10, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v6}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5, v8, v9}, LT/r;->f(J)F

    :cond_2
    iget-object v6, v10, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v6}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5, v8, v9}, LT/r;->g(J)F

    :cond_3
    iget-object v6, v10, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v6}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5, v8, v9}, LT/r;->h(J)F

    :cond_4
    iget-object v6, v10, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v6}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-virtual {v5, v8, v9}, LT/r;->e(J)F

    :cond_5
    iput-boolean v7, v5, LT/r;->f:Z

    :cond_6
    sget v6, LT/t;->a:I

    const/4 v6, 0x2

    if-ne v0, v6, :cond_7

    const/high16 v6, 0x40800000    # 4.0f

    goto :goto_0

    :cond_7
    const/high16 v6, 0x3f800000    # 1.0f

    :goto_0
    invoke-static {v1, v2, v6}, LN0/b;->i(JF)J

    move-result-wide v11

    const-wide v13, 0xffffffffL

    and-long v7, v1, v13

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-nez v8, :cond_8

    move v3, v9

    move-object v8, v10

    move-object v10, v4

    goto/16 :goto_2

    :cond_8
    iget-object v8, v10, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v8}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    cmpg-float v8, v8, v9

    if-gez v8, :cond_b

    invoke-virtual {v5, v11, v12}, LT/r;->h(J)F

    move-result v8

    iget-object v15, v10, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v15}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v15

    if-nez v15, :cond_9

    invoke-virtual {v10}, LT/J;->e()Landroid/widget/EdgeEffect;

    move-result-object v15

    invoke-virtual {v15}, Landroid/widget/EdgeEffect;->finish()V

    :cond_9
    move-object/from16 v19, v10

    and-long v9, v11, v13

    long-to-int v9, v9

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    cmpg-float v9, v8, v9

    if-nez v9, :cond_a

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    :goto_1
    move-object v10, v4

    move v3, v8

    move-object/from16 v8, v19

    goto :goto_2

    :cond_a
    div-float/2addr v8, v6

    goto :goto_1

    :cond_b
    move-object v8, v10

    iget-object v9, v8, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v9}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    const/4 v10, 0x0

    cmpl-float v9, v9, v10

    if-lez v9, :cond_e

    invoke-virtual {v5, v11, v12}, LT/r;->e(J)F

    move-result v9

    iget-object v10, v8, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v10}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v10

    if-nez v10, :cond_c

    invoke-virtual {v8}, LT/J;->b()Landroid/widget/EdgeEffect;

    move-result-object v10

    invoke-virtual {v10}, Landroid/widget/EdgeEffect;->finish()V

    :cond_c
    move-object v10, v4

    and-long v3, v11, v13

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    cmpg-float v3, v9, v3

    if-nez v3, :cond_d

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    goto :goto_2

    :cond_d
    div-float v3, v9, v6

    goto :goto_2

    :cond_e
    move-object v10, v4

    const/4 v3, 0x0

    :goto_2
    const/16 v4, 0x20

    shr-long v13, v1, v4

    long-to-int v9, v13

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    const/16 v20, 0x0

    cmpg-float v13, v13, v20

    if-nez v13, :cond_f

    move/from16 v6, v20

    goto :goto_3

    :cond_f
    iget-object v13, v8, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v13}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v13

    if-eqz v13, :cond_12

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    cmpg-float v13, v13, v20

    if-gez v13, :cond_12

    invoke-virtual {v5, v11, v12}, LT/r;->f(J)F

    move-result v13

    iget-object v14, v8, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v14}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v14

    if-nez v14, :cond_10

    invoke-virtual {v8}, LT/J;->c()Landroid/widget/EdgeEffect;

    move-result-object v14

    invoke-virtual {v14}, Landroid/widget/EdgeEffect;->finish()V

    :cond_10
    shr-long/2addr v11, v4

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    cmpg-float v11, v13, v11

    if-nez v11, :cond_11

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    goto :goto_3

    :cond_11
    div-float v6, v13, v6

    goto :goto_3

    :cond_12
    iget-object v13, v8, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v13}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v13

    if-eqz v13, :cond_14

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    const/4 v14, 0x0

    cmpl-float v13, v13, v14

    if-lez v13, :cond_14

    invoke-virtual {v5, v11, v12}, LT/r;->g(J)F

    move-result v13

    iget-object v14, v8, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v14}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v14

    if-nez v14, :cond_13

    invoke-virtual {v8}, LT/J;->d()Landroid/widget/EdgeEffect;

    move-result-object v14

    invoke-virtual {v14}, Landroid/widget/EdgeEffect;->finish()V

    :cond_13
    shr-long/2addr v11, v4

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    cmpg-float v11, v13, v11

    if-nez v11, :cond_11

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    goto :goto_3

    :cond_14
    const/4 v6, 0x0

    :goto_3
    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v11, v6

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v13, v3

    shl-long/2addr v11, v4

    const-wide v15, 0xffffffffL

    and-long/2addr v13, v15

    or-long/2addr v11, v13

    const-wide/16 v13, 0x0

    invoke-static {v11, v12, v13, v14}, LN0/b;->c(JJ)Z

    move-result v3

    if-nez v3, :cond_15

    invoke-virtual {v5}, LT/r;->d()V

    :cond_15
    invoke-static {v1, v2, v11, v12}, LN0/b;->g(JJ)J

    move-result-wide v1

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v10, LE0/e;->J:Ljava/lang/Object;

    check-cast v3, LV/X0;

    iget-object v6, v3, LV/X0;->k:LV/z0;

    iget v10, v3, LV/X0;->j:I

    invoke-virtual {v3, v6, v1, v2, v10}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v13

    new-instance v3, LN0/b;

    invoke-direct {v3, v13, v14}, LN0/b;-><init>(J)V

    iget-wide v13, v3, LN0/b;->a:J

    move-wide/from16 v17, v11

    invoke-static {v1, v2, v13, v14}, LN0/b;->g(JJ)J

    move-result-wide v10

    move v3, v7

    shr-long v6, v1, v4

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    const/4 v7, 0x0

    cmpg-float v6, v6, v7

    if-nez v6, :cond_17

    move-object v6, v5

    const-wide v19, 0xffffffffL

    and-long v4, v1, v19

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    cmpg-float v4, v4, v7

    if-nez v4, :cond_16

    move-object/from16 p2, v6

    move-object v4, v8

    goto :goto_5

    :cond_16
    move-object/from16 v19, v8

    const/16 v4, 0x20

    goto :goto_4

    :cond_17
    move-object v6, v5

    move-object/from16 v19, v8

    :goto_4
    shr-long v7, v13, v4

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    move-object/from16 p2, v6

    if-nez v4, :cond_18

    const-wide v7, 0xffffffffL

    and-long v5, v13, v7

    long-to-int v4, v5

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const/4 v5, 0x0

    cmpg-float v4, v4, v5

    if-nez v4, :cond_18

    move-object/from16 v4, v19

    goto :goto_5

    :cond_18
    move-object/from16 v4, v19

    iget-object v5, v4, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v5}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v5

    if-nez v5, :cond_19

    iget-object v5, v4, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v5}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v5

    if-nez v5, :cond_19

    iget-object v5, v4, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v5}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v5

    if-nez v5, :cond_19

    iget-object v5, v4, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v5}, LT/J;->g(Landroid/widget/EdgeEffect;)Z

    move-result v5

    if-eqz v5, :cond_1a

    :cond_19
    invoke-virtual/range {p2 .. p2}, LT/r;->a()V

    :cond_1a
    :goto_5
    const/4 v6, 0x1

    if-ne v0, v6, :cond_1b

    move v0, v6

    goto :goto_6

    :cond_1b
    const/4 v0, 0x0

    :goto_6
    if-eqz v0, :cond_21

    const/16 v0, 0x20

    shr-long v7, v10, v0

    long-to-int v0, v7

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    const/high16 v8, 0x3f000000    # 0.5f

    cmpl-float v7, v7, v8

    const/high16 v12, -0x41000000    # -0.5f

    if-lez v7, :cond_1c

    move-object/from16 v7, p2

    invoke-virtual {v7, v10, v11}, LT/r;->f(J)F

    :goto_7
    move v0, v6

    :goto_8
    const-wide v21, 0xffffffffL

    goto :goto_9

    :cond_1c
    move-object/from16 v7, p2

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    cmpg-float v0, v0, v12

    if-gez v0, :cond_1d

    invoke-virtual {v7, v10, v11}, LT/r;->g(J)F

    goto :goto_7

    :cond_1d
    const/4 v0, 0x0

    goto :goto_8

    :goto_9
    and-long v5, v10, v21

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    cmpl-float v6, v6, v8

    if-lez v6, :cond_1e

    invoke-virtual {v7, v10, v11}, LT/r;->h(J)F

    :goto_a
    const/4 v5, 0x1

    goto :goto_b

    :cond_1e
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    cmpg-float v5, v5, v12

    if-gez v5, :cond_1f

    invoke-virtual {v7, v10, v11}, LT/r;->e(J)F

    goto :goto_a

    :cond_1f
    const/4 v5, 0x0

    :goto_b
    if-nez v0, :cond_20

    if-eqz v5, :cond_22

    :cond_20
    const/4 v0, 0x1

    :goto_c
    const-wide/16 v5, 0x0

    goto :goto_d

    :cond_21
    move-object/from16 v7, p2

    :cond_22
    const/4 v0, 0x0

    goto :goto_c

    :goto_d
    invoke-static {v1, v2, v5, v6}, LN0/b;->c(JJ)Z

    move-result v1

    if-nez v1, :cond_37

    iget-object v1, v4, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v1}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    const/4 v2, 0x0

    cmpg-float v1, v1, v2

    if-gez v1, :cond_25

    invoke-virtual {v4}, LT/J;->c()Landroid/widget/EdgeEffect;

    move-result-object v1

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    instance-of v5, v1, LT/P;

    if-eqz v5, :cond_23

    check-cast v1, LT/P;

    iget v5, v1, LT/P;->b:F

    add-float/2addr v5, v2

    iput v5, v1, LT/P;->b:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v5, v1, LT/P;->a:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_24

    invoke-virtual {v1}, LT/P;->onRelease()V

    goto :goto_e

    :cond_23
    invoke-virtual {v1}, Landroid/widget/EdgeEffect;->onRelease()V

    :cond_24
    :goto_e
    iget-object v1, v4, LT/J;->f:Landroid/widget/EdgeEffect;

    invoke-static {v1}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v1

    goto :goto_f

    :cond_25
    const/4 v1, 0x0

    :goto_f
    iget-object v2, v4, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v2}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_2a

    invoke-virtual {v4}, LT/J;->d()Landroid/widget/EdgeEffect;

    move-result-object v2

    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    instance-of v6, v2, LT/P;

    if-eqz v6, :cond_26

    check-cast v2, LT/P;

    iget v6, v2, LT/P;->b:F

    add-float/2addr v6, v5

    iput v6, v2, LT/P;->b:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, v2, LT/P;->a:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_27

    invoke-virtual {v2}, LT/P;->onRelease()V

    goto :goto_10

    :cond_26
    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->onRelease()V

    :cond_27
    :goto_10
    if-nez v1, :cond_29

    iget-object v1, v4, LT/J;->g:Landroid/widget/EdgeEffect;

    invoke-static {v1}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_11

    :cond_28
    const/4 v1, 0x0

    goto :goto_12

    :cond_29
    :goto_11
    const/4 v1, 0x1

    :cond_2a
    :goto_12
    iget-object v2, v4, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v2}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/4 v5, 0x0

    cmpg-float v2, v2, v5

    if-gez v2, :cond_2f

    invoke-virtual {v4}, LT/J;->e()Landroid/widget/EdgeEffect;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    instance-of v6, v2, LT/P;

    if-eqz v6, :cond_2b

    check-cast v2, LT/P;

    iget v6, v2, LT/P;->b:F

    add-float/2addr v6, v5

    iput v6, v2, LT/P;->b:F

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, v2, LT/P;->a:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_2c

    invoke-virtual {v2}, LT/P;->onRelease()V

    goto :goto_13

    :cond_2b
    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->onRelease()V

    :cond_2c
    :goto_13
    if-nez v1, :cond_2e

    iget-object v1, v4, LT/J;->d:Landroid/widget/EdgeEffect;

    invoke-static {v1}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v1

    if-eqz v1, :cond_2d

    goto :goto_14

    :cond_2d
    const/4 v1, 0x0

    goto :goto_15

    :cond_2e
    :goto_14
    const/4 v1, 0x1

    :cond_2f
    :goto_15
    iget-object v2, v4, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v2}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    const/4 v5, 0x0

    cmpl-float v2, v2, v5

    if-lez v2, :cond_34

    invoke-virtual {v4}, LT/J;->b()Landroid/widget/EdgeEffect;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    instance-of v5, v2, LT/P;

    if-eqz v5, :cond_30

    check-cast v2, LT/P;

    iget v5, v2, LT/P;->b:F

    add-float/2addr v5, v3

    iput v5, v2, LT/P;->b:F

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v5, v2, LT/P;->a:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_31

    invoke-virtual {v2}, LT/P;->onRelease()V

    goto :goto_16

    :cond_30
    invoke-virtual {v2}, Landroid/widget/EdgeEffect;->onRelease()V

    :cond_31
    :goto_16
    if-nez v1, :cond_33

    iget-object v1, v4, LT/J;->e:Landroid/widget/EdgeEffect;

    invoke-static {v1}, LT/J;->f(Landroid/widget/EdgeEffect;)Z

    move-result v1

    if-eqz v1, :cond_32

    goto :goto_17

    :cond_32
    const/4 v1, 0x0

    goto :goto_18

    :cond_33
    :goto_17
    const/4 v1, 0x1

    :cond_34
    :goto_18
    if-nez v1, :cond_36

    if-eqz v0, :cond_35

    goto :goto_19

    :cond_35
    const/16 v19, 0x0

    goto :goto_1a

    :cond_36
    :goto_19
    const/16 v19, 0x1

    :goto_1a
    move/from16 v0, v19

    :cond_37
    if-eqz v0, :cond_38

    invoke-virtual {v7}, LT/r;->d()V

    :cond_38
    move-wide/from16 v0, v17

    invoke-static {v0, v1, v13, v14}, LN0/b;->h(JJ)J

    move-result-wide v0

    goto :goto_1b

    :cond_39
    iget-object v3, v4, LV/X0;->k:LV/z0;

    invoke-virtual {v4, v3, v1, v2, v0}, LV/X0;->c(LV/z0;JI)J

    move-result-wide v0

    :goto_1b
    return-wide v0
.end method
