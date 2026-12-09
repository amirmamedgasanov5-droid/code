.class public final Lz/w;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Ljava/util/HashSet;

.field public b:Lz/N;

.field public c:I

.field public final d:Landroid/util/Range;

.field public final e:Ljava/util/ArrayList;

.field public f:Z

.field public final g:Lz/O;

.field public h:Lz/m;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lz/w;->a:Ljava/util/HashSet;

    .line 3
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v0

    iput-object v0, p0, Lz/w;->b:Lz/N;

    const/4 v0, -0x1

    .line 4
    iput v0, p0, Lz/w;->c:I

    .line 5
    sget-object v0, Lz/f;->e:Landroid/util/Range;

    iput-object v0, p0, Lz/w;->d:Landroid/util/Range;

    .line 6
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lz/w;->e:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, Lz/w;->f:Z

    .line 8
    invoke-static {}, Lz/O;->a()Lz/O;

    move-result-object v0

    iput-object v0, p0, Lz/w;->g:Lz/O;

    return-void
.end method

.method public constructor <init>(Lz/x;)V
    .locals 4

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lz/w;->a:Ljava/util/HashSet;

    .line 11
    invoke-static {}, Lz/N;->j()Lz/N;

    move-result-object v1

    iput-object v1, p0, Lz/w;->b:Lz/N;

    const/4 v1, -0x1

    .line 12
    iput v1, p0, Lz/w;->c:I

    .line 13
    sget-object v1, Lz/f;->e:Landroid/util/Range;

    iput-object v1, p0, Lz/w;->d:Landroid/util/Range;

    .line 14
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lz/w;->e:Ljava/util/ArrayList;

    const/4 v2, 0x0

    .line 15
    iput-boolean v2, p0, Lz/w;->f:Z

    .line 16
    invoke-static {}, Lz/O;->a()Lz/O;

    move-result-object v2

    iput-object v2, p0, Lz/w;->g:Lz/O;

    .line 17
    iget-object v2, p1, Lz/x;->a:Ljava/util/ArrayList;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 18
    iget-object v0, p1, Lz/x;->b:Lz/P;

    invoke-static {v0}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object v0

    iput-object v0, p0, Lz/w;->b:Lz/N;

    .line 19
    iget v0, p1, Lz/x;->c:I

    iput v0, p0, Lz/w;->c:I

    .line 20
    iget-object v0, p1, Lz/x;->d:Landroid/util/Range;

    iput-object v0, p0, Lz/w;->d:Landroid/util/Range;

    .line 21
    iget-object v0, p1, Lz/x;->e:Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 22
    iget-boolean v0, p1, Lz/x;->f:Z

    iput-boolean v0, p0, Lz/w;->f:Z

    .line 23
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 24
    iget-object p1, p1, Lz/x;->g:Lz/d0;

    iget-object v1, p1, Lz/d0;->a:Landroid/util/ArrayMap;

    .line 25
    invoke-virtual {v1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 26
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 27
    iget-object v3, p1, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 28
    invoke-virtual {v0, v2, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 29
    :cond_0
    new-instance p1, Lz/O;

    .line 30
    invoke-direct {p1, v0}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    .line 31
    iput-object p1, p0, Lz/w;->g:Lz/O;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Collection;)V
    .locals 1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lz/i;

    invoke-virtual {p0, v0}, Lz/w;->b(Lz/i;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final b(Lz/i;)V
    .locals 2

    iget-object v0, p0, Lz/w;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final c(Lz/A;)V
    .locals 5

    invoke-interface {p1}, Lz/A;->d()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lz/c;

    iget-object v2, p0, Lz/w;->b:Lz/N;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {v2, v1}, Lz/P;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v2, 0x0

    :goto_1
    invoke-interface {p1, v1}, Lz/A;->h(Lz/c;)Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v2, Lp/c;

    if-eqz v4, :cond_0

    check-cast v2, Lp/c;

    check-cast v3, Lp/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, v3, Lp/c;->a:Ljava/util/HashSet;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iget-object v2, v2, Lp/c;->a:Ljava/util/HashSet;

    invoke-interface {v2, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    :cond_0
    instance-of v2, v3, Lp/c;

    if-eqz v2, :cond_1

    check-cast v3, Lp/c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lp/c;->a()Lp/c;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    iget-object v3, v3, Lp/c;->a:Ljava/util/HashSet;

    invoke-direct {v4, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v2, Lp/c;->a:Ljava/util/HashSet;

    invoke-interface {v4, v3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    move-object v3, v2

    :cond_1
    iget-object v2, p0, Lz/w;->b:Lz/N;

    invoke-interface {p1, v1}, Lz/A;->a(Lz/c;)Lz/z;

    move-result-object v4

    invoke-virtual {v2, v1, v4, v3}, Lz/N;->o(Lz/c;Lz/z;Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final d()Lz/x;
    .locals 11

    new-instance v9, Lz/x;

    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/w;->a:Ljava/util/HashSet;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v0, p0, Lz/w;->b:Lz/N;

    invoke-static {v0}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object v2

    iget v3, p0, Lz/w;->c:I

    new-instance v5, Ljava/util/ArrayList;

    iget-object v0, p0, Lz/w;->e:Ljava/util/ArrayList;

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-boolean v6, p0, Lz/w;->f:Z

    sget-object v0, Lz/d0;->b:Lz/d0;

    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iget-object v4, p0, Lz/w;->g:Lz/O;

    iget-object v7, v4, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    iget-object v10, v4, Lz/d0;->a:Landroid/util/ArrayMap;

    invoke-virtual {v10, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v0, v8, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    new-instance v7, Lz/d0;

    invoke-direct {v7, v0}, Lz/d0;-><init>(Landroid/util/ArrayMap;)V

    iget-object v8, p0, Lz/w;->h:Lz/m;

    iget-object v4, p0, Lz/w;->d:Landroid/util/Range;

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Lz/x;-><init>(Ljava/util/ArrayList;Lz/P;ILandroid/util/Range;Ljava/util/ArrayList;ZLz/d0;Lz/m;)V

    return-object v9
.end method
