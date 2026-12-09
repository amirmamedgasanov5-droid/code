.class public final LH1/G;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/a;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, LH1/G;->I:I

    iput-object p2, p0, LH1/G;->J:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 17

    move-object/from16 v1, p0

    iget v0, v1, LH1/G;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, LP3/q5;->a(Landroid/content/Context;)Lx2/C;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    new-instance v2, Lx2/t;

    invoke-direct {v2, v0}, Lx2/t;-><init>(Ljava/lang/String;)V

    return-object v2

    :pswitch_1
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lx2/C;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lx2/D;

    const-string v3, "context"

    iget-object v4, v0, Lx2/C;->a:Landroid/content/Context;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "navigatorProvider"

    iget-object v0, v0, Lx2/C;->v:Lx2/N;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    return-object v2

    :pswitch_2
    new-instance v0, Landroid/view/inputmethod/BaseInputConnection;

    iget-object v2, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v2, Lw1/y;

    iget-object v2, v2, Lw1/y;->a:Landroid/view/View;

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    return-object v0

    :pswitch_3
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LB/d;

    iget-object v0, v0, LB/d;->J:Ljava/lang/Object;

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

    :pswitch_4
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Ls0/Y;

    iget-object v2, v0, Ls0/Y;->k:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v0, v0, Ls0/Y;->b:LK4/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_0
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_5
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lr0/b;

    invoke-static {v0}, Lg1/f;->m(Lg1/p;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_6
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lr0/a;

    iget-object v2, v0, Lr0/a;->R:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v0, v0, Lr0/a;->R:Lv0/g0;

    invoke-virtual {v0, v2}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_7
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lp1/a;

    const/4 v2, 0x0

    iput-object v2, v0, Lp1/a;->g:LG1/a;

    const-string v2, "OnPositionedDispatch"

    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Lp1/a;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw v2

    :pswitch_8
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lh1/T;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_9
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lh1/S;

    iget-object v0, v0, Lh1/S;->K:LU4/w;

    const/4 v2, 0x0

    invoke-static {v0, v2}, LU4/y;->c(LU4/w;Ljava/util/concurrent/CancellationException;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_a
    sget-object v0, Lg1/j0;->s0:LO0/M;

    iget-object v2, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v2, LK4/c;

    invoke-interface {v2, v0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v0, LO0/M;->W:LO0/P;

    iget-wide v3, v0, LO0/M;->Z:J

    iget-object v5, v0, LO0/M;->b0:LD1/m;

    iget-object v6, v0, LO0/M;->a0:LD1/c;

    invoke-interface {v2, v3, v4, v5, v6}, LO0/P;->a(JLD1/m;LD1/c;)LO0/q;

    move-result-object v2

    iput-object v2, v0, LO0/M;->f0:LO0/q;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_b
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v2, v0, Lg1/M;->p:Lg1/a0;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lg1/a0;->i0:Z

    iget-object v0, v0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_1

    iput-boolean v3, v0, Lg1/W;->c0:Z

    :cond_1
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_c
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Lf1/c;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lf1/c;->f:Z

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iget-object v4, v0, Lf1/c;->d:Lx0/b;

    iget-object v5, v4, Lx0/b;->I:[Ljava/lang/Object;

    iget v6, v4, Lx0/b;->K:I

    move v7, v2

    :goto_0
    iget-object v8, v0, Lf1/c;->e:Lx0/b;

    if-ge v7, v6, :cond_3

    aget-object v9, v5, v7

    check-cast v9, Lg1/I;

    iget-object v8, v8, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v8, v8, v7

    check-cast v8, Lf1/f;

    iget-object v9, v9, Lg1/I;->m0:Lg1/f0;

    iget-object v9, v9, Lg1/f0;->f:LH0/p;

    iget-boolean v10, v9, LH0/p;->V:Z

    if-eqz v10, :cond_2

    invoke-static {v9, v8, v3}, Lf1/c;->b(LH0/p;Lf1/f;Ljava/util/HashSet;)V

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v4}, Lx0/b;->h()V

    invoke-virtual {v8}, Lx0/b;->h()V

    iget-object v4, v0, Lf1/c;->b:Lx0/b;

    iget-object v5, v4, Lx0/b;->I:[Ljava/lang/Object;

    iget v6, v4, Lx0/b;->K:I

    :goto_1
    iget-object v7, v0, Lf1/c;->c:Lx0/b;

    if-ge v2, v6, :cond_5

    aget-object v8, v5, v2

    check-cast v8, Lg1/c;

    iget-object v7, v7, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v7, v7, v2

    check-cast v7, Lf1/f;

    iget-boolean v9, v8, LH0/p;->V:Z

    if-eqz v9, :cond_4

    invoke-static {v8, v7, v3}, Lf1/c;->b(LH0/p;Lf1/f;Ljava/util/HashSet;)V

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {v4}, Lx0/b;->h()V

    invoke-virtual {v7}, Lx0/b;->h()V

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg1/c;

    invoke-virtual {v2}, Lg1/c;->m1()V

    goto :goto_2

    :cond_6
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_d
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Le1/h0;

    invoke-virtual {v0}, Le1/h0;->a()Le1/H;

    move-result-object v0

    iget-object v2, v0, Le1/H;->I:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v3

    check-cast v3, LO/F;

    iget-object v3, v3, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    iget v3, v3, Lx0/b;->K:I

    iget v4, v0, Le1/H;->V:I

    if-eq v4, v3, :cond_c

    iget-object v0, v0, Le1/H;->N:LO/L;

    iget-object v3, v0, LO/L;->c:[Ljava/lang/Object;

    iget-object v0, v0, LO/L;->a:[J

    array-length v4, v0

    add-int/lit8 v4, v4, -0x2

    const/4 v5, 0x7

    const/4 v6, 0x0

    if-ltz v4, :cond_a

    move v7, v6

    :goto_3
    aget-wide v8, v0, v7

    not-long v10, v8

    shl-long/2addr v10, v5

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_9

    sub-int v10, v7, v4

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_4
    if-ge v12, v10, :cond_8

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_7

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v3, v13

    check-cast v13, Le1/A;

    const/4 v14, 0x1

    iput-boolean v14, v13, Le1/A;->d:Z

    :cond_7
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_8
    if-ne v10, v11, :cond_a

    :cond_9
    if-eq v7, v4, :cond_a

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_a
    iget-object v0, v2, Lg1/I;->O:Lg1/I;

    if-eqz v0, :cond_b

    iget-object v0, v2, Lg1/I;->n0:Lg1/M;

    iget-boolean v0, v0, Lg1/M;->e:Z

    if-nez v0, :cond_c

    invoke-static {v2, v6, v5}, Lg1/I;->V(Lg1/I;ZI)V

    goto :goto_5

    :cond_b
    invoke-virtual {v2}, Lg1/I;->q()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {v2, v6, v5}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_c
    :goto_5
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_e
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, Le1/A;

    iget-object v2, v0, Le1/A;->g:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_d

    iget-object v0, v0, Le1/A;->c:Lv0/x;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lv0/x;->l()V

    :cond_d
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_f
    new-instance v0, Lb2/g;

    const-string v2, "Your device doesn\'t support credential manager"

    invoke-direct {v0, v2}, Lb2/g;-><init>(Ljava/lang/String;)V

    iget-object v2, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v2, LV2/x0;

    invoke-virtual {v2, v0}, LV2/x0;->a(Ljava/lang/Object;)V

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_10
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LZ0/g;

    invoke-virtual {v0}, LZ0/g;->k1()LU4/w;

    move-result-object v0

    return-object v0

    :pswitch_11
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LZ0/d;

    iget-object v0, v0, LZ0/d;->d:LU4/w;

    return-object v0

    :pswitch_12
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LU0/H;

    iget v2, v0, LU0/H;->k:I

    iget-object v0, v0, LU0/H;->h:Lv0/d0;

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v3

    if-ne v2, v3, :cond_e

    invoke-virtual {v0}, Lv0/d0;->h()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v2}, Lv0/d0;->i(I)V

    :cond_e
    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_13
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LR/x0;

    iget-object v2, v0, LR/x0;->a:LG0/a;

    invoke-virtual {v2}, LG0/a;->o()Ljava/lang/Object;

    move-result-object v2

    sget-object v3, LQ/E;->K:LQ/E;

    if-ne v2, v3, :cond_f

    iget-object v0, v0, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_f

    const/4 v0, 0x1

    goto :goto_6

    :cond_f
    const/4 v0, 0x0

    :goto_6
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_14
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LM0/v;

    invoke-virtual {v0}, LM0/v;->l1()LM0/p;

    sget-object v0, Lx4/n;->a:Lx4/n;

    return-object v0

    :pswitch_15
    iget-object v0, v1, LH1/G;->J:Ljava/lang/Object;

    check-cast v0, LH1/J;

    invoke-static {v0}, LH1/J;->h(LH1/J;)Le1/v;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_10

    invoke-interface {v2}, Le1/v;->T()Z

    move-result v4

    if-eqz v4, :cond_10

    goto :goto_7

    :cond_10
    move-object v2, v3

    :goto_7
    if-eqz v2, :cond_11

    invoke-virtual {v0}, LH1/J;->getPopupContentSize-bOM6tXw()LD1/l;

    move-result-object v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_8

    :cond_11
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
