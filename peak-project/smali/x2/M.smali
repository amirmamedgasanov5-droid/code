.class public abstract Lx2/M;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Lx2/m;

.field public b:Z


# virtual methods
.method public abstract a()Lx2/w;
.end method

.method public final b()Lx2/m;
    .locals 2

    iget-object v0, p0, Lx2/M;->a:Lx2/m;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You cannot access the Navigator\'s state until the Navigator is attached"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public c(Lx2/w;)Lx2/w;
    .locals 0

    return-object p1
.end method

.method public d(Ljava/util/List;Lx2/F;)V
    .locals 2

    new-instance v0, LR4/k;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p1}, LR4/k;-><init>(ILjava/lang/Object;)V

    new-instance p1, LG1/e;

    invoke-direct {p1, p0, p2}, LG1/e;-><init>(Lx2/M;Lx2/F;)V

    new-instance p2, LR4/f;

    const/4 v1, 0x3

    invoke-direct {p2, v0, v1, p1}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance p1, LR/F0;

    const/16 v0, 0xb

    invoke-direct {p1, v0}, LR/F0;-><init>(I)V

    new-instance v0, LR4/e;

    const/4 v1, 0x0

    invoke-direct {v0, p2, v1, p1}, LR4/e;-><init>(LR4/g;ZLK4/c;)V

    new-instance p1, LR4/d;

    invoke-direct {p1, v0}, LR4/d;-><init>(LR4/e;)V

    :goto_0
    invoke-virtual {p1}, LR4/d;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, LR4/d;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx2/k;

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    invoke-virtual {v0, p2}, Lx2/m;->f(Lx2/k;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public e(Lx2/k;Z)V
    .locals 3

    const-string v0, "popUpTo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object v0

    iget-object v0, v0, Lx2/m;->e:LX4/A;

    iget-object v0, v0, LX4/A;->I:LX4/z;

    check-cast v0, LX4/P;

    invoke-virtual {v0}, LX4/P;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v1

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {p0}, Lx2/M;->f()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-interface {v1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/k;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lx2/M;->b()Lx2/m;

    move-result-object p1

    invoke-virtual {p1, v0, p2}, Lx2/m;->c(Lx2/k;Z)V

    :cond_2
    return-void

    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "popBackStack was called with "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " which does not exist in back stack "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public f()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method
