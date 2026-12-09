.class public final synthetic LI2/k;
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


# direct methods
.method public synthetic constructor <init>(LL2/j;LK4/a;Lv0/Y;Lv0/Y;)V
    .locals 1

    .line 1
    const/4 v0, 0x5

    iput v0, p0, LI2/k;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI2/k;->J:Ljava/lang/Object;

    iput-object p2, p0, LI2/k;->M:Ljava/lang/Object;

    iput-object p3, p0, LI2/k;->K:Ljava/lang/Object;

    iput-object p4, p0, LI2/k;->L:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p5, p0, LI2/k;->I:I

    iput-object p1, p0, LI2/k;->J:Ljava/lang/Object;

    iput-object p2, p0, LI2/k;->K:Ljava/lang/Object;

    iput-object p3, p0, LI2/k;->L:Ljava/lang/Object;

    iput-object p4, p0, LI2/k;->M:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lv0/Y;LR/I;Lkotlin/jvm/internal/r;LU4/w;)V
    .locals 1

    .line 3
    const/4 v0, 0x2

    iput v0, p0, LI2/k;->I:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LI2/k;->K:Ljava/lang/Object;

    iput-object p2, p0, LI2/k;->J:Ljava/lang/Object;

    iput-object p3, p0, LI2/k;->L:Ljava/lang/Object;

    iput-object p4, p0, LI2/k;->M:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x0

    sget-object v2, Lx4/n;->a:Lx4/n;

    const/4 v3, 0x1

    iget-object v4, v0, LI2/k;->M:Ljava/lang/Object;

    iget-object v5, v0, LI2/k;->L:Ljava/lang/Object;

    iget-object v6, v0, LI2/k;->K:Ljava/lang/Object;

    iget-object v7, v0, LI2/k;->J:Ljava/lang/Object;

    iget v8, v0, LI2/k;->I:I

    packed-switch v8, :pswitch_data_0

    move-object/from16 v1, p1

    check-cast v1, Lv0/H;

    check-cast v7, Lf0/T;

    invoke-virtual {v7}, Lf0/T;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Lkotlin/jvm/internal/u;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    new-instance v2, LE0/f;

    iget-object v3, v7, Lf0/T;->d:Lk/t;

    iget-object v8, v7, Lf0/T;->v:Lf0/q;

    const/16 v9, 0xc

    invoke-direct {v2, v3, v8, v1, v9}, LE0/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    check-cast v6, Lw1/v;

    iget-object v3, v6, Lw1/v;->a:Lw1/p;

    check-cast v5, Lw1/u;

    check-cast v4, Lw1/k;

    iget-object v8, v7, Lf0/T;->w:Lf0/q;

    invoke-interface {v3, v5, v4, v2, v8}, Lw1/p;->a(Lw1/u;Lw1/k;LE0/f;Lf0/q;)V

    new-instance v2, Lw1/B;

    invoke-direct {v2, v6, v3}, Lw1/B;-><init>(Lw1/v;Lw1/p;)V

    iget-object v3, v6, Lw1/v;->b:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    iput-object v2, v1, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    iput-object v2, v7, Lf0/T;->e:Lw1/B;

    :cond_0
    new-instance v1, Lf0/y;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    return-object v1

    :pswitch_0
    move-object/from16 v1, p1

    check-cast v1, Lv0/H;

    new-instance v1, LD/j;

    check-cast v5, Le1/h0;

    check-cast v4, Lb0/Z;

    check-cast v6, Lb0/F;

    invoke-direct {v1, v6, v5, v4}, LD/j;-><init>(Lb0/F;Le1/h0;Lb0/Z;)V

    check-cast v7, Lb0/N;

    iput-object v1, v7, Lb0/N;->c:LD/j;

    new-instance v1, LH1/b;

    const/16 v2, 0x8

    invoke-direct {v1, v2, v7}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object v1

    :pswitch_1
    move-object/from16 v3, p1

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1

    check-cast v7, LL2/j;

    invoke-virtual {v7}, LL2/j;->f()V

    check-cast v4, LK4/a;

    invoke-interface {v4}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget v3, LV2/K;->b:I

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    check-cast v6, Lv0/Y;

    invoke-interface {v6, v3}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    check-cast v5, Lv0/Y;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v5, v1}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    :goto_0
    return-object v2

    :pswitch_2
    move-object/from16 v1, p1

    check-cast v1, LR/k;

    iget-object v3, v1, LR/k;->e:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    check-cast v7, Lkotlin/jvm/internal/r;

    iget v8, v7, Lkotlin/jvm/internal/r;->I:F

    sub-float/2addr v3, v8

    invoke-static {v3}, LV/h0;->a(F)Z

    move-result v8

    iget-object v9, v1, LR/k;->d:LK4/a;

    iget-object v1, v1, LR/k;->i:Lv0/g0;

    if-nez v8, :cond_3

    check-cast v5, LV/U0;

    check-cast v6, LV/u0;

    invoke-virtual {v6, v5, v3}, LV/u0;->c(LV/U0;F)F

    move-result v5

    sub-float v5, v3, v5

    invoke-static {v5}, LV/h0;->a(F)Z

    move-result v5

    if-nez v5, :cond_2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {v9}, LK4/a;->invoke()Ljava/lang/Object;

    goto :goto_1

    :cond_2
    iget v5, v7, Lkotlin/jvm/internal/r;->I:F

    add-float/2addr v5, v3

    iput v5, v7, Lkotlin/jvm/internal/r;->I:F

    :cond_3
    iget v3, v7, Lkotlin/jvm/internal/r;->I:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    check-cast v4, LV/m0;

    invoke-virtual {v4, v3}, LV/m0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v1, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    invoke-interface {v9}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_4
    :goto_1
    return-object v2

    :pswitch_3
    move-object/from16 v1, p1

    check-cast v1, LR/k;

    iget-object v3, v1, LR/k;->e:Lv0/g0;

    invoke-virtual {v3}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    check-cast v7, Lkotlin/jvm/internal/r;

    iget v8, v7, Lkotlin/jvm/internal/r;->I:F

    sub-float/2addr v3, v8

    check-cast v6, LV/S0;

    invoke-virtual {v6, v3}, LV/S0;->a(F)F

    move-result v6

    iget-object v8, v1, LR/k;->e:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    iput v8, v7, Lkotlin/jvm/internal/r;->I:F

    iget-object v7, v1, LR/k;->a:LR/E0;

    iget-object v7, v7, LR/E0;->b:LK4/c;

    iget-object v8, v1, LR/k;->f:LR/r;

    invoke-interface {v7, v8}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    check-cast v5, Lkotlin/jvm/internal/r;

    iput v7, v5, Lkotlin/jvm/internal/r;->I:F

    sub-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v3, v3, v5

    if-lez v3, :cond_5

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v5, v1, LR/k;->i:Lv0/g0;

    invoke-virtual {v5, v3}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v1, LR/k;->d:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    :cond_5
    check-cast v4, LV/n;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v2

    :pswitch_4
    move-object/from16 v8, p1

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    check-cast v6, Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lv0/T0;

    if-eqz v6, :cond_6

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->longValue()J

    move-result-wide v10

    goto :goto_2

    :cond_6
    move-wide v10, v8

    :goto_2
    check-cast v7, LR/I;

    iget-wide v12, v7, LR/I;->c:J

    const-wide/high16 v14, -0x8000000000000000L

    cmp-long v6, v12, v14

    iget-object v12, v7, LR/I;->a:Lx0/b;

    check-cast v5, Lkotlin/jvm/internal/r;

    check-cast v4, LU4/w;

    if-eqz v6, :cond_7

    iget v6, v5, Lkotlin/jvm/internal/r;->I:F

    invoke-interface {v4}, LU4/w;->f()LB4/i;

    move-result-object v13

    invoke-static {v13}, LR/d;->j(LB4/i;)F

    move-result v13

    cmpg-float v6, v6, v13

    if-nez v6, :cond_7

    goto :goto_4

    :cond_7
    iput-wide v8, v7, LR/I;->c:J

    iget-object v6, v12, Lx0/b;->I:[Ljava/lang/Object;

    iget v8, v12, Lx0/b;->K:I

    move v9, v1

    :goto_3
    if-ge v9, v8, :cond_8

    aget-object v13, v6, v9

    check-cast v13, LR/F;

    iput-boolean v3, v13, LR/F;->N:Z

    add-int/2addr v9, v3

    goto :goto_3

    :cond_8
    invoke-interface {v4}, LU4/w;->f()LB4/i;

    move-result-object v4

    invoke-static {v4}, LR/d;->j(LB4/i;)F

    move-result v4

    iput v4, v5, Lkotlin/jvm/internal/r;->I:F

    :goto_4
    iget v4, v5, Lkotlin/jvm/internal/r;->I:F

    const/4 v5, 0x0

    cmpg-float v5, v4, v5

    if-nez v5, :cond_9

    iget-object v4, v12, Lx0/b;->I:[Ljava/lang/Object;

    iget v5, v12, Lx0/b;->K:I

    :goto_5
    if-ge v1, v5, :cond_e

    aget-object v6, v4, v1

    check-cast v6, LR/F;

    iget-object v7, v6, LR/F;->L:LR/o0;

    iget-object v7, v7, LR/o0;->c:Ljava/lang/Object;

    iget-object v8, v6, LR/F;->K:Lv0/g0;

    invoke-virtual {v8, v7}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iput-boolean v3, v6, LR/F;->N:Z

    add-int/2addr v1, v3

    goto :goto_5

    :cond_9
    iget-wide v5, v7, LR/I;->c:J

    sub-long/2addr v10, v5

    long-to-float v5, v10

    div-float/2addr v5, v4

    float-to-long v4, v5

    iget-object v6, v12, Lx0/b;->I:[Ljava/lang/Object;

    iget v8, v12, Lx0/b;->K:I

    move v9, v1

    move v10, v3

    :goto_6
    if-ge v9, v8, :cond_d

    aget-object v11, v6, v9

    check-cast v11, LR/F;

    iget-boolean v12, v11, LR/F;->M:Z

    if-nez v12, :cond_b

    iget-object v12, v11, LR/F;->P:LR/I;

    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v12, v12, LR/I;->b:Lv0/g0;

    invoke-virtual {v12, v13}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-boolean v12, v11, LR/F;->N:Z

    if-eqz v12, :cond_a

    iput-boolean v1, v11, LR/F;->N:Z

    iput-wide v4, v11, LR/F;->O:J

    :cond_a
    iget-wide v12, v11, LR/F;->O:J

    sub-long v12, v4, v12

    iget-object v14, v11, LR/F;->L:LR/o0;

    invoke-virtual {v14, v12, v13}, LR/o0;->c(J)Ljava/lang/Object;

    move-result-object v14

    iget-object v15, v11, LR/F;->K:Lv0/g0;

    invoke-virtual {v15, v14}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v14, v11, LR/F;->L:LR/o0;

    invoke-interface {v14, v12, v13}, LR/h;->g(J)Z

    move-result v12

    iput-boolean v12, v11, LR/F;->M:Z

    :cond_b
    iget-boolean v11, v11, LR/F;->M:Z

    if-nez v11, :cond_c

    move v10, v1

    :cond_c
    add-int/2addr v9, v3

    goto :goto_6

    :cond_d
    xor-int/lit8 v1, v10, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v3, v7, LR/I;->d:Lv0/g0;

    invoke-virtual {v3, v1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    :cond_e
    return-object v2

    :pswitch_5
    move-object/from16 v1, p1

    check-cast v1, LR/k;

    check-cast v7, LR/c;

    iget-object v8, v7, LR/c;->c:LR/m;

    invoke-static {v1, v8}, LR/d;->o(LR/k;LR/m;)V

    iget-object v8, v1, LR/k;->e:Lv0/g0;

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v7, v9}, LR/c;->c(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v8}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v8

    invoke-static {v9, v8}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    check-cast v5, LK4/c;

    if-nez v8, :cond_10

    iget-object v8, v7, LR/c;->c:LR/m;

    iget-object v8, v8, LR/m;->J:Lv0/g0;

    invoke-virtual {v8, v9}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    check-cast v6, LR/m;

    iget-object v6, v6, LR/m;->J:Lv0/g0;

    invoke-virtual {v6, v9}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    if-eqz v5, :cond_f

    invoke-interface {v5, v7}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object v6, v1, LR/k;->i:Lv0/g0;

    invoke-virtual {v6, v5}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    iget-object v1, v1, LR/k;->d:LK4/a;

    invoke-interface {v1}, LK4/a;->invoke()Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/q;

    iput-boolean v3, v4, Lkotlin/jvm/internal/q;->I:Z

    goto :goto_7

    :cond_10
    if-eqz v5, :cond_11

    invoke-interface {v5, v7}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    :goto_7
    return-object v2

    :pswitch_6
    move-object/from16 v8, p1

    check-cast v8, LN0/b;

    check-cast v7, Landroid/view/View;

    instance-of v9, v7, Lh1/Q0;

    if-eqz v9, :cond_12

    check-cast v7, Lh1/Q0;

    goto :goto_8

    :cond_12
    const/4 v7, 0x0

    :goto_8
    iget-wide v8, v8, LN0/b;->a:J

    sget v11, LI2/n;->d:I

    check-cast v6, Lv0/Y;

    invoke-interface {v6}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LN0/b;

    iget-wide v11, v6, LN0/b;->a:J

    invoke-static {v8, v9, v11, v12}, LN0/b;->h(JJ)J

    move-result-wide v8

    if-eqz v7, :cond_21

    check-cast v7, Lh1/v;

    invoke-virtual {v7}, Lh1/v;->getSemanticsOwner()Lo1/q;

    move-result-object v6

    if-eqz v6, :cond_21

    invoke-virtual {v6}, Lo1/q;->a()Lo1/o;

    move-result-object v6

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    new-instance v11, Ljava/util/IdentityHashMap;

    invoke-direct {v11}, Ljava/util/IdentityHashMap;-><init>()V

    invoke-static {v11}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v11

    const-string v12, "newSetFromMap(...)"

    invoke-static {v11, v12}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Lkotlin/jvm/internal/u;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    invoke-static {v12, v7, v11, v6}, LI2/n;->h(Lkotlin/jvm/internal/u;Ljava/util/HashMap;Ljava/util/Set;Lo1/o;)V

    iget-object v6, v6, Lo1/o;->c:Lg1/I;

    :goto_9
    invoke-virtual {v6}, Lg1/I;->u()Lg1/I;

    move-result-object v12

    if-nez v12, :cond_20

    iget-object v6, v6, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->c:Lg1/u;

    iget-object v12, v6, Lg1/u;->x0:Lg1/D0;

    iget-boolean v12, v12, LH0/p;->V:Z

    if-eqz v12, :cond_13

    goto :goto_a

    :cond_13
    const/4 v6, 0x0

    :goto_a
    if-eqz v6, :cond_14

    invoke-static {v6}, Le1/d0;->f(Le1/v;)LN0/c;

    move-result-object v6

    goto :goto_b

    :cond_14
    const/4 v6, 0x0

    :goto_b
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_c
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const-string v14, "group"

    if-eqz v13, :cond_1d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lg1/I;

    invoke-virtual {v13}, Lg1/I;->H()Z

    move-result v15

    if-eqz v15, :cond_1c

    invoke-virtual {v13}, Lg1/I;->I()Z

    move-result v15

    if-nez v15, :cond_15

    goto :goto_c

    :cond_15
    iget-object v15, v13, Lg1/I;->m0:Lg1/f0;

    iget-object v15, v15, Lg1/f0;->c:Lg1/u;

    invoke-static {v15}, Le1/d0;->f(Le1/v;)LN0/c;

    move-result-object v15

    iget v10, v15, LN0/c;->c:F

    iget v1, v15, LN0/c;->a:F

    sub-float/2addr v10, v1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v16, v10, v1

    if-lez v16, :cond_1b

    iget v3, v15, LN0/c;->d:F

    iget v0, v15, LN0/c;->b:F

    sub-float/2addr v3, v0

    cmpg-float v0, v3, v1

    if-lez v0, :cond_16

    invoke-virtual {v15, v8, v9}, LN0/c;->a(J)Z

    move-result v0

    if-nez v0, :cond_17

    :cond_16
    :goto_d
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v3, 0x1

    goto :goto_c

    :cond_17
    if-eqz v6, :cond_18

    iget v0, v6, LN0/c;->c:F

    iget v1, v6, LN0/c;->a:F

    sub-float/2addr v0, v1

    const v1, 0x3f7d70a4    # 0.99f

    mul-float/2addr v0, v1

    cmpl-float v0, v10, v0

    if-ltz v0, :cond_18

    iget v0, v6, LN0/c;->d:F

    iget v10, v6, LN0/c;->b:F

    sub-float/2addr v0, v10

    mul-float/2addr v0, v1

    cmpl-float v0, v3, v0

    if-gez v0, :cond_16

    :cond_18
    invoke-virtual {v13}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    const/4 v1, 0x0

    :goto_e
    if-eqz v0, :cond_19

    const/4 v3, 0x1

    add-int/2addr v1, v3

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    goto :goto_e

    :cond_19
    new-instance v0, LI2/m;

    iget v3, v13, Lg1/I;->J:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_1a

    goto :goto_f

    :cond_1a
    move-object v14, v3

    :goto_f
    invoke-direct {v0, v15, v14, v1}, LI2/m;-><init>(LN0/c;Ljava/lang/String;I)V

    invoke-virtual {v12, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1b
    move-object/from16 v0, p0

    const/4 v1, 0x0

    goto/16 :goto_c

    :cond_1c
    move-object/from16 v0, p0

    goto/16 :goto_c

    :cond_1d
    new-instance v0, LE0/g;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, LE0/g;-><init>(I)V

    new-instance v1, LE0/g;

    const/4 v3, 0x5

    invoke-direct {v1, v3}, LE0/g;-><init>(I)V

    const/4 v3, 0x2

    new-array v3, v3, [LK4/c;

    const/4 v6, 0x0

    aput-object v0, v3, v6

    const/4 v0, 0x1

    aput-object v1, v3, v0

    invoke-static {v3}, LO3/l;->a([LK4/c;)LA4/a;

    move-result-object v0

    invoke-static {v12, v0}, Ly4/l;->I(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1e
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, LI2/m;

    invoke-static {v1}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, LI2/c;

    if-eqz v6, :cond_1f

    iget-object v7, v3, LI2/m;->a:LN0/c;

    iget-object v8, v6, LI2/c;->a:LN0/c;

    invoke-virtual {v8, v7}, LN0/c;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1f

    iget-object v6, v6, LI2/c;->b:Ljava/lang/String;

    invoke-virtual {v6, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1e

    iget-object v6, v3, LI2/m;->b:Ljava/lang/String;

    invoke-virtual {v6, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1e

    invoke-static {v1}, LP3/v5;->c(Ljava/util/List;)I

    move-result v7

    new-instance v8, LI2/c;

    iget-object v3, v3, LI2/m;->a:LN0/c;

    invoke-direct {v8, v3, v6}, LI2/c;-><init>(LN0/c;Ljava/lang/String;)V

    invoke-virtual {v1, v7, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_10

    :cond_1f
    new-instance v6, LI2/c;

    iget-object v7, v3, LI2/m;->a:LN0/c;

    iget-object v3, v3, LI2/m;->b:Ljava/lang/String;

    invoke-direct {v6, v7, v3}, LI2/c;-><init>(LN0/c;Ljava/lang/String;)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_20
    move-object/from16 v0, p0

    move-object v6, v12

    goto/16 :goto_9

    :cond_21
    sget-object v1, Ly4/s;->I:Ly4/s;

    :cond_22
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_23

    goto :goto_13

    :cond_23
    new-instance v0, LI2/b;

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1}, LI2/b;-><init>(ILjava/util/List;)V

    check-cast v5, Lv0/Y;

    invoke-interface {v5}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    check-cast v4, Lv0/Y;

    if-eqz v1, :cond_25

    invoke-interface {v4}, Lv0/T0;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI2/b;

    if-eqz v1, :cond_24

    goto :goto_12

    :cond_24
    :goto_11
    invoke-interface {v4, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    goto :goto_13

    :cond_25
    :goto_12
    invoke-interface {v5, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    goto :goto_11

    :goto_13
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
