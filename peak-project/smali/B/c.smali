.class public final LB/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LB/c;->I:I

    iput-object p2, p0, LB/c;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 10

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    :try_start_0
    iget-object v2, p0, LB/c;->J:Ljava/lang/Object;

    check-cast v2, LB/k;

    iget-object v2, v2, LB/k;->I:Ljava/util/ArrayDeque;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x1

    if-nez v0, :cond_2

    :try_start_1
    iget-object v0, p0, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LB/k;

    iget v4, v0, LB/k;->L:I

    const/4 v5, 0x4

    if-ne v4, v5, :cond_1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_1
    :try_start_2
    iget-wide v6, v0, LB/k;->M:J

    const-wide/16 v8, 0x1

    add-long/2addr v6, v8

    iput-wide v6, v0, LB/k;->M:J

    iput v5, v0, LB/k;->L:I

    move v0, v3

    :cond_2
    iget-object v4, p0, LB/c;->J:Ljava/lang/Object;

    check-cast v4, LB/k;

    iget-object v4, v4, LB/k;->I:Ljava/util/ArrayDeque;

    invoke-virtual {v4}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Runnable;

    if-nez v4, :cond_4

    iget-object v0, p0, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LB/k;

    iput v3, v0, LB/k;->L:I

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_3
    return-void

    :cond_4
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    or-int/2addr v1, v2

    :try_start_5
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    goto :goto_2

    :catch_0
    move-exception v2

    :try_start_6
    const-string v3, "SequentialExecutor"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Exception while executing runnable "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v2}, LP3/c5;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_0

    :goto_1
    :try_start_7
    monitor-exit v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    :try_start_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    :goto_2
    if-eqz v1, :cond_5

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    :cond_5
    throw v0
.end method

