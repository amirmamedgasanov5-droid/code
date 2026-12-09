.class public final Lf1/a;
.super LO3/B4;
.source "SourceFile"


# instance fields
.field public a:LY/Q;


# virtual methods
.method public final a(Lf1/f;)Z
    .locals 1

    iget-object v0, p0, Lf1/a;->a:LY/Q;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LY/c;->c:Lf1/f;

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public final b(Lf1/f;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lf1/a;->a:LY/Q;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, LY/c;->c:Lf1/f;

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Check failed."

    invoke-static {p1}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object p1, p0, Lf1/a;->a:LY/Q;

    iget-object p1, p1, LY/Q;->c:Lv0/g0;

    invoke-virtual {p1}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, LY/p0;

    return-object p1
.end method
