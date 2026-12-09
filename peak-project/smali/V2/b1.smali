.class public final synthetic LV2/b1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;

.field public final synthetic K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;

.field public final synthetic M:Ljava/lang/Object;

.field public final synthetic N:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lr1/N;LD1/m;Ljava/lang/String;LD1/c;Lv1/m;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, LV2/b1;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LV2/b1;->J:Ljava/lang/Object;

    iput-object p2, p0, LV2/b1;->K:Ljava/lang/Object;

    iput-object p3, p0, LV2/b1;->L:Ljava/lang/Object;

    iput-object p4, p0, LV2/b1;->M:Ljava/lang/Object;

    iput-object p5, p0, LV2/b1;->N:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lv0/H;LC/b;Landroidx/lifecycle/u;LL/m;Lv0/Y;Lv0/Y;)V
    .locals 0

    .line 2
    const/4 p1, 0x0

    iput p1, p0, LV2/b1;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LV2/b1;->J:Ljava/lang/Object;

    iput-object p3, p0, LV2/b1;->K:Ljava/lang/Object;

    iput-object p4, p0, LV2/b1;->L:Ljava/lang/Object;

    iput-object p5, p0, LV2/b1;->M:Ljava/lang/Object;

    iput-object p6, p0, LV2/b1;->N:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 14

    const/4 v0, 0x0

    const/4 v1, 0x2

    iget-object v2, p0, LV2/b1;->N:Ljava/lang/Object;

    iget-object v3, p0, LV2/b1;->M:Ljava/lang/Object;

    iget-object v4, p0, LV2/b1;->L:Ljava/lang/Object;

    iget-object v5, p0, LV2/b1;->K:Ljava/lang/Object;

    iget-object v6, p0, LV2/b1;->J:Ljava/lang/Object;

    iget v7, p0, LV2/b1;->I:I

    packed-switch v7, :pswitch_data_0

    check-cast v6, Lr1/N;

    check-cast v5, LD1/m;

    move-object v8, v4

    check-cast v8, Ljava/lang/String;

    move-object v13, v3

    check-cast v13, LD1/c;

    move-object v12, v2

    check-cast v12, Lv1/m;

    const-string v0, "BackgroundTextMeasurement"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v0

    instance-of v1, v0, LF0/d;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, LF0/d;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0, v2, v2}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    :try_start_1
    invoke-virtual {v0}, LF0/h;->j()LF0/h;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {v6, v5}, Lr1/D;->k(Lr1/N;LD1/m;)Lr1/N;

    move-result-object v9

    sget-object v11, Ly4/s;->I:Ly4/s;

    new-instance v2, Lz1/c;

    move-object v7, v2

    move-object v10, v11

    invoke-direct/range {v7 .. v13}, Lz1/c;-><init>(Ljava/lang/String;Lr1/N;Ljava/util/List;Ljava/util/List;Lv1/m;LD1/c;)V

    invoke-virtual {v2}, Lz1/c;->c()F
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    invoke-static {v1}, LF0/h;->q(LF0/h;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v0}, LF0/d;->w()LF0/w;

    move-result-object v1

    invoke-virtual {v1}, LF0/w;->d()V

    invoke-virtual {v0}, LF0/d;->c()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v2

    :try_start_5
    invoke-static {v1}, LF0/h;->q(LF0/h;)V

    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v1

    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-exception v1

    :try_start_7
    invoke-virtual {v0}, LF0/d;->c()V

    throw v1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot create a mutable snapshot of an read-only snapshot"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :pswitch_0
    check-cast v6, LC/b;

    check-cast v5, Landroidx/lifecycle/u;

    check-cast v4, LL/m;

    check-cast v3, Lv0/Y;

    check-cast v2, Lv0/Y;

    :try_start_8
    invoke-virtual {v6}, LC/b;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LK/e;

    new-instance v7, Lp/a;

    invoke-direct {v7, v1}, Lp/a;-><init>(I)V

    new-instance v8, Lz/Q;

    iget-object v7, v7, Lp/a;->J:Lz/N;

    invoke-static {v7}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v7

    invoke-direct {v8, v7}, Lz/Q;-><init>(Lz/P;)V

    invoke-static {v8}, Lz/G;->q(Lz/G;)V

    new-instance v7, Lx/J;

    invoke-direct {v7, v8}, Lx/X;-><init>(Lz/g0;)V

    sget-object v8, Lx/J;->t:LB/f;

    iput-object v8, v7, Lx/J;->n:LB/f;

    invoke-virtual {v4}, LL/m;->getSurfaceProvider()Lx/I;

    move-result-object v4

    invoke-virtual {v7, v4}, Lx/J;->A(Lx/I;)V

    new-instance v4, Lq/p;

    const/16 v8, 0xc

    invoke-direct {v4, v8}, Lq/p;-><init>(I)V

    sget-object v8, Lz/E;->J:Lz/c;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget-object v10, v4, Lq/p;->I:Ljava/lang/Object;

    check-cast v10, Lz/N;

    invoke-virtual {v10, v8, v9}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-virtual {v4}, Lq/p;->z()Lx/y;

    move-result-object v4

    invoke-virtual {v6}, LK/e;->c()V

    sget-object v8, Lx/m;->c:Lx/m;

    new-array v1, v1, [Lx/X;

    aput-object v7, v1, v0

    const/4 v0, 0x1

    aput-object v4, v1, v0

    invoke-virtual {v6, v5, v8, v1}, LK/e;->a(Landroidx/lifecycle/u;Lx/m;[Lx/X;)LK/b;

    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    iget-object v1, v0, LK/b;->K:LD/h;

    :try_start_9
    iget-object v5, v1, LD/h;->X:Lz/U;

    iget-object v5, v5, Lz/U;->b:Lz/q;

    invoke-interface {v5}, Lz/q;->j()LF0/A;

    move-result-object v5

    const-string v6, "getExposureState(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, LF0/A;->g()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v5}, LF0/A;->g()Z

    move-result v6

    if-nez v6, :cond_2

    sget-object v6, Landroid/util/Rational;->ZERO:Landroid/util/Rational;

    goto :goto_2

    :cond_2
    iget-object v6, v5, LF0/A;->K:Ljava/lang/Object;

    check-cast v6, Lr/p;

    sget-object v7, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_COMPENSATION_STEP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    invoke-virtual {v6, v7}, Lr/p;->a(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/util/Rational;

    :goto_2
    invoke-virtual {v6}, Landroid/util/Rational;->floatValue()F

    move-result v6

    const/high16 v7, -0x40000000    # -2.0f

    div-float/2addr v7, v6

    invoke-static {v7}, LM4/a;->f(F)I

    move-result v6

    invoke-virtual {v5}, LF0/A;->d()Landroid/util/Range;

    move-result-object v7

    invoke-virtual {v7}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    move-result-object v7

    const-string v8, "getLower(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    invoke-virtual {v5}, LF0/A;->d()Landroid/util/Range;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    move-result-object v5

    const-string v8, "getUpper(...)"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-static {v6, v7, v5}, LO3/y3;->e(III)I

    move-result v5

    iget-object v1, v1, LD/h;->W:LJ/h;

    invoke-virtual {v1, v5}, LJ/h;->e(I)LW3/a;

    goto :goto_3

    :catchall_4
    move-exception v0

    goto :goto_4

    :cond_3
    :goto_3
    invoke-interface {v3, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    invoke-interface {v2}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LK4/c;

    invoke-interface {v0, v4}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :goto_4
    invoke-static {v0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    :goto_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
