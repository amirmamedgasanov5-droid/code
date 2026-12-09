.class public interface abstract Lz/A;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static k(Lz/N;Lz/A;Lz/A;Lz/c;)V
    .locals 3

    sget-object v0, Lz/G;->w:Lz/c;

    invoke-static {p3, v0}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    invoke-interface {p2, p3, v0}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LI/b;

    invoke-interface {p1, p3, v0}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LI/b;

    invoke-interface {p2, p3}, Lz/A;->a(Lz/c;)Lz/z;

    move-result-object p2

    if-nez v1, :cond_0

    :goto_0
    move-object v1, p1

    goto :goto_4

    :cond_0
    if-nez p1, :cond_1

    goto :goto_4

    :cond_1
    iget-object v0, v1, LI/b;->a:LI/a;

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    iget-object v0, p1, LI/b;->a:LI/a;

    :goto_1
    iget-object v2, v1, LI/b;->b:LI/a;

    if-eqz v2, :cond_3

    goto :goto_2

    :cond_3
    iget-object v2, p1, LI/b;->b:LI/a;

    :goto_2
    iget v1, v1, LI/b;->c:I

    if-eqz v1, :cond_4

    goto :goto_3

    :cond_4
    iget v1, p1, LI/b;->c:I

    :goto_3
    new-instance p1, LI/b;

    invoke-direct {p1, v0, v2, v1}, LI/b;-><init>(LI/a;LI/a;I)V

    goto :goto_0

    :goto_4
    invoke-virtual {p0, p3, p2, v1}, Lz/N;->o(Lz/c;Lz/z;Ljava/lang/Object;)V

    goto :goto_5

    :cond_5
    invoke-interface {p2, p3}, Lz/A;->a(Lz/c;)Lz/z;

    move-result-object p1

    invoke-interface {p2, p3}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p3, p1, p2}, Lz/N;->o(Lz/c;Lz/z;Ljava/lang/Object;)V

    :goto_5
    return-void
.end method

.method public static y(Lz/A;Lz/A;)Lz/P;
    .locals 3

    if-nez p0, :cond_0

    if-nez p1, :cond_0

    sget-object p0, Lz/P;->K:Lz/P;

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    invoke-static {p1}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v0

    :goto_0
    if-eqz p0, :cond_2

    invoke-interface {p0}, Lz/A;->d()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lz/c;

    invoke-static {v0, p1, p0, v2}, Lz/A;->k(Lz/N;Lz/A;Lz/A;Lz/c;)V

    goto :goto_1

    :cond_2
    invoke-static {v0}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public abstract a(Lz/c;)Lz/z;
.end method

.method public abstract b(Lz/c;Lz/z;)Ljava/lang/Object;
.end method

.method public abstract c(LH/h;)V
.end method

.method public abstract d()Ljava/util/Set;
.end method

.method public abstract f(Lz/c;)Z
.end method

.method public abstract g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;
.end method

.method public abstract h(Lz/c;)Ljava/lang/Object;
.end method

.method public abstract i(Lz/c;)Ljava/util/Set;
.end method
