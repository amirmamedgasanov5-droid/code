.class public final Lv4/d;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/p;


# instance fields
.field public W:Lr4/j;

.field public X:LK4/a;

.field public Y:LR0/c;

.field public final Z:LO0/h;


# direct methods
.method public constructor <init>(Lr4/j;LK4/a;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lv4/d;->W:Lr4/j;

    iput-object p2, p0, Lv4/d;->X:LK4/a;

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object p1

    iput-object p1, p0, Lv4/d;->Z:LO0/h;

    return-void
.end method


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 4

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    invoke-interface {v0}, LO0/z;->b()LR0/c;

    move-result-object v0

    iget-object v1, v0, LR0/c;->a:LR0/e;

    invoke-interface {v1}, LR0/e;->O()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, LO3/C3;->a(II)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v1, v3}, LR0/e;->q(I)V

    :cond_0
    iput-object v0, p0, Lv4/d;->Y:LR0/c;

    return-void
.end method

.method public final d1()V
    .locals 2

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    iget-object v1, p0, Lv4/d;->Y:LR0/c;

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, LO0/z;->a(LR0/c;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lv4/d;->Y:LR0/c;

    :cond_0
    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 18

    move-object/from16 v7, p0

    move-object/from16 v0, p1

    iget-object v1, v7, Lv4/d;->X:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lv4/a;

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    return-void

    :cond_0
    iget-object v8, v7, Lv4/d;->Y:LR0/c;

    if-eqz v8, :cond_3

    iget-object v9, v0, Lg1/K;->I:LQ0/b;

    invoke-interface {v9}, LQ0/d;->a()J

    move-result-wide v2

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v4

    iget v5, v1, Lv4/a;->a:F

    invoke-virtual {v0, v5}, Lg1/K;->o0(F)F

    move-result v10

    iget-wide v11, v1, Lv4/a;->b:J

    const/16 v6, 0x20

    shr-long v13, v11, v6

    long-to-int v13, v13

    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    invoke-virtual {v0, v13}, Lg1/K;->o0(F)F

    move-result v13

    const-wide v14, 0xffffffffL

    and-long/2addr v11, v14

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    invoke-virtual {v0, v11}, Lg1/K;->o0(F)F

    move-result v11

    shr-long v14, v2, v6

    long-to-int v12, v14

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    const/high16 v14, 0x40800000    # 4.0f

    mul-float/2addr v14, v10

    add-float/2addr v12, v14

    add-float/2addr v12, v13

    float-to-double v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-float v6, v6

    float-to-int v6, v6

    move v7, v13

    const-wide v16, 0xffffffffL

    and-long v12, v2, v16

    long-to-int v12, v12

    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    add-float/2addr v12, v14

    add-float/2addr v12, v11

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v12

    double-to-float v12, v12

    float-to-int v12, v12

    int-to-long v13, v6

    const/16 v6, 0x20

    shl-long/2addr v13, v6

    move v6, v11

    int-to-long v11, v12

    const-wide v15, 0xffffffffL

    and-long/2addr v11, v15

    or-long/2addr v11, v13

    move-object/from16 v13, p0

    iget-object v14, v13, Lv4/d;->W:Lr4/j;

    iget-object v14, v14, Lr4/j;->g:Lr4/i;

    invoke-virtual {v14, v2, v3, v4, v0}, Lr4/i;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v14

    iget-wide v2, v1, Lv4/a;->c:J

    iget-object v4, v13, Lv4/d;->Z:LO0/h;

    invoke-virtual {v4, v2, v3}, LO0/h;->e(J)V

    invoke-virtual {v0, v5}, Lg1/K;->o0(F)F

    move-result v2

    const/4 v3, 0x0

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v2, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    iget-object v2, v4, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    iget v2, v1, Lv4/a;->d:F

    invoke-virtual {v8, v2}, LR0/c;->g(F)V

    iget-object v2, v8, LR0/c;->a:LR0/e;

    invoke-interface {v2}, LR0/e;->j()I

    move-result v3

    iget v1, v1, Lv4/a;->e:I

    invoke-static {v3, v1}, LO0/q;->p(II)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v2, v1}, LR0/e;->u(I)V

    :cond_2
    new-instance v15, Lv4/c;

    move-object v1, v15

    move v2, v10

    move v3, v7

    move v4, v6

    move-object v5, v14

    move-object/from16 v6, p0

    invoke-direct/range {v1 .. v6}, Lv4/c;-><init>(FFFLO0/q;Lv4/d;)V

    invoke-virtual {v0, v11, v12, v15, v8}, Lg1/K;->q(JLK4/c;LR0/c;)V

    neg-float v1, v10

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    iget-object v2, v9, LQ0/b;->J:LB/d;

    iget-object v2, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LC/f;

    invoke-virtual {v2, v1, v1}, LC/f;->x(FF)V

    :try_start_0
    invoke-static {v0, v8}, LO3/D3;->a(LQ0/d;LR0/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v2, v9, LQ0/b;->J:LB/d;

    iget-object v2, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LC/f;

    neg-float v1, v1

    invoke-virtual {v2, v1, v1}, LC/f;->x(FF)V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v2, v0

    iget-object v0, v9, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    neg-float v1, v1

    invoke-virtual {v0, v1, v1}, LC/f;->x(FF)V

    throw v2

    :cond_3
    move-object v13, v7

    :goto_1
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    return-void
.end method
