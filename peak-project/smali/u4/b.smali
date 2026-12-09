.class public final Lu4/b;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/p;


# instance fields
.field public W:Lr4/j;

.field public X:LK4/a;

.field public Y:LR0/c;

.field public final Z:LO0/h;

.field public a0:LO0/j;

.field public final b0:Lr/l;


# direct methods
.method public constructor <init>(Lr4/j;LK4/a;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, Lu4/b;->W:Lr4/j;

    iput-object p2, p0, Lu4/b;->X:LK4/a;

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, LO0/h;->l(I)V

    iput-object p1, p0, Lu4/b;->Z:LO0/h;

    new-instance p1, Lr/l;

    const/4 p2, 0x2

    invoke-direct {p1, p2}, Lr/l;-><init>(I)V

    iput-object p1, p0, Lu4/b;->b0:Lr/l;

    return-void
.end method


# virtual methods
.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final c1()V
    .locals 1

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    invoke-interface {v0}, LO0/z;->b()LR0/c;

    move-result-object v0

    iput-object v0, p0, Lu4/b;->Y:LR0/c;

    return-void
.end method

.method public final d1()V
    .locals 3

    invoke-static {p0}, Lg1/f;->w(LH0/p;)LO0/z;

    move-result-object v0

    iget-object v1, p0, Lu4/b;->Y:LR0/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, LO0/z;->a(LR0/c;)V

    iput-object v2, p0, Lu4/b;->Y:LR0/c;

    :cond_0
    iput-object v2, p0, Lu4/b;->a0:LO0/j;

    iget-object v0, p0, Lu4/b;->b0:Lr/l;

    iget-object v0, v0, Lr/l;->I:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method public final m0(Lg1/K;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v2, v1, Lu4/b;->X:LK4/a;

    invoke-interface {v2}, LK4/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lu4/a;

    if-eqz v2, :cond_8

    iget v3, v2, Lu4/a;->a:F

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-gtz v5, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    iget-object v5, v1, Lu4/b;->Y:LR0/c;

    if-eqz v5, :cond_7

    iget-object v6, v0, Lg1/K;->I:LQ0/b;

    invoke-interface {v6}, LQ0/d;->a()J

    move-result-wide v7

    invoke-virtual/range {p1 .. p1}, Lg1/K;->getLayoutDirection()LD1/m;

    move-result-object v9

    const/16 v10, 0x20

    shr-long v11, v7, v10

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v11

    double-to-float v11, v11

    float-to-int v11, v11

    add-int/lit8 v11, v11, 0x2

    const-wide v12, 0xffffffffL

    and-long v14, v7, v12

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v14

    double-to-float v14, v14

    float-to-int v14, v14

    add-int/lit8 v14, v14, 0x2

    move-object/from16 v16, v5

    int-to-long v4, v11

    shl-long/2addr v4, v10

    int-to-long v10, v14

    and-long/2addr v10, v12

    or-long/2addr v4, v10

    iget-object v10, v1, Lu4/b;->W:Lr4/j;

    iget-object v10, v10, Lr4/j;->g:Lr4/i;

    invoke-virtual {v10, v7, v8, v9, v0}, Lr4/i;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v7

    instance-of v8, v7, LO0/J;

    if-eqz v8, :cond_1

    iget-object v8, v1, Lu4/b;->a0:LO0/j;

    if-nez v8, :cond_2

    invoke-static {}, LO0/l;->a()LO0/j;

    move-result-object v8

    iput-object v8, v1, Lu4/b;->a0:LO0/j;

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :cond_2
    :goto_0
    iget-object v10, v2, Lu4/a;->d:Lu4/g;

    invoke-interface {v10}, Lu4/g;->a()J

    move-result-wide v11

    iget-object v13, v1, Lu4/b;->Z:LO0/h;

    invoke-virtual {v13, v11, v12}, LO0/h;->e(J)V

    invoke-virtual {v0, v3}, Lg1/K;->o0(F)F

    move-result v3

    invoke-interface {v6}, LQ0/d;->a()J

    move-result-wide v11

    invoke-static {v11, v12}, LN0/e;->c(J)F

    move-result v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float/2addr v11, v12

    cmpl-float v14, v3, v11

    if-lez v14, :cond_3

    move-object v14, v10

    move v3, v11

    goto :goto_1

    :cond_3
    move-object v14, v10

    :goto_1
    float-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v9

    double-to-float v3, v9

    mul-float/2addr v3, v12

    invoke-virtual {v13, v3}, LO0/h;->k(F)V

    iget v3, v2, Lu4/a;->b:F

    invoke-virtual {v0, v3}, Lg1/K;->o0(F)F

    move-result v3

    const/4 v9, 0x0

    cmpl-float v9, v3, v9

    if-lez v9, :cond_4

    new-instance v9, Landroid/graphics/BlurMaskFilter;

    sget-object v10, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v9, v3, v10}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_2

    :cond_4
    const/4 v9, 0x0

    :goto_2
    iget-object v3, v13, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v3, v9}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v3, v9, :cond_5

    iget-object v3, v1, Lu4/b;->W:Lr4/j;

    iget-object v3, v3, Lr4/j;->g:Lr4/i;

    iget-object v9, v1, Lu4/b;->b0:Lr/l;

    move-object v10, v14

    invoke-interface {v10, v0, v3, v9}, Lu4/g;->b(Lg1/K;Lr4/i;Lr4/h;)Landroid/graphics/Shader;

    move-result-object v3

    invoke-virtual {v13, v3}, LO0/h;->h(Landroid/graphics/Shader;)V

    goto :goto_3

    :cond_5
    move-object v10, v14

    :goto_3
    iget v2, v2, Lu4/a;->c:F

    move-object/from16 v3, v16

    invoke-virtual {v3, v2}, LR0/c;->g(F)V

    invoke-interface {v10}, Lu4/g;->j()I

    move-result v2

    iget-object v9, v3, LR0/c;->a:LR0/e;

    invoke-interface {v9}, LR0/e;->j()I

    move-result v10

    invoke-static {v10, v2}, LO0/q;->p(II)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-interface {v9, v2}, LR0/e;->u(I)V

    :cond_6
    new-instance v2, LE0/f;

    const/16 v9, 0x11

    invoke-direct {v2, v7, v8, v1, v9}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v4, v5, v2, v3}, Lg1/K;->q(JLK4/c;LR0/c;)V

    iget-object v2, v6, LQ0/b;->J:LB/d;

    iget-object v2, v2, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LC/f;

    const/high16 v4, -0x40800000    # -1.0f

    invoke-virtual {v2, v4, v4}, LC/f;->x(FF)V

    const/high16 v2, 0x3f800000    # 1.0f

    :try_start_0
    invoke-static {v0, v3}, LO3/D3;->a(LQ0/d;LR0/c;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v6, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v2, v2}, LC/f;->x(FF)V

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v3, v0

    iget-object v0, v6, LQ0/b;->J:LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v0, LC/f;

    invoke-virtual {v0, v2, v2}, LC/f;->x(FF)V

    throw v3

    :cond_7
    :goto_4
    return-void

    :cond_8
    :goto_5
    invoke-virtual/range {p1 .. p1}, Lg1/K;->c()V

    return-void
.end method
