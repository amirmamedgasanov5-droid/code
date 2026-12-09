.class public final Lz/K;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/F;


# instance fields
.field public final I:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final J:LL/e;

.field public final K:Ljava/util/concurrent/Executor;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;LL/e;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lz/K;->I:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lz/K;->K:Ljava/util/concurrent/Executor;

    iput-object p2, p0, Lz/K;->J:LL/e;

    return-void
.end method


# virtual methods
.method public final s(Ljava/lang/Object;)V
    .locals 2

    check-cast p1, Lz/L;

    new-instance v0, Ly/p;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1, p1}, Ly/p;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    iget-object p1, p0, Lz/K;->K:Ljava/util/concurrent/Executor;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
