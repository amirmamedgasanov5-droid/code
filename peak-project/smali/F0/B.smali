.class public final LF0/B;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/ListIterator;
.implements LL4/a;


# instance fields
.field public final synthetic I:I

.field public J:I

.field public K:I

.field public L:I

.field public final M:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LF0/v;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LF0/B;->I:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LF0/B;->M:Ljava/lang/Object;

    add-int/lit8 p2, p2, -0x1

    .line 10
    iput p2, p0, LF0/B;->J:I

    const/4 p2, -0x1

    .line 11
    iput p2, p0, LF0/B;->K:I

    .line 12
    invoke-static {p1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void
.end method

.method public constructor <init>(Lg1/s;II)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LF0/B;->I:I

    and-int/lit8 p3, p3, 0x1

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    move p2, v0

    .line 1
    :cond_0
    iget-object p3, p1, Lg1/s;->I:LO/H;

    .line 2
    iget p3, p3, LO/H;->b:I

    .line 3
    invoke-direct {p0, p1, p2, v0, p3}, LF0/B;-><init>(Lg1/s;III)V

    return-void
.end method

.method public constructor <init>(Lg1/s;III)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LF0/B;->I:I

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LF0/B;->M:Ljava/lang/Object;

    .line 14
    iput p2, p0, LF0/B;->J:I

    .line 15
    iput p3, p0, LF0/B;->K:I

    .line 16
    iput p4, p0, LF0/B;->L:I

    return-void
.end method

.method public constructor <init>(Lz4/a;I)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LF0/B;->I:I

    const-string v0, "list"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, LF0/B;->M:Ljava/lang/Object;

    .line 19
    iput p2, p0, LF0/B;->J:I

    const/4 p2, -0x1

    .line 20
    iput p2, p0, LF0/B;->K:I

    .line 21
    invoke-static {p1}, Lz4/a;->e(Lz4/a;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void
.end method

.method public constructor <init>(Lz4/b;I)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LF0/B;->I:I

    const-string v0, "list"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    iput-object p1, p0, LF0/B;->M:Ljava/lang/Object;

    .line 6
    iput p2, p0, LF0/B;->J:I

    const/4 p2, -0x1

    .line 7
    iput p2, p0, LF0/B;->K:I

    .line 8
    invoke-static {p1}, Lz4/b;->e(Lz4/b;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v0, Lz4/a;

    iget-object v0, v0, Lz4/a;->M:Lz4/b;

    invoke-static {v0}, Lz4/b;->e(Lz4/b;)I

    move-result v0

    iget v1, p0, LF0/B;->L:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final add(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LF0/B;->b()V

    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/b;

    invoke-virtual {v1, v0, p1}, Lz4/b;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, LF0/B;->K:I

    invoke-static {v1}, Lz4/b;->e(Lz4/b;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void

    :pswitch_0
    invoke-virtual {p0}, LF0/B;->a()V

    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/a;

    invoke-virtual {v1, v0, p1}, Lz4/a;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, LF0/B;->K:I

    invoke-static {v1}, Lz4/a;->e(Lz4/a;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void

    :pswitch_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation is not supported for read-only collection"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_2
    invoke-virtual {p0}, LF0/B;->c()V

    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1, v0, p1}, LF0/v;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, LF0/B;->K:I

    iget p1, p0, LF0/B;->J:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, LF0/B;->J:I

    invoke-static {v1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 2

    iget-object v0, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v0, Lz4/b;

    invoke-static {v0}, Lz4/b;->e(Lz4/b;)I

    move-result v0

    iget v1, p0, LF0/B;->L:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public c()V
    .locals 2

    iget-object v0, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v0, LF0/v;

    invoke-static {v0}, LF0/w;->f(LF0/v;)I

    move-result v0

    iget v1, p0, LF0/B;->L:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final hasNext()Z
    .locals 3

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/b;

    iget v1, v1, Lz4/b;->J:I

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/a;

    iget v1, v1, Lz4/a;->K:I

    if-ge v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0

    :pswitch_1
    iget v0, p0, LF0/B;->J:I

    iget v1, p0, LF0/B;->L:I

    if-ge v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    return v0

    :pswitch_2
    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1}, LF0/v;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v0, v1, :cond_3

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    return v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final hasPrevious()Z
    .locals 2

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LF0/B;->J:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    iget v0, p0, LF0/B;->J:I

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    return v0

    :pswitch_1
    iget v0, p0, LF0/B;->J:I

    iget v1, p0, LF0/B;->K:I

    if-le v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    return v0

    :pswitch_2
    iget v0, p0, LF0/B;->J:I

    if-ltz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LF0/B;->b()V

    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/b;

    iget v2, v1, Lz4/b;->J:I

    if-ge v0, v2, :cond_0

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, LF0/B;->J:I

    iput v0, p0, LF0/B;->K:I

    iget-object v1, v1, Lz4/b;->I:[Ljava/lang/Object;

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_0
    invoke-virtual {p0}, LF0/B;->a()V

    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/a;

    iget v2, v1, Lz4/a;->K:I

    if-ge v0, v2, :cond_1

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, LF0/B;->J:I

    iput v0, p0, LF0/B;->K:I

    iget-object v2, v1, Lz4/a;->I:[Ljava/lang/Object;

    iget v1, v1, Lz4/a;->J:I

    add-int/2addr v1, v0

    aget-object v0, v2, v1

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_1
    iget-object v0, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v0, Lg1/s;

    iget-object v0, v0, Lg1/s;->I:LO/H;

    iget v1, p0, LF0/B;->J:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, LF0/B;->J:I

    invoke-virtual {v0, v1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.Modifier.Node"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, LH0/p;

    return-object v0

    :pswitch_2
    invoke-virtual {p0}, LF0/B;->c()V

    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LF0/B;->K:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1}, LF0/v;->size()I

    move-result v2

    invoke-static {v0, v2}, LF0/w;->a(II)V

    invoke-virtual {v1, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v1

    iput v0, p0, LF0/B;->J:I

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final nextIndex()I
    .locals 2

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LF0/B;->J:I

    return v0

    :pswitch_0
    iget v0, p0, LF0/B;->J:I

    return v0

    :pswitch_1
    iget v0, p0, LF0/B;->J:I

    iget v1, p0, LF0/B;->K:I

    sub-int/2addr v0, v1

    return v0

    :pswitch_2
    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v0, v0, 0x1

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final previous()Ljava/lang/Object;
    .locals 3

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LF0/B;->b()V

    iget v0, p0, LF0/B;->J:I

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LF0/B;->J:I

    iput v0, p0, LF0/B;->K:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/b;

    iget-object v1, v1, Lz4/b;->I:[Ljava/lang/Object;

    aget-object v0, v1, v0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_0
    invoke-virtual {p0}, LF0/B;->a()V

    iget v0, p0, LF0/B;->J:I

    if-lez v0, :cond_1

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LF0/B;->J:I

    iput v0, p0, LF0/B;->K:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/a;

    iget-object v2, v1, Lz4/a;->I:[Ljava/lang/Object;

    iget v1, v1, Lz4/a;->J:I

    add-int/2addr v1, v0

    aget-object v0, v2, v1

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :pswitch_1
    iget-object v0, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v0, Lg1/s;

    iget-object v0, v0, Lg1/s;->I:LO/H;

    iget v1, p0, LF0/B;->J:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, LF0/B;->J:I

    invoke-virtual {v0, v1}, LO/H;->e(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type androidx.compose.ui.Modifier.Node"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, LH0/p;

    return-object v0

    :pswitch_2
    invoke-virtual {p0}, LF0/B;->c()V

    iget v0, p0, LF0/B;->J:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1}, LF0/v;->size()I

    move-result v2

    invoke-static {v0, v2}, LF0/w;->a(II)V

    iget v0, p0, LF0/B;->J:I

    iput v0, p0, LF0/B;->K:I

    invoke-virtual {v1, v0}, LF0/v;->get(I)Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, LF0/B;->J:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, LF0/B;->J:I

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final previousIndex()I
    .locals 2

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v0, v0, -0x1

    return v0

    :pswitch_0
    iget v0, p0, LF0/B;->J:I

    add-int/lit8 v0, v0, -0x1

    return v0

    :pswitch_1
    iget v0, p0, LF0/B;->J:I

    iget v1, p0, LF0/B;->K:I

    sub-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    return v0

    :pswitch_2
    iget v0, p0, LF0/B;->J:I

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 3

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LF0/B;->b()V

    iget v0, p0, LF0/B;->K:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v2, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v2, Lz4/b;

    invoke-virtual {v2, v0}, Lz4/b;->c(I)Ljava/lang/Object;

    iget v0, p0, LF0/B;->K:I

    iput v0, p0, LF0/B;->J:I

    iput v1, p0, LF0/B;->K:I

    invoke-static {v2}, Lz4/b;->e(Lz4/b;)I

    move-result v0

    iput v0, p0, LF0/B;->L:I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Call next() or previous() before removing element from the iterator."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-virtual {p0}, LF0/B;->a()V

    iget v0, p0, LF0/B;->K:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v2, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v2, Lz4/a;

    invoke-virtual {v2, v0}, Lz4/a;->c(I)Ljava/lang/Object;

    iget v0, p0, LF0/B;->K:I

    iput v0, p0, LF0/B;->J:I

    iput v1, p0, LF0/B;->K:I

    invoke-static {v2}, Lz4/a;->e(Lz4/a;)I

    move-result v0

    iput v0, p0, LF0/B;->L:I

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Call next() or previous() before removing element from the iterator."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Operation is not supported for read-only collection"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_2
    invoke-virtual {p0}, LF0/B;->c()V

    iget v0, p0, LF0/B;->K:I

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1, v0}, LF0/v;->remove(I)Ljava/lang/Object;

    iget v0, p0, LF0/B;->J:I

    const/4 v2, -0x1

    add-int/2addr v0, v2

    iput v0, p0, LF0/B;->J:I

    iput v2, p0, LF0/B;->K:I

    invoke-static {v1}, LF0/w;->f(LF0/v;)I

    move-result v0

    iput v0, p0, LF0/B;->L:I

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final set(Ljava/lang/Object;)V
    .locals 2

    iget v0, p0, LF0/B;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LF0/B;->b()V

    iget v0, p0, LF0/B;->K:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/b;

    invoke-virtual {v1, v0, p1}, Lz4/b;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Call next() or previous() before replacing element from the iterator."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-virtual {p0}, LF0/B;->a()V

    iget v0, p0, LF0/B;->K:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, Lz4/a;

    invoke-virtual {v1, v0, p1}, Lz4/a;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Call next() or previous() before replacing element from the iterator."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string v0, "Operation is not supported for read-only collection"

    invoke-direct {p1, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_2
    invoke-virtual {p0}, LF0/B;->c()V

    iget v0, p0, LF0/B;->K:I

    if-ltz v0, :cond_2

    iget-object v1, p0, LF0/B;->M:Ljava/lang/Object;

    check-cast v1, LF0/v;

    invoke-virtual {v1, v0, p1}, LF0/v;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-static {v1}, LF0/w;->f(LF0/v;)I

    move-result p1

    iput p1, p0, LF0/B;->L:I

    return-void

    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot call set before the first call to next() or previous() or immediately after a call to add() or remove()"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
