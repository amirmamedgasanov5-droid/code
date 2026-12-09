.class public final Le1/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/v;


# instance fields
.field public final I:Lg1/S;


# direct methods
.method public constructor <init>(Lg1/S;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/J;->I:Lg1/S;

    return-void
.end method


# virtual methods
.method public final B(Le1/v;JZ)J
    .locals 10

    instance-of v0, p1, Le1/J;

    iget-object v1, p0, Le1/J;->I:Lg1/S;

    const-wide v2, 0xffffffffL

    const/16 v4, 0x20

    if-eqz v0, :cond_1

    check-cast p1, Le1/J;

    iget-object p1, p1, Le1/J;->I:Lg1/S;

    iget-object v0, p1, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->C1()V

    iget-object v0, v1, Lg1/S;->W:Lg1/j0;

    iget-object v5, p1, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, v5}, Lg1/j0;->p1(Lg1/j0;)Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    if-eqz v0, :cond_0

    xor-int/lit8 p4, p4, 0x1

    invoke-virtual {p1, v0, p4}, Lg1/S;->l1(Lg1/S;Z)J

    move-result-wide v5

    invoke-static {p2, p3}, LO3/A;->a(J)J

    move-result-wide p1

    invoke-static {v5, v6, p1, p2}, LD1/j;->d(JJ)J

    move-result-wide p1

    invoke-virtual {v1, v0, p4}, Lg1/S;->l1(Lg1/S;Z)J

    move-result-wide p3

    invoke-static {p1, p2, p3, p4}, LD1/j;->c(JJ)J

    move-result-wide p1

    shr-long p3, p1, v4

    long-to-int p3, p3

    int-to-float p3, p3

    and-long/2addr p1, v2

    long-to-int p1, p1

    int-to-float p1, p1

    invoke-static {p3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long p2, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long v0, p1

    shl-long p1, p2, v4

    and-long p3, v0, v2

    or-long/2addr p1, p3

    goto :goto_0

    :cond_0
    invoke-static {p1}, Le1/d0;->j(Lg1/S;)Lg1/S;

    move-result-object v0

    xor-int/lit8 v5, p4, 0x1

    invoke-virtual {p1, v0, v5}, Lg1/S;->l1(Lg1/S;Z)J

    move-result-wide v6

    iget-wide v8, v0, Lg1/S;->X:J

    invoke-static {v6, v7, v8, v9}, LD1/j;->d(JJ)J

    move-result-wide v6

    invoke-static {p2, p3}, LO3/A;->a(J)J

    move-result-wide p1

    invoke-static {v6, v7, p1, p2}, LD1/j;->d(JJ)J

    move-result-wide p1

    invoke-static {v1}, Le1/d0;->j(Lg1/S;)Lg1/S;

    move-result-object p3

    invoke-virtual {v1, p3, v5}, Lg1/S;->l1(Lg1/S;Z)J

    move-result-wide v5

    iget-wide v7, p3, Lg1/S;->X:J

    invoke-static {v5, v6, v7, v8}, LD1/j;->d(JJ)J

    move-result-wide v5

    invoke-static {p1, p2, v5, v6}, LD1/j;->c(JJ)J

    move-result-wide p1

    shr-long v5, p1, v4

    long-to-int v1, v5

    int-to-float v1, v1

    and-long/2addr p1, v2

    long-to-int p1, p1

    int-to-float p1, p1

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p2

    int-to-long v5, p2

    invoke-static {p1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result p1

    int-to-long p1, p1

    shl-long v4, v5, v4

    and-long/2addr p1, v2

    or-long/2addr p1, v4

    iget-object p3, p3, Lg1/S;->W:Lg1/j0;

    iget-object p3, p3, Lg1/j0;->Y:Lg1/j0;

    invoke-static {p3}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    invoke-static {v0}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    invoke-virtual {p3, v0, p1, p2, p4}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide p1

    :goto_0
    return-wide p1

    :cond_1
    invoke-static {v1}, Le1/d0;->j(Lg1/S;)Lg1/S;

    move-result-object v0

    iget-object v1, v0, Lg1/S;->Z:Le1/J;

    invoke-virtual {p0, v1, p2, p3, p4}, Le1/J;->B(Le1/v;JZ)J

    move-result-wide p2

    iget-wide v5, v0, Lg1/S;->X:J

    shr-long v7, v5, v4

    long-to-int v1, v7

    int-to-float v1, v1

    and-long/2addr v5, v2

    long-to-int v5, v5

    int-to-float v5, v5

    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v6, v1

    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v1

    int-to-long v8, v1

    shl-long v4, v6, v4

    and-long v1, v8, v2

    or-long/2addr v1, v4

    invoke-static {p2, p3, v1, v2}, LN0/b;->g(JJ)J

    move-result-wide p2

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v1

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_2

    const-string v1, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {v0}, Lg1/j0;->C1()V

    iget-object v1, v0, Lg1/j0;->Y:Lg1/j0;

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, v1

    :goto_1
    const-wide/16 v1, 0x0

    invoke-virtual {v0, p1, v1, v2, p4}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide v0

    invoke-static {p2, p3, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final C(J)J
    .locals 2

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, p1, p2}, Lg1/j0;->C(J)J

    move-result-wide p1

    invoke-virtual {p0}, Le1/J;->a()J

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final O(J)J
    .locals 3

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {p0}, Le1/J;->a()J

    move-result-wide v1

    invoke-static {p1, p2, v1, v2}, LN0/b;->h(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lg1/j0;->O(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final Q(J)J
    .locals 2

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, p1, p2}, Lg1/j0;->Q(J)J

    move-result-wide p1

    invoke-virtual {p0}, Le1/J;->a()J

    move-result-wide v0

    invoke-static {p1, p2, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public final T()Z
    .locals 1

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0}, Lg1/j0;->t1()LH0/p;

    move-result-object v0

    iget-boolean v0, v0, LH0/p;->V:Z

    return v0
.end method

.method public final X([F)V
    .locals 1

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, p1}, Lg1/j0;->X([F)V

    return-void
.end method

.method public final Z()Le1/v;
    .locals 2

    invoke-virtual {p0}, Le1/J;->T()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "LayoutCoordinate operations are only valid when isAttached is true"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->W:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    iget-object v0, v0, Lg1/j0;->Y:Lg1/j0;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lg1/j0;->r1()Lg1/S;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, v0, Lg1/S;->Z:Le1/J;

    :cond_1
    return-object v1
.end method

.method public final a()J
    .locals 8

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    invoke-static {v0}, Le1/d0;->j(Lg1/S;)Lg1/S;

    move-result-object v1

    iget-object v2, v1, Lg1/S;->Z:Le1/J;

    const-wide/16 v3, 0x0

    const/4 v5, 0x1

    invoke-virtual {p0, v2, v3, v4, v5}, Le1/J;->B(Le1/v;JZ)J

    move-result-wide v6

    iget-object v1, v1, Lg1/S;->W:Lg1/j0;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, v1, v3, v4, v5}, Lg1/j0;->B(Le1/v;JZ)J

    move-result-wide v0

    invoke-static {v6, v7, v0, v1}, LN0/b;->g(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method public final d0(Le1/v;[F)V
    .locals 1

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, p1, p2}, Lg1/j0;->d0(Le1/v;[F)V

    return-void
.end method

.method public final e0()J
    .locals 7

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget v1, v0, Le1/X;->I:I

    iget v0, v0, Le1/X;->J:I

    int-to-long v1, v1

    const/16 v3, 0x20

    shl-long/2addr v1, v3

    int-to-long v3, v0

    const-wide v5, 0xffffffffL

    and-long/2addr v3, v5

    or-long v0, v1, v3

    return-wide v0
.end method

.method public final g0(Le1/v;Z)LN0/c;
    .locals 1

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v0, p1, p2}, Lg1/j0;->g0(Le1/v;Z)LN0/c;

    move-result-object p1

    return-object p1
.end method

.method public final j0(J)J
    .locals 3

    iget-object v0, p0, Le1/J;->I:Lg1/S;

    iget-object v0, v0, Lg1/S;->W:Lg1/j0;

    invoke-virtual {p0}, Le1/J;->a()J

    move-result-wide v1

    invoke-static {p1, p2, v1, v2}, LN0/b;->h(JJ)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Lg1/j0;->j0(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final m(J)J
    .locals 4

    iget-object p1, p0, Le1/J;->I:Lg1/S;

    iget-object p1, p1, Lg1/S;->W:Lg1/j0;

    invoke-virtual {p0}, Le1/J;->a()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, LN0/b;->h(JJ)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lg1/j0;->m(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public final n0(Le1/v;J)J
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Le1/J;->B(Le1/v;JZ)J

    move-result-wide p1

    return-wide p1
.end method
