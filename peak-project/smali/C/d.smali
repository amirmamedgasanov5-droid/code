.class public LC/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LW3/a;


# instance fields
.field public final I:LW3/a;

.field public J:LI1/i;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    new-instance v0, Lh4/c;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, Lh4/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, LO3/D2;->a(LI1/j;)LI1/l;

    move-result-object v0

    iput-object v0, p0, LC/d;->I:LW3/a;

    return-void
.end method

.method public constructor <init>(LW3/a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3
    iput-object p1, p0, LC/d;->I:LW3/a;

    return-void
.end method

.method public static b(LW3/a;)LC/d;
    .locals 1

    instance-of v0, p0, LC/d;

    if-eqz v0, :cond_0

    check-cast p0, LC/d;

    goto :goto_0

    :cond_0
    new-instance v0, LC/d;

    invoke-direct {v0, p0}, LC/d;-><init>(LW3/a;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .locals 1

    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0, p1, p2}, LW3/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public cancel(Z)Z
    .locals 1

    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    move-result p1

    return p1
.end method

.method public get()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 1

    .line 2
    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/concurrent/Future;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final isCancelled()Z
    .locals 1

    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result v0

    return v0
.end method

.method public final isDone()Z
    .locals 1

    iget-object v0, p0, LC/d;->I:LW3/a;

    invoke-interface {v0}, Ljava/util/concurrent/Future;->isDone()Z

    move-result v0

    return v0
.end method
