.class public abstract LT4/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Comparable;


# static fields
.field public static final I:J

.field public static final J:J

.field public static final synthetic K:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    sget v0, LT4/b;->a:I

    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    invoke-static {v0, v1}, LO3/N3;->a(J)J

    move-result-wide v0

    sput-wide v0, LT4/a;->I:J

    const-wide v0, -0x3fffffffffffffffL    # -2.0000000000000004

    invoke-static {v0, v1}, LO3/N3;->a(J)J

    move-result-wide v0

    sput-wide v0, LT4/a;->J:J

    return-void
.end method

.method public static final a(JJ)J
    .locals 6

    const v0, 0xf4240

    int-to-long v0, v0

    div-long v2, p2, v0

    add-long/2addr p0, v2

    const-wide v4, -0x431bde82d7aL

    cmp-long v4, v4, p0

    if-gtz v4, :cond_0

    const-wide v4, 0x431bde82d7bL

    cmp-long v4, p0, v4

    if-gez v4, :cond_0

    mul-long/2addr v2, v0

    sub-long/2addr p2, v2

    mul-long/2addr p0, v0

    add-long/2addr p0, p2

    const/4 p2, 0x1

    shl-long/2addr p0, p2

    sget p2, LT4/b;->a:I

    goto :goto_0

    :cond_0
    invoke-static {p0, p1}, LO3/y3;->g(J)J

    move-result-wide p0

    invoke-static {p0, p1}, LO3/N3;->a(J)J

    move-result-wide p0

    :goto_0
    return-wide p0
.end method

.method public static final b(J)Z
    .locals 2

    sget-wide v0, LT4/a;->I:J

    cmp-long v0, p0, v0

    if-eqz v0, :cond_1

    sget-wide v0, LT4/a;->J:J

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
