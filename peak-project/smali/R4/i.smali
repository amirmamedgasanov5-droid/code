.class public abstract LR4/i;
.super LR4/j;
.source "SourceFile"


# direct methods
.method public static b(Ljava/util/Iterator;)LR4/g;
    .locals 2

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, LR4/k;

    const/4 v1, 0x0

    invoke-direct {v0, v1, p0}, LR4/k;-><init>(ILjava/lang/Object;)V

    new-instance p0, LR4/a;

    invoke-direct {p0, v0}, LR4/a;-><init>(LR4/g;)V

    return-object p0
.end method

.method public static c(LK4/c;Ljava/lang/Object;)LR4/g;
    .locals 3

    if-nez p1, :cond_0

    sget-object p0, LR4/c;->a:LR4/c;

    goto :goto_0

    :cond_0
    new-instance v0, LR4/f;

    new-instance v1, LA2/e;

    const/16 v2, 0x9

    invoke-direct {v1, v2, p1}, LA2/e;-><init>(ILjava/lang/Object;)V

    const/4 p1, 0x0

    invoke-direct {v0, v1, p1, p0}, LR4/f;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    move-object p0, v0

    :goto_0
    return-object p0
.end method

.method public static d(LR4/g;)Ljava/util/List;
    .locals 2

    invoke-interface {p0}, LR4/g;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object p0, Ly4/s;->I:Ly4/s;

    return-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, LP3/v5;->d(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v1
.end method
