.class public final LW4/k;
.super LZ4/s;
.source "SourceFile"


# instance fields
.field public final e:LW4/c;

.field public final synthetic f:Ljava/util/concurrent/atomic/AtomicReferenceArray;


# direct methods
.method public constructor <init>(JLW4/k;LW4/c;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p5}, LZ4/s;-><init>(JLZ4/s;I)V

    iput-object p4, p0, LW4/k;->e:LW4/c;

    new-instance p1, Ljava/util/concurrent/atomic/AtomicReferenceArray;

    sget p2, LW4/e;->b:I

    mul-int/lit8 p2, p2, 0x2

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;-><init>(I)V

    iput-object p1, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    return-void
.end method


# virtual methods
.method public final f()I
    .locals 1

    sget v0, LW4/e;->b:I

    return v0
.end method

.method public final g(ILB4/i;)V
    .locals 6

    sget v0, LW4/e;->b:I

    if-lt p1, v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    sub-int/2addr p1, v0

    :cond_1
    iget-object v0, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 v2, p1, 0x2

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-virtual {p0, p1}, LW4/k;->k(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, LU4/z0;

    iget-object v4, p0, LW4/k;->e:LW4/c;

    const/4 v5, 0x0

    if-nez v3, :cond_b

    instance-of v3, v2, LW4/r;

    if-eqz v3, :cond_3

    goto :goto_4

    :cond_3
    sget-object v3, LW4/e;->j:LZ4/u;

    if-eq v2, v3, :cond_9

    sget-object v3, LW4/e;->k:LZ4/u;

    if-ne v2, v3, :cond_4

    goto :goto_3

    :cond_4
    sget-object v3, LW4/e;->g:LZ4/u;

    if-eq v2, v3, :cond_2

    sget-object v3, LW4/e;->f:LZ4/u;

    if-ne v2, v3, :cond_5

    goto :goto_1

    :cond_5
    sget-object p1, LW4/e;->i:LZ4/u;

    if-eq v2, p1, :cond_8

    sget-object p1, LW4/e;->d:LZ4/u;

    if-ne v2, p1, :cond_6

    goto :goto_2

    :cond_6
    sget-object p1, LW4/e;->l:LZ4/u;

    if-ne v2, p1, :cond_7

    return-void

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "unexpected state: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    :goto_2
    return-void

    :cond_9
    :goto_3
    invoke-virtual {p0, p1, v5}, LW4/k;->m(ILjava/lang/Object;)V

    if-eqz v1, :cond_a

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object p1, v4, LW4/c;->J:LK4/c;

    if-eqz p1, :cond_a

    invoke-static {p1, v0, v5}, LZ4/a;->a(LK4/c;Ljava/lang/Object;LD2/c;)LD2/c;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-static {p2, p1}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    :cond_a
    return-void

    :cond_b
    :goto_4
    if-eqz v1, :cond_c

    sget-object v3, LW4/e;->j:LZ4/u;

    goto :goto_5

    :cond_c
    sget-object v3, LW4/e;->k:LZ4/u;

    :goto_5
    invoke-virtual {p0, v2, p1, v3}, LW4/k;->j(Ljava/lang/Object;ILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, p1, v5}, LW4/k;->m(ILjava/lang/Object;)V

    xor-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, p1, v2}, LW4/k;->l(IZ)V

    if-eqz v1, :cond_d

    invoke-static {v4}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object p1, v4, LW4/c;->J:LK4/c;

    if-eqz p1, :cond_d

    invoke-static {p1, v0, v5}, LZ4/a;->a(LK4/c;Ljava/lang/Object;LD2/c;)LD2/c;

    move-result-object p1

    if-eqz p1, :cond_d

    invoke-static {p2, p1}, LU4/y;->m(LB4/i;Ljava/lang/Throwable;)V

    :cond_d
    return-void
.end method

.method public final j(Ljava/lang/Object;ILjava/lang/Object;)Z
    .locals 3

    iget-object v0, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p2, p2, 0x2

    const/4 v1, 0x1

    add-int/2addr p2, v1

    :cond_0
    invoke-virtual {v0, p2, p1, p3}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->compareAndSet(ILjava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, p1, :cond_0

    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final k(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final l(IZ)V
    .locals 4

    if-eqz p2, :cond_0

    iget-object p2, p0, LW4/k;->e:LW4/c;

    invoke-static {p2}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    sget v0, LW4/e;->b:I

    int-to-long v0, v0

    iget-wide v2, p0, LZ4/s;->c:J

    mul-long/2addr v2, v0

    int-to-long v0, p1

    add-long/2addr v2, v0

    invoke-virtual {p2, v2, v3}, LW4/c;->E(J)V

    :cond_0
    invoke-virtual {p0}, LZ4/s;->h()V

    return-void
.end method

.method public final m(ILjava/lang/Object;)V
    .locals 1

    iget-object v0, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p1, p1, 0x2

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    return-void
.end method

.method public final n(ILZ4/u;)V
    .locals 1

    iget-object v0, p0, LW4/k;->f:Ljava/util/concurrent/atomic/AtomicReferenceArray;

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceArray;->set(ILjava/lang/Object;)V

    return-void
.end method
