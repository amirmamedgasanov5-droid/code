.class public abstract LU4/y;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LZ4/u;

.field public static final b:LZ4/u;

.field public static final c:LZ4/u;

.field public static final d:LZ4/u;

.field public static final e:LZ4/u;

.field public static final f:LZ4/u;

.field public static final g:LZ4/u;

.field public static final h:LZ4/u;

.field public static final i:LU4/I;

.field public static final j:LU4/I;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, LZ4/u;

    const-string v1, "RESUME_TOKEN"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->a:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "REMOVED_TASK"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->b:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "CLOSED_EMPTY"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->c:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "COMPLETING_ALREADY"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->d:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "COMPLETING_WAITING_CHILDREN"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->e:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "COMPLETING_RETRY"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->f:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "TOO_LATE_TO_CANCEL"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->g:LZ4/u;

    new-instance v0, LZ4/u;

    const-string v1, "SEALED"

    invoke-direct {v0, v2, v1}, LZ4/u;-><init>(ILjava/lang/String;)V

    sput-object v0, LU4/y;->h:LZ4/u;

    new-instance v0, LU4/I;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, LU4/I;-><init>(Z)V

    sput-object v0, LU4/y;->i:LU4/I;

    new-instance v0, LU4/I;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LU4/I;-><init>(Z)V

    sput-object v0, LU4/y;->j:LU4/I;

    return-void
.end method

