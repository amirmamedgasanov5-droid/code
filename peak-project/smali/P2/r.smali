.class public final synthetic LP2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:F

.field public final synthetic K:I

.field public final synthetic L:LR/c;

.field public final synthetic M:LR/c;

.field public final synthetic N:Lv0/Y;

.field public final synthetic O:Lv0/Y;

.field public final synthetic P:Lv0/d0;


# direct methods
.method public synthetic constructor <init>(ZFILR/c;LR/c;Lv0/Y;Lv0/Y;Lv0/d0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LP2/r;->I:Z

    iput p2, p0, LP2/r;->J:F

    iput p3, p0, LP2/r;->K:I

    iput-object p4, p0, LP2/r;->L:LR/c;

    iput-object p5, p0, LP2/r;->M:LR/c;

    iput-object p6, p0, LP2/r;->N:Lv0/Y;

    iput-object p7, p0, LP2/r;->O:Lv0/Y;

    iput-object p8, p0, LP2/r;->P:Lv0/d0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 34

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    check-cast v0, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v12, 0x3da3d70a    # 0.08f

    const/4 v13, 0x1

    iget-boolean v2, v1, LP2/r;->I:Z

    iget v3, v1, LP2/r;->J:F

    const/4 v14, 0x0

    const/16 v16, 0x20

    const-wide v17, 0xffffffffL

    if-eqz v2, :cond_0

    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v19

    const/4 v15, 0x0

    :goto_0
    const/16 v2, 0x16

    if-ge v15, v2, :cond_5

    int-to-float v2, v15

    mul-float v2, v2, v19

    const/16 v3, 0x15

    int-to-float v3, v3

    div-float/2addr v2, v3

    sget-wide v3, LO0/u;->c:J

    invoke-static {v3, v4, v12}, LO0/u;->b(JF)J

    move-result-wide v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long v5, v5, v16

    and-long v7, v7, v17

    or-long/2addr v5, v7

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v7

    and-long v7, v7, v17

    long-to-int v7, v7

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v8, v2

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v10, v2

    shl-long v7, v8, v16

    and-long v9, v10, v17

    or-long/2addr v7, v9

    int-to-float v2, v13

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v9

    const/16 v11, 0x1f0

    const/4 v10, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v11}, LQ0/d;->F(LQ0/d;JJJFII)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    :cond_0
    iget v11, v1, LP2/r;->K:I

    if-nez v11, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-interface {v0, v3}, LD1/c;->o0(F)F

    move-result v19

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v2

    and-long v2, v2, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    if-le v11, v13, :cond_2

    add-int/lit8 v2, v11, -0x1

    int-to-float v2, v2

    div-float v2, v19, v2

    move/from16 v20, v2

    goto :goto_1

    :cond_2
    move/from16 v20, v14

    :goto_1
    const/4 v9, 0x0

    :goto_2
    if-ge v9, v11, :cond_3

    sget-wide v2, LO0/u;->c:J

    invoke-static {v2, v3, v12}, LO0/u;->b(JF)J

    move-result-wide v3

    int-to-float v2, v9

    mul-float v2, v2, v20

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    shl-long v5, v5, v16

    and-long v7, v7, v17

    or-long/2addr v5, v7

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v7, v2

    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v14, v2

    shl-long v7, v7, v16

    and-long v14, v14, v17

    or-long/2addr v7, v14

    int-to-float v2, v13

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v14

    const/16 v15, 0x1f0

    const/16 v22, 0x0

    move-object v2, v0

    move/from16 v23, v9

    move v9, v14

    move v14, v10

    move/from16 v10, v22

    move v12, v11

    move v11, v15

    invoke-static/range {v2 .. v11}, LQ0/d;->F(LQ0/d;JJJFII)V

    add-int/lit8 v9, v23, 0x1

    move v11, v12

    move v10, v14

    const v12, 0x3da3d70a    # 0.08f

    const/4 v14, 0x0

    goto :goto_2

    :cond_3
    move v14, v10

    move v12, v11

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v3

    const/4 v2, 0x0

    int-to-float v4, v2

    mul-float v4, v4, v20

    iget-object v8, v1, LP2/r;->M:LR/c;

    iget-object v9, v1, LP2/r;->N:Lv0/Y;

    iget-object v10, v1, LP2/r;->O:Lv0/Y;

    invoke-static {v14, v8, v9, v10, v2}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v5

    invoke-virtual {v3, v4, v5}, LO0/j;->e(FF)V

    add-int/lit8 v11, v12, -0x1

    move v4, v2

    :goto_3
    if-ge v4, v11, :cond_4

    add-int/lit8 v5, v4, -0x1

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v20

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-static {v14, v8, v9, v10, v5}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v5

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    move-object/from16 p1, v3

    int-to-long v2, v5

    shl-long v5, v6, v16

    and-long v2, v2, v17

    or-long/2addr v2, v5

    int-to-float v5, v4

    mul-float v5, v5, v20

    invoke-static {v14, v8, v9, v10, v4}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v6

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    move v15, v12

    int-to-long v12, v5

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    shl-long v12, v12, v16

    and-long v5, v5, v17

    or-long/2addr v5, v12

    add-int/lit8 v7, v4, 0x1

    int-to-float v12, v7

    mul-float v12, v12, v20

    invoke-static {v14, v8, v9, v10, v7}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v13

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move-object/from16 v22, v0

    int-to-long v0, v12

    invoke-static {v13}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    shl-long v0, v0, v16

    and-long v12, v12, v17

    or-long/2addr v0, v12

    add-int/lit8 v4, v4, 0x2

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v12

    int-to-float v12, v12

    mul-float v12, v12, v20

    invoke-static {v4, v11}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v14, v8, v9, v10, v4}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v4

    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    move/from16 v24, v7

    move-object/from16 v23, v8

    int-to-long v7, v4

    shl-long v12, v12, v16

    and-long v7, v7, v17

    or-long/2addr v7, v12

    invoke-static {v0, v1, v2, v3}, LN0/b;->g(JJ)J

    move-result-wide v2

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v3, v4}, LN0/b;->b(JF)J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, LN0/b;->h(JJ)J

    move-result-wide v2

    invoke-static {v7, v8, v5, v6}, LN0/b;->g(JJ)J

    move-result-wide v5

    invoke-static {v5, v6, v4}, LN0/b;->b(JF)J

    move-result-wide v4

    invoke-static {v0, v1, v4, v5}, LN0/b;->g(JJ)J

    move-result-wide v4

    shr-long v6, v2, v16

    long-to-int v6, v6

    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v26

    and-long v2, v2, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v27

    shr-long v2, v4, v16

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v28

    and-long v2, v4, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v29

    shr-long v2, v0, v16

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v30

    and-long v0, v0, v17

    long-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v31

    move-object/from16 v0, p1

    iget-object v1, v0, LO0/j;->a:Landroid/graphics/Path;

    move-object/from16 v25, v1

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move-object/from16 v1, p0

    move-object v3, v0

    move v12, v15

    move-object/from16 v0, v22

    move-object/from16 v8, v23

    move/from16 v4, v24

    const/4 v2, 0x0

    goto/16 :goto_3

    :cond_4
    move-object/from16 v22, v0

    move-object v0, v3

    move-object/from16 v23, v8

    move v15, v12

    iget-object v2, v1, LP2/r;->L:LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    mul-float v2, v2, v19

    const/4 v3, 0x2

    int-to-float v3, v3

    move-object/from16 v11, v22

    invoke-interface {v11, v3}, LD1/c;->o0(F)F

    move-result v3

    add-float v27, v3, v2

    invoke-interface {v11}, LQ0/d;->a()J

    move-result-wide v2

    and-long v2, v2, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v28

    invoke-interface {v11}, LQ0/d;->B0()LB/d;

    move-result-object v8

    invoke-virtual {v8}, LB/d;->s()J

    move-result-wide v12

    invoke-virtual {v8}, LB/d;->j()LO0/s;

    move-result-object v2

    invoke-interface {v2}, LO0/s;->g()V

    :try_start_0
    iget-object v2, v8, LB/d;->J:Ljava/lang/Object;

    move-object/from16 v24, v2

    check-cast v24, LC/f;

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x1

    invoke-virtual/range {v24 .. v29}, LC/f;->l(FFFFI)V

    sget-wide v6, LP2/i;->b:J

    new-instance v19, LQ0/g;

    const-wide/high16 v2, 0x3ff8000000000000L    # 1.5

    double-to-float v2, v2

    invoke-interface {v11, v2}, LD1/c;->o0(F)F

    move-result v25

    const/16 v28, 0x1

    const/16 v29, 0x12

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v24, v19

    invoke-direct/range {v24 .. v29}, LQ0/g;-><init>(FFIII)V

    const/16 v21, 0x34

    move-object v2, v11

    move-object v3, v0

    move-wide v4, v6

    move-wide/from16 v32, v6

    move-object/from16 v6, v19

    move/from16 v7, v21

    invoke-static/range {v2 .. v7}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v8, v12, v13}, LA/f;->v(LB/d;J)V

    iget-object v0, v1, LP2/r;->P:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v2

    if-ltz v2, :cond_5

    move v3, v15

    if-ge v2, v3, :cond_5

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v20

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v0

    move-object/from16 v3, v23

    invoke-static {v14, v3, v9, v10, v0}, LP2/E;->e(FLR/c;Lv0/Y;Lv0/Y;I)F

    move-result v0

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v4, v0

    shl-long v2, v2, v16

    and-long v4, v4, v17

    or-long v12, v2, v4

    const/high16 v0, 0x3e800000    # 0.25f

    move-wide/from16 v14, v32

    invoke-static {v14, v15, v0}, LO0/u;->b(JF)J

    move-result-wide v3

    const/4 v0, 0x7

    int-to-float v0, v0

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v5

    const/16 v9, 0x78

    const/4 v8, 0x0

    move-object v2, v11

    move-wide v6, v12

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    const/4 v0, 0x3

    int-to-float v0, v0

    invoke-interface {v11, v0}, LD1/c;->o0(F)F

    move-result v5

    const/16 v9, 0x78

    const/4 v8, 0x0

    move-object v2, v11

    move-wide v3, v14

    move-wide v6, v12

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_5
    :goto_4
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v8, v12, v13}, LA/f;->v(LB/d;J)V

    throw v0
.end method
