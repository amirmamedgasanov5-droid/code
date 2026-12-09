.class public abstract Ls3/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lk/t;

.field public final d:Ls3/b;

.field public final e:Lt3/a;

.field public final f:Landroid/os/Looper;

.field public final g:I

.field public final h:Lt3/r;

.field public final i:Lg4/a;

.field public final j:Lt3/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/credentials/playservices/HiddenActivity;Lk/t;Ls3/b;Ls3/e;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "Null context is not permitted."

    invoke-static {p1, v0}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Api must not be null."

    invoke-static {p3, v0}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead."

    invoke-static {p5, v0}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "The provided context did not have an application context."

    invoke-static {v0, v1}, Lu3/s;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Ls3/f;->a:Landroid/content/Context;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    invoke-static {p1}, LV1/T;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Ls3/f;->b:Ljava/lang/String;

    iput-object p3, p0, Ls3/f;->c:Lk/t;

    iput-object p4, p0, Ls3/f;->d:Ls3/b;

    iget-object v1, p5, Ls3/e;->b:Landroid/os/Looper;

    iput-object v1, p0, Ls3/f;->f:Landroid/os/Looper;

    new-instance v1, Lt3/a;

    invoke-direct {v1, p3, p4, p1}, Lt3/a;-><init>(Lk/t;Ls3/b;Ljava/lang/String;)V

    iput-object v1, p0, Ls3/f;->e:Lt3/a;

    new-instance p1, Lt3/r;

    invoke-direct {p1, p0}, Lt3/r;-><init>(Ls3/f;)V

    iput-object p1, p0, Ls3/f;->h:Lt3/r;

    invoke-static {v0}, Lt3/d;->g(Landroid/content/Context;)Lt3/d;

    move-result-object p1

    iput-object p1, p0, Ls3/f;->j:Lt3/d;

    iget-object p3, p1, Lt3/d;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result p3

    iput p3, p0, Ls3/f;->g:I

    iget-object p3, p5, Ls3/e;->a:Lg4/a;

    iput-object p3, p0, Ls3/f;->i:Lg4/a;

    if-eqz p2, :cond_6

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p4

    if-ne p3, p4, :cond_6

    const-string p3, "LifecycleFragmentImpl"

    sget-object p4, Lt3/E;->L:Ljava/util/WeakHashMap;

    invoke-virtual {p4, p2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/lang/ref/WeakReference;

    if-eqz p5, :cond_1

    invoke-virtual {p5}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lt3/E;

    if-nez p5, :cond_4

    :cond_1
    :try_start_0
    invoke-virtual {p2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p5

    invoke-virtual {p5, p3}, Landroid/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/app/Fragment;

    move-result-object p5

    check-cast p5, Lt3/E;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p5, :cond_2

    invoke-virtual {p5}, Landroid/app/Fragment;->isRemoving()Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    new-instance p5, Lt3/E;

    invoke-direct {p5}, Lt3/E;-><init>()V

    invoke-virtual {p2}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v0

    invoke-virtual {v0, p5, p3}, Landroid/app/FragmentTransaction;->add(Landroid/app/Fragment;Ljava/lang/String;)Landroid/app/FragmentTransaction;

    move-result-object p3

    invoke-virtual {p3}, Landroid/app/FragmentTransaction;->commitAllowingStateLoss()I

    :cond_3
    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p4, p2, p3}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-interface {p5}, Lt3/g;->e()Lcom/google/android/gms/common/api/internal/LifecycleCallback;

    move-result-object p2

    check-cast p2, Lt3/n;

    if-nez p2, :cond_5

    new-instance p2, Lt3/n;

    sget-object p3, Lr3/d;->c:Ljava/lang/Object;

    invoke-direct {p2, p5, p1}, Lt3/n;-><init>(Lt3/g;Lt3/d;)V

    :cond_5
    iget-object p3, p2, Lt3/n;->N:LO/g;

    invoke-virtual {p3, v1}, LO/g;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, p2}, Lt3/d;->b(Lt3/n;)V

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/IllegalStateException;

    const-string p3, "Fragment with tag LifecycleFragmentImpl is not a LifecycleFragmentImpl"

    invoke-direct {p2, p3, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :cond_6
    :goto_1
    iget-object p1, p1, Lt3/d;->n:LK3/d;

    const/4 p2, 0x7

    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method


# virtual methods
.method public final a()LB/d;
    .locals 4

    new-instance v0, LB/d;

    const/16 v1, 0x18

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LB/d;-><init>(CI)V

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v1

    iget-object v2, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LO/g;

    if-nez v2, :cond_0

    new-instance v2, LO/g;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, LO/g;-><init>(I)V

    iput-object v2, v0, LB/d;->J:Ljava/lang/Object;

    :cond_0
    iget-object v2, v0, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LO/g;

    invoke-virtual {v2, v1}, LO/g;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p0, Ls3/f;->a:Landroid/content/Context;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, LB/d;->L:Ljava/lang/Object;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, LB/d;->K:Ljava/lang/Object;

    return-object v0
.end method

.method public final b(ILt3/l;)LT3/j;
    .locals 13

    new-instance v0, LT3/e;

    invoke-direct {v0}, LT3/e;-><init>()V

    iget-object v9, p0, Ls3/f;->j:Lt3/d;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v3, p2, Lt3/l;->c:I

    if-eqz v3, :cond_6

    iget-object v4, p0, Ls3/f;->e:Lt3/a;

    invoke-virtual {v9}, Lt3/d;->c()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lu3/h;->b()Lu3/h;

    move-result-object v1

    iget-object v1, v1, Lu3/h;->a:Ljava/lang/Object;

    check-cast v1, Lu3/i;

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    iget-boolean v5, v1, Lu3/i;->J:Z

    if-eqz v5, :cond_2

    iget-object v5, v9, Lt3/d;->j:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lt3/p;

    if-eqz v5, :cond_1

    iget-object v6, v5, Lt3/p;->b:Ls3/c;

    instance-of v7, v6, Lcom/google/android/gms/common/internal/a;

    if-eqz v7, :cond_2

    check-cast v6, Lcom/google/android/gms/common/internal/a;

    iget-object v7, v6, Lcom/google/android/gms/common/internal/a;->u:Lu3/y;

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Lcom/google/android/gms/common/internal/a;->a()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-static {v5, v6, v3}, Lt3/u;->a(Lt3/p;Lcom/google/android/gms/common/internal/a;I)Lu3/c;

    move-result-object v1

    if-eqz v1, :cond_2

    iget v6, v5, Lt3/p;->l:I

    add-int/2addr v6, v2

    iput v6, v5, Lt3/p;->l:I

    iget-boolean v2, v1, Lu3/c;->K:Z

    goto :goto_1

    :cond_1
    iget-boolean v2, v1, Lu3/i;->K:Z

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x0

    goto :goto_4

    :cond_3
    :goto_1
    new-instance v10, Lt3/u;

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    goto :goto_2

    :cond_4
    move-wide v7, v5

    :goto_2
    if-eqz v2, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    move-wide v11, v1

    goto :goto_3

    :cond_5
    move-wide v11, v5

    :goto_3
    move-object v1, v10

    move-object v2, v9

    move-wide v5, v7

    move-wide v7, v11

    invoke-direct/range {v1 .. v8}, Lt3/u;-><init>(Lt3/d;ILt3/a;JJ)V

    :goto_4
    if-eqz v1, :cond_6

    iget-object v2, v0, LT3/e;->a:LT3/j;

    iget-object v3, v9, Lt3/d;->n:LK3/d;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, LT3/i;

    invoke-direct {v4, v3}, LT3/i;-><init>(LK3/d;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, LT3/g;

    invoke-direct {v3, v4, v1}, LT3/g;-><init>(Ljava/util/concurrent/Executor;LT3/b;)V

    iget-object v1, v2, LT3/j;->b:LT3/h;

    invoke-virtual {v1, v3}, LT3/h;->s(LT3/g;)V

    invoke-virtual {v2}, LT3/j;->k()V

    :cond_6
    new-instance v1, Lt3/A;

    iget-object v2, p0, Ls3/f;->i:Lg4/a;

    invoke-direct {v1, p1, p2, v0, v2}, Lt3/A;-><init>(ILt3/l;LT3/e;Lg4/a;)V

    iget-object p1, v9, Lt3/d;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance p2, Lt3/w;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    invoke-direct {p2, v1, p1, p0}, Lt3/w;-><init>(Lt3/C;ILs3/f;)V

    iget-object p1, v9, Lt3/d;->n:LK3/d;

    const/4 v1, 0x4

    invoke-virtual {p1, v1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    iget-object p1, v0, LT3/e;->a:LT3/j;

    return-object p1
.end method
