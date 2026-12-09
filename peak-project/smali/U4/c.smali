.class public final LU4/c;
.super LU4/a;
.source "SourceFile"


# instance fields
.field public final L:Ljava/lang/Thread;

.field public final M:LU4/O;


# direct methods
.method public constructor <init>(LB4/i;Ljava/lang/Thread;LU4/O;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, LU4/a;-><init>(LB4/i;Z)V

    iput-object p2, p0, LU4/c;->L:Ljava/lang/Thread;

    iput-object p3, p0, LU4/c;->M:LU4/O;

    return-void
.end method


# virtual methods
.method public final w(Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    iget-object v0, p0, LU4/c;->L:Ljava/lang/Thread;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_0
    return-void
.end method
