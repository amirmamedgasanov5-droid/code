.class public abstract LO3/p;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static a(LB4/g;LB4/h;)LB4/g;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, LB4/g;->getKey()LB4/h;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static b(LB4/g;LB4/h;)LB4/i;
    .locals 1

    const-string v0, "key"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0}, LB4/g;->getKey()LB4/h;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p0, LB4/j;->I:LB4/j;

    :cond_0
    return-object p0
.end method

.method public static c(LB4/g;LB4/i;)LB4/i;
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LB4/j;->I:LB4/j;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LB4/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, LB4/b;-><init>(I)V

    invoke-interface {p1, v0, p0}, LB4/i;->s(LK4/e;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, LB4/i;

    :goto_0
    return-object p0
.end method
