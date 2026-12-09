.class public final LI1/m;
.super LI1/h;
.source "SourceFile"


# virtual methods
.method public final i(Ljava/lang/Throwable;)Z
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public final j(Ljava/lang/Object;)Z
    .locals 2

    if-nez p1, :cond_0

    sget-object p1, LI1/h;->O:Ljava/lang/Object;

    :cond_0
    sget-object v0, LI1/h;->N:LO3/C2;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, LO3/C2;->b(LI1/h;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, LI1/h;->c(LI1/h;)V

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
