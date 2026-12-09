.class public final Lv0/q;
.super Lv0/u;
.source "SourceFile"


# instance fields
.field public final a:J

.field public final b:Z

.field public final c:Z

.field public d:Ljava/util/HashSet;

.field public final e:Ljava/util/LinkedHashSet;

.field public final f:Lv0/g0;

.field public final synthetic g:Lv0/r;


# direct methods
.method public constructor <init>(Lv0/r;JZZLV/H0;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv0/q;->g:Lv0/r;

    iput-wide p2, p0, Lv0/q;->a:J

    iput-boolean p4, p0, Lv0/q;->b:Z

    iput-boolean p5, p0, Lv0/q;->c:Z

    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lv0/q;->e:Ljava/util/LinkedHashSet;

    sget-object p1, LD0/k;->L:LD0/k;

    sget-object p2, Lv0/U;->L:Lv0/U;

    new-instance p3, Lv0/g0;

    invoke-direct {p3, p1, p2}, Lv0/g0;-><init>(Ljava/lang/Object;Lv0/K0;)V

    iput-object p3, p0, Lv0/q;->f:Lv0/g0;

    return-void
.end method


# virtual methods
.method public final a(Lv0/x;LK4/e;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1, p2}, Lv0/u;->a(Lv0/x;LK4/e;)V

    return-void
.end method

.method public final b(Lv0/x;LD/c;LK4/e;)LO/M;
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1, p2, p3}, Lv0/u;->b(Lv0/x;LD/c;LK4/e;)LO/M;

    move-result-object p1

    return-object p1
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget v1, v0, Lv0/r;->A:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lv0/r;->A:I

    return-void
.end method

.method public final d()Z
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0}, Lv0/u;->d()Z

    move-result v0

    return v0
.end method

.method public final e()Z
    .locals 1

    iget-boolean v0, p0, Lv0/q;->b:Z

    return v0
.end method

.method public final f()Z
    .locals 1

    iget-boolean v0, p0, Lv0/q;->c:Z

    return v0
.end method

.method public final g()J
    .locals 2

    iget-wide v0, p0, Lv0/q;->a:J

    return-wide v0
.end method

.method public final h()Lv0/t;
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->h:Lv0/x;

    return-object v0
.end method

.method public final i()Lv0/l0;
    .locals 1

    iget-object v0, p0, Lv0/q;->f:Lv0/g0;

    invoke-virtual {v0}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lv0/l0;

    return-object v0
.end method

.method public final j()LB4/i;
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0}, Lv0/u;->j()LB4/i;

    move-result-object v0

    return-object v0
.end method

.method public final k(Lv0/x;)V
    .locals 3

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v1, v0, Lv0/r;->b:Lv0/u;

    iget-object v2, v0, Lv0/r;->h:Lv0/x;

    invoke-virtual {v1, v2}, Lv0/u;->k(Lv0/x;)V

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1}, Lv0/u;->k(Lv0/x;)V

    return-void
.end method

.method public final l(Lv0/X;)Lv0/W;
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1}, Lv0/u;->l(Lv0/X;)Lv0/W;

    move-result-object p1

    return-object p1
.end method

.method public final m(Lv0/x;LD/c;LO/M;)LO/M;
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1, p2, p3}, Lv0/u;->m(Lv0/x;LD/c;LO/M;)LO/M;

    move-result-object p1

    return-object p1
.end method

.method public final n(Ljava/util/Set;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->d:Ljava/util/HashSet;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lv0/q;->d:Ljava/util/HashSet;

    :cond_0
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final o(Lv0/r;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->e:Ljava/util/LinkedHashSet;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final p(Lv0/p0;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1}, Lv0/u;->p(Lv0/p0;)V

    return-void
.end method

.method public final q(Lv0/x;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1}, Lv0/u;->q(Lv0/x;)V

    return-void
.end method

.method public final r()V
    .locals 2

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget v1, v0, Lv0/r;->A:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lv0/r;->A:I

    return-void
.end method

.method public final s(Lv0/r;)V
    .locals 3

    iget-object v0, p0, Lv0/q;->d:Ljava/util/HashSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    const-string v2, "null cannot be cast to non-null type androidx.compose.runtime.ComposerImpl"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p1, Lv0/r;->c:Lv0/C0;

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lv0/q;->e:Ljava/util/LinkedHashSet;

    invoke-static {v0}, Lkotlin/jvm/internal/x;->a(Ljava/util/AbstractCollection;)Ljava/util/Collection;

    invoke-interface {v0, p1}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final t(Lv0/x;)V
    .locals 1

    iget-object v0, p0, Lv0/q;->g:Lv0/r;

    iget-object v0, v0, Lv0/r;->b:Lv0/u;

    invoke-virtual {v0, p1}, Lv0/u;->t(Lv0/x;)V

    return-void
.end method

.method public final u()V
    .locals 7

    iget-object v0, p0, Lv0/q;->e:Ljava/util/LinkedHashSet;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lv0/q;->d:Ljava/util/HashSet;

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv0/r;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Set;

    iget-object v6, v3, Lv0/r;->c:Lv0/C0;

    invoke-interface {v5, v6}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/Set;->clear()V

    :cond_2
    return-void
.end method
