.class public final synthetic LT2/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:Z

.field public final synthetic J:I

.field public final synthetic K:LR/c;

.field public final synthetic L:J

.field public final synthetic M:F

.field public final synthetic N:Ljava/util/List;

.field public final synthetic O:F

.field public final synthetic P:Lv0/d0;


# direct methods
.method public synthetic constructor <init>(ZILR/c;JFLjava/util/List;FLv0/d0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, LT2/x;->I:Z

    iput p2, p0, LT2/x;->J:I

    iput-object p3, p0, LT2/x;->K:LR/c;

    iput-wide p4, p0, LT2/x;->L:J

    iput p6, p0, LT2/x;->M:F

    iput-object p7, p0, LT2/x;->N:Ljava/util/List;

    iput p8, p0, LT2/x;->O:F

    iput-object p9, p0, LT2/x;->P:Lv0/d0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v1, p0

    iget-wide v8, v1, LT2/x;->L:J

    move-object/from16 v0, p1

    check-cast v0, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    iget-boolean v2, v1, LT2/x;->I:Z

    const/4 v6, 0x0

    const/4 v3, 0x0

    const-wide v20, 0xffffffffL

    const/16 v22, 0x20

    if-eqz v2, :cond_0

    :goto_0
    const/16 v2, 0x16

    if-ge v3, v2, :cond_4

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    shr-long v4, v4, v22

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    int-to-float v4, v3

    mul-float/2addr v2, v4

    const/high16 v4, 0x41a80000    # 21.0f

    div-float/2addr v2, v4

    sget-wide v4, LO0/u;->c:J

    const v8, 0x3d75c28f    # 0.06f

    invoke-static {v4, v5, v8}, LO0/u;->b(JF)J

    move-result-wide v11

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long v4, v4, v22

    and-long v8, v8, v20

    or-long v13, v4, v8

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    and-long v4, v4, v20

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v8, v2

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v4, v2

    shl-long v8, v8, v22

    and-long v4, v4, v20

    or-long v15, v8, v4

    int-to-float v2, v7

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v17

    const/16 v19, 0x1f0

    const/16 v18, 0x0

    move-object v10, v0

    invoke-static/range {v10 .. v19}, LQ0/d;->F(LQ0/d;JJJFII)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v4

    iget v10, v1, LT2/x;->J:I

    iget v11, v1, LT2/x;->M:F

    iget-object v12, v1, LT2/x;->N:Ljava/util/List;

    iget v13, v1, LT2/x;->O:F

    if-ne v10, v7, :cond_1

    invoke-static {v11, v12, v3}, LT2/J;->i(FLjava/util/List;I)F

    move-result v2

    invoke-virtual {v4, v6, v2}, LO0/j;->e(FF)V

    goto :goto_1

    :cond_1
    invoke-static {v13, v10, v3}, LT2/J;->h(FII)F

    move-result v2

    invoke-static {v11, v12, v3}, LT2/J;->i(FLjava/util/List;I)F

    move-result v5

    invoke-virtual {v4, v2, v5}, LO0/j;->e(FF)V

    :goto_1
    if-ne v10, v7, :cond_2

    invoke-static {v13, v10, v3}, LT2/J;->h(FII)F

    move-result v2

    invoke-static {v11, v12, v3}, LT2/J;->i(FLjava/util/List;I)F

    move-result v5

    invoke-virtual {v4, v2, v5}, LO0/j;->d(FF)V

    :cond_2
    add-int/lit8 v2, v10, -0x1

    move v5, v3

    :goto_2
    if-ge v5, v2, :cond_3

    add-int/lit8 v14, v5, -0x1

    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    move-result v15

    invoke-static {v13, v10, v15}, LT2/J;->h(FII)F

    move-result v15

    invoke-static {v14, v3}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v11, v12, v14}, LT2/J;->i(FLjava/util/List;I)F

    move-result v14

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    int-to-long v6, v15

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    int-to-long v14, v14

    shl-long v6, v6, v22

    and-long v14, v14, v20

    or-long/2addr v6, v14

    invoke-static {v13, v10, v5}, LT2/J;->h(FII)F

    move-result v14

    invoke-static {v11, v12, v5}, LT2/J;->i(FLjava/util/List;I)F

    move-result v15

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    move-object/from16 v18, v4

    int-to-long v3, v14

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    int-to-long v14, v14

    shl-long v3, v3, v22

    and-long v14, v14, v20

    or-long/2addr v3, v14

    add-int/lit8 v14, v5, 0x1

    invoke-static {v13, v10, v14}, LT2/J;->h(FII)F

    move-result v15

    invoke-static {v11, v12, v14}, LT2/J;->i(FLjava/util/List;I)F

    move-result v19

    invoke-static {v15}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    move/from16 v23, v14

    int-to-long v14, v15

    move-wide/from16 v24, v8

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    shl-long v14, v14, v22

    and-long v8, v8, v20

    or-long/2addr v8, v14

    add-int/lit8 v5, v5, 0x2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v13, v10, v14}, LT2/J;->h(FII)F

    move-result v14

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-static {v11, v12, v5}, LT2/J;->i(FLjava/util/List;I)F

    move-result v5

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    int-to-long v14, v14

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    move/from16 v19, v11

    move-object/from16 v26, v12

    int-to-long v11, v5

    shl-long v14, v14, v22

    and-long v11, v11, v20

    or-long/2addr v11, v14

    invoke-static {v8, v9, v6, v7}, LN0/b;->g(JJ)J

    move-result-wide v5

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v5, v6, v7}, LN0/b;->b(JF)J

    move-result-wide v5

    invoke-static {v3, v4, v5, v6}, LN0/b;->h(JJ)J

    move-result-wide v5

    invoke-static {v11, v12, v3, v4}, LN0/b;->g(JJ)J

    move-result-wide v3

    invoke-static {v3, v4, v7}, LN0/b;->b(JF)J

    move-result-wide v3

    invoke-static {v8, v9, v3, v4}, LN0/b;->g(JJ)J

    move-result-wide v3

    shr-long v11, v5, v22

    long-to-int v7, v11

    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v28

    and-long v5, v5, v20

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v29

    shr-long v5, v3, v22

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v30

    and-long v3, v3, v20

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v31

    shr-long v3, v8, v22

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v32

    and-long v3, v8, v20

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v33

    move-object/from16 v3, v18

    iget-object v4, v3, LO0/j;->a:Landroid/graphics/Path;

    move-object/from16 v27, v4

    invoke-virtual/range {v27 .. v33}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move-object v4, v3

    move/from16 v11, v19

    move/from16 v5, v23

    move-wide/from16 v8, v24

    move-object/from16 v12, v26

    const/4 v3, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_2

    :cond_3
    move-object v3, v4

    move-wide/from16 v24, v8

    move/from16 v19, v11

    move-object/from16 v26, v12

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    shr-long v4, v4, v22

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    iget-object v4, v1, LT2/x;->K:LR/c;

    invoke-virtual {v4}, LR/c;->d()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    mul-float/2addr v4, v2

    const/4 v2, 0x2

    int-to-float v2, v2

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v2

    add-float v30, v2, v4

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v4

    and-long v4, v4, v20

    long-to-int v2, v4

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v31

    invoke-interface {v0}, LQ0/d;->B0()LB/d;

    move-result-object v8

    invoke-virtual {v8}, LB/d;->s()J

    move-result-wide v11

    invoke-virtual {v8}, LB/d;->j()LO0/s;

    move-result-object v2

    invoke-interface {v2}, LO0/s;->g()V

    :try_start_0
    iget-object v2, v8, LB/d;->J:Ljava/lang/Object;

    move-object/from16 v27, v2

    check-cast v27, LC/f;

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v32, 0x1

    invoke-virtual/range {v27 .. v32}, LC/f;->l(FFFFI)V

    new-instance v6, LQ0/g;

    const-wide/high16 v4, 0x3ff8000000000000L    # 1.5

    double-to-float v2, v4

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v34

    const/16 v37, 0x1

    const/16 v38, 0x12

    const/16 v35, 0x0

    const/16 v36, 0x1

    move-object/from16 v33, v6

    invoke-direct/range {v33 .. v38}, LQ0/g;-><init>(FFIII)V

    const/16 v7, 0x34

    move-object v2, v0

    move-wide/from16 v4, v24

    const/4 v9, 0x0

    const/4 v14, 0x1

    invoke-static/range {v2 .. v7}, LQ0/d;->P(LQ0/d;LO0/j;JLQ0/g;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v8, v11, v12}, LA/f;->v(LB/d;J)V

    iget-object v2, v1, LT2/x;->P:Lv0/d0;

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v3

    if-ltz v3, :cond_4

    if-ge v3, v10, :cond_4

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v3

    invoke-static {v13, v10, v3}, LT2/J;->h(FII)F

    move-result v3

    invoke-virtual {v2}, Lv0/d0;->h()I

    move-result v2

    move/from16 v4, v19

    move-object/from16 v5, v26

    invoke-static {v4, v5, v2}, LT2/J;->i(FLjava/util/List;I)F

    move-result v2

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v5, v2

    shl-long v2, v3, v22

    and-long v4, v5, v20

    or-long v6, v2, v4

    sget-wide v2, LO0/u;->c:J

    const v4, 0x3df5c28f    # 0.12f

    invoke-static {v2, v3, v4}, LO0/u;->b(JF)J

    move-result-wide v11

    shr-long v2, v6, v22

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v8, v5

    shl-long v3, v3, v22

    and-long v8, v8, v20

    or-long/2addr v3, v8

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    invoke-interface {v0}, LQ0/d;->a()J

    move-result-wide v8

    and-long v8, v8, v20

    long-to-int v5, v8

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v8, v2

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v14, v2

    shl-long v8, v8, v22

    and-long v13, v14, v20

    or-long v15, v8, v13

    const/4 v2, 0x1

    int-to-float v2, v2

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v17

    const/16 v19, 0x1f0

    const/16 v18, 0x0

    move-object v10, v0

    move-wide v13, v3

    invoke-static/range {v10 .. v19}, LQ0/d;->F(LQ0/d;JJJFII)V

    const/high16 v2, 0x3e800000    # 0.25f

    move-wide/from16 v3, v24

    invoke-static {v3, v4, v2}, LO0/u;->b(JF)J

    move-result-wide v11

    const/4 v2, 0x7

    int-to-float v2, v2

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v13

    const/16 v17, 0x78

    const/16 v16, 0x0

    move-object v10, v0

    move-wide v14, v6

    invoke-static/range {v10 .. v17}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    const/4 v2, 0x3

    int-to-float v2, v2

    invoke-interface {v0, v2}, LD1/c;->o0(F)F

    move-result v5

    const/16 v9, 0x78

    const/4 v8, 0x0

    move-object v2, v0

    invoke-static/range {v2 .. v9}, LQ0/d;->W(LQ0/d;JFJLQ0/g;I)V

    :cond_4
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    invoke-static {v8, v11, v12}, LA/f;->v(LB/d;J)V

    throw v0
.end method
