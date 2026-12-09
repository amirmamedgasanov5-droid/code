.class public interface abstract LR/I0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/J0;


# virtual methods
.method public c(LR/r;LR/r;LR/r;)J
    .locals 2

    invoke-interface {p0}, LR/I0;->p()I

    move-result p1

    invoke-interface {p0}, LR/I0;->h()I

    move-result p2

    add-int/2addr p2, p1

    int-to-long p1, p2

    const-wide/32 v0, 0xf4240

    mul-long/2addr p1, v0

    return-wide p1
.end method

.method public abstract h()I
.end method

.method public abstract p()I
.end method
