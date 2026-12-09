.class public final LZ4/h;
.super LU4/s;
.source "SourceFile"

# interfaces
.implements LU4/B;


# static fields
.field public static final synthetic P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;


# instance fields
.field public final K:Lb5/l;

.field public final L:I

.field public final synthetic M:LU4/B;

.field public final N:LZ4/k;

.field public final O:Ljava/lang/Object;

.field private volatile synthetic runningWorkers$volatile:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-class v0, LZ4/h;

    const-string v1, "runningWorkers$volatile"

    invoke-static {v0, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v0

    sput-object v0, LZ4/h;->P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    return-void
.end method

.method public constructor <init>(Lb5/l;I)V
    .locals 0

    invoke-direct {p0}, LU4/s;-><init>()V

    iput-object p1, p0, LZ4/h;->K:Lb5/l;

    iput p2, p0, LZ4/h;->L:I

    instance-of p2, p1, LU4/B;

    if-eqz p2, :cond_0

    check-cast p1, LU4/B;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    sget-object p1, LU4/A;->a:LU4/B;

    :cond_1
    iput-object p1, p0, LZ4/h;->M:LU4/B;

    new-instance p1, LZ4/k;

    invoke-direct {p1}, LZ4/k;-><init>()V

    iput-object p1, p0, LZ4/h;->N:LZ4/k;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LZ4/h;->O:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final B()Ljava/lang/Runnable;
    .locals 3

    :goto_0
    iget-object v0, p0, LZ4/h;->N:LZ4/k;

    invoke-virtual {v0}, LZ4/k;->d()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    if-nez v0, :cond_1

    iget-object v0, p0, LZ4/h;->O:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, LZ4/h;->P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    iget-object v2, p0, LZ4/h;->N:LZ4/k;

    invoke-virtual {v2}, LZ4/k;->c()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_0

    monitor-exit v0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_1
    return-object v0
.end method

.method public final C()Z
    .locals 4

    iget-object v0, p0, LZ4/h;->O:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, LZ4/h;->P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result v2

    iget v3, p0, LZ4/h;->L:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-lt v2, v3, :cond_0

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :cond_0
    :try_start_1
    invoke-virtual {v1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public final f(JLU4/u0;LB4/i;)LU4/G;
    .locals 1

    iget-object v0, p0, LZ4/h;->M:LU4/B;

    invoke-interface {v0, p1, p2, p3, p4}, LU4/B;->f(JLU4/u0;LB4/i;)LU4/G;

    move-result-object p1

    return-object p1
.end method

.method public final q(JLU4/g;)V
    .locals 1

    iget-object v0, p0, LZ4/h;->M:LU4/B;

    invoke-interface {v0, p1, p2, p3}, LU4/B;->q(JLU4/g;)V

    return-void
.end method

.method public final y(LB4/i;Ljava/lang/Runnable;)V
    .locals 2

    iget-object p1, p0, LZ4/h;->N:LZ4/k;

    invoke-virtual {p1, p2}, LZ4/k;->a(Ljava/lang/Runnable;)Z

    sget-object p1, LZ4/h;->P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, LZ4/h;->L:I

    if-ge p1, p2, :cond_1

    invoke-virtual {p0}, LZ4/h;->C()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, LZ4/h;->B()Ljava/lang/Runnable;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, LC/g;

    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-direct {p2, v0, p0, p1, v1}, LC/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    iget-object p1, p0, LZ4/h;->K:Lb5/l;

    invoke-virtual {p1, p0, p2}, Lb5/l;->y(LB4/i;Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final z(LB4/i;Ljava/lang/Runnable;)V
    .locals 2

    iget-object p1, p0, LZ4/h;->N:LZ4/k;

    invoke-virtual {p1, p2}, LZ4/k;->a(Ljava/lang/Runnable;)Z

    sget-object p1, LZ4/h;->P:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    iget p2, p0, LZ4/h;->L:I

    if-ge p1, p2, :cond_1

    invoke-virtual {p0}, LZ4/h;->C()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, LZ4/h;->B()Ljava/lang/Runnable;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p2, LC/g;

    const/16 v0, 0xb

    const/4 v1, 0x0

    invoke-direct {p2, v0, p0, p1, v1}, LC/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;Z)V

    iget-object p1, p0, LZ4/h;->K:Lb5/l;

    invoke-virtual {p1, p0, p2}, Lb5/l;->z(LB4/i;Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method