.method public static final A(Lv1/d;)Ljava/lang/Object;
    .locals 7

    iget-object v0, p0, LD4/c;->J:LB4/i;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-static {v0}, LU4/y;->g(LB4/i;)V

    invoke-static {p0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p0

    instance-of v1, p0, LZ4/g;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v2, p0

    check-cast v2, LZ4/g;

    :cond_0
    sget-object p0, Lx4/n;->a:Lx4/n;

    sget-object v1, LC4/a;->I:LC4/a;

    if-nez v2, :cond_1

    move-object v0, p0

    goto :goto_1

    :cond_1
    iget-object v3, v2, LZ4/g;->L:LU4/s;

    invoke-virtual {v3}, LU4/s;->A()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    iput-object p0, v2, LZ4/g;->N:Ljava/lang/Object;

    iput v5, v2, LU4/E;->K:I

    invoke-virtual {v3, v0, v2}, LU4/s;->z(LB4/i;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    new-instance v4, LU4/A0;

    sget-object v6, LU4/A0;->J:LU4/t;

    invoke-direct {v4, v6}, LB4/a;-><init>(LB4/h;)V

    invoke-interface {v0, v4}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object v0

    iput-object p0, v2, LZ4/g;->N:Ljava/lang/Object;

    iput v5, v2, LU4/E;->K:I

    invoke-virtual {v3, v0, v2}, LU4/s;->z(LB4/i;Ljava/lang/Runnable;)V

    :goto_0
    move-object v0, v1

    :goto_1
    if-ne v0, v1, :cond_3

    return-object v0

    :cond_3
    return-object p0
.end method

.method public static final a(LB4/i;)LZ4/d;
    .locals 3

    new-instance v0, LZ4/d;

    sget-object v1, LU4/t;->J:LU4/t;

    invoke-interface {p0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v1, LU4/b0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, LU4/b0;-><init>(LU4/Y;)V

    invoke-interface {p0, v1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p0

    :goto_0
    invoke-direct {v0, p0}, LZ4/d;-><init>(LB4/i;)V

    return-object v0
.end method

.method public static final b(LD4/c;)V
    .locals 4

    instance-of v0, p0, LU4/C;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, LU4/C;

    iget v1, v0, LU4/C;->M:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LU4/C;->M:I

    goto :goto_0

    :cond_0
    new-instance v0, LU4/C;

    invoke-direct {v0, p0}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p0, v0, LU4/C;->L:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LU4/C;->M:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-eq v2, v3, :cond_1

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p0}, LP3/g5;->b(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p0}, LP3/g5;->b(Ljava/lang/Object;)V

    iput v3, v0, LU4/C;->M:I

    new-instance p0, LU4/g;

    invoke-static {v0}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object v0

    invoke-direct {p0, v3, v0}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {p0}, LU4/g;->p()V

    invoke-virtual {p0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    return-void

    :cond_3
    :goto_1
    new-instance p0, LD2/c;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method public static final c(LU4/w;Ljava/util/concurrent/CancellationException;)V
    .locals 2

    invoke-interface {p0}, LU4/w;->f()LB4/i;

    move-result-object v0

    sget-object v1, LU4/t;->J:LU4/t;

    invoke-interface {v0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/Y;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Scope cannot be cancelled because it does not have a job: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final d(LU4/Y;LD4/j;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    invoke-interface {p0, v0}, LU4/Y;->c(Ljava/util/concurrent/CancellationException;)V

    invoke-interface {p0, p1}, LU4/Y;->k(LD4/c;)Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lx4/n;->a:Lx4/n;

    :goto_0
    return-object p0
.end method

.method public static final e(LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 2

    new-instance v0, LZ4/r;

    invoke-interface {p1}, LB4/d;->q()LB4/i;

    move-result-object v1

    invoke-direct {v0, p1, v1}, LZ4/r;-><init>(LB4/d;LB4/i;)V

    invoke-static {v0, v0, p0}, LO3/s4;->a(LZ4/r;LZ4/r;LK4/e;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final f(JLB4/d;)Ljava/lang/Object;
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    sget-object v1, Lx4/n;->a:Lx4/n;

    if-gtz v0, :cond_0

    return-object v1

    :cond_0
    new-instance v0, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v2, 0x1

    invoke-direct {v0, v2, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v0}, LU4/g;->p()V

    const-wide v2, 0x7fffffffffffffffL

    cmp-long p2, p0, v2

    if-gez p2, :cond_1

    iget-object p2, v0, LU4/g;->M:LB4/i;

    invoke-static {p2}, LU4/y;->i(LB4/i;)LU4/B;

    move-result-object p2

    invoke-interface {p2, p0, p1, v0}, LU4/B;->q(JLU4/g;)V

    :cond_1
    invoke-virtual {v0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p0

    sget-object p1, LC4/a;->I:LC4/a;

    if-ne p0, p1, :cond_2

    return-object p0

    :cond_2
    return-object v1
.end method

.method public static final g(LB4/i;)V
    .locals 1

    sget-object v0, LU4/t;->J:LU4/t;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, LU4/Y;

    if-eqz p0, :cond_1

    invoke-interface {p0}, LU4/Y;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, LU4/Y;->g()Ljava/util/concurrent/CancellationException;

    move-result-object p0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public static final h(LB4/i;LB4/i;Z)LB4/i;
    .locals 4

    sget-object p2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v0, LU4/p;->K:LU4/p;

    invoke-interface {p0, v0, p2}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {p1, v0, p2}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-nez v1, :cond_0

    if-nez p2, :cond_0

    invoke-interface {p0, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p0

    return-object p0

    :cond_0
    sget-object v0, LB4/j;->I:LB4/j;

    new-instance v1, LU4/p;

    const/4 v2, 0x2

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, LU4/p;-><init>(II)V

    invoke-interface {p0, v1, v0}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LB4/i;

    if-eqz p2, :cond_1

    check-cast p1, LB4/i;

    sget-object p2, LU4/p;->J:LU4/p;

    invoke-interface {p1, p2, v0}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :cond_1
    check-cast p1, LB4/i;

    invoke-interface {p0, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p0

    return-object p0
.end method

.method public static final i(LB4/i;)LU4/B;
    .locals 1

    sget-object v0, LB4/e;->I:LB4/e;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    instance-of v0, p0, LU4/B;

    if-eqz v0, :cond_0

    check-cast p0, LU4/B;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    sget-object p0, LU4/A;->a:LU4/B;

    :cond_1
    return-object p0
.end method

.method public static final j(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final k(LB4/i;)LU4/Y;
    .locals 3

    sget-object v0, LU4/t;->J:LU4/t;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/Y;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Current context doesn\'t contain Job in it: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final l(LB4/d;)LU4/g;
    .locals 6

    instance-of v0, p0, LZ4/g;

    if-nez v0, :cond_0

    new-instance v0, LU4/g;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p0}, LU4/g;-><init>(ILB4/d;)V

    return-object v0

    :cond_0
    move-object v0, p0

    check-cast v0, LZ4/g;

    :cond_1
    :goto_0
    sget-object v1, LZ4/g;->P:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    sget-object v3, LZ4/a;->d:LZ4/u;

    const/4 v4, 0x0

    if-nez v2, :cond_2

    invoke-virtual {v1, v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v4

    goto :goto_1

    :cond_2
    instance-of v5, v2, LU4/g;

    if-eqz v5, :cond_8

    :cond_3
    invoke-virtual {v1, v0, v2, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    check-cast v2, LU4/g;

    :goto_1
    if-eqz v2, :cond_6

    sget-object v0, LU4/g;->O:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, LU4/m;

    if-eqz v3, :cond_4

    check-cast v1, LU4/m;

    iget-object v1, v1, LU4/m;->d:Ljava/lang/Object;

    if-eqz v1, :cond_4

    invoke-virtual {v2}, LU4/g;->l()V

    goto :goto_2

    :cond_4
    const v1, 0x1fffffff

    sget-object v3, LU4/g;->N:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->set(Ljava/lang/Object;I)V

    sget-object v1, LU4/b;->a:LU4/b;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v4, v2

    :goto_2
    if-nez v4, :cond_5

    goto :goto_3

    :cond_5
    return-object v4

    :cond_6
    :goto_3
    new-instance v0, LU4/g;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, LU4/g;-><init>(ILB4/d;)V

    return-object v0

    :cond_7
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v2, :cond_3

    goto :goto_0

    :cond_8
    if-eq v2, v3, :cond_1

    instance-of v1, v2, Ljava/lang/Throwable;

    if-eqz v1, :cond_9

    goto :goto_0

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Inconsistent state "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static final m(LB4/i;Ljava/lang/Throwable;)V
    .locals 3

    :try_start_0
    sget-object v0, LU4/t;->I:LU4/t;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/u;

    if-eqz v0, :cond_0

    invoke-interface {v0, p0, p1}, LU4/u;->t(LB4/i;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, LZ4/a;->d(LB4/i;Ljava/lang/Throwable;)V

    return-void

    :goto_0
    if-ne p1, v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Exception while trying to handle coroutine exception"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {v1, p1}, LP3/e5;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    move-object p1, v1

    :goto_1
    invoke-static {p0, p1}, LZ4/a;->d(LB4/i;Ljava/lang/Throwable;)V

    return-void
.end method

.method public static n(LU4/Y;ZLU4/c0;I)LU4/G;
    .locals 10

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move p1, v1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const/4 v1, 0x1

    :cond_1
    instance-of p3, p0, LU4/h0;

    if-eqz p3, :cond_2

    check-cast p0, LU4/h0;

    invoke-virtual {p0, p1, v1, p2}, LU4/h0;->U(ZZLU4/W;)LU4/G;

    move-result-object p0

    goto :goto_0

    :cond_2
    new-instance p3, LT/d;

    const-string v7, "invoke(Ljava/lang/Throwable;)V"

    const/4 v8, 0x0

    const/4 v3, 0x1

    const-class v5, LU4/W;

    const-string v6, "invoke"

    const/4 v9, 0x3

    move-object v2, p3

    move-object v4, p2

    invoke-direct/range {v2 .. v9}, LT/d;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-interface {p0, p1, v1, p3}, LU4/Y;->h(ZZLT/d;)LU4/G;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static final o(LB4/i;)Z
    .locals 1

    sget-object v0, LU4/t;->J:LU4/t;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, LU4/Y;

    if-eqz p0, :cond_0

    invoke-interface {p0}, LU4/Y;->d()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public static final p(LU4/w;)Z
    .locals 1

    invoke-interface {p0}, LU4/w;->f()LB4/i;

    move-result-object p0

    sget-object v0, LU4/t;->J:LU4/t;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p0

    check-cast p0, LU4/Y;

    if-eqz p0, :cond_0

    invoke-interface {p0}, LU4/Y;->d()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public static final q(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method public static r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;
    .locals 1

    and-int/lit8 v0, p4, 0x1

    if-eqz v0, :cond_0

    sget-object p1, LB4/j;->I:LB4/j;

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    sget-object p2, LU4/x;->I:LU4/x;

    :cond_1
    invoke-interface {p0}, LU4/w;->f()LB4/i;

    move-result-object p0

    const/4 p4, 0x1

    invoke-static {p0, p1, p4}, LU4/y;->h(LB4/i;LB4/i;Z)LB4/i;

    move-result-object p0

    sget-object p1, LU4/F;->a:Lb5/e;

    if-eq p0, p1, :cond_2

    sget-object v0, LB4/e;->I:LB4/e;

    invoke-interface {p0, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    if-nez v0, :cond_2

    invoke-interface {p0, p1}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p0

    :cond_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, LU4/x;->J:LU4/x;

    if-ne p2, p1, :cond_3

    new-instance p1, LU4/i0;

    invoke-direct {p1, p0, p3}, LU4/i0;-><init>(LB4/i;LK4/e;)V

    goto :goto_0

    :cond_3
    new-instance p1, LU4/o0;

    invoke-direct {p1, p0, p4}, LU4/a;-><init>(LB4/i;Z)V

    :goto_0
    invoke-virtual {p1, p2, p1, p3}, LU4/a;->i0(LU4/x;LU4/a;LK4/e;)V

    return-object p1
.end method

.method public static final s(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p0, LU4/n;

    if-eqz v0, :cond_0

    check-cast p0, LU4/n;

    iget-object p0, p0, LU4/n;->a:Ljava/lang/Throwable;

    invoke-static {p0}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static final t(LU4/g;LB4/d;Z)V
    .locals 2

    sget-object v0, LU4/g;->O:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, LU4/g;->e(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {v1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, LU4/g;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_0
    if-eqz p2, :cond_5

    const-string p2, "null cannot be cast to non-null type kotlinx.coroutines.internal.DispatchedContinuation<T of kotlinx.coroutines.DispatchedTaskKt.resume>"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, LZ4/g;

    iget-object p2, p1, LZ4/g;->M:LD4/c;

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v0

    iget-object p1, p1, LZ4/g;->O:Ljava/lang/Object;

    invoke-static {v0, p1}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    sget-object v1, LZ4/a;->f:LZ4/u;

    if-eq p1, v1, :cond_1

    invoke-static {p2, v0, p1}, LU4/y;->x(LB4/d;LB4/i;Ljava/lang/Object;)LU4/x0;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    :try_start_0
    invoke-virtual {p2, p0}, LD4/a;->y(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, LU4/x0;->j0()Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_2
    invoke-static {v0, p1}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    goto :goto_2

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, LU4/x0;->j0()Z

    move-result p2

    if-eqz p2, :cond_4

    :cond_3
    invoke-static {v0, p1}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    :cond_4
    throw p0

    :cond_5
    invoke-interface {p1, p0}, LB4/d;->y(Ljava/lang/Object;)V

    :cond_6
    :goto_2
    return-void
.end method

.method public static final u(LU4/u0;LK4/e;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LZ4/r;->L:LB4/d;

    invoke-interface {v0}, LB4/d;->q()LB4/i;

    move-result-object v0

    invoke-static {v0}, LU4/y;->i(LB4/i;)LU4/B;

    move-result-object v0

    iget-wide v1, p0, LU4/u0;->M:J

    iget-object v3, p0, LU4/a;->K:LB4/i;

    invoke-interface {v0, v1, v2, p0, v3}, LU4/B;->f(JLU4/u0;LB4/i;)LU4/G;

    move-result-object v0

    new-instance v1, LU4/H;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, LU4/H;-><init>(ILjava/lang/Object;)V

    const/4 v0, 0x3

    invoke-static {p0, v2, v1, v0}, LU4/y;->n(LU4/Y;ZLU4/c0;I)LU4/G;

    :try_start_0
    instance-of v0, p1, LD4/a;

    if-nez v0, :cond_0

    invoke-static {p1, p0, p0}, LO3/v;->c(LK4/e;Ljava/lang/Object;LB4/d;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    invoke-static {v0, p1}, Lkotlin/jvm/internal/x;->c(ILjava/lang/Object;)V

    invoke-interface {p1, p0, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :goto_0
    new-instance v0, LU4/n;

    invoke-direct {v0, p1, v2}, LU4/n;-><init>(Ljava/lang/Throwable;Z)V

    move-object p1, v0

    :goto_1
    sget-object v0, LC4/a;->I:LC4/a;

    if-ne p1, v0, :cond_1

    goto :goto_3

    :cond_1
    invoke-virtual {p0, p1}, LU4/h0;->W(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, LU4/y;->e:LZ4/u;

    if-ne v1, v2, :cond_2

    goto :goto_3

    :cond_2
    instance-of v0, v1, LU4/n;

    if-eqz v0, :cond_5

    check-cast v1, LU4/n;

    iget-object v0, v1, LU4/n;->a:Ljava/lang/Throwable;

    instance-of v1, v0, LU4/t0;

    if-eqz v1, :cond_4

    move-object v1, v0

    check-cast v1, LU4/t0;

    iget-object v1, v1, LU4/t0;->I:LU4/u0;

    if-ne v1, p0, :cond_4

    instance-of p0, p1, LU4/n;

    if-nez p0, :cond_3

    goto :goto_2

    :cond_3
    check-cast p1, LU4/n;

    iget-object p0, p1, LU4/n;->a:Ljava/lang/Throwable;

    throw p0

    :cond_4
    throw v0

    :cond_5
    invoke-static {v1}, LU4/y;->w(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_2
    move-object v0, p1

    :goto_3
    return-object v0
.end method

.method public static final v(LB4/d;)Ljava/lang/String;
    .locals 3

    instance-of v0, p0, LZ4/g;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_0
    const/16 v0, 0x40

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, LU4/y;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    invoke-static {v1}, LP3/g5;->a(Ljava/lang/Throwable;)Lx4/h;

    move-result-object v1

    :goto_0
    invoke-static {v1}, Lx4/i;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, LU4/y;->j(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    move-object p0, v1

    check-cast p0, Ljava/lang/String;

    :goto_2
    return-object p0
.end method

.method public static final w(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    instance-of v0, p0, LU4/U;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, LU4/U;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    iget-object v0, v0, LU4/U;->a:LU4/T;

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move-object p0, v0

    :cond_2
    :goto_1
    return-object p0
.end method

.method public static final x(LB4/d;LB4/i;Ljava/lang/Object;)LU4/x0;
    .locals 2

    instance-of v0, p0, LD4/d;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    sget-object v0, LU4/y0;->I:LU4/y0;

    invoke-interface {p1, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    if-eqz v0, :cond_4

    check-cast p0, LD4/d;

    :cond_1
    instance-of v0, p0, LU4/D;

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-interface {p0}, LD4/d;->a()LD4/d;

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    instance-of v0, p0, LU4/x0;

    if-eqz v0, :cond_1

    move-object v1, p0

    check-cast v1, LU4/x0;

    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {v1, p1, p2}, LU4/x0;->k0(LB4/i;Ljava/lang/Object;)V

    :cond_4
    return-object v1
.end method

.method public static final y(LB4/i;LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 4

    invoke-interface {p2}, LB4/d;->q()LB4/i;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    sget-object v2, LU4/p;->K:LU4/p;

    invoke-interface {p0, v2, v1}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-interface {v0, p0}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {v0, p0, v2}, LU4/y;->h(LB4/i;LB4/i;Z)LB4/i;

    move-result-object p0

    :goto_0
    invoke-static {p0}, LU4/y;->g(LB4/i;)V

    if-ne p0, v0, :cond_1

    new-instance v0, LZ4/r;

    invoke-direct {v0, p2, p0}, LZ4/r;-><init>(LB4/d;LB4/i;)V

    invoke-static {v0, v0, p1}, LO3/s4;->a(LZ4/r;LZ4/r;LK4/e;)Ljava/lang/Object;

    move-result-object p0

    goto :goto_1

    :cond_1
    sget-object v1, LB4/e;->I:LB4/e;

    invoke-interface {p0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v3

    invoke-interface {v0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    invoke-static {v3, v0}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, LU4/x0;

    invoke-direct {v0, p2, p0}, LU4/x0;-><init>(LB4/d;LB4/i;)V

    const/4 p0, 0x0

    iget-object p2, v0, LU4/a;->K:LB4/i;

    invoke-static {p2, p0}, LZ4/a;->m(LB4/i;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :try_start_0
    invoke-static {v0, v0, p1}, LO3/s4;->a(LZ4/r;LZ4/r;LK4/e;)Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-static {p2, p0}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    move-object p0, p1

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {p2, p0}, LZ4/a;->g(LB4/i;Ljava/lang/Object;)V

    throw p1

    :cond_2
    new-instance v0, LU4/D;

    invoke-direct {v0, p2, p0}, LZ4/r;-><init>(LB4/d;LB4/i;)V

    invoke-static {p1, v0, v0}, LO3/p4;->a(LK4/e;LU4/a;LU4/a;)V

    :cond_3
    sget-object p0, LU4/D;->M:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->get(Ljava/lang/Object;)I

    move-result p1

    if-eqz p1, :cond_6

    const/4 p0, 0x2

    if-ne p1, p0, :cond_5

    invoke-virtual {v0}, LU4/h0;->Q()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, LU4/y;->w(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    instance-of p1, p0, LU4/n;

    if-nez p1, :cond_4

    goto :goto_1

    :cond_4
    check-cast p0, LU4/n;

    iget-object p0, p0, LU4/n;->a:Ljava/lang/Throwable;

    throw p0

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Already suspended"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    const/4 p1, 0x1

    invoke-virtual {p0, v0, v2, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->compareAndSet(Ljava/lang/Object;II)Z

    move-result p0

    if-eqz p0, :cond_3

    sget-object p0, LC4/a;->I:LC4/a;

    :goto_1
    return-object p0
.end method

.method public static final z(JLK4/e;LD4/c;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, LU4/v0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, LU4/v0;

    iget v1, v0, LU4/v0;->O:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, LU4/v0;->O:I

    goto :goto_0

    :cond_0
    new-instance v0, LU4/v0;

    invoke-direct {v0, p3}, LD4/c;-><init>(LB4/d;)V

    :goto_0
    iget-object p3, v0, LU4/v0;->N:Ljava/lang/Object;

    sget-object v1, LC4/a;->I:LC4/a;

    iget v2, v0, LU4/v0;->O:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, LU4/v0;->M:Lkotlin/jvm/internal/u;

    iget-object p1, v0, LU4/v0;->L:LK4/e;

    check-cast p1, LK4/e;

    :try_start_0
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch LU4/t0; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, LP3/g5;->b(Ljava/lang/Object;)V

    const-wide/16 v5, 0x0

    cmp-long p3, p0, v5

    if-gtz p3, :cond_3

    return-object v3

    :cond_3
    new-instance p3, Lkotlin/jvm/internal/u;

    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    :try_start_1
    iput-object p2, v0, LU4/v0;->L:LK4/e;

    iput-object p3, v0, LU4/v0;->M:Lkotlin/jvm/internal/u;

    iput v4, v0, LU4/v0;->O:I

    new-instance v2, LU4/u0;

    invoke-direct {v2, p0, p1, v0}, LU4/u0;-><init>(JLU4/v0;)V

    iput-object v2, p3, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    invoke-static {v2, p2}, LU4/y;->u(LU4/u0;LK4/e;)Ljava/lang/Object;

    move-result-object p3
    :try_end_1
    .catch LU4/t0; {:try_start_1 .. :try_end_1} :catch_1

    if-ne p3, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    return-object p3

    :catch_1
    move-exception p1

    move-object p0, p3

    :goto_2
    iget-object p2, p1, LU4/t0;->I:LU4/u0;

    iget-object p0, p0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-ne p2, p0, :cond_5

    return-object v3

    :cond_5
    throw p1
.end method
