.class public final Lt3/B;
.super Lt3/t;
.source "SourceFile"


# instance fields
.field public final b:LT3/e;


# direct methods
.method public constructor <init>(Lt3/h;LT3/e;)V
    .locals 0

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lt3/C;-><init>(I)V

    iput-object p2, p0, Lt3/B;->b:LT3/e;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    new-instance v0, Ls3/d;

    invoke-direct {v0, p1}, Ls3/d;-><init>(Lcom/google/android/gms/common/api/Status;)V

    iget-object p1, p0, Lt3/B;->b:LT3/e;

    invoke-virtual {p1, v0}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final b(Ljava/lang/RuntimeException;)V
    .locals 1

    iget-object v0, p0, Lt3/B;->b:LT3/e;

    invoke-virtual {v0, p1}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final c(Lt3/p;)V
    .locals 1

    :try_start_0
    invoke-virtual {p0, p1}, Lt3/B;->h(Lt3/p;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    iget-object v0, p0, Lt3/B;->b:LT3/e;

    invoke-virtual {v0, p1}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void

    :catch_1
    move-exception p1

    invoke-static {p1}, Lt3/C;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lt3/B;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void

    :catch_2
    move-exception p1

    invoke-static {p1}, Lt3/C;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    move-result-object v0

    invoke-virtual {p0, v0}, Lt3/B;->a(Lcom/google/android/gms/common/api/Status;)V

    throw p1
.end method

.method public final bridge synthetic d(Lk/t;Z)V
    .locals 0

    return-void
.end method

.method public final f(Lt3/p;)Z
    .locals 1

    iget-object p1, p1, Lt3/p;->f:Ljava/util/HashMap;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/x;

    const/4 p1, 0x0

    return p1
.end method

.method public final g(Lt3/p;)[Lr3/c;
    .locals 1

    iget-object p1, p1, Lt3/p;->f:Ljava/util/HashMap;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/x;

    const/4 p1, 0x0

    return-object p1
.end method

.method public final h(Lt3/p;)V
    .locals 1

    iget-object p1, p1, Lt3/p;->f:Ljava/util/HashMap;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt3/x;

    iget-object p1, p0, Lt3/B;->b:LT3/e;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object p1, p1, LT3/e;->a:LT3/j;

    invoke-virtual {p1, v0}, LT3/j;->i(Ljava/lang/Object;)Z

    return-void
.end method
