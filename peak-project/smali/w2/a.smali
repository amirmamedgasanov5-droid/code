.class public final Lw2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final P:Ljava/util/concurrent/ThreadPoolExecutor;

.field public static Q:LK3/d;


# instance fields
.field public final I:LB/b;

.field public final J:Lw2/b;

.field public volatile K:I

.field public final L:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final M:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final N:Ljava/util/concurrent/CountDownLatch;

.field public final synthetic O:Lq3/d;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    new-instance v7, LB/g;

    const/4 v0, 0x2

    invoke-direct {v7, v0}, LB/g;-><init>(I)V

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0xa

    invoke-direct {v6, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v1, 0x5

    const/16 v2, 0x80

    const-wide/16 v3, 0x1

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v8, Lw2/a;->P:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method public constructor <init>(Lq3/d;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw2/a;->O:Lq3/d;

    const/4 p1, 0x1

    iput p1, p0, Lw2/a;->K:I

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lw2/a;->L:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lw2/a;->M:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, LB/b;

    const/4 v1, 0x4

    invoke-direct {v0, v1, p0}, LB/b;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, Lw2/a;->I:LB/b;

    new-instance v1, Lw2/b;

    invoke-direct {v1, p0, v0}, Lw2/b;-><init>(Lw2/a;LB/b;)V

    iput-object v1, p0, Lw2/a;->J:Lw2/b;

    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v0, p1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    iput-object v0, p0, Lw2/a;->N:Ljava/util/concurrent/CountDownLatch;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 5

    const-class v0, Lw2/a;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lw2/a;->Q:LK3/d;

    if-nez v1, :cond_0

    new-instance v1, LK3/d;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v4}, LK3/d;-><init>(Landroid/os/Looper;IZ)V

    sput-object v1, Lw2/a;->Q:LK3/d;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_0
    :goto_0
    sget-object v1, Lw2/a;->Q:LK3/d;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    new-instance v0, Lw2/c;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lw2/c;-><init>(Lw2/a;[Ljava/lang/Object;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final run()V
    .locals 1

    iget-object v0, p0, Lw2/a;->O:Lq3/d;

    invoke-virtual {v0}, Lq3/d;->b()V

    return-void
.end method
