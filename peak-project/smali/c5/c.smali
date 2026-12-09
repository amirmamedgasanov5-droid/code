.class public final Lc5/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LU4/f;
.implements LU4/z0;


# instance fields
.field public final I:LU4/g;

.field public final J:Ljava/lang/Object;

.field public final synthetic K:Lc5/d;


# direct methods
.method public constructor <init>(Lc5/d;LU4/g;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc5/c;->K:Lc5/d;

    iput-object p2, p0, Lc5/c;->I:LU4/g;

    iput-object p3, p0, Lc5/c;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final B(LK4/c;Ljava/lang/Object;)LZ4/u;
    .locals 2

    check-cast p2, Lx4/n;

    new-instance p1, Lc5/b;

    iget-object v0, p0, Lc5/c;->K:Lc5/d;

    const/4 v1, 0x1

    invoke-direct {p1, v0, p0, v1}, Lc5/b;-><init>(Lc5/d;Lc5/c;I)V

    iget-object v1, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v1, p1, p2}, LU4/g;->B(LK4/c;Ljava/lang/Object;)LZ4/u;

    move-result-object p1

    if-eqz p1, :cond_0

    sget-object p2, Lc5/d;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v1, p0, Lc5/c;->J:Ljava/lang/Object;

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_0
    return-object p1
.end method

.method public final C(LK4/c;Ljava/lang/Object;)V
    .locals 2

    sget-object p1, Lx4/n;->a:Lx4/n;

    sget-object p2, Lc5/d;->g:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    iget-object v0, p0, Lc5/c;->K:Lc5/d;

    iget-object v1, p0, Lc5/c;->J:Ljava/lang/Object;

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance p2, Lc5/b;

    const/4 v1, 0x0

    invoke-direct {p2, v0, p0, v1}, Lc5/b;-><init>(Lc5/d;Lc5/c;I)V

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v0, p2, p1}, LU4/g;->C(LK4/c;Ljava/lang/Object;)V

    return-void
.end method

.method public final G(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->G(Ljava/lang/Object;)V

    return-void
.end method

.method public final H(Ljava/lang/Throwable;)Z
    .locals 1

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->H(Ljava/lang/Throwable;)Z

    move-result p1

    return p1
.end method

.method public final b(LZ4/s;I)V
    .locals 1

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v0, p1, p2}, LU4/g;->b(LZ4/s;I)V

    return-void
.end method

.method public final q()LB4/i;
    .locals 1

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    iget-object v0, v0, LU4/g;->M:LB4/i;

    return-object v0
.end method

.method public final y(Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Lc5/c;->I:LU4/g;

    invoke-virtual {v0, p1}, LU4/g;->y(Ljava/lang/Object;)V

    return-void
.end method
