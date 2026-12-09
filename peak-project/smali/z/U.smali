.class public final Lz/U;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/q;


# instance fields
.field public final a:Lz/q;

.field public final b:Lz/q;


# direct methods
.method public constructor <init>(Lz/q;LJ/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz/U;->a:Lz/q;

    iput-object p1, p0, Lz/U;->b:Lz/q;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0}, Lz/q;->a()I

    move-result v0

    return v0
.end method

.method public final b()I
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0}, Lz/q;->b()I

    move-result v0

    return v0
.end method

.method public final c()Lq/p;
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0}, Lz/q;->c()Lq/p;

    move-result-object v0

    return-object v0
.end method

.method public final d(I)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0, p1}, Lz/q;->d(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final e()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0}, Lz/q;->e()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0}, Lz/q;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final g(I)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0, p1}, Lz/q;->g(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public final h(I)I
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0, p1}, Lz/q;->h(I)I

    move-result p1

    return p1
.end method

.method public final i(LB/a;LL/d;)V
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0, p1, p2}, Lz/q;->i(LB/a;LL/d;)V

    return-void
.end method

.method public final j()LF0/A;
    .locals 1

    iget-object v0, p0, Lz/U;->b:Lz/q;

    invoke-interface {v0}, Lz/q;->j()LF0/A;

    move-result-object v0

    return-object v0
.end method

.method public final k(Lz/i;)V
    .locals 1

    iget-object v0, p0, Lz/U;->a:Lz/q;

    invoke-interface {v0, p1}, Lz/q;->k(Lz/i;)V

    return-void
.end method

.method public final l()Lz/q;
    .locals 1

    iget-object v0, p0, Lz/U;->b:Lz/q;

    return-object v0
.end method
