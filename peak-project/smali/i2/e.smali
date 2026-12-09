.class public final Li2/e;
.super LO3/H4;
.source "SourceFile"


# instance fields
.field public final synthetic a:Li2/f;


# direct methods
.method public constructor <init>(Li2/f;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li2/e;->a:Li2/f;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, Li2/e;->a:Li2/f;

    iget-object v0, v0, Li2/f;->a:Li2/i;

    invoke-virtual {v0, p1}, Li2/i;->f(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final b(LI0/a;)V
    .locals 6

    iget-object v0, p0, Li2/e;->a:Li2/f;

    iput-object p1, v0, Li2/f;->c:LI0/a;

    new-instance p1, LB/d;

    iget-object v1, v0, Li2/f;->c:LI0/a;

    iget-object v2, v0, Li2/f;->a:Li2/i;

    iget-object v3, v2, Li2/i;->g:Lg4/a;

    iget-object v2, v2, Li2/i;->i:Li2/d;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x22

    if-lt v4, v5, :cond_0

    invoke-static {}, Li2/m;->a()Ljava/util/Set;

    move-result-object v4

    goto :goto_0

    :cond_0
    invoke-static {}, LO3/I4;->a()Ljava/util/Set;

    move-result-object v4

    :goto_0
    invoke-direct {p1, v1, v3, v2, v4}, LB/d;-><init>(LI0/a;Lg4/a;Li2/d;Ljava/util/Set;)V

    iput-object p1, v0, Li2/f;->b:LB/d;

    iget-object p1, v0, Li2/f;->a:Li2/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Li2/i;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    const/4 v1, 0x1

    :try_start_0
    iput v1, p1, Li2/i;->c:I

    iget-object v1, p1, Li2/i;->b:LO/g;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v1, p1, Li2/i;->b:LO/g;

    invoke-virtual {v1}, LO/g;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v1, p1, Li2/i;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    iget-object v1, p1, Li2/i;->d:Landroid/os/Handler;

    new-instance v2, LR1/a;

    iget p1, p1, Li2/i;->c:I

    const/4 v3, 0x0

    invoke-direct {v2, v0, p1, v3}, LR1/a;-><init>(Ljava/util/List;ILjava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v0

    iget-object p1, p1, Li2/i;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    throw v0
.end method
