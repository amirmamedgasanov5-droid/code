.class public interface abstract LR/G0;
.super Ljava/lang/Object;
.source "SourceFile"


# virtual methods
.method public abstract b()Z
.end method

.method public abstract c(LR/r;LR/r;LR/r;)J
.end method

.method public abstract f(JLR/r;LR/r;LR/r;)LR/r;
.end method

.method public abstract o(JLR/r;LR/r;LR/r;)LR/r;
.end method

.method public t(LR/r;LR/r;LR/r;)LR/r;
    .locals 6

    invoke-interface {p0, p1, p2, p3}, LR/G0;->c(LR/r;LR/r;LR/r;)J

    move-result-wide v1

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-interface/range {v0 .. v5}, LR/G0;->o(JLR/r;LR/r;LR/r;)LR/r;

    move-result-object p1

    return-object p1
.end method
