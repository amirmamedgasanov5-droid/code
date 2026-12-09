.class public interface abstract Lz/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/A;


# virtual methods
.method public a(Lz/c;)Lz/z;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1}, Lz/A;->a(Lz/c;)Lz/z;

    move-result-object p1

    return-object p1
.end method

.method public b(Lz/c;Lz/z;)Ljava/lang/Object;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lz/A;->b(Lz/c;Lz/z;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public c(LH/h;)V
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1}, Lz/A;->c(LH/h;)V

    return-void
.end method

.method public d()Ljava/util/Set;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0}, Lz/A;->d()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public f(Lz/c;)Z
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1}, Lz/A;->f(Lz/c;)Z

    move-result p1

    return p1
.end method

.method public g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lz/A;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public h(Lz/c;)Ljava/lang/Object;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public i(Lz/c;)Ljava/util/Set;
    .locals 1

    invoke-interface {p0}, Lz/T;->t()Lz/A;

    move-result-object v0

    invoke-interface {v0, p1}, Lz/A;->i(Lz/c;)Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method public abstract t()Lz/A;
.end method
