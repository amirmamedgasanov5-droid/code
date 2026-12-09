.class public final LX4/G;
.super LY4/c;
.source "SourceFile"


# instance fields
.field public a:J

.field public b:LU4/g;


# virtual methods
.method public final a(LY/H;)Z
    .locals 4

    check-cast p1, LX4/E;

    iget-wide v0, p0, LX4/G;->a:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-wide v0, p1, LX4/E;->Q:J

    iget-wide v2, p1, LX4/E;->R:J

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    iput-wide v0, p1, LX4/E;->R:J

    :cond_1
    iput-wide v0, p0, LX4/G;->a:J

    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method public final b(LY/H;)[LB4/d;
    .locals 4

    check-cast p1, LX4/E;

    iget-wide v0, p0, LX4/G;->a:J

    const-wide/16 v2, -0x1

    iput-wide v2, p0, LX4/G;->a:J

    const/4 v2, 0x0

    iput-object v2, p0, LX4/G;->b:LU4/g;

    invoke-virtual {p1, v0, v1}, LX4/E;->v(J)[LB4/d;

    move-result-object p1

    return-object p1
.end method
