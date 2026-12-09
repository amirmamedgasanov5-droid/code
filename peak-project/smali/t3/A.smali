.class public final Lt3/A;
.super Lt3/t;
.source "SourceFile"


# instance fields
.field public final b:Lt3/l;

.field public final c:LT3/e;

.field public final d:Lg4/a;


# direct methods
.method public constructor <init>(ILt3/l;LT3/e;Lg4/a;)V
    .locals 0

    invoke-direct {p0, p1}, Lt3/C;-><init>(I)V

    iput-object p3, p0, Lt3/A;->c:LT3/e;

    iput-object p2, p0, Lt3/A;->b:Lt3/l;

    iput-object p4, p0, Lt3/A;->d:Lg4/a;

    const/4 p3, 0x2

    if-ne p1, p3, :cond_1

    iget-boolean p1, p2, Lt3/l;->b:Z

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Best-effort write calls cannot pass methods that should auto-resolve missing features."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    iget-object v0, p0, Lt3/A;->d:Lg4/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lu3/s;->j(Lcom/google/android/gms/common/api/Status;)Ls3/d;

    move-result-object p1

    iget-object v0, p0, Lt3/A;->c:LT3/e;

    invoke-virtual {v0, p1}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final b(Ljava/lang/RuntimeException;)V
    .locals 1

    iget-object v0, p0, Lt3/A;->c:LT3/e;

    invoke-virtual {v0, p1}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void
.end method

.method public final c(Lt3/p;)V
    .locals 2

    iget-object v0, p0, Lt3/A;->c:LT3/e;

    :try_start_0
    iget-object v1, p0, Lt3/A;->b:Lt3/l;

    iget-object p1, p1, Lt3/p;->b:Ls3/c;

    iget-object v1, v1, Lt3/l;->d:Ljava/lang/Object;

    check-cast v1, Lt3/l;

    iget-object v1, v1, Lt3/l;->d:Ljava/lang/Object;

    check-cast v1, Lt3/j;

    invoke-interface {v1, p1, v0}, Lt3/j;->k(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {v0, p1}, LT3/e;->c(Ljava/lang/Exception;)Z

    return-void

    :catch_1
    move-exception p1

    invoke-static {p1}, Lt3/C;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lt3/A;->a(Lcom/google/android/gms/common/api/Status;)V

    return-void

    :catch_2
    move-exception p1

    throw p1
.end method

.method public final d(Lk/t;Z)V
    .locals 3

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    iget-object v0, p1, Lk/t;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map;

    iget-object v1, p0, Lt3/A;->c:LT3/e;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lk/t;

    const/16 v0, 0x10

    const/4 v2, 0x0

    invoke-direct {p2, v0, p1, v1, v2}, Lk/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    iget-object p1, v1, LT3/e;->a:LT3/j;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LT3/f;->a:LT3/i;

    new-instance v1, LT3/g;

    invoke-direct {v1, v0, p2}, LT3/g;-><init>(Ljava/util/concurrent/Executor;LT3/b;)V

    iget-object p2, p1, LT3/j;->b:LT3/h;

    invoke-virtual {p2, v1}, LT3/h;->s(LT3/g;)V

    invoke-virtual {p1}, LT3/j;->k()V

    return-void
.end method

.method public final f(Lt3/p;)Z
    .locals 0

    iget-object p1, p0, Lt3/A;->b:Lt3/l;

    iget-boolean p1, p1, Lt3/l;->b:Z

    return p1
.end method

.method public final g(Lt3/p;)[Lr3/c;
    .locals 0

    iget-object p1, p0, Lt3/A;->b:Lt3/l;

    iget-object p1, p1, Lt3/l;->a:[Lr3/c;

    return-object p1
.end method
