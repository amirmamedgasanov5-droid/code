.class public final Lv0/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/x0;
.implements LU4/u;


# instance fields
.field public final I:LB4/i;

.field public final J:LK4/e;

.field public final K:LZ4/d;

.field public L:LU4/o0;


# direct methods
.method public constructor <init>(LB4/i;LK4/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/S;->I:LB4/i;

    iput-object p2, p0, Lv0/S;->J:LK4/e;

    sget-object p2, LG0/d;->J:Lj4/a;

    invoke-interface {p1, p2}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object p2

    if-eqz p2, :cond_0

    move-object p2, p0

    goto :goto_0

    :cond_0
    sget-object p2, LB4/j;->I:LB4/j;

    :goto_0
    invoke-interface {p1, p2}, LB4/i;->u(LB4/i;)LB4/i;

    move-result-object p1

    invoke-static {p1}, LU4/y;->a(LB4/i;)LZ4/d;

    move-result-object p1

    iput-object p1, p0, Lv0/S;->K:LZ4/d;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Lv0/S;->L:LU4/o0;

    if-eqz v0, :cond_0

    new-instance v1, Lv0/J;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lv0/J;-><init>(I)V

    invoke-virtual {v0, v1}, LU4/h0;->D(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lv0/S;->L:LU4/o0;

    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lv0/S;->L:LU4/o0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v2, Ljava/util/concurrent/CancellationException;

    const-string v3, "Old job was still running!"

    invoke-direct {v2, v3}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, LU4/h0;->c(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    const/4 v0, 0x3

    iget-object v2, p0, Lv0/S;->J:LK4/e;

    iget-object v3, p0, Lv0/S;->K:LZ4/d;

    invoke-static {v3, v1, v1, v2, v0}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object v0

    iput-object v0, p0, Lv0/S;->L:LU4/o0;

    return-void
.end method

.method public final e()V
    .locals 3

    iget-object v0, p0, Lv0/S;->L:LU4/o0;

    if-eqz v0, :cond_0

    new-instance v1, Lv0/J;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Lv0/J;-><init>(I)V

    invoke-virtual {v0, v1}, LU4/h0;->D(Ljava/util/concurrent/CancellationException;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lv0/S;->L:LU4/o0;

    return-void
.end method

.method public final getKey()LB4/h;
    .locals 1

    sget-object v0, LU4/t;->I:LU4/t;

    return-object v0
.end method

.method public final l(LB4/h;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->b(LB4/g;LB4/h;)LB4/i;

    move-result-object p1

    return-object p1
.end method

.method public final r(LB4/h;)LB4/g;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->a(LB4/g;LB4/h;)LB4/g;

    move-result-object p1

    return-object p1
.end method

.method public final s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-interface {p1, p2, p0}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final t(LB4/i;Ljava/lang/Throwable;)V
    .locals 3

    sget-object v0, LG0/d;->J:Lj4/a;

    invoke-interface {p1, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LG0/d;

    if-eqz v0, :cond_0

    new-instance v1, LG0/c;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2, p0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p2, v1}, LO3/K;->a(Ljava/lang/Throwable;LK4/a;)Z

    :cond_0
    sget-object v0, LU4/t;->I:LU4/t;

    iget-object v1, p0, Lv0/S;->I:LB4/i;

    invoke-interface {v1, v0}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/u;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1, p2}, LU4/u;->t(LB4/i;Ljava/lang/Throwable;)V

    return-void

    :cond_1
    throw p2
.end method

.method public final u(LB4/i;)LB4/i;
    .locals 0

    invoke-static {p0, p1}, LO3/p;->c(LB4/g;LB4/i;)LB4/i;

    move-result-object p1

    return-object p1
.end method
