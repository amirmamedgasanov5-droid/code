.class public final Lq0/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LH1/M;


# instance fields
.field public final I:LH0/d;

.field public final J:Lq0/j;

.field public K:J


# direct methods
.method public constructor <init>(LH0/d;Lq0/j;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/i;->I:LH0/d;

    iput-object p2, p0, Lq0/i;->J:Lq0/j;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lq0/i;->K:J

    return-void
.end method


# virtual methods
.method public final f(LD1/k;JLD1/m;J)J
    .locals 6

    iget-object p2, p0, Lq0/i;->J:Lq0/j;

    invoke-interface {p2}, Lq0/j;->a()J

    move-result-wide p2

    const-wide v0, 0x7fffffff7fffffffL

    and-long/2addr v0, p2

    const-wide v2, 0x7fc000007fc00000L    # 2.247117487993712E307

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide p2, p0, Lq0/i;->K:J

    :goto_0
    iput-wide p2, p0, Lq0/i;->K:J

    iget-object v0, p0, Lq0/i;->I:LH0/d;

    const-wide/16 v3, 0x0

    move-wide v1, p5

    move-object v5, p4

    invoke-interface/range {v0 .. v5}, LH0/d;->a(JJLD1/m;)J

    move-result-wide p4

    iget p6, p1, LD1/k;->a:I

    int-to-long v0, p6

    const/16 p6, 0x20

    shl-long/2addr v0, p6

    iget p1, p1, LD1/k;->b:I

    int-to-long v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    invoke-static {p2, p3}, LO3/A;->a(J)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, LD1/j;->d(JJ)J

    move-result-wide p1

    invoke-static {p1, p2, p4, p5}, LD1/j;->d(JJ)J

    move-result-wide p1

    return-wide p1
.end method
