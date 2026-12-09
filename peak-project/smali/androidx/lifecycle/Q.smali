.class public abstract Landroidx/lifecycle/Q;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lj4/a;

.field public static final b:LN3/v;

.field public static final c:Lg4/a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lj4/a;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lj4/a;-><init>(I)V

    sput-object v0, Landroidx/lifecycle/Q;->a:Lj4/a;

    new-instance v0, LN3/v;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, LN3/v;-><init>(I)V

    sput-object v0, Landroidx/lifecycle/Q;->b:LN3/v;

    new-instance v0, Lg4/a;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lg4/a;-><init>(I)V

    sput-object v0, Landroidx/lifecycle/Q;->c:Lg4/a;

    return-void
.end method

.method public static final a(Landroidx/lifecycle/W;Lo0/p;Landroidx/lifecycle/w;)V
    .locals 2

    const-string v0, "registry"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "androidx.lifecycle.savedstate.vm.tag"

    iget-object p0, p0, Landroidx/lifecycle/W;->a:Lu2/c;

    if-eqz p0, :cond_0

    iget-object v1, p0, Lu2/c;->a:Lu2/b;

    monitor-enter v1

    :try_start_0
    iget-object p0, p0, Lu2/c;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/AutoCloseable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v1

    throw p0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    check-cast p0, Landroidx/lifecycle/O;

    if-eqz p0, :cond_1

    iget-boolean v0, p0, Landroidx/lifecycle/O;->K:Z

    if-nez v0, :cond_1

    invoke-virtual {p0, p2, p1}, Landroidx/lifecycle/O;->c(Landroidx/lifecycle/w;Lo0/p;)V

    invoke-static {p2, p1}, Landroidx/lifecycle/Q;->i(Landroidx/lifecycle/w;Lo0/p;)V

    :cond_1
    return-void
.end method

.method public static final b(Lo0/p;Landroidx/lifecycle/w;Ljava/lang/String;Landroid/os/Bundle;)Landroidx/lifecycle/O;
    .locals 4

    const-string v0, "registry"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycle"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lo0/p;->k(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p3, v0

    :goto_0
    if-nez p3, :cond_1

    new-instance p3, Landroidx/lifecycle/N;

    invoke-direct {p3}, Landroidx/lifecycle/N;-><init>()V

    goto :goto_2

    :cond_1
    const-class v0, Landroidx/lifecycle/N;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    invoke-virtual {p3}, Landroid/os/BaseBundle;->size()I

    move-result v0

    new-instance v1, Lz4/e;

    invoke-direct {v1, v0}, Lz4/e;-><init>(I)V

    invoke-virtual {p3}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p3, v2}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lz4/e;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    invoke-static {v1}, Ly4/y;->a(Lz4/e;)Lz4/e;

    move-result-object p3

    new-instance v0, Landroidx/lifecycle/N;

    invoke-direct {v0, p3}, Landroidx/lifecycle/N;-><init>(Lz4/e;)V

    move-object p3, v0

    :goto_2
    new-instance v0, Landroidx/lifecycle/O;

    invoke-direct {v0, p2, p3}, Landroidx/lifecycle/O;-><init>(Ljava/lang/String;Landroidx/lifecycle/N;)V

    invoke-virtual {v0, p1, p0}, Landroidx/lifecycle/O;->c(Landroidx/lifecycle/w;Lo0/p;)V

    invoke-static {p1, p0}, Landroidx/lifecycle/Q;->i(Landroidx/lifecycle/w;Lo0/p;)V

    return-object v0
.end method

