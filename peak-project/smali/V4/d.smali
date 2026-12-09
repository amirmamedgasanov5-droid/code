.class public final LV4/d;
.super LU4/s;
.source "SourceFile"

# interfaces
.implements LU4/B;


# instance fields
.field public final K:Landroid/os/Handler;

.field public final L:Ljava/lang/String;

.field public final M:Z

.field public final N:LV4/d;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 7
    invoke-direct {p0, p1, v1, v0}, LV4/d;-><init>(Landroid/os/Handler;Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;Ljava/lang/String;Z)V
    .locals 1

    .line 1
    invoke-direct {p0}, LU4/s;-><init>()V

    .line 2
    iput-object p1, p0, LV4/d;->K:Landroid/os/Handler;

    .line 3
    iput-object p2, p0, LV4/d;->L:Ljava/lang/String;

    .line 4
    iput-boolean p3, p0, LV4/d;->M:Z

    if-eqz p3, :cond_0

    move-object p3, p0

    goto :goto_0

    .line 5
    :cond_0
    new-instance p3, LV4/d;

    const/4 v0, 0x1

    invoke-direct {p3, p1, p2, v0}, LV4/d;-><init>(Landroid/os/Handler;Ljava/lang/String;Z)V

    .line 6
    :goto_0
    iput-object p3, p0, LV4/d;->N:LV4/d;

    return-void
.end method


# virtual methods
.method public final A()Z
    .locals 2

    iget-boolean v0, p0, LV4/d;->M:Z

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public final B(LB4/i;Ljava/lang/Runnable;)V
    .locals 3

    new-instance v0, Ljava/util/concurrent/CancellationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The task was rejected, the handler underlying the dispatcher \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' was closed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    sget-object v1, LU4/t;->J:LU4/t;

    invoke-interface {p1, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    check-cast v1, LU4/Y;

    if-eqz v1, :cond_0

    invoke-interface {v1, v0}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    sget-object v0, LU4/F;->b:Lb5/d;

    invoke-virtual {v0, p1, p2}, Lb5/d;->y(LB4/i;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    instance-of v0, p1, LV4/d;

    if-eqz v0, :cond_0

    check-cast p1, LV4/d;

    iget-object v0, p1, LV4/d;->K:Landroid/os/Handler;

    iget-object v1, p0, LV4/d;->K:Landroid/os/Handler;

    if-ne v0, v1, :cond_0

    iget-boolean p1, p1, LV4/d;->M:Z

    iget-boolean v0, p0, LV4/d;->M:Z

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final f(JLU4/u0;LB4/i;)LU4/G;
    .locals 3

    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v2, p1, v0

    if-lez v2, :cond_0

    move-wide p1, v0

    :cond_0
    iget-object v0, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-virtual {v0, p3, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, LV4/c;

    invoke-direct {p1, p0, p3}, LV4/c;-><init>(LV4/d;LU4/u0;)V

    return-object p1

    :cond_1
    invoke-virtual {p0, p4, p3}, LV4/d;->B(LB4/i;Ljava/lang/Runnable;)V

    sget-object p1, LU4/l0;->I:LU4/l0;

    return-object p1
.end method

.method public final hashCode()I
    .locals 2

    iget-object v0, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iget-boolean v1, p0, LV4/d;->M:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x4cf

    goto :goto_0

    :cond_0
    const/16 v1, 0x4d5

    :goto_0
    xor-int/2addr v0, v1

    return v0
.end method

.method public final q(JLU4/g;)V
    .locals 4

    new-instance v0, LC/g;

    const/16 v1, 0x8

    invoke-direct {v0, p3, v1, p0}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    const-wide v1, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v3, p1, v1

    if-lez v3, :cond_0

    move-wide p1, v1

    :cond_0
    iget-object v1, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, LG1/d;

    const/4 p2, 0x5

    invoke-direct {p1, p0, p2, v0}, LG1/d;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p3, p1}, LU4/g;->s(LK4/c;)V

    goto :goto_0

    :cond_1
    iget-object p1, p3, LU4/g;->M:LB4/i;

    invoke-virtual {p0, p1, v0}, LV4/d;->B(LB4/i;Ljava/lang/Runnable;)V

    :goto_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    sget-object v0, LU4/F;->a:Lb5/e;

    sget-object v0, LZ4/n;->a:LV4/d;

    if-ne p0, v0, :cond_0

    const-string v0, "Dispatchers.Main"

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iget-object v0, v0, LV4/d;->N:LV4/d;
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, v1

    :goto_0
    if-ne p0, v0, :cond_1

    const-string v0, "Dispatchers.Main.immediate"

    goto :goto_1

    :cond_1
    move-object v0, v1

    :goto_1
    if-nez v0, :cond_3

    iget-object v0, p0, LV4/d;->L:Ljava/lang/String;

    if-nez v0, :cond_2

    iget-object v0, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    iget-boolean v1, p0, LV4/d;->M:Z

    if-eqz v1, :cond_3

    const-string v1, ".immediate"

    invoke-static {v0, v1}, Lk/A;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method public final y(LB4/i;Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, LV4/d;->K:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2}, LV4/d;->B(LB4/i;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method
