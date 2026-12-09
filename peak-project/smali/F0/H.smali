.class public final LF0/H;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/List;
.implements LL4/c;


# instance fields
.field public final I:LF0/v;

.field public final J:I

.field public K:I

.field public L:I


# direct methods
.method public constructor <init>(LF0/v;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LF0/H;->I:LF0/v;

    iput p2, p0, LF0/H;->J:I

    invoke-static {p1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/H;->K:I

    sub-int/2addr p3, p2

    iput p3, p0, LF0/H;->L:I

    return-void
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .locals 1

    .line 7
    invoke-virtual {p0}, LF0/H;->b()V

    .line 8
    iget v0, p0, LF0/H;->J:I

    add-int/2addr v0, p1

    iget-object p1, p0, LF0/H;->I:LF0/v;

    invoke-virtual {p1, v0, p2}, LF0/v;->add(ILjava/lang/Object;)V

    .line 9
    iget p2, p0, LF0/H;->L:I

    add-int/lit8 p2, p2, 0x1

    .line 10
    iput p2, p0, LF0/H;->L:I

    .line 11
    invoke-static {p1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/H;->K:I

    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    invoke-virtual {p0}, LF0/H;->b()V

    .line 2
    iget v0, p0, LF0/H;->L:I

    .line 3
    iget v1, p0, LF0/H;->J:I

    add-int/2addr v1, v0

    iget-object v0, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v0, v1, p1}, LF0/v;->add(ILjava/lang/Object;)V

    .line 4
    iget p1, p0, LF0/H;->L:I

    const/4 v1, 0x1

    add-int/2addr p1, v1

    .line 5
    iput p1, p0, LF0/H;->L:I

    .line 6
    invoke-static {v0}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/H;->K:I

    return v1
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .locals 2

    .line 3
    invoke-virtual {p0}, LF0/H;->b()V

    .line 4
    iget v0, p0, LF0/H;->J:I

    add-int/2addr p1, v0

    iget-object v0, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v0, p1, p2}, LF0/v;->addAll(ILjava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 5
    iget v1, p0, LF0/H;->L:I

    .line 6
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    add-int/2addr p2, v1

    iput p2, p0, LF0/H;->L:I

    .line 7
    invoke-static {v0}, LF0/w;->f(LF0/v;)I

    move-result p2

    iput p2, p0, LF0/H;->K:I

    :cond_0
    return p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 1

    .line 1
    iget v0, p0, LF0/H;->L:I

    .line 2
    invoke-virtual {p0, v0, p1}, LF0/H;->addAll(ILjava/util/Collection;)Z

    move-result p1

    return p1
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, LF0/H;->I:LF0/v;

    invoke-static {v0}, LF0/w;->f(LF0/v;)I

    move-result v0

    iget v1, p0, LF0/H;->K:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final clear()V
    .locals 3

    iget v0, p0, LF0/H;->L:I

    if-lez v0, :cond_0

    invoke-virtual {p0}, LF0/H;->b()V

    iget v0, p0, LF0/H;->L:I

    iget v1, p0, LF0/H;->J:I

    add-int/2addr v0, v1

    iget-object v2, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v2, v1, v0}, LF0/v;->g(II)V

    const/4 v0, 0x0

    iput v0, p0, LF0/H;->L:I

    invoke-static {v2}, LF0/w;->f(LF0/v;)I

    move-result v0

    iput v0, p0, LF0/H;->K:I

    :cond_0
    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, LF0/H;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 2

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, LF0/H;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, LF0/H;->b()V

    iget v0, p0, LF0/H;->L:I

    invoke-static {p1, v0}, LF0/w;->a(II)V

    iget v0, p0, LF0/H;->J:I

    add-int/2addr v0, p1

    iget-object p1, p0, LF0/H;->I:LF0/v;

    invoke-virtual {p1, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .locals 4

    invoke-virtual {p0}, LF0/H;->b()V

    iget v0, p0, LF0/H;->L:I

    iget v1, p0, LF0/H;->J:I

    add-int/2addr v0, v1

    invoke-static {v1, v0}, LO3/y3;->j(II)LP4/e;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    move-object v2, v0

    check-cast v2, Ly4/w;

    invoke-virtual {v2}, Ly4/w;->a()I

    move-result v2

    iget-object v3, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v3, v2}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    sub-int/2addr v2, v1

    return v2

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public final isEmpty()Z
    .locals 1

    iget v0, p0, LF0/H;->L:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, LF0/H;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .locals 3

    invoke-virtual {p0}, LF0/H;->b()V

    iget v0, p0, LF0/H;->L:I

    iget v1, p0, LF0/H;->J:I

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-lt v0, v1, :cond_1

    iget-object v2, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v2, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    sub-int/2addr v0, v1

    return v0

    :cond_0
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, LF0/H;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .locals 1

    .line 2
    invoke-virtual {p0}, LF0/H;->b()V

    .line 3
    new-instance v0, Lkotlin/jvm/internal/s;

    .line 4
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    add-int/lit8 p1, p1, -0x1

    .line 5
    iput p1, v0, Lkotlin/jvm/internal/s;->I:I

    .line 6
    new-instance p1, LF0/G;

    invoke-direct {p1, v0, p0}, LF0/G;-><init>(Lkotlin/jvm/internal/s;LF0/H;)V

    return-object p1
.end method

.method public final remove(I)Ljava/lang/Object;
    .locals 2

    .line 3
    invoke-virtual {p0}, LF0/H;->b()V

    .line 4
    iget v0, p0, LF0/H;->J:I

    add-int/2addr v0, p1

    iget-object p1, p0, LF0/H;->I:LF0/v;

    invoke-virtual {p1, v0}, LF0/v;->remove(I)Ljava/lang/Object;

    move-result-object v0

    .line 5
    iget v1, p0, LF0/H;->L:I

    add-int/lit8 v1, v1, -0x1

    .line 6
    iput v1, p0, LF0/H;->L:I

    .line 7
    invoke-static {p1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/H;->K:I

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, LF0/H;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 2
    invoke-virtual {p0, p1}, LF0/H;->remove(I)Ljava/lang/Object;

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 3

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_0
    move v1, v0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v2}, LF0/H;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 10

    invoke-virtual {p0}, LF0/H;->b()V

    iget-object v0, p0, LF0/H;->I:LF0/v;

    iget v1, p0, LF0/H;->J:I

    iget v2, p0, LF0/H;->L:I

    add-int/2addr v2, v1

    invoke-virtual {v0}, LF0/v;->size()I

    move-result v3

    :cond_0
    sget-object v4, LF0/w;->a:Ljava/lang/Object;

    monitor-enter v4

    :try_start_0
    iget-object v5, v0, LF0/v;->I:LF0/C;

    const-string v6, "null cannot be cast to non-null type androidx.compose.runtime.snapshots.StateListStateRecord<T of androidx.compose.runtime.snapshots.SnapshotStateListKt.withCurrent>"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, LF0/q;->i(LF0/F;)LF0/F;

    move-result-object v5

    check-cast v5, LF0/C;

    iget v6, v5, LF0/C;->d:I

    iget-object v5, v5, LF0/C;->c:Lz0/b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v4

    invoke-static {v5}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {v5}, Lz0/b;->h()Lz0/e;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/util/AbstractList;->subList(II)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, p1}, Ljava/util/List;->retainAll(Ljava/util/Collection;)Z

    invoke-virtual {v4}, Lz0/e;->e()Lz0/b;

    move-result-object v4

    invoke-static {v4, v5}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x1

    if-nez v5, :cond_1

    iget-object v5, v0, LF0/v;->I:LF0/C;

    const-string v8, "null cannot be cast to non-null type androidx.compose.runtime.snapshots.StateListStateRecord<T of androidx.compose.runtime.snapshots.SnapshotStateListKt.writable>"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v8

    :try_start_1
    invoke-static {}, LF0/q;->k()LF0/h;

    move-result-object v9

    invoke-static {v5, v0, v9}, LF0/q;->w(LF0/F;LF0/D;LF0/h;)LF0/F;

    move-result-object v5

    check-cast v5, LF0/C;

    invoke-static {v5, v6, v4, v7}, LF0/w;->b(LF0/C;ILz0/b;Z)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v8

    invoke-static {v9, v0}, LF0/q;->n(LF0/h;LF0/D;)V

    if-eqz v4, :cond_0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v8

    throw p1

    :cond_1
    :goto_0
    invoke-virtual {v0}, LF0/v;->size()I

    move-result p1

    sub-int/2addr v3, p1

    if-lez v3, :cond_2

    iget-object p1, p0, LF0/H;->I:LF0/v;

    invoke-static {p1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/H;->K:I

    iget p1, p0, LF0/H;->L:I

    sub-int/2addr p1, v3

    iput p1, p0, LF0/H;->L:I

    :cond_2
    if-lez v3, :cond_3

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    :goto_1
    return v7

    :catchall_1
    move-exception p1

    monitor-exit v4

    throw p1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LF0/H;->L:I

    invoke-static {p1, v0}, LF0/w;->a(II)V

    invoke-virtual {p0}, LF0/H;->b()V

    iget v0, p0, LF0/H;->J:I

    add-int/2addr p1, v0

    iget-object v0, p0, LF0/H;->I:LF0/v;

    invoke-virtual {v0, p1, p2}, LF0/v;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0}, LF0/w;->f(LF0/v;)I

    move-result p2

    iput p2, p0, LF0/H;->K:I

    return-object p1
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LF0/H;->L:I

    return v0
.end method

.method public final subList(II)Ljava/util/List;
    .locals 2

    if-ltz p1, :cond_0

    if-gt p1, p2, :cond_0

    iget v0, p0, LF0/H;->L:I

    if-gt p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    const-string v0, "fromIndex or toIndex are out of bounds"

    invoke-static {v0}, Lv0/m0;->a(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {p0}, LF0/H;->b()V

    new-instance v0, LF0/H;

    iget v1, p0, LF0/H;->J:I

    add-int/2addr p1, v1

    add-int/2addr p2, v1

    iget-object v1, p0, LF0/H;->I:LF0/v;

    invoke-direct {v0, v1, p1, p2}, LF0/H;-><init>(LF0/v;II)V

    return-object v0
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-static {p0}, Lkotlin/jvm/internal/j;->a(Ljava/util/Collection;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-static {p0, p1}, Lkotlin/jvm/internal/j;->b(Ljava/util/Collection;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
