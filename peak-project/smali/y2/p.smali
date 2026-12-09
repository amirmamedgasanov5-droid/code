.class public final Ly2/p;
.super Lx2/M;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lx2/M;"
    }
.end annotation

.annotation runtime Lx2/L;
    value = "dialog"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Lx2/w;
    .locals 2

    new-instance v0, Ly2/o;

    sget-object v1, Ly2/e;->a:LD0/g;

    invoke-direct {v0, p0}, Ly2/o;-><init>(Ly2/p;)V

    return-object v0
.end method

.method public final d(Ljava/util/List;Lx2/F;)V
    .locals 1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx2/k;

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, p2}, Lx2/m;->f(Lx2/k;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final e(Lx2/k;Z)V
    .locals 3

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lx2/m;->e(Lx2/k;Z)V

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object p2

    iget-object p2, p2, Lx2/m;->f:LX4/A;

    iget-object p2, p2, LX4/A;->I:LX4/z;

    check-cast p2, LX4/P;

    invoke-virtual {p2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2, p1}, Ly4/l;->t(Ljava/lang/Iterable;Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object p2

    iget-object p2, p2, Lx2/m;->f:LX4/A;

    iget-object p2, p2, LX4/A;->I:LX4/z;

    check-cast p2, LX4/P;

    invoke-virtual {p2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    if-ltz v0, :cond_1

    check-cast v1, Lx2/k;

    if-le v0, p1, :cond_0

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, v1}, Lx2/m;->b(Lx2/k;)V

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    invoke-static {}, LP3/v5;->j()V

    const/4 p1, 0x0

    throw p1

    :cond_2
    return-void
.end method
