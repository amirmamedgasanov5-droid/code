.class public final Lt3/r;
.super Ls3/i;
.source "SourceFile"


# instance fields
.field public final b:Ls3/f;


# direct methods
.method public constructor <init>(Ls3/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt3/r;->b:Ls3/f;

    return-void
.end method


# virtual methods
.method public final a(Lq3/g;)Lq3/g;
    .locals 5

    iget-object v0, p0, Lt3/r;->b:Ls3/f;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v1, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->i:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1

    sget-object v1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->j:LA/g;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :cond_1
    :goto_0
    iput-boolean v2, p1, Lcom/google/android/gms/common/api/internal/BasePendingResult;->i:Z

    iget-object v1, v0, Ls3/f;->j:Lt3/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lt3/z;

    invoke-direct {v2, p1}, Lt3/z;-><init>(Lq3/g;)V

    iget-object v3, v1, Lt3/d;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v4, Lt3/w;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    invoke-direct {v4, v2, v3, v0}, Lt3/w;-><init>(Lt3/C;ILs3/f;)V

    iget-object v0, v1, Lt3/d;->n:LK3/d;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-object p1
.end method
