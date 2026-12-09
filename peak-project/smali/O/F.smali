.class public final LO/F;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/List;
.implements LL4/c;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LO/H;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LO/F;->I:I

    const-string v0, "objectList"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO/F;->J:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lx0/b;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LO/F;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LO/F;->J:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final add(ILjava/lang/Object;)V
    .locals 4

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 3
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1, p2}, Lx0/b;->a(ILjava/lang/Object;)V

    return-void

    .line 4
    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    if-ltz p1, :cond_2

    .line 5
    iget v1, v0, LO/H;->b:I

    if-gt p1, v1, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 6
    iget-object v2, v0, LO/H;->a:[Ljava/lang/Object;

    .line 7
    array-length v3, v2

    if-ge v3, v1, :cond_0

    .line 8
    invoke-virtual {v0, v1, v2}, LO/H;->l(I[Ljava/lang/Object;)V

    .line 9
    :cond_0
    iget-object v1, v0, LO/H;->a:[Ljava/lang/Object;

    .line 10
    iget v2, v0, LO/H;->b:I

    if-eq p1, v2, :cond_1

    add-int/lit8 v3, p1, 0x1

    .line 11
    invoke-static {v3, p1, v2, v1, v1}, Ly4/k;->f(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 12
    :cond_1
    aput-object p2, v1, p1

    .line 13
    iget p1, v0, LO/H;->b:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, LO/H;->b:I

    return-void

    .line 14
    :cond_2
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Index "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " must be in 0.."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v0, LO/H;->b:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LP/a;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final add(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 1
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->b(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    .line 2
    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->a(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .locals 7

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 9
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1, p2}, Lx0/b;->e(ILjava/util/Collection;)Z

    move-result p1

    return p1

    .line 10
    :pswitch_0
    const-string v0, "elements"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    if-ltz p1, :cond_5

    .line 12
    iget v2, v0, LO/H;->b:I

    if-gt p1, v2, :cond_5

    .line 13
    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    goto :goto_1

    .line 14
    :cond_0
    iget v2, v0, LO/H;->b:I

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/2addr v4, v2

    .line 15
    iget-object v2, v0, LO/H;->a:[Ljava/lang/Object;

    .line 16
    array-length v5, v2

    if-ge v5, v4, :cond_1

    .line 17
    invoke-virtual {v0, v4, v2}, LO/H;->l(I[Ljava/lang/Object;)V

    .line 18
    :cond_1
    iget-object v2, v0, LO/H;->a:[Ljava/lang/Object;

    .line 19
    iget v4, v0, LO/H;->b:I

    if-eq p1, v4, :cond_2

    .line 20
    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v4

    add-int/2addr v4, p1

    .line 21
    iget v5, v0, LO/H;->b:I

    .line 22
    invoke-static {v4, p1, v5, v2, v2}, Ly4/k;->f(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 23
    :cond_2
    move-object v4, p2

    check-cast v4, Ljava/lang/Iterable;

    .line 24
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v3, 0x1

    if-ltz v3, :cond_3

    add-int/2addr v3, p1

    .line 25
    aput-object v5, v2, v3

    move v3, v6

    goto :goto_0

    .line 26
    :cond_3
    invoke-static {}, LP3/v5;->j()V

    throw v1

    .line 27
    :cond_4
    iget p1, v0, LO/H;->b:I

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, v0, LO/H;->b:I

    const/4 v3, 0x1

    :goto_1
    return v3

    .line 28
    :cond_5
    const-string p2, "Index "

    const-string v2, " must be in 0.."

    .line 29
    invoke-static {p2, p1, v2}, Lk/A;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 30
    iget p2, v0, LO/H;->b:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, LP/a;->d(Ljava/lang/String;)V

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .locals 3

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 1
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    .line 2
    invoke-virtual {v0, v1, p1}, Lx0/b;->e(ILjava/util/Collection;)Z

    move-result p1

    return p1

    .line 3
    :pswitch_0
    const-string v0, "elements"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    iget v1, v0, LO/H;->b:I

    .line 6
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 7
    invoke-virtual {v0, v2}, LO/H;->a(Ljava/lang/Object;)V

    goto :goto_0

    .line 8
    :cond_0
    iget p1, v0, LO/H;->b:I

    if-eq v1, p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final clear()V
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0}, Lx0/b;->h()V

    return-void

    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, LO/H;->c()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->i(Ljava/lang/Object;)Z

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->f(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .locals 2

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lx0/b;->i(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1

    :pswitch_0
    const-string v0, "elements"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, LO/H;->f(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    const/4 p1, 0x1

    :goto_2
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p1, p0}, Lx0/c;->a(ILjava/util/List;)V

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1

    :pswitch_0
    invoke-static {p1, p0}, LO/Q;->a(ILjava/util/List;)V

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result p1

    return p1

    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->f(Ljava/lang/Object;)I

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final isEmpty()Z
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, LO/H;->g()Z

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 3

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, LO/E;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    :pswitch_0
    new-instance v0, LO/E;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .locals 4

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    add-int/lit8 v1, v1, -0x1

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    :goto_0
    if-ltz v1, :cond_1

    aget-object v2, v0, v1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    return v1

    :pswitch_0
    const/4 v0, -0x1

    iget-object v1, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v1, LO/H;

    if-nez p1, :cond_3

    iget-object p1, v1, LO/H;->a:[Ljava/lang/Object;

    iget v1, v1, LO/H;->b:I

    add-int/lit8 v1, v1, -0x1

    :goto_2
    if-ge v0, v1, :cond_5

    aget-object v2, p1, v1

    if-nez v2, :cond_2

    :goto_3
    move v0, v1

    goto :goto_5

    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    :cond_3
    iget-object v2, v1, LO/H;->a:[Ljava/lang/Object;

    iget v1, v1, LO/H;->b:I

    add-int/lit8 v1, v1, -0x1

    :goto_4
    if-ge v0, v1, :cond_5

    aget-object v3, v2, v1

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    :cond_5
    :goto_5
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .locals 3

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 1
    new-instance v0, LO/E;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    .line 2
    :pswitch_0
    new-instance v0, LO/E;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .locals 2

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 3
    new-instance v0, LO/E;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    .line 4
    :pswitch_0
    new-instance v0, LO/E;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, LO/E;-><init>(Ljava/util/List;II)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove(I)Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 3
    invoke-static {p1, p0}, Lx0/c;->a(ILjava/util/List;)V

    .line 4
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 5
    :pswitch_0
    invoke-static {p1, p0}, LO/Q;->a(ILjava/util/List;)V

    .line 6
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->j(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final remove(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 1
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0, p1}, Lx0/b;->k(Ljava/lang/Object;)Z

    move-result p1

    return p1

    .line 2
    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0, p1}, LO/H;->i(Ljava/lang/Object;)Z

    move-result p1

    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .locals 4

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    iget v1, v0, Lx0/b;->K:I

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Lx0/b;->k(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    iget p1, v0, Lx0/b;->K:I

    if-eq v1, p1, :cond_2

    const/4 v2, 0x1

    :cond_2
    :goto_1
    return v2

    :pswitch_0
    const-string v0, "elements"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LO/H;->b:I

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, LO/H;->i(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    iget p1, v0, LO/H;->b:I

    if-eq v1, p1, :cond_4

    const/4 p1, 0x1

    goto :goto_3

    :cond_4
    const/4 p1, 0x0

    :goto_3
    return p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .locals 5

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v1, v0, Lx0/b;->K:I

    add-int/lit8 v2, v1, -0x1

    :goto_0
    const/4 v3, -0x1

    if-ge v3, v2, :cond_1

    iget-object v3, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v3, v3, v2

    invoke-interface {p1, v3}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Lx0/b;->l(I)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_1
    iget p1, v0, Lx0/b;->K:I

    if-eq v1, p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    return p1

    :pswitch_0
    const-string v0, "elements"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v1, v0, LO/H;->b:I

    iget-object v2, v0, LO/H;->a:[Ljava/lang/Object;

    add-int/lit8 v3, v1, -0x1

    :goto_2
    const/4 v4, -0x1

    if-ge v4, v3, :cond_4

    aget-object v4, v2, v3

    invoke-interface {p1, v4}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v0, v3}, LO/H;->j(I)Ljava/lang/Object;

    :cond_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    :cond_4
    iget p1, v0, LO/H;->b:I

    if-eq v1, p1, :cond_5

    const/4 p1, 0x1

    goto :goto_3

    :cond_5
    const/4 p1, 0x0

    :goto_3
    return p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p1, p0}, Lx0/c;->a(ILjava/util/List;)V

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    return-object v1

    :pswitch_0
    invoke-static {p1, p0}, LO/Q;->a(ILjava/util/List;)V

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    if-ltz p1, :cond_0

    iget v1, v0, LO/H;->b:I

    if-ge p1, v1, :cond_0

    iget-object v0, v0, LO/H;->a:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    return-object v1

    :cond_0
    invoke-virtual {v0, p1}, LO/H;->m(I)V

    const/4 p1, 0x0

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final size()I
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    return v0

    :pswitch_0
    iget-object v0, p0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, LO/H;

    iget v0, v0, LO/H;->b:I

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final subList(II)Ljava/util/List;
    .locals 2

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-static {p0, p1, p2}, Lx0/c;->b(Ljava/util/List;II)V

    new-instance v0, LO/G;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, p2, v1}, LO/G;-><init>(Ljava/util/List;III)V

    return-object v0

    :pswitch_0
    invoke-static {p0, p1, p2}, LO/Q;->b(Ljava/util/List;II)V

    new-instance v0, LO/G;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, LO/G;-><init>(Ljava/util/List;III)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toArray()[Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 1
    invoke-static {p0}, Lkotlin/jvm/internal/j;->a(Ljava/util/Collection;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 2
    :pswitch_0
    invoke-static {p0}, Lkotlin/jvm/internal/j;->a(Ljava/util/Collection;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 1

    iget v0, p0, LO/F;->I:I

    packed-switch v0, :pswitch_data_0

    .line 3
    invoke-static {p0, p1}, Lkotlin/jvm/internal/j;->b(Ljava/util/Collection;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 4
    :pswitch_0
    const-string v0, "array"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lkotlin/jvm/internal/j;->b(Ljava/util/Collection;[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
