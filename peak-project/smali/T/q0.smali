.class public final LT/q0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/concurrent/atomic/AtomicReference;

.field public final b:Lc5/d;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, LT/q0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-static {}, Lc5/e;->a()Lc5/d;

    move-result-object v0

    iput-object v0, p0, LT/q0;->b:Lc5/d;

    return-void
.end method

.method public static final a(LT/q0;LT/n0;)V
    .locals 4

    :goto_0
    iget-object v0, p0, LT/q0;->a:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LT/n0;

    if-eqz v1, :cond_1

    iget-object v2, p1, LT/n0;->a:LT/l0;

    iget-object v3, v1, LT/n0;->a:LT/l0;

    invoke-virtual {v2, v3}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    move-result v2

    if-ltz v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/util/concurrent/CancellationException;

    const-string p1, "Current mutation had a higher priority"

    invoke-direct {p0, p1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_1
    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz v1, :cond_2

    new-instance p0, LT/m0;

    const-string p1, "Mutation interrupted"

    const/4 v0, 0x1

    invoke-direct {p0, v0, p1}, LD0/l;-><init>(ILjava/lang/String;)V

    iget-object p1, v1, LT/n0;->b:LU4/Y;

    invoke-interface {p1, p0}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_2
    return-void

    :cond_3
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v1, :cond_1

    goto :goto_0
.end method
