.class public final LP3/c;
.super Ljava/util/AbstractMap;
.source "SourceFile"


# instance fields
.field public transient I:LP3/a;

.field public transient J:LP3/n;

.field public final transient K:LP3/o;

.field public final synthetic L:LP3/j;


# direct methods
.method public constructor <init>(LP3/j;LP3/o;)V
    .locals 0

    iput-object p1, p0, LP3/c;->L:LP3/j;

    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    iput-object p2, p0, LP3/c;->K:LP3/o;

    return-void
.end method


# virtual methods
.method public final clear()V
    .locals 3

    iget-object v0, p0, LP3/c;->L:LP3/j;

    iget-object v0, v0, LP3/j;->K:LP3/o;

    iget-object v1, p0, LP3/c;->K:LP3/o;

    if-ne v1, v0, :cond_1

    invoke-virtual {v0}, LP3/o;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->clear()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, LP3/o;->clear()V

    return-void

    :cond_1
    new-instance v0, LP3/b;

    invoke-direct {v0, p0}, LP3/b;-><init>(LP3/c;)V

    :goto_1
    invoke-virtual {v0}, LP3/b;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, LP3/b;->next()Ljava/lang/Object;

    invoke-virtual {v0}, LP3/b;->remove()V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .locals 1

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    invoke-virtual {v0, p1}, LP3/o;->containsKey(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final entrySet()Ljava/util/Set;
    .locals 1

    iget-object v0, p0, LP3/c;->I:LP3/a;

    if-nez v0, :cond_0

    new-instance v0, LP3/a;

    invoke-direct {v0, p0}, LP3/a;-><init>(LP3/c;)V

    iput-object v0, p0, LP3/c;->I:LP3/a;

    :cond_0
    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .locals 1

    if-eq p0, p1, :cond_1

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {v0, p1}, LP3/o;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object v0, v1

    :goto_0
    check-cast v0, Ljava/util/Collection;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v2, p0, LP3/c;->L:LP3/j;

    check-cast v0, Ljava/util/List;

    instance-of v3, v0, Ljava/util/RandomAccess;

    if-eqz v3, :cond_1

    new-instance v3, LP3/e;

    invoke-direct {v3, v2, p1, v0, v1}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    goto :goto_1

    :cond_1
    new-instance v3, LP3/g;

    invoke-direct {v3, v2, p1, v0, v1}, LP3/g;-><init>(LP3/j;Ljava/lang/Object;Ljava/util/List;LP3/g;)V

    :goto_1
    return-object v3
.end method

.method public final hashCode()I
    .locals 1

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final keySet()Ljava/util/Set;
    .locals 3

    iget-object v0, p0, LP3/c;->L:LP3/j;

    iget-object v1, v0, LP3/i;->I:LP3/d;

    if-nez v1, :cond_0

    new-instance v1, LP3/d;

    iget-object v2, v0, LP3/j;->K:LP3/o;

    invoke-direct {v1, v0, v2}, LP3/d;-><init>(LP3/j;LP3/o;)V

    iput-object v1, v0, LP3/i;->I:LP3/d;

    :cond_0
    return-object v1
.end method

.method public final bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0, p1}, LP3/o;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    invoke-interface {p1}, Ljava/util/Collection;->clear()V

    return-object v0
.end method

.method public final size()I
    .locals 1

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, LP3/o;->size()I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, LP3/c;->K:LP3/o;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final values()Ljava/util/Collection;
    .locals 1

    iget-object v0, p0, LP3/c;->J:LP3/n;

    if-nez v0, :cond_0

    new-instance v0, LP3/n;

    invoke-direct {v0, p0}, LP3/n;-><init>(LP3/c;)V

    iput-object v0, p0, LP3/c;->J:LP3/n;

    :cond_0
    return-object v0
.end method
