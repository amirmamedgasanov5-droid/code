.class public abstract Lx/X;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/HashSet;

.field public final b:Ljava/lang/Object;

.field public c:I

.field public d:Lz/g0;

.field public final e:Ljava/lang/Object;

.field public f:Lz/g0;

.field public g:Lz/f;

.field public h:Lz/g0;

.field public i:Landroid/graphics/Rect;

.field public j:Landroid/graphics/Matrix;

.field public k:Lz/s;

.field public l:Lz/Z;


# direct methods
.method public constructor <init>(Lz/g0;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lx/X;->a:Ljava/util/HashSet;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lx/X;->b:Ljava/lang/Object;

    const/4 v0, 0x2

    iput v0, p0, Lx/X;->c:I

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lx/X;->j:Landroid/graphics/Matrix;

    invoke-static {}, Lz/Z;->a()Lz/Z;

    move-result-object v0

    iput-object v0, p0, Lx/X;->l:Lz/Z;

    iput-object p1, p0, Lx/X;->e:Ljava/lang/Object;

    iput-object p1, p0, Lx/X;->f:Lz/g0;

    return-void
.end method


# virtual methods
.method public final a(Lz/s;Lz/g0;Lz/g0;)V
    .locals 2

    iget-object v0, p0, Lx/X;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iput-object p1, p0, Lx/X;->k:Lz/s;

    iget-object v1, p0, Lx/X;->a:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-object p2, p0, Lx/X;->d:Lz/g0;

    iput-object p3, p0, Lx/X;->h:Lz/g0;

    invoke-interface {p1}, Lz/s;->g()Lz/q;

    move-result-object p1

    iget-object p2, p0, Lx/X;->d:Lz/g0;

    iget-object p3, p0, Lx/X;->h:Lz/g0;

    invoke-virtual {p0, p1, p2, p3}, Lx/X;->k(Lz/q;Lz/g0;Lz/g0;)Lz/g0;

    move-result-object p1

    iput-object p1, p0, Lx/X;->f:Lz/g0;

    const/4 p2, 0x0

    sget-object p3, LD/m;->d:Lz/c;

    invoke-interface {p1, p3, p2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lx/X;->n()V

    return-void

    :cond_0
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final b()Lz/s;
    .locals 2

    iget-object v0, p0, Lx/X;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/X;->k:Lz/s;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final c()Lz/p;
    .locals 2

    iget-object v0, p0, Lx/X;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/X;->k:Lz/s;

    if-nez v1, :cond_0

    sget-object v1, Lz/p;->l:Li4/b;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    goto :goto_0

    :cond_0
    invoke-interface {v1}, Lz/s;->l()Lz/p;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final d()Ljava/lang/String;
    .locals 3

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No camera attached to use case: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, LO3/S3;->d(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Lz/s;->g()Lz/q;

    move-result-object v0

    invoke-interface {v0}, Lz/q;->e()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract e(ZLz/j0;)Lz/g0;
.end method

.method public final f()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lx/X;->f:Lz/g0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "<UnknownUseCase-"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ">"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, LD/l;->b:Lz/c;

    invoke-interface {v0, v2, v1}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public g(Lz/s;Z)I
    .locals 4

    invoke-interface {p1}, Lz/s;->g()Lz/q;

    move-result-object v0

    iget-object v1, p0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/G;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lz/G;->p:Lz/c;

    invoke-interface {v1, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {v0, v1}, Lz/q;->h(I)I

    move-result v0

    invoke-interface {p1}, Lz/s;->e()Z

    move-result p1

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    neg-int p1, v0

    sget-object p2, LA/r;->a:Landroid/graphics/RectF;

    rem-int/lit16 p1, p1, 0x168

    add-int/lit16 p1, p1, 0x168

    rem-int/lit16 v0, p1, 0x168

    :cond_0
    return v0
.end method

.method public abstract h()Ljava/util/HashSet;
.end method

.method public abstract i(Lz/A;)Lz/f0;
.end method

.method public final j(Lz/s;)Z
    .locals 4

    iget-object v0, p0, Lx/X;->f:Lz/g0;

    check-cast v0, Lz/G;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lz/G;->r:Lz/c;

    invoke-interface {v0, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    invoke-interface {p1}, Lz/s;->g()Lz/q;

    move-result-object p1

    invoke-interface {p1}, Lz/q;->b()I

    move-result p1

    if-nez p1, :cond_0

    move v1, v2

    :cond_0
    return v1

    :cond_1
    new-instance p1, Ljava/lang/AssertionError;

    const-string v1, "Unknown mirrorMode: "

    invoke-static {v0, v1}, Lk/A;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p1

    :cond_2
    return v2

    :cond_3
    return v1
.end method

.method public final k(Lz/q;Lz/g0;Lz/g0;)Lz/g0;
    .locals 5

    if-eqz p3, :cond_0

    invoke-static {p3}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object p3

    sget-object v0, LD/l;->b:Lz/c;

    iget-object v1, p3, Lz/P;->I:Ljava/util/TreeMap;

    invoke-virtual {v1, v0}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object p3

    :goto_0
    sget-object v0, Lz/G;->o:Lz/c;

    iget-object v1, p0, Lx/X;->e:Ljava/lang/Object;

    invoke-interface {v1, v0}, Lz/T;->f(Lz/c;)Z

    move-result v0

    iget-object v2, p3, Lz/P;->I:Ljava/util/TreeMap;

    if-nez v0, :cond_1

    sget-object v0, Lz/G;->s:Lz/c;

    invoke-interface {v1, v0}, Lz/T;->f(Lz/c;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    sget-object v0, Lz/G;->w:Lz/c;

    invoke-virtual {v2, v0}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v2, v0}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    sget-object v0, Lz/G;->w:Lz/c;

    invoke-interface {v1, v0}, Lz/T;->f(Lz/c;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Lz/G;->u:Lz/c;

    invoke-virtual {v2, v3}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1, v0}, Lz/T;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LI/b;

    iget-object v0, v0, LI/b;->b:LI/a;

    if-eqz v0, :cond_3

    invoke-virtual {v2, v3}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    invoke-interface {v1}, Lz/T;->d()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lz/c;

    invoke-static {p3, p3, v1, v3}, Lz/A;->k(Lz/N;Lz/A;Lz/A;Lz/c;)V

    goto :goto_1

    :cond_4
    if-eqz p2, :cond_6

    invoke-interface {p2}, Lz/T;->d()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/c;

    iget-object v3, v1, Lz/c;->a:Ljava/lang/String;

    sget-object v4, LD/l;->b:Lz/c;

    iget-object v4, v4, Lz/c;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_2

    :cond_5
    invoke-static {p3, p3, p2, v1}, Lz/A;->k(Lz/N;Lz/A;Lz/A;Lz/c;)V

    goto :goto_2

    :cond_6
    sget-object p2, Lz/G;->s:Lz/c;

    invoke-virtual {v2, p2}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    sget-object p2, Lz/G;->o:Lz/c;

    invoke-virtual {v2, p2}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v2, p2}, Ljava/util/TreeMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    sget-object p2, Lz/G;->w:Lz/c;

    invoke-virtual {v2, p2}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p3, p2}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LI/b;

    iget p2, p2, LI/b;->c:I

    if-eqz p2, :cond_8

    sget-object p2, Lz/g0;->F:Lz/c;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p3, p2, v0}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    :cond_8
    invoke-virtual {p0, p3}, Lx/X;->i(Lz/A;)Lz/f0;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lx/X;->p(Lz/q;Lz/f0;)Lz/g0;

    move-result-object p1

    return-object p1
.end method

.method public final l()V
    .locals 2

    iget-object v0, p0, Lx/X;->a:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/s;

    invoke-interface {v1, p0}, Lz/s;->c(Lx/X;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final m()V
    .locals 3

    iget v0, p0, Lx/X;->c:I

    invoke-static {v0}, Lq/q;->g(I)I

    move-result v0

    iget-object v1, p0, Lx/X;->a:Ljava/util/HashSet;

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/s;

    invoke-interface {v1, p0}, Lz/s;->f(Lx/X;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/s;

    invoke-interface {v1, p0}, Lz/s;->k(Lx/X;)V

    goto :goto_1

    :cond_2
    :goto_2
    return-void
.end method

.method public n()V
    .locals 0

    return-void
.end method

.method public o()V
    .locals 0

    return-void
.end method

.method public abstract p(Lz/q;Lz/f0;)Lz/g0;
.end method

.method public q()V
    .locals 0

    return-void
.end method

.method public r()V
    .locals 0

    return-void
.end method

.method public abstract s(Lp/b;)Lz/f;
.end method

.method public abstract t(Lz/f;)Lz/f;
.end method

.method public abstract u()V
.end method

.method public v(Landroid/graphics/Rect;)V
    .locals 0

    iput-object p1, p0, Lx/X;->i:Landroid/graphics/Rect;

    return-void
.end method

.method public final w(Lz/s;)V
    .locals 3

    invoke-virtual {p0}, Lx/X;->u()V

    iget-object v0, p0, Lx/X;->f:Lz/g0;

    sget-object v1, LD/m;->d:Lz/c;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lx/X;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lx/X;->k:Lz/s;

    if-ne p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-static {p1}, LO3/S3;->b(Z)V

    iget-object p1, p0, Lx/X;->k:Lz/s;

    iget-object v1, p0, Lx/X;->a:Ljava/util/HashSet;

    invoke-virtual {v1, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iput-object v2, p0, Lx/X;->k:Lz/s;

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-object v2, p0, Lx/X;->g:Lz/f;

    iput-object v2, p0, Lx/X;->i:Landroid/graphics/Rect;

    iget-object p1, p0, Lx/X;->e:Ljava/lang/Object;

    iput-object p1, p0, Lx/X;->f:Lz/g0;

    iput-object v2, p0, Lx/X;->d:Lz/g0;

    iput-object v2, p0, Lx/X;->h:Lz/g0;

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/ClassCastException;

    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    throw p1
.end method

.method public final x(Lz/Z;)V
    .locals 2

    iput-object p1, p0, Lx/X;->l:Lz/Z;

    invoke-virtual {p1}, Lz/Z;->b()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/D;

    iget-object v1, v0, Lz/D;->j:Ljava/lang/Class;

    if-nez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    iput-object v1, v0, Lz/D;->j:Ljava/lang/Class;

    goto :goto_0

    :cond_1
    return-void
.end method