.method public final run()V
    .locals 17

    move-object/from16 v1, p0

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget v4, v1, LB/c;->I:I

    packed-switch v4, :pswitch_data_0

    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Lt3/y;

    iget-object v0, v0, Lt3/y;->h:LL/e;

    new-instance v2, Lr3/a;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Lr3/a;-><init>(I)V

    invoke-virtual {v0, v2}, LL/e;->d(Lr3/a;)V

    return-void

    :pswitch_0
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Lq3/i;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lt3/p;

    iget-object v0, v0, Lt3/p;->b:Ls3/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, " disconnecting because it was signed out."

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ls3/c;->k(Ljava/lang/String;)V

    return-void

    :pswitch_1
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Lt3/p;

    invoke-virtual {v0}, Lt3/p;->h()V

    return-void

    :pswitch_2
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Ln2/z;

    invoke-virtual {v0, v3}, Ln2/z;->y(Z)Z

    return-void

    :pswitch_3
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Ln2/n;

    iget-object v2, v0, Ln2/n;->o0:Ln2/m;

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Ln2/n;->l()Ln2/m;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_0
    return-void

    :pswitch_4
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Ln2/j;

    iget-object v2, v0, Ln2/j;->B0:Ln2/h;

    iget-object v0, v0, Ln2/j;->J0:Landroid/app/Dialog;

    invoke-virtual {v2, v0}, Ln2/h;->onDismiss(Landroid/content/DialogInterface;)V

    return-void

    :pswitch_5
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iget-object v0, v0, Landroidx/appcompat/widget/Toolbar;->I:Landroidx/appcompat/widget/ActionMenuView;

    if-eqz v0, :cond_1

    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->d0:Lk/i;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lk/i;->h()Z

    :cond_1
    return-void

    :pswitch_6
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Lk/U;

    iput-object v2, v0, Lk/U;->T:LB/c;

    invoke-virtual {v0}, Lk/U;->drawableStateChanged()V

    return-void

    :pswitch_7
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, Li3/h;

    iget-object v2, v0, Li3/h;->d:Lk3/c;

    new-instance v3, Lh4/c;

    const/16 v4, 0x14

    invoke-direct {v3, v4, v0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    check-cast v2, Lj3/h;

    invoke-virtual {v2, v3}, Lj3/h;->g(Lk3/b;)Ljava/lang/Object;

    return-void

    :pswitch_8
    iget-object v2, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v2, Lh1/v;

    invoke-virtual {v2, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v5, v2, Lh1/v;->a1:Landroid/view/MotionEvent;

    if-eqz v5, :cond_5

    invoke-virtual {v5, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_2

    move v0, v3

    :cond_2
    invoke-virtual {v5}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-eqz v0, :cond_3

    const/16 v0, 0xa

    if-eq v2, v0, :cond_5

    if-eq v2, v3, :cond_5

    goto :goto_0

    :cond_3
    if-eq v2, v3, :cond_5

    :goto_0
    const/4 v0, 0x7

    if-eq v2, v0, :cond_4

    const/16 v3, 0x9

    if-eq v2, v3, :cond_4

    const/4 v0, 0x2

    :cond_4
    move v6, v0

    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lh1/v;

    iget-wide v7, v4, Lh1/v;->b1:J

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v9}, Lh1/v;->G(Landroid/view/MotionEvent;IJZ)V

    :cond_5
    return-void

    :pswitch_9
    iget-object v2, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v2, LZ1/d;

    iget-boolean v3, v2, LZ1/d;->W:Z

    if-nez v3, :cond_6

    goto/16 :goto_2

    :cond_6
    iget-boolean v3, v2, LZ1/d;->U:Z

    iget-object v4, v2, LZ1/d;->I:LZ1/a;

    if-eqz v3, :cond_7

    iput-boolean v0, v2, LZ1/d;->U:Z

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iput-wide v5, v4, LZ1/a;->e:J

    const-wide/16 v7, -0x1

    iput-wide v7, v4, LZ1/a;->g:J

    iput-wide v5, v4, LZ1/a;->f:J

    const/high16 v3, 0x3f000000    # 0.5f

    iput v3, v4, LZ1/a;->h:F

    :cond_7
    iget-wide v5, v4, LZ1/a;->g:J

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-lez v3, :cond_8

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v5

    iget-wide v9, v4, LZ1/a;->g:J

    iget v3, v4, LZ1/a;->i:I

    int-to-long v11, v3

    add-long/2addr v9, v11

    cmp-long v3, v5, v9

    if-lez v3, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {v2}, LZ1/d;->e()Z

    move-result v3

    if-nez v3, :cond_9

    :goto_1
    iput-boolean v0, v2, LZ1/d;->W:Z

    goto :goto_2

    :cond_9
    iget-boolean v3, v2, LZ1/d;->V:Z

    iget-object v5, v2, LZ1/d;->K:Landroid/widget/ListView;

    if-eqz v3, :cond_a

    iput-boolean v0, v2, LZ1/d;->V:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/4 v13, 0x3

    const/4 v14, 0x0

    move-wide v9, v11

    invoke-static/range {v9 .. v16}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_a
    iget-wide v9, v4, LZ1/a;->f:J

    cmp-long v0, v9, v7

    if-eqz v0, :cond_b

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, LZ1/a;->a(J)F

    move-result v0

    const/high16 v3, -0x3f800000    # -4.0f

    mul-float/2addr v3, v0

    mul-float/2addr v3, v0

    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v0, v8

    add-float/2addr v0, v3

    iget-wide v8, v4, LZ1/a;->f:J

    sub-long v8, v6, v8

    iput-wide v6, v4, LZ1/a;->f:J

    long-to-float v3, v8

    mul-float/2addr v3, v0

    iget v0, v4, LZ1/a;->d:F

    mul-float/2addr v3, v0

    float-to-int v0, v3

    iget-object v2, v2, LZ1/d;->Y:Lk/U;

    invoke-virtual {v2, v0}, Landroid/widget/AbsListView;->scrollListBy(I)V

    sget-object v0, LV1/x;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v5, v1}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    :goto_2
    return-void

    :cond_b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "Cannot compute scroll delta before calling start()"

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_a
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LC/l;

    iput-object v2, v0, LC/l;->J:Ljava/util/ArrayList;

    iput-object v2, v0, LC/l;->I:Ljava/util/ArrayList;

    return-void

    :pswitch_b
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LW3/a;

    invoke-interface {v0, v3}, Ljava/util/concurrent/Future;->cancel(Z)Z

    return-void

    :pswitch_c
    :try_start_0
    invoke-virtual/range {p0 .. p0}, LB/c;->a()V
    :try_end_0
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object v2, v0

    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LB/k;

    iget-object v4, v0, LB/k;->I:Ljava/util/ArrayDeque;

    monitor-enter v4

    :try_start_1
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LB/k;

    iput v3, v0, LB/k;->L:I

    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :pswitch_d
    iget-object v0, v1, LB/c;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    iget-object v3, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v3, LB/e;

    iget-object v3, v3, LB/e;->I:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_c

    iget-object v2, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v2, Landroid/os/Handler;

    iget-object v0, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LB/e;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_c
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
