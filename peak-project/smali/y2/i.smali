.class public final Ly2/i;
.super Lx2/M;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lx2/M;"
    }
.end annotation

.annotation runtime Lx2/L;
    value = "composable"
.end annotation


# instance fields
.field public final c:Lv0/g0;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Lv0/b;->t(Ljava/lang/Object;)Lv0/g0;

    move-result-object v0

    iput-object v0, p0, Ly2/i;->c:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a()Lx2/w;
    .locals 2

    new-instance v0, Ly2/h;

    sget-object v1, Ly2/c;->a:LD0/g;

    invoke-direct {v0, p0, v1}, Ly2/h;-><init>(Ly2/i;LD0/g;)V

    return-object v0
.end method

.method public final d(Ljava/util/List;Lx2/F;)V
    .locals 5

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx2/k;

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    const-string v1, "backStackEntry"

    invoke-static {p2, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lx2/m;->c:LX4/P;

    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    instance-of v3, v2, Ljava/util/Collection;

    iget-object v4, v0, Lx2/m;->e:LX4/A;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    :cond_0
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    if-ne v3, p2, :cond_1

    iget-object v2, v4, LX4/A;->I:LX4/z;

    check-cast v2, LX4/P;

    invoke-virtual {v2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    instance-of v3, v2, Ljava/util/Collection;

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx2/k;

    if-ne v3, p2, :cond_3

    goto :goto_0

    :cond_4
    :goto_1
    iget-object v2, v4, LX4/A;->I:LX4/z;

    check-cast v2, LX4/P;

    invoke-virtual {v2}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-static {v2}, Ly4/l;->y(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lx2/k;

    const/4 v3, 0x0

    if-eqz v2, :cond_5

    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    invoke-static {v4, v2}, Ly4/z;->a(Ljava/util/Set;Lx2/k;)Ljava/util/LinkedHashSet;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    :cond_5
    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-static {v2, p2}, Ly4/z;->a(Ljava/util/Set;Lx2/k;)Ljava/util/LinkedHashSet;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    invoke-virtual {v0, p2}, Lx2/m;->f(Lx2/k;)V

    goto/16 :goto_0

    :cond_6
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iget-object p2, p0, Ly2/i;->c:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final e(Lx2/k;Z)V
    .locals 1

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lx2/m;->e(Lx2/k;Z)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iget-object p2, p0, Ly2/i;->c:Lv0/g0;

    invoke-virtual {p2, p1}, Lv0/g0;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final g(Lx2/k;)V
    .locals 4

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    const-string v1, "entry"

    invoke-static {p1, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lx2/m;->c:LX4/P;

    invoke-virtual {v1}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-static {v2, p1}, Ly4/z;->a(Ljava/util/Set;Lx2/k;)Ljava/util/LinkedHashSet;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, LX4/P;->j(Ljava/lang/Object;Ljava/lang/Object;)Z

    iget-object v0, v0, Lx2/m;->h:Lx2/C;

    iget-object v0, v0, Lx2/C;->g:Ly4/j;

    invoke-virtual {v0, p1}, Ly4/j;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Landroidx/lifecycle/p;->L:Landroidx/lifecycle/p;

    invoke-virtual {p1, v0}, Lx2/k;->e(Landroidx/lifecycle/p;)V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot transition entry that is not in the back stack"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
