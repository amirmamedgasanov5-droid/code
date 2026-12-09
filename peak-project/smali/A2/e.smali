.class public final synthetic LA2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LA2/e;->I:I

    iput-object p2, p0, LA2/e;->J:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    iget v0, v1, LA2/e;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lp0/k;

    const/4 v2, 0x0

    iput-object v2, v0, Lp0/k;->h0:Lp0/j;

    invoke-static {v0}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v0}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v0}, Lg1/f;->m(Lg1/p;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_0
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lp0/h;

    const/4 v2, 0x0

    iput-object v2, v0, Lp0/h;->l0:Lp0/g;

    invoke-static {v0}, Lg1/f;->o(Lg1/B0;)V

    invoke-static {v0}, Lg1/f;->n(Lg1/z;)V

    invoke-static {v0}, Lg1/f;->m(Lg1/p;)V

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_1
    new-instance v0, Landroid/view/inputmethod/BaseInputConnection;

    iget-object v2, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v2, Lo0/v;

    iget-object v2, v2, Lo0/v;->a:Landroid/view/View;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    return-object v0

    :pswitch_2
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lo0/p;

    iget-object v0, v0, Lo0/p;->J:Ljava/lang/Object;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.view.inputmethod.InputMethodManager"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    return-object v0

    :pswitch_3
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Ll0/h;

    iget-boolean v2, v0, LH0/p;->V:Z

    if-eqz v2, :cond_0

    invoke-static {v0}, LP3/S;->a(Lg1/m;)Li0/c;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Li0/c;->b:Li0/c;

    :goto_0
    return-object v0

    :pswitch_4
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Landroid/app/RemoteAction;

    invoke-virtual {v0}, Landroid/app/RemoteAction;->getActionIntent()Landroid/app/PendingIntent;

    move-result-object v2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    if-lt v0, v3, :cond_1

    :try_start_0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-static {v0}, LO0/x;->b(Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v2, v0}, LO0/x;->s(Landroid/app/PendingIntent;Landroid/os/Bundle;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "error sending pendingIntent: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " error: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TextClassification"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Landroid/app/PendingIntent;->send()V

    :goto_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Li0/g;

    invoke-interface {v0}, Li0/g;->close()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lm0/e;

    invoke-interface {v0}, Lm0/e;->N0()Li0/c;

    move-result-object v0

    return-object v0

    :pswitch_7
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lf0/T;

    invoke-virtual {v0}, Lf0/T;->d()Lf0/v0;

    move-result-object v0

    return-object v0

    :pswitch_8
    new-instance v0, Lf0/s0;

    const/4 v2, 0x0

    iget-object v3, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v3, LV/v0;

    invoke-direct {v0, v3, v2}, Lf0/s0;-><init>(LV/v0;F)V

    return-object v0

    :pswitch_9
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Ld0/b;

    iget-object v2, v0, Ld0/b;->t0:LK4/c;

    iget-boolean v0, v0, Ld0/b;->s0:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_a
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LN0/c;

    return-object v0

    :pswitch_b
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/foundation/lazy/layout/b;

    iget-object v0, v0, Landroidx/compose/foundation/lazy/layout/b;->j:Lb0/A;

    if-eqz v0, :cond_2

    invoke-static {v0}, Lg1/f;->m(Lg1/p;)V

    :cond_2
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Landroidx/lifecycle/d0;

    invoke-static {v0}, Landroidx/lifecycle/Q;->g(Landroidx/lifecycle/d0;)Landroidx/lifecycle/T;

    move-result-object v0

    return-object v0

    :pswitch_d
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, Lx2/k;

    iget-object v0, v0, Lx2/k;->S:Lx4/k;

    invoke-virtual {v0}, Lx4/k;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/N;

    const-string v2, "tab"

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Landroidx/lifecycle/N;->a(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_e
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LW2/d;

    iget-object v0, v0, LW2/d;->c:Lv0/g0;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_f
    const-string v0, "android.permission.CAMERA"

    iget-object v2, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v2, Lc/i;

    invoke-virtual {v2, v0}, Lc/i;->a(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_10
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LV/P0;

    iget-boolean v0, v0, LH0/p;->V:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_11
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-virtual {v0}, LW4/c;->b()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, LW4/i;

    if-nez v2, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    check-cast v0, LV/i0;

    return-object v0

    :pswitch_12
    sget-object v0, LT/u0;->a:Lv0/B;

    iget-object v2, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v2, LT/I0;

    invoke-static {v2, v0}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LT/s;

    iput-object v0, v2, LT/I0;->j0:LT/s;

    if-eqz v0, :cond_4

    new-instance v9, LT/r;

    iget-object v4, v0, LT/s;->a:Landroid/content/Context;

    iget-object v8, v0, LT/s;->d:LY/b0;

    iget-object v5, v0, LT/s;->b:LD1/c;

    iget-wide v6, v0, LT/s;->c:J

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, LT/r;-><init>(Landroid/content/Context;LD1/c;JLY/b0;)V

    goto :goto_3

    :cond_4
    const/4 v9, 0x0

    :goto_3
    iput-object v9, v2, LT/I0;->k0:LT/r;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_13
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    return-object v0

    :pswitch_14
    const/4 v0, 0x6

    iget-object v2, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v2, LM0/j;

    check-cast v2, LM0/m;

    invoke-virtual {v2, v0}, LM0/m;->f(I)Z

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_15
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LR/f0;

    iget-object v2, v0, LR/f0;->M:LR/x0;

    if-eqz v2, :cond_5

    iget-object v2, v2, LR/x0;->l:Lv0/E;

    invoke-virtual {v2}, Lv0/E;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    goto :goto_4

    :cond_5
    const-wide/16 v2, 0x0

    :goto_4
    iput-wide v2, v0, LR/f0;->N:J

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_16
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LU4/w;

    invoke-interface {v0}, LU4/w;->f()LB4/i;

    move-result-object v0

    invoke-static {v0}, LR/d;->j(LB4/i;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_17
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LM2/L;

    iget-object v0, v0, LM2/L;->a:Lv0/c0;

    invoke-virtual {v0}, Lv0/c0;->h()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0

    :pswitch_18
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, LF0/z;

    :cond_6
    iget-object v3, v2, LF0/z;->g:Ljava/lang/Object;

    monitor-enter v3

    :try_start_1
    iget-boolean v0, v2, LF0/z;->c:Z

    if-nez v0, :cond_d

    const/4 v0, 0x1

    iput-boolean v0, v2, LF0/z;->c:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v0, v2, LF0/z;->f:Lx0/b;

    iget-object v5, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v6, 0x0

    :goto_5
    if-ge v6, v0, :cond_c

    aget-object v7, v5, v6

    check-cast v7, LF0/y;

    iget-object v8, v7, LF0/y;->g:LO/M;

    iget-object v9, v8, LO/M;->b:[Ljava/lang/Object;

    iget-object v10, v8, LO/M;->a:[J

    array-length v11, v10

    add-int/lit8 v11, v11, -0x2

    if-ltz v11, :cond_a

    const/4 v12, 0x0

    :goto_6
    aget-wide v13, v10, v12

    move-object/from16 v16, v5

    not-long v4, v13

    const/16 v17, 0x7

    shl-long v4, v4, v17

    and-long/2addr v4, v13

    const-wide v17, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v4, v4, v17

    cmp-long v4, v4, v17

    if-eqz v4, :cond_9

    sub-int v4, v12, v11

    not-int v4, v4

    ushr-int/lit8 v4, v4, 0x1f

    const/16 v5, 0x8

    rsub-int/lit8 v4, v4, 0x8

    const/4 v15, 0x0

    :goto_7
    if-ge v15, v4, :cond_8

    const-wide/16 v18, 0xff

    and-long v18, v13, v18

    const-wide/16 v20, 0x80

    cmp-long v18, v18, v20

    if-gez v18, :cond_7

    shl-int/lit8 v18, v12, 0x3

    add-int v18, v18, v15

    aget-object v5, v9, v18

    move/from16 v18, v0

    iget-object v0, v7, LF0/y;->a:LK4/c;

    invoke-interface {v0, v5}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x8

    goto :goto_8

    :cond_7
    move/from16 v18, v0

    move v0, v5

    :goto_8
    shr-long/2addr v13, v0

    add-int/lit8 v15, v15, 0x1

    move v5, v0

    move/from16 v0, v18

    goto :goto_7

    :cond_8
    move/from16 v18, v0

    move v0, v5

    if-ne v4, v0, :cond_b

    goto :goto_9

    :cond_9
    move/from16 v18, v0

    :goto_9
    if-eq v12, v11, :cond_b

    add-int/lit8 v12, v12, 0x1

    move-object/from16 v5, v16

    move/from16 v0, v18

    goto :goto_6

    :cond_a
    move/from16 v18, v0

    move-object/from16 v16, v5

    :cond_b
    invoke-virtual {v8}, LO/M;->b()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v16

    move/from16 v0, v18

    goto :goto_5

    :goto_a
    const/4 v4, 0x0

    goto :goto_b

    :catchall_0
    move-exception v0

    goto :goto_a

    :cond_c
    const/4 v4, 0x0

    :try_start_3
    iput-boolean v4, v2, LF0/z;->c:Z

    goto :goto_c

    :catchall_1
    move-exception v0

    goto :goto_d

    :goto_b
    iput-boolean v4, v2, LF0/z;->c:Z

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_d
    :goto_c
    monitor-exit v3

    invoke-virtual {v2}, LF0/z;->c()Z

    move-result v0

    if-nez v0, :cond_6

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :goto_d
    monitor-exit v3

    throw v0

    :pswitch_19
    const/4 v0, 0x0

    new-array v2, v0, [Lx4/f;

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lx4/f;

    invoke-static {v0}, LO3/A3;->a([Lx4/f;)Landroid/os/Bundle;

    move-result-object v0

    iget-object v2, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v2, LE0/n;

    iget-object v2, v2, LE0/n;->J:Lo0/p;

    invoke-virtual {v2, v0}, Lo0/p;->t(Landroid/os/Bundle;)V

    invoke-virtual {v0}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    const/4 v0, 0x0

    :cond_e
    return-object v0

    :pswitch_1a
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LE0/c;

    iget-object v2, v0, LE0/c;->I:LE0/o;

    iget-object v3, v0, LE0/c;->L:Ljava/lang/Object;

    if-eqz v3, :cond_f

    invoke-interface {v2, v0, v3}, LE0/o;->e(LE0/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Value should be initialized"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1b
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LB1/b;

    iget-object v2, v0, LB1/b;->c:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/e;

    iget-wide v2, v2, LN0/e;->a:J

    const-wide v4, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v2, v2, v4

    if-nez v2, :cond_10

    goto :goto_e

    :cond_10
    iget-object v2, v0, LB1/b;->c:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LN0/e;

    iget-wide v3, v3, LN0/e;->a:J

    invoke-static {v3, v4}, LN0/e;->e(J)Z

    move-result v3

    if-eqz v3, :cond_11

    :goto_e
    const/4 v0, 0x0

    goto :goto_f

    :cond_11
    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LN0/e;

    iget-wide v2, v2, LN0/e;->a:J

    iget-object v0, v0, LB1/b;->a:LO0/N;

    invoke-virtual {v0, v2, v3}, LO0/N;->R(J)Landroid/graphics/Shader;

    move-result-object v0

    :goto_f
    return-object v0

    :pswitch_1c
    iget-object v0, v1, LA2/e;->J:Ljava/lang/Object;

    check-cast v0, LA2/f;

    invoke-interface {v0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v2

    new-instance v3, LA2/b;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, LA2/b;-><init>(LA2/f;I)V

    invoke-virtual {v2, v3}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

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
