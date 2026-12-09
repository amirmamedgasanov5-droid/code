.class public final LG1/e;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# instance fields
.field public final synthetic I:I

.field public final synthetic J:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LG1/e;->I:I

    iput-object p2, p0, LG1/e;->J:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lx2/M;Lx2/F;)V
    .locals 0

    const/16 p2, 0x1b

    iput p2, p0, LG1/e;->I:I

    .line 2
    iput-object p1, p0, LG1/e;->J:Ljava/lang/Object;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    sget-object v0, Lg1/F0;->I:Lg1/F0;

    const-string v1, "(this)"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    sget-object v5, Lx4/n;->a:Lx4/n;

    iget-object v6, p0, LG1/e;->J:Ljava/lang/Object;

    iget v7, p0, LG1/e;->I:I

    packed-switch v7, :pswitch_data_0

    check-cast p1, Landroid/os/Bundle;

    check-cast v6, Landroid/content/Context;

    invoke-static {v6}, LP3/q5;->a(Landroid/content/Context;)Lx2/C;

    move-result-object v0

    if-nez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v1, v0, Lx2/C;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "android-support-nav:controller:navigatorState"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, v0, Lx2/C;->d:Landroid/os/Bundle;

    const-string v1, "android-support-nav:controller:backStack"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v1

    iput-object v1, v0, Lx2/C;->e:[Landroid/os/Parcelable;

    iget-object v1, v0, Lx2/C;->n:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    const-string v2, "android-support-nav:controller:backStackDestIds"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object v2

    const-string v5, "android-support-nav:controller:backStackIds"

    invoke-virtual {p1, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    if-eqz v2, :cond_1

    if-eqz v5, :cond_1

    array-length v6, v2

    move v7, v3

    :goto_0
    if-ge v3, v6, :cond_1

    aget v8, v2, v3

    add-int/lit8 v9, v7, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    iget-object v10, v0, Lx2/C;->m:Ljava/util/LinkedHashMap;

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v10, v8, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/2addr v3, v4

    move v7, v9

    goto :goto_0

    :cond_1
    const-string v2, "android-support-nav:controller:backStackStates"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_6

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "android-support-nav:controller:backStackStates:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getParcelableArray(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v4

    if-eqz v4, :cond_2

    const-string v5, "id"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/k;->f(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v5, Ly4/j;

    array-length v6, v4

    invoke-direct {v5}, Ly4/f;-><init>()V

    if-nez v6, :cond_3

    sget-object v6, Ly4/j;->L:[Ljava/lang/Object;

    goto :goto_2

    :cond_3
    if-lez v6, :cond_5

    new-array v6, v6, [Ljava/lang/Object;

    :goto_2
    iput-object v6, v5, Ly4/j;->J:[Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->j([Ljava/lang/Object;)LO/Y;

    move-result-object v4

    :goto_3
    invoke-virtual {v4}, LO/Y;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v4}, LO/Y;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/Parcelable;

    const-string v7, "null cannot be cast to non-null type androidx.navigation.NavBackStackEntryState"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lx2/l;

    invoke-virtual {v5, v6}, Ly4/j;->addLast(Ljava/lang/Object;)V

    goto :goto_3

    :cond_4
    invoke-interface {v1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Illegal Capacity: "

    invoke-static {v6, v0}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    const-string v1, "android-support-nav:controller:deepLinkHandled"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, v0, Lx2/C;->f:Z

    :goto_4
    return-object v0

    :pswitch_0
    check-cast p1, Lx2/k;

    const-string v0, "backStackEntry"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p1, Lx2/k;->J:Lx2/w;

    if-eqz v0, :cond_7

    goto :goto_5

    :cond_7
    move-object v0, v2

    :goto_5
    if-nez v0, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual {p1}, Lx2/k;->b()Landroid/os/Bundle;

    check-cast v6, Lx2/M;

    invoke-virtual {v6, v0}, Lx2/M;->c(Lx2/w;)Lx2/w;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {v1, v0}, Lx2/w;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    move-object v2, p1

    goto :goto_6

    :cond_a
    invoke-virtual {v6}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {p1}, Lx2/k;->b()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v1, p1}, Lx2/w;->b(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    iget-object v0, v0, Lx2/m;->h:Lx2/C;

    invoke-virtual {v0}, Lx2/C;->h()Landroidx/lifecycle/p;

    move-result-object v2

    iget-object v3, v0, Lx2/C;->p:Lx2/p;

    iget-object v0, v0, Lx2/C;->a:Landroid/content/Context;

    invoke-static {v0, v1, p1, v2, v3}, Lg4/a;->p(Landroid/content/Context;Lx2/w;Landroid/os/Bundle;Landroidx/lifecycle/p;Lx2/p;)Lx2/k;

    move-result-object v2

    :goto_6
    return-object v2

    :pswitch_1
    check-cast p1, Ljava/util/List;

    check-cast v6, Lb0/T;

    invoke-virtual {v6}, Lb0/T;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_2
    check-cast p1, Lo1/j;

    check-cast v6, Lo1/g;

    iget v0, v6, Lo1/g;->a:I

    invoke-static {p1, v0}, Lo1/v;->c(Lo1/j;I)V

    return-object v5

    :pswitch_3
    check-cast p1, Lw1/n;

    iget-object v0, p1, Lw1/n;->b:Lo0/w;

    if-eqz v0, :cond_b

    invoke-virtual {p1, v0}, Lw1/n;->a(Lo0/w;)V

    iput-object v2, p1, Lw1/n;->b:Lo0/w;

    :cond_b
    check-cast v6, Lh1/x0;

    iget-object v0, v6, Lh1/x0;->d:Lx0/b;

    iget-object v1, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    :goto_7
    if-ge v3, v0, :cond_d

    aget-object v2, v1, v3

    check-cast v2, Lg1/I0;

    invoke-static {v2, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_8

    :cond_c
    add-int/2addr v3, v4

    goto :goto_7

    :cond_d
    const/4 v3, -0x1

    :goto_8
    iget-object p1, v6, Lh1/x0;->d:Lx0/b;

    if-ltz v3, :cond_e

    invoke-virtual {p1, v3}, Lx0/b;->l(I)Ljava/lang/Object;

    :cond_e
    iget p1, p1, Lx0/b;->K:I

    if-nez p1, :cond_f

    iget-object p1, v6, Lh1/x0;->b:LH1/G;

    invoke-virtual {p1}, LH1/G;->invoke()Ljava/lang/Object;

    :cond_f
    return-object v5

    :pswitch_4
    check-cast p1, LQ0/d;

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v0

    invoke-virtual {v0}, LB/d;->j()LO0/s;

    move-result-object v0

    check-cast v6, Lh1/v0;

    iget-object v1, v6, Lh1/v0;->L:LK4/e;

    if-eqz v1, :cond_10

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object p1

    iget-object p1, p1, LB/d;->K:Ljava/lang/Object;

    check-cast p1, LR0/c;

    invoke-interface {v1, v0, p1}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-object v5

    :pswitch_5
    sget-object p1, Lh1/u0;->b:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_11

    check-cast v6, LW4/c;

    invoke-interface {v6, v5}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return-object v5

    :pswitch_6
    check-cast p1, Lv0/H;

    new-instance p1, LH1/b;

    check-cast v6, Lh1/p0;

    const/16 v0, 0xe

    invoke-direct {p1, v0, v6}, LH1/b;-><init>(ILjava/lang/Object;)V

    return-object p1

    :pswitch_7
    check-cast p1, Landroid/content/res/Configuration;

    new-instance v0, Landroid/content/res/Configuration;

    invoke-direct {v0, p1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    sget-object p1, Landroidx/compose/ui/platform/AndroidCompositionLocals_androidKt;->a:Lv0/B;

    check-cast v6, Lv0/Y;

    invoke-interface {v6, v0}, Lv0/Y;->setValue(Ljava/lang/Object;)V

    return-object v5

    :pswitch_8
    check-cast p1, Lo1/o;

    check-cast v6, Landroid/content/res/Resources;

    invoke-static {p1, v6}, Lh1/J;->d(Lo1/o;Landroid/content/res/Resources;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_9
    check-cast p1, Lo1/o;

    iget p1, p1, Lo1/o;->g:I

    check-cast v6, LO/y;

    invoke-virtual {v6, p1}, LO/m;->a(I)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_a
    check-cast p1, LH0/o;

    check-cast v6, Lx0/b;

    invoke-virtual {v6, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_b
    check-cast p1, Lg1/a;

    invoke-interface {p1}, Lg1/a;->N()Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_c

    :cond_12
    invoke-interface {p1}, Lg1/a;->c()Lg1/J;

    move-result-object v0

    iget-boolean v0, v0, Lg1/J;->b:Z

    if-eqz v0, :cond_13

    invoke-interface {p1}, Lg1/a;->H()V

    :cond_13
    invoke-interface {p1}, Lg1/a;->c()Lg1/J;

    move-result-object v0

    iget-object v0, v0, Lg1/J;->i:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    move-object v2, v6

    check-cast v2, Lg1/J;

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le1/l;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-interface {p1}, Lg1/a;->p0()Lg1/u;

    move-result-object v4

    invoke-static {v2, v3, v1, v4}, Lg1/J;->a(Lg1/J;Le1/l;ILg1/j0;)V

    goto :goto_9

    :cond_14
    invoke-interface {p1}, Lg1/a;->p0()Lg1/u;

    move-result-object p1

    iget-object p1, p1, Lg1/j0;->Y:Lg1/j0;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    :goto_a
    iget-object v0, v2, Lg1/J;->a:Le1/X;

    invoke-interface {v0}, Lg1/a;->p0()Lg1/u;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {v2, p1}, Lg1/J;->b(Lg1/j0;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le1/l;

    invoke-virtual {v2, p1, v1}, Lg1/J;->c(Lg1/j0;Le1/l;)I

    move-result v3

    invoke-static {v2, v1, v3, p1}, Lg1/J;->a(Lg1/J;Le1/l;ILg1/j0;)V

    goto :goto_b

    :cond_15
    iget-object p1, p1, Lg1/j0;->Y:Lg1/j0;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    goto :goto_a

    :cond_16
    :goto_c
    return-object v5

    :pswitch_c
    check-cast p1, Ljava/lang/Throwable;

    check-cast v6, Lc5/h;

    invoke-virtual {v6}, Lc5/h;->b()V

    return-object v5

    :pswitch_d
    check-cast p1, Ljava/lang/Throwable;

    check-cast v6, La1/F;

    iget-object v0, v6, La1/F;->K:LU4/g;

    if-eqz v0, :cond_17

    invoke-virtual {v0, p1}, LU4/g;->H(Ljava/lang/Throwable;)Z

    :cond_17
    iput-object v2, v6, La1/F;->K:LU4/g;

    return-object v5

    :pswitch_e
    check-cast p1, La1/e;

    iget-boolean p1, p1, La1/e;->Z:Z

    if-eqz p1, :cond_18

    check-cast v6, Lkotlin/jvm/internal/q;

    iput-boolean v3, v6, Lkotlin/jvm/internal/q;->I:Z

    sget-object v0, Lg1/F0;->K:Lg1/F0;

    :cond_18
    return-object v0

    :pswitch_f
    check-cast p1, LU0/B;

    check-cast v6, LU0/c;

    invoke-virtual {v6, p1}, LU0/c;->g(LU0/B;)V

    iget-object v0, v6, LU0/c;->i:Lkotlin/jvm/internal/l;

    if-eqz v0, :cond_19

    invoke-interface {v0, p1}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    return-object v5

    :pswitch_10
    check-cast p1, LQ0/d;

    check-cast v6, LR0/c;

    iget-object v0, v6, LR0/c;->l:LO0/j;

    iget-boolean v1, v6, LR0/c;->n:Z

    if-eqz v1, :cond_1a

    iget-boolean v1, v6, LR0/c;->w:Z

    if-eqz v1, :cond_1a

    if-eqz v0, :cond_1a

    invoke-interface {p1}, LQ0/d;->B0()LB/d;

    move-result-object v1

    invoke-virtual {v1}, LB/d;->s()J

    move-result-wide v2

    invoke-virtual {v1}, LB/d;->j()LO0/s;

    move-result-object v7

    invoke-interface {v7}, LO0/s;->g()V

    :try_start_0
    iget-object v7, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v7, LC/f;

    iget-object v7, v7, LC/f;->J:Ljava/lang/Object;

    check-cast v7, LB/d;

    invoke-virtual {v7}, LB/d;->j()LO0/s;

    move-result-object v7

    invoke-interface {v7, v0, v4}, LO0/s;->l(LO0/j;I)V

    invoke-virtual {v6, p1}, LR0/c;->c(LQ0/d;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    goto :goto_d

    :catchall_0
    move-exception p1

    invoke-static {v1, v2, v3}, LA/f;->v(LB/d;J)V

    throw p1

    :cond_1a
    invoke-virtual {v6, p1}, LR0/c;->c(LQ0/d;)V

    :goto_d
    return-object v5

    :pswitch_11
    check-cast p1, LO0/B;

    check-cast v6, LR/u0;

    iget-object v0, v6, LR/u0;->R:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    return-object v5

    :pswitch_12
    check-cast v6, LR/x0;

    iget-object v0, v6, LR/x0;->d:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    xor-int/2addr p1, v4

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_13
    check-cast p1, LR/q;

    iget v0, p1, LR/q;->b:F

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gez v2, :cond_1b

    move v0, v1

    :cond_1b
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v3, v0, v2

    if-lez v3, :cond_1c

    move v0, v2

    :cond_1c
    iget v3, p1, LR/q;->c:F

    const/high16 v4, -0x41000000    # -0.5f

    cmpg-float v5, v3, v4

    if-gez v5, :cond_1d

    move v3, v4

    :cond_1d
    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v7, v3, v5

    if-lez v7, :cond_1e

    move v3, v5

    :cond_1e
    iget v7, p1, LR/q;->d:F

    cmpg-float v8, v7, v4

    if-gez v8, :cond_1f

    goto :goto_e

    :cond_1f
    move v4, v7

    :goto_e
    cmpl-float v7, v4, v5

    if-lez v7, :cond_20

    goto :goto_f

    :cond_20
    move v5, v4

    :goto_f
    iget p1, p1, LR/q;->a:F

    cmpg-float v4, p1, v1

    if-gez v4, :cond_21

    goto :goto_10

    :cond_21
    move v1, p1

    :goto_10
    cmpl-float p1, v1, v2

    if-lez p1, :cond_22

    goto :goto_11

    :cond_22
    move v2, v1

    :goto_11
    sget-object p1, LP0/d;->x:LP0/l;

    invoke-static {v0, v3, v5, v2, p1}, LO0/q;->b(FFFFLP0/c;)J

    move-result-wide v0

    check-cast v6, LP0/c;

    invoke-static {v0, v1, v6}, LO0/u;->a(JLP0/c;)J

    move-result-wide v0

    new-instance p1, LO0/u;

    invoke-direct {p1, v0, v1}, LO0/u;-><init>(J)V

    return-object p1

    :pswitch_14
    invoke-static {p1, v6}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_15
    check-cast p1, LO0/B;

    check-cast v6, LO0/Q;

    iget v0, v6, LO0/Q;->W:F

    invoke-interface {p1, v0}, LO0/B;->s(F)V

    iget v0, v6, LO0/Q;->X:F

    invoke-interface {p1, v0}, LO0/B;->h(F)V

    iget v0, v6, LO0/Q;->Y:F

    invoke-interface {p1, v0}, LO0/B;->f(F)V

    iget v0, v6, LO0/Q;->Z:F

    invoke-interface {p1, v0}, LO0/B;->d(F)V

    iget v0, v6, LO0/Q;->a0:F

    invoke-interface {p1, v0}, LO0/B;->n(F)V

    iget v0, v6, LO0/Q;->b0:F

    invoke-interface {p1, v0}, LO0/B;->i(F)V

    iget v0, v6, LO0/Q;->c0:F

    invoke-interface {p1, v0}, LO0/B;->t(F)V

    iget v0, v6, LO0/Q;->d0:F

    invoke-interface {p1, v0}, LO0/B;->b(F)V

    iget v0, v6, LO0/Q;->e0:F

    invoke-interface {p1, v0}, LO0/B;->l(F)V

    iget v0, v6, LO0/Q;->f0:F

    invoke-interface {p1, v0}, LO0/B;->p(F)V

    iget-wide v0, v6, LO0/Q;->g0:J

    invoke-interface {p1, v0, v1}, LO0/B;->D(J)V

    iget-object v0, v6, LO0/Q;->h0:LO0/P;

    invoke-interface {p1, v0}, LO0/B;->R0(LO0/P;)V

    iget-boolean v0, v6, LO0/Q;->i0:Z

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    iget-object v0, v6, LO0/Q;->j0:LG0/a;

    invoke-interface {p1, v0}, LO0/B;->v(LG0/a;)V

    iget-wide v0, v6, LO0/Q;->k0:J

    invoke-interface {p1, v0, v1}, LO0/B;->o(J)V

    iget-wide v0, v6, LO0/Q;->l0:J

    invoke-interface {p1, v0, v1}, LO0/B;->e(J)V

    iget v0, v6, LO0/Q;->m0:I

    invoke-interface {p1, v0}, LO0/B;->h0(I)V

    iget v0, v6, LO0/Q;->n0:I

    invoke-interface {p1, v0}, LO0/B;->u(I)V

    iget-object v0, v6, LO0/Q;->o0:LO0/n;

    invoke-interface {p1, v0}, LO0/B;->k(LO0/n;)V

    return-object v5

    :pswitch_16
    check-cast v6, LO/M;

    if-ne p1, v6, :cond_23

    goto :goto_12

    :cond_23
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_12
    return-object v1

    :pswitch_17
    check-cast v6, LO/I;

    if-ne p1, v6, :cond_24

    goto :goto_13

    :cond_24
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_13
    return-object v1

    :pswitch_18
    check-cast v6, LO/H;

    if-ne p1, v6, :cond_25

    goto :goto_14

    :cond_25
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_14
    return-object v1

    :pswitch_19
    check-cast p1, LO0/B;

    check-cast v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;

    iget v0, v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;->a:F

    invoke-interface {p1}, LD1/c;->j()F

    move-result v1

    mul-float/2addr v1, v0

    invoke-interface {p1, v1}, LO0/B;->i(F)V

    iget-object v0, v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;->b:LO0/P;

    invoke-interface {p1, v0}, LO0/B;->R0(LO0/P;)V

    iget-boolean v0, v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;->c:Z

    invoke-interface {p1, v0}, LO0/B;->w(Z)V

    iget-wide v0, v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;->d:J

    invoke-interface {p1, v0, v1}, LO0/B;->o(J)V

    iget-wide v0, v6, Landroidx/compose/ui/draw/ShadowGraphicsLayerElement;->e:J

    invoke-interface {p1, v0, v1}, LO0/B;->e(J)V

    return-object v5

    :pswitch_1a
    check-cast p1, LK0/e;

    iget-object v1, p1, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_26

    sget-object v0, Lg1/F0;->J:Lg1/F0;

    goto :goto_16

    :cond_26
    iget-object v1, p1, LK0/e;->Y:LK0/e;

    if-eqz v1, :cond_28

    check-cast v6, Lh4/c;

    new-instance v3, LG1/e;

    invoke-direct {v3, v4, v6}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, v1}, LG1/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v0, :cond_27

    goto :goto_15

    :cond_27
    invoke-static {v1, v3}, Lg1/f;->D(Lg1/G0;LK4/c;)V

    :cond_28
    :goto_15
    iput-object v2, p1, LK0/e;->Y:LK0/e;

    iput-object v2, p1, LK0/e;->X:LK0/e;

    :goto_16
    return-object v0

    :pswitch_1b
    check-cast p1, LD1/c;

    check-cast v6, Lg1/I;

    invoke-virtual {v6, p1}, Lg1/I;->b0(LD1/c;)V

    return-object v5

    :pswitch_data_0
    .packed-switch 0x0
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
