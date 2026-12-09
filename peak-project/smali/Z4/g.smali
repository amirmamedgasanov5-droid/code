.class public final LZ4/g;
.super LU4/E;
.source "SourceFile"

# interfaces
.implements LD4/d;
.implements LB4/d;


# static fields
.field public static final synthetic P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# instance fields
.field public final L:LU4/s;

.field public final M:LD4/c;

.field public N:Ljava/lang/Object;

.field public final O:Ljava/lang/Object;

.field private volatile synthetic _reusableCancellableContinuation$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const-class v0, Ljava/lang/Object;

    const-string v1, "_reusableCancellableContinuation$volatile"

    const-class v2, LZ4/g;

    invoke-static {v2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v0

    sput-object v0, LZ4/g;->P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method

.method public constructor <init>(LU4/s;LD4/c;)V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, LU4/E;-><init>(I)V

    iput-object p1, p0, LZ4/g;->L:LU4/s;

    iput-object p2, p0, LZ4/g;->M:LD4/c;

    sget-object p1, LZ4/a;->c:LZ4/u;

    iput-object p1, p0, LZ4/g;->N:Ljava/lang/Object;

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object p1

    invoke-static {p1}, LZ4/a;->l(LB4/i;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, LZ4/g;->O:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()LD4/d;
    .locals 1

    iget-object v0, p0, LZ4/g;->M:LD4/c;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public final c(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V
    .locals 1

    instance-of v0, p1, LU4/o;

    if-eqz v0, :cond_0

    check-cast p1, LU4/o;

    iget-object p1, p1, LU4/o;->b:LK4/c;

    invoke-interface {p1, p2}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final d()LB4/d;
    .locals 0

    return-object p0
.end method

.method public final h()Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LZ4/g;->N:Ljava/lang/Object;

    sget-object v1, LZ4/a;->c:LZ4/u;

    iput-object v1, p0, LZ4/g;->N:Ljava/lang/Object;

    return-object v0
.end method

.method public final q()LB4/i;
    .locals 1

    iget-object v0, p0, LZ4/g;->M:LD4/c;

    invoke-interface {v0}, LB4/d;->q()LB4/i;

    move-result-object v0

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DispatchedContinuation["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, LZ4/g;->L:LU4/s;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, LZ4/g;->M:LD4/c;

    invoke-static {v1}, LU4/y;->v(LB4/d;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final y(Ljava/lang/Object;)V
    .locals 6

    iget-object v0, p0, LZ4/g;->M:LD4/c;

    invoke-interface {v0}, LB4/d;->q()LB4/i;

    move-result-object v1

    invoke-static {p1}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v4, p1

    goto :goto_0

    :cond_0
    new-instance v4, LU4/n;

    invoke-direct {v4, v2, v3}, LU4/n;-><init>(Ljava/lang/Throwable;Z)V

    :goto_0
    iget-object v2, p0, LZ4/g;->L:LU4/s;

    invoke-virtual {v2}, LU4/s;->A()Z

    move-result v5

    if-eqz v5, :cond_1

    iput-object v4, p0, LZ4/g;->N:Ljava/lang/Object;

    iput v3, p0, LU4/E;->K:I

    invoke-virtual {v2, v1, p0}, LU4/s;->y(LB4/i;Ljava/lang/Runnable;)V

    goto :goto_3

    :cond_1
    invoke-static {}, LU4/s0;->a()LU4/O;

    move-result-object v1

    invoke-virtual {v1}, LU4/O;->F()Z

    move-result v2

    if-eqz v2, :cond_2

    iput-object v4, p0, LZ4/g;->N:Ljava/lang/Object;

    iput v3, p0, LU4/E;->K:I

    invoke-virtual {v1, p0}, LU4/O;->C(LU4/E;)V

    goto :goto_3

    :cond_2
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, LU4/O;->E(Z)V

    :try_start_0
    invoke-interface {v0}, LB4/d;->q()LB4/i;

    move-result-object v3

    iget-object v4, p0, LZ4/g;->O:Ljava/lang/Object;

    invoke-static {v3, v4}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    invoke-virtual {v0, p1}, LD4/a;->y(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v3, v4}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    :cond_3
    invoke-virtual {v1}, LU4/O;->H()Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p1, :cond_3

    :goto_1
    invoke-virtual {v1, v2}, LU4/O;->B(Z)V

    goto :goto_3

    :catchall_0
    move-exception p1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_3
    invoke-static {v3, v4}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_2
    const/4 v0, 0x0

    :try_start_4
    invoke-virtual {p0, p1, v0}, LU4/E;->g(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_1

    :goto_3
    return-void

    :catchall_2
    move-exception p1

    invoke-virtual {v1, v2}, LU4/O;->B(Z)V

    throw p1
.end method
