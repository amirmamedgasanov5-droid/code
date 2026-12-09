.class public interface abstract Le1/L;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public a(Le1/q;Ljava/util/List;I)I
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/K;

    new-instance v5, Le1/j;

    sget-object v6, Le1/r;->J:Le1/r;

    sget-object v7, Le1/s;->I:Le1/s;

    const/4 v8, 0x0

    invoke-direct {v5, v4, v6, v7, v8}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x7

    invoke-static {v2, p3, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public c(Le1/q;Ljava/util/List;I)I
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/K;

    new-instance v5, Le1/j;

    sget-object v6, Le1/r;->I:Le1/r;

    sget-object v7, Le1/s;->I:Le1/s;

    const/4 v8, 0x0

    invoke-direct {v5, v4, v6, v7, v8}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x7

    invoke-static {v2, p3, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->a()I

    move-result p1

    return p1
.end method

.method public e(Le1/q;Ljava/util/List;I)I
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/K;

    new-instance v5, Le1/j;

    sget-object v6, Le1/r;->I:Le1/r;

    sget-object v7, Le1/s;->J:Le1/s;

    const/4 v8, 0x0

    invoke-direct {v5, v4, v6, v7, v8}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/16 p2, 0xd

    invoke-static {p3, v2, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method

.method public g(Le1/q;Ljava/util/List;I)I
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_0

    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Le1/K;

    new-instance v5, Le1/j;

    sget-object v6, Le1/r;->J:Le1/r;

    sget-object v7, Le1/s;->J:Le1/s;

    const/4 v8, 0x0

    invoke-direct {v5, v4, v6, v7, v8}, Le1/j;-><init>(Le1/K;Ljava/lang/Enum;Ljava/lang/Enum;I)V

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const/16 p2, 0xd

    invoke-static {p3, v2, p2}, LD1/b;->b(III)J

    move-result-wide p2

    new-instance v1, Le1/u;

    invoke-interface {p1}, Le1/q;->getLayoutDirection()LD1/m;

    move-result-object v2

    invoke-direct {v1, p1, v2}, Le1/u;-><init>(Le1/q;LD1/m;)V

    invoke-interface {p0, v1, v0, p2, p3}, Le1/L;->h(Le1/N;Ljava/util/List;J)Le1/M;

    move-result-object p1

    invoke-interface {p1}, Le1/M;->b()I

    move-result p1

    return p1
.end method

.method public abstract h(Le1/N;Ljava/util/List;J)Le1/M;
.end method
