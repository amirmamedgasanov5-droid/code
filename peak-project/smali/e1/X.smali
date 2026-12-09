.class public abstract Le1/X;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public I:I

.field public J:I

.field public K:J

.field public L:J

.field public M:J


# direct methods
.method public constructor <init>()V
    .locals 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    int-to-long v0, v0

    const/16 v2, 0x20

    shl-long v2, v0, v2

    const-wide v4, 0xffffffffL

    and-long/2addr v0, v4

    or-long/2addr v0, v2

    iput-wide v0, p0, Le1/X;->K:J

    sget-wide v0, Le1/Z;->a:J

    iput-wide v0, p0, Le1/X;->L:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Le1/X;->M:J

    return-void
.end method


# virtual methods
.method public abstract A0(Le1/l;)I
.end method

.method public C0()I
    .locals 4

    iget-wide v0, p0, Le1/X;->K:J

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public F0()I
    .locals 3

    iget-wide v0, p0, Le1/X;->K:J

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public final G0()V
    .locals 9

    iget-wide v0, p0, Le1/X;->K:J

    const/16 v2, 0x20

    shr-long/2addr v0, v2

    long-to-int v0, v0

    iget-wide v3, p0, Le1/X;->L:J

    invoke-static {v3, v4}, LD1/a;->j(J)I

    move-result v1

    iget-wide v3, p0, Le1/X;->L:J

    invoke-static {v3, v4}, LD1/a;->h(J)I

    move-result v3

    invoke-static {v0, v1, v3}, LO3/y3;->e(III)I

    move-result v0

    iput v0, p0, Le1/X;->I:I

    iget-wide v0, p0, Le1/X;->K:J

    const-wide v3, 0xffffffffL

    and-long/2addr v0, v3

    long-to-int v0, v0

    iget-wide v5, p0, Le1/X;->L:J

    invoke-static {v5, v6}, LD1/a;->i(J)I

    move-result v1

    iget-wide v5, p0, Le1/X;->L:J

    invoke-static {v5, v6}, LD1/a;->g(J)I

    move-result v5

    invoke-static {v0, v1, v5}, LO3/y3;->e(III)I

    move-result v0

    iput v0, p0, Le1/X;->J:I

    iget v1, p0, Le1/X;->I:I

    iget-wide v5, p0, Le1/X;->K:J

    shr-long v7, v5, v2

    long-to-int v7, v7

    sub-int/2addr v1, v7

    div-int/lit8 v1, v1, 0x2

    and-long/2addr v5, v3

    long-to-int v5, v5

    sub-int/2addr v0, v5

    div-int/lit8 v0, v0, 0x2

    int-to-long v5, v1

    shl-long v1, v5, v2

    int-to-long v5, v0

    and-long/2addr v3, v5

    or-long v0, v1, v3

    iput-wide v0, p0, Le1/X;->M:J

    return-void
.end method

.method public abstract H0(JFLK4/c;)V
.end method

.method public I0(JFLR0/c;)V
    .locals 0

    const/4 p4, 0x0

    invoke-virtual {p0, p1, p2, p3, p4}, Le1/X;->H0(JFLK4/c;)V

    return-void
.end method

.method public final M0(J)V
    .locals 2

    iget-wide v0, p0, Le1/X;->K:J

    invoke-static {v0, v1, p1, p2}, LD1/l;->a(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iput-wide p1, p0, Le1/X;->K:J

    invoke-virtual {p0}, Le1/X;->G0()V

    :cond_0
    return-void
.end method

.method public final N0(J)V
    .locals 2

    iget-wide v0, p0, Le1/X;->L:J

    invoke-static {v0, v1, p1, p2}, LD1/a;->b(JJ)Z

    move-result v0

    if-nez v0, :cond_0

    iput-wide p1, p0, Le1/X;->L:J

    invoke-virtual {p0}, Le1/X;->G0()V

    :cond_0
    return-void
.end method

.method public U()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
