.class public abstract LP3/Z4;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(JJ)J
    .locals 7

    invoke-static {p0, p1}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {p0, p1}, Lr1/M;->e(J)I

    move-result v1

    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v2

    invoke-static {p0, p1}, Lr1/M;->e(J)I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ge v2, v3, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    invoke-static {p0, p1}, Lr1/M;->f(J)I

    move-result v3

    invoke-static {p2, p3}, Lr1/M;->e(J)I

    move-result v6

    if-ge v3, v6, :cond_1

    move v3, v4

    goto :goto_1

    :cond_1
    move v3, v5

    :goto_1
    and-int/2addr v2, v3

    if-eqz v2, :cond_9

    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v2

    invoke-static {p0, p1}, Lr1/M;->f(J)I

    move-result v3

    if-gt v2, v3, :cond_2

    move v2, v4

    goto :goto_2

    :cond_2
    move v2, v5

    :goto_2
    invoke-static {p0, p1}, Lr1/M;->e(J)I

    move-result v3

    invoke-static {p2, p3}, Lr1/M;->e(J)I

    move-result v6

    if-gt v3, v6, :cond_3

    move v3, v4

    goto :goto_3

    :cond_3
    move v3, v5

    :goto_3
    and-int/2addr v2, v3

    if-eqz v2, :cond_4

    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v0

    move v1, v0

    goto :goto_7

    :cond_4
    invoke-static {p0, p1}, Lr1/M;->f(J)I

    move-result v2

    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v3

    if-gt v2, v3, :cond_5

    move v2, v4

    goto :goto_4

    :cond_5
    move v2, v5

    :goto_4
    invoke-static {p2, p3}, Lr1/M;->e(J)I

    move-result v3

    invoke-static {p0, p1}, Lr1/M;->e(J)I

    move-result p0

    if-gt v3, p0, :cond_6

    goto :goto_5

    :cond_6
    move v4, v5

    :goto_5
    and-int p0, v2, v4

    if-eqz p0, :cond_7

    invoke-static {p2, p3}, Lr1/M;->d(J)I

    move-result p0

    :goto_6
    sub-int/2addr v1, p0

    goto :goto_7

    :cond_7
    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result p0

    invoke-static {p2, p3}, Lr1/M;->e(J)I

    move-result p1

    if-ge v0, p1, :cond_8

    if-gt p0, v0, :cond_8

    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v0

    invoke-static {p2, p3}, Lr1/M;->d(J)I

    move-result p0

    goto :goto_6

    :cond_8
    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result v1

    goto :goto_7

    :cond_9
    invoke-static {p2, p3}, Lr1/M;->f(J)I

    move-result p0

    if-le v1, p0, :cond_a

    invoke-static {p2, p3}, Lr1/M;->d(J)I

    move-result p0

    sub-int/2addr v0, p0

    invoke-static {p2, p3}, Lr1/M;->d(J)I

    move-result p0

    goto :goto_6

    :cond_a
    :goto_7
    invoke-static {v0, v1}, Lr1/D;->b(II)J

    move-result-wide p0

    return-wide p0
.end method