.method public static final c(Ls2/c;)Landroidx/lifecycle/N;
    .locals 7

    sget-object v0, Landroidx/lifecycle/Q;->a:Lj4/a;

    iget-object p0, p0, Ls2/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LA2/f;

    if-eqz v0, :cond_c

    sget-object v1, Landroidx/lifecycle/Q;->b:LN3/v;

    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/d0;

    if-eqz v1, :cond_b

    sget-object v2, Landroidx/lifecycle/Q;->c:Lg4/a;

    invoke-virtual {p0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Bundle;

    sget-object v3, Landroidx/lifecycle/b0;->b:LN3/v;

    invoke-virtual {p0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_a

    invoke-interface {v0}, LA2/f;->d()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->q()LA2/d;

    move-result-object v0

    instance-of v3, v0, Landroidx/lifecycle/S;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    check-cast v0, Landroidx/lifecycle/S;

    goto :goto_0

    :cond_0
    move-object v0, v4

    :goto_0
    if-eqz v0, :cond_9

    invoke-static {v1}, Landroidx/lifecycle/Q;->g(Landroidx/lifecycle/d0;)Landroidx/lifecycle/T;

    move-result-object v1

    iget-object v1, v1, Landroidx/lifecycle/T;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/N;

    if-nez v3, :cond_8

    invoke-virtual {v0}, Landroidx/lifecycle/S;->b()V

    iget-object v3, v0, Landroidx/lifecycle/S;->c:Landroid/os/Bundle;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3, p0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v3, p0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    if-nez v5, :cond_3

    const/4 v5, 0x0

    new-array v6, v5, [Lx4/f;

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Lx4/f;

    invoke-static {v5}, LO3/A3;->a([Lx4/f;)Landroid/os/Bundle;

    move-result-object v5

    :cond_3
    invoke-virtual {v3, p0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    iput-object v4, v0, Landroidx/lifecycle/S;->c:Landroid/os/Bundle;

    :cond_4
    move-object v4, v5

    :goto_1
    if-nez v4, :cond_5

    goto :goto_2

    :cond_5
    move-object v2, v4

    :goto_2
    if-nez v2, :cond_6

    new-instance v0, Landroidx/lifecycle/N;

    invoke-direct {v0}, Landroidx/lifecycle/N;-><init>()V

    move-object v3, v0

    goto :goto_4

    :cond_6
    const-class v0, Landroidx/lifecycle/N;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    invoke-virtual {v2}, Landroid/os/BaseBundle;->size()I

    move-result v0

    new-instance v3, Lz4/e;

    invoke-direct {v3, v0}, Lz4/e;-><init>(I)V

    invoke-virtual {v2}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lz4/e;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_7
    invoke-static {v3}, Ly4/y;->a(Lz4/e;)Lz4/e;

    move-result-object v0

    new-instance v2, Landroidx/lifecycle/N;

    invoke-direct {v2, v0}, Landroidx/lifecycle/N;-><init>(Lz4/e;)V

    move-object v3, v2

    :goto_4
    invoke-interface {v1, p0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    return-object v3

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "enableSavedStateHandles() wasn\'t called prior to createSavedStateHandle() call"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `VIEW_MODEL_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_b
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `VIEW_MODEL_STORE_OWNER_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "CreationExtras must have a value by `SAVED_STATE_REGISTRY_OWNER_KEY`"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final d(LA2/f;)V
    .locals 3

    invoke-interface {p0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object v0

    iget-object v0, v0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v1, Landroidx/lifecycle/p;->J:Landroidx/lifecycle/p;

    if-eq v0, v1, :cond_1

    sget-object v1, Landroidx/lifecycle/p;->K:Landroidx/lifecycle/p;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Failed requirement."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-interface {p0}, LA2/f;->d()Lo0/p;

    move-result-object v0

    invoke-virtual {v0}, Lo0/p;->q()LA2/d;

    move-result-object v0

    if-nez v0, :cond_2

    new-instance v0, Landroidx/lifecycle/S;

    invoke-interface {p0}, LA2/f;->d()Lo0/p;

    move-result-object v1

    move-object v2, p0

    check-cast v2, Landroidx/lifecycle/d0;

    invoke-direct {v0, v1, v2}, Landroidx/lifecycle/S;-><init>(Lo0/p;Landroidx/lifecycle/d0;)V

    invoke-interface {p0}, LA2/f;->d()Lo0/p;

    move-result-object v1

    const-string v2, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    invoke-virtual {v1, v2, v0}, Lo0/p;->u(Ljava/lang/String;LA2/d;)V

    invoke-interface {p0}, Landroidx/lifecycle/u;->i()Landroidx/lifecycle/w;

    move-result-object p0

    new-instance v1, Landroidx/lifecycle/e;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Landroidx/lifecycle/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p0, v1}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    :cond_2
    return-void
.end method

.method public static final e(Landroid/view/View;)Landroidx/lifecycle/u;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    const v1, 0x7f0900c8

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroidx/lifecycle/u;

    if-eqz v2, :cond_0

    check-cast v1, Landroidx/lifecycle/u;

    goto :goto_1

    :cond_0
    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    invoke-static {p0}, LO3/k4;->a(Landroid/view/View;)Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object p0, v0

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static final f(Landroid/view/View;)Landroidx/lifecycle/d0;
    .locals 3

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    const v1, 0x7f0900cb

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroidx/lifecycle/d0;

    if-eqz v2, :cond_0

    check-cast v1, Landroidx/lifecycle/d0;

    goto :goto_1

    :cond_0
    move-object v1, v0

    :goto_1
    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    invoke-static {p0}, LO3/k4;->a(Landroid/view/View;)Landroid/view/ViewParent;

    move-result-object p0

    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    check-cast p0, Landroid/view/View;

    goto :goto_0

    :cond_2
    move-object p0, v0

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static final g(Landroidx/lifecycle/d0;)Landroidx/lifecycle/T;
    .locals 2

    new-instance v0, Landroidx/lifecycle/P;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x4

    invoke-static {p0, v0, v1}, Lj4/a;->b(Landroidx/lifecycle/d0;Landroidx/lifecycle/P;I)Landroidx/lifecycle/b0;

    move-result-object p0

    const-class v0, Landroidx/lifecycle/T;

    invoke-static {v0}, Lkotlin/jvm/internal/v;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v0

    iget-object p0, p0, Landroidx/lifecycle/b0;->a:Ljava/lang/Object;

    check-cast p0, LI0/a;

    const-string v1, "androidx.lifecycle.internal.SavedStateHandlesVM"

    invoke-virtual {p0, v0, v1}, LI0/a;->q(Lkotlin/jvm/internal/e;Ljava/lang/String;)Landroidx/lifecycle/W;

    move-result-object p0

    check-cast p0, Landroidx/lifecycle/T;

    return-object p0
.end method

.method public static final h(Landroid/view/View;Landroidx/lifecycle/u;)V
    .locals 1

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0900c8

    invoke-virtual {p0, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    return-void
.end method

.method public static i(Landroidx/lifecycle/w;Lo0/p;)V
    .locals 2

    iget-object v0, p0, Landroidx/lifecycle/w;->c:Landroidx/lifecycle/p;

    sget-object v1, Landroidx/lifecycle/p;->J:Landroidx/lifecycle/p;

    if-eq v0, v1, :cond_1

    sget-object v1, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Landroidx/lifecycle/h;

    invoke-direct {v0, p0, p1}, Landroidx/lifecycle/h;-><init>(Landroidx/lifecycle/w;Lo0/p;)V

    invoke-virtual {p0, v0}, Landroidx/lifecycle/w;->a(Landroidx/lifecycle/t;)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p1}, Lo0/p;->v()V

    :goto_1
    return-void
.end method
