.class public final synthetic LG1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LG1/a;->I:I

    iput-object p2, p0, LG1/a;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lz/X;Lz/Z;)V
    .locals 0

    .line 2
    const/16 p2, 0x15

    iput p2, p0, LG1/a;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LG1/a;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 23

    move-object/from16 v1, p0

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x7

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget v6, v1, LG1/a;->I:I

    packed-switch v6, :pswitch_data_0

    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lr0/t;

    invoke-static {v0}, Lr0/t;->a(Lr0/t;)V

    return-void

    :pswitch_0
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lr/v;

    iget-object v0, v0, Lr/v;->b:Lq/o;

    invoke-static {v0}, Lr/e;->a(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    return-void

    :pswitch_1
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lx/L;

    invoke-virtual {v0}, Lx/L;->h()V

    return-void

    :pswitch_2
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lq/r0;

    invoke-static {v0}, Lq/r0;->r(Lq/r0;)V

    return-void

    :pswitch_3
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lq/q0;

    invoke-virtual {v0, v0}, Lq/q0;->g(Lq/q0;)V

    return-void

    :pswitch_4
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lq/q0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2, v2}, Lq/q0;->c(Lq/q0;)V

    goto :goto_0

    :cond_0
    return-void

    :pswitch_5
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lq/D;

    invoke-virtual {v0}, Lq/D;->b()V

    return-void

    :pswitch_6
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lq/r;

    iget-boolean v6, v0, Lq/r;->J:Z

    if-nez v6, :cond_3

    iget-object v6, v0, Lq/r;->K:Lq/s;

    iget-object v6, v6, Lq/s;->f:Lq/t;

    iget v6, v6, Lq/t;->h0:I

    if-ne v6, v3, :cond_1

    move v4, v5

    :cond_1
    invoke-static {v2, v4}, LO3/S3;->e(Ljava/lang/String;Z)V

    iget-object v2, v0, Lq/r;->K:Lq/s;

    invoke-virtual {v2}, Lq/s;->c()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v0, v0, Lq/r;->K:Lq/s;

    iget-object v0, v0, Lq/s;->f:Lq/t;

    invoke-virtual {v0, v5}, Lq/t;->H(Z)V

    goto :goto_1

    :cond_2
    iget-object v0, v0, Lq/r;->K:Lq/s;

    iget-object v0, v0, Lq/s;->f:Lq/t;

    invoke-virtual {v0, v5}, Lq/t;->I(Z)V

    :cond_3
    :goto_1
    return-void

    :pswitch_7
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lz/X;

    invoke-interface {v0}, Lz/X;->a()V

    return-void

    :pswitch_8
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lz/i;

    invoke-virtual {v0}, Lz/i;->a()V

    return-void

    :pswitch_9
    iget-object v2, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v2, Li2/q;

    const-string v3, "fetchFonts result is not OK. ("

    iget-object v6, v2, Li2/q;->d:Ljava/lang/Object;

    monitor-enter v6

    :try_start_0
    iget-object v5, v2, Li2/q;->h:LO3/H4;

    if-nez v5, :cond_4

    monitor-exit v6

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    goto/16 :goto_a

    :cond_4
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v2}, Li2/q;->c()LR1/i;

    move-result-object v5

    iget v6, v5, LR1/i;->e:I

    if-ne v6, v0, :cond_5

    iget-object v7, v2, Li2/q;->d:Ljava/lang/Object;

    monitor-enter v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    monitor-exit v7

    goto :goto_2

    :catchall_1
    move-exception v0

    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception v0

    goto/16 :goto_6

    :cond_5
    :goto_2
    if-nez v6, :cond_8

    :try_start_4
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    sget v3, LQ1/e;->a:I

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    iget-object v0, v2, Li2/q;->c:Li4/b;

    iget-object v3, v2, Li2/q;->a:Landroid/content/Context;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    filled-new-array {v5}, [LR1/i;

    move-result-object v0

    sget-object v6, LN1/d;->a:LO3/b3;

    const-string v6, "TypefaceCompat.createFromFontInfo"

    invoke-static {v6}, LO3/F;->a(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    :try_start_5
    sget-object v6, LN1/d;->a:LO3/b3;

    invoke-virtual {v6, v3, v0, v4}, LO3/b3;->b(Landroid/content/Context;[LR1/i;I)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v3, v2, Li2/q;->a:Landroid/content/Context;

    iget-object v4, v5, LR1/i;->a:Landroid/net/Uri;

    invoke-static {v3, v4}, LO3/c3;->e(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    move-result-object v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v3, :cond_7

    if-eqz v0, :cond_7

    :try_start_7
    const-string v4, "EmojiCompat.MetadataRepo.create"

    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    new-instance v4, LI0/a;

    invoke-static {v3}, LO3/J4;->a(Ljava/nio/MappedByteBuffer;)Lj2/b;

    move-result-object v3

    invoke-direct {v4, v0, v3}, LI0/a;-><init>(Landroid/graphics/Typeface;Lj2/b;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :try_start_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    iget-object v3, v2, Li2/q;->d:Ljava/lang/Object;

    monitor-enter v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :try_start_a
    iget-object v0, v2, Li2/q;->h:LO3/H4;

    if-eqz v0, :cond_6

    invoke-virtual {v0, v4}, LO3/H4;->b(LI0/a;)V

    goto :goto_3

    :catchall_3
    move-exception v0

    goto :goto_4

    :cond_6
    :goto_3
    monitor-exit v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :try_start_b
    invoke-virtual {v2}, Li2/q;->b()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_8

    :goto_4
    :try_start_c
    monitor-exit v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :try_start_d
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :catchall_4
    move-exception v0

    :try_start_e
    sget v3, LQ1/e;->a:I

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_7
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v3, "Unable to open file."

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_5
    move-exception v0

    goto :goto_5

    :catchall_6
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :goto_5
    :try_start_f
    sget v3, LQ1/e;->a:I

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :cond_8
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    :goto_6
    iget-object v3, v2, Li2/q;->d:Ljava/lang/Object;

    monitor-enter v3

    :try_start_10
    iget-object v4, v2, Li2/q;->h:LO3/H4;

    if-eqz v4, :cond_9

    invoke-virtual {v4, v0}, LO3/H4;->a(Ljava/lang/Throwable;)V

    goto :goto_7

    :catchall_7
    move-exception v0

    goto :goto_9

    :cond_9
    :goto_7
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    invoke-virtual {v2}, Li2/q;->b()V

    :goto_8
    return-void

    :goto_9
    :try_start_11
    monitor-exit v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    throw v0

    :goto_a
    :try_start_12
    monitor-exit v6
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    throw v0

    :pswitch_a
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lh1/B;

    const-string v2, "measureAndLayout"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_13
    iget-object v2, v0, Lh1/B;->d:Lh1/v;

    invoke-virtual {v2, v5}, Lh1/v;->s(Z)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    invoke-static {}, Landroid/os/Trace;->endSection()V

    const-string v2, "checkForSemanticsChanges"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_14
    invoke-virtual {v0}, Lh1/B;->i()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    invoke-static {}, Landroid/os/Trace;->endSection()V

    iput-boolean v4, v0, Lh1/B;->L:Z

    return-void

    :catchall_8
    move-exception v0

    move-object v2, v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v2

    :catchall_9
    move-exception v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :pswitch_b
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LH1/G;

    const-string v2, "AndroidOwner:outOfFrameExecutor"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_15
    invoke-virtual {v0}, LH1/G;->invoke()Ljava/lang/Object;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_a

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return-void

    :catchall_a
    move-exception v0

    move-object v2, v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v2

    :pswitch_c
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lh1/v;

    iput-boolean v4, v0, Lh1/v;->i1:Z

    iget-object v2, v0, Lh1/v;->a1:Landroid/view/MotionEvent;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    const/16 v4, 0xa

    if-ne v3, v4, :cond_a

    invoke-virtual {v0, v2}, Lh1/v;->F(Landroid/view/MotionEvent;)I

    return-void

    :cond_a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "The ACTION_HOVER_EXIT event was not cleared."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_d
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lb/o;

    invoke-static {v0}, Lb/o;->a(Lb/o;)V

    return-void

    :pswitch_e
    const-string v0, "this$0"

    iget-object v3, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v3, Lb/j;

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v3, Lb/j;->J:Ljava/lang/Runnable;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iput-object v2, v3, Lb/j;->J:Ljava/lang/Runnable;

    :cond_b
    return-void

    :pswitch_f
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/lifecycle/J;

    iget v2, v0, Landroidx/lifecycle/J;->J:I

    iget-object v3, v0, Landroidx/lifecycle/J;->N:Landroidx/lifecycle/w;

    if-nez v2, :cond_c

    iput-boolean v5, v0, Landroidx/lifecycle/J;->K:Z

    sget-object v2, Landroidx/lifecycle/o;->ON_PAUSE:Landroidx/lifecycle/o;

    invoke-virtual {v3, v2}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    :cond_c
    iget v2, v0, Landroidx/lifecycle/J;->I:I

    if-nez v2, :cond_d

    iget-boolean v2, v0, Landroidx/lifecycle/J;->K:Z

    if-eqz v2, :cond_d

    sget-object v2, Landroidx/lifecycle/o;->ON_STOP:Landroidx/lifecycle/o;

    invoke-virtual {v3, v2}, Landroidx/lifecycle/w;->d(Landroidx/lifecycle/o;)V

    iput-boolean v5, v0, Landroidx/lifecycle/J;->L:Z

    :cond_d
    return-void

    :pswitch_10
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v2, v0, v4}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void

    :pswitch_11
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LL/c;

    invoke-virtual {v0}, LL/c;->d()V

    return-void

    :pswitch_12
    iget-object v2, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v2, LJ0/d;

    invoke-virtual {v2}, LJ0/d;->e()Z

    move-result v6

    iget-object v7, v2, LJ0/d;->I:Lh1/v;

    if-nez v6, :cond_e

    goto/16 :goto_f

    :cond_e
    const-string v6, "ContentCapture:changeChecker"

    invoke-static {v6}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_16
    invoke-virtual {v7, v5}, Lh1/v;->s(Z)V

    iget-object v6, v2, LJ0/d;->T:LO/y;

    iget-object v8, v6, LO/m;->b:[I

    iget-object v6, v6, LO/m;->a:[J

    array-length v9, v6

    sub-int/2addr v9, v0

    if-ltz v9, :cond_12

    move v0, v4

    :goto_b
    aget-wide v10, v6, v0

    not-long v12, v10

    shl-long/2addr v12, v3

    and-long/2addr v12, v10

    const-wide v14, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v12, v14

    cmp-long v12, v12, v14

    if-eqz v12, :cond_11

    sub-int v12, v0, v9

    not-int v12, v12

    ushr-int/lit8 v12, v12, 0x1f

    const/16 v13, 0x8

    rsub-int/lit8 v12, v12, 0x8

    move v14, v4

    :goto_c
    if-ge v14, v12, :cond_10

    const-wide/16 v15, 0xff

    and-long/2addr v15, v10

    const-wide/16 v17, 0x80

    cmp-long v15, v15, v17

    if-gez v15, :cond_f

    shl-int/lit8 v15, v0, 0x3

    add-int/2addr v15, v14

    aget v15, v8, v15

    invoke-virtual {v2}, LJ0/d;->d()LO/m;

    move-result-object v3

    invoke-virtual {v3, v15}, LO/m;->a(I)Z

    move-result v3

    if-nez v3, :cond_f

    iget-object v3, v2, LJ0/d;->L:Ljava/util/ArrayList;

    new-instance v4, LJ0/e;

    move-object/from16 v22, v6

    iget-wide v5, v2, LJ0/d;->S:J

    sget-object v20, LJ0/f;->J:LJ0/f;

    const/16 v21, 0x0

    move-object/from16 v16, v4

    move/from16 v17, v15

    move-wide/from16 v18, v5

    invoke-direct/range {v16 .. v21}, LJ0/e;-><init>(IJLJ0/f;LC/f;)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v3, Lx4/n;->a:Lx4/n;

    iget-object v4, v2, LJ0/d;->P:LW4/c;

    invoke-interface {v4, v3}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_f
    move-object/from16 v22, v6

    :goto_d
    shr-long/2addr v10, v13

    const/4 v3, 0x1

    add-int/2addr v14, v3

    move v5, v3

    move-object/from16 v6, v22

    const/4 v3, 0x7

    const/4 v4, 0x0

    goto :goto_c

    :cond_10
    move v3, v5

    move-object/from16 v22, v6

    if-ne v12, v13, :cond_12

    goto :goto_e

    :cond_11
    move v3, v5

    move-object/from16 v22, v6

    :goto_e
    if-eq v0, v9, :cond_12

    add-int/2addr v0, v3

    move v5, v3

    move-object/from16 v6, v22

    const/4 v3, 0x7

    const/4 v4, 0x0

    goto :goto_b

    :cond_12
    const-string v0, "ContentCapture:sendAppearEvents"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    :try_start_17
    invoke-virtual {v7}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v0

    invoke-virtual {v0}, Lo1/q;->a()Lo1/o;

    move-result-object v0

    iget-object v3, v2, LJ0/d;->U:Lh1/I0;

    invoke-virtual {v2, v0, v3}, LJ0/d;->g(Lo1/o;Lh1/I0;)V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_c

    :try_start_18
    invoke-static {}, Landroid/os/Trace;->endSection()V

    invoke-virtual {v2}, LJ0/d;->d()LO/m;

    move-result-object v0

    invoke-virtual {v2, v0}, LJ0/d;->b(LO/m;)V

    invoke-virtual {v2}, LJ0/d;->l()V

    const/4 v0, 0x0

    iput-boolean v0, v2, LJ0/d;->V:Z
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    invoke-static {}, Landroid/os/Trace;->endSection()V

    :goto_f
    return-void

    :catchall_b
    move-exception v0

    goto :goto_10

    :catchall_c
    move-exception v0

    :try_start_19
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_b

    :goto_10
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v0

    :pswitch_13
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LH1/G;

    invoke-virtual {v0}, LH1/G;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_14
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    iget-object v0, v0, LB/d;->L:Ljava/lang/Object;

    check-cast v0, LH/t;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/util/AbstractMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LH/r;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v2}, LH/r;->c()V

    const/4 v3, 0x1

    iput-boolean v3, v2, LH/r;->n:Z

    goto :goto_11

    :cond_13
    return-void

    :pswitch_15
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lz/D;

    invoke-virtual {v0}, Lz/D;->b()V

    return-void

    :pswitch_16
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LH/q;

    invoke-virtual {v0}, Lz/D;->b()V

    return-void

    :pswitch_17
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, Lx/S;

    invoke-virtual {v0}, Lz/D;->a()V

    return-void

    :pswitch_18
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LH/k;

    const/4 v2, 0x1

    iput-boolean v2, v0, LH/k;->j:Z

    invoke-virtual {v0}, LH/k;->a()V

    return-void

    :pswitch_19
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LH/s;

    invoke-virtual {v0}, LH/s;->close()V

    return-void

    :pswitch_1a
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "Failed to snapshot: OpenGLRenderer not ready."

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v2, LI1/i;

    invoke-virtual {v2, v0}, LI1/i;->b(Ljava/lang/Throwable;)Z

    return-void

    :pswitch_1b
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LG1/m;

    invoke-virtual {v0}, LG1/m;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_1c
    iget-object v0, v1, LG1/a;->J:Ljava/lang/Object;

    check-cast v0, LG1/m;

    invoke-virtual {v0}, LG1/m;->invoke()Ljava/lang/Object;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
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
