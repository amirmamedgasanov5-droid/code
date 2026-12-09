.class public final Lt3/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls3/g;
.implements Ls3/h;


# instance fields
.field public final a:Ljava/util/LinkedList;

.field public final b:Ls3/c;

.field public final c:Lt3/a;

.field public final d:Lk/t;

.field public final e:Ljava/util/HashSet;

.field public final f:Ljava/util/HashMap;

.field public final g:I

.field public final h:Lt3/y;

.field public i:Z

.field public final j:Ljava/util/ArrayList;

.field public k:Lr3/a;

.field public l:I

.field public final synthetic m:Lt3/d;


# direct methods
.method public constructor <init>(Lt3/d;Ls3/f;)V
    .locals 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/p;->m:Lt3/d;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lt3/p;->a:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lt3/p;->e:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lt3/p;->f:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lt3/p;->j:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lt3/p;->k:Lr3/a;

    const/4 v1, 0x0

    iput v1, p0, Lt3/p;->l:I

    iget-object v1, p1, Lt3/d;->n:LK3/d;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {p2}, Ls3/f;->a()LB/d;

    move-result-object v1

    new-instance v5, LP3/j5;

    iget-object v2, v1, LB/d;->J:Ljava/lang/Object;

    check-cast v2, LO/g;

    iget-object v3, v1, LB/d;->K:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-object v1, v1, LB/d;->L:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-direct {v5, v2, v3, v1}, LP3/j5;-><init>(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p2, Ls3/f;->c:Lk/t;

    iget-object v1, v1, Lk/t;->J:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, LJ3/b;

    invoke-static {v2}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-object v6, p2, Ls3/f;->d:Ls3/b;

    iget-object v3, p2, Ls3/f;->a:Landroid/content/Context;

    move-object v7, p0

    move-object v8, p0

    invoke-virtual/range {v2 .. v8}, LJ3/b;->a(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Ljava/lang/Object;Ls3/g;Ls3/h;)Ls3/c;

    move-result-object v1

    iget-object v2, p2, Ls3/f;->b:Ljava/lang/String;

    if-eqz v2, :cond_0

    instance-of v3, v1, Lcom/google/android/gms/common/internal/a;

    if-eqz v3, :cond_0

    move-object v3, v1

    check-cast v3, Lcom/google/android/gms/common/internal/a;

    iput-object v2, v3, Lcom/google/android/gms/common/internal/a;->r:Ljava/lang/String;

    :cond_0
    if-eqz v2, :cond_2

    instance-of v2, v1, Lt3/i;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {v1}, LA/f;->y(Ljava/lang/Object;)V

    throw v0

    :cond_2
    :goto_0
    iput-object v1, p0, Lt3/p;->b:Ls3/c;

    iget-object v2, p2, Ls3/f;->e:Lt3/a;

    iput-object v2, p0, Lt3/p;->c:Lt3/a;

    new-instance v2, Lk/t;

    const/16 v3, 0x11

    invoke-direct {v2, v3}, Lk/t;-><init>(I)V

    iput-object v2, p0, Lt3/p;->d:Lk/t;

    iget v2, p2, Ls3/f;->g:I

    iput v2, p0, Lt3/p;->g:I

    invoke-interface {v1}, Ls3/c;->l()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v0, p1, Lt3/d;->e:Landroid/content/Context;

    iget-object p1, p1, Lt3/d;->n:LK3/d;

    new-instance v1, Lt3/y;

    invoke-virtual {p2}, Ls3/f;->a()LB/d;

    move-result-object p2

    new-instance v2, LP3/j5;

    iget-object v3, p2, LB/d;->J:Ljava/lang/Object;

    check-cast v3, LO/g;

    iget-object v4, p2, LB/d;->K:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iget-object p2, p2, LB/d;->L:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    invoke-direct {v2, v3, v4, p2}, LP3/j5;-><init>(Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v0, p1, v2}, Lt3/y;-><init>(Landroid/content/Context;LK3/d;LP3/j5;)V

    iput-object v1, p0, Lt3/p;->h:Lt3/y;

    return-void

    :cond_3
    iput-object v0, p0, Lt3/p;->h:Lt3/y;

    return-void
.end method


# virtual methods
.method public final a(Lr3/a;)V
    .locals 3

    iget-object v0, p0, Lt3/p;->e:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    sget-object v0, Lr3/a;->M:Lr3/a;

    invoke-static {p1, v0}, Lu3/s;->i(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {p1}, Ls3/c;->d()V

    :cond_0
    const/4 p1, 0x0

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :cond_2
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    return-void
.end method

.method public final b(Lcom/google/android/gms/common/api/Status;)V
    .locals 2

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lt3/p;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/RuntimeException;Z)V

    return-void
.end method

.method public final c(Lr3/a;)V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    return-void
.end method

.method public final d(Lcom/google/android/gms/common/api/Status;Ljava/lang/RuntimeException;Z)V
    .locals 4

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    move v2, v1

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    if-eqz p2, :cond_1

    move v0, v1

    :cond_1
    if-eq v2, v0, :cond_6

    iget-object v0, p0, Lt3/p;->a:Ljava/util/LinkedList;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt3/C;

    if-eqz p3, :cond_3

    iget v2, v1, Lt3/C;->a:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    :cond_3
    if-eqz p1, :cond_4

    invoke-virtual {v1, p1}, Lt3/C;->a(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_2

    :cond_4
    invoke-virtual {v1, p2}, Lt3/C;->b(Ljava/lang/RuntimeException;)V

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    :cond_5
    return-void

    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Status XOR exception should be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e(I)V
    .locals 3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iget-object v2, v1, Lt3/d;->n:LK3/d;

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v0, v2, :cond_0

    invoke-virtual {p0, p1}, Lt3/p;->i(I)V

    return-void

    :cond_0
    iget-object v0, v1, Lt3/d;->n:LK3/d;

    new-instance v1, LR1/a;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2, p0}, LR1/a;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final f()V
    .locals 3

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iget-object v2, v1, Lt3/d;->n:LK3/d;

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v0, v2, :cond_0

    invoke-virtual {p0}, Lt3/p;->h()V

    return-void

    :cond_0
    iget-object v0, v1, Lt3/d;->n:LK3/d;

    new-instance v1, LB/c;

    const/16 v2, 0xc

    invoke-direct {v1, v2, p0}, LB/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final g()V
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lt3/p;->a:Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lt3/C;

    iget-object v5, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v5}, Ls3/c;->c()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v4}, Lt3/p;->k(Lt3/C;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public final h()V
    .locals 5

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    invoke-static {v1}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lt3/p;->k:Lr3/a;

    sget-object v2, Lr3/a;->M:Lr3/a;

    invoke-virtual {p0, v2}, Lt3/p;->a(Lr3/a;)V

    iget-boolean v2, p0, Lt3/p;->i:Z

    if-eqz v2, :cond_0

    iget-object v2, v0, Lt3/d;->n:LK3/d;

    const/16 v3, 0xb

    iget-object v4, p0, Lt3/p;->c:Lt3/a;

    invoke-virtual {v2, v3, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    const/16 v2, 0x9

    invoke-virtual {v0, v2, v4}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lt3/p;->i:Z

    :cond_0
    iget-object v0, p0, Lt3/p;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0}, Lt3/p;->g()V

    invoke-virtual {p0}, Lt3/p;->j()V

    return-void

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/x;

    throw v1
.end method

.method public final i(I)V
    .locals 7

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    invoke-static {v1}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 v1, 0x0

    iput-object v1, p0, Lt3/p;->k:Lr3/a;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lt3/p;->i:Z

    iget-object v3, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v3}, Ls3/c;->g()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lt3/p;->d:Lk/t;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "The connection to Google Play services was lost"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ne p1, v2, :cond_0

    const-string p1, " due to service disconnection."

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 v6, 0x3

    if-ne p1, v6, :cond_1

    const-string p1, " due to dead object exception."

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    :goto_0
    if-eqz v3, :cond_2

    const-string p1, " Last reason for disconnect: "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Lcom/google/android/gms/common/api/Status;

    const/16 v5, 0x14

    invoke-direct {v3, v5, p1, v1, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lr3/a;)V

    invoke-virtual {v4, v2, v3}, Lk/t;->X(ZLcom/google/android/gms/common/api/Status;)V

    iget-object p1, v0, Lt3/d;->n:LK3/d;

    const/16 v1, 0x9

    iget-object v2, p0, Lt3/p;->c:Lt3/a;

    invoke-static {p1, v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/16 v3, 0x1388

    invoke-virtual {p1, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object p1, v0, Lt3/d;->n:LK3/d;

    const/16 v1, 0xb

    invoke-static {p1, v1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    const-wide/32 v2, 0x1d4c0

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object p1, v0, Lt3/d;->g:Lk/t;

    iget-object p1, p1, Lk/t;->J:Ljava/lang/Object;

    check-cast p1, Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    iget-object p1, p0, Lt3/p;->f:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt3/x;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_1

    :cond_3
    return-void
.end method

.method public final j()V
    .locals 5

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    const/16 v2, 0xc

    iget-object v3, p0, Lt3/p;->c:Lt3/a;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    iget-wide v3, v0, Lt3/d;->a:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final k(Lt3/C;)Z
    .locals 14

    instance-of v0, p1, Lt3/t;

    const-string v1, "DeadObjectException thrown while running ApiCallRunner."

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v0}, Ls3/c;->l()Z

    move-result v3

    iget-object v4, p0, Lt3/p;->d:Lk/t;

    invoke-virtual {p1, v4, v3}, Lt3/C;->d(Lk/t;Z)V

    :try_start_0
    invoke-virtual {p1, p0}, Lt3/C;->c(Lt3/p;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {p0, v2}, Lt3/p;->e(I)V

    invoke-interface {v0, v1}, Ls3/c;->k(Ljava/lang/String;)V

    :goto_0
    return v2

    :cond_0
    move-object v0, p1

    check-cast v0, Lt3/t;

    invoke-virtual {v0, p0}, Lt3/t;->g(Lt3/p;)[Lr3/c;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v3, :cond_5

    array-length v6, v3

    if-nez v6, :cond_1

    goto :goto_3

    :cond_1
    iget-object v6, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v6}, Ls3/c;->b()[Lr3/c;

    move-result-object v6

    if-nez v6, :cond_2

    new-array v6, v4, [Lr3/c;

    :cond_2
    new-instance v7, LO/f;

    array-length v8, v6

    invoke-direct {v7, v8}, LO/V;-><init>(I)V

    move v8, v4

    :goto_1
    array-length v9, v6

    if-ge v8, v9, :cond_3

    aget-object v9, v6, v8

    iget-object v10, v9, Lr3/c;->I:Ljava/lang/String;

    invoke-virtual {v9}, Lr3/c;->b()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v7, v10, v9}, LO/V;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    array-length v6, v3

    move v8, v4

    :goto_2
    if-ge v8, v6, :cond_5

    aget-object v9, v3, v8

    iget-object v10, v9, Lr3/c;->I:Ljava/lang/String;

    invoke-virtual {v7, v10}, LO/V;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Long;

    if-eqz v10, :cond_6

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual {v9}, Lr3/c;->b()J

    move-result-wide v12

    cmp-long v10, v10, v12

    if-gez v10, :cond_4

    goto :goto_4

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    move-object v9, v5

    :cond_6
    :goto_4
    if-nez v9, :cond_7

    iget-object v0, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v0}, Ls3/c;->l()Z

    move-result v3

    iget-object v4, p0, Lt3/p;->d:Lk/t;

    invoke-virtual {p1, v4, v3}, Lt3/C;->d(Lk/t;Z)V

    :try_start_1
    invoke-virtual {p1, p0}, Lt3/C;->c(Lt3/p;)V
    :try_end_1
    .catch Landroid/os/DeadObjectException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    invoke-virtual {p0, v2}, Lt3/p;->e(I)V

    invoke-interface {v0, v1}, Ls3/c;->k(Ljava/lang/String;)V

    :goto_5
    return v2

    :cond_7
    iget-object p1, p0, Lt3/p;->b:Ls3/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v1, v9, Lr3/c;->I:Ljava/lang/String;

    invoke-virtual {v9}, Lr3/c;->b()J

    move-result-wide v6

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " could not execute call because it requires feature ("

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "GoogleApiManager"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lt3/p;->m:Lt3/d;

    iget-boolean p1, p1, Lt3/d;->o:Z

    if-eqz p1, :cond_a

    invoke-virtual {v0, p0}, Lt3/t;->f(Lt3/p;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lt3/p;->c:Lt3/a;

    new-instance v0, Lt3/q;

    invoke-direct {v0, p1, v9}, Lt3/q;-><init>(Lt3/a;Lr3/c;)V

    iget-object p1, p0, Lt3/p;->j:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const-wide/16 v1, 0x1388

    const/16 v3, 0xf

    if-ltz p1, :cond_8

    iget-object v0, p0, Lt3/p;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/q;

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-virtual {v0, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0, v3, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_6

    :cond_8
    iget-object p1, p0, Lt3/p;->j:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lt3/p;->m:Lt3/d;

    iget-object p1, p1, Lt3/d;->n:LK3/d;

    invoke-static {p1, v3, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object p1, p0, Lt3/p;->m:Lt3/d;

    iget-object p1, p1, Lt3/d;->n:LK3/d;

    const/16 v1, 0x10

    invoke-static {p1, v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    new-instance p1, Lr3/a;

    const/4 v0, 0x2

    invoke-direct {p1, v0, v5}, Lr3/a;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {p0, p1}, Lt3/p;->l(Lr3/a;)Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget v1, p0, Lt3/p;->g:I

    invoke-virtual {v0, p1, v1}, Lt3/d;->d(Lr3/a;I)Z

    :cond_9
    :goto_6
    return v4

    :cond_a
    new-instance p1, Ls3/m;

    invoke-direct {p1, v9}, Ls3/m;-><init>(Lr3/c;)V

    invoke-virtual {v0, p1}, Lt3/C;->b(Ljava/lang/RuntimeException;)V

    return v2
.end method

.method public final l(Lr3/a;)Z
    .locals 6

    sget-object v0, Lt3/d;->r:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iget-object v2, v1, Lt3/d;->k:Lt3/n;

    if-eqz v2, :cond_3

    iget-object v1, v1, Lt3/d;->l:LO/g;

    iget-object v2, p0, Lt3/p;->c:Lt3/a;

    invoke-virtual {v1, v2}, LO/g;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v1, Lt3/d;->k:Lt3/n;

    iget v2, p0, Lt3/p;->g:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lt3/D;

    invoke-direct {v3, p1, v2}, Lt3/D;-><init>(Lr3/a;I)V

    :cond_0
    iget-object p1, v1, Lt3/n;->K:Ljava/util/concurrent/atomic/AtomicReference;

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p1, v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p1, v1, Lt3/n;->L:LK3/d;

    new-instance v2, LC/g;

    const/16 v4, 0x14

    const/4 v5, 0x0

    invoke-direct {v2, v4, v1, v3, v5}, LC/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_0

    :goto_0
    monitor-exit v0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_3
    monitor-exit v0

    const/4 p1, 0x0

    return p1

    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final m()V
    .locals 12

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v0, Lt3/d;->n:LK3/d;

    invoke-static {v1}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-object v1, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v1}, Ls3/c;->c()Z

    move-result v2

    if-nez v2, :cond_a

    invoke-interface {v1}, Ls3/c;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_6

    :cond_0
    const/16 v2, 0xa

    :try_start_0
    iget-object v3, v0, Lt3/d;->g:Lk/t;

    iget-object v4, v0, Lt3/d;->e:Landroid/content/Context;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v4}, Lu3/s;->f(Ljava/lang/Object;)V

    invoke-interface {v1}, Ls3/c;->m()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v6, v3, Lk/t;->J:Ljava/lang/Object;

    check-cast v6, Landroid/util/SparseIntArray;

    const/4 v7, -0x1

    :try_start_1
    invoke-virtual {v6, v5, v7}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    if-eq v8, v7, :cond_1

    goto :goto_2

    :cond_1
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    invoke-virtual {v6}, Landroid/util/SparseIntArray;->size()I

    move-result v10

    if-ge v9, v10, :cond_3

    invoke-virtual {v6, v9}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v10

    if-le v10, v5, :cond_2

    invoke-virtual {v6, v10}, Landroid/util/SparseIntArray;->get(I)I

    move-result v10

    if-nez v10, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_3
    move v8, v7

    :goto_1
    if-ne v8, v7, :cond_4

    iget-object v3, v3, Lk/t;->K:Ljava/lang/Object;

    check-cast v3, Lr3/d;

    invoke-virtual {v3, v4, v5}, Lr3/e;->b(Landroid/content/Context;I)I

    move-result v3

    move v8, v3

    :cond_4
    invoke-virtual {v6, v5, v8}, Landroid/util/SparseIntArray;->put(II)V

    :goto_2
    if-eqz v8, :cond_5

    new-instance v0, Lr3/a;

    const/4 v3, 0x0

    invoke-direct {v0, v8, v3}, Lr3/a;-><init>(ILandroid/app/PendingIntent;)V

    const-string v4, "GoogleApiManager"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lr3/a;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "The service for "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not available: "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0, v3}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto/16 :goto_5

    :cond_5
    new-instance v3, LL/e;

    iget-object v4, p0, Lt3/p;->c:Lt3/a;

    invoke-direct {v3, v0, v1, v4}, LL/e;-><init>(Lt3/d;Ls3/c;Lt3/a;)V

    invoke-interface {v1}, Ls3/c;->l()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lt3/p;->h:Lt3/y;

    invoke-static {v0}, Lu3/s;->f(Ljava/lang/Object;)V

    iget-object v4, v0, Lt3/y;->g:LS3/a;

    if-eqz v4, :cond_6

    invoke-interface {v4}, Ls3/c;->j()V

    :cond_6
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v7, v0, Lt3/y;->f:LP3/j5;

    iput-object v4, v7, LP3/j5;->N:Ljava/lang/Object;

    iget-object v11, v0, Lt3/y;->c:LK3/d;

    invoke-virtual {v11}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v5, v0, Lt3/y;->b:Landroid/content/Context;

    iget-object v4, v7, LP3/j5;->M:Ljava/lang/Object;

    move-object v8, v4

    check-cast v8, LR3/a;

    iget-object v4, v0, Lt3/y;->d:LJ3/b;

    move-object v9, v0

    move-object v10, v0

    invoke-virtual/range {v4 .. v10}, LJ3/b;->a(Landroid/content/Context;Landroid/os/Looper;LP3/j5;Ljava/lang/Object;Ls3/g;Ls3/h;)Ls3/c;

    move-result-object v4

    check-cast v4, LS3/a;

    iput-object v4, v0, Lt3/y;->g:LS3/a;

    iput-object v3, v0, Lt3/y;->h:LL/e;

    iget-object v4, v0, Lt3/y;->e:Ljava/util/Set;

    if-eqz v4, :cond_8

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_3

    :cond_7
    iget-object v0, v0, Lt3/y;->g:LS3/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lu3/h;

    invoke-direct {v4, v0}, Lu3/h;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Lcom/google/android/gms/common/internal/a;->f(Lu3/b;)V

    goto :goto_4

    :cond_8
    :goto_3
    new-instance v4, LB/c;

    const/16 v5, 0xe

    invoke-direct {v4, v5, v0}, LB/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v11, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_9
    :goto_4
    :try_start_2
    invoke-interface {v1, v3}, Ls3/c;->f(Lu3/b;)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1

    return-void

    :catch_1
    move-exception v0

    new-instance v1, Lr3/a;

    invoke-direct {v1, v2}, Lr3/a;-><init>(I)V

    invoke-virtual {p0, v1, v0}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    return-void

    :goto_5
    new-instance v1, Lr3/a;

    invoke-direct {v1, v2}, Lr3/a;-><init>(I)V

    invoke-virtual {p0, v1, v0}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    :cond_a
    :goto_6
    return-void
.end method

.method public final n(Lt3/C;)V
    .locals 2

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-object v0, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v0}, Ls3/c;->c()Z

    move-result v0

    iget-object v1, p0, Lt3/p;->a:Ljava/util/LinkedList;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lt3/p;->k(Lt3/C;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lt3/p;->j()V

    return-void

    :cond_0
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lt3/p;->k:Lr3/a;

    if-eqz p1, :cond_2

    iget v0, p1, Lr3/a;->J:I

    if-eqz v0, :cond_2

    iget-object v0, p1, Lr3/a;->K:Landroid/app/PendingIntent;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    return-void

    :cond_2
    invoke-virtual {p0}, Lt3/p;->m()V

    return-void
.end method

.method public final o(Lr3/a;Ljava/lang/RuntimeException;)V
    .locals 6

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-object v0, p0, Lt3/p;->h:Lt3/y;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lt3/y;->g:LS3/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ls3/c;->j()V

    :cond_0
    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lt3/p;->k:Lr3/a;

    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iget-object v1, v1, Lt3/d;->g:Lk/t;

    iget-object v1, v1, Lk/t;->J:Ljava/lang/Object;

    check-cast v1, Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    invoke-virtual {p0, p1}, Lt3/p;->a(Lr3/a;)V

    iget-object v1, p0, Lt3/p;->b:Ls3/c;

    instance-of v1, v1, Lw3/c;

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget v1, p1, Lr3/a;->J:I

    const/16 v3, 0x18

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lt3/p;->m:Lt3/d;

    iput-boolean v2, v1, Lt3/d;->b:Z

    iget-object v1, v1, Lt3/d;->n:LK3/d;

    const/16 v3, 0x13

    invoke-virtual {v1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const-wide/32 v4, 0x493e0

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_1
    iget v1, p1, Lr3/a;->J:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_2

    sget-object p1, Lt3/d;->q:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    return-void

    :cond_2
    iget-object v1, p0, Lt3/p;->a:Ljava/util/LinkedList;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    iput-object p1, p0, Lt3/p;->k:Lr3/a;

    return-void

    :cond_3
    if-eqz p2, :cond_4

    iget-object p1, p0, Lt3/p;->m:Lt3/d;

    iget-object p1, p1, Lt3/d;->n:LK3/d;

    invoke-static {p1}, Lu3/s;->c(Landroid/os/Handler;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p2, p1}, Lt3/p;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/RuntimeException;Z)V

    return-void

    :cond_4
    iget-object p2, p0, Lt3/p;->m:Lt3/d;

    iget-boolean p2, p2, Lt3/d;->o:Z

    if-eqz p2, :cond_9

    iget-object p2, p0, Lt3/p;->c:Lt3/a;

    invoke-static {p2, p1}, Lt3/d;->e(Lt3/a;Lr3/a;)Lcom/google/android/gms/common/api/Status;

    move-result-object p2

    invoke-virtual {p0, p2, v0, v2}, Lt3/p;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/RuntimeException;Z)V

    iget-object p2, p0, Lt3/p;->a:Ljava/util/LinkedList;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0, p1}, Lt3/p;->l(Lr3/a;)Z

    move-result p2

    if-nez p2, :cond_8

    iget-object p2, p0, Lt3/p;->m:Lt3/d;

    iget v0, p0, Lt3/p;->g:I

    invoke-virtual {p2, p1, v0}, Lt3/d;->d(Lr3/a;I)Z

    move-result p2

    if-nez p2, :cond_8

    iget p2, p1, Lr3/a;->J:I

    const/16 v0, 0x12

    if-ne p2, v0, :cond_6

    iput-boolean v2, p0, Lt3/p;->i:Z

    :cond_6
    iget-boolean p2, p0, Lt3/p;->i:Z

    if-eqz p2, :cond_7

    iget-object p1, p0, Lt3/p;->m:Lt3/d;

    iget-object p2, p0, Lt3/p;->c:Lt3/a;

    iget-object p1, p1, Lt3/d;->n:LK3/d;

    const/16 v0, 0x9

    invoke-static {p1, v0, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_7
    iget-object p2, p0, Lt3/p;->c:Lt3/a;

    invoke-static {p2, p1}, Lt3/d;->e(Lt3/a;Lr3/a;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    :cond_8
    :goto_0
    return-void

    :cond_9
    iget-object p2, p0, Lt3/p;->c:Lt3/a;

    invoke-static {p2, p1}, Lt3/d;->e(Lt3/a;Lr3/a;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

.method public final p(Lr3/a;)V
    .locals 5

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    iget-object v0, p0, Lt3/p;->b:Ls3/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onSignInFailed for "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " with "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ls3/c;->k(Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lt3/p;->o(Lr3/a;Ljava/lang/RuntimeException;)V

    return-void
.end method

.method public final q()V
    .locals 6

    iget-object v0, p0, Lt3/p;->m:Lt3/d;

    iget-object v0, v0, Lt3/d;->n:LK3/d;

    invoke-static {v0}, Lu3/s;->c(Landroid/os/Handler;)V

    sget-object v0, Lt3/d;->p:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, v0}, Lt3/p;->b(Lcom/google/android/gms/common/api/Status;)V

    iget-object v1, p0, Lt3/p;->d:Lk/t;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lk/t;->X(ZLcom/google/android/gms/common/api/Status;)V

    iget-object v0, p0, Lt3/p;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    new-array v1, v2, [Lt3/h;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lt3/h;

    array-length v1, v0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    new-instance v4, Lt3/B;

    new-instance v5, LT3/e;

    invoke-direct {v5}, LT3/e;-><init>()V

    invoke-direct {v4, v3, v5}, Lt3/B;-><init>(Lt3/h;LT3/e;)V

    invoke-virtual {p0, v4}, Lt3/p;->n(Lt3/C;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Lr3/a;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lr3/a;-><init>(I)V

    invoke-virtual {p0, v0}, Lt3/p;->a(Lr3/a;)V

    iget-object v0, p0, Lt3/p;->b:Ls3/c;

    invoke-interface {v0}, Ls3/c;->c()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Lq3/i;

    const/16 v2, 0x1b

    invoke-direct {v1, v2, p0}, Lq3/i;-><init>(ILjava/lang/Object;)V

    invoke-interface {v0, v1}, Ls3/c;->e(Lq3/i;)V

    :cond_1
    return-void
.end method
