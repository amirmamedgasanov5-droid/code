.class public abstract LP3/e0;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(FIJZ)J
    .locals 0

    if-nez p4, :cond_0

    const/4 p4, 0x2

    invoke-static {p1, p4}, LO3/u;->a(II)Z

    move-result p4

    if-nez p4, :cond_0

    const/4 p4, 0x4

    invoke-static {p1, p4}, LO3/u;->a(II)Z

    move-result p4

    if-nez p4, :cond_0

    const/4 p4, 0x5

    invoke-static {p1, p4}, LO3/u;->a(II)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    invoke-static {p2, p3}, LD1/a;->d(J)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p2, p3}, LD1/a;->h(J)I

    move-result p1

    goto :goto_0

    :cond_1
    const p1, 0x7fffffff

    :goto_0
    invoke-static {p2, p3}, LD1/a;->j(J)I

    move-result p4

    if-ne p4, p1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lf0/O;->j(F)I

    move-result p0

    invoke-static {p2, p3}, LD1/a;->j(J)I

    move-result p4

    invoke-static {p0, p4, p1}, LO3/y3;->e(III)I

    move-result p1

    :goto_1
    invoke-static {p2, p3}, LD1/a;->g(J)I

    move-result p0

    const/4 p2, 0x0

    invoke-static {p2, p1, p2, p0}, LO3/x;->b(IIII)J

    move-result-wide p0

    return-wide p0
.end method
