.class public final synthetic LR2/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:LR/c;

.field public final synthetic K:J

.field public final synthetic L:LR/c;

.field public final synthetic M:J

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(LR/c;JLR/c;LR/c;J)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LR2/A;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/A;->J:LR/c;

    iput-wide p2, p0, LR2/A;->K:J

    iput-object p4, p0, LR2/A;->L:LR/c;

    iput-object p5, p0, LR2/A;->N:Ljava/lang/Object;

    iput-wide p6, p0, LR2/A;->M:J

    return-void
.end method

.method public synthetic constructor <init>(LR/c;LD1/c;JJLR/c;)V
    .locals 1

    .line 2
    const/4 v0, 0x0

    iput v0, p0, LR2/A;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LR2/A;->J:LR/c;

    iput-object p2, p0, LR2/A;->N:Ljava/lang/Object;

    iput-wide p3, p0, LR2/A;->K:J

    iput-wide p5, p0, LR2/A;->M:J

    iput-object p7, p0, LR2/A;->L:LR/c;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    iget v1, v0, LR2/A;->I:I

    packed-switch v1, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, LQ0/d;

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/high16 v2, 0x4004000000000000L    # 2.5

    double-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v15

    const/16 v2, 0x9

    int-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    const/16 v16, 0x20

    shl-long v3, v3, v16

    const-wide v17, 0xffffffffL

    and-long v5, v5, v17

    or-long v19, v3, v5

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v3

    shr-long v3, v3, v16

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const/4 v4, 0x2

    int-to-float v4, v4

    mul-float/2addr v2, v4

    sub-float/2addr v3, v2

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    and-long v4, v4, v17

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float/2addr v4, v2

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long v2, v2, v16

    and-long v4, v4, v17

    or-long v21, v2, v4

    iget-object v2, v0, LR2/A;->J:LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float v13, v14, v2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, v13

    iget-wide v11, v0, LR2/A;->K:J

    invoke-static {v11, v12, v2}, LO0/u;->b(JF)J

    move-result-wide v9

    new-instance v23, LQ0/g;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/16 v8, 0x1e

    move-object/from16 v3, v23

    move v4, v15

    invoke-direct/range {v3 .. v8}, LQ0/g;-><init>(FFIII)V

    const/high16 v24, 0x3f800000    # 1.0f

    const/16 v25, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x43b40000    # 360.0f

    const/16 v26, 0x3

    move-object v2, v1

    move-wide v3, v9

    move-wide/from16 v7, v19

    move-wide/from16 v9, v21

    move-wide/from16 v27, v11

    move/from16 v11, v24

    move-object/from16 v12, v23

    move/from16 v29, v13

    move-object/from16 v13, v25

    move/from16 v14, v26

    invoke-interface/range {v2 .. v14}, LQ0/d;->Y(JFFJJFLQ0/c;LO0/n;I)V

    move-wide/from16 v2, v27

    move/from16 v14, v29

    invoke-static {v2, v3, v14}, LO0/u;->b(JF)J

    move-result-wide v9

    iget-object v2, v0, LR2/A;->L:LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/high16 v3, 0x43b40000    # 360.0f

    rem-float/2addr v2, v3

    const/high16 v3, 0x42b40000    # 90.0f

    sub-float v11, v2, v3

    new-instance v12, LQ0/g;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v5, 0x0

    const/16 v8, 0x1a

    move-object v3, v12

    move v4, v15

    invoke-direct/range {v3 .. v8}, LQ0/g;-><init>(FFIII)V

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    const/high16 v6, 0x42c80000    # 100.0f

    const/4 v15, 0x3

    move-object v2, v1

    move-wide v3, v9

    move v5, v11

    move-wide/from16 v7, v19

    move-wide/from16 v9, v21

    move v11, v13

    move-object v13, v14

    move v14, v15

    invoke-interface/range {v2 .. v14}, LQ0/d;->Y(JFFJJFLQ0/c;LO0/n;I)V

    iget-object v2, v0, LR2/A;->N:Ljava/lang/Object;

    check-cast v2, LR/c;

    invoke-virtual {v2}, LR/c;->d()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    const/4 v12, 0x0

    cmpl-float v3, v2, v12

    if-lez v3, :cond_0

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v3

    shr-long v3, v3, v16

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const v4, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v4

    and-long v4, v4, v17

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const v5, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v5

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v5, v3

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long v5, v5, v16

    and-long v3, v3, v17

    or-long/2addr v5, v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v3

    shr-long v3, v3, v16

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v3, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v7

    and-long v7, v7, v17

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const v7, 0x3f266666    # 0.65f

    mul-float/2addr v4, v7

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v7, v3

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long v7, v7, v16

    and-long v3, v3, v17

    or-long v13, v7, v3

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v3

    shr-long v3, v3, v16

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    invoke-interface {v1}, LQ0/d;->a()J

    move-result-wide v7

    and-long v7, v7, v17

    long-to-int v4, v7

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    const v7, 0x3ebd70a4    # 0.37f

    mul-float/2addr v4, v7

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v7, v3

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v3

    int-to-long v3, v3

    shl-long v7, v7, v16

    and-long v3, v3, v17

    or-long v19, v7, v3

    const v3, 0x3ecccccd    # 0.4f

    div-float v4, v2, v3

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v4, v12, v7}, LO3/y3;->d(FFF)F

    move-result v4

    sub-float/2addr v2, v3

    const v3, 0x3f19999a    # 0.6f

    div-float/2addr v2, v3

    invoke-static {v2, v12, v7}, LO3/y3;->d(FFF)F

    move-result v15

    const/4 v2, 0x3

    int-to-float v2, v2

    invoke-interface {v1, v2}, LD1/c;->o0(F)F

    move-result v21

    shr-long v2, v5, v16

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    shr-long v7, v13, v16

    long-to-int v11, v7

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v7, v2

    mul-float/2addr v7, v4

    add-float/2addr v7, v3

    and-long v2, v5, v17

    long-to-int v2, v2

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    and-long v8, v13, v17

    long-to-int v10, v8

    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    sub-float/2addr v8, v2

    mul-float/2addr v8, v4

    add-float/2addr v8, v3

    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v8}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v7, v4

    shl-long v2, v2, v16

    and-long v7, v7, v17

    or-long/2addr v7, v2

    const/16 v22, 0x1

    iget-wide v3, v0, LR2/A;->M:J

    const/16 v23, 0x1e0

    move-object v2, v1

    move-wide/from16 v24, v3

    move/from16 v9, v21

    move/from16 v26, v10

    move/from16 v10, v22

    move/from16 v22, v11

    move/from16 v11, v23

    invoke-static/range {v2 .. v11}, LQ0/d;->F(LQ0/d;JJJFII)V

    cmpl-float v2, v15, v12

    if-lez v2, :cond_0

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    shr-long v3, v19, v16

    long-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    sub-float/2addr v3, v4

    mul-float/2addr v3, v15

    add-float/2addr v3, v2

    invoke-static/range {v26 .. v26}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    and-long v4, v19, v17

    long-to-int v4, v4

    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    invoke-static/range {v26 .. v26}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    sub-float/2addr v4, v5

    mul-float/2addr v4, v15

    add-float/2addr v4, v2

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    int-to-long v2, v2

    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    shl-long v2, v2, v16

    and-long v4, v4, v17

    or-long v7, v2, v4

    const/16 v11, 0x1e0

    const/4 v10, 0x1

    move-object v2, v1

    move-wide/from16 v3, v24

    move-wide v5, v13

    move/from16 v9, v21

    invoke-static/range {v2 .. v11}, LQ0/d;->F(LQ0/d;JJJFII)V

    :cond_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    move-object/from16 v2, p1

    check-cast v2, LQ0/d;

    const-string v1, "$this$drawBehind"

    invoke-static {v2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, LR2/A;->J:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v1, v3, v4}, LO3/y3;->d(FFF)F

    move-result v1

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x41a00000    # 20.0f

    add-float/2addr v1, v3

    iget-object v3, v0, LR2/A;->N:Ljava/lang/Object;

    check-cast v3, LD1/c;

    invoke-interface {v3}, LD1/c;->j()F

    move-result v3

    mul-float/2addr v3, v1

    iget-object v1, v0, LR2/A;->L:LR/c;

    invoke-virtual {v1}, LR/c;->d()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    iget-wide v4, v0, LR2/A;->K:J

    iget-wide v6, v0, LR2/A;->M:J

    invoke-static {v4, v5, v6, v7, v1}, LO0/q;->z(JJF)J

    move-result-wide v4

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v8, v1

    const/16 v1, 0x20

    shl-long/2addr v6, v1

    const-wide v10, 0xffffffffL

    and-long/2addr v8, v10

    or-long v9, v6, v8

    const-wide/16 v7, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/16 v1, 0xf6

    move-wide v3, v4

    move-wide v5, v12

    move v12, v1

    invoke-static/range {v2 .. v12}, LQ0/d;->x(LQ0/d;JJJJLQ0/g;I)V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
