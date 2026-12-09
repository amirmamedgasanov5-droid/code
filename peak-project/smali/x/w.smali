.class public final Lx/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LC/c;
.implements Lz/n;


# instance fields
.field public I:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    iput-object p1, p0, Lx/w;->I:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public e()Lv0/T0;
    .locals 3

    invoke-static {}, Li2/i;->a()Li2/i;

    move-result-object v0

    invoke-virtual {v0}, Li2/i;->c()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    new-instance v0, Lz1/k;

    invoke-direct {v0, v2}, Lz1/k;-><init>(Z)V

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v1

    new-instance v2, Lz1/g;

    invoke-direct {v2, v1, p0}, Lz1/g;-><init>(Lv0/g0;Lx/w;)V

    invoke-virtual {v0, v2}, Li2/i;->h(Li2/g;)V

    move-object v0, v1

    :goto_0
    return-object v0
.end method

.method public j()V
    .locals 4

    iget-object v0, p0, Lx/w;->I:Ljava/lang/Object;

    check-cast v0, Lx/y;

    iget-object v1, v0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    monitor-enter v1

    :try_start_0
    iget-object v2, v0, Lx/y;->n:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_0

    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_0
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0}, Lx/y;->A()I

    move-result v3

    if-eq v2, v3, :cond_1

    invoke-virtual {v0}, Lx/y;->E()V

    :cond_1
    monitor-exit v1

    :goto_0
    return-void

    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public n(Ljava/lang/Throwable;)V
    .locals 0

    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .locals 0

    check-cast p1, Ljava/lang/Void;

    iget-object p1, p0, Lx/w;->I:Ljava/lang/Object;

    check-cast p1, LH/n;

    invoke-virtual {p1}, LH/n;->run()V

    return-void
.end method

.method public t()Lz/A;
    .locals 1

    sget-object v0, Lz/P;->K:Lz/P;

    return-object v0
.end method
