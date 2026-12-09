.class public final LU4/g0;
.super LZ4/b;
.source "SourceFile"


# instance fields
.field public final b:LU4/c0;

.field public c:LU4/j0;

.field public final synthetic d:LU4/h0;

.field public final synthetic e:LU4/T;


# direct methods
.method public constructor <init>(LU4/c0;LU4/h0;LU4/T;)V
    .locals 0

    iput-object p2, p0, LU4/g0;->d:LU4/h0;

    iput-object p3, p0, LU4/g0;->e:LU4/T;

    invoke-direct {p0}, LZ4/b;-><init>()V

    iput-object p1, p0, LU4/g0;->b:LU4/c0;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    check-cast p1, LZ4/j;

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iget-object v0, p0, LU4/g0;->b:LU4/c0;

    if-eqz p2, :cond_1

    move-object v1, v0

    goto :goto_1

    :cond_1
    iget-object v1, p0, LU4/g0;->c:LU4/j0;

    :goto_1
    if-eqz v1, :cond_4

    sget-object v2, LZ4/j;->I:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_2
    invoke-virtual {v2, p1, p0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    if-eqz p2, :cond_4

    iget-object p1, p0, LU4/g0;->c:LU4/j0;

    invoke-static {p1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v0, p1}, LZ4/j;->g(LZ4/j;)V

    goto :goto_2

    :cond_3
    invoke-virtual {v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eq v3, p0, :cond_2

    :cond_4
    :goto_2
    return-void
.end method

.method public final c(Ljava/lang/Object;)LZ4/u;
    .locals 1

    check-cast p1, LZ4/j;

    iget-object p1, p0, LU4/g0;->d:LU4/h0;

    invoke-virtual {p1}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, LU4/g0;->e:LU4/T;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    sget-object p1, LZ4/a;->e:LZ4/u;

    :goto_0
    return-object p1
.end method
