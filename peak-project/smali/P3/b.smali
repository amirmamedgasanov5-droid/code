.class public LP3/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public final synthetic I:I

.field public final J:Ljava/util/Iterator;

.field public K:Ljava/lang/Object;

.field public final synthetic L:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LP3/c;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LP3/b;->I:I

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/b;->L:Ljava/lang/Object;

    iget-object p1, p1, LP3/c;->K:LP3/o;

    invoke-virtual {p1}, LP3/o;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, LP3/b;->J:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(LP3/d;Ljava/util/Iterator;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, LP3/b;->I:I

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LP3/b;->J:Ljava/util/Iterator;

    iput-object p1, p0, LP3/b;->L:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LP3/g;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LP3/b;->I:I

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/b;->L:Ljava/lang/Object;

    iget-object p1, p1, LP3/g;->J:Ljava/util/Collection;

    iput-object p1, p0, LP3/b;->K:Ljava/lang/Object;

    instance-of v0, p1, Ljava/util/List;

    if-eqz v0, :cond_0

    .line 5
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object p1

    goto :goto_0

    .line 6
    :cond_0
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 7
    :goto_0
    iput-object p1, p0, LP3/b;->J:Ljava/util/Iterator;

    return-void
.end method

.method public constructor <init>(LP3/g;Ljava/util/ListIterator;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, LP3/b;->I:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/b;->L:Ljava/lang/Object;

    iget-object p1, p1, LP3/g;->J:Ljava/util/Collection;

    iput-object p1, p0, LP3/b;->K:Ljava/lang/Object;

    iput-object p2, p0, LP3/b;->J:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    iget-object v0, p0, LP3/b;->L:Ljava/lang/Object;

    check-cast v0, LP3/g;

    invoke-virtual {v0}, LP3/g;->c()V

    iget-object v0, v0, LP3/g;->J:Ljava/util/Collection;

    iget-object v1, p0, LP3/b;->K:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final hasNext()Z
    .locals 1

    iget v0, p0, LP3/b;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LP3/b;->a()V

    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0

    :pswitch_0
    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0

    :pswitch_1
    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final next()Ljava/lang/Object;
    .locals 5

    iget v0, p0, LP3/b;->I:I

    packed-switch v0, :pswitch_data_0

    invoke-virtual {p0}, LP3/b;->a()V

    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_0
    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    iput-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_1
    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    iput-object v1, p0, LP3/b;->K:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v2, p0, LP3/b;->L:Ljava/lang/Object;

    check-cast v2, LP3/c;

    iget-object v2, v2, LP3/c;->L:LP3/j;

    check-cast v0, Ljava/util/List;

    instance-of v3, v0, Ljava/util/RandomAccess;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    new-instance v3, LP3/e;

    invoke-direct {v3, v2, v1, v0, v4}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    goto :goto_0

    :cond_0
    new-instance v3, LP3/g;

    invoke-direct {v3, v2, v1, v0, v4}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    :goto_0
    new-instance v0, LP3/q;

    invoke-direct {v0, v1, v3}, LP3/q;-><init>(Ljava/lang/Object;LP3/g;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 2

    iget v0, p0, LP3/b;->I:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-object v0, p0, LP3/b;->L:Ljava/lang/Object;

    check-cast v0, LP3/g;

    iget-object v1, v0, LP3/g;->M:LP3/j;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, LP3/g;->d()V

    return-void

    :pswitch_0
    iget-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/Map$Entry;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    iget-object v1, p0, LP3/b;->L:Ljava/lang/Object;

    check-cast v1, LP3/d;

    iget-object v1, v1, LP3/d;->J:LP3/j;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no calls to next() since the last call to remove()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1
    iget-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    iget-object v0, p0, LP3/b;->J:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    iget-object v0, p0, LP3/b;->L:Ljava/lang/Object;

    check-cast v0, LP3/c;

    iget-object v0, v0, LP3/c;->L:LP3/j;

    iget-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    iget-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, LP3/b;->K:Ljava/lang/Object;

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no calls to next() since the last call to remove()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
