.class public abstract LO3/N3;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static final a(J)J
    .locals 2

    const/4 v0, 0x1

    shl-long/2addr p0, v0

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    sget v0, LT4/a;->K:I

    sget v0, LT4/b;->a:I

    return-wide p0
.end method

.method public static final b(JLT4/c;)J
    .locals 6

    const-string v0, "unit"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, LT4/c;->J:LT4/c;

    const-string v1, "sourceUnit"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/k;->g(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p2, LT4/c;->I:Ljava/util/concurrent/TimeUnit;

    const-wide v2, 0x3ffffffffffa14bfL    # 1.9999999999138678

    iget-object v0, v0, LT4/c;->I:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v2

    neg-long v4, v2

    cmp-long v4, v4, p0

    if-gtz v4, :cond_0

    cmp-long v2, p0, v2

    if-gtz v2, :cond_0

    invoke-virtual {v0, p0, p1, v1}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide p0

    const/4 p2, 0x1

    shl-long/2addr p0, p2

    sget p2, LT4/a;->K:I

    sget p2, LT4/b;->a:I

    return-wide p0

    :cond_0
    sget-object v0, LT4/c;->K:LT4/c;

    invoke-static {p0, p1, p2, v0}, LO3/O3;->a(JLT4/c;LT4/c;)J

    move-result-wide p0

    invoke-static {p0, p1}, LO3/y3;->g(J)J

    move-result-wide p0

    invoke-static {p0, p1}, LO3/N3;->a(J)J

    move-result-wide p0

    return-wide p0
.end method
