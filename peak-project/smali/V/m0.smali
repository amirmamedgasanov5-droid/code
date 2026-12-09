.class public final synthetic LV/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    iput p6, p0, LV/m0;->I:I

    iput-object p1, p0, LV/m0;->J:Ljava/lang/Object;

    iput-object p2, p0, LV/m0;->K:Ljava/lang/Object;

    iput-object p3, p0, LV/m0;->L:Ljava/lang/Object;

    iput-object p4, p0, LV/m0;->M:Ljava/lang/Object;

    iput-object p5, p0, LV/m0;->N:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    const-wide v2, 0xffffffffL

    const/4 v0, 0x2

    const/16 v4, 0x20

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget v8, v1, LV/m0;->I:I

    packed-switch v8, :pswitch_data_0

    move-object/from16 v0, p1

    check-cast v0, Lo0/v;

    iget-object v2, v1, LV/m0;->K:Ljava/lang/Object;

    check-cast v2, Lo0/e;

    iget-object v2, v2, Lo0/e;->a:Lo0/r;

    iget-object v3, v1, LV/m0;->J:Ljava/lang/Object;

    check-cast v3, Lw1/u;

    iput-object v3, v0, Lo0/v;->h:Lw1/u;

    iget-object v3, v1, LV/m0;->L:Ljava/lang/Object;

    check-cast v3, Lw1/k;

    iput-object v3, v0, Lo0/v;->i:Lw1/k;

    iget-object v3, v1, LV/m0;->M:Ljava/lang/Object;

    check-cast v3, LE0/f;

    iput-object v3, v0, Lo0/v;->c:LK4/c;

    iget-object v3, v1, LV/m0;->N:Ljava/lang/Object;

    check-cast v3, Lf0/q;

    iput-object v3, v0, Lo0/v;->d:LK4/c;

    if-eqz v2, :cond_0

    iget-object v3, v2, Lo0/r;->X:Lf0/T;

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    iput-object v3, v0, Lo0/v;->e:Lf0/T;

    if-eqz v2, :cond_1

    iget-object v3, v2, Lo0/r;->Y:Lq0/Z;

    goto :goto_1

    :cond_1
    move-object v3, v5

    :goto_1
    iput-object v3, v0, Lo0/v;->f:Lq0/Z;

    if-eqz v2, :cond_2

    sget-object v3, Lh1/n0;->s:Lv0/U0;

    invoke-static {v2, v3}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lh1/O0;

    :cond_2
    iput-object v5, v0, Lo0/v;->g:Lh1/O0;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_0
    move-object/from16 v8, p1

    check-cast v8, Lg1/K;

    invoke-virtual {v8}, Lg1/K;->c()V

    iget-object v9, v1, LV/m0;->J:Ljava/lang/Object;

    check-cast v9, Lo0/l;

    iget-object v9, v9, Lo0/l;->c:Lv0/c0;

    invoke-virtual {v9}, Lv0/c0;->h()F

    move-result v9

    const/4 v10, 0x0

    cmpg-float v11, v9, v10

    if-nez v11, :cond_3

    goto/16 :goto_7

    :cond_3
    iget-object v11, v1, LV/m0;->L:Ljava/lang/Object;

    check-cast v11, Lw1/u;

    sget v12, Lr1/M;->c:I

    iget-wide v11, v11, Lw1/u;->b:J

    shr-long/2addr v11, v4

    long-to-int v11, v11

    iget-object v12, v1, LV/m0;->K:Ljava/lang/Object;

    check-cast v12, LV1/g;

    invoke-virtual {v12, v11}, LV1/g;->a(I)I

    iget-object v12, v1, LV/m0;->M:Ljava/lang/Object;

    check-cast v12, Lf0/T;

    invoke-virtual {v12}, Lf0/T;->d()Lf0/v0;

    move-result-object v12

    if-eqz v12, :cond_4

    iget-object v10, v12, Lf0/v0;->a:Lr1/J;

    invoke-virtual {v10, v11}, Lr1/J;->c(I)LN0/c;

    move-result-object v10

    goto :goto_2

    :cond_4
    new-instance v11, LN0/c;

    invoke-direct {v11, v10, v10, v10, v10}, LN0/c;-><init>(FFFF)V

    move-object v10, v11

    :goto_2
    sget v11, Lf0/g0;->a:F

    invoke-virtual {v8, v11}, Lg1/K;->o0(F)F

    move-result v11

    float-to-double v11, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-float v11, v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v11, v12}, LO3/y3;->a(FF)F

    move-result v11

    int-to-float v12, v0

    div-float v12, v11, v12

    iget v13, v10, LN0/c;->a:F

    add-float/2addr v13, v12

    iget-object v8, v8, Lg1/K;->I:LQ0/b;

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v14

    shr-long/2addr v14, v4

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    sub-float/2addr v14, v12

    invoke-static {v13, v14}, LO3/y3;->b(FF)F

    move-result v13

    invoke-static {v13, v12}, LO3/y3;->a(FF)F

    move-result v12

    float-to-int v13, v11

    rem-int/2addr v13, v0

    if-ne v13, v7, :cond_5

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->floor(D)D

    move-result-wide v12

    double-to-float v0, v12

    const/high16 v12, 0x3f000000    # 0.5f

    add-float/2addr v0, v12

    goto :goto_3

    :cond_5
    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->rint(D)D

    move-result-wide v12

    double-to-float v0, v12

    :goto_3
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    int-to-long v12, v12

    iget v14, v10, LN0/c;->b:F

    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v14

    int-to-long v14, v14

    shl-long/2addr v12, v4

    and-long/2addr v14, v2

    or-long v17, v12, v14

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v12, v0

    iget v0, v10, LN0/c;->d:F

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v14, v0

    shl-long/2addr v12, v4

    and-long/2addr v2, v14

    or-long v19, v12, v2

    iget-object v0, v8, LQ0/b;->I:LQ0/a;

    iget-object v0, v0, LQ0/a;->c:LO0/s;

    iget-object v2, v8, LQ0/b;->L:LO0/h;

    if-nez v2, :cond_6

    invoke-static {}, LO0/q;->g()LO0/h;

    move-result-object v2

    invoke-virtual {v2, v7}, LO0/h;->l(I)V

    iput-object v2, v8, LQ0/b;->L:LO0/h;

    :cond_6
    iget-object v3, v1, LV/m0;->N:Ljava/lang/Object;

    check-cast v3, LO0/q;

    if-eqz v3, :cond_7

    invoke-interface {v8}, LQ0/d;->a()J

    move-result-wide v12

    invoke-virtual {v3, v9, v12, v13, v2}, LO0/q;->j(FJLO0/h;)V

    goto :goto_4

    :cond_7
    iget-object v3, v2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getAlpha()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    cmpg-float v3, v3, v9

    if-nez v3, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v2, v9}, LO0/h;->c(F)V

    :goto_4
    iget-object v3, v2, LO0/h;->d:LO0/n;

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    invoke-virtual {v2, v5}, LO0/h;->f(LO0/n;)V

    :cond_9
    iget v3, v2, LO0/h;->b:I

    const/4 v4, 0x3

    invoke-static {v3, v4}, LO0/q;->p(II)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v2, v4}, LO0/h;->d(I)V

    :cond_a
    iget-object v3, v2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    cmpg-float v4, v4, v11

    if-nez v4, :cond_b

    goto :goto_5

    :cond_b
    invoke-virtual {v2, v11}, LO0/h;->k(F)V

    :goto_5
    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeMiter()F

    move-result v4

    const/high16 v8, 0x40800000    # 4.0f

    cmpg-float v4, v4, v8

    if-nez v4, :cond_c

    goto :goto_6

    :cond_c
    iget-object v4, v2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setStrokeMiter(F)V

    :goto_6
    invoke-virtual {v2}, LO0/h;->a()I

    move-result v4

    invoke-static {v4, v6}, LO0/q;->s(II)Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v2, v6}, LO0/h;->i(I)V

    :cond_d
    invoke-virtual {v2}, LO0/h;->b()I

    move-result v4

    invoke-static {v4, v6}, LO0/q;->t(II)Z

    move-result v4

    if-nez v4, :cond_e

    invoke-virtual {v2, v6}, LO0/h;->j(I)V

    :cond_e
    invoke-static {v5, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    iget-object v4, v2, LO0/h;->a:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_f
    invoke-virtual {v3}, Landroid/graphics/Paint;->isFilterBitmap()Z

    move-result v3

    invoke-static {v3, v7}, LO0/q;->r(II)Z

    move-result v3

    if-nez v3, :cond_10

    invoke-virtual {v2, v7}, LO0/h;->g(I)V

    :cond_10
    move-object/from16 v16, v0

    move-object/from16 v21, v2

    invoke-interface/range {v16 .. v21}, LO0/s;->d(JJLO0/h;)V

    :goto_7
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_1
    iget-object v5, v1, LV/m0;->J:Ljava/lang/Object;

    check-cast v5, LL/m;

    iget-object v8, v1, LV/m0;->K:Ljava/lang/Object;

    check-cast v8, LK4/c;

    iget-object v9, v1, LV/m0;->L:Ljava/lang/Object;

    check-cast v9, La1/u;

    iget-object v10, v1, LV/m0;->M:Ljava/lang/Object;

    check-cast v10, Lv0/Y;

    iget-object v11, v1, LV/m0;->N:Ljava/lang/Object;

    check-cast v11, Lv0/Y;

    move-object/from16 v12, p1

    check-cast v12, LN0/b;

    sget v13, LV2/s1;->d:I

    invoke-interface {v10}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lx/j;

    if-nez v10, :cond_11

    goto/16 :goto_9

    :cond_11
    invoke-virtual {v5}, LL/m;->getMeteringPointFactory()Lx/G;

    move-result-object v5

    iget-wide v13, v12, LN0/b;->a:J

    shr-long/2addr v13, v4

    long-to-int v13, v13

    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    iget-wide v14, v12, LN0/b;->a:J

    and-long/2addr v14, v2

    long-to-int v14, v14

    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v5, LL/o;

    new-array v0, v0, [F

    aput v13, v0, v6

    aput v14, v0, v7

    monitor-enter v5

    :try_start_0
    iget-object v13, v5, LL/o;->b:Landroid/graphics/Matrix;

    if-nez v13, :cond_12

    sget-object v0, LL/o;->c:Landroid/graphics/PointF;

    monitor-exit v5

    goto :goto_8

    :catchall_0
    move-exception v0

    goto :goto_a

    :cond_12
    invoke-virtual {v13, v0}, Landroid/graphics/Matrix;->mapPoints([F)V

    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v5, Landroid/graphics/PointF;

    aget v6, v0, v6

    aget v0, v0, v7

    invoke-direct {v5, v6, v0}, Landroid/graphics/PointF;-><init>(FF)V

    move-object v0, v5

    :goto_8
    new-instance v5, Lx/F;

    iget v6, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput v6, v5, Lx/F;->a:F

    iput v0, v5, Lx/F;->b:F

    invoke-interface {v10}, Lx/j;->a()Lz/p;

    move-result-object v0

    new-instance v6, Lo4/h;

    invoke-direct {v6, v5}, Lo4/h;-><init>(Lx/F;)V

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v13, 0x4

    invoke-virtual {v5, v13, v14}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v13

    iput-wide v13, v6, Lo4/h;->I:J

    new-instance v5, Lo4/h;

    invoke-direct {v5, v6}, Lo4/h;-><init>(Lo4/h;)V

    invoke-interface {v0, v5}, Lz/p;->m(Lo4/h;)LW3/a;

    invoke-interface {v11, v12}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    iget-wide v5, v12, LN0/b;->a:J

    shr-long/2addr v5, v4

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    check-cast v9, La1/H;

    iget-wide v5, v9, La1/H;->g0:J

    shr-long/2addr v5, v4

    long-to-int v5, v5

    int-to-float v5, v5

    div-float/2addr v0, v5

    iget-wide v5, v12, LN0/b;->a:J

    and-long/2addr v5, v2

    long-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    iget-wide v6, v9, La1/H;->g0:J

    and-long/2addr v6, v2

    long-to-int v6, v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v6, v0

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v0

    int-to-long v9, v0

    shl-long v4, v6, v4

    and-long/2addr v2, v9

    or-long/2addr v2, v4

    new-instance v0, LN0/b;

    invoke-direct {v0, v2, v3}, LN0/b;-><init>(J)V

    invoke-interface {v8, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_9
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_a
    :try_start_1
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :pswitch_2
    iget-object v0, v1, LV/m0;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v2, v1, LV/m0;->K:Ljava/lang/Object;

    move-object v11, v2

    check-cast v11, Landroidx/lifecycle/u;

    iget-object v2, v1, LV/m0;->L:Ljava/lang/Object;

    move-object v12, v2

    check-cast v12, LL/m;

    iget-object v2, v1, LV/m0;->M:Ljava/lang/Object;

    move-object v13, v2

    check-cast v13, Lv0/Y;

    iget-object v2, v1, LV/m0;->N:Ljava/lang/Object;

    move-object v14, v2

    check-cast v14, Lv0/Y;

    move-object/from16 v2, p1

    check-cast v2, Lv0/H;

    const-string v3, "$this$DisposableEffect"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, LK/e;->e:LK/e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, LK/e;->e:LK/e;

    iget-object v4, v3, LK/e;->a:Ljava/lang/Object;

    monitor-enter v4

    :try_start_2
    iget-object v5, v3, LK/e;->b:LI1/l;

    if-eqz v5, :cond_13

    monitor-exit v4

    goto :goto_b

    :catchall_1
    move-exception v0

    goto :goto_c

    :cond_13
    new-instance v5, Lx/p;

    invoke-direct {v5, v0}, Lx/p;-><init>(Landroid/content/Context;)V

    new-instance v6, LH/h;

    invoke-direct {v6, v3, v7, v5}, LH/h;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {v6}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v5

    iput-object v5, v3, LK/e;->b:LI1/l;

    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_b
    new-instance v3, LC/e;

    const/4 v4, 0x6

    invoke-direct {v3, v4, v0}, LC/e;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LO3/m;->a()LB/a;

    move-result-object v4

    new-instance v6, Lq3/i;

    invoke-direct {v6, v7, v3}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-static {v5, v6, v4}, LC/h;->f(LW3/a;LC/a;Ljava/util/concurrent/Executor;)LC/b;

    move-result-object v3

    new-instance v4, LV2/b1;

    move-object v8, v4

    move-object v9, v2

    move-object v10, v3

    invoke-direct/range {v8 .. v14}, LV2/b1;-><init>(Lv0/H;LC/b;Landroidx/lifecycle/u;LL/m;Lv0/Y;Lv0/Y;)V

    invoke-static {v0}, LO3/O2;->b(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    move-result-object v0

    invoke-virtual {v3, v4, v0}, LC/d;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    new-instance v0, LH1/b;

    invoke-direct {v0, v2, v3}, LH1/b;-><init>(Lv0/H;LC/b;)V

    return-object v0

    :goto_c
    :try_start_3
    monitor-exit v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0

    :pswitch_3
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v2, v1, LV/m0;->J:Ljava/lang/Object;

    check-cast v2, LV/u0;

    iget-object v3, v2, LV/u0;->f:Ljava/lang/Object;

    check-cast v3, LW4/c;

    invoke-static {v3}, LV/u0;->f(LW4/c;)LV/i0;

    move-result-object v3

    if-eqz v3, :cond_14

    invoke-virtual {v2, v3}, LV/u0;->g(LV/i0;)V

    iget-object v2, v1, LV/m0;->K:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/u;

    iget-object v4, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v4, LV/i0;

    invoke-virtual {v4, v3}, LV/i0;->a(LV/i0;)LV/i0;

    move-result-object v4

    iput-object v4, v2, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iget-object v2, v1, LV/m0;->M:Ljava/lang/Object;

    check-cast v2, LV/X0;

    iget-wide v4, v4, LV/i0;->a:J

    invoke-virtual {v2, v4, v5}, LV/X0;->e(J)J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, LV/X0;->g(J)F

    move-result v2

    iget-object v4, v1, LV/m0;->L:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/r;

    iput v2, v4, Lkotlin/jvm/internal/r;->I:F

    sub-float/2addr v2, v0

    invoke-static {v2}, LV/h0;->a(F)Z

    move-result v0

    xor-int/2addr v0, v7

    iget-object v2, v1, LV/m0;->N:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/q;

    iput-boolean v0, v2, Lkotlin/jvm/internal/q;->I:Z

    :cond_14
    if-eqz v3, :cond_15

    move v6, v7

    :cond_15
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
