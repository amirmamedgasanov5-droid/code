.class public interface abstract LR/A;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LR/l;


# virtual methods
.method public a(LR/E0;)LR/G0;
    .locals 0

    new-instance p1, LI0/a;

    invoke-direct {p1, p0}, LI0/a;-><init>(LR/A;)V

    return-object p1
.end method

.method public abstract b(JFFF)F
.end method

.method public abstract c(JFFF)F
.end method

.method public abstract d(FFF)J
.end method

.method public f(FFF)F
    .locals 6

    invoke-interface {p0, p1, p2, p3}, LR/A;->d(FFF)J

    move-result-wide v1

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-interface/range {v0 .. v5}, LR/A;->c(JFFF)F

    move-result p1

    return p1
.end method
