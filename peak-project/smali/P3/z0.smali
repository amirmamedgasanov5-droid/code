.class public abstract LP3/z0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lt1/d;


# virtual methods
.method public abstract a(I)I
.end method

.method public abstract b(I)I
.end method

.method public h(I)I
    .locals 0

    invoke-virtual {p0, p1}, LP3/z0;->b(I)I

    move-result p1

    return p1
.end method

.method public m(I)I
    .locals 0

    invoke-virtual {p0, p1}, LP3/z0;->a(I)I

    move-result p1

    return p1
.end method

.method public p(I)I
    .locals 2

    invoke-virtual {p0, p1}, LP3/z0;->a(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, LP3/z0;->a(I)I

    move-result v1

    if-ne v1, v0, :cond_1

    move p1, v0

    :cond_1
    return p1
.end method

.method public q(I)I
    .locals 2

    invoke-virtual {p0, p1}, LP3/z0;->b(I)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0, p1}, LP3/z0;->b(I)I

    move-result v1

    if-ne v1, v0, :cond_1

    move p1, v0

    :cond_1
    return p1
.end method
