.class public abstract Ll4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Closeable;
.implements Landroidx/lifecycle/t;


# static fields
.field public static final M:Lk/t;


# instance fields
.field public final I:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final J:Lo4/a;

.field public final K:Lq3/i;

.field public final L:Ljava/util/concurrent/Executor;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lk/t;

    const-string v1, "MobileVisionBase"

    const-string v2, ""

    invoke-direct {v0, v1, v2}, Lk/t;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ll4/a;->M:Lk/t;

    return-void
.end method

.method public constructor <init>(Lo4/a;Ljava/util/concurrent/Executor;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Ll4/a;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Ll4/a;->J:Lo4/a;

    new-instance v0, Lq3/i;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lq3/i;-><init>(I)V

    iput-object v0, p0, Ll4/a;->K:Lq3/i;

    iput-object p2, p0, Ll4/a;->L:Ljava/util/concurrent/Executor;

    iget-object v1, p1, Li4/e;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    sget-object v1, Ll4/e;->a:Ll4/e;

    iget-object v0, v0, Lq3/i;->J:Ljava/lang/Object;

    check-cast v0, Lh4/c;

    invoke-virtual {p1, p2, v1, v0}, Li4/e;->a(Ljava/util/concurrent/Executor;Ljava/util/concurrent/Callable;Lh4/c;)LT3/j;

    move-result-object p1

    sget-object p2, Ll4/c;->I:Ll4/c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LT3/f;->a:LT3/i;

    invoke-virtual {p1, v0, p2}, LT3/j;->a(Ljava/util/concurrent/Executor;LT3/c;)V

    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 5
    .annotation runtime Landroidx/lifecycle/G;
        value = .enum Landroidx/lifecycle/o;->ON_DESTROY:Landroidx/lifecycle/o;
    .end annotation

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Ll4/a;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Ll4/a;->K:Lq3/i;

    invoke-virtual {v0}, Lq3/i;->v()V

    iget-object v0, p0, Ll4/a;->J:Lo4/a;

    iget-object v1, p0, Ll4/a;->L:Ljava/util/concurrent/Executor;

    iget-object v2, v0, Li4/e;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-lez v2, :cond_0

    new-instance v2, LT3/e;

    invoke-direct {v2}, LT3/e;-><init>()V

    new-instance v3, LC/g;

    const/16 v4, 0xf

    invoke-direct {v3, v0, v4, v2}, LC/g;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object v0, v0, Li4/e;->a:Ljava/lang/Object;

    check-cast v0, LD/j;

    invoke-virtual {v0, v3, v1}, LD/j;->i(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_1
    monitor-exit p0

    return-void

    :goto_0
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method
