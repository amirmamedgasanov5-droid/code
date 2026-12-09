.class public abstract LD4/c;
.super LD4/a;
.source "SourceFile"


# instance fields
.field public final J:LB4/i;

.field public transient K:LB4/d;


# direct methods
.method public constructor <init>(LB4/d;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 3
    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, p1, v0}, LD4/c;-><init>(LB4/d;LB4/i;)V

    return-void
.end method

.method public constructor <init>(LB4/d;LB4/i;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, LD4/a;-><init>(LB4/d;)V

    .line 2
    iput-object p2, p0, LD4/c;->J:LB4/i;

    return-void
.end method


# virtual methods
.method public i()V
    .locals 4

    iget-object v0, p0, LD4/c;->K:LB4/d;

    if-eqz v0, :cond_2

    if-eq v0, p0, :cond_2

    invoke-virtual {p0}, LD4/c;->q()LB4/i;

    move-result-object v1

    sget-object v2, LB4/e;->I:LB4/e;

    invoke-interface {v1, v2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    check-cast v1, LB4/f;

    check-cast v0, LZ4/g;

    :cond_0
    sget-object v1, LZ4/g;->P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, LZ4/a;->d:LZ4/u;

    if-eq v2, v3, :cond_0

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, LU4/g;

    if-eqz v1, :cond_1

    check-cast v0, LU4/g;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {v0}, LU4/g;->l()V

    :cond_2
    sget-object v0, LD4/b;->I:LD4/b;

    iput-object v0, p0, LD4/c;->K:LB4/d;

    return-void
.end method

.method public q()LB4/i;
    .locals 1

    iget-object v0, p0, LD4/c;->J:LB4/i;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    return-object v0
.end method
