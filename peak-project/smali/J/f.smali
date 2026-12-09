.class public final LJ/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lz/s;


# instance fields
.field public final I:Ljava/util/HashSet;

.field public final J:Ljava/util/HashMap;

.field public final K:Ljava/util/HashMap;

.field public final L:Lq/N;

.field public final M:Lz/s;

.field public final N:LJ/e;

.field public final O:LJ/h;


# direct methods
.method public constructor <init>(Lz/s;Ljava/util/HashSet;Lq/N;LC/e;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LJ/f;->J:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, LJ/f;->K:Ljava/util/HashMap;

    new-instance v0, LJ/e;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LJ/e;-><init>(ILjava/lang/Object;)V

    iput-object v0, p0, LJ/f;->N:LJ/e;

    iput-object p1, p0, LJ/f;->M:Lz/s;

    iput-object p3, p0, LJ/f;->L:Lq/N;

    iput-object p2, p0, LJ/f;->I:Ljava/util/HashSet;

    new-instance p3, LJ/h;

    invoke-interface {p1}, Lz/s;->l()Lz/p;

    move-result-object p1

    invoke-direct {p3, p1, p4}, LJ/h;-><init>(Lz/p;LC/e;)V

    iput-object p3, p0, LJ/f;->O:LJ/h;

    invoke-virtual {p2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lx/X;

    iget-object p3, p0, LJ/f;->K:Ljava/util/HashMap;

    sget-object p4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p3, p2, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static i(LH/r;Lz/D;Lz/Z;)V
    .locals 3

    invoke-virtual {p0}, LH/r;->d()V

    :try_start_0
    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p0}, LH/r;->a()V

    iget-object v0, p0, LH/r;->l:LH/q;

    new-instance v1, LH/n;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, LH/n;-><init>(LH/r;I)V

    invoke-virtual {v0, p1, v1}, LH/q;->g(Lz/D;Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Lz/C; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    iget-object p0, p2, Lz/Z;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lz/X;

    invoke-interface {p1}, Lz/X;->a()V

    goto :goto_0

    :cond_0
    :goto_1
    return-void
.end method

.method public static p(Lx/X;)Lz/D;
    .locals 4

    instance-of v0, p0, Lx/y;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lx/X;->l:Lz/Z;

    invoke-virtual {p0}, Lz/Z;->b()Ljava/util/List;

    move-result-object p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lx/X;->l:Lz/Z;

    iget-object p0, p0, Lz/Z;->f:Lz/x;

    iget-object p0, p0, Lz/x;->a:Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_1

    move v0, v2

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    const/4 v3, 0x0

    invoke-static {v3, v0}, LO3/S3;->e(Ljava/lang/String;Z)V

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v2, :cond_2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lz/D;

    return-object p0

    :cond_2
    return-object v3
.end method


# virtual methods
.method public final c(Lx/X;)V
    .locals 2

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LJ/f;->J:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH/r;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, LH/r;->d()V

    iget-object v1, p0, LJ/f;->K:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, LJ/f;->p(Lx/X;)Lz/D;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object p1, p1, Lx/X;->l:Lz/Z;

    invoke-static {v0, v1, p1}, LJ/f;->i(LH/r;Lz/D;Lz/Z;)V

    :cond_1
    return-void
.end method

.method public final e()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final f(Lx/X;)V
    .locals 2

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LJ/f;->K:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, LJ/f;->J:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LH/r;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {p1}, LH/r;->a()V

    invoke-virtual {p1}, LH/r;->c()V

    return-void
.end method

.method public final g()Lz/q;
    .locals 1

    iget-object v0, p0, LJ/f;->M:Lz/s;

    invoke-interface {v0}, Lz/s;->g()Lz/q;

    move-result-object v0

    return-object v0
.end method

.method public final j()Ly/h;
    .locals 1

    iget-object v0, p0, LJ/f;->M:Lz/s;

    invoke-interface {v0}, Lz/s;->j()Ly/h;

    move-result-object v0

    return-object v0
.end method

.method public final k(Lx/X;)V
    .locals 2

    invoke-static {}, LE3/h;->a()V

    iget-object v0, p0, LJ/f;->K:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p1}, LJ/f;->p(Lx/X;)Lz/D;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, LJ/f;->J:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, LH/r;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lx/X;->l:Lz/Z;

    invoke-static {v1, v0, p1}, LJ/f;->i(LH/r;Lz/D;Lz/Z;)V

    :cond_1
    return-void
.end method

.method public final l()Lz/p;
    .locals 1

    iget-object v0, p0, LJ/f;->O:LJ/h;

    return-object v0
.end method

.method public final n(Ljava/util/ArrayList;)V
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation not supported by VirtualCamera."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final o(Ljava/util/ArrayList;)V
    .locals 1

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation not supported by VirtualCamera."

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
